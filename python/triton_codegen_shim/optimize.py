"""Offline agent-driven optimization of the kernels a bench script compiles.

For each target session:
  1. render AGENT_TASK.md (prompt template + feedback + history)
  2. run the agent (claude / codex / any command) in the session directory
  3. statically validate the candidate (ABI metadata + assembler) via the shim
  4. run the bench script with the candidate and compare outputs + time against
     the reference run
  5. keep it as best/ if it is correct and faster, otherwise archive it and
     restore the previous best; the result becomes feedback for the next attempt
"""

from __future__ import annotations

import json
import os
import shutil
import subprocess
import time
from pathlib import Path

from .abi import REPO_ROOT, Shim, default_shim_path
from .diffrun import candidate_usage, compare_outputs, reference_lib, run_variant
from .sessions import CANDIDATE_FILES, clear_candidate, load_json

PROMPT_TEMPLATE = REPO_ROOT / "prompts" / "optimize-amdgcn.md"
VALIDATE_CMD = "python3 -m triton_codegen_shim validate ."
ARTIFACTS = CANDIDATE_FILES + ("candidate.notes.md", "opportunities.md", "candidate_from_ll.s", "validation.json",
                               "agent.log", "FEEDBACK.md", "AGENT_TASK.md")


def resolve_agent(spec: str) -> str:
    if spec in ("claude", "codex"):
        return str(REPO_ROOT / "scripts" / f"agent-{spec}.sh")
    return spec


def render_prompt(session: Path, feedback: str, history: str) -> Path:
    meta = load_json(session / "meta.json", {})
    template = Path(os.environ.get("SHIM_PROMPT_TEMPLATE", PROMPT_TEMPLATE)).read_text()
    text = (template.replace("{{SESSION_DIR}}", str(session)).replace("{{KERNEL}}", meta.get("kernel", "?")).replace(
        "{{PROCESSOR}}", meta.get("processor", "?")).replace("{{REFERENCE_REVISION}}",
                                                             meta.get("reference_revision", "?")).replace(
                                                                 "{{VALIDATE_CMD}}", VALIDATE_CMD).replace(
                                                                     "{{FEEDBACK}}", feedback).replace(
                                                                         "{{HISTORY}}", history))
    path = session / "AGENT_TASK.md"
    path.write_text(text)
    return path


def run_agent(command: str, session: Path, prompt: Path, timeout: float) -> dict:
    env = os.environ.copy()
    env.update({
        "SHIM_SESSION_DIR": str(session),
        "SHIM_PROMPT_FILE": str(prompt),
        "SHIM_KERNEL": load_json(session / "meta.json", {}).get("kernel", ""),
        "SHIM_LIB": default_shim_path(),
        "SHIM_IN_AGENT": "1",
        "SHIM_MODE": "candidate",
        "PYTHONPATH": os.pathsep.join(filter(None, [str(REPO_ROOT / "python"), env.get("PYTHONPATH")])),
    })
    if reference_lib():
        env["SHIM_REFERENCE_LIB"] = reference_lib()
    start = time.time()
    with open(session / "agent.log", "a") as log:
        log.write(f"\n===== {time.ctime()} :: {command}\n")
        log.flush()
        try:
            proc = subprocess.run(["/bin/sh", "-c", resolve_agent(command)], cwd=session, env=env, stdout=log,
                                  stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL, timeout=timeout,
                                  start_new_session=True)
            code, timed_out = proc.returncode, False
        except subprocess.TimeoutExpired:
            code, timed_out = None, True
    return {"exit_code": code, "timed_out": timed_out, "seconds": round(time.time() - start, 1)}


def _archive(session: Path, attempt: int, record: dict) -> Path:
    dest = session / "attempts" / f"{attempt:03d}"
    dest.mkdir(parents=True, exist_ok=True)
    for name in ARTIFACTS:
        src = session / name
        if src.exists():
            shutil.copy2(src, dest / name)
    (dest / "record.json").write_text(json.dumps(record, indent=2))
    return dest


def _restore_best(session: Path) -> None:
    clear_candidate(session)
    best = session / "best"
    for name in CANDIDATE_FILES:
        if (best / name).exists():
            shutil.copy2(best / name, session / name)


def _summarize_validation(v: dict) -> str:
    lines = []
    compat = v.get("compatibility", {})
    for key in ("ir_error", "compile_error", "assembler_error", "error"):
        if v.get(key):
            lines.append(f"- {key}: {v[key]}")
    lines += [f"- metadata: {e}" for e in compat.get("errors", [])]
    lines += [f"- warning: {w}" for w in compat.get("warnings", [])]
    if v.get("delta"):
        lines.append(f"- stat delta vs reference: {json.dumps(v['delta'])}")
    return "\n".join(lines) or "- (no details)"


