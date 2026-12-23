	.amdgcn_target "amdgpu9.50-amd-amdhsa-unknown-gfx950"
	.amdhsa_code_object_version 5
	.text
	.globl	_attn_fwd                       ; -- Begin function _attn_fwd
	.p2align	8
	.type	_attn_fwd,@function
_attn_fwd:                              ; @_attn_fwd
.Lfunc_begin0:
	.cfi_sections .debug_frame
	.cfi_startproc
; %bb.7:
	.file	1 "/home/plotfi/TRITON_AMD/triton/python/tutorials" "06-fused-attention.py"
	.loc	1 177 0 prologue_end            ; 06-fused-attention.py:177:0
	s_load_dwordx2 s[2:3], s[0:1], 0x0
	s_load_dwordx8 s[4:11], s[0:1], 0x8
	s_load_dwordx4 s[12:15], s[0:1], 0x28
	s_waitcnt lgkmcnt(0)
	s_branch .LBB0_0
	.loc	1 0 0 is_stmt 0                 ; :0:0
.Ltmp0:
	.p2align	8
; %bb.8:
.LBB0_0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; CFA is 0 in private_wave aspace
	.cfi_undefined 16
	s_load_dword s22, s[0:1], 0x38
	s_mov_b64 s[20:21], s[14:15]
.Ltmp1:
	.loc	1 98 17 is_stmt 1               ; 06-fused-attention.py:98:17 @[ 06-fused-attention.py:226:25 ]
	v_readfirstlane_b32 s14, v0
.Ltmp2:
	.loc	1 244 5                         ; 06-fused-attention.py:244:5
	s_and_b32 s3, s14, 0xc0
	.loc	1 211 34                        ; 06-fused-attention.py:211:34
	v_and_or_b32 v2, v0, 63, s3
	.loc	1 194 13                        ; 06-fused-attention.py:194:13
	s_waitcnt lgkmcnt(0)
	s_mul_i32 s0, s22, s7
	s_mul_i32 s18, s0, s6
	.loc	1 209 30                        ; 06-fused-attention.py:209:30
	s_lshl_b32 s0, s16, 7
	.loc	1 209 19 is_stmt 0              ; 06-fused-attention.py:209:19
	s_mul_i32 s23, s17, s22
	s_add_i32 s16, s23, s0
	.loc	1 221 9 is_stmt 1               ; 06-fused-attention.py:221:9
	v_lshlrev_b32_e32 v1, 3, v0
	.loc	1 211 34                        ; 06-fused-attention.py:211:34
	v_lshrrev_b32_e32 v64, 3, v2
	.loc	1 209 19                        ; 06-fused-attention.py:209:19
	s_ashr_i32 s17, s16, 31
	.loc	1 221 9                         ; 06-fused-attention.py:221:9
	v_mov_b32_e32 v65, 0
	v_and_b32_e32 v3, 56, v1
	.loc	1 194 13                        ; 06-fused-attention.py:194:13
	s_mov_b32 s19, 0
	.loc	1 211 34                        ; 06-fused-attention.py:211:34
	v_or_b32_e32 v66, 32, v64
	v_or_b32_e32 v4, 64, v64
	v_or_b32_e32 v6, 0x60, v64
	.loc	1 221 9                         ; 06-fused-attention.py:221:9
	v_mov_b32_e32 v67, v65
	v_mov_b32_e32 v5, v65
	v_mov_b32_e32 v7, v65
	v_lshl_add_u64 v[8:9], s[16:17], 0, v[64:65]
	s_lshl_b64 s[6:7], s[16:17], 6
	v_lshl_or_b32 v72, v64, 6, v3
	v_lshl_add_u64 v[10:11], s[16:17], 0, v[66:67]
	v_lshl_add_u64 v[12:13], s[16:17], 0, v[4:5]
	v_lshl_add_u64 v[14:15], s[16:17], 0, v[6:7]
	v_lshlrev_b32_e32 v5, 6, v6
	v_lshl_or_b32 v73, v66, 6, v3
	v_add_lshl_u32 v6, s6, v72, 1
	v_bfrev_b32_e32 v74, 1
	v_cmp_gt_u64_e32 vcc, s[18:19], v[8:9]
	v_lshlrev_b32_e32 v4, 6, v4
	v_or_b32_e32 v3, s6, v3
	v_cndmask_b32_e32 v6, v74, v6, vcc
	v_add_lshl_u32 v7, s6, v73, 1
	v_cmp_gt_u64_e32 vcc, s[18:19], v[10:11]
	s_mov_b32 s27, 0x27000
	s_mov_b32 s26, 0x7ffffffe
	v_cndmask_b32_e32 v7, v74, v7, vcc
	v_add_lshl_u32 v4, v3, v4, 1
	v_cmp_gt_u64_e32 vcc, s[18:19], v[12:13]
	s_mov_b64 s[24:25], s[10:11]
	s_and_b32 s9, s9, 0xffff
	s_mov_b32 s10, s26
	s_mov_b32 s11, s27
	v_cndmask_b32_e32 v4, v74, v4, vcc
	v_add_lshl_u32 v3, v3, v5, 1
	v_cmp_gt_u64_e32 vcc, s[18:19], v[14:15]
	buffer_load_dwordx4 v[8:11], v6, s[8:11], 0 offen
	buffer_load_dwordx4 v[16:19], v7, s[8:11], 0 offen
	v_cndmask_b32_e32 v3, v74, v3, vcc
	buffer_load_dwordx4 v[12:15], v4, s[8:11], 0 offen
	buffer_load_dwordx4 v[20:23], v3, s[8:11], 0 offen
	v_and_b32_e32 v70, 32, v0
	v_lshlrev_b32_e32 v3, 4, v2
	v_and_b32_e32 v4, 0x70, v2
	s_movk_i32 s7, 0x70
	.loc	1 211 34                        ; 06-fused-attention.py:211:34
	v_and_b32_e32 v71, 31, v0
	.loc	1 221 9                         ; 06-fused-attention.py:221:9
	v_xor_b32_e32 v5, v3, v4
.Ltmp3:
	.loc	1 67 5                          ; 06-fused-attention.py:67:5 @[ 06-fused-attention.py:226:25 ]
	s_cmp_lt_i32 s22, 1
	v_cmp_eq_u32_e64 s[0:1], 0, v70
.Ltmp4:
	.loc	1 221 9                         ; 06-fused-attention.py:221:9
	s_waitcnt vmcnt(3)
	ds_write_b128 v5, v[8:11]
	s_waitcnt vmcnt(2)
	ds_write_b128 v5, v[16:19] offset:4096
	s_waitcnt vmcnt(1)
	ds_write_b128 v5, v[12:15] offset:8192
	s_waitcnt vmcnt(0)
	ds_write_b128 v5, v[20:23] offset:12288
	s_waitcnt lgkmcnt(0)
	s_barrier
.Ltmp5:
	.loc	1 67 5                          ; 06-fused-attention.py:67:5 @[ 06-fused-attention.py:226:25 ]
	s_cbranch_scc1 .LBB0_5
