"""Runtime differential testing: run a bench script under different codegen
variants, each in its own process, and compare outputs and timing.

Variants
  reference      shim in passthrough mode (records sessions)
  candidate      shim in candidate mode (stored candidate.s/.ll, else SHIM_CANDIDATE_LIB)
  candidate_lib  shim in compare mode returning the SHIM_CANDIDATE_LIB output
  agent          shim in agent mode: SHIM_AGENT_CMD runs inline for kernels without a candidate
  direct         the reference backend loaded by Triton without the shim
"""

from __future__ import annotations

import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path

from .abi import REPO_ROOT, default_shim_path
from .sessions import load_json, workdir

VARIANTS = ("reference", "candidate", "candidate_lib", "agent", "direct")


def reference_lib() -> str | None:
    if os.environ.get("SHIM_REFERENCE_LIB"):
        return os.environ["SHIM_REFERENCE_LIB"]
    default = REPO_ROOT.parent / "llvm-project-amd/install-triton-amd-codegen/lib/libtriton_amd_codegen.so"
    return str(default) if default.is_file() else None


def variant_env(variant: str) -> dict:
    env = {"TRITON_AMD_CODEGEN_PATH": default_shim_path()}
    if variant == "reference":
        env["SHIM_MODE"] = "passthrough"
    elif variant == "candidate":
        env["SHIM_MODE"] = "candidate"
    elif variant == "candidate_lib":
        if not os.environ.get("SHIM_CANDIDATE_LIB"):
            raise SystemExit("variant candidate_lib needs SHIM_CANDIDATE_LIB")
        env.update(SHIM_MODE="compare", SHIM_RETURN="candidate")
    elif variant == "agent":
        if not os.environ.get("SHIM_AGENT_CMD"):
            raise SystemExit("variant agent needs SHIM_AGENT_CMD (claude, codex, or a command)")
        env["SHIM_MODE"] = "agent"
    elif variant == "direct":
        lib = reference_lib()
        if not lib:
            raise SystemExit("variant direct needs SHIM_REFERENCE_LIB")
        env["TRITON_AMD_CODEGEN_PATH"] = lib
    else:
        raise SystemExit(f"unknown variant {variant}; choose from {', '.join(VARIANTS)}")
    return env


def run_variant(script: str, variant: str, *, bench: bool = True, timeout: float = 1800, warmup: int = 25,
                rep: int = 100, keep_dir: str | None = None) -> dict:
    tmp = Path(keep_dir or tempfile.mkdtemp(prefix=f"shim-{variant}-"))
    tmp.mkdir(parents=True, exist_ok=True)
    env = os.environ.copy()
    env.update(variant_env(variant))
    env.update({
        "TRITON_ALWAYS_COMPILE": "1",  # candidates change without the revision changing
        "TRITON_CACHE_DIR": str(tmp / "triton-cache"),
        "SHIM_EVENT_LOG": str(tmp / "events.jsonl"),
        "SHIM_WORKDIR": str(workdir()),
        "PYTHONPATH": os.pathsep.join(filter(None, [str(REPO_ROOT / "python"), env.get("PYTHONPATH")])),
    })
    env.setdefault("TRITON_DEFAULT_FP_FUSION", "1")
    cmd = [sys.executable, "-m", "triton_codegen_shim._child", str(Path(script).resolve()), "--out",
           str(tmp / "out.pt"), "--result", str(tmp / "result.json"), "--warmup", str(warmup), "--rep", str(rep)]
    if bench:
        cmd.append("--bench")
    try:
        proc = subprocess.run(cmd, env=env, capture_output=True, text=True, timeout=timeout)
        log = proc.stdout + proc.stderr
    except subprocess.TimeoutExpired as e:
        log = f"timeout after {timeout}s\n{e.stdout or ''}{e.stderr or ''}"
    (tmp / "child.log").write_text(log)
    result = load_json(tmp / "result.json", {"ok": False, "error": "child produced no result"})
    events = []
    if (tmp / "events.jsonl").exists():
        events = [json.loads(line) for line in (tmp / "events.jsonl").read_text().splitlines() if line.strip()]
    result.update(variant=variant, dir=str(tmp), events=events)
    if not result.get("ok"):
        result["log_tail"] = log[-4000:]
    return result


