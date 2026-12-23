"""Bench: fused-attention forward from python/tutorials/06-fused-attention.py
(imported, not copied: the tutorial guards its benchmark under __main__).

Env: ATTN_DTYPE=fp8|fp16 (default fp8), ATTN_CAUSAL=0|1 (default 0),
     ATTN_HEAD_DIM (default 64), ATTN_N_CTX (default 4096),
     ATTN_CONFIG=BLOCK_M,BLOCK_N,num_warps (pin the autotuner to one config so
     variants are compared on identical tiling; default: let it autotune).
"""

import importlib.util
import os
from pathlib import Path

import torch

TUTORIAL = Path(__file__).resolve().parents[3] / "python" / "tutorials" / "06-fused-attention.py"
_spec = importlib.util.spec_from_file_location("fused_attention_tutorial", TUTORIAL)
fa = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(fa)

if os.environ.get("ATTN_CONFIG"):
    bm, bn, w = (int(x) for x in os.environ["ATTN_CONFIG"].split(","))
    pinned = [c for c in fa._attn_fwd.configs
              if c.kwargs["BLOCK_M"] == bm and c.kwargs["BLOCK_N"] == bn and c.num_warps == w]
    assert pinned, f"no tutorial config matches {os.environ['ATTN_CONFIG']}"
    fa._attn_fwd.configs = pinned[:1]

BATCH, H = 4, 32
N_CTX = int(os.environ.get("ATTN_N_CTX", "4096"))
HEAD_DIM = int(os.environ.get("ATTN_HEAD_DIM", "64"))
CAUSAL = os.environ.get("ATTN_CAUSAL", "0") == "1"
FP8 = os.environ.get("ATTN_DTYPE", "fp8") == "fp8"
_state = {}


def run():
    g = torch.Generator(device="cuda").manual_seed(0)
    shape = (BATCH, H, N_CTX, HEAD_DIM)
    q = torch.randn(shape, dtype=torch.float16, device="cuda", generator=g)
    k = torch.randn(shape, dtype=torch.float16, device="cuda", generator=g)
    v = torch.randn(shape, dtype=torch.float16, device="cuda", generator=g)
    if FP8:  # same layout transformation as the tutorial's fp8 benchmark
        q, k = q.to(torch.float8_e5m2), k.to(torch.float8_e5m2)
        v = v.permute(0, 1, 3, 2).contiguous().permute(0, 1, 3, 2).to(torch.float8_e5m2)
    fn = lambda: fa.attention(q, k, v, CAUSAL, 1.3, False)  # noqa: E731
    out = fn()
    _state["fn"] = fn
    best = getattr(fa._attn_fwd, "best_config", None)
    print("attention config:", best)
    return {"o": out.float()}


def bench():
    return _state["fn"]