.Ltmp6:
; %bb.1:                                ; %.lr.ph
	.loc	1 219 5                         ; 06-fused-attention.py:219:5
	v_mov_b32_e32 v5, 0x3fb8aa3b
	.loc	1 221 9                         ; 06-fused-attention.py:221:9
	v_lshrrev_b32_e32 v6, 1, v70
	.loc	1 219 5                         ; 06-fused-attention.py:219:5
	v_mul_f32_e32 v68, s2, v5
	.loc	1 221 9                         ; 06-fused-attention.py:221:9
	v_lshlrev_b32_e32 v5, 7, v71
	s_lshl_b32 s2, s3, 6
	v_bitop3_b32 v6, v1, v6, s7 bitop3:0x6c
	v_or3_b32 v5, s2, v5, v6
	v_xor_b32_e32 v6, 32, v5
	ds_read_b128 v[86:89], v5
	ds_read_b128 v[90:93], v6
	v_xor_b32_e32 v6, 64, v5
	v_xor_b32_e32 v5, 0x60, v5
	s_bfe_i32 s2, s14, 0x10006
	ds_read_b128 v[94:97], v6
	ds_read_b128 v[98:101], v5
	v_lshlrev_b32_e32 v5, 5, v0
	v_lshlrev_b32_e32 v2, 1, v2
	v_mov_b32_e32 v6, 0x980
	s_and_b32 s2, s2, 0xdc0
	v_mov_b32_e32 v7, 0x2e0
	v_and_b32_e32 v2, 0x130, v2
	v_cndmask_b32_e64 v6, v6, 0, s[0:1]
	v_bitop3_b32 v5, v5, s2, v7 bitop3:0x6c
	v_bitop3_b32 v75, v5, v2, v6 bitop3:0x96
	v_lshlrev_b32_e32 v2, 4, v0
	s_movk_i32 s7, 0xdc0
	v_and_b32_e32 v2, 0x110, v2
	v_bfe_i32 v5, v0, 1, 1
	v_bfe_i32 v7, v0, 2, 1
	v_bfe_i32 v8, v0, 3, 1
	s_movk_i32 s2, 0x220
	v_and_b32_e32 v7, 0x980, v7
	v_and_or_b32 v2, v5, s2, v2
	v_and_or_b32 v5, v8, s7, v70
	v_and_b32_e32 v6, 4, v0
	v_bitop3_b32 v76, v5, v2, v7 bitop3:0x96
	v_lshrrev_b32_e32 v2, 1, v4
	v_lshlrev_b32_e32 v0, 1, v0
	v_xor_b32_e32 v80, v2, v3
	v_and_b32_e32 v1, 24, v1
	v_and_b32_e32 v0, 32, v0
	v_mov_b32_e32 v2, 0x210
	s_movk_i32 s2, 0x108
	v_cndmask_b32_e64 v2, v2, 0, s[0:1]
	v_lshl_or_b32 v0, v6, 5, v0
	v_bitop3_b32 v1, v8, v1, s2 bitop3:0x6c
	v_bitop3_b32 v82, v1, v0, v2 bitop3:0xde
	s_and_b32 s25, s25, 0xffff
	v_xor_b32_e32 v77, 64, v76
	v_xor_b32_e32 v78, 0x80, v76
	v_xor_b32_e32 v79, 0xc0, v76
	s_and_b32 s13, s13, 0xffff
	v_xor_b32_e32 v81, 8, v80
	v_xor_b32_e32 v83, 32, v82
	v_mov_b32_e32 v84, 0xff800000
	v_mov_b32_e32 v69, 1.0
.Ltmp7:
	.loc	1 64 17                         ; 06-fused-attention.py:64:17 @[ 06-fused-attention.py:226:25 ]
	v_mov_b32_e32 v30, 0
	v_mov_b32_e32 v31, 0
	v_mov_b32_e32 v28, 0
	v_mov_b32_e32 v29, 0
	v_mov_b32_e32 v26, 0
	v_mov_b32_e32 v27, 0
	v_mov_b32_e32 v24, 0
	v_mov_b32_e32 v25, 0
	v_mov_b32_e32 v22, 0
	v_mov_b32_e32 v23, 0
	v_mov_b32_e32 v20, 0
	v_mov_b32_e32 v21, 0
	v_mov_b32_e32 v18, 0
	v_mov_b32_e32 v19, 0
	v_mov_b32_e32 v16, 0
	v_mov_b32_e32 v17, 0
	v_mov_b32_e32 v14, 0
	v_mov_b32_e32 v15, 0
	v_mov_b32_e32 v12, 0
	v_mov_b32_e32 v13, 0
	v_mov_b32_e32 v10, 0
	v_mov_b32_e32 v11, 0
	v_mov_b32_e32 v8, 0
	v_mov_b32_e32 v9, 0
	v_mov_b32_e32 v6, 0
	v_mov_b32_e32 v7, 0
	v_mov_b32_e32 v4, 0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v2, 0
	v_mov_b32_e32 v3, 0
	v_mov_b32_e32 v0, 0
	v_mov_b32_e32 v1, 0
	s_mov_b32 s14, s26
	s_mov_b32 s15, s27
	s_mov_b32 s2, s19
.LBB0_2:                                ; =>This Inner Loop Header: Depth=1
	.loc	1 64 17                         ; 06-fused-attention.py:64:17 @[ 06-fused-attention.py:226:25 ]
	s_add_i32 s8, s23, s2
	s_ashr_i32 s9, s8, 31
	.loc	1 70 13                         ; 06-fused-attention.py:70:13 @[ 06-fused-attention.py:226:25 ]
	s_lshl_b32 s7, s8, 6
	v_lshl_add_u64 v[32:33], s[8:9], 0, v[64:65]
	v_lshl_add_u64 v[34:35], s[8:9], 0, v[66:67]
	v_add_lshl_u32 v36, s7, v72, 1
	v_cmp_gt_u64_e32 vcc, s[18:19], v[32:33]
	v_add_lshl_u32 v37, s7, v73, 1
	.loc	1 67 5                          ; 06-fused-attention.py:67:5 @[ 06-fused-attention.py:226:25 ]
	s_add_i32 s2, s2, 64
	.loc	1 70 13                         ; 06-fused-attention.py:70:13 @[ 06-fused-attention.py:226:25 ]
	v_cndmask_b32_e32 v85, v74, v36, vcc
	v_cmp_gt_u64_e32 vcc, s[18:19], v[34:35]
	.loc	1 67 5                          ; 06-fused-attention.py:67:5 @[ 06-fused-attention.py:226:25 ]
	s_cmp_lt_i32 s2, s22
	.loc	1 70 13                         ; 06-fused-attention.py:70:13 @[ 06-fused-attention.py:226:25 ]
	s_nop 0
	v_cndmask_b32_e32 v106, v74, v37, vcc
	buffer_load_dwordx4 v[32:35], v85, s[24:27], 0 offen
	buffer_load_dwordx4 v[36:39], v106, s[24:27], 0 offen
	s_waitcnt lgkmcnt(0)
	s_barrier
	s_waitcnt vmcnt(1)
	ds_write_b128 v75, v[32:35]
	s_waitcnt lgkmcnt(0)
	s_barrier
	ds_read_b128 v[48:51], v76
	ds_read_b128 v[102:105], v77
	ds_read_b128 v[108:111], v78
	ds_read_b128 v[116:119], v79
	s_waitcnt lgkmcnt(0)
	s_barrier
	s_waitcnt vmcnt(0)
	ds_write_b128 v75, v[36:39]
	s_waitcnt lgkmcnt(0)
	s_barrier
	.loc	1 71 14                         ; 06-fused-attention.py:71:14 @[ 06-fused-attention.py:226:25 ]
	v_mfma_f32_32x32x16_f16 v[32:47], v[48:51], v[86:89], 0
	.loc	1 70 13                         ; 06-fused-attention.py:70:13 @[ 06-fused-attention.py:226:25 ]
	ds_read_b128 v[112:115], v76
	ds_read_b128 v[120:123], v77
	.loc	1 71 14                         ; 06-fused-attention.py:71:14 @[ 06-fused-attention.py:226:25 ]
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_32x32x16_f16 v[48:63], v[112:115], v[86:89], 0
	.loc	1 78 20                         ; 06-fused-attention.py:78:20 @[ 06-fused-attention.py:226:25 ]
	v_max_f32_e32 v114, v84, v84
	.loc	1 71 14                         ; 06-fused-attention.py:71:14 @[ 06-fused-attention.py:226:25 ]
	v_mfma_f32_32x32x16_f16 v[32:47], v[102:105], v[90:93], v[32:47]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[48:63], v[120:123], v[90:93], v[48:63]
	v_mfma_f32_32x32x16_f16 v[32:47], v[108:111], v[94:97], v[32:47]
	.loc	1 70 13                         ; 06-fused-attention.py:70:13 @[ 06-fused-attention.py:226:25 ]
	ds_read_b128 v[102:105], v78
	ds_read_b128 v[110:113], v79
	.loc	1 71 14                         ; 06-fused-attention.py:71:14 @[ 06-fused-attention.py:226:25 ]
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_32x32x16_f16 v[48:63], v[102:105], v[94:97], v[48:63]
	.loc	1 98 17                         ; 06-fused-attention.py:98:17 @[ 06-fused-attention.py:226:25 ]
	buffer_load_dwordx4 v[102:105], v85, s[12:15], 0 offen
	s_nop 0
	buffer_load_dwordx4 v[106:109], v106, s[12:15], 0 offen
	s_waitcnt lgkmcnt(0)
	s_barrier
	s_waitcnt vmcnt(0)
	ds_write2st64_b64 v80, v[102:103], v[106:107] offset1:8
	ds_write2st64_b64 v81, v[104:105], v[108:109] offset1:8
	.loc	1 71 14                         ; 06-fused-attention.py:71:14 @[ 06-fused-attention.py:226:25 ]
	v_mfma_f32_32x32x16_f16 v[32:47], v[116:119], v[98:101], v[32:47]
	.loc	1 98 17                         ; 06-fused-attention.py:98:17 @[ 06-fused-attention.py:226:25 ]
	s_waitcnt lgkmcnt(0)
	s_barrier
	ds_read_b64_tr_b16 v[126:127], v82 offset:2048
	ds_read_b64_tr_b16 v[128:129], v83 offset:3072
	ds_read_b64_tr_b16 v[108:109], v83 offset:5120
