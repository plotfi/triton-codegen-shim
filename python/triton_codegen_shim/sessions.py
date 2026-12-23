"""Session directories written by the shim (see src/session.h for the layout)."""

from __future__ import annotations

import json
import os
from pathlib import Path

CANDIDATE_FILES = ("candidate.s", "candidate.ll")


def workdir() -> Path:
    if os.environ.get("SHIM_WORKDIR"):
        return Path(os.environ["SHIM_WORKDIR"])
    cache = os.environ.get("XDG_CACHE_HOME") or os.path.join(os.environ.get("HOME", "/tmp"), ".cache")
    return Path(cache) / "triton-codegen-shim"


def resolve(session: str | os.PathLike) -> Path:
    """Accepts a session path, '.', or a session id (or unique id prefix) in the workdir."""
    path = Path(session)
    if (path / "meta.json").is_file():
        return path.resolve()
    matches = [p for p in workdir().glob(f"{session}*") if (p / "meta.json").is_file()]
    if len(matches) == 1:
        return matches[0]
    if not matches:
        raise SystemExit(f"no session matches '{session}' (workdir {workdir()})")
    raise SystemExit(f"'{session}' is ambiguous: " + ", ".join(p.name for p in matches))


def load_json(path: Path, default=None):
    try:
        return json.loads(path.read_text())
    except (OSError, ValueError):
        return default


def list_sessions(root: Path | None = None) -> list[dict]:
    root = root or workdir()
    rows = []
    for meta_path in sorted(root.glob("*/meta.json")):
        d = meta_path.parent
        meta = load_json(meta_path, {})
        stats = load_json(d / "reference.stats.json", {})
        verdict = load_json(d / "verdict.json", {})
        rows.append({
            "id": d.name,
            "dir": str(d),
            "kernel": meta.get("kernel"),
            "processor": meta.get("processor"),
            "updated": meta.get("updated", 0),
            "vgpr": stats.get("vgpr"),
            "occupancy": stats.get("occupancy"),
            "instructions": stats.get("instructions"),
            "candidate": next((f for f in CANDIDATE_FILES if (d / f).exists()), None),
            "best": (d / "best").is_dir(),
            "last_used": verdict.get("used"),
        })
    return rows


def clear_candidate(session: Path) -> None:
    for name in CANDIDATE_FILES:
        (session / name).unlink(missing_ok=True)
