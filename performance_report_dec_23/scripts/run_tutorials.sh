#!/usr/bin/env bash
# Phase 1: run every Triton tutorial twice through the shim on one GPU:
#   ref  = SHIM_MODE=passthrough                 (pinned AMD LLVM 1cc81891, the reference)
#   cand = SHIM_MODE=compare, SHIM_RETURN=candidate (upstream LLVM tip build; reference still
#          compiled alongside so every kernel gets compare.json with static deltas)
# Usage: run_tutorials.sh [tutorial-glob]   (env: GPU=0, WORK=session workdir)
set -uo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SHIM_REPO="$(cd "$HERE/.." && pwd)"
TRITON="$(cd "$SHIM_REPO/.." && pwd)"
OUT="$HERE/data/tutorials"
export SHIM_WORKDIR="${WORK:-/home/plotfi/TRITON_AMD/shim-work/dec23-tutorials}"
export TRITON_AMD_CODEGEN_PATH="$SHIM_REPO/build/libtriton_amd_codegen_shim.so"
export SHIM_CANDIDATE_LIB="$TRITON/llvm-project-latest/install-triton-amd-codegen/lib/libtriton_amd_codegen.so"
# ROCR_VISIBLE_DEVICES, not HIP_VISIBLE_DEVICES: Proton (tutorial 09) rejects the latter.
export ROCR_VISIBLE_DEVICES="${GPU:-0}" MPLBACKEND=Agg TRITON_DEFAULT_FP_FUSION=1
mkdir -p "$OUT" "$SHIM_WORKDIR"
cd "$TRITON/python/tutorials"
for t in ${1:-[01]*.py}; do
  name="${t%.py}"
  args=()
  [[ $name == 10-block-scaled-matmul ]] && args=(--format mxfp4 --bench)  # AMD supports mxfp4 only
  for variant in ref cand; do
    if [[ $variant == ref ]]; then mode=(SHIM_MODE=passthrough); else mode=(SHIM_MODE=compare SHIM_RETURN=candidate); fi
    cache="$(mktemp -d /tmp/shim-tut-cache.XXXXXX)"
    start=$(date +%s)
    env "${mode[@]}" TRITON_CACHE_DIR="$cache" SHIM_EVENT_LOG="$OUT/$name.$variant.events.jsonl" \
      timeout 2400 python "$t" "${args[@]}" > "$OUT/$name.$variant.log" 2>&1
    rc=$?
    echo "$name $variant exit=$rc seconds=$(( $(date +%s) - start ))" | tee -a "$OUT/status.txt"
    rm -rf "$cache"
  done
done
