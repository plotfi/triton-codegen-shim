"""triton-codegen-shim command line: python3 -m triton_codegen_shim <command> ..."""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

from . import sessions as S
from .abi import Shim, default_shim_path


def cmd_info(args):
    shim = Shim()
    print(f"shim:       {shim.path} (v{shim.version()})")
    print(f"revision:   {shim.revision()}")
    print(f"workdir:    {S.workdir()}")
    print(f"export TRITON_AMD_CODEGEN_PATH={default_shim_path()}")


def cmd_sessions(args):
    rows = S.list_sessions()
    if args.json:
        print(json.dumps(rows, indent=2))
        return
    if not rows:
        print(f"no sessions in {S.workdir()}")
        return
    print(f"{'session':<52} {'vgpr':>5} {'occ':>4} {'insts':>6}  candidate     best  last-used")
    for r in sorted(rows, key=lambda r: -r["updated"]):
        print(f"{r['id']:<52} {r['vgpr'] or '-':>5} {r['occupancy'] or '-':>4} {r['instructions'] or '-':>6}  "
              f"{r['candidate'] or '-':<12}  {'yes' if r['best'] else '-':<4}  {r['last_used'] or '-'}")


def cmd_show(args):
    d = S.resolve(args.session)
    meta = S.load_json(d / "meta.json", {})
    print(f"session:   {d}\nkernel:    {meta.get('kernel')}  ({meta.get('processor')})\n"
          f"reference: {meta.get('reference_revision')}")
    ref = S.load_json(d / "reference.stats.json", {})
    val = S.load_json(d / "validation.json", {})
    cand = val.get("candidate_stats", {})
    keys = [k for k in ("vgpr", "agpr", "total_sgpr", "occupancy", "scratch_bytes", "lds_bytes", "instructions")
            if k in ref or k in cand]
    print(f"\n{'stat':<14} {'reference':>10} {'candidate':>10}")
    for k in keys:
        print(f"{k:<14} {ref.get(k, '-'):>10} {cand.get(k, '-'):>10}")
    for k in sorted(set(ref.get("mix", {})) | set(cand.get("mix", {}))):
        print(f"  {k:<12} {ref.get('mix', {}).get(k, 0):>10} {cand.get('mix', {}).get(k, '-'):>10}")
    if val:
        print(f"\nlast validation ({val.get('source')}): {'ok' if val.get('ok') else 'REJECTED'}")
    files = sorted(p.name for p in d.iterdir() if p.is_file())
    print("\nfiles: " + " ".join(files))
    if (d / "history.jsonl").exists():
        print("\nhistory:\n" + (d / "history.jsonl").read_text())


def cmd_validate(args):
    report = Shim().validate_session(S.resolve(args.session))
    print(json.dumps(report, indent=2))
    sys.exit(0 if report.get("ok") else 1)


def cmd_dis(args):
    text = Shim().bitcode_to_text(Path(args.input).read_bytes())
    Path(args.output).write_text(text) if args.output else sys.stdout.write(text)


def cmd_asm(args):
    bitcode = Shim().text_to_bitcode(Path(args.input).read_bytes())
    out = Path(args.output or Path(args.input).with_suffix(".bc"))
    out.write_bytes(bitcode)
    print(f"wrote {out} ({len(bitcode)} bytes, verified)")


def cmd_stats(args):
    print(json.dumps(Shim().asm_stats(Path(args.input).read_text()), indent=2))


def cmd_diffrun(args):
    from .diffrun import diffrun, print_report
    report = diffrun(args.script, tuple(args.variants.split(",")), atol=args.atol, rtol=args.rtol,
                     bench=not args.no_bench, warmup=args.warmup, rep=args.rep)
    if args.json:
        print(json.dumps(report, indent=2))
    else:
        print_report(report)
    sys.exit(0 if report["ok"] else 1)