.Ltmp8:
	.file	2 "/home/plotfi/TRITON_AMD/triton/python/triton/language" "standard.py"
	.loc	2 176 12                        ; standard.py:176:12 @[ standard.py:228:17 @[ 06-fused-attention.py:78:36 @[ 06-fused-attention.py:226:25 ] ] ]
	s_nop 6
	v_max_f32_e32 v85, v33, v33
.Ltmp9:
	.loc	1 71 14                         ; 06-fused-attention.py:71:14 @[ 06-fused-attention.py:226:25 ]
	v_mfma_f32_32x32x16_f16 v[48:63], v[110:113], v[98:101], v[48:63]
.Ltmp10:
	.loc	2 176 12                        ; standard.py:176:12 @[ standard.py:228:17 @[ 06-fused-attention.py:78:36 @[ 06-fused-attention.py:226:25 ] ] ]
	v_max_f32_e32 v115, v32, v32
	v_max3_f32 v116, v35, v36, v37
	v_max3_f32 v118, v41, v42, v43
	v_max3_f32 v119, v44, v45, v46
.Ltmp11:
	.loc	1 79 18                         ; 06-fused-attention.py:79:18 @[ 06-fused-attention.py:226:25 ]
	v_mul_f32_e64 v110, v68, v34
	v_mul_f32_e64 v111, v68, v35
.Ltmp12:
	.loc	2 176 12                        ; standard.py:176:12 @[ standard.py:228:17 @[ 06-fused-attention.py:78:36 @[ 06-fused-attention.py:226:25 ] ] ]
	v_max_f32_e32 v35, v115, v85
	v_max3_f32 v117, v38, v39, v40
	s_nop 3
	v_max3_f32 v120, v47, v48, v49
	v_max3_f32 v121, v50, v51, v52
	v_max3_f32 v122, v53, v54, v55
	v_max3_f32 v123, v56, v57, v58
	v_max3_f32 v124, v59, v60, v61
	v_max3_f32 v85, v118, v119, v120
	v_max3_f32 v34, v35, v34, v116
.Ltmp13:
	.loc	1 79 18                         ; 06-fused-attention.py:79:18 @[ 06-fused-attention.py:226:25 ]
	v_pk_mul_f32 v[112:113], v[68:69], v[62:63] op_sel_hi:[0,1]
.Ltmp14:
	.loc	2 176 12                        ; standard.py:176:12 @[ standard.py:228:17 @[ 06-fused-attention.py:78:36 @[ 06-fused-attention.py:226:25 ] ] ]
	v_max3_f32 v115, v121, v122, v123
	v_max3_f32 v62, v124, v62, v63
	v_max3_f32 v34, v34, v117, v85
	v_max3_f32 v34, v34, v115, v62
.Ltmp15:
	.loc	2 228 17                        ; standard.py:228:17 @[ 06-fused-attention.py:78:36 @[ 06-fused-attention.py:226:25 ] ]
	v_mov_b32_e32 v35, v34
.Ltmp16:
	.loc	1 79 18                         ; 06-fused-attention.py:79:18 @[ 06-fused-attention.py:226:25 ]
	v_pk_mul_f32 v[32:33], v[68:69], v[32:33] op_sel_hi:[0,1]
	v_pk_mul_f32 v[36:37], v[68:69], v[36:37] op_sel_hi:[0,1]
.Ltmp17:
	.loc	2 228 17                        ; standard.py:228:17 @[ 06-fused-attention.py:78:36 @[ 06-fused-attention.py:226:25 ] ]
	v_permlane32_swap_b32_e32 v34, v35
.Ltmp18:
	.loc	2 176 12                        ; standard.py:176:12 @[ standard.py:228:17 @[ 06-fused-attention.py:78:36 @[ 06-fused-attention.py:226:25 ] ] ]
	v_max_f32_e32 v35, v35, v35
	v_max_f32_e32 v34, v34, v34
	v_max_f32_e32 v34, v34, v35
.Ltmp19:
	.loc	1 78 36                         ; 06-fused-attention.py:78:36 @[ 06-fused-attention.py:226:25 ]
	v_mul_f32_e32 v34, v68, v34
	.loc	1 79 18                         ; 06-fused-attention.py:79:18 @[ 06-fused-attention.py:226:25 ]
	v_pk_mul_f32 v[38:39], v[68:69], v[38:39] op_sel_hi:[0,1]
	v_pk_mul_f32 v[40:41], v[68:69], v[40:41] op_sel_hi:[0,1]
	v_pk_mul_f32 v[42:43], v[68:69], v[42:43] op_sel_hi:[0,1]
	v_pk_mul_f32 v[44:45], v[68:69], v[44:45] op_sel_hi:[0,1]
	v_pk_mul_f32 v[46:47], v[68:69], v[46:47] op_sel_hi:[0,1]
	v_pk_mul_f32 v[48:49], v[68:69], v[48:49] op_sel_hi:[0,1]
	v_pk_mul_f32 v[50:51], v[68:69], v[50:51] op_sel_hi:[0,1]
	v_pk_mul_f32 v[52:53], v[68:69], v[52:53] op_sel_hi:[0,1]
	v_pk_mul_f32 v[54:55], v[68:69], v[54:55] op_sel_hi:[0,1]
	v_pk_mul_f32 v[56:57], v[68:69], v[56:57] op_sel_hi:[0,1]
	v_pk_mul_f32 v[58:59], v[68:69], v[58:59] op_sel_hi:[0,1]
	v_pk_mul_f32 v[60:61], v[68:69], v[60:61] op_sel_hi:[0,1]
	.loc	1 78 20                         ; 06-fused-attention.py:78:20 @[ 06-fused-attention.py:226:25 ]
	v_max_f32_e32 v34, v114, v34
	.loc	1 0 20 is_stmt 0                ; :0:20
