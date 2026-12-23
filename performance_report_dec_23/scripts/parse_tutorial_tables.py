#!/usr/bin/env python3
"""Parse the perf_report tables the tutorials print and pair ref vs cand.

Writes data/tutorials/tables.csv (one row per tutorial/table/x/column) and prints
a per-table summary of the Triton columns: geometric-mean cand/ref ratio and range.
Only Triton columns depend on the codegen library; Torch columns are a noise check.
"""

import csv
import math
import re
import sys
from pathlib import Path

DATA = Path(__file__).resolve().parents[1] / "data" / "tutorials"


def parse(log: Path):
    tables, name, header = {}, None, None
    for line in log.read_text(errors="replace").splitlines():
        if re.match(r"^[\w.=\-]+:$", line.strip()) and not line.startswith(" "):
            name, header = line.strip()[:-1], None
            continue
        if name and header is None and line.strip() and not re.match(r"^\d", line.strip()):
            header = re.split(r"\s{2,}", line.strip())
            tables[name] = {"header": header, "rows": []}
            continue
        m = re.match(r"^\d+\s+(.*)$", line)
        if name and header and m:
            vals = m.group(1).split()
            try:
                tables[name]["rows"].append([float(v) for v in vals])
            except ValueError:
                pass
        elif name and header and line.strip() and not m:
            name, header = None, None
    return tables


def main():
    out = []
    summary = []
    for ref_log in sorted(DATA.glob("*.ref.log")):
        tut = ref_log.name[:-len(".ref.log")]
        cand_log = DATA / f"{tut}.cand.log"
        if not cand_log.exists():
            continue
        ref, cand = parse(ref_log), parse(cand_log)
        for tname, rt in ref.items():
            ct = cand.get(tname)
            if not ct or not rt["rows"]:
                continue
            hdr = rt["header"]
            nx = len(hdr) - (len(rt["rows"][0]) - 0)  # header may include x columns
            xcols = len(rt["rows"][0]) - (len(hdr) - 1) if len(hdr) - 1 < len(rt["rows"][0]) else 1
            for ci in range(len(rt["rows"][0])):
                col = hdr[ci] if ci < len(hdr) else f"col{ci}"
                if ci < xcols:
                    continue
                ratios = []
                for rr, cr in zip(rt["rows"], ct["rows"]):
                    x = "x".join(f"{v:g}" for v in rr[:xcols])
                    if rr[ci] and cr[ci]:
                        r = cr[ci] / rr[ci]
                        ratios.append(r)
                        out.append([tut, tname, x, col, rr[ci], cr[ci], r])
                if ratios:
                    g = math.exp(sum(math.log(r) for r in ratios) / len(ratios))
                    summary.append((tut, tname, col, g, min(ratios), max(ratios), len(ratios)))
            del nx
    with open(DATA / "tables.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["tutorial", "table", "x", "column", "ref", "cand", "cand_over_ref"])
        w.writerows(out)
    for tut, tname, col, g, lo, hi, n in summary:
        tag = "" if "Triton" in col or "triton" in col.lower() else "   (non-Triton column: noise check)"
        print(f"{tut:<26} {tname[:58]:<58} {col[:24]:<24} geomean x{g:.3f}  [{lo:.3f}..{hi:.3f}] n={n}{tag}")


if __name__ == "__main__":
    sys.exit(main())
