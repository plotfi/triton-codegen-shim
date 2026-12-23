#!/usr/bin/env python3
"""Race/stability check for a candidate: run the bench's run() N times in one
process under the candidate variant and require every output to be
bit-identical to a reference run. Catches nondeterministic results (e.g. from
removed barriers) that a single differential run can miss.

    stress.py <bench.py> <workdir-with-candidate> [--repeat 50] [--variant candidate]
"""

import argparse
import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path

SHIM = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(SHIM / "python"))

CHILD = r'''
import importlib.util, sys, torch, random, json
spec = importlib.util.spec_from_file_location("b", sys.argv[1]); m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
ref = torch.load(sys.argv[2]); n = int(sys.argv[3]); bad = 0; first_bad = None
for i in range(n):
    torch.manual_seed(0); random.seed(0)
    out = m.run()
    out = {"out": out} if isinstance(out, torch.Tensor) else out
    for k, v in out.items():
        v = v.detach().cpu(); r = ref[k]
        same = (v == r) | (v.isnan() & r.isnan()) if v.is_floating_point() else (v == r)
        if not bool(same.all()):
            bad += 1; first_bad = first_bad or (i, k, int((~same).sum()))
            break
print(json.dumps({"runs": n, "mismatching_runs": bad, "first_bad": first_bad}))
'''


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("bench")
    ap.add_argument("workdir")
    ap.add_argument("--repeat", type=int, default=50)
    ap.add_argument("--variant", default="candidate")
    args = ap.parse_args()
    os.environ["SHIM_WORKDIR"] = args.workdir
    from triton_codegen_shim.diffrun import candidate_usage, run_variant, variant_env
    ref = run_variant(args.bench, "reference", bench=False)
    assert ref.get("ok"), ref.get("log_tail")
    tmp = Path(tempfile.mkdtemp(prefix="shim-stress-"))
    env = dict(os.environ, **variant_env(args.variant), TRITON_ALWAYS_COMPILE="1",
               TRITON_CACHE_DIR=str(tmp / "cache"), SHIM_EVENT_LOG=str(tmp / "events.jsonl"))
    env["PYTHONPATH"] = os.pathsep.join(filter(None, [str(SHIM / "python"), env.get("PYTHONPATH")]))
    p = subprocess.run([sys.executable, "-c", CHILD, args.bench, str(Path(ref["dir"]) / "out.pt"), str(args.repeat)],
                       env=env, capture_output=True, text=True)
    events = [json.loads(l) for l in (tmp / "events.jsonl").read_text().splitlines()] if (tmp / "events.jsonl").exists() else []
    used = {e["session"]: e["used"] for e in events if e.get("event") == "compile"}
    try:
        res = json.loads(p.stdout.strip().splitlines()[-1])
    except Exception:
        res = {"error": p.stderr[-2000:]}
    res.update(used=used, bench=args.bench, workdir=args.workdir)
    print(json.dumps(res))


if __name__ == "__main__":
    main()
