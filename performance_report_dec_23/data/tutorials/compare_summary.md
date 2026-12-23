| kernel | variants | identical | invalid | Δinsts (sum, min..max) | ΔVGPR min..max | Δoccupancy min..max |
|---|---:|---:|---:|---|---|---|
| `_attn_bwd` | 4 | 0 | 0 | +192 of 19659 (-92..+287) | +0..+0 | +0..+0 |
| `_attn_bwd_preprocess` | 2 | 0 | 0 | -4 of 568 (-2..-2) | +0..+0 | +0..+0 |
| `_attn_fwd` | 40 | 0 | 0 | -447 of 55088 (-29..+33) | -6..+2 | +0..+0 |
| `_dropout` | 1 | 1 | 0 | +0 of 116 (+0..+0) | +0..+0 | +0..+0 |
| `_layer_norm_bwd_dwdb` | 1 | 0 | 0 | +1 of 433 (+1..+1) | +0..+0 | +0..+0 |
| `_layer_norm_bwd_dx_fused` | 5 | 3 | 0 | +0 of 2118 (+0..+0) | +0..+0 | +0..+0 |
| `_layer_norm_fwd_fused` | 5 | 0 | 0 | -18 of 2036 (-4..-3) | -2..+0 | +0..+0 |
| `_seeded_dropout` | 1 | 0 | 0 | -32 of 383 (-32..-32) | +0..+0 | +0..+0 |
| `add_kernel` | 1 | 1 | 0 | +0 of 32 (+0..+0) | +0..+0 | +0..+0 |
| `asin_kernel` | 1 | 1 | 0 | +0 of 89 (+0..+0) | +0..+0 | +0..+0 |
| `block_scaled_matmul_kernel_cdna4` | 2 | 0 | 0 | -5 of 1432 (-3..-2) | +0..+2 | +0..+0 |
| `grouped_matmul_kernel` | 6 | 0 | 0 | -8 of 3437 (-2..-1) | +0..+0 | +0..+0 |
| `matmul_kernel` | 64 | 50 | 0 | -58 of 50636 (-17..+0) | +0..+2 | +0..+0 |
| `matmul_kernel_persistent` | 48 | 0 | 0 | +26 of 99546 (-3..+12) | +0..+2 | +0..+0 |
| `scalar_metric_kernel` | 1 | 0 | 0 | +0 of 188 (+0..+0) | +0..+0 | +0..+0 |
| `softmax_kernel` | 8 | 0 | 0 | -313 of 5146 (-63..-26) | -4..+15 | -1..+1 |
| `tensor_metric_kernel` | 1 | 0 | 0 | -3 of 1124 (-3..-3) | +2..+2 | +0..+0 |
