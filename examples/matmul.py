"""Bench script for diffrun/optimize: fp16 GEMM with fp32 accumulation (MFMA/WMMA)."""

import torch
import triton
import triton.language as tl

M = N = K = 4096
BM, BN, BK = 256, 256, 64


@triton.jit
def matmul_kernel(a_ptr, b_ptr, c_ptr, M, N, K, BM: tl.constexpr, BN: tl.constexpr, BK: tl.constexpr):
    pid_m, pid_n = tl.program_id(0), tl.program_id(1)
    rm = pid_m * BM + tl.arange(0, BM)
    rn = pid_n * BN + tl.arange(0, BN)
    rk = tl.arange(0, BK)
    a = a_ptr + rm[:, None] * K + rk[None, :]
    b = b_ptr + rk[:, None] * N + rn[None, :]
    acc = tl.zeros((BM, BN), dtype=tl.float32)
    for _ in range(0, K, BK):
        acc += tl.dot(tl.load(a), tl.load(b))
        a += BK
        b += BK * N
    tl.store(c_ptr + rm[:, None] * N + rn[None, :], acc.to(tl.float16))


_A = _B = _C = None


def _launch():
    matmul_kernel[(M // BM, N // BN)](_A, _B, _C, M, N, K, BM=BM, BN=BN, BK=BK, num_warps=8)


def run():
    global _A, _B, _C
    g = torch.Generator(device="cuda").manual_seed(0)
    _A = torch.randn(M, K, device="cuda", dtype=torch.float16, generator=g)
    _B = torch.randn(K, N, device="cuda", dtype=torch.float16, generator=g)
    _C = torch.empty(M, N, device="cuda", dtype=torch.float16)
    _launch()
    return {"c": _C}


def bench():
    return _launch
