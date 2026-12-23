# matmul_kernel / gfx950: software-pipeline the LDS reads across loop iterations

Edited from `best/candidate.s` (0.1281 ms). Only the loop preheader (`%bb.1`) and the main loop changed,
plus the VGPR descriptor and metadata (238 → 254). Occupancy stays at 2 waves/SIMD because 254 ≤ 256.
The prologue, the no-loop path `.LBB0_3`, the epilogue `.LBB0_4`–`.LBB0_6` and the stores are unchanged.

## Problem in the current best

Every iteration starts with `s_waitcnt vmcnt(0)` + `s_barrier`, and only then issues the LDS reads for that
iteration. The 8 waves leave the barrier together and all hit LDS at once. Each wave's first MFMA needs
about 2 KB of LDS data to come back, so the MFMA pipe on every SIMD idles for the barrier skew plus one full
LDS round trip every iteration. The second half of the iteration (the k=32..63 MFMAs) runs with LDS idle.

## Change

1. **Register split.** The k-step-0 operands that shared registers with the k-step-1 B operands
   (A rows 0–2 and B col 0) now live in the free v238–v253. The k0 and k1 operand sets are fully disjoint.
2. **Barrier moved into the previous iteration.** The loop now runs:
   - k0 MFMAs (32), with the k1 LDS reads of the current stage interleaved: 1 read per MFMA, waits
     `lgkmcnt(13/12/14/14)`. The reads are spaced so that no wait ever needs a count above 14.
   - k1 MFMAs column 0 (8).
   - Last-iteration test: `s30 == s29+1`. When it matches, branch to `.LBB0_9`, which runs the remaining 24
     k1 MFMAs and jumps to the unchanged epilogue.
   - k1 MFMAs column 1 (8), with the address/mask block that used to sit at the loop top interleaved.
     That block is now executed for the *next* iteration.
   - `s_waitcnt vmcnt(0) lgkmcnt(0)` + `s_barrier`.
   - k1 MFMAs columns 2–3 (16), with the 8 global→LDS `buffer_load … lds` (for iteration i+2) and the 16 k0
     LDS reads of the *next* stage interleaved.
   - `s_branch` back to the loop top.
   The next iteration's first MFMAs then find their operands already in VGPRs (or nearly so). The barrier
   wait and the LDS latency are now covered by 16 MFMAs per wave, i.e. 32 per SIMD.
3. **Preheader.** It runs the address block for iteration 0 once, then `vmcnt(0)` + barrier, the loads for
   iteration 1 and the k0 reads of stage 0. This is exactly what the old iteration 0 did before its first MFMA.

## Why it is semantically identical

- **Same global accesses.** The address/mask block is the original instructions, unchanged and in the same
  order. It just executes at the end of iteration i instead of the start of i+1. On the last iteration it
  is skipped, together with the barrier, the loads and the prefetch reads. So the set of buffer loads is
  exactly the original one (iteration i issues the loads for i+2 only when i < s29). At loop exit `s0`,
  `s26`, `s30`, `s31` and `v130`–`v157` hold exactly the values the old loop left, which the epilogue reads.
- **Same arithmetic.** The same 64 MFMAs run with the same operands and LDS offsets. Each accumulator still
  gets its k0 MFMA before its k1 MFMA. Only the order between *different* accumulators changed, so the
  results are bit-identical.
- **Memory model:**
  - LDS RAW: the k0 reads of stage i+1 are issued after `vmcnt(0)` (this wave's loads for i+1) plus
    `s_barrier` (every other wave's loads).
  - LDS WAR: the loads for i+2 overwrite stage i. They are issued after this wave's `lgkmcnt(0)` (every k0
    and k1 read of stage i done) plus the barrier.
  - The `lgkmcnt` waits are recomputed for the new in-order LDS issue sequence. Buffer-to-LDS loads count
    only in vmcnt, as before.
  - The epilogue still begins with its own `vmcnt(0)` + barrier. No LDS reads are outstanding on exit.
- **Hazards.** At least one instruction still separates each `m0` write from the `buffer_load … lds` that
  uses it. VALU/SALU from the address block touch only v130–v157, v230–v237 and scalar temporaries. No MFMA
  reads those. SCC users (`s_cselect`, `s_cbranch_scc1`) still directly follow their compares.

## Resubmission (attempt 3)

This is the attempt-2 candidate, unchanged. Attempt 2 was never measured. The shim reported "used: None"
because `performance_report_dec_23/benches/matmul.py` was edited at 13:02. Four lines (the
`MATMUL_SCHEDULE_HINT` block) were added above the kernel, which shifted the debug line info in the bitcode.
The candidate run therefore compiled under a new session key, `matmul_kernel-gfx950-4b8905dcd7399b0b`, and
used the reference there. Apart from debug info, that session's `reference.s` is identical to this one's.
**This directory is only picked up again if the bench script goes back to its 12:49 form, or if this
`candidate.s` is copied into the new session.**

Re-reviewed before resubmitting:
- `lgkmcnt` accounting at every wait: 16 k0 reads outstanding at loop entry, from both the preheader and
  the back-edge. Buffer-to-LDS loads count only in vmcnt.
- Operand and accumulator mapping of all 64 MFMAs against `best/candidate.s`.
- k0 and k1 register sets are disjoint.
- `s30`/`s0`/`s26`/`v130`–`v157` exit values.
- SCC, VCC and `s[0:1]`/`s[2:3]` live ranges.
- At least one instruction between each `m0` write and its LDS-DMA `buffer_load`. This is the hazard the
  reference pads with `s_nop 0`.
- LDS RAW/WAR covered by `vmcnt(0) lgkmcnt(0)` + `s_barrier`.
