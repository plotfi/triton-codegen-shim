"""Bench: persistent fused softmax, kernel and launch heuristic verbatim from
python/tutorials/02-fused-softmax.py (fp32, 4096 x SOFTMAX_N, default 8192)."""

import torch
import triton
import triton.language as tl
from triton.runtime import driver

import os
M, N = 4096, int(os.environ.get("SOFTMAX_N", "8192"))


@triton.jit
def softmax_kernel(output_ptr, input_ptr, input_row_stride, output_row_stride, n_rows, n_cols, BLOCK_SIZE: tl.constexpr,
                   num_stages: tl.constexpr):
    row_start = tl.program_id(0)
    row_step = tl.num_programs(0)
    for row_idx in tl.range(row_start, n_rows, row_step, num_stages=num_stages):
        row_start_ptr = input_ptr + row_idx * input_row_stride
        col_offsets = tl.arange(0, BLOCK_SIZE)
        input_ptrs = row_start_ptr + col_offsets
        mask = col_offsets < n_cols
        row = tl.load(input_ptrs, mask=mask, other=-float('inf'))
        row_minus_max = row - tl.max(row, axis=0)
        numerator = tl.exp(row_minus_max)
        denominator = tl.sum(numerator, axis=0)
        softmax_output = numerator / denominator
        output_row_start_ptr = output_ptr + row_idx * output_row_stride
        output_ptrs = output_row_start_ptr + col_offsets
        tl.store(output_ptrs, softmax_output, mask=mask)


_state = {}


def _prepare(x, y):
    props = driver.active.utils.get_device_properties(x.device.index)
    n_rows, n_cols = x.shape
    BLOCK_SIZE = triton.next_power_of_2(n_cols)
    num_warps = 8
    num_stages = 4 if props["max_shared_mem"] > 200000 else 2
    kernel = softmax_kernel.warmup(y, x, x.stride(0), y.stride(0), n_rows, n_cols, BLOCK_SIZE=BLOCK_SIZE,
                                   num_stages=num_stages, num_warps=num_warps, grid=(1, ))
    kernel._init_handles()
    n_regs = max(kernel.n_regs, 1)
    num_gprs = props["max_num_regs"] * 2  # CDNA: VGPR + AGPR pools
    max_waves = props["max_threads_per_sm"] // props["warpSize"]
    occupancy = min(num_gprs // props["warpSize"] // n_regs, max_waves) // num_warps
    if kernel.metadata.shared:
        occupancy = min(occupancy, props["max_shared_mem"] // kernel.metadata.shared)
    num_programs = min(props["multiprocessor_count"] * max(occupancy, 1), n_rows)
    return lambda: kernel[(num_programs, 1, 1)](y, x, x.stride(0), y.stride(0), n_rows, n_cols, BLOCK_SIZE, num_stages)


def run():
    g = torch.Generator(device="cuda").manual_seed(0)
    x = torch.randn(M, N, device="cuda", dtype=torch.float32, generator=g)
    y = torch.empty_like(x)
    _state["launch"] = _prepare(x, y)
    _state["launch"]()
    torch.cuda.synchronize()
    assert torch.allclose(y, torch.softmax(x, dim=1), atol=1e-5, rtol=1e-4), "softmax disagrees with torch"
    return {"y": y}


def bench():
    return _state["launch"]