def compare_outputs(ref_dir: str, cand_dir: str, atol: float = 0.0, rtol: float = 0.0) -> dict:
    import torch
    a = torch.load(Path(ref_dir) / "out.pt")
    b = torch.load(Path(cand_dir) / "out.pt")
    report = {"ok": True, "outputs": {}}
    for name in sorted(set(a) | set(b)):
        if name not in a or name not in b:
            report["ok"] = False
            report["outputs"][name] = {"ok": False, "error": "missing in one variant"}
            continue
        x, y = a[name], b[name]
        entry = {"shape": list(x.shape), "dtype": str(x.dtype)}
        if x.shape != y.shape or x.dtype != y.dtype:
            entry.update(ok=False, error=f"shape/dtype mismatch {list(y.shape)} {y.dtype}")
        else:
            xf, yf = x.double(), y.double()
            nan_mismatch = bool((xf.isnan() != yf.isnan()).any())
            diff = (xf - yf).abs().nan_to_num(0.0)
            entry["max_abs_diff"] = float(diff.max()) if diff.numel() else 0.0
            same = x == y
            if x.is_floating_point():
                same |= x.isnan() & y.isnan()
            entry["bit_identical"] = bool(same.all())
            close = torch.allclose(xf, yf, atol=atol, rtol=rtol, equal_nan=True)
            entry["ok"] = bool(close and not nan_mismatch)
        report["outputs"][name] = entry
        report["ok"] &= entry["ok"]
    return report


def candidate_usage(result: dict) -> dict:
    """session id -> what the shim used for it in this run."""
    return {e["session"]: e["used"] for e in result.get("events", []) if e.get("event") == "compile"}


def diffrun(script: str, variants=("reference", "candidate"), *, atol=0.0, rtol=0.0, bench=True, warmup=25,
            rep=100) -> dict:
    runs = {v: run_variant(script, v, bench=bench, warmup=warmup, rep=rep) for v in variants}
    base = runs[variants[0]]
    report = {"script": script, "baseline": variants[0], "runs": {}, "ok": bool(base.get("ok"))}
    for v, r in runs.items():
        entry = {"ok": r.get("ok"), "ms": r.get("ms"), "dir": r["dir"], "used": candidate_usage(r)}
        if not r.get("ok"):
            entry["error"] = r.get("error")
            entry["log_tail"] = r.get("log_tail")
            report["ok"] = False
        elif v != variants[0] and base.get("ok"):
            entry["correctness"] = compare_outputs(base["dir"], r["dir"], atol, rtol)
            report["ok"] &= entry["correctness"]["ok"]
            if base.get("ms") and r.get("ms"):
                entry["speedup"] = base["ms"] / r["ms"]
        report["runs"][v] = entry
    return report


def print_report(report: dict) -> None:
    print(f"script: {report['script']}   baseline: {report['baseline']}")
    for v, r in report["runs"].items():
        ms = f"{r['ms']:.4f} ms" if r.get("ms") else "-"
        line = f"  {v:<14} {'ok' if r['ok'] else 'FAILED':<7} {ms:>12}"
        if "speedup" in r:
            line += f"  speedup x{r['speedup']:.3f}"
        if "correctness" in r:
            c = r["correctness"]
            worst = max((o.get("max_abs_diff", 0) or 0 for o in c["outputs"].values()), default=0)
            identical = all(o.get("bit_identical") for o in c["outputs"].values())
            line += f"  outputs {'MATCH' if c['ok'] else 'MISMATCH'} (max|diff|={worst:.3g}"
            line += ", bit-identical)" if identical else ")"
        print(line)
        for sid, used in sorted(r["used"].items()):
            print(f"      {sid}: {used}")
        if r.get("error"):
            print(f"      error: {r['error']}\n      (log: {r['dir']}/child.log)")
    print("RESULT:", "PASS" if report["ok"] else "FAIL")
