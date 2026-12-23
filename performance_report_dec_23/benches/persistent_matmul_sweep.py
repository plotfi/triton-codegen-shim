"""Sweep every autotune config of tutorial 09's (non-persistent) `matmul_kernel` at the
tutorial's benchmark shape (fp16, 8192x8192x512) and print per-config do_bench medians
as JSON. The codegen library is whatever TRITON_AMD_CODEGEN_PATH points at, so running
this alternately with two libraries isolates per-config codegen effects from autotuner
selection noise.  Env: PMM_KERNEL=matmul_kernel|matmul_kernel_persistent, PMM_MNK."""
import importlib.util
import json
import os
import sys

import torch
import triton

TUT = os.path.join(os.path.dirname(__file__), "../../../python/tutorials/09-persistent-matmul.py")
sys.argv = [sys.argv[0]]
spec = importlib.util.spec_from_file_location("tut09", os.path.abspath(TUT))
tut = importlib.util.module_from_spec(spec)
spec.loader.exec_module(tut)  # guarded by __main__, so only definitions run

M, N, K = (int(x) for x in os.environ.get("PMM_MNK", "8192,8192,512").split(","))
which = os.environ.get("PMM_KERNEL", "matmul_kernel")
auto = getattr(tut, which)
fn = auto.fn
g = torch.Generator(device="cuda").manual_seed(0)
a = torch.randn(M, K, device="cuda", dtype=torch.float16, generator=g)
b = torch.randn(K, N, device="cuda", dtype=torch.float16, generator=g).T.contiguous().T
ref = (a.float() @ b.float()).half()
NUM_SMS = torch.cuda.get_device_properties("cuda").multi_processor_count
out = {}
for cfg in auto.configs:
    kw = dict(cfg.kwargs)
    c = torch.empty(M, N, device="cuda", dtype=torch.float16)
    tiles = triton.cdiv(M, kw["BLOCK_SIZE_M"]) * triton.cdiv(N, kw["BLOCK_SIZE_N"])
    args = [a, b, c, M, N, K, a.stride(0), a.stride(1), b.stride(0), b.stride(1), c.stride(0), c.stride(1)]
    if which == "matmul_kernel_persistent":
        grid = (min(NUM_SMS, tiles), )
        kw["NUM_SMS"] = NUM_SMS
    else:
        grid = (tiles, )
    name = f"BN{kw['BLOCK_SIZE_N']}_BK{kw['BLOCK_SIZE_K']}_s{cfg.num_stages}_w{cfg.num_warps}"
    launch = lambda: fn[grid](*args, num_stages=cfg.num_stages, num_warps=cfg.num_warps, **kw)
    try:
        launch()
        torch.cuda.synchronize()
        ok = bool(torch.allclose(c.float(), ref.float(), atol=0.5, rtol=1e-2))
        ms = triton.testing.do_bench(launch, warmup=50, rep=300, return_mode="median")
        out[name] = {"ms": ms, "ok": ok}
    except Exception as e:  # e.g. out of LDS
        out[name] = {"error": str(e).splitlines()[0][:200]}
print("JSON:" + json.dumps(out))