.Ltmp20:
	.p2align	3
; %bb.3:                                ;   in Loop: Header=BB0_2 Depth=1
	.loc	1 79 18 is_stmt 1               ; 06-fused-attention.py:79:18 @[ 06-fused-attention.py:226:25 ]
	v_pk_add_f32 v[32:33], v[32:33], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[62:63], v[110:111], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[36:37], v[36:37], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[38:39], v[38:39], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[40:41], v[40:41], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[42:43], v[42:43], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[44:45], v[44:45], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[46:47], v[46:47], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[48:49], v[48:49], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[50:51], v[50:51], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[52:53], v[52:53], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[54:55], v[54:55], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[56:57], v[56:57], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[58:59], v[58:59], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[60:61], v[60:61], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[110:111], v[112:113], v[34:35] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	.loc	1 82 30                         ; 06-fused-attention.py:82:30 @[ 06-fused-attention.py:226:25 ]
	v_sub_f32_e32 v35, v84, v34
	.loc	1 80 13                         ; 06-fused-attention.py:80:13 @[ 06-fused-attention.py:226:25 ]
	v_exp_f32_e32 v32, v32
	v_exp_f32_e32 v33, v33
	v_exp_f32_e32 v62, v62
	v_exp_f32_e32 v63, v63
	v_exp_f32_e32 v112, v36
	v_exp_f32_e32 v113, v37
	v_exp_f32_e32 v114, v38
	v_exp_f32_e32 v115, v39
	v_exp_f32_e32 v116, v40
	v_exp_f32_e32 v117, v41
	v_exp_f32_e32 v118, v42
	v_exp_f32_e32 v119, v43
	.loc	1 82 17                         ; 06-fused-attention.py:82:17 @[ 06-fused-attention.py:226:25 ]
	v_exp_f32_e32 v120, v35
	.loc	1 98 17                         ; 06-fused-attention.py:98:17 @[ 06-fused-attention.py:226:25 ]
	ds_read_b64_tr_b16 v[42:43], v83 offset:1024
	ds_read_b64_tr_b16 v[40:41], v82
	ds_read_b64_tr_b16 v[104:105], v82 offset:2112
	ds_read_b64_tr_b16 v[122:123], v82 offset:64
	ds_read_b64_tr_b16 v[106:107], v83 offset:3136
	ds_read_b64_tr_b16 v[124:125], v83 offset:1088
	.loc	1 0 17 is_stmt 0                ; :0:17
.Ltmp21:
	.p2align	3
; %bb.4:                                ;   in Loop: Header=BB0_2 Depth=1
	.loc	1 99 13 is_stmt 1               ; 06-fused-attention.py:99:13 @[ 06-fused-attention.py:226:25 ]
	v_cvt_pk_f16_f32 v36, v32, v33
	v_cvt_pk_f16_f32 v37, v62, v63
	.loc	1 93 19                         ; 06-fused-attention.py:93:19 @[ 06-fused-attention.py:226:25 ]
	v_pk_mul_f32 v[16:17], v[16:17], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[18:19], v[18:19], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[20:21], v[20:21], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[22:23], v[22:23], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[24:25], v[24:25], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[26:27], v[26:27], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[28:29], v[28:29], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[30:31], v[30:31], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[0:1], v[0:1], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[2:3], v[2:3], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[4:5], v[4:5], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[6:7], v[6:7], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[8:9], v[8:9], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[10:11], v[10:11], v[120:121] op_sel_hi:[1,0]
	.loc	1 99 13                         ; 06-fused-attention.py:99:13 @[ 06-fused-attention.py:226:25 ]
	v_cvt_pk_f16_f32 v38, v112, v113
	v_cvt_pk_f16_f32 v39, v114, v115
	.loc	1 93 19                         ; 06-fused-attention.py:93:19 @[ 06-fused-attention.py:226:25 ]
	v_pk_mul_f32 v[12:13], v[12:13], v[120:121] op_sel_hi:[1,0]
	v_pk_mul_f32 v[14:15], v[14:15], v[120:121] op_sel_hi:[1,0]
	.loc	1 101 15                        ; 06-fused-attention.py:101:15 @[ 06-fused-attention.py:226:25 ]
	s_waitcnt lgkmcnt(4)
	v_mfma_f32_32x32x16_f16 v[16:31], v[40:43], v[36:39], v[16:31]
	.loc	1 80 13                         ; 06-fused-attention.py:80:13 @[ 06-fused-attention.py:226:25 ]
	v_exp_f32_e32 v44, v44
	v_exp_f32_e32 v45, v45
	v_exp_f32_e32 v46, v46
	v_exp_f32_e32 v47, v47
	.loc	1 99 13                         ; 06-fused-attention.py:99:13 @[ 06-fused-attention.py:226:25 ]
	v_cvt_pk_f16_f32 v40, v116, v117
	v_cvt_pk_f16_f32 v41, v118, v119
	v_cvt_pk_f16_f32 v42, v44, v45
	.loc	1 101 15                        ; 06-fused-attention.py:101:15 @[ 06-fused-attention.py:226:25 ]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[0:15], v[122:125], v[36:39], v[0:15]
	.loc	1 99 13                         ; 06-fused-attention.py:99:13 @[ 06-fused-attention.py:226:25 ]
	v_cvt_pk_f16_f32 v43, v46, v47
	.loc	1 80 13                         ; 06-fused-attention.py:80:13 @[ 06-fused-attention.py:226:25 ]
	v_exp_f32_e32 v48, v48
	v_exp_f32_e32 v49, v49
	v_exp_f32_e32 v50, v50
	v_exp_f32_e32 v51, v51
	v_exp_f32_e32 v52, v52
	v_exp_f32_e32 v53, v53
	.loc	1 101 15                        ; 06-fused-attention.py:101:15 @[ 06-fused-attention.py:226:25 ]
	v_mfma_f32_32x32x16_f16 v[16:31], v[126:129], v[40:43], v[16:31]
	.loc	1 80 13                         ; 06-fused-attention.py:80:13 @[ 06-fused-attention.py:226:25 ]
	v_exp_f32_e32 v54, v54
	v_exp_f32_e32 v55, v55
	.loc	1 99 13                         ; 06-fused-attention.py:99:13 @[ 06-fused-attention.py:226:25 ]
	v_cvt_pk_f16_f32 v36, v48, v49
	v_cvt_pk_f16_f32 v37, v50, v51
	v_cvt_pk_f16_f32 v38, v52, v53
	v_cvt_pk_f16_f32 v39, v54, v55
	.loc	1 80 13                         ; 06-fused-attention.py:80:13 @[ 06-fused-attention.py:226:25 ]
	v_exp_f32_e32 v56, v56
	.loc	1 101 15                        ; 06-fused-attention.py:101:15 @[ 06-fused-attention.py:226:25 ]
	v_mfma_f32_32x32x16_f16 v[0:15], v[104:107], v[40:43], v[0:15]
	.loc	1 98 17                         ; 06-fused-attention.py:98:17 @[ 06-fused-attention.py:226:25 ]
	ds_read_b64_tr_b16 v[106:107], v82 offset:4096
	ds_read_b64_tr_b16 v[122:123], v82 offset:6208
	ds_read_b64_tr_b16 v[126:127], v82 offset:4160
	ds_read_b64_tr_b16 v[124:125], v83 offset:7232
	ds_read_b64_tr_b16 v[128:129], v83 offset:5184
	.loc	1 80 13                         ; 06-fused-attention.py:80:13 @[ 06-fused-attention.py:226:25 ]
	v_exp_f32_e32 v57, v57
	v_exp_f32_e32 v58, v58
	v_exp_f32_e32 v59, v59
	v_exp_f32_e32 v60, v60
	v_exp_f32_e32 v61, v61
	v_exp_f32_e32 v102, v110
	.loc	1 101 15                        ; 06-fused-attention.py:101:15 @[ 06-fused-attention.py:226:25 ]
	s_waitcnt lgkmcnt(4)
	v_mfma_f32_32x32x16_f16 v[16:31], v[106:109], v[36:39], v[16:31]
	.loc	1 80 13                         ; 06-fused-attention.py:80:13 @[ 06-fused-attention.py:226:25 ]
	v_exp_f32_e32 v103, v111
	.loc	1 98 17                         ; 06-fused-attention.py:98:17 @[ 06-fused-attention.py:226:25 ]
	ds_read_b64_tr_b16 v[104:105], v82 offset:6144
	ds_read_b64_tr_b16 v[106:107], v83 offset:7168
