# LLVM AMDGPU (and Triton) patch proposals from the Dec 23 experiments

All of these come out of experiments run through `triton-codegen-shim` on gfx950 (MI350-class).
Each item lists its evidence and how ready it is. Only **P1** is a finished patch
(`0001-*.patch`). The rest are proposals with reproducers, measurements, or a pointer to an
agent-written assembly candidate that shows the transformation by hand.

Measurement notation: each number is a median over 5–7 interleaved fresh-process trials of
`triton.testing.do_bench`. "SEP" means every trial of the variant beat (or lost to) every
trial of the baseline. Single runs are noisy to about ±2% (see the README caveats).

---

## P1. Share the reciprocal refinement of correctly rounded f32 fdivs with a common denominator (implemented)

`0001-AMDGPU-Share-the-reciprocal-refinement-of-correctly-.patch` is against upstream
`0545f668f36a`, as branch `amdgpu-shared-denominator-fdiv` in `llvm-project-patched`.

**Problem.** `softmax`, `layernorm` and `attention` normalise a vector by one scalar. The IR has
N precise `fdiv float %x_i, %d`. Each one lowers to the full IEEE sequence: `v_div_scale` ×2,
`v_rcp`, 4–5 FMAs, `v_div_fmas`, `v_div_fixup`, plus mode-register toggles for denormals.
`AMDGPUCodeGenPrepare` cannot share any of it, because each expansion scales by its own numerator.

**Patch.** For f32 fdivs with no fast-math flags, no `!fpmath`, and IEEE f32 denormals, in
non-strictfp functions, `AMDGPUCodeGenPrepare` groups the fdivs in each block by denominator (minimum
group size `-amdgpu-codegenprepare-shared-fdiv-min-group`, default 2). It emits one guarded fast
path for the group:
- `r = rcp(d)`, refined once with two FMAs and shared.
- Per numerator: a correctly rounded quotient using LLVM's own two-correction FMA sequence.
- The fast path runs only when 2^-45 ≤ |d| ≤ 2^45 (and the same for the numerators), so no
  intermediate can overflow, underflow or go denormal. It also handles n == 0 via `select`.
- Otherwise a uniform branch goes to a slow block holding clones of the original fdivs. That
  keeps exact IEEE semantics, including signed zeros, inf and nan, and denormal inputs.

**Evidence.**
- softmax (fp32, M=4096): 156 of 162 fdivs in the kernel share a denominator, and its outputs are
  bit-identical. At N=8192 the patch measures **1.031× vs pin (SEP)**, while unpatched tip is 0.994×.
  At N=1024 it is 1.032× vs tip's 1.027× (`data/measure/softmax_N*.B.json`).
- The IR-level ablation (`scripts/ablate.py shared-rcp-div2`) gives −179 instructions in softmax,
  bit-identical, so the effect is not specific to one kernel.
- Attention (1280 shared fdivs, all in the epilogue) and layernorm (12 of 18) are neutral: their
  fdivs are not in the hot loop.

**Tests.**
- New lit test `amdgpu-codegenprepare-fdiv-shared-denominator.ll` covers the opt pipeline, the
  option-off case, the ftz case (via `denormal_fpenv`) and the ISA (slow and join blocks,
  `v_div_fixup` only on the slow path).
- Regenerated: `repeated-divisor.ll`. Only its precise-f32 functions change, and they now show
  the shared fast path; the arcp, f16 and f64 cases are untouched. `llc-pipeline.ll` gains
  `Dominator Tree Construction` and `Natural Loop Information` after `AMDGPU IR optimizations`
  (see the notes below).
- **Full `llvm/test/CodeGen/AMDGPU` lit suite (5444 tests): all pass.** The two exceptions
  (`amdgpu-llvm-debuginfo-analyzer.ll`, `lto-lower-module-lds.ll`) fail only because the
  partial build lacks the `llvm-debuginfo-analyzer` and `llvm-lto2` tools.

**Upstreaming notes.** The patch makes the legacy pass's `setPreservesAll` conditional, because
it can now split blocks. This follows the pass's existing precedent for `ExpandDiv64InIR` (and its
`FIXME: Division expansion needs to preserve the dominator tree`). Unlike that option, though, the
new path is on by default at O1 and above, so the legacy pipeline recomputes DomTree and LoopInfo
once per function after the pass, even when nothing was rewritten. Before upstreaming, the
transform should update DT and LI itself, passing a `DomTreeUpdater` and `LoopInfo` to
`SplitBlockAndInsertIfThen`, and declare them preserved. Alternatively it could move to a point
where the CFG is rebuilt anyway. Reviewers may prefer to gate this on uniformity of `d`; the guard branch
is uniform only when `d` is. When `d` is divergent the branch is still correct but may diverge.

