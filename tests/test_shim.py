"""End-to-end tests. Run with the Triton venv active:

    pytest -s --tb=short tests/

GPU tests run the examples on the local AMD GPU; they skip without one.
"""

import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "python"))

from triton_codegen_shim import Backend, Shim  # noqa: E402
from triton_codegen_shim import diffrun as D  # noqa: E402
from triton_codegen_shim import optimize as O  # noqa: E402

FAKE_AGENT = f"{sys.executable} {ROOT / 'tests' / 'fake_agent.py'}"
VECTOR_ADD = str(ROOT / "examples" / "vector_add.py")
LATEST_LIB = ROOT.parent / "llvm-project-latest/install-triton-amd-codegen/lib/libtriton_amd_codegen.so"


def have_gpu():
    try:
        import torch
        return torch.cuda.is_available()
    except Exception:
        return False


gpu = pytest.mark.skipif(not have_gpu(), reason="needs an AMD GPU and torch")

SIMPLE_IR = """
target triple = "amdgcn-amd-amdhsa"
define amdgpu_kernel void @k(ptr addrspace(1) %p) {
  store i32 1, ptr addrspace(1) %p
  ret void
}
"""


@pytest.fixture
def workdir(tmp_path, monkeypatch):
    monkeypatch.setenv("SHIM_WORKDIR", str(tmp_path / "work"))
    return tmp_path / "work"


@pytest.fixture(scope="module")
def recorded(tmp_path_factory):
    """One reference run of vector_add; returns (run result, session dir)."""
    if not have_gpu():
        pytest.skip("needs GPU")
    work = tmp_path_factory.mktemp("recorded")
    old = os.environ.get("SHIM_WORKDIR")
    os.environ["SHIM_WORKDIR"] = str(work)
    try:
        ref = D.run_variant(VECTOR_ADD, "reference", bench=False)
    finally:
        if old is None:
            os.environ.pop("SHIM_WORKDIR")
        else:
            os.environ["SHIM_WORKDIR"] = old
    assert ref["ok"], ref.get("log_tail")
    sessions = list(D.candidate_usage(ref))
    assert len(sessions) == 1
    return ref, work / sessions[0]


def fresh_session(recorded, tmp_path) -> Path:
    _, src = recorded
    dst = tmp_path / src.name
    shutil.copytree(src, dst, ignore=shutil.ignore_patterns("candidate*", "validation.json"))
    return dst


def fake_agent(session: Path, mode: str):
    env = dict(os.environ, FAKE_AGENT_MODE=mode, SHIM_KERNEL="add_kernel")
    subprocess.run(FAKE_AGENT, shell=True, cwd=session, env=env, check=True, capture_output=True)


# --- no GPU needed ---------------------------------------------------------


def test_bitcode_roundtrip():
    shim = Shim()
    bitcode = shim.text_to_bitcode(SIMPLE_IR)
    assert bitcode[:4] == b"BC\xc0\xde"
    assert "define amdgpu_kernel void @k" in shim.bitcode_to_text(bitcode)


def test_text_to_bitcode_rejects_invalid_ir():
    with pytest.raises(Exception, match="verification|error"):
        Shim().text_to_bitcode(SIMPLE_IR.replace("ret void", "ret i32 0"))


def test_revision_names_mode_and_reference():
    rev = Shim().revision()
    assert rev.startswith("shim-") and "+ref:" in rev


# --- GPU -------------------------------------------------------------------


@gpu
def test_passthrough_matches_direct_backend(recorded, tmp_path):
    ref, session = recorded
    direct = D.run_variant(VECTOR_ADD, "direct", bench=False)
    assert direct["ok"], direct.get("log_tail")
    assert D.compare_outputs(ref["dir"], direct["dir"])["ok"]
    # Byte-identical AMDGCN through the shim vs the raw reference backend.
    options = json.loads((session / "options.json").read_text())
    bitcode = (session / "input.bc").read_bytes()
    direct_asm = Backend(D.reference_lib()).compile(bitcode, options)
    assert direct_asm == (session / "reference.s").read_text()


@gpu
@pytest.mark.parametrize("mode,ok", [("nop", True), ("ll", True), ("break-abi", False), ("bad-asm", False)])
def test_static_validation(recorded, tmp_path, mode, ok):
    session = fresh_session(recorded, tmp_path)
    fake_agent(session, mode)
    report = Shim().validate_session(session)
    assert report["ok"] is ok, json.dumps(report, indent=2)
    if mode == "break-abi":
        assert any("kernarg_segment_size" in e for e in report["compatibility"]["errors"])
    if mode == "bad-asm":
        assert report["assembled"] is False


@gpu
def test_candidate_mode_uses_valid_candidate(recorded, workdir):
    ref, src = recorded
    session = workdir / src.name
    shutil.copytree(src, session)
    fake_agent(session, "nop")
    report = D.diffrun(VECTOR_ADD, ("reference", "candidate"), bench=False)
    assert report["ok"], json.dumps(report, indent=2)
    assert report["runs"]["candidate"]["used"][session.name] == "candidate.s"


