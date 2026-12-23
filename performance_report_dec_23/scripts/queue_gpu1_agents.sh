#!/usr/bin/env bash
# Agent loops (GPU 1), sequential so their timing runs never overlap.
set -u
R=/home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23
export PYTHONPATH=$R/../python HIP_VISIBLE_DEVICES=1 SHIM_WORKDIR=/home/plotfi/TRITON_AMD/shim-work/dec23-agents2
O="python -m triton_codegen_shim optimize"
$O $R/benches/layernorm.py --agent codex --iterations 3 --rep 300 --timeout 2400 > $R/data/agents/layernorm.codex.log 2>&1
ATTN_DTYPE=fp16 ATTN_CONFIG=128,64,4 $O $R/benches/attention.py --agent claude --iterations 3 --rep 200 --timeout 2700 \
  > $R/data/agents/attention_fp16.claude.log 2>&1
