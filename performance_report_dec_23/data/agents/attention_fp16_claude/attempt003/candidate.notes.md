# _attn_fwd gfx950: separate LDS regions for K0 / K1 / V, 6 → 2 barriers per iteration

Base: `best/candidate.s` (attempt 2: 128 VGPRs, occupancy 4, V loads hoisted). All of
its changes are kept.

## Observation

The 16 KB `@global_smem` is used for:
- prologue: Q tile, written to `[0,16K)` (`%78 + {0,4K,8K,12K}`), read once into v[86:101];
- loop: K half 0 and K half 1, both written at `%114` (< 4096, so `[0,4K)`), and V
  written at `%140 + {0,4096}` (with `%140 < 4096`) and read via `ds_read_b64_tr_b16` at
  `%155 / %155^1056 + {0..6208}` (max byte 8191), so `[0,8K)`.

So K0, K1 and V all land in overlapping bytes at `[0,4K)`. That overlap is the only reason for
these barriers in each iteration:
1. top of loop: WAR, previous iteration's V reads vs the K0 write
2. after the K0 write: RAW
3. after the K0 reads: WAR, K0 reads vs the K1 write
4. after the K1 write: RAW
5. after the K1 reads: WAR, K reads vs the V write
6. after the V write: RAW

Bytes `[8K,16K)` sit unused for the whole loop.

## Change

- K half 0 now goes to `+12288`, so `[12K,16K)`, and K half 1 to `+8192`, so `[8K,12K)`.
  Both use the DS immediate `offset:` field on the same address VGPRs (v76 for the write,
  v77–v80 for the reads). No new VGPRs, and the XOR swizzle inside each 4 KB tile is
  unchanged, so the bank-conflict behaviour is the same.
- Both K halves are written back to back (vmcnt(3) / vmcnt(2), as before), followed by one
  `lgkmcnt(0)` + `s_barrier`. Then all six K reads are issued together, each MFMA waiting with
  a finer `lgkmcnt(5/4/3/2)` (and then lgkmcnt(1) as before for the last two reads).
- Removed barriers 1, 3 and 5 (they only guarded overlaps that no longer exist) and merged
  barriers 2 and 4. The V-write barrier (6) stays. Loop barriers: 6 → 2.
- Added one `s_waitcnt lgkmcnt(0)` + `s_barrier` in the preheader, just before `.LBB0_2`.
  The first iteration's K writes go to `[8K,16K)`, which held Q, so every wave must finish
  its Q `ds_read`s first. The old barrier 1 did this in iteration 0. Now it runs once,
  outside the loop.

## Why it is still race-free

- K write (iter i+1) vs K reads (iter i): every K read is issued before iteration i's
  V-write barrier, which has `lgkmcnt(0)` in front of it. So once any wave passes that
  barrier, every wave's K reads have completed.
- V write (iter i+1) vs V reads (iter i): every wave waits `lgkmcnt(0)` on its V reads in
  iteration i (they feed the PV MFMAs) and again before iteration i+1's K barrier. The V write
  comes after that barrier.
- K and V regions are now disjoint, so writing one never races with reading the other.
- First iteration vs Q reads: covered by the new preheader barrier. Nothing uses LDS after
  the loop.
- LDS size stays at 16384 (the highest byte touched is 12288+4095+16 ≤ 16384), so the
  descriptor and occupancy are unchanged.

## Semantics

The same global loads and stores and the same arithmetic in the same order. Only the LDS
staging addresses (scratch inside the workgroup) and barrier/wait placement change.
Every LDS value read is the same one that was written in the reference schedule. Register
usage is unchanged (128 VGPRs, occupancy 4).

## Why faster

Each `s_barrier` with 4 waves per workgroup drains every wave to the slowest one, and
barriers 1–4 sat on the K critical path. Merging the two K phases also lets all six K
`ds_read_b128` overlap instead of two serialized write→barrier→read rounds.
