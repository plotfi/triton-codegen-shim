#!/usr/bin/env bash
# Measurement queue A (GPU 0): interleaved trials, see scripts/measure.py.
set -u
R=/home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23
W=/home/plotfi/TRITON_AMD/shim-work
export PYTHONPATH=$R/../python HIP_VISIBLE_DEVICES=0
export SHIM_CANDIDATE_LIB=/home/plotfi/TRITON_AMD/triton/llvm-project-latest/install-triton-amd-codegen/lib/libtriton_amd_codegen.so
M="python $R/scripts/measure.py"
# 1. softmax pin vs tip across N
for n in 1024 2048 4736; do
  SHIM_WORKDIR=$W/dec23-measure SOFTMAX_N=$n $M $R/benches/softmax.py --config pin=reference --config tip=candidate_lib \
    --trials 7 --out $R/data/measure/softmax_N$n.pin_vs_tip.json | tail -2
done
# 2. matmul: pin vs Triton mfma-schedule hint vs Claude attempt-1 schedule vs tip
SHIM_WORKDIR=$W/dec23-measure-claude1 $M $R/benches/matmul.py --config pin=reference --config claude1=candidate \
  --config hint=reference:MATMUL_SCHEDULE_HINT=mfma-schedule --config tip=candidate_lib --trials 7 \
  --out $R/data/measure/matmul.pin_claude1_hint_tip.json | tail -4
# 3. softmax fdiv ablations re-measured (N=8192)
for t in shared-rcp-div2 arcp-div; do
  SHIM_WORKDIR=$W/dec23-ablations/$t $M $R/benches/softmax.py --config pin=reference --config $t=candidate \
    --trials 7 --out $R/data/measure/softmax_N8192.$t.json | tail -2
done
