# matmul_kernel / gfx950: reorder the main loop's LDS reads to match MFMA consumption

Only the main loop body (`.LBB0_2`) changed, plus the VGPR descriptor and metadata (230 → 238).
The prologue, the epilogue (`.LBB0_3`–`.LBB0_6`) and the stores are byte-identical to `reference.s`.

## Problem in the reference loop

The kernel uses 256x256x64 tiles, 8 waves and 2 LDS stages. Each wave runs 64 × `v_mfma_f32_16x16x32_f16` per iteration.
Each iteration does `s_waitcnt vmcnt(0)` + `s_barrier`, then issues:

1. 4 A-tile `buffer_load ... lds`
2. **all 16** A `ds_read_b128` (both k-halves)
3. 4 B `buffer_load ... lds`
4. 8 B `ds_read_b64_tr_b16`

Then it waits with `s_waitcnt lgkmcnt(6)` before the first MFMA.
LDS returns in order, so the first MFMA cannot start until 18 of 24 reads (16 KB A + 1 KB B per wave, ×8 waves sharing the CU's LDS) have come back.
Half of those A reads (the k=32..63 half) aren't needed until the second half of the iteration.
Both waves on each SIMD come from the same workgroup and are synchronized by the barrier, so the MFMA pipe sits idle for that whole window every iteration.

## Change

1. **Reads issued in the order they are consumed.** Right after the barrier, only the k-step-0 data is read, in this order: B col0, A rows 0–7, B cols 1–3 (16 reads).
   The k0 MFMAs run column 0 first (rows 0..7), then rows 0..7 × cols 1..3. The waits are `lgkmcnt(13)`, `(12)`, …, `(6)`, so the first MFMA only needs 3 reads (≈2 KB/wave) to have returned.
2. **k-step-1 reads are issued as soon as their destination registers are free** and spread through the k0 MFMAs. The destination registers are the same as in the reference, so register pressure and the MFMA operands are unchanged.
   B' col1 is read after the col0 MFMAs. B' col0, col2 and col3 are read after A rows 0, 1 and 2 finish. A' rows are read in pairs.
   The k1 MFMA block keeps exactly the reference order (row-major). Its waits are recomputed: `lgkmcnt(10)`, `(8)`, `(6)`, `(5)`, …, `(0)`.
3. **Global→LDS buffer loads go after the first 8 MFMAs**, one per MFMA slot, instead of ahead of the LDS reads.
   This needed the eight buffer-load address VGPRs moved from v148–v155, which the LDS reads overwrite, to the free v230–v237. The address math (VALU/SALU) is now finished before `s_waitcnt vmcnt(0)`/`s_barrier`, where it overlaps the wait.
   The loads still have most of an iteration before the next top-of-loop `vmcnt(0)`.
4. The `s_nop 0` is gone. Every `m0` write is now followed by at least 2 instructions (waitcnt + MFMA) before its LDS-DMA load, which still covers the M0→LDS-DMA hazard.

At most 16 LDS reads are in flight (the reference had 24), and every wait value fits the 4-bit `lgkmcnt` field.

Occupancy is unchanged at 2: 238 VGPRs with accum_offset 240 stays under the 256 limit, and AGPRs and SGPRs are unchanged.

## Why the results are bit-identical

- Each of the 64 MFMAs has the same accumulator, the same srcA/srcB registers, and reads the same LDS data (same base VGPR and offset) as in the reference.
  Each accumulator still gets its k0 MFMA before its k1 MFMA, with identical operands. No floating-point operation is reordered or changed.
- The global loads and stores, LDS-DMA destinations (`m0` values), predicates and buffer descriptors are unchanged; only the issue position and address-register names differ.
- **Memory model:** `s_waitcnt vmcnt(0)` + `s_barrier` still sit at the top of every iteration and before the epilogue.
  All LDS reads of an iteration are complete (`lgkmcnt(0)`) before the wave can reach the next barrier, so the buffer-load writes into the other stage can't race with readers.
- **Waits checked mechanically:** a script parses both loop bodies and simulates in-order LDS completion against every `lgkmcnt`. It confirms that every MFMA source register comes from a ds_read guaranteed complete at that point. It also confirms that each MFMA (keyed by accumulator and k-step) reads the same (opcode, base, offset, sub-register) data as in the reference.
  The script also checks that all non-LDS/non-MFMA instructions are the same set after renaming v148–155 → v230–237, and that their def-use order is preserved.
- **Hazards:** the only write-after-read on MFMA operands is a ds_read overwriting srcA/srcB. That needs no wait states (only srcC WAR does), and the reference already does it.
  Same-accumulator MFMA pairs (k0 → k1) are now at least 25 MFMAs apart. The k1 tail is unchanged, so the distances into the epilogue and across the back-edge are unchanged.
  No VALU writes an MFMA operand.
  SCC: `s_cmp_lg_u32 s30, s29` now comes after the last SCC-writing SALU op and before `s_mov_b32 s30, s33`, and nothing between it and `s_cbranch_scc1` touches SCC.

`python3 -m triton_codegen_shim validate .` → `"ok": true`, occupancy 2, no scratch.
