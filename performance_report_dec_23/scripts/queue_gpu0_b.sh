#!/usr/bin/env bash
# Measurement queue B (GPU 0). Every comparison is interleaved on one GPU (measure.py).
set -u
R=/home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23
W=/home/plotfi/TRITON_AMD/shim-work
T=/home/plotfi/TRITON_AMD/triton
export PYTHONPATH=$R/../python HIP_VISIBLE_DEVICES=0
TIP=$T/llvm-project-latest/install-triton-amd-codegen/lib/libtriton_amd_codegen.so
PATCHED=$T/llvm-project-patched/install-triton-amd-codegen/lib/libtriton_amd_codegen.so
M="python $R/scripts/measure.py"
A=$W/dec23-agents/matmul_kernel-gfx950-5bd25e5160ca1e1c/attempts

# 1. matmul: Claude's attempts, planted into sessions keyed by the current bench
python $R/scripts/plant_candidate.py $R/benches/matmul.py matmul_kernel $A/001/candidate.s $W/dec23-plant-claude1 | tail -1
python $R/scripts/plant_candidate.py $R/benches/matmul.py matmul_kernel $A/002/candidate.s $W/dec23-plant-claude2 | tail -1
SHIM_WORKDIR=$W/dec23-measure $M $R/benches/matmul.py --trials 7 --out $R/data/measure/matmul.B.json \
  --config pin=reference \
  --config claude1=candidate:SHIM_WORKDIR=$W/dec23-plant-claude1 \
  --config claude2=candidate:SHIM_WORKDIR=$W/dec23-plant-claude2 \
  --config hint=reference:MATMUL_SCHEDULE_HINT=mfma-schedule \
  --config tip=candidate_lib:SHIM_CANDIDATE_LIB=$TIP | tail -5

# 2. softmax: pin vs tip vs tip+shared-denominator-fdiv patch
for n in 1024 8192; do
  SHIM_WORKDIR=$W/dec23-measure SOFTMAX_N=$n $M $R/benches/softmax.py --trials 7 --out $R/data/measure/softmax_N$n.B.json \
    --config pin=reference --config tip=candidate_lib:SHIM_CANDIDATE_LIB=$TIP \
    --config patched=candidate_lib:SHIM_CANDIDATE_LIB=$PATCHED | tail -3
done

# 3. attention fwd (pinned tiling 128x64, 4 warps): pin vs tip vs patched
for dt in fp8 fp16; do
  SHIM_WORKDIR=$W/dec23-measure ATTN_DTYPE=$dt ATTN_CONFIG=128,64,4 $M $R/benches/attention.py --trials 5 --rep 200 \
    --out $R/data/measure/attention_$dt.B.json --config pin=reference --config tip=candidate_lib:SHIM_CANDIDATE_LIB=$TIP \
    --config patched=candidate_lib:SHIM_CANDIDATE_LIB=$PATCHED | tail -3
done
