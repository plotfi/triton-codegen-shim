# _attn_fwd gfx950: hoist the V tile global loads to the top of the inner loop

Base: `best/candidate.s` (128 VGPRs, occupancy 4). That file's changes are kept unchanged.

## What changed (inner loop `.LBB0_2` only)

In the best candidate, each iteration did:

1. compute K/V row offsets (`v102`, `v106`), issue K loads (`buffer_load_dwordx4` ×2, `s[24:27]`)
2. wait for K, then run the K→LDS / QK^T MFMA phase (4 barriers)
3. **then** issue the V loads (`buffer_load_dwordx4` ×2, `s[12:15]`, same offsets) and
   **immediately** `s_waitcnt vmcnt(0)` before the V→LDS `ds_write2st64_b64`.

So every iteration waited out the full V global-load latency with nothing in flight.

Now the V loads are issued right after the K loads at the top of the loop:

```
v_cndmask_b32 v102, v75, v36, vcc        ; row offset 0 (unchanged)
v_cndmask_b32 v103, v75, v37, vcc        ; row offset 1 (was v106)
buffer_load_dwordx4 v[32:35],  v102, s[24:27], 0 offen   ; K half 0
buffer_load_dwordx4 v[36:39],  v103, s[24:27], 0 offen   ; K half 1
buffer_load_dwordx4 v[66:69],  v102, s[12:15], 0 offen   ; V row 0 (was v[102:105], issued later)
buffer_load_dwordx4 v[104:107], v103, s[12:15], 0 offen  ; V row 1 (was v[106:109], issued later)
```

Waits were changed to match the in-order vmcnt queue (K0, K1, V0, V1):
- K half 0 `ds_write`: `vmcnt(1)` → `vmcnt(3)`
- K half 1 `ds_write`: `vmcnt(0)` → `vmcnt(2)`
- V `ds_write2st64_b64`: still `vmcnt(0)`, now with registers
  `ds_write2st64_b64 v81, v[66:67], v[104:105] offset1:8` and
  `ds_write2st64_b64 v82, v[68:69], v[106:107] offset1:8`
  (the same data halves in the same order as before: row0.lo/row1.lo, then row0.hi/row1.hi).

The V load latency now overlaps the whole K phase (global wait, 4 barriers, LDS
reads, 7 QK MFMAs), so it is mostly hidden. Register count stays at 128 VGPRs, and occupancy stays at 4.

## Why it is safe / identical

- **Same memory operations:** the same 4 global loads, with the same resource descriptors, offsets and
  masking (`v_cndmask` against `v75`). V is read-only and the loop has no global stores,
  so loading it earlier cannot change the values read. The LDS writes and reads, barriers and their order are unchanged.
- **Register liveness:** v66–v69 and v102–v107 are not loop-carried. Inside the loop, v66–69 are
  first written by `ds_read_b64_tr_b16` *after* the V `ds_write2st64`. v104–v107 are first written by
  `ds_read_b64_tr_b16` after it too. Nothing between the loop top and the V `ds_write` touches
  v66–69 or v104–107 (checked line by line: the K-phase LDS reads use v48–51 and v108–127). v103 is otherwise
  only written later by `v_exp` (after the loads have issued). On the first iteration v66/v67 hold preheader
  values that are dead in the loop and the epilogue. The epilogue (`.LBB0_4`) does not read any of these registers.
- **Waits:** gfx9 `vmcnt` counts loads in order, and nothing else is outstanding at the loop top (the preheader
  ends with `vmcnt(0)`, and the back edge has already drained to `vmcnt(0)`). So `vmcnt(3)`/`vmcnt(2)`/`vmcnt(0)`
  cover exactly K0/K1/V0+V1 before their first use.
- **WAR distance:** the previous iteration's last MFMA reads of v[66:69] and v[104:107] (as SrcA)
  are more than 30 instructions before the new buffer_load writes, which is far past any MFMA hazard window.
- No FP math changes at all, so results are bit-identical.
- `validate` reports `"ok": true`. VGPR/SGPR/LDS/ABI are unchanged from the best candidate.