.Ltmp22:
	.loc	2 358 12                        ; standard.py:358:12 @[ 06-fused-attention.py:83:16 @[ 06-fused-attention.py:226:25 ] ]
	v_pk_add_f32 v[32:33], v[32:33], v[62:63]
	v_pk_add_f32 v[40:41], v[112:113], v[114:115]
	v_pk_add_f32 v[42:43], v[116:117], v[118:119]
	v_pk_add_f32 v[44:45], v[44:45], v[46:47]
	v_pk_add_f32 v[46:47], v[48:49], v[50:51]
.Ltmp23:
	.loc	1 101 15                        ; 06-fused-attention.py:101:15 @[ 06-fused-attention.py:226:25 ]
	s_waitcnt lgkmcnt(2)
	v_mfma_f32_32x32x16_f16 v[0:15], v[126:129], v[36:39], v[0:15]
.Ltmp24:
	.loc	2 358 12                        ; standard.py:358:12 @[ 06-fused-attention.py:83:16 @[ 06-fused-attention.py:226:25 ] ]
	v_add_f32_e64 v48, v52, v54
	v_add_f32_e64 v49, v53, v55
	v_add_f32_e64 v50, v56, v58
	v_add_f32_e64 v51, v57, v59
.Ltmp25:
	.loc	1 99 13                         ; 06-fused-attention.py:99:13 @[ 06-fused-attention.py:226:25 ]
	v_cvt_pk_f16_f32 v36, v56, v57
	v_cvt_pk_f16_f32 v37, v58, v59
	v_cvt_pk_f16_f32 v38, v60, v61
	v_cvt_pk_f16_f32 v39, v102, v103
.Ltmp26:
	.loc	2 358 12                        ; standard.py:358:12 @[ 06-fused-attention.py:83:16 @[ 06-fused-attention.py:226:25 ] ]
	v_pk_add_f32 v[52:53], v[60:61], v[102:103]
	v_pk_add_f32 v[32:33], v[32:33], v[40:41]
.Ltmp27:
	.loc	1 101 15                        ; 06-fused-attention.py:101:15 @[ 06-fused-attention.py:226:25 ]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[16:31], v[104:107], v[36:39], v[16:31]
.Ltmp28:
	.loc	2 358 12                        ; standard.py:358:12 @[ 06-fused-attention.py:83:16 @[ 06-fused-attention.py:226:25 ] ]
	v_add_f32_e64 v40, v42, v44
	v_add_f32_e64 v41, v43, v45
	v_add_f32_e64 v42, v46, v48
	v_add_f32_e64 v43, v47, v49
	v_add_f32_e64 v44, v50, v52
	v_add_f32_e64 v45, v51, v53
	v_pk_add_f32 v[32:33], v[32:33], v[40:41]
.Ltmp29:
	.loc	1 104 15                        ; 06-fused-attention.py:104:15 @[ 06-fused-attention.py:226:25 ]
	v_mul_f32_e32 v35, v69, v120
	v_mov_b32_e32 v84, v34
	.loc	1 101 15                        ; 06-fused-attention.py:101:15 @[ 06-fused-attention.py:226:25 ]
	v_mfma_f32_32x32x16_f16 v[0:15], v[122:125], v[36:39], v[0:15]
.Ltmp30:
	.loc	2 358 12                        ; standard.py:358:12 @[ 06-fused-attention.py:83:16 @[ 06-fused-attention.py:226:25 ] ]
	v_add_f32_e64 v36, v42, v44
	v_add_f32_e64 v37, v43, v45
	v_add_f32_e64 v32, v32, v36
	v_add_f32_e64 v33, v33, v37
.Ltmp31:
	.loc	2 331 12                        ; standard.py:331:12 @[ standard.py:358:12 @[ 06-fused-attention.py:83:16 @[ 06-fused-attention.py:226:25 ] ] ]
	v_add_f32_e32 v32, v32, v33
.Ltmp32:
	.loc	2 358 12                        ; standard.py:358:12 @[ 06-fused-attention.py:83:16 @[ 06-fused-attention.py:226:25 ] ]
	v_mov_b32_e32 v33, v32
	s_nop 1
	v_permlane32_swap_b32_e32 v32, v33
.Ltmp33:
	.loc	2 331 12                        ; standard.py:331:12 @[ standard.py:358:12 @[ 06-fused-attention.py:83:16 @[ 06-fused-attention.py:226:25 ] ] ]
	v_add_f32_e32 v32, v32, v33
.Ltmp34:
	.loc	1 104 15                        ; 06-fused-attention.py:104:15 @[ 06-fused-attention.py:226:25 ]
	v_add_f32_e32 v69, v32, v35
	.loc	1 67 5                          ; 06-fused-attention.py:67:5 @[ 06-fused-attention.py:226:25 ]
	s_cbranch_scc1 .LBB0_2
	s_branch .LBB0_6
.Ltmp35:
.LBB0_5:
	.loc	1 226 25                        ; 06-fused-attention.py:226:25
	v_mov_b32_e32 v69, 1.0
	v_mov_b32_e32 v34, 0xff800000
	v_mov_b32_e32 v16, v65
	v_mov_b32_e32 v17, v65
	v_mov_b32_e32 v18, v65
	v_mov_b32_e32 v19, v65
	v_mov_b32_e32 v20, v65
	v_mov_b32_e32 v21, v65
	v_mov_b32_e32 v22, v65
	v_mov_b32_e32 v23, v65
	v_mov_b32_e32 v24, v65
	v_mov_b32_e32 v25, v65
	v_mov_b32_e32 v26, v65
	v_mov_b32_e32 v27, v65
	v_mov_b32_e32 v28, v65
	v_mov_b32_e32 v29, v65
	v_mov_b32_e32 v30, v65
	v_mov_b32_e32 v31, v65
	v_mov_b32_e32 v0, v65
	v_mov_b32_e32 v1, v65
	v_mov_b32_e32 v2, v65
	v_mov_b32_e32 v3, v65
	v_mov_b32_e32 v4, v65
	v_mov_b32_e32 v5, v65
	v_mov_b32_e32 v6, v65
	v_mov_b32_e32 v7, v65
	v_mov_b32_e32 v8, v65
	v_mov_b32_e32 v9, v65
	v_mov_b32_e32 v10, v65
	v_mov_b32_e32 v11, v65
	v_mov_b32_e32 v12, v65
	v_mov_b32_e32 v13, v65
	v_mov_b32_e32 v14, v65
	v_mov_b32_e32 v15, v65
