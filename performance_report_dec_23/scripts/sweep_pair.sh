#!/usr/bin/env bash
# Alternate pinned-vs-tip runs of a per-config sweep bench in fresh processes (no shim:
# TRITON_AMD_CODEGEN_PATH points straight at each plugin). Usage: sweep_pair.sh bench.py tag rounds
set -uo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
T="$(cd "$HERE/../.." && pwd)"
declare -A LIB=([pin]="$T/llvm-project-amd/install-triton-amd-codegen/lib/libtriton_amd_codegen.so"
                [tip]="$T/llvm-project-latest/install-triton-amd-codegen/lib/libtriton_amd_codegen.so"
                [patched]="$T/llvm-project-patched/install-triton-amd-codegen/lib/libtriton_amd_codegen.so")
VARIANTS=(${VARIANTS:-pin tip})
for r in $(seq 1 "${3:-3}"); do
  for v in "${VARIANTS[@]}"; do
    cache=$(mktemp -d /tmp/sweep-cache.XXXXXX)
    TRITON_CACHE_DIR=$cache TRITON_AMD_CODEGEN_PATH="${LIB[$v]}" python "$1" 2>&1 | grep '^JSON:' | sed 's/^JSON://' \
      > "$HERE/data/sweep/$2.$v.r$r.json"
    rm -rf "$cache"; echo "round $r $v done"
  done
done