def optimize(script: str, agent: str, *, iterations: int = 3, kernel: str | None = None, atol: float = 0.0,
             rtol: float = 0.0, min_gain: float = 0.01, agent_timeout: float = 1800, warmup: int = 25,
             rep: int = 100) -> dict:
    shim = Shim()
    print(f"[optimize] reference run of {script}")
    ref = run_variant(script, "reference", warmup=warmup, rep=rep)
    if not ref.get("ok"):
        raise SystemExit(f"reference run failed: {ref.get('error')}\n{ref.get('log_tail', '')}")
    if not ref.get("ms"):
        raise SystemExit("the bench script needs a bench() function so candidates can be timed")
    from .sessions import workdir
    sessions = [workdir() / sid for sid in candidate_usage(ref)]
    if kernel:
        sessions = [s for s in sessions if kernel in s.name]
    if not sessions:
        raise SystemExit("no matching kernels were compiled by the reference run")
    print(f"[optimize] baseline {ref['ms']:.4f} ms; sessions: {', '.join(s.name for s in sessions)}")

    summary = {"script": script, "agent": agent, "baseline_ms": ref["ms"], "sessions": {}}
    for session in sessions:
        history_path = session / "history.jsonl"
        best = load_json(session / "best" / "record.json", None)
        best_ms = best["ms"] if best else ref["ms"]
        _restore_best(session)
        feedback = "(first attempt)" if not best else f"Current best: {best['ms']:.4f} ms (see best/)."
        for i in range(1, iterations + 1):
            attempt = len(list((session / "attempts").glob("*"))) + 1 if (session / "attempts").exists() else 1
            history = "\n".join(
                f"- attempt {r['attempt']}: {r['status']}" + (f", {r['ms']:.4f} ms" if r.get("ms") else "") +
                (f" — {r['note']}" if r.get("note") else "")
                for r in (json.loads(l) for l in history_path.read_text().splitlines()
                          if l.strip())) if history_path.exists() else "(none)"
            (session / "FEEDBACK.md").write_text(feedback + "\n")
            prompt = render_prompt(session, feedback, history)
            before = {n: (session / n).stat().st_mtime for n in CANDIDATE_FILES if (session / n).exists()}
            print(f"[optimize] {session.name}: attempt {attempt} ({i}/{iterations}) running {agent} ...")
            agent_run = run_agent(agent, session, prompt, agent_timeout)
            record = {"attempt": attempt, "agent": agent_run, "baseline_ms": ref["ms"], "best_ms_before": best_ms}
            after = {n: (session / n).stat().st_mtime for n in CANDIDATE_FILES if (session / n).exists()}

            if after == before:
                record.update(status="no-candidate", note="agent wrote no new candidate")
                if (session / "opportunities.md").exists():
                    record["note"] += " (see opportunities.md)"
                feedback = "Your last attempt produced no new candidate.s/candidate.ll."
            else:
                validation = shim.validate_session(session)
                record["validation"] = validation
                if not validation.get("ok"):
                    record.update(status="invalid", note="static validation failed")
                    feedback = "Your last candidate failed static validation:\n" + _summarize_validation(validation)
                else:
                    cand = run_variant(script, "candidate", warmup=warmup, rep=rep)
                    used = candidate_usage(cand).get(session.name)
                    record["used"] = used
                    if not cand.get("ok"):
                        record.update(status="run-failed", note=cand.get("error"))
                        feedback = f"Running with your candidate failed: {cand.get('error')}\n" \
                                   f"{cand.get('log_tail', '')[-1500:]}"
                    elif used not in CANDIDATE_FILES:
                        record.update(status="not-used", note=f"shim used {used}")
                        feedback = f"The shim did not use your candidate at compile time (used: {used})."
                    else:
                        correctness = compare_outputs(ref["dir"], cand["dir"], atol, rtol)
                        record.update(correctness=correctness, ms=cand.get("ms"))
                        if not correctness["ok"]:
                            record.update(status="incorrect", note="outputs differ from reference")
                            feedback = "Your last candidate produced WRONG results:\n" + json.dumps(
                                correctness["outputs"], indent=1)
                        elif cand["ms"] < best_ms * (1 - min_gain):
                            record.update(status="accepted", note=f"x{ref['ms'] / cand['ms']:.3f} vs reference")
                            best_ms = cand["ms"]
                            best_dir = session / "best"
                            shutil.rmtree(best_dir, ignore_errors=True)
                            best_dir.mkdir()
                            for n in ARTIFACTS:
                                if (session / n).exists():
                                    shutil.copy2(session / n, best_dir / n)
                            (best_dir / "record.json").write_text(json.dumps(record, indent=2))
                            feedback = (f"Your last candidate was correct and is the new best: {cand['ms']:.4f} ms "
                                        f"vs reference {ref['ms']:.4f} ms. Try to improve on it further.")
                        else:
                            record.update(status="not-faster", note=f"{cand['ms']:.4f} ms vs best {best_ms:.4f} ms")
                            feedback = (f"Your last candidate was correct but not faster: {cand['ms']:.4f} ms vs "
                                        f"best {best_ms:.4f} ms (reference {ref['ms']:.4f} ms).")
            _archive(session, attempt, record)
            with history_path.open("a") as h:
                h.write(json.dumps({k: record.get(k) for k in ("attempt", "status", "ms", "note")}) + "\n")
            print(f"[optimize] {session.name}: attempt {attempt}: {record['status']}"
                  f"{' — ' + record['note'] if record.get('note') else ''}")
            if record["status"] != "accepted":
                _restore_best(session)
        summary["sessions"][session.name] = {"best_ms": best_ms, "speedup": ref["ms"] / best_ms,
                                             "has_best": (session / "best").is_dir()}
    print(json.dumps(summary, indent=2))
    return summary
