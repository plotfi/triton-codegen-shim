#!/usr/bin/env python3
"""Interleaved, repeated timing of codegen variants (fresh process per trial).

    measure.py <bench.py> --config NAME=VARIANT[:ENV=VAL,...] ... [--trials 7] [--rep 500] --out res.json

e.g.  --config pin=reference --config tip=candidate_lib --config claude=candidate
      --config hint=reference:MATMUL_SCHEDULE_HINT=mfma-schedule

Trials run round-robin (A B C A B C ...) so drift and thermal effects hit every
config equally. Reports per-config median/min/max of the per-trial do_bench
medians, the median ratio vs the first config, and whether every trial of a
config beat every trial of the baseline ("separated").
"""

import argparse
import json
import os
import statistics
import sys
from pathlib import Path

SHIM = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(SHIM / "python"))
from triton_codegen_shim.diffrun import candidate_usage, compare_outputs, run_variant  # noqa: E402


def parse_config(spec):
    name, _, rest = spec.partition("=")
    variant, _, envs = rest.partition(":")
    env = dict(kv.split("=", 1) for kv in envs.split(",") if kv) if envs else {}
    return name, variant, env


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("bench")
    ap.add_argument("--config", action="append", required=True)
    ap.add_argument("--trials", type=int, default=7)
    ap.add_argument("--rep", type=int, default=500)
    ap.add_argument("--warmup", type=int, default=50)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()
    configs = [parse_config(c) for c in args.config]
    times = {n: [] for n, _, _ in configs}
    used, correct, first_dir = {}, {}, {}
    for t in range(args.trials):
        for name, variant, env in configs:
            saved = {k: os.environ.get(k) for k in env}
            os.environ.update(env)
            try:
                r = run_variant(args.bench, variant, rep=args.rep, warmup=args.warmup)
            finally:
                for k, v in saved.items():
                    os.environ.pop(k, None) if v is None else os.environ.__setitem__(k, v)
            if not r.get("ok"):
                print(f"[{name}] trial {t} failed: {r.get('error')}\n{r.get('log_tail', '')[-1500:]}", file=sys.stderr)
                continue
            times[name].append(r["ms"])
            used[name] = candidate_usage(r)
            if t == 0:
                first_dir[name] = r["dir"]
        print(f"trial {t + 1}/{args.trials}: " + "  ".join(f"{n}={times[n][-1]:.4f}" for n, _, _ in configs
                                                       if times[n]), flush=True)
    base = configs[0][0]
    for name, _, _ in configs[1:]:
        if base in first_dir and name in first_dir:
            c = compare_outputs(first_dir[base], first_dir[name])
            correct[name] = {"bit_identical": all(o.get("bit_identical") for o in c["outputs"].values()),
                             "max_abs_diff": max(o.get("max_abs_diff", 0) for o in c["outputs"].values())}
    summary = {}
    bmed = statistics.median(times[base]) if times[base] else None
    for name, variant, env in configs:
        ts = times[name]
        if not ts:
            summary[name] = {"error": "no successful trials"}
            continue
        med = statistics.median(ts)
        summary[name] = {"variant": variant, "env": env, "trials": len(ts), "median_ms": med, "min_ms": min(ts),
                         "max_ms": max(ts), "speedup_vs_" + base: (bmed / med) if bmed else None,
                         "separated": (max(ts) < min(times[base]) or min(ts) > max(times[base]))
                         if name != base and times[base] else None, "used": used.get(name),
                         "correctness_vs_" + base: correct.get(name), "all_ms": ts}
    out = {"bench": args.bench, "trials": args.trials, "rep": args.rep, "summary": summary,
           "env": {k: os.environ.get(k) for k in ("SOFTMAX_N", "HIP_VISIBLE_DEVICES")}}
    Path(args.out).parent.mkdir(parents=True, exist_ok=True)
    Path(args.out).write_text(json.dumps(out, indent=2))
    for name, s in summary.items():
        if "error" in s:
            print(f"{name:<12} {s['error']}")
            continue
        sp = s["speedup_vs_" + base]
        corr = s.get("correctness_vs_" + base) or {}
        print(f"{name:<12} median {s['median_ms']:.4f} ms [{s['min_ms']:.4f}..{s['max_ms']:.4f}]  x{sp:.3f}"
              f"{'  SEPARATED' if s['separated'] else ''}"
              f"{'  bit-identical' if corr.get('bit_identical') else ('  max|diff|=%.3g' % corr['max_abs_diff'] if corr else '')}")


if __name__ == "__main__":
    main()