.LBB0_6:                                ; %._crit_edge
	.loc	1 211 34                        ; 06-fused-attention.py:211:34
	s_lshr_b32 s2, s3, 1
	v_or_b32_e32 v64, s2, v71
	.loc	1 241 12                        ; 06-fused-attention.py:241:12
	v_log_f32_e32 v36, v69
	.loc	1 242 11                        ; 06-fused-attention.py:242:11
	v_div_scale_f32 v37, s[2:3], v69, v69, v16
	v_rcp_f32_e32 v38, v37
	.loc	1 221 9                         ; 06-fused-attention.py:221:9
	v_lshrrev_b32_e32 v35, 2, v70
	.loc	1 241 5                         ; 06-fused-attention.py:241:5
	v_add_f32_e32 v34, v34, v36
	.loc	1 242 11                        ; 06-fused-attention.py:242:11
	v_div_scale_f32 v36, vcc, v16, v69, v16
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v17
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v16, v36, v69, v16
	v_div_scale_f32 v36, vcc, v17, v69, v17
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v18
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v17, v36, v69, v17
	v_div_scale_f32 v36, vcc, v18, v69, v18
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v19
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v18, v36, v69, v18
	v_div_scale_f32 v36, vcc, v19, v69, v19
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v20
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v19, v36, v69, v19
	v_div_scale_f32 v36, vcc, v20, v69, v20
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v21
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v20, v36, v69, v20
	v_div_scale_f32 v36, vcc, v21, v69, v21
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v22
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v21, v36, v69, v21
	v_div_scale_f32 v36, vcc, v22, v69, v22
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v23
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v22, v36, v69, v22
	v_div_scale_f32 v36, vcc, v23, v69, v23
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v24
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v23, v36, v69, v23
	v_div_scale_f32 v36, vcc, v24, v69, v24
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v25
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v24, v36, v69, v24
	v_div_scale_f32 v36, vcc, v25, v69, v25
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v26
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v25, v36, v69, v25
	v_div_scale_f32 v36, vcc, v26, v69, v26
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v27
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v26, v36, v69, v26
	v_div_scale_f32 v36, vcc, v27, v69, v27
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v28
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v27, v36, v69, v27
	v_div_scale_f32 v36, vcc, v28, v69, v28
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v29
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v28, v36, v69, v28
	v_div_scale_f32 v36, vcc, v29, v69, v29
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v30
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v29, v36, v69, v29
	v_div_scale_f32 v36, vcc, v30, v69, v30
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v31
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v30, v36, v69, v30
	v_div_scale_f32 v36, vcc, v31, v69, v31
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v0
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v31, v36, v69, v31
	v_div_scale_f32 v36, vcc, v0, v69, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v36, v38
	v_fma_f32 v40, -v37, v39, v36
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v36, -v37, v39, v36
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v1
	v_div_fmas_f32 v36, v36, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v36, v36, v69, v0
	v_div_scale_f32 v0, vcc, v1, v69, v1
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v39, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v39, v38
	v_mul_f32_e32 v39, v0, v38
	v_fma_f32 v40, -v37, v39, v0
	v_fmac_f32_e32 v39, v40, v38
	v_fma_f32 v0, -v37, v39, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v37, s[2:3], v69, v69, v2
	v_div_fmas_f32 v0, v0, v38, v39
	v_rcp_f32_e32 v38, v37
	v_div_fixup_f32 v39, v0, v69, v1
	v_div_scale_f32 v0, vcc, v2, v69, v2
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v1, -v37, v38, 1.0
	v_fmac_f32_e32 v38, v1, v38
	v_mul_f32_e32 v1, v0, v38
	v_fma_f32 v40, -v37, v1, v0
	v_fmac_f32_e32 v1, v40, v38
	v_fma_f32 v0, -v37, v1, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_fmas_f32 v0, v0, v38, v1
	v_div_scale_f32 v1, s[2:3], v69, v69, v3
	v_rcp_f32_e32 v37, v1
	v_div_fixup_f32 v38, v0, v69, v2
	v_div_scale_f32 v0, vcc, v3, v69, v3
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v2, -v1, v37, 1.0
	v_fmac_f32_e32 v37, v2, v37
	v_mul_f32_e32 v2, v0, v37
	v_fma_f32 v40, -v1, v2, v0
	v_fmac_f32_e32 v2, v40, v37
	v_fma_f32 v0, -v1, v2, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v4
	v_div_fmas_f32 v0, v0, v37, v2
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v37, v0, v69, v3
	v_div_scale_f32 v0, vcc, v4, v69, v4
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v40, -v1, v3, v0
	v_fmac_f32_e32 v3, v40, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v5
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v40, v0, v69, v4
	v_div_scale_f32 v0, vcc, v5, v69, v5
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v6
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v41, v0, v69, v5
	v_div_scale_f32 v0, vcc, v6, v69, v6
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v7
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v42, v0, v69, v6
	v_div_scale_f32 v0, vcc, v7, v69, v7
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v8
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v43, v0, v69, v7
	v_div_scale_f32 v0, vcc, v8, v69, v8
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v9
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v44, v0, v69, v8
	v_div_scale_f32 v0, vcc, v9, v69, v9
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v10
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v45, v0, v69, v9
	v_div_scale_f32 v0, vcc, v10, v69, v10
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v11
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v46, v0, v69, v10
	v_div_scale_f32 v0, vcc, v11, v69, v11
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v12
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v47, v0, v69, v11
	v_div_scale_f32 v0, vcc, v12, v69, v12
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v13
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v48, v0, v69, v12
	v_div_scale_f32 v0, vcc, v13, v69, v13
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v14
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v49, v0, v69, v13
	v_div_scale_f32 v0, vcc, v14, v69, v14
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_scale_f32 v1, s[2:3], v69, v69, v15
	v_div_fmas_f32 v0, v0, v2, v3
	v_rcp_f32_e32 v2, v1
	v_div_fixup_f32 v50, v0, v69, v14
	v_div_scale_f32 v0, vcc, v15, v69, v15
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 3
	v_fma_f32 v3, -v1, v2, 1.0
	v_fmac_f32_e32 v2, v3, v2
	v_mul_f32_e32 v3, v0, v2
	v_fma_f32 v4, -v1, v3, v0
	v_fmac_f32_e32 v3, v4, v2
	v_fma_f32 v0, -v1, v3, v0
	s_setreg_imm32_b32 hwreg(HW_REG_MODE, 4, 2), 0
	v_div_fmas_f32 v0, v0, v2, v3
	v_div_fixup_f32 v15, v0, v69, v15
	.loc	1 244 5                         ; 06-fused-attention.py:244:5
	v_add_lshl_u32 v0, s16, v64, 2
	v_bfrev_b32_e32 v51, 1
	.loc	1 221 9                         ; 06-fused-attention.py:221:9
	v_lshl_add_u64 v[32:33], s[16:17], 0, v[64:65]
	v_or_b32_e32 v35, s6, v35
	.loc	1 244 5                         ; 06-fused-attention.py:244:5
	v_cndmask_b32_e64 v52, v51, v0, s[0:1]
	.loc	1 245 36                        ; 06-fused-attention.py:245:36
	v_cvt_pk_f16_f32 v0, v16, v17
	.loc	1 245 5 is_stmt 0               ; 06-fused-attention.py:245:5
	v_lshlrev_b32_e32 v16, 6, v64
	.loc	1 245 36                        ; 06-fused-attention.py:245:36
	v_cvt_pk_f16_f32 v1, v18, v19
	v_cvt_pk_f16_f32 v2, v20, v21
	v_cvt_pk_f16_f32 v3, v22, v23
	.loc	1 245 5                         ; 06-fused-attention.py:245:5
	v_add_lshl_u32 v20, v35, v16, 1
	.loc	1 221 9 is_stmt 1               ; 06-fused-attention.py:221:9
	v_cmp_gt_u64_e32 vcc, s[18:19], v[32:33]
	.loc	1 244 5                         ; 06-fused-attention.py:244:5
	s_and_b32 s5, s5, 0xffff
	s_mov_b32 s6, s26
	s_mov_b32 s7, s27
	.loc	1 245 5                         ; 06-fused-attention.py:245:5
	v_or_b32_e32 v17, 16, v35
	.loc	1 245 36 is_stmt 0              ; 06-fused-attention.py:245:36
	v_permlane32_swap_b32_e32 v0, v2
	v_permlane32_swap_b32_e32 v1, v3
	.loc	1 245 5                         ; 06-fused-attention.py:245:5
	s_and_b32 s21, s21, 0xffff
	s_mov_b32 s22, s26
	s_mov_b32 s23, s27
	v_cndmask_b32_e32 v20, v51, v20, vcc
	.loc	1 245 36                        ; 06-fused-attention.py:245:36
	v_cvt_pk_f16_f32 v4, v24, v25
	v_cvt_pk_f16_f32 v5, v26, v27
	v_cvt_pk_f16_f32 v6, v28, v29
	v_cvt_pk_f16_f32 v7, v30, v31
	.loc	1 244 5 is_stmt 1               ; 06-fused-attention.py:244:5
	buffer_store_dword v34, v52, s[4:7], 0 offen
	.loc	1 245 5                         ; 06-fused-attention.py:245:5
	buffer_store_dwordx4 v[0:3], v20, s[20:23], 0 offen
	v_or_b32_e32 v18, 32, v35
	.loc	1 245 36 is_stmt 0              ; 06-fused-attention.py:245:36
	v_permlane32_swap_b32_e32 v4, v6
	.loc	1 245 5                         ; 06-fused-attention.py:245:5
	v_add_lshl_u32 v0, v17, v16, 1
	.loc	1 245 36                        ; 06-fused-attention.py:245:36
	v_permlane32_swap_b32_e32 v5, v7
	.loc	1 245 5                         ; 06-fused-attention.py:245:5
	v_cndmask_b32_e32 v0, v51, v0, vcc
	.loc	1 245 36                        ; 06-fused-attention.py:245:36
	v_cvt_pk_f16_f32 v8, v36, v39
	v_cvt_pk_f16_f32 v9, v38, v37
	v_cvt_pk_f16_f32 v10, v40, v41
	v_cvt_pk_f16_f32 v11, v42, v43
	.loc	1 245 5                         ; 06-fused-attention.py:245:5
	buffer_store_dwordx4 v[4:7], v0, s[20:23], 0 offen
	v_add_lshl_u32 v0, v18, v16, 1
	v_or_b32_e32 v19, 48, v35
	.loc	1 245 36                        ; 06-fused-attention.py:245:36
	v_permlane32_swap_b32_e32 v8, v10
	v_permlane32_swap_b32_e32 v9, v11
	.loc	1 245 5                         ; 06-fused-attention.py:245:5
	v_cndmask_b32_e32 v0, v51, v0, vcc
	.loc	1 245 36                        ; 06-fused-attention.py:245:36
	v_cvt_pk_f16_f32 v12, v44, v45
	v_cvt_pk_f16_f32 v13, v46, v47
	v_cvt_pk_f16_f32 v14, v48, v49
	v_cvt_pk_f16_f32 v15, v50, v15
	.loc	1 245 5                         ; 06-fused-attention.py:245:5
	buffer_store_dwordx4 v[8:11], v0, s[20:23], 0 offen
	v_add_lshl_u32 v0, v19, v16, 1
	.loc	1 245 36                        ; 06-fused-attention.py:245:36
	v_permlane32_swap_b32_e32 v12, v14
	v_permlane32_swap_b32_e32 v13, v15
	.loc	1 245 5                         ; 06-fused-attention.py:245:5
	v_cndmask_b32_e32 v0, v51, v0, vcc
	buffer_store_dwordx4 v[12:15], v0, s[20:23], 0 offen
	.loc	1 177 1 is_stmt 1               ; 06-fused-attention.py:177:1
	s_endpgm
