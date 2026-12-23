#!/usr/bin/env python3
"""Deterministic stand-in for claude/codex, used by the tests.

Runs in a session directory (cwd) like a real agent. FAKE_AGENT_MODE selects
what it writes:
  nop        candidate.s = reference.s + an s_nop at kernel entry (valid, equivalent)
  break-abi  candidate.s with a different kernarg segment size (must be rejected)
  bad-asm    candidate.s with an invalid instruction (must be rejected)
  ll         candidate.ll = input.ll unchanged (valid, equivalent)
  wrong      candidate.ll with every fadd turned into fsub (valid, WRONG results)
  none       writes only opportunities.md
"""

import os
import re
import sys
from pathlib import Path

mode = os.environ.get("FAKE_AGENT_MODE", "nop")
here = Path(".")
ref = (here / "reference.s").read_text()
kernel = os.environ.get("SHIM_KERNEL", "")


def with_entry_nop(asm: str) -> str:
    lines = asm.splitlines(keepends=True)
    for i, line in enumerate(lines):
        if re.match(rf"^{re.escape(kernel)}:", line):
            lines.insert(i + 1, "\ts_nop 0\n")
            return "".join(lines)
    sys.exit(f"kernel label {kernel}: not found")


if mode == "nop":
    (here / "candidate.s").write_text(with_entry_nop(ref))
elif mode == "break-abi":
    (here / "candidate.s").write_text(re.sub(r"(\.kernarg_segment_size:\s*)(\d+)",
                                             lambda m: m.group(1) + str(int(m.group(2)) + 8), ref, count=1))
elif mode == "bad-asm":
    (here / "candidate.s").write_text(with_entry_nop(ref).replace("\ts_nop 0\n", "\tv_definitely_not_an_op v0\n"))
elif mode == "ll":
    (here / "candidate.ll").write_text((here / "input.ll").read_text())
elif mode == "wrong":
    (here / "candidate.ll").write_text(re.sub(r"\bfadd\b", "fsub", (here / "input.ll").read_text()))
elif mode == "none":
    (here / "opportunities.md").write_text("nothing safe found\n")
else:
    sys.exit(f"unknown FAKE_AGENT_MODE {mode}")
(here / "candidate.notes.md").write_text(f"fake agent, mode {mode}\n")
print(f"fake agent wrote mode={mode}")
