#!/usr/bin/env python3
"""IR-level ablations through triton-codegen-shim.

Runs the bench once through the shim to record the kernel's session in a fresh
ablation workdir, rewrites its input.ll into candidate.ll with the chosen
transformations, and lets the shim validate it (the reference backend
recompiles it). Timing is done separately with measure.py.

    ablate.py <bench.py> <kernel-substring> <transform>[,<transform>...]
    (then time it with measure.py using the printed SHIM_WORKDIR)

Transforms:
  fast-exp2        add `afn` to llvm.exp2 calls (drops the denormal-result guard)
  arcp-div         `fdiv` -> `fdiv arcp afn` (v_rcp + v_mul; NOT correctly rounded)
  shared-rcp-div   for fdivs sharing a denominator d: r = 1/d once (IEEE), then
                   q0 = n*r; e = fma(-d, q0, n); q = fma(e, r, q0)  (Markstein;
                   correctly rounded when no intermediate under/overflows)
"""

import argparse
import json
import os
import re
import shutil
import sys
from collections import defaultdict
from pathlib import Path

SHIM = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(SHIM / "python"))


def fast_exp2(ir: str) -> str:
    return re.sub(r"\bcall (?!afn )((?:<\d+ x )?float>? @llvm\.exp2\.)", r"call afn \1", ir)


def arcp_div(ir: str) -> str:
    return re.sub(r"= fdiv (?!arcp)", "= fdiv arcp afn ", ir)


FDIV = re.compile(r"^(\s*)(%[\w.]+) = fdiv float (%[\w.]+|[-0-9.e+]+), (%[\w.]+)(.*)$")


def shared_rcp_div(ir: str) -> str:
    lines = ir.splitlines()
    by_den = defaultdict(list)
    for i, line in enumerate(lines):
        m = FDIV.match(line)
        if m:
            by_den[m.group(4)].append(i)
    out, emitted, n = [], set(), 0
    for i, line in enumerate(lines):
        m = FDIV.match(line)
        if not m or len(by_den[m.group(4)]) < 2:
            out.append(line)
            continue
        indent, q, num, den, rest = m.groups()
        tag = re.sub(r"\W", "_", den)
        if den not in emitted:
            emitted.add(den)
            out.append(f"{indent}%rcp.{tag} = fdiv float 1.000000e+00, {den}{rest}")
            out.append(f"{indent}%nden.{tag} = fneg float {den}")
        n += 1
        out.append(f"{indent}%q0.{n} = fmul float {num}, %rcp.{tag}")
        out.append(f"{indent}%e.{n} = call float @llvm.fma.f32(float %nden.{tag}, float %q0.{n}, float {num})")
        out.append(f"{indent}{q} = call float @llvm.fma.f32(float %e.{n}, float %rcp.{tag}, float %q0.{n}){rest}")
    text = "\n".join(out) + "\n"
    if n and "declare float @llvm.fma.f32(float, float, float)" not in text:
        text += "\ndeclare float @llvm.fma.f32(float, float, float)\n"
    return text


def shared_rcp_div2(ir: str) -> str:
    """Like shared-rcp-div but with the two FMA corrections of LLVM's own f32 fdiv
    expansion (Mul/Fma2/Fma3/Fma4/div_fmas), i.e. what the precise sequence reduces to
    when v_div_scale is the identity: q1 = fma(fma(-d,q0,n), r, q0);
    q = fma(fma(-d,q1,n), r, q1)."""
    lines = ir.splitlines()
    by_den = defaultdict(list)
    for i, line in enumerate(lines):
        m = FDIV.match(line)
        if m:
            by_den[m.group(4)].append(i)
    out, emitted, n = [], set(), 0
    for line in lines:
        m = FDIV.match(line)
        if not m or len(by_den[m.group(4)]) < 2:
            out.append(line)
            continue
        indent, q, num, den, rest = m.groups()
        tag = re.sub(r"\W", "_", den)
        if den not in emitted:
            emitted.add(den)
            out.append(f"{indent}%rcp.{tag} = fdiv float 1.000000e+00, {den}{rest}")
            out.append(f"{indent}%nden.{tag} = fneg float {den}")
        n += 1
        fma = "call float @llvm.fma.f32"
        out.append(f"{indent}%q0.{n} = fmul float {num}, %rcp.{tag}")
        out.append(f"{indent}%e0.{n} = {fma}(float %nden.{tag}, float %q0.{n}, float {num})")
        out.append(f"{indent}%q1.{n} = {fma}(float %e0.{n}, float %rcp.{tag}, float %q0.{n})")
        out.append(f"{indent}%e1.{n} = {fma}(float %nden.{tag}, float %q1.{n}, float {num})")
        out.append(f"{indent}{q} = {fma}(float %e1.{n}, float %rcp.{tag}, float %q1.{n}){rest}")
    text = "\n".join(out) + "\n"
    if n and "declare float @llvm.fma.f32(float, float, float)" not in text:
        text += "\ndeclare float @llvm.fma.f32(float, float, float)\n"
    return text


TRANSFORMS = {"fast-exp2": fast_exp2, "arcp-div": arcp_div, "shared-rcp-div": shared_rcp_div,
              "shared-rcp-div2": shared_rcp_div2}


def prepare(bench: str, kernel: str, transforms, workdir: Path) -> Path:
    """Create the session through a reference run of `bench` (so its key matches
    what later runs compile) and write candidate.ll from its own input.ll."""
    os.environ["SHIM_WORKDIR"] = str(workdir)
    from triton_codegen_shim.diffrun import candidate_usage, run_variant
    shutil.rmtree(workdir, ignore_errors=True)
    ref = run_variant(bench, "reference", bench=False)
    if not ref.get("ok"):
        raise SystemExit(f"reference run failed: {ref.get('error')}")
    matches = [sid for sid in candidate_usage(ref) if kernel in sid]
    if len(matches) != 1:
        raise SystemExit(f"expected one session matching {kernel!r}, got {matches}")
    session = workdir / matches[0]
    ir = (session / "input.ll").read_text()
    for name in transforms:
        ir = TRANSFORMS[name](ir)
    (session / "candidate.ll").write_text(ir)
    return session


def main():
    p = argparse.ArgumentParser()
    p.add_argument("bench")
    p.add_argument("kernel", help="substring of the session id, e.g. softmax_kernel")
    p.add_argument("transforms")
    p.add_argument("--workdir-root", default="/home/plotfi/TRITON_AMD/shim-work/dec23-ablations")
    p.add_argument("--static-only", action="store_true", help="prepare + validate, no timing")
    args = p.parse_args()
    names = args.transforms.split(",")
    tag = os.environ.get("ABLATE_TAG", "")
    workdir = Path(args.workdir_root) / (Path(args.bench).stem + tag + "." + "+".join(names))
    session = prepare(args.bench, args.kernel, names, workdir)
    from triton_codegen_shim import Shim
    v = Shim().validate_session(session)
    print(json.dumps({"session": str(session), "validation_ok": v.get("ok"), "delta": v.get("delta"),
                      "errors": v.get("compatibility", {}).get("errors") or v.get("ir_error")}))
    if not v.get("ok"):
        sys.exit(1)
    print(f"measure with: SHIM_WORKDIR={workdir} measure.py {args.bench} --config pin=reference "
          f"--config {'+'.join(names)}=candidate")


if __name__ == "__main__":
    main()
