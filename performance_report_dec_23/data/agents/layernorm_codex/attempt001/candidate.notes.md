# gfx950 layer norm forward

The output loop finishes the lower half before reusing its FP32 temporary registers for the upper half. It holds the upper masked byte offset in `v34` and peaks at `v47`. The descriptor now allocates 48 VGPRs per wave. gfx950 allocates in groups of eight, so the reference's 57 VGPRs round up to 64. With 512 VGPRs per SIMD, the VGPR-limited occupancy rises from 8 to 10 waves per SIMD.

The mean and variance loops do the first half's accumulation after `vmcnt(1)` while the second load can still be pending. In the output loop, `vmcnt(4)` covers the lower weights, `vmcnt(2)` also covers the lower bias and input, and `vmcnt(1)` also covers the upper weights. Upper input normalization runs before `vmcnt(0)` covers the final bias load. Packed operand selectors broadcast the same mean and reciprocal standard deviation bits to both FP32 elements and eliminate three moves. The output buffer descriptor's upper dwords are initialized once before the loop, after their previous values are consumed in address setup.

Each half uses the reference's exact FP32 operands, operation order, variance masks, and FP16 conversions. The load and store instructions use the same addresses, masks, widths, and issue order. Both output stores still follow `vmcnt(0)`. Both LDS reductions retain their instruction order, waits, and barriers, and the launch ABI is identical.

`python3 -m triton_codegen_shim validate .` returned `"ok": true`. A symbolic comparison of the edited loops matched the reference's memory operations, loop-carried values, and branch conditions. GPU correctness and timing are pending the harness.
