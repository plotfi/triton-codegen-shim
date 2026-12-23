# _attn_fwd gfx950: 130 → 128 VGPRs, occupancy 3 → 4

## What changed (candidate.s, edited from reference.s)

The reference uses v0..v129 (130 VGPRs). On gfx950 (512 VGPRs per SIMD lane) that
allows only 3 waves per SIMD; at ≤128 it allows 4. Only v128/v129 were above the
limit, both inside the inner loop, as part of the two 4-register MFMA A-operand
tuples `v[126:129]` (built from two `ds_read_b64_tr_b16` each, at the old lines
302/303→463 and 479/481→507). I freed four loop-invariant VGPRs, v66..v69, and
moved both tuples to `v[66:69]` (an even-aligned base, so it is a legal MFMA tuple).

1. **v67** was a copy of v65 (= 0), used only as the high half of `v[66:67]`.
   **v66** = `v64 | 32`. In the loop, `v_lshl_add_u64 v[34:35], s[8:9], 0, v[66:67]`
   now reads `v_lshl_add_u64 v[34:35], v[32:33], 0, 32`, where
   `v[32:33] = s[8:9] + zext(v64)` was computed on the line just before it.
   v64 = `(s3 | (v0 & 63)) >> 3` with `s3 ≤ 0xc0`, so v64 ≤ 31 and
   `v64 | 32 == v64 + 32`. The 64-bit value is the same, so the following
   `v_cmp_gt_u64` gives the same result. (v66/v67 are still used before the loop, but are dead inside it.)
2. **v68/v69** held the same scale (`sm_scale * log2e`) twice for `v_pk_mul_f32`.
   The scale now lives in **v72** (copied with `v_mov` from v68 in the preheader,
   where the old `v_mov v69, v68` was). Every `v_pk_mul_f32 …, v[68:69], …` became
   `v[72:73] … op_sel_hi:[0,1]`, so both lanes of src0 read v72 (bit-identical to the old
   v68 and v69). `v_mul_f32 v34, v68, v34` became `v72`.
3. **v72** used to hold `tid & 31` only for the epilogue (`v64 = s2 | v72`). The epilogue now
   recomputes it as `v_bfe_u32 v64, v73, 3, 5`, then `v_or_b32 v64, s2, v64`.
   v73 = `(v64 << 6) | ((v0 << 3) & 56)`. Bits 3..8 of v73 are exactly bits 0..5 of
   v0 (bits 3-5 come from `v0&7`, bits 6-8 from `v2>>3` with v2 bits 0-5 = v0 bits 0-5).
   This holds for every input. v73 is only read in the loop and in the zero-trip path, so it reaches
   the epilogue unchanged on both paths.
4. Descriptor/metadata: `.amdhsa_next_free_vgpr 128`, `.amdhsa_accum_offset 128`,
   `.vgpr_count 128`, `num_vgpr 128` (agpr still 0).

Net change: one extra VALU in the epilogue, which runs once. The instruction order inside the loop is
unchanged, so every `s_waitcnt lgkmcnt/vmcnt` count, every barrier and every `s_nop` still
covers the same producer/consumer pairs. The relocated tuples follow the same RAW/WAR
pattern as before: ds_read_tr → waitcnt → MFMA, and the next ds_read only after the MFMA issued.

## Why faster

The loop is latency-bound. The V tile `buffer_load` is followed almost immediately by
`s_waitcnt vmcnt(0)`, and each iteration has 7 `s_barrier`s around single-buffered LDS. Within a
wave there is nothing to hide that latency, so throughput depends on how many other
waves the SIMD can switch to. Going from 3 to 4 waves per SIMD (4 workgroups of 256 threads per CU; LDS is
4×16 KB = 64 KB, well under 160 KB) gives roughly 33% more latency hiding, with no
spills and no extra loop instructions.

## Semantics

Global loads and stores, LDS traffic, barriers and all floating-point operations are unchanged.
The only value-level substitutions are the proven-identical integer identities above, plus
reading the same scale bits from a different register. The kernel name, kernarg layout, wave64 and
max_flat_workgroup_size of 256 are unchanged. `python3 -m triton_codegen_shim validate .` → `"ok": true`.
