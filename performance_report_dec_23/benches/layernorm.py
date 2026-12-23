"""Bench: layer-norm forward kernel verbatim from python/tutorials/05-layer-norm.py
with the tutorial's BLOCK_SIZE/num_warps heuristic (fp16, 4096 x 8192)."""

import os

import torch
import triton
import triton.language as tl

M, N = int(os.environ.get("LN_M", "4096")), int(os.environ.get("LN_N", "8192"))


@triton.jit
def _layer_norm_fwd_fused(X, Y, W, B, Mean, Rstd, stride, N, eps, BLOCK_SIZE: tl.constexpr):
    row = tl.program_id(0)
    Y += row * stride
    X += row * stride
    mean = 0
    _mean = tl.zeros([BLOCK_SIZE], dtype=tl.float32)
    for off in range(0, N, BLOCK_SIZE):
        cols = off + tl.arange(0, BLOCK_SIZE)
        a = tl.load(X + cols, mask=cols < N, other=0.).to(tl.float32)
        _mean += a
    mean = tl.sum(_mean, axis=0) / N
    _var = tl.zeros([BLOCK_SIZE], dtype=tl.float32)
    for off in range(0, N, BLOCK_SIZE):
        cols = off + tl.arange(0, BLOCK_SIZE)
        x = tl.load(X + cols, mask=cols < N, other=0.).to(tl.float32)
        x = tl.where(cols < N, x - mean, 0.)
        _var += x * x
    var = tl.sum(_var, axis=0) / N
    rstd = 1 / tl.sqrt(var + eps)
    tl.store(Mean + row, mean)
    tl.store(Rstd + row, rstd)
    for off in range(0, N, BLOCK_SIZE):
        cols = off + tl.arange(0, BLOCK_SIZE)
        mask = cols < N
        w = tl.load(W + cols, mask=mask)
        b = tl.load(B + cols, mask=mask)
        x = tl.load(X + cols, mask=mask, other=0.).to(tl.float32)
        x_hat = (x - mean) * rstd
        y = x_hat * w + b
        tl.store(Y + cols, y, mask=mask)


_state = {}


def run():
    g = torch.Generator(device="cuda").manual_seed(0)
    x = -2.3 + 0.5 * torch.randn(M, N, device="cuda", dtype=torch.float16, generator=g)
    w = torch.rand(N, device="cuda", dtype=torch.float16, generator=g)
    b = torch.rand(N, device="cuda", dtype=torch.float16, generator=g)
    y = torch.empty_like(x)
    mean = torch.empty(M, device="cuda", dtype=torch.float32)
    rstd = torch.empty(M, device="cuda", dtype=torch.float32)
    BLOCK_SIZE = min(65536 // x.element_size(), triton.next_power_of_2(N))
    num_warps = min(max(BLOCK_SIZE // 256, 1), 8)

    def launch():
        _layer_norm_fwd_fused[(M, )](x, y, w, b, mean, rstd, x.stride(0), N, 1e-5, BLOCK_SIZE=BLOCK_SIZE,
                                     num_warps=num_warps, num_ctas=1)

    _state["launch"] = launch
    launch()
    torch.cuda.synchronize()
    ref = torch.nn.functional.layer_norm(x, (N, ), w, b, 1e-5)
    assert torch.allclose(y, ref, atol=1e-2, rtol=0), "layer norm disagrees with torch"
    return {"y": y, "mean": mean, "rstd": rstd}


def bench():
    return _state["launch"]