.Ltmp36:
.Lfunc_end0:
	.size	_attn_fwd, .Lfunc_end0-_attn_fwd
	.cfi_endproc
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _attn_fwd
		.amdhsa_group_segment_fixed_size 16384
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 80
		.amdhsa_user_sgpr_count 16
		.amdhsa_user_sgpr_dispatch_ptr 0
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 0
		.amdhsa_user_sgpr_kernarg_preload_length 14
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_enable_private_segment 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 1
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 130
		.amdhsa_next_free_sgpr 96
		.amdhsa_accum_offset 132
		.amdhsa_reserve_vcc 1
		.amdhsa_reserve_xnack_mask 1
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 0
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_tg_split 0
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.text
                                        ; -- End function
	.set .L_attn_fwd.num_vgpr, 130
	.set .L_attn_fwd.num_agpr, 0
	.set .L_attn_fwd.numbered_sgpr, 28
	.set .L_attn_fwd.num_named_barrier, 0
	.set .L_attn_fwd.private_seg_size, 0
	.set .L_attn_fwd.uses_vcc, 1
	.set .L_attn_fwd.uses_flat_scratch, 0
	.set .L_attn_fwd.has_dyn_sized_stack, 0
	.set .L_attn_fwd.has_recursion, 0
	.set .L_attn_fwd.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 6076