@gpu
def test_candidate_mode_falls_back_on_invalid_candidate(recorded, workdir):
    _, src = recorded
    session = workdir / src.name
    shutil.copytree(src, session)
    fake_agent(session, "break-abi")
    run = D.run_variant(VECTOR_ADD, "candidate", bench=False)
    assert run["ok"]
    assert D.candidate_usage(run)[session.name] == "reference"


@gpu
def test_wrong_candidate_passes_static_but_fails_runtime(recorded, workdir):
    ref, src = recorded
    session = workdir / src.name
    shutil.copytree(src, session)
    fake_agent(session, "wrong")
    assert Shim().validate_session(session)["ok"]  # static checks cannot see semantics
    cand = D.run_variant(VECTOR_ADD, "candidate", bench=False)
    assert D.candidate_usage(cand)[session.name] == "candidate.ll"
    assert not D.compare_outputs(ref["dir"], cand["dir"])["ok"]


@gpu
def test_agent_mode_runs_agent_inline(workdir, monkeypatch):
    monkeypatch.setenv("SHIM_AGENT_CMD", f"FAKE_AGENT_MODE=nop {FAKE_AGENT}")
    run = D.run_variant(VECTOR_ADD, "agent", bench=False)
    assert run["ok"], run.get("log_tail")
    (sid, used), = D.candidate_usage(run).items()
    assert used == "candidate.s"
    agent = json.loads((workdir / sid / "agent.json").read_text())
    assert agent["exit_code"] == 0 and not agent["timed_out"]
    assert "add_kernel" in (workdir / sid / "AGENT_TASK.md").read_text()


@gpu
def test_optimize_loop_rejects_wrong_and_handles_equivalent(workdir):
    summary = O.optimize(VECTOR_ADD, f"FAKE_AGENT_MODE=wrong {FAKE_AGENT}", iterations=1, rep=20, warmup=5)
    (sid, info), = summary["sessions"].items()
    history = [json.loads(l) for l in (workdir / sid / "history.jsonl").read_text().splitlines()]
    assert history[-1]["status"] == "incorrect"
    assert not info["has_best"]
    assert not (workdir / sid / "candidate.ll").exists()  # rejected candidate removed

    O.optimize(VECTOR_ADD, f"FAKE_AGENT_MODE=nop {FAKE_AGENT}", iterations=1, rep=20, warmup=5)
    history = [json.loads(l) for l in (workdir / sid / "history.jsonl").read_text().splitlines()]
    assert history[-1]["status"] in ("accepted", "not-faster")  # equivalent; timing decides
    assert (workdir / sid / "attempts" / "002" / "record.json").exists()


@gpu
@pytest.mark.skipif(not LATEST_LIB.is_file(), reason="needs a second codegen build (llvm-project-latest)")
def test_compare_mode_against_candidate_lib(workdir, monkeypatch):
    monkeypatch.setenv("SHIM_CANDIDATE_LIB", str(LATEST_LIB))
    report = D.diffrun(VECTOR_ADD, ("reference", "candidate_lib"), bench=False)
    assert report["ok"], json.dumps(report, indent=2)
    (sid, used), = report["runs"]["candidate_lib"]["used"].items()
    assert used == "candidate_lib"
    compare = json.loads((workdir / sid / "compare.json").read_text())
    assert compare["ok"] and compare["revision"] != Shim().revision()


@gpu
@pytest.mark.skipif(not LATEST_LIB.is_file(), reason="needs a second codegen build (llvm-project-latest)")
def test_candidate_flags_reach_compare_report(workdir, monkeypatch):
    monkeypatch.setenv("SHIM_CANDIDATE_LIB", str(LATEST_LIB))
    monkeypatch.setenv("SHIM_CANDIDATE_FLAGS", "unroll-threshold=150")
    report = D.diffrun(VECTOR_ADD, ("reference", "candidate_lib"), bench=False)
    assert report["ok"], json.dumps(report, indent=2)
    (sid, used), = report["runs"]["candidate_lib"]["used"].items()
    compare = json.loads((workdir / sid / "compare.json").read_text())
    assert used == "candidate_lib" and compare["candidate_flags"] == "unroll-threshold=150"


@gpu
def test_session_key_ignores_source_locations(workdir, tmp_path):
    # Moving the kernel down by a few lines changes only debug locations; the
    # session (and any candidate stored in it) must stay the same.
    shifted = tmp_path / "vector_add.py"
    shifted.write_text("\n\n\n# shifted\n" + Path(VECTOR_ADD).read_text())
    a = D.run_variant(VECTOR_ADD, "reference", bench=False)
    b = D.run_variant(str(shifted), "reference", bench=False)
    assert a["ok"] and b["ok"]
    assert list(D.candidate_usage(a)) == list(D.candidate_usage(b))