def cmd_agent(args):
    from .optimize import render_prompt, run_agent
    d = S.resolve(args.session)
    feedback = (d / "FEEDBACK.md").read_text() if (d / "FEEDBACK.md").exists() else "(first attempt)"
    prompt = render_prompt(d, feedback, "(none)")
    print(f"running {args.agent} in {d} (log: {d / 'agent.log'})")
    result = run_agent(args.agent, d, prompt, args.timeout)
    print(json.dumps(result))
    if any((d / n).exists() for n in S.CANDIDATE_FILES):
        report = Shim().validate_session(d)
        print(f"validation: {'ok' if report.get('ok') else 'REJECTED'} (details in {d / 'validation.json'})")
    else:
        print("agent produced no candidate" + (" (see opportunities.md)" if (d / "opportunities.md").exists() else ""))


def cmd_optimize(args):
    from .optimize import optimize
    optimize(args.script, args.agent, iterations=args.iterations, kernel=args.kernel, atol=args.atol, rtol=args.rtol,
             min_gain=args.min_gain, agent_timeout=args.timeout, warmup=args.warmup, rep=args.rep)


def main(argv=None):
    p = argparse.ArgumentParser(prog="triton_codegen_shim", description=__doc__)
    sub = p.add_subparsers(dest="command", required=True)

    sub.add_parser("info", help="show shim, reference revision and workdir").set_defaults(fn=cmd_info)
    s = sub.add_parser("sessions", help="list recorded kernels")
    s.add_argument("--json", action="store_true")
    s.set_defaults(fn=cmd_sessions)
    s = sub.add_parser("show", help="stats and files of one session")
    s.add_argument("session")
    s.set_defaults(fn=cmd_show)
    s = sub.add_parser("validate", help="statically validate a session's candidate (ABI metadata + assembler)")
    s.add_argument("session", nargs="?", default=".")
    s.set_defaults(fn=cmd_validate)
    s = sub.add_parser("dis", help="bitcode -> textual LLVM IR")
    s.add_argument("input")
    s.add_argument("-o", "--output")
    s.set_defaults(fn=cmd_dis)
    s = sub.add_parser("asm", help="textual LLVM IR -> verified bitcode")
    s.add_argument("input")
    s.add_argument("-o", "--output")
    s.set_defaults(fn=cmd_asm)
    s = sub.add_parser("stats", help="register/occupancy/instruction-mix stats of an AMDGCN file")
    s.add_argument("input")
    s.set_defaults(fn=cmd_stats)

    def add_run_opts(s):
        s.add_argument("--atol", type=float, default=0.0)
        s.add_argument("--rtol", type=float, default=0.0)
        s.add_argument("--warmup", type=int, default=25)
        s.add_argument("--rep", type=int, default=100)

    s = sub.add_parser("diffrun", help="run a bench script under several variants; compare outputs and time")
    s.add_argument("script")
    s.add_argument("--variants", default="reference,candidate",
                   help="comma list of reference,candidate,candidate_lib,agent,direct (first is the baseline)")
    s.add_argument("--no-bench", action="store_true")
    s.add_argument("--json", action="store_true")
    add_run_opts(s)
    s.set_defaults(fn=cmd_diffrun)
    s = sub.add_parser("agent", help="run an agent once on a session, then validate")
    s.add_argument("session")
    s.add_argument("--agent", default="claude", help="claude, codex, or a shell command")
    s.add_argument("--timeout", type=float, default=1800)
    s.set_defaults(fn=cmd_agent)
    s = sub.add_parser("optimize", help="agent loop: propose, validate, diff-test, time, keep the best")
    s.add_argument("script")
    s.add_argument("--agent", default="claude", help="claude, codex, or a shell command")
    s.add_argument("--iterations", type=int, default=3)
    s.add_argument("--kernel", help="only sessions whose id contains this")
    s.add_argument("--min-gain", type=float, default=0.01, help="relative speedup required to accept")
    s.add_argument("--timeout", type=float, default=1800, help="per agent run, seconds")
    add_run_opts(s)
    s.set_defaults(fn=cmd_optimize)

    args = p.parse_args(argv)
    start = time.time()
    args.fn(args)
    if args.command in ("diffrun", "optimize"):
        print(f"({time.time() - start:.1f}s)", file=sys.stderr)


if __name__ == "__main__":
    main()