; TotalNumSgprs: 34
; NumVgprs: 130
; NumAgprs: 0
; TotalNumVgprs: 130
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 192
; IeeeMode: 1
; LDSByteSize: 16384 bytes/workgroup (compile time only)
; SGPRBlocks: 12
; VGPRBlocks: 16
; NumSGPRsForWavesPerEU: 102
; NumVGPRsForWavesPerEU: 130
; AccumOffset: 132
; Occupancy: 3
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 16
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 32
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.text
	.p2alignl 6, 3212836864
	.fill 256, 4, 3212836864
	.section	.AMDGPU.gpr_maximums,"",@progbits
	.set amdgpu.max_num_vgpr, 0
	.set amdgpu.max_num_agpr, 0
	.set amdgpu.max_num_sgpr, 0
	.set amdgpu.max_num_named_barrier, 0
	.text
	.section	.debug_abbrev,"",@progbits
	.byte	1                               ; Abbreviation Code
	.byte	17                              ; DW_TAG_compile_unit
	.byte	1                               ; DW_CHILDREN_yes
	.byte	37                              ; DW_AT_producer
	.byte	14                              ; DW_FORM_strp
	.byte	19                              ; DW_AT_language
	.byte	5                               ; DW_FORM_data2
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	16                              ; DW_AT_stmt_list
	.byte	23                              ; DW_FORM_sec_offset
	.byte	27                              ; DW_AT_comp_dir
	.byte	14                              ; DW_FORM_strp
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	2                               ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	32                              ; DW_AT_inline
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	3                               ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	4                               ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	1                               ; DW_CHILDREN_yes
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	85                              ; DW_AT_ranges
	.byte	23                              ; DW_FORM_sec_offset
	.byte	88                              ; DW_AT_call_file
	.byte	11                              ; DW_FORM_data1
	.byte	89                              ; DW_AT_call_line
	.byte	11                              ; DW_FORM_data1
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	5                               ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	0                               ; DW_CHILDREN_no
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	85                              ; DW_AT_ranges
	.byte	23                              ; DW_FORM_sec_offset
	.byte	88                              ; DW_AT_call_file
	.byte	11                              ; DW_FORM_data1
	.byte	89                              ; DW_AT_call_line
	.byte	11                              ; DW_FORM_data1
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	6                               ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	0                               ; DW_CHILDREN_no
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	85                              ; DW_AT_ranges
	.byte	23                              ; DW_FORM_sec_offset
	.byte	88                              ; DW_AT_call_file
	.byte	11                              ; DW_FORM_data1
	.byte	89                              ; DW_AT_call_line
	.byte	5                               ; DW_FORM_data2
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	0                               ; EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 ; Length of Unit
.Ldebug_info_start0:
	.short	4                               ; DWARF version number
	.long	.debug_abbrev                   ; Offset Into Abbrev. Section
	.byte	8                               ; Address Size (in bytes)
	.byte	1                               ; Abbrev [1] 0xb:0x78 DW_TAG_compile_unit
	.long	.Linfo_string0                  ; DW_AT_producer
	.short	2                               ; DW_AT_language
	.long	.Linfo_string1                  ; DW_AT_name
	.long	.Lline_table_start0             ; DW_AT_stmt_list
	.long	.Linfo_string2                  ; DW_AT_comp_dir
                                        ; DW_AT_APPLE_optimized
	.quad	.Lfunc_begin0                   ; DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       ; DW_AT_high_pc
	.byte	2                               ; Abbrev [2] 0x2a:0x6 DW_TAG_subprogram
	.long	.Linfo_string3                  ; DW_AT_name
	.byte	1                               ; DW_AT_inline
	.byte	3                               ; Abbrev [3] 0x30:0x52 DW_TAG_subprogram
	.quad	.Lfunc_begin0                   ; DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       ; DW_AT_high_pc
	.long	42                              ; DW_AT_abstract_origin
	.byte	4                               ; Abbrev [4] 0x41:0x40 DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges0                 ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	226                             ; DW_AT_call_line
	.byte	25                              ; DW_AT_call_column
	.byte	4                               ; Abbrev [4] 0x4d:0x19 DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges1                 ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	78                              ; DW_AT_call_line
	.byte	36                              ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x59:0xc DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges2                 ; DW_AT_ranges
	.byte	2                               ; DW_AT_call_file
	.byte	228                             ; DW_AT_call_line
	.byte	17                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	4                               ; Abbrev [4] 0x66:0x1a DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges3                 ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	83                              ; DW_AT_call_line
	.byte	16                              ; DW_AT_call_column
	.byte	6                               ; Abbrev [6] 0x72:0xd DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges4                 ; DW_AT_ranges
	.byte	2                               ; DW_AT_call_file
	.short	358                             ; DW_AT_call_line
	.byte	12                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.quad	.Ltmp1-.Lfunc_begin0
	.quad	.Ltmp2-.Lfunc_begin0
	.quad	.Ltmp3-.Lfunc_begin0
	.quad	.Ltmp4-.Lfunc_begin0
	.quad	.Ltmp5-.Lfunc_begin0
	.quad	.Ltmp6-.Lfunc_begin0
	.quad	.Ltmp7-.Lfunc_begin0
	.quad	.Ltmp35-.Lfunc_begin0
	.quad	0
	.quad	0
.Ldebug_ranges1:
	.quad	.Ltmp8-.Lfunc_begin0
	.quad	.Ltmp9-.Lfunc_begin0
	.quad	.Ltmp10-.Lfunc_begin0
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp12-.Lfunc_begin0
	.quad	.Ltmp13-.Lfunc_begin0
	.quad	.Ltmp14-.Lfunc_begin0
	.quad	.Ltmp16-.Lfunc_begin0
	.quad	.Ltmp17-.Lfunc_begin0
	.quad	.Ltmp19-.Lfunc_begin0
	.quad	0
	.quad	0
.Ldebug_ranges2:
	.quad	.Ltmp8-.Lfunc_begin0
	.quad	.Ltmp9-.Lfunc_begin0
	.quad	.Ltmp10-.Lfunc_begin0
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp12-.Lfunc_begin0
	.quad	.Ltmp13-.Lfunc_begin0
	.quad	.Ltmp14-.Lfunc_begin0
	.quad	.Ltmp15-.Lfunc_begin0
	.quad	.Ltmp18-.Lfunc_begin0
	.quad	.Ltmp19-.Lfunc_begin0
	.quad	0
	.quad	0
.Ldebug_ranges3:
	.quad	.Ltmp22-.Lfunc_begin0
	.quad	.Ltmp23-.Lfunc_begin0
	.quad	.Ltmp24-.Lfunc_begin0
	.quad	.Ltmp25-.Lfunc_begin0
	.quad	.Ltmp26-.Lfunc_begin0
	.quad	.Ltmp27-.Lfunc_begin0
	.quad	.Ltmp28-.Lfunc_begin0
	.quad	.Ltmp29-.Lfunc_begin0
	.quad	.Ltmp30-.Lfunc_begin0
	.quad	.Ltmp34-.Lfunc_begin0
	.quad	0
	.quad	0
.Ldebug_ranges4:
	.quad	.Ltmp31-.Lfunc_begin0
	.quad	.Ltmp32-.Lfunc_begin0
	.quad	.Ltmp33-.Lfunc_begin0
	.quad	.Ltmp34-.Lfunc_begin0
	.quad	0
	.quad	0
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"triton"                        ; string offset=0 ; triton
.Linfo_string1:
	.asciz	"06-fused-attention.py"         ; string offset=7 ; 06-fused-attention.py
.Linfo_string2:
	.asciz	"/home/plotfi/TRITON_AMD/triton/python/tutorials" ; string offset=29 ; /home/plotfi/TRITON_AMD/triton/python/tutorials
.Linfo_string3:
	.asciz	"_attn_fwd"                     ; string offset=77 ; _attn_fwd
	.section	".note.GNU-stack","",@progbits
	.amdgpu_metadata
---
amdhsa.kernels:
  - .agpr_count:     0
    .args:
      - .offset:         0
        .size:           4
        .value_kind:     by_value
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .offset:         16
        .size:           4
        .value_kind:     by_value
      - .offset:         20
        .size:           4
        .value_kind:     by_value
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         32
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         40
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         48
        .size:           8
        .value_kind:     global_buffer
      - .offset:         56
        .size:           4
        .value_kind:     by_value
      - .address_space:  global
        .offset:         64
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         72
        .size:           8
        .value_kind:     global_buffer
    .group_segment_fixed_size: 16384
    .kernarg_segment_align: 8
    .kernarg_segment_size: 80
    .max_flat_workgroup_size: 256
    .name:           _attn_fwd
    .private_segment_fixed_size: 0
    .sgpr_count:     34
    .sgpr_spill_count: 0
    .symbol:         _attn_fwd.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     130
    .vgpr_spill_count: 0
    .wavefront_size: 64
amdhsa.target:   amdgpu9.50-amd-amdhsa-unknown-gfx950
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
	.section	.debug_line,"",@progbits
.Lline_table_start0:
