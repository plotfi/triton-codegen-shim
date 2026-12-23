#!/usr/bin/env python3
"""Plant an existing candidate (e.g. an archived agent attempt) into a fresh
workdir whose session is created by a live reference run of the bench, then
validate it. Time it afterwards with measure.py and the printed SHIM_WORKDIR.

    plant_candidate.py <bench.py> <kernel-substring> <candidate.s|candidate.ll> <workdir>
"""

import json
import os
import shutil
import sys
from pathlib import Path

SHIM = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(SHIM / "python"))


def main():
    bench, kernel, cand, workdir = sys.argv[1], sys.argv[2], Path(sys.argv[3]), Path(sys.argv[4])
    os.environ["SHIM_WORKDIR"] = str(workdir)
    from triton_codegen_shim import Shim
    from triton_codegen_shim.diffrun import candidate_usage, run_variant
    shutil.rmtree(workdir, ignore_errors=True)
    ref = run_variant(bench, "reference", bench=False)
    if not ref.get("ok"):
        raise SystemExit(f"reference run failed: {ref.get('error')}")
    (sid, ) = [s for s in candidate_usage(ref) if kernel in s]
    session = workdir / sid
    shutil.copy2(cand, session / ("candidate.s" if cand.suffix == ".s" else "candidate.ll"))
    v = Shim().validate_session(session)
    print(json.dumps({"session": str(session), "validation_ok": v.get("ok"), "delta": v.get("delta"),
                      "errors": v.get("compatibility", {}).get("errors")}))
    sys.exit(0 if v.get("ok") else 1)


if __name__ == "__main__":
    main()
