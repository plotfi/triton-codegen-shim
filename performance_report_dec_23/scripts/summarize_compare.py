#!/usr/bin/env python3
"""Summarize compare-mode sessions: pinned AMD LLVM (reference) vs upstream tip
(candidate library), per kernel, from compare.json + reference.stats.json.

    summarize_compare.py <workdir> [--json out.json] [--md out.md]
"""

import argparse
import json
from collections import Counter, defaultdict
from pathlib import Path

KEYS = ("instructions", "vgpr", "agpr", "total_sgpr", "occupancy", "scratch_bytes", "lds_bytes")


def load(p):
    try:
        return json.loads(p.read_text())
    except Exception:
        return None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("workdir")
    ap.add_argument("--json")
    ap.add_argument("--md")
    args = ap.parse_args()
    rows = []
    for d in sorted(Path(args.workdir).glob("*/compare.json")):
        s = d.parent
        cmp_ = load(d) or {}
        ref = load(s / "reference.stats.json") or {}
        meta = load(s / "meta.json") or {}
        cand = cmp_.get("candidate_stats", {})
        rows.append({
            "session": s.name,
            "kernel": meta.get("kernel"),
            "ok": cmp_.get("ok"),
            "identical": cmp_.get("identical"),
            "errors": cmp_.get("compatibility", {}).get("errors", []) + ([cmp_["error"]] if cmp_.get("error") else []),
            "warnings": cmp_.get("compatibility", {}).get("warnings", []),
            "ref": {k: ref.get(k) for k in KEYS},
            "cand": {k: cand.get(k) for k in KEYS},
            "delta": cmp_.get("delta", {}),
            "mix_ref": ref.get("mix", {}),
            "mix_cand": cand.get("mix", {}),
        })
    by_kernel = defaultdict(list)
    for r in rows:
        by_kernel[r["kernel"]].append(r)
    agg = Counter()
    for r in rows:
        agg["sessions"] += 1
        agg["identical"] += bool(r["identical"])
        agg["invalid"] += not r["ok"]
        d = r["delta"]
        for k in ("instructions", "vgpr", "occupancy", "scratch_bytes"):
            v = d.get(k) or 0
            if v:
                agg[f"{k}_{'up' if v > 0 else 'down'}"] += 1
    summary = {"aggregate": dict(agg), "kernels": {}}
    for k, rs in sorted(by_kernel.items()):
        di = [r["delta"].get("instructions") or 0 for r in rs]
        dv = [r["delta"].get("vgpr") or 0 for r in rs]
        do = [r["delta"].get("occupancy") or 0 for r in rs]
        summary["kernels"][k] = {
            "variants": len(rs), "identical": sum(bool(r["identical"]) for r in rs),
            "invalid": sum(not r["ok"] for r in rs),
            "inst_delta_sum": sum(di), "inst_delta_min": min(di), "inst_delta_max": max(di),
            "vgpr_delta_min": min(dv), "vgpr_delta_max": max(dv),
            "occupancy_delta_min": min(do), "occupancy_delta_max": max(do),
            "ref_insts_total": sum(r["ref"]["instructions"] or 0 for r in rs),
        }
    if args.json:
        Path(args.json).write_text(json.dumps({"summary": summary, "rows": rows}, indent=2))
    lines = ["| kernel | variants | identical | invalid | Δinsts (sum, min..max) | ΔVGPR min..max | Δoccupancy min..max |",
             "|---|---:|---:|---:|---|---|---|"]
    for k, v in summary["kernels"].items():
        lines.append(f"| `{k}` | {v['variants']} | {v['identical']} | {v['invalid']} | "
                     f"{v['inst_delta_sum']:+d} of {v['ref_insts_total']} ({v['inst_delta_min']:+d}..{v['inst_delta_max']:+d}) | "
                     f"{v['vgpr_delta_min']:+d}..{v['vgpr_delta_max']:+d} | {v['occupancy_delta_min']:+d}..{v['occupancy_delta_max']:+d} |")
    md = "\n".join(lines)
    if args.md:
        Path(args.md).write_text(md + "\n")
    print(json.dumps(summary["aggregate"]))
    print(md)


if __name__ == "__main__":
    main()
