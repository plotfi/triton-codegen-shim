#!/usr/bin/env bash
# git bisect run helper: is FP8 attention fwd (tutorial 06, pinned tiling) >2.5% slower than the
# pinned AMD LLVM when compiled by the codegen plugin built at the current commit?
#   exit 0 = good, 1 = bad, 125 = skip (build failure)
set -u
CLONE=$(pwd)
R=/home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23
SHA=$(git rev-parse --short=12 HEAD)
LOG=$R/data/bisect/step-$SHA.log
mkdir -p $R/data/bisect
REV="bisect-$SHA" ./build-triton-amd-codegen.sh > $LOG 2>&1 || { echo "$SHA build-failed" >> $R/data/bisect/steps.txt; exit 125; }
source /home/plotfi/TRITON_AMD/env.sh
export PYTHONPATH=$R/../python HIP_VISIBLE_DEVICES=0 SHIM_WORKDIR=/home/plotfi/TRITON_AMD/shim-work/dec23-bisect \
       ATTN_DTYPE=fp8 ATTN_CONFIG=128,64,4
python $R/scripts/measure.py $R/benches/attention.py --trials 3 --rep 200 --out $R/data/bisect/step-$SHA.json \
  --config pin=reference --config cand=candidate_lib:SHIM_CANDIDATE_LIB=$CLONE/install-triton-amd-codegen/lib/libtriton_amd_codegen.so \
  >> $LOG 2>&1 || exit 125
S=$(python3 -c "import json;print(json.load(open('$R/data/bisect/step-$SHA.json'))['summary']['cand']['speedup_vs_pin'])")
echo "$SHA $(git log -1 --format=%cs HEAD) speedup=$S" >> $R/data/bisect/steps.txt
python3 -c "import sys; sys.exit(1 if $S < 0.975 else 0)"
