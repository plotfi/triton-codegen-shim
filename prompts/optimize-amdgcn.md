# Task: make one Triton AMDGPU kernel faster without changing what it computes

You are working in a triton-codegen-shim session directory:

    {{SESSION_DIR}}

Kernel `{{KERNEL}}` for `{{PROCESSOR}}`. Reference backend: `{{REFERENCE_REVISION}}`.

## Inputs (read-only)

| File | What it is |
|---|---|
| `input.ll` | The LLVM IR Triton handed to the AMDGPU backend (already O3-optimized). This defines the semantics. |
| `reference.s` | The AMDGCN the reference backend generated from `input.ll`. This is the baseline. |
| `reference.stats.json` | Baseline register usage, occupancy, LDS/scratch and instruction mix. |
| `options.json` | Exact codegen options (triple, processor, LLVM flags). |
| `best/` (if present) | The best accepted candidate so far and its measured time. |
| `attempts/` (if present) | Earlier attempts, each with `record.json` explaining what happened. |

## Feedback on your previous attempt

{{FEEDBACK}}

## History

{{HISTORY}}

## Deliverables (write them in this directory)

1. Exactly one of:
   - `candidate.s`: a complete AMDGCN module, edited from `reference.s` (or from `best/candidate.s`). Use this for scheduling, `s_waitcnt` placement, register allocation, instruction selection or peephole changes.
   - `candidate.ll`: a complete LLVM IR module, edited from `input.ll`. The reference backend recompiles it. Use this for IR-level ideas (address arithmetic, loop structure, vectorizing memory operations, hints or attributes).
2. `candidate.notes.md`: what you changed, why it should be faster on {{PROCESSOR}}, and why it is semantically identical.

If you find no change you are confident is both safe and faster, write only `opportunities.md` (ranked ideas, with evidence from the asm) and create no candidate file.

## Hard rules

- **Identical results for every input.** Keep the same global memory reads and writes, atomics, and bit-exact values. Don't reassociate or contract floating-point math beyond what `input.ll`'s fast-math flags already allow.
- **Same launch ABI.** Keep the kernel name, argument list and kernarg layout, wavefront size and maximum workgroup size. If you change register usage in `candidate.s`, update the `.amdhsa_next_free_vgpr` / `.amdhsa_next_free_sgpr` / `.amdhsa_accum_offset` descriptor fields and the `.vgpr_count` / `.sgpr_count` / `.agpr_count` metadata to match.
- **Respect the hardware memory model.** Every load must be waited on (`s_waitcnt` / `s_wait_*`) before its result is used, and every LDS write before another wave reads it (barrier). Don't remove waits you can't prove are redundant.
- **Stay in this directory.** Don't modify files outside it, and don't run GPU benchmarks yourself: the harness measures correctness and time after you finish.
- **Validate before you finish:** `{{VALIDATE_CMD}}` must print `"ok": true`. It checks the ABI metadata against the reference, assembles your code, and reports stat deltas. Fix and re-run until it passes.

## Where speed usually comes from on AMD GPUs

- **Latency hiding:** issue global/LDS loads earlier, interleave independent ALU/MFMA work between a load and its wait, and split one big `s_waitcnt` into finer ones.
- **Occupancy:** cut peak VGPR/AGPR usage below the next occupancy threshold (see `occupancy` in the stats), and avoid spills and scratch.
- **Memory:** use wider vector loads and stores (dwordx2/x4), get rid of redundant address computation, prefer buffer instructions with immediate offsets, and avoid LDS bank conflicts.
- **Matrix cores:** keep MFMA/WMMA issue dense, avoid dependent MFMA chains stalling, and overlap their operand fetches with the previous MFMA.
- **Scalar work:** hoist uniform computation to SALU and remove redundant `v_mov`/`s_mov` and `s_nop` padding the scheduler left behind.
