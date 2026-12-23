"""Runs one bench script variant in a fresh process (invoked by diffrun).

A bench script is a Python file that defines:
    run()   -> torch.Tensor | tuple/list | dict[str, Tensor]   (required)
    bench() -> zero-arg callable to time                       (optional)
Inputs must be deterministic; the runner seeds torch and random with 0.
"""

from __future__ import annotations

import argparse
import importlib.util
import json
import random
import sys
import traceback


def _normalize(outputs):
    import torch
    if isinstance(outputs, torch.Tensor):
        outputs = {"out": outputs}
    elif isinstance(outputs, (tuple, list)):
        outputs = {f"out{i}": t for i, t in enumerate(outputs)}
    if not isinstance(outputs, dict):
        raise TypeError(f"run() must return a tensor, tuple/list or dict, got {type(outputs)}")
    return {k: v.detach().cpu() for k, v in outputs.items()}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("script")
    parser.add_argument("--out", required=True)
    parser.add_argument("--result", required=True)
    parser.add_argument("--bench", action="store_true")
    parser.add_argument("--warmup", type=int, default=25)
    parser.add_argument("--rep", type=int, default=100)
    args = parser.parse_args()
    result = {"ok": False}
    try:
        import torch
        import triton.testing

        spec = importlib.util.spec_from_file_location("shim_bench", args.script)
        module = importlib.util.module_from_spec(spec)
        sys.path.insert(0, str(__import__("pathlib").Path(args.script).resolve().parent))
        spec.loader.exec_module(module)

        torch.manual_seed(0)
        random.seed(0)
        outputs = _normalize(module.run())
        torch.save(outputs, args.out)
        result["outputs"] = {k: [list(v.shape), str(v.dtype)] for k, v in outputs.items()}
        if args.bench and hasattr(module, "bench"):
            fn = module.bench()
            result["ms"] = float(triton.testing.do_bench(fn, warmup=args.warmup, rep=args.rep, return_mode="median"))
        result["ok"] = True
    except BaseException as e:  # report everything, including SystemExit from scripts
        result["error"] = f"{type(e).__name__}: {e}"
        result["traceback"] = traceback.format_exc()
    with open(args.result, "w") as f:
        json.dump(result, f, indent=2)
    return 0 if result["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
