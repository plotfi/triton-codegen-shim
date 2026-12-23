"""Bench script for diffrun/optimize: fp32 vector add (memory bound)."""

import torch
import triton
import triton.language as tl

N = 1 << 24


@triton.jit
def add_kernel(x_ptr, y_ptr, out_ptr, n, BLOCK: tl.constexpr):
    offs = tl.program_id(0) * BLOCK + tl.arange(0, BLOCK)
    mask = offs < n
    tl.store(out_ptr + offs, tl.load(x_ptr + offs, mask=mask) + tl.load(y_ptr + offs, mask=mask), mask=mask)


def _inputs():
    g = torch.Generator(device="cuda").manual_seed(0)
    x = torch.rand(N + 77, device="cuda", generator=g)  # ragged tail exercises the mask
    y = torch.rand(N + 77, device="cuda", generator=g)
    return x, y, torch.empty_like(x)


_X, _Y, _OUT = None, None, None


def _launch():
    add_kernel[(triton.cdiv(_X.numel(), 1024), )](_X, _Y, _OUT, _X.numel(), BLOCK=1024)


def run():
    global _X, _Y, _OUT
    _X, _Y, _OUT = _inputs()
    _launch()
    return {"out": _OUT}


def bench():
    return _launch
