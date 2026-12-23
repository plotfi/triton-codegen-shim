# AMD codegen experiments on the Triton tutorials — 2026-12-23

This report covers experiments on gfx950 run through **triton-codegen-shim**
(`libtriton_amd_codegen_shim.so`). The shim sits between Triton and its AMD codegen plugin.

- **Reference (pin):** Triton's pinned AMD LLVM, `triton-lang/llvm-project@1cc81891` (build 1,
  `llvm-project-amd`).
- **Comparison object (tip):** `llvm-project-latest/install-triton-amd-codegen/lib/libtriton_amd_codegen.so`,
  built from upstream LLVM `0545f668f36a` (2026-12-23).
- **Agents:** Claude and Codex, run through the shim's optimisation loop on hand-picked hot kernels.

LLVM patch proposals are in [`patches/PROPOSALS.md`](patches/PROPOSALS.md). The one finished patch
is [`patches/0001-*.patch`](patches/).

## TL;DR

| # | Finding | Evidence | Status |
|---|---|---|---|
| 1 | **Upstream regression.** `523b615940fa` "[AMDGPU] Only copy SGPR inputs of vector PHIs in SIFixSGPRCopies" makes tutorial-06 FP8 attention fwd **3–5% slower** and FP16 **1.5–2% slower**. | Bisect over 10 steps; reverting it at tip restores 0.999× / 1.003× | Root-caused to post-RA scheduling (#2) |
| 2 | **Root cause.** The post-RA top-down scheduler hoists the consumer of an in-flight global load (the V-tile `ds_write`) right behind the load, which exposes HBM latency. The commit only changed register assignment, which removed the false dependencies that had hidden this. | MIR identical through RA; only `post-mi-sched` differs. Planted `llc` asm: bottom-up post-RA gives 1.008×, the default gives 0.974× | Proposal P2 |
| 3 | `amdgpu-post-ra-direction=bottomup` | **softmax +11–16%**, layernorm +2%, attention d64 +1–4%; **GEMM −2.7%**, attention d128 −1.4% | Needs a targeted heuristic (P2); usable today via `llvm_fn_attrs` |
| 4 | **New LLVM patch 0001:** correctly rounded f32 fdivs that share a denominator share one refined reciprocal, with a guarded fast path and an exact slow path. | softmax N=8192 **1.031× vs pin (SEP)**, tip alone 0.994×; bit-identical; full AMDGPU lit suite passes | Ready for review (with one compile-time follow-up) |
| 5 | Agents found hand-written ISA wins, all bit-identical and stress-checked (50 runs, plus other shapes). | **attention FP16 1.166×** (Claude), **GEMM 1.070×** (Claude), **layernorm 1.043×** (Codex) | Generalised into P3/P4/P5 and T2 |
| 6 | Tip vs pin elsewhere is neutral, except softmax small-N, which is **3–9% faster** with tip (DPP row-reduction combine). | Phase-1 tables plus interleaved re-measurements | — |
| 7 | **Triton plugin bug:** LLVM options that upstream moved to TableGen (e.g. `misched-postra-direction`) are **silently ignored** by `llvm_cl_opts`/`flags` with a tip plugin. | Byte-identical output with and without the flag; `llc` honours it | T1 |

"SEP" (separated) means every interleaved trial of the variant beat every trial of the baseline.

---

## 1. Setup and methodology

### Hardware and software
- Hardware: 2× gfx950 (MI350-class), using GPU0 and GPU1. Each comparison stays on one GPU,
  because the GPUs differ by about 3.5% on the same GEMM.
- Software: Triton `main` at `c68bbcd293` (editable install, `.venv`), torch 2.16.0+rocm10.2.
- The shim was rebuilt with `./build.sh`, and its test suite passes (16 tests).

### Shim modes used
- `passthrough` gives pin output.
- `compare` + `SHIM_RETURN=candidate` + `SHIM_CANDIDATE_LIB=<lib>` gives that library's output.
  It records `reference.s`, `candidate_lib.s` and `compare.json` (ABI and assembler validation,
  stat deltas) for every kernel.
- `candidate` serves an agent's (or a planted) `candidate.s`.

### Timing (`scripts/measure.py`)
- Every trial is a **fresh process** with a fresh Triton cache.
- Configs run **round-robin** (A B C A B C …), 5–7 trials each, with `do_bench` medians.
- The report gives the median of the trial medians, the speedup vs the first config,
  "SEPARATED", and whether outputs are **bit-identical** to the first config.
- Single-shot tutorial tables are only screening data. Their noise is about ±2%, and tens of
  percent on small or bimodal kernels (§6).

### Benches (`benches/`)
Kernels are copied verbatim from the tutorials, at a fixed shape and config:

| bench | kernel | shape and config |
|---|---|---|
| `softmax.py` | tutorial 02 | fp32, M=4096, `SOFTMAX_N` |
| `matmul.py` | tutorial 03 | fp16 4096³, 256x256x64 |
| `layernorm.py` | tutorial 05 fwd | fp16 4096x8192 |
| `attention.py` | tutorial 06 fwd | `ATTN_DTYPE`, `ATTN_HEAD_DIM`, `ATTN_CAUSAL`; `ATTN_CONFIG=128,64,4` pins the tiling |

---

## 2. Phase 1: every tutorial, pin vs tip

`scripts/run_tutorials.sh` ran each tutorial twice, once with the pin and once with tip, plus a
static compare of every compiled kernel (`data/tutorials/`).

**Runs.**
- All tutorials run with both pin and tip, except tutorial 10's final Proton `show_profile` step.
  That step fails on AMD with `Metric flops is not found`, a harness issue unrelated to codegen.
  Tutorial 10's correctness checks pass and its benchmarks complete with both plugins.
- Tutorial 04 needed `tabulate`, installed into a side `--target` directory.
- Tutorial 09 needs `ROCR_VISIBLE_DEVICES`, because Proton rejects `HIP_VISIBLE_DEVICES`.

**Static.** 143 unique kernels. Tutorial 09's 48 sessions appear twice in
`compare_summary.md`, because its first, failed run used the old session key (§7).
- **0 invalid candidates.** Every tip output passes ABI-metadata and assembler validation.
- The largest changes:
  - `softmax_kernel`: −313 instructions over 8 variants, from DPP-combined row reductions.
    One variant goes from 89 to 104 VGPRs, and its occupancy from 5 to 4.
  - `_attn_bwd`: one variant has +287 instructions.
- `matmul_kernel`: 50 of 64 variants are byte-identical.

**Performance** (`data/tutorials/perf_ratio_summary.txt`; tip/pin geomean of the tutorial's own
tables; non-Triton columns are the noise check):

| tutorial | Triton tip/pin | notes |
|---|---|---|
| 01 vector-add | 1.007 | Torch column 1.006, so this is noise |
| 02 softmax | 1.017 | small N 3–7% faster; see §3 |
| 03 matmul fp16 / fp8 | 0.998 / 0.995 | neutral |
| 05 layer-norm bwd | 1.000 | neutral |
| 06 attention FP8 fwd d64 | **0.978–0.979** | the regression in §4 |
| 06 attention d128 bwd causal | 0.976–0.977 | not investigated further |
| 08 grouped GEMM | 0.995–0.997 | neutral |
| 09 persistent matmul | see §6 | a false alarm |

## 3. Interleaved pin vs tip (and patch 0001)

`data/measure/*.json`, GPU0:

| bench | tip vs pin | patched (tip + 0001) vs pin |
|---|---|---|
| softmax N=1024 | **1.027–1.035 SEP** | 1.032 SEP |
| softmax N=2048 | 1.002 | — |
| softmax N=4736 | **1.094 SEP** | — |
| softmax N=8192 | 0.994 | **1.031 SEP** |
| GEMM 256x256x64 | 0.999 | — |
| attention FP8 d64 | **0.953–0.955 SEP** | 0.954 SEP |
| attention FP16 d64 | 0.981 | 0.985 SEP |

Notes:
- Triton's opt-in `schedule_hint="mfma-schedule"` gives 0.997× on the GEMM.
- Softmax's tip gain at small N comes from upstream's DPP combine (`v_max_f32_dpp` row reductions).
- At N=8192 the reduction is not the bottleneck and tip is neutral. Patch 0001 then adds about
  3.7% over tip. It replaces the per-element `v_div_scale`/`div_fmas`/`div_fixup` chains of the
  normalisation (156 of the kernel's 162 fdivs share one denominator) with one shared
  reciprocal refinement.

## 4. The upstream FP8 attention regression

**Bisect.**
- Search space: `git bisect run` from `293a85c0` (good, the pin's upstream base, 0.998×) to
  `0545f668` (bad, 0.953×), restricted to `llvm/lib/Target/AMDGPU`, `llvm/lib/CodeGen` and
  `llvm/include/llvm/CodeGen`.
- Each step builds the plugin and runs 3 interleaved trials vs pin (`scripts/bisect_step.sh`),
  and marks the commit bad below 0.975×.
- Results were cleanly bimodal: good commits measured 0.994–1.003× and bad ones 0.946–0.959×
  (`data/bisect/steps.txt`, `bisect_log.txt`).
- First bad commit: **`523b615940fa`**.

**Confirmation** (`data/revert/attention_*.json`; the revert is branch `tip-revert-523b6159`
in `llvm-project-patched`, with test conflicts resolved to HEAD):

| plugin | FP8 | FP16 |
|---|---|---|
| parent `ca41fe00` | 0.999 | 1.001 |
| `523b6159` | 0.973 SEP | 0.982 SEP |
| tip | 0.970 SEP | 0.985 SEP |
| **tip with the commit reverted** | **0.999** | **1.003** |

**Root cause** (`data/revert/asm/`; `llc` reproduces the plugin output exactly):
- After `si-fix-sgpr-copies`, 36 latch `COPY ..., implicit $exec` are gone, as the commit
  intends. They include the `m_i`/`l_i` loop PHIs.
- After the pre-RA `machine-scheduler` and greedy RA, **the loop body has the same instruction
  order** with and without the commit. Only register assignment differs.
- After `post-mi-sched`, tip has hoisted the V-tile `ds_write_b128` from about 120 instructions
  after its `buffer_load_dwordx4` to 11 instructions after it. `si-insert-waitcnts` then puts
  `s_waitcnt vmcnt(0)` there.
- In the reverted build, register reuse created anti-dependencies that kept the store after the
  softmax math, where the load latency was hidden.

**Proof by planting** `llc`-built assembly as shim candidates
(`data/postra/attention_fp8_llc_planted.json`), FP8 vs pin:

| tip llc variant | result |
|---|---|
| default | 0.974 SEP |
| revert of the commit | 1.004 |
| `-misched-postra-direction=bottomup` | **1.008** |
| `-enable-post-misched=false` | 1.007 |

So the commit is correct in itself, and it exposes a post-RA scheduling weakness. The bug to fix
is the scheduler's; see P2.

## 5. Post-RA scheduling direction across kernels

The per-function attribute `amdgpu-post-ra-direction=bottomup` is honoured by both plugins. It was
injected with `scripts/fnattr_site/sitecustomize.py` (`EXTRA_LLVM_FN_ATTRS`; data in
`data/postra/*_fnattr.json` and `data/postra/{softmax*,matmul,layernorm,attn_*}.json`):

| kernel | pin+bu | tip+bu | tip |
|---|---|---|---|
| softmax N=1024 | **1.110 SEP** | **1.163 SEP** | 1.032 SEP |
| softmax N=8192 | 1.025 SEP | 1.009 | 1.014 SEP |
| layernorm fwd | 1.021 SEP | 1.025 SEP | 1.000 |
| attention FP16 d64 | **1.038 SEP** | **1.036 SEP** | 0.982 SEP |
| attention FP8 d64 | 1.011 SEP | 1.009 SEP | 0.977 SEP |
| attention FP16 d64 causal | 0.995 SEP | 0.996 SEP | 0.999 |
| attention FP16 d128 (autotuned) | 0.986 | 0.987 | 0.991 SEP |
| GEMM 256x256x64 | **0.973 SEP** | 0.973 SEP | 0.998 |

All values are vs pin, and every output is bit-identical. Bottom-up wins wherever a VMEM result
feeds LDS or a reduction late in the region. It loses on the GEMM, whose top-down interleaving
of LDS-direct loads with MFMAs matters. So the right fix is a VMEM-consumer heuristic in the GCN
post-RA strategy, not a new default (P2). Until then, Triton could emit the attribute for reduction
kernels.

## 6. Tutorial 09: a false alarm, and a noise lesson

In the single-shot tutorial run, tutorial 09's `matmul_kernel` at 8192×8192×512 reported 508 TFLOPS
with the pin and 409 with tip. hipBLAS was flat, 811 vs 809. A per-config sweep in fresh,
alternating processes (`benches/persistent_matmul_sweep.py`, `scripts/sweep_pair.sh`,
`data/sweep/`) showed:
- 20 of 24 configs compile to **byte-identical** code. For the best config
  (BN128/BK64/s2/w4), even the **HSACO is byte-identical**.
- That config still measured 0.949× when pin ran first in each round, and 0.993× with the order
  reversed. Its timing is **bimodal**, 0.133 vs 0.139 ms, for the same binary. The tutorial's gap
  is autotuner selection noise on top of that.
- `matmul_kernel_persistent`: tip is neutral or slightly better, 0.996–1.023×; 3 configs are
  SEP-faster.

Lesson: on sub-0.2 ms kernels, a ~5% difference between identical binaries is possible. Only
interleaved, multi-trial, order-balanced data counts. For identical code, the shim's
`compare.json` "identical" flag is the quickest sanity check.

## 7. Agent experiments

Each agent got one session from the shim: `input.ll`, `reference.s`, options and stats, plus
`FEEDBACK.md` from earlier attempts. The shim's `optimize` loop:
1. Statically validates each `candidate.s` (ABI metadata plus the reference assembler).
2. Diff-runs it against the reference: outputs must be bit-identical (or `allclose`) to pin.
3. Times it, and keeps the best.

Artifacts for every attempt (`candidate.s`, the agent's notes, records) are in `data/agents/`.

| kernel | agent | best | interleaved vs pin | what it did |
|---|---|---|---|---|
| attention FP16 fwd d64, 128x64x4 | Claude | attempt 3 | **1.166× SEP** (1: 1.120, 2: 1.154) | 1: 130→128 VGPRs so occupancy goes 3→4 (`op_sel_hi` splat for `v_pk_mul_f32`, constant 64-bit pair fold). 2: V-tile loads hoisted to the loop top (the §4 latency, by hand). 3: K0/K1/V moved to disjoint LDS regions, so barriers per iteration go 6→2 |
| GEMM 256x256x64 fp16 | Claude | attempt 2 | **1.070× SEP** (1: 1.025) | 1: LDS reads in MFMA-consumption order. 2: cross-iteration LDS software pipelining, 254 VGPRs, still 2 waves |
| layernorm fwd 4096x8192 | Codex | attempt 2 | **1.043× SEP** | Variance-pass global loads hoisted above the LDS reduction (its fences are MMRA-local), plus a uniform N==8192 one-pass path (other N take the general path) |

**Correctness checks beyond the loop's own diff-test** (`data/stress/`, and §"other shapes" below):
- 50 repeated in-process runs each, compared with a fresh reference: **0 mismatches** for all three bests.
- The same candidates served at **other runtime shapes**, with the shim using the stored
  `candidate.s`:
  - attention N_CTX ∈ {1024, 2048, 8192}
  - layernorm N ∈ {6144, 8000, 8192}
  - GEMM {2048³, 4096²×1024, 8192×4096×4096}

  All give **0 mismatches** (5, 5 and 3 runs per shape). The candidates are therefore not
  specialised to the timed shape; where an agent added a fast path (Codex, N==8192), it falls
  back correctly.

Each agent win corresponds to a compiler proposal:
- attention 2 and layernorm → P2/P3
- attention 1 → P4
- GEMM → P5
- attention 3 → Triton T2

## 8. LLVM patch 0001: shared-denominator fdiv

See `patches/PROPOSALS.md#p1` and the patch itself. In summary:
- Inside `AMDGPUCodeGenPrepare`, precise f32 fdivs in a block are grouped by denominator.
- One `rcp` plus one refinement is shared across the group.
- Each numerator gets LLVM's own two-correction FMA sequence on a guarded fast path
  (2^-45 ≤ |x| ≤ 2^45, IEEE denormal mode only).
- A uniform branch goes to the original fdivs otherwise.

It is bit-identical on every bench. The full `llvm/test/CodeGen/AMDGPU` suite (5444 tests) passes,
after regenerating `repeated-divisor.ll` and `llc-pipeline.ll`; the two exceptions only lack tools in
the partial build. The open review item: the legacy pass no longer preserves DomTree and LoopInfo.

The IR-level ablations behind it are in `data/ablations/`:
- `shared-rcp-div2` (the same arithmetic as the patch): −179 instructions in softmax, bit-identical.
- `arcp-div`: −327 instructions, but not bit-exact (9e-10).
- `fast-exp2`: zero code change, because `lowerFEXP2` ignores `afn` (P6).

## 9. Shim changes made during this work

These are uncommitted in the `triton-codegen-shim` working tree.

1. **Session keys ignore debug info.**
   - Problem: editing a bench file moved kernel source lines. That changed the bitcode, and so the
     session key, so agent candidates were silently "not-used" (the loop's attempts 2–3 on the
     GEMM).
   - Fix: keys are now computed from canonical bitcode (`StripDebugInfo`, with source-file and
     module ids cleared).
   - New test: `test_session_key_ignores_source_locations`.
2. **`SHIM_CANDIDATE_FLAGS`.**
   - Appends LLVM options to the candidate library's compile only. The candidate has its own
     `cl::opt` registry, so the reference compile is unaffected.
   - The flags are part of the shim's revision (the Triton cache key) and are recorded in
     `compare.json`.
   - New test: `test_candidate_flags_reach_compare_report`.
   - Caveat T1: the plugin drops TableGen-declared options.
3. **Report tooling** in `scripts/`:
   - `measure.py`: interleaved timing.
   - `plant_candidate.py`: serves any `.s` as a candidate in a fresh, correctly keyed session.
   - `ablate.py`: IR transforms compiled by the reference.
   - `stress.py`, `bisect_step.sh`, `sweep_pair.sh`.
   - `fnattr_site/`: injects LLVM function attributes into benches.

## 10. Caveats

- **Noise.** Single-shot numbers vary by ±2%. Some kernels are bimodal by about 5% for identical
  binaries (§6). Absolute times drift by up to about 4% between sessions; for example, attention
  FP16 pin measured 0.94–0.96 ms. Ratios inside one interleaved run are the reliable quantity.
- **GPU-to-GPU differences.** GPU0 and GPU1 differ by about 3.5%. Each table comes from one GPU:
  GPU0 for §3–5, GPU1 for the agent re-measure and the stress checks.
- **Concurrent load.** A few runs overlapped LLVM builds on the host. Kernel timing was not
  visibly affected; pin medians were stable across those runs.
- **Autotuned benches** (attention d128, tutorial tables) can pick different configs per variant.
  The pinned-config benches avoid this.
- **Static validation** checks the ABI and the assembler, not semantics. Agent candidates were
  accepted only after bit-identical diff-runs, 50× stress runs and other-shape runs, which is
  evidence, not proof.
- **Lit coverage.** Patch 0001 passes the AMDGPU CodeGen lit directory, not all of `check-llvm`.
  Tests outside `CodeGen/AMDGPU` with repeated same-denominator f32 fdivs (e.g. under
  `Transforms/`) were not run.

## 11. Layout and reproduction

```
benches/        bench modules (run(), bench()) used by diffrun/measure
scripts/        run_tutorials.sh, measure.py, plant_candidate.py, ablate.py, stress.py,
                bisect_step.sh, sweep_pair.sh, summarize_compare.py, parse_tutorial_tables.py,
                fnattr_site/
data/tutorials  phase-1 logs, compare_summary.{md,json}, tables.csv, perf_ratio_summary.txt
data/measure    interleaved pin-vs-tip-vs-patched / agent re-measurements
data/bisect     bisect steps, per-step results, bisect log
data/revert     parent/bad/tip/tip-revert measurements and ISA/MIR evidence
data/postra     post-RA direction experiments
data/sweep      tutorial-09 per-config sweeps (+ byte-identical HSACO check)
data/agents     every agent attempt: candidate.s, notes, records; BEST
data/stress     50-run stress results
patches/        0001 patch, PROPOSALS.md, repro/ (attention IR for P2)
```

To reproduce a measurement, use the env from `/home/plotfi/TRITON_AMD/env.sh`, with
`PYTHONPATH=../python`:

```
HIP_VISIBLE_DEVICES=0 ATTN_DTYPE=fp8 ATTN_CONFIG=128,64,4 \
python scripts/measure.py benches/attention.py --trials 5 --out /tmp/r.json \
  --config pin=reference \
  --config tip=candidate_lib:SHIM_CANDIDATE_LIB=<llvm-project-latest plugin>
```

LLVM trees used (all scratch `git clone --shared` copies; `llvm-project-latest` itself was not
modified):

| tree | content |
|---|---|
| `llvm-project-patched` | branch `amdgpu-shared-denominator-fdiv` (patch 0001); branch `tip-revert-523b6159` |
| `llvm-project-base293` | the bisect, at `293a85c0` |
| `/home/plotfi/TRITON_AMD/shim-work/plugins/` | plugins for parent, bad commit, tip-revert and patched, plus their `llc` builds |