---

## P2. Post-RA top-down scheduling hoists consumers of in-flight VMEM loads (root cause of an upstream regression)

**Regression.** Upstream commit **`523b615940fa` "[AMDGPU] Only copy SGPR inputs of vector PHIs in
SIFixSGPRCopies (#226213)"** (2026-11-18) makes the tutorial-06 FP8 attention forward kernel about
3–5% slower on gfx950 and FP16 about 1.5–2% slower. Evidence:
- An automated `git bisect run` over `293a85c048f7..0545f668f36a`, restricted to AMDGPU and
  CodeGen paths (`data/bisect/`), lands on this commit. All 3 commits tested before it measure
  0.99–1.00×; all 7 from it onward measure 0.946–0.959×.

| plugin | FP8 fwd vs pin | FP16 fwd vs pin |
|---|---|---|
| parent `ca41fe006f5a` | 0.999 | 1.001 |
| `523b615940fa` | **0.973 SEP** | **0.982 SEP** |
| tip `0545f668f36a` | **0.970 SEP** | **0.985 SEP** |
| tip + revert of `523b615940fa` | 0.999 | 1.003 |

Outputs are bit-identical in every case (`data/revert/attention_*.json`).

**Mechanism** (`data/revert/asm/`, `patches/repro/attn_fwd_fp8_d64_128x64x4.ll`).
- The commit removes the `COPY ..., implicit $exec` that `legalizeOperands` inserted in the latch
  for AV→VGPR PHI inputs. In this kernel that is 36 copies, including the running max `m_i` and
  sum `l_i`. PHI elimination now inserts those copies instead.
- Through the pre-RA `machine-scheduler` and greedy RA, the loop body has **the same instruction
  order** with and without the commit; only register assignment differs.
- The new assignment removes false (WAR/WAW) dependencies that had pinned the V-tile LDS store
  late in the loop. The **post-RA machine scheduler** (`post-mi-sched`, top-down by default) then
  hoists `ds_write_b128 v76, v[106:109]` about 120 instructions up, to 11 instructions after the
  `buffer_load_dwordx4` that produces `v[106:109]`. `si-insert-waitcnts` then puts an
  `s_waitcnt vmcnt(0)` there, which exposes the full HBM latency before the second QK MFMA.
  Before, the wait sat after the softmax math.

Without the commit, the scheduler made the right choice only by accident.

**Confirmation.** I built the tip candidates with `llc` and planted their assembly through the
shim. FP8 attention vs pin:

| tip llc variant | result |
|---|---|
| default | 0.974 SEP |
| `-misched-postra-direction=bottomup` | **1.008** |
| `-enable-post-misched=false` | 1.007 |
| revert of the commit | 1.004 |

(`data/postra/attention_fp8_llc_planted.json`)

The same hoist exists in the *pinned* compiler's FP16 attention kernel. Claude's attention attempt 2,
"hoist the V tile global loads", is the hand-written fix for it, and bottom-up post-RA scheduling
recovers most of it automatically.

**`amdgpu-post-ra-direction=bottomup` as a function attribute** (supported by both pin and tip;
`data/postra/*.json`):

| kernel | pin+bu vs pin | tip+bu vs pin | tip vs pin |
|---|---|---|---|
| attention fwd FP8 d64, 128x64x4 | 1.011 SEP | 1.009 SEP | 0.977 SEP |
| attention fwd FP16 d64, 128x64x4 | **1.038 SEP** | **1.036 SEP** | 0.982 SEP |
| attention fwd FP16 d64, causal | 0.995 SEP | 0.996 SEP | 0.999 |
| attention fwd FP16 d128 (autotuned) | 0.986 | 0.987 | 0.991 SEP |
| softmax N=1024 | **1.110 SEP** | **1.163 SEP** | 1.032 SEP |
| softmax N=8192 | 1.025 SEP | 1.009 | 1.014 SEP |
| layernorm fwd 4096x8192 | 1.021 SEP | 1.025 SEP | 1.000 |
| GEMM 256x256x64 fp16 4096³ | **0.973 SEP** | 0.973 SEP | 0.998 |

**Proposals, in order of preference.**
1. **Fix the heuristic, not the direction.** In `GCNPostSchedStrategy` (or in a post-RA DAG
   mutation), do not schedule an instruction that reads the result of an outstanding VMEM load
   in the same region before independent work, when the VMEM latency is not yet covered by
   enough cycles. The generic model uses `WriteVMEM` latency (tens of cycles), far below real
   gfx950 HBM latency (hundreds to over a thousand cycles). So top-down "critical path first"
   treats the `ds_write` as ready almost at once. Options:
   - a VMEM-consumer "latest-first" tie-break;
   - a larger effective latency for VMEM→first-use edges in the post-RA DAG on gfx950;
   - a bias against shrinking the distance between a VMEM load and its first use, compared
     with the input order.

   Any of these should take the attention win without the GEMM loss: the GEMM likes top-down
   because it interleaves its LDS-direct loads with its MFMAs.
2. **Report `523b615940fa`'s effect upstream** with the reproducer IR. The commit is correct; it
   only exposes P2. A narrower alternative would keep the latch copy for the PHIs it removes when
   the PHI input's live range extends to an exit-block PHI (the `m_i`/`l_i` pattern), but the
   real bug is the scheduler's.
3. **Triton-level stopgap.** Emit `amdgpu-post-ra-direction=bottomup` for non-MFMA reduction kernels
   (softmax, layernorm: +2–16%), and possibly for FP16/FP8 attention fwd with small head dims. Do
   not emit it for GEMMs. Users can try it today with
   `llvm_fn_attrs="amdgpu-post-ra-direction=bottomup"`.

Reproduce: `llc -O3 -mtriple=amdgpu9.50-amd-amdhsa -mcpu=gfx950 patches/repro/attn_fwd_fp8_d64_128x64x4.ll`,
with and without `-misched-postra-direction=bottomup`. Then look at the second `ds_write_b128` in
`.LBB0_2`.

---

## P3. Allow VMEM loads to be scheduled across LDS-only fences and `s_barrier` (F1)

Two separate agents, working on different kernels, found the same transformation by hand:
- **Codex, layernorm fwd attempt 2:** 1.043× SEP, stress-checked bit-identical. It issues the
  variance-pass global loads before the workgroup's first LDS reduction. The intervening fences
  are `syncscope("workgroup")` with `!mmra !{"amdgpu-synchronize-as","local"}`, so they order
  only LDS. Yet no LLVM scheduler moves a `buffer_load` across them, or across the `s_barrier`
  that follows.
- **Claude, attention fwd FP16 attempt 2:** about +3% over attempt 1. It hoists the V-tile
  `buffer_load`s to the loop top, across the K-phase barriers.

**Proposal.** Model `s_barrier` plus an MMRA-local fence as a barrier for LDS (and for
`ds_*`/`buffer ... lds`) only. The machine-level memory model already knows the address-space set
of the fence, but `SIInstrInfo::isSchedulingBoundary` and the `hasSideEffects`/`mayStore`
modelling of `S_BARRIER` and `ATOMIC_FENCE` make them full barriers in the scheduler DAG. A
DAG mutation that drops the chain edges between those and global/buffer loads to non-LDS
addresses would let the existing schedulers do this. Global *stores* must stay ordered.

---

## P4. gfx950 packed-FP32 operands: use `op_sel_hi` splat instead of materialising pairs, and fold constant 64-bit pairs (F2)

**Claude, attention fwd FP16 attempt 1:** 130 → 128 VGPRs, so occupancy goes from 3 to 4
waves/SIMD. That alone measures **1.120× vs pin, SEP** in the interleaved re-measure (1.065× in the
agent loop's own timing). Two changes:
- `v_pk_mul_f32 v[a:a+1], v[b:b+1], v[s:s+1]`, where `v[s+1] == v[s]` (a scalar broadcast),
  was rewritten to read `v[s:s+1]` with `op_sel_hi:[1,0]` / splat. That frees the duplicate
  register.
- `v_lshl_add_u64 ..., v[66:67]`, where `v[66:67]` is the loop-invariant `{v64|32, 0}`, was
  folded into the immediate form.

**Proposal.**
- Teach `SIFoldOperands` / ISel patterns for `V_PK_*_F32` on gfx950 to select `op_sel_hi`
  replication when both halves of an operand are the same 32-bit value, instead of a
  `REG_SEQUENCE` of two copies.
- Fold 64-bit operands whose high half is a known zero or constant into `v_lshl_add_u64`'s
  inline or literal forms.

Both cut VGPR pressure in exactly the kernels that sit on an occupancy cliff (128 VGPRs for 4
waves on gfx950).

---

## P5. Order LDS reads by MFMA consumption, and software-pipeline them across iterations (F3)

**Claude, GEMM 256x256x64 fp16 (tutorial 03 config):**
- **Attempt 1, 1.025× SEP:** issues the A/B `ds_read`s in the order the MFMAs consume them, with
  the k=32 half interleaved behind the first MFMAs.
- **Attempt 2, 1.070× SEP, 254 VGPRs, still 2 waves/SIMD:** additionally prefetches the next
  iteration's first k-half from LDS across the barrier.

Both are bit-identical and stress-checked. Triton's `schedule_hint="mfma-schedule"` gives
0.997× (no gain), and upstream tip is unchanged (0.999×).

**Proposal.**
- In `GCNSchedStrategy` (or as an `AMDGPUIGroupLP`-style mutation enabled by default for
  MFMA loops), order `DS_READ`s by the position of their first MFMA user. Today the pre-RA
  scheduler clusters all 16 A reads ahead of the B reads, and `lgkmcnt` waits are in-order.
- Cross-iteration LDS prefetch is a modulo-scheduling transformation that belongs in Triton's
  pipeliner (`stream-pipeline` / `amd-schedule`) rather than in LLVM. LLVM's role would be to
  not undo it.

---

## P6. Honour `afn` in `lowerFEXP2` / `lowerFEXP` (F7)

`AMDGPUTargetLowering::lowerFEXP2` ignores `afn` and always emits the denormal-range scaling
around `v_exp_f32`. `lowerFEXP` has an upstream TODO to the same effect. The IR ablation
(`fast-exp2`) shows **no code change** when `afn` is added to softmax's `llvm.exp2.f32`. So Triton
cannot ask for the cheap form even when the user permits it. Triton deliberately emits `exp2`
without `afn` for `tl.exp`, so this is about honouring an explicit `afn`, not changing defaults.
Not implemented: it is a policy question for the AMDGPU maintainers.

---

## T1 (Triton). The codegen plugin silently drops LLVM options declared in TableGen

The plugin applies `llvm_cl_opts` / `flags` through `ScopedLLVMOptions`, which calls the classic
`llvm::cl::ParseCommandLineOptions` with errors sent to `nulls()`. Upstream has been moving codegen
options to TableGen "library options" (`CodeGenOptions.td`, `AMDGPUOptions.td`; #228911). Those
are only recognised by the `cl::parseCommandLineOptions(LibraryOptionsContext&, ...)` overload, and
must reach the `TargetMachine` through that context.

**Effect.** With a tip-of-tree plugin:
- `misched-postra-direction=bottomup` and `enable-post-misched=false` are **silently ignored**.
  The output is byte-identical to the default, whereas `llc` honours them.
- With the pinned `1cc81891` plugin both still work, because they were still `cl::opt` there.
- The same would apply to P1's `amdgpu-codegenprepare-shared-fdiv-min-group`.

**Fix.** In `amdgpu_codegen.cc`:
- Parse settings with the `LibraryOptionsContext` overload.
- Create the `TargetMachine` with that context.
- Report unknown options instead of discarding them, at least in debug builds.

The shim now has `SHIM_CANDIDATE_FLAGS` for A/B-ing options against a candidate library. It is
subject to the same limitation until the plugin is fixed; that limitation is how this was found.

## T2 (Triton). LDS buffer reuse forces 6 barriers per attention iteration

**Claude, attention FP16 attempt 3:** 1.166× vs pin cumulative, against 1.154× for attempt 2 in the
same interleaved run (`data/measure/attention_fp16_agent_attempts.json`).
- K0, K1 and V were all allocated at overlapping offsets in the 16 KB `global_smem`. Every phase
  change therefore needed a WAR or RAW barrier.
- Giving K0, K1 and V disjoint regions (still within the 160 KB LDS budget at 4 waves) leaves
  only 2 barriers per iteration.

This is a Triton shared-memory allocation / membar decision, not an LLVM one. Triton could
allocate disjoint buffers when the LDS budget allows, trading LDS footprint for fewer barriers.
