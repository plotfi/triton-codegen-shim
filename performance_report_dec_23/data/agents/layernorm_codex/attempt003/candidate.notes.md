# gfx950 layer norm forward

Starting from the accepted 0.0391 ms assembly, this candidate reduces allocation from 48 to 40 VGPRs. Both output paths reuse the weight conversion registers for bias conversion after the weight multiplies. The upper output address fits in the unused high register of the packed reciprocal-standard-deviation operand because both multiplies select its low register. The general variance loop reuses the lower-half conversion registers for the upper half after accumulation, and the 8,192-column path places the upper variance preload in a free four-register range.

On gfx950 the new allocation raises the estimated occupancy from 10 to 12 waves per SIMD, giving the scheduler more waves to issue while memory operations are outstanding. Both output paths issue the upper weight multiplies before waiting for the final bias load. The 8,192-column path also uses part of the mean LDS read latency to prepare buffer descriptors.

The output passes keep the same loads, stores, addresses, masks, and issue order, including the statistic stores before the output loads. The bias conversions still follow their load waits. Each output element keeps the same FP16 conversions, ordered FP32 operations, and final packing. The mean and variance changes preserve every reduction operand, all LDS waits and barriers, and the accepted division paths. The launch ABI is identical.

The shim validator assembled the module and returned `"ok": true`. It reports 40 VGPRs, 38 SGPRs, 32 bytes of LDS, and zero scratch. A host-side symbolic comparison matched buffer addresses and store expressions for both output paths over all 512 lane IDs, full and partial widths, multiple loop iterations, and wrapping byte offsets. GPU correctness and timing remain for the harness.
