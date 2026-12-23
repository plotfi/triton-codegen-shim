	.amdgcn_target "amdgpu9.50-amd-amdhsa-unknown-gfx950"
	.amdhsa_code_object_version 5
	.text
	.globl	matmul_kernel                   ; -- Begin function matmul_kernel
	.p2align	8
	.type	matmul_kernel,@function
matmul_kernel:                          ; @matmul_kernel
.Lfunc_begin0:
	.cfi_sections .debug_frame
	.cfi_startproc
; %bb.7:
	.file	1 "/home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23/benches" "matmul.py"
	.loc	1 16 0 prologue_end             ; matmul.py:16:0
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
.Ltmp1:
	.file	2 "/home/plotfi/TRITON_AMD/triton/python/triton/language" "standard.py"
	.loc	2 44 13 is_stmt 1               ; standard.py:44:13 @[ matmul.py:21:17 ]
	s_add_i32 s0, s9, 0xff
	.loc	2 44 12 is_stmt 0               ; standard.py:44:12 @[ matmul.py:21:17 ]
	s_ashr_i32 s1, s0, 31
	s_lshr_b32 s1, s1, 24
	s_add_i32 s0, s0, s1
	s_ashr_i32 s0, s0, 8
.Ltmp2:
	.loc	1 22 24 is_stmt 1               ; matmul.py:22:24
	s_mul_i32 s0, s0, 6
	.loc	1 23 16                         ; matmul.py:23:16
	s_abs_i32 s1, s0
	v_cvt_f32_u32_e32 v1, s1
	s_mov_b64 s[24:25], s[6:7]
	s_sub_i32 s7, 0, s1
	s_mov_b64 s[20:21], s[2:3]
	v_rcp_f32_e32 v1, v1
.Ltmp3:
	.loc	2 44 13                         ; standard.py:44:13 @[ matmul.py:20:17 ]
	s_add_i32 s2, s8, 0xff
.Ltmp4:
	.loc	1 23 16                         ; matmul.py:23:16
	s_abs_i32 s6, s16
.Ltmp5:
	.loc	2 44 12                         ; standard.py:44:12 @[ matmul.py:20:17 ]
	s_ashr_i32 s3, s2, 31
.Ltmp6:
	.loc	1 23 16                         ; matmul.py:23:16
	v_mul_f32_e32 v1, 0x4f7ffffe, v1
	v_cvt_u32_f32_e32 v1, v1
.Ltmp7:
	.loc	2 44 12                         ; standard.py:44:12 @[ matmul.py:20:17 ]
	s_lshr_b32 s3, s3, 24
.Ltmp8:
	.loc	1 44 13 is_stmt 0               ; matmul.py:44:13
	v_readfirstlane_b32 s19, v0
.Ltmp9:
	.loc	2 44 12                         ; standard.py:44:12 @[ matmul.py:20:17 ]
	s_add_i32 s2, s2, s3
.Ltmp10:
	.loc	1 23 16 is_stmt 1               ; matmul.py:23:16
	v_readfirstlane_b32 s14, v1
	s_mul_i32 s7, s7, s14
	s_mul_hi_u32 s7, s14, s7
	s_add_i32 s14, s14, s7
	s_mul_hi_u32 s7, s6, s14
	s_mul_i32 s14, s7, s1
	s_xor_b32 s3, s16, s0
	s_sub_i32 s6, s6, s14
	.loc	1 44 13                         ; matmul.py:44:13
	s_lshr_b32 s27, s19, 6
.Ltmp11:
	.loc	2 44 12 is_stmt 0               ; standard.py:44:12 @[ matmul.py:20:17 ]
	s_ashr_i32 s2, s2, 8
.Ltmp12:
	.loc	1 23 16 is_stmt 1               ; matmul.py:23:16
	s_ashr_i32 s3, s3, 31
	s_add_i32 s14, s7, 1
	s_sub_i32 s15, s6, s1
	s_cmp_ge_u32 s6, s1
	s_cselect_b32 s7, s14, s7
	s_cselect_b32 s6, s15, s6
	s_add_i32 s14, s7, 1
	s_cmp_ge_u32 s6, s1
	s_cselect_b32 s1, s14, s7
	s_xor_b32 s1, s1, s3
	s_sub_i32 s1, s1, s3
	.loc	1 24 19                         ; matmul.py:24:19
	s_mul_i32 s3, s1, 6
	.loc	1 25 24                         ; matmul.py:25:24
	s_sub_i32 s2, s2, s3
	.loc	1 25 20 is_stmt 0               ; matmul.py:25:20
	s_min_i32 s2, s2, 6
	.loc	1 27 13 is_stmt 1               ; matmul.py:27:13
	s_abs_i32 s6, s2
	v_cvt_f32_u32_e32 v1, s6
	s_sub_i32 s14, 0, s6
	.loc	1 26 29                         ; matmul.py:26:29
	s_mul_i32 s1, s1, s0
	s_sub_i32 s0, s16, s1
	.loc	1 27 13                         ; matmul.py:27:13
	v_rcp_f32_e32 v1, v1
	s_abs_i32 s7, s0
	s_xor_b32 s1, s0, s2
	s_ashr_i32 s1, s1, 31
	v_mul_f32_e32 v1, 0x4f7ffffe, v1
	v_cvt_u32_f32_e32 v1, v1
	.loc	1 43 13                         ; matmul.py:43:13
	s_mov_b32 s23, 0x27000
	s_mov_b32 s22, 0x7ffffffe
	s_mov_b32 s26, 0
	.loc	1 27 13                         ; matmul.py:27:13
	v_readfirstlane_b32 s15, v1
	s_mul_i32 s14, s14, s15
	s_mul_hi_u32 s14, s15, s14
	s_add_i32 s15, s15, s14
	s_mul_hi_u32 s14, s7, s15
	s_mul_i32 s15, s14, s6
	s_sub_i32 s7, s7, s15
	s_add_i32 s15, s14, 1
	s_sub_i32 s16, s7, s6
	s_cmp_ge_u32 s7, s6
	s_cselect_b32 s14, s15, s14
	s_cselect_b32 s7, s16, s7
	s_add_i32 s15, s14, 1
	s_cmp_ge_u32 s7, s6
	s_cselect_b32 s6, s15, s14
	s_xor_b32 s6, s6, s1
	s_sub_i32 s1, s6, s1
	.loc	1 26 28                         ; matmul.py:26:28
	s_mul_i32 s2, s1, s2
	s_sub_i32 s0, s0, s2
	.loc	1 36 15                         ; matmul.py:36:15
	s_abs_i32 s2, s8
	v_cvt_f32_u32_e32 v2, s2
	.loc	1 36 39 is_stmt 0               ; matmul.py:36:39
	v_lshlrev_b32_e32 v1, 1, v0
	.loc	1 26 13 is_stmt 1               ; matmul.py:26:13
	s_add_i32 s0, s0, s3
	.loc	1 36 39                         ; matmul.py:36:39
	v_and_b32_e32 v1, 0x70, v1
	.loc	1 36 15 is_stmt 0               ; matmul.py:36:15
	v_rcp_f32_e32 v2, v2
	.loc	1 36 16                         ; matmul.py:36:16
	s_lshl_b32 s16, s0, 8
	.loc	1 36 39                         ; matmul.py:36:39
	v_or_b32_e32 v3, s27, v1
	.loc	1 36 15                         ; matmul.py:36:15
	s_sub_i32 s3, 0, s2
	v_mul_f32_e32 v2, 0x4f7ffffe, v2
	v_cvt_u32_f32_e32 v2, v2
	.loc	1 36 16                         ; matmul.py:36:16
	v_or_b32_e32 v3, s16, v3
	.loc	1 36 15                         ; matmul.py:36:15
	s_bfe_i32 s0, s0, 0x10017
	v_add_u32_e32 v3, s0, v3
	v_mul_lo_u32 v6, s3, v2
	v_mul_hi_u32 v6, v2, v6
	v_xor_b32_e32 v5, s0, v3
	v_add_u32_e32 v2, v2, v6
	v_mul_hi_u32 v6, v5, v2
	v_mul_lo_u32 v6, v6, s2
	v_sub_u32_e32 v5, v5, v6
	v_subrev_u32_e32 v6, s2, v5
	v_cmp_le_u32_e32 vcc, s2, v5
	.loc	1 37 15 is_stmt 1               ; matmul.py:37:15
	s_abs_i32 s3, s9
	.loc	1 36 39                         ; matmul.py:36:39
	v_lshlrev_b32_e32 v1, 3, v0
	.loc	1 36 15 is_stmt 0               ; matmul.py:36:15
	v_cndmask_b32_e32 v5, v5, v6, vcc
	v_subrev_u32_e32 v6, s2, v5
	v_cmp_le_u32_e32 vcc, s2, v5
	.loc	1 36 39                         ; matmul.py:36:39
	v_and_b32_e32 v4, 0xf8, v1
	.loc	1 37 16 is_stmt 1               ; matmul.py:37:16
	s_lshl_b32 s17, s1, 8
	.loc	1 36 15                         ; matmul.py:36:15
	v_cndmask_b32_e32 v5, v5, v6, vcc
	v_add_u32_e32 v6, 8, v3
	v_xor_b32_e32 v6, s0, v6
	v_mul_hi_u32 v7, v6, v2
	v_mul_lo_u32 v7, v7, s2
	v_sub_u32_e32 v6, v6, v7
	v_subrev_u32_e32 v7, s2, v6
	v_cmp_le_u32_e32 vcc, s2, v6
	v_xor_b32_e32 v5, s0, v5
	v_subrev_u32_e32 v5, s0, v5
	v_cndmask_b32_e32 v6, v6, v7, vcc
	v_subrev_u32_e32 v7, s2, v6
	v_cmp_le_u32_e32 vcc, s2, v6
	.loc	1 37 16                         ; matmul.py:37:16
	v_or_b32_e32 v4, s17, v4
	.loc	1 39 54                         ; matmul.py:39:54
	v_and_b32_e32 v128, 56, v1
	.loc	1 36 15                         ; matmul.py:36:15
	v_cndmask_b32_e32 v6, v6, v7, vcc
	v_add_u32_e32 v7, 0x80, v3
	v_xor_b32_e32 v7, s0, v7
	v_mul_hi_u32 v8, v7, v2
	v_mul_lo_u32 v8, v8, s2
	v_sub_u32_e32 v7, v7, v8
	v_add_u32_e32 v3, 0x88, v3
	v_subrev_u32_e32 v8, s2, v7
	v_cmp_le_u32_e32 vcc, s2, v7
	v_xor_b32_e32 v3, s0, v3
	v_mul_hi_u32 v2, v3, v2
	v_cndmask_b32_e32 v7, v7, v8, vcc
	v_subrev_u32_e32 v8, s2, v7
	v_cmp_le_u32_e32 vcc, s2, v7
	v_mul_lo_u32 v2, v2, s2
	v_sub_u32_e32 v2, v3, v2
	v_cndmask_b32_e32 v7, v7, v8, vcc
	.loc	1 37 15                         ; matmul.py:37:15
	v_cvt_f32_u32_e32 v8, s3
	.loc	1 36 15                         ; matmul.py:36:15
	v_subrev_u32_e32 v3, s2, v2
	v_cmp_le_u32_e32 vcc, s2, v2
	v_xor_b32_e32 v6, s0, v6
	v_xor_b32_e32 v7, s0, v7
	v_cndmask_b32_e32 v2, v2, v3, vcc
	v_subrev_u32_e32 v3, s2, v2
	v_cmp_le_u32_e32 vcc, s2, v2
	v_subrev_u32_e32 v6, s0, v6
	v_subrev_u32_e32 v7, s0, v7
	v_cndmask_b32_e32 v2, v2, v3, vcc
	.loc	1 37 15                         ; matmul.py:37:15
	v_rcp_f32_e32 v3, v8
	.loc	1 36 15                         ; matmul.py:36:15
	v_xor_b32_e32 v2, s0, v2
	v_subrev_u32_e32 v2, s0, v2
	.loc	1 37 15                         ; matmul.py:37:15
	s_bfe_i32 s0, s1, 0x10017
	v_mul_f32_e32 v3, 0x4f7ffffe, v3
	v_cvt_u32_f32_e32 v3, v3
	s_sub_i32 s1, 0, s3
	v_add_u32_e32 v4, s0, v4
	v_xor_b32_e32 v4, s0, v4
	v_mul_lo_u32 v8, s1, v3
	v_mul_hi_u32 v8, v3, v8
	v_add_u32_e32 v3, v3, v8
	v_mul_hi_u32 v3, v4, v3
	v_mul_lo_u32 v3, v3, s3
	v_sub_u32_e32 v3, v4, v3
	v_subrev_u32_e32 v4, s3, v3
	v_cmp_le_u32_e32 vcc, s3, v3
	.loc	1 36 39                         ; matmul.py:36:39
	s_and_b32 s18, s19, 0x100
	.loc	1 40 23                         ; matmul.py:40:23
	s_and_b32 s2, s19, 0xc0
	.loc	1 37 15                         ; matmul.py:37:15
	v_cndmask_b32_e32 v3, v3, v4, vcc
	v_subrev_u32_e32 v4, s3, v3
	v_cmp_le_u32_e32 vcc, s3, v3
.Ltmp13:
	.loc	2 44 13                         ; standard.py:44:13 @[ matmul.py:42:23 ]
	s_add_i32 s3, s10, 63
.Ltmp14:
	.loc	1 43 13                         ; matmul.py:43:13
	s_mulk_i32 s27, 0x420
	.loc	1 37 15                         ; matmul.py:37:15
	v_cndmask_b32_e32 v3, v3, v4, vcc
	v_xor_b32_e32 v3, s0, v3
	v_subrev_u32_e32 v4, s0, v3
	.loc	1 39 14                         ; matmul.py:39:14
	v_mad_u64_u32 v[130:131], s[0:1], v5, s11, v[128:129]
	v_mad_u64_u32 v[132:133], s[0:1], v6, s11, v[128:129]
	v_mad_u64_u32 v[134:135], s[0:1], v7, s11, v[128:129]
	v_mad_u64_u32 v[136:137], s[0:1], v2, s11, v[128:129]
	.loc	1 40 23                         ; matmul.py:40:23
	s_bfe_u32 s0, s19, 0x20006
	v_and_b32_e32 v2, 32, v0
	s_lshr_b32 s1, s18, 5
	v_lshrrev_b32_e32 v3, 1, v2
	s_or_b32 s0, s0, s1
	v_or_b32_e32 v146, s0, v3
	v_or_b32_e32 v147, 32, v146
	v_or_b32_e32 v5, 36, v146
	.loc	1 42 5                          ; matmul.py:42:5
	s_cmp_gt_i32 s3, 63
	.loc	1 40 23                         ; matmul.py:40:23
	v_or_b32_e32 v3, 4, v146
	.loc	1 40 14 is_stmt 0               ; matmul.py:40:14
	v_mad_u64_u32 v[142:143], s[0:1], v147, s12, v[4:5]
	.loc	1 42 5 is_stmt 1                ; matmul.py:42:5
	s_cselect_b64 s[14:15], -1, 0
	.loc	1 43 34                         ; matmul.py:43:34
	v_cmp_gt_i32_e32 vcc, s10, v128
	.loc	1 40 14                         ; matmul.py:40:14
	v_mad_u64_u32 v[140:141], s[0:1], v3, s12, v[4:5]
	.loc	1 43 13                         ; matmul.py:43:13
	v_lshlrev_b32_e32 v3, 1, v130
	v_bfrev_b32_e32 v143, 1
	.loc	1 42 5                          ; matmul.py:42:5
	s_and_b64 vcc, vcc, s[14:15]
	.loc	1 43 13                         ; matmul.py:43:13
	s_and_b32 s21, s21, 0xffff
	v_cndmask_b32_e32 v3, v143, v3, vcc
	s_mov_b32 m0, s27
	.loc	1 40 14                         ; matmul.py:40:14
	v_mad_u64_u32 v[138:139], s[0:1], v146, s12, v[4:5]
	.loc	1 43 13                         ; matmul.py:43:13
	buffer_load_dwordx4 v3, s[20:23], 0 offen lds
	v_lshlrev_b32_e32 v3, 1, v132
	s_add_i32 m0, s27, 0x2100
	v_cndmask_b32_e32 v3, v143, v3, vcc
	buffer_load_dwordx4 v3, s[20:23], 0 offen lds
	v_lshlrev_b32_e32 v3, 1, v134
	s_add_i32 m0, s27, 0x4200
	v_cndmask_b32_e32 v3, v143, v3, vcc
	buffer_load_dwordx4 v3, s[20:23], 0 offen lds
	v_lshlrev_b32_e32 v3, 1, v136
	s_add_i32 m0, s27, 0x6300
	v_cndmask_b32_e32 v3, v143, v3, vcc
	.loc	1 44 34                         ; matmul.py:44:34
	v_cmp_gt_i32_e32 vcc, s10, v146
	.loc	1 43 13                         ; matmul.py:43:13
	buffer_load_dwordx4 v3, s[20:23], 0 offen lds
	.loc	1 44 13                         ; matmul.py:44:13
	v_lshlrev_b32_e32 v3, 1, v138
	.loc	1 42 5                          ; matmul.py:42:5
	s_and_b64 vcc, s[14:15], vcc
	.loc	1 44 13                         ; matmul.py:44:13
	s_and_b32 s5, s5, 0xffff
	s_mov_b32 s6, s22
	s_mov_b32 s7, s23
	s_add_i32 m0, s27, 0x107e0
	v_cndmask_b32_e32 v3, v143, v3, vcc
	.loc	1 40 14                         ; matmul.py:40:14
	v_mad_u64_u32 v[144:145], s[0:1], v5, s12, v[4:5]
	; asyncmark(stages=all)
	.loc	1 44 13                         ; matmul.py:44:13
	buffer_load_dwordx4 v3, s[4:7], 0 offen lds
	v_lshlrev_b32_e32 v3, 1, v140
	.loc	1 44 34 is_stmt 0               ; matmul.py:44:34
	v_cmp_gt_i32_e64 s[0:1], s10, v147
	.loc	1 44 13                         ; matmul.py:44:13
	s_add_i32 m0, s27, 0x128e0
	v_cndmask_b32_e32 v3, v143, v3, vcc
	buffer_load_dwordx4 v3, s[4:7], 0 offen lds
	v_lshlrev_b32_e32 v3, 1, v142
	.loc	1 42 5 is_stmt 1                ; matmul.py:42:5
	s_and_b64 vcc, s[14:15], s[0:1]
	.loc	1 44 13                         ; matmul.py:44:13
	s_add_i32 m0, s27, 0x149e0
	v_cndmask_b32_e32 v3, v143, v3, vcc
	buffer_load_dwordx4 v3, s[4:7], 0 offen lds
	v_lshlrev_b32_e32 v3, 1, v144
	s_add_i32 m0, s27, 0x16ae0
	v_cndmask_b32_e32 v3, v143, v3, vcc
	buffer_load_dwordx4 v3, s[4:7], 0 offen lds
	.loc	1 36 39                         ; matmul.py:36:39
	v_and_b32_e32 v129, 15, v0
	.loc	1 44 13                         ; matmul.py:44:13
	s_mov_b32 s0, 0x107e0
	.loc	1 42 5                          ; matmul.py:42:5
	s_cmpk_gt_i32 s3, 0x7f
	v_and_b32_e32 v131, 48, v0
	v_lshlrev_b32_e32 v133, 5, v129
	; asyncmark(stages=all)
	s_cbranch_scc0 .LBB0_3
; %bb.1:                                ; %.lr.ph
	.loc	1 0 5 is_stmt 0                 ; matmul.py:0:5
	v_lshlrev_b32_e32 v0, 8, v0
.Ltmp15:
	.loc	2 44 12 is_stmt 1               ; standard.py:44:12 @[ matmul.py:42:23 ]
	s_lshr_b32 s29, s3, 6
	v_and_b32_e32 v135, 0x1c00, v0
.Ltmp16:
	.loc	1 47 19                         ; matmul.py:47:19
	s_lshl_b32 s12, s12, 6
	v_lshlrev_b32_e32 v145, 10, v129
	s_lshr_b32 s28, s18, 1
	v_and_b32_e32 v137, 24, v1
	s_lshr_b32 s11, s2, 1
	v_lshlrev_b32_e32 v139, 4, v2
	v_lshrrev_b32_e32 v141, 5, v135
	s_add_i32 s29, s29, -2
	v_mov_b32_e32 v0, 0
	v_mov_b32_e32 v1, 0
	v_mov_b32_e32 v2, 0
	v_mov_b32_e32 v3, 0
	v_mov_b32_e32 v4, 0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, 0
	v_mov_b32_e32 v7, 0
	v_mov_b32_e32 v8, 0
	v_mov_b32_e32 v9, 0
	v_mov_b32_e32 v10, 0
	v_mov_b32_e32 v11, 0
	v_mov_b32_e32 v12, 0
	v_mov_b32_e32 v13, 0
	v_mov_b32_e32 v14, 0
	v_mov_b32_e32 v15, 0
	v_mov_b32_e32 v16, 0
	v_mov_b32_e32 v17, 0
	v_mov_b32_e32 v18, 0
	v_mov_b32_e32 v19, 0
	v_mov_b32_e32 v20, 0
	v_mov_b32_e32 v21, 0
	v_mov_b32_e32 v22, 0
	v_mov_b32_e32 v23, 0
	v_mov_b32_e32 v24, 0
	v_mov_b32_e32 v25, 0
	v_mov_b32_e32 v26, 0
	v_mov_b32_e32 v27, 0
	v_mov_b32_e32 v28, 0
	v_mov_b32_e32 v29, 0
	v_mov_b32_e32 v30, 0
	v_mov_b32_e32 v31, 0
	v_mov_b32_e32 v32, 0
	v_mov_b32_e32 v33, 0
	v_mov_b32_e32 v34, 0
	v_mov_b32_e32 v35, 0
	v_mov_b32_e32 v36, 0
	v_mov_b32_e32 v37, 0
	v_mov_b32_e32 v38, 0
	v_mov_b32_e32 v39, 0
	v_mov_b32_e32 v40, 0
	v_mov_b32_e32 v41, 0
	v_mov_b32_e32 v42, 0
	v_mov_b32_e32 v43, 0
	v_mov_b32_e32 v44, 0
	v_mov_b32_e32 v45, 0
	v_mov_b32_e32 v46, 0
	v_mov_b32_e32 v47, 0
	v_mov_b32_e32 v48, 0
	v_mov_b32_e32 v49, 0
	v_mov_b32_e32 v50, 0
	v_mov_b32_e32 v51, 0
	v_mov_b32_e32 v52, 0
	v_mov_b32_e32 v53, 0
	v_mov_b32_e32 v54, 0
	v_mov_b32_e32 v55, 0
	v_mov_b32_e32 v56, 0
	v_mov_b32_e32 v57, 0
	v_mov_b32_e32 v58, 0
	v_mov_b32_e32 v59, 0
	v_mov_b32_e32 v60, 0
	v_mov_b32_e32 v61, 0
	v_mov_b32_e32 v62, 0
	v_mov_b32_e32 v63, 0
	v_mov_b32_e32 v64, 0
	v_mov_b32_e32 v65, 0
	v_mov_b32_e32 v66, 0
	v_mov_b32_e32 v67, 0
	v_mov_b32_e32 v68, 0
	v_mov_b32_e32 v69, 0
	v_mov_b32_e32 v70, 0
	v_mov_b32_e32 v71, 0
	v_mov_b32_e32 v72, 0
	v_mov_b32_e32 v73, 0
	v_mov_b32_e32 v74, 0
	v_mov_b32_e32 v75, 0
	v_mov_b32_e32 v76, 0
	v_mov_b32_e32 v77, 0
	v_mov_b32_e32 v78, 0
	v_mov_b32_e32 v79, 0
	v_mov_b32_e32 v80, 0
	v_mov_b32_e32 v81, 0
	v_mov_b32_e32 v82, 0
	v_mov_b32_e32 v83, 0
	v_mov_b32_e32 v84, 0
	v_mov_b32_e32 v85, 0
	v_mov_b32_e32 v86, 0
	v_mov_b32_e32 v87, 0
	v_mov_b32_e32 v88, 0
	v_mov_b32_e32 v89, 0
	v_mov_b32_e32 v90, 0
	v_mov_b32_e32 v91, 0
	v_mov_b32_e32 v92, 0
	v_mov_b32_e32 v93, 0
	v_mov_b32_e32 v94, 0
	v_mov_b32_e32 v95, 0
	v_mov_b32_e32 v96, 0
	v_mov_b32_e32 v97, 0
	v_mov_b32_e32 v98, 0
	v_mov_b32_e32 v99, 0
	v_mov_b32_e32 v100, 0
	v_mov_b32_e32 v101, 0
	v_mov_b32_e32 v102, 0
	v_mov_b32_e32 v103, 0
	v_mov_b32_e32 v104, 0
	v_mov_b32_e32 v105, 0
	v_mov_b32_e32 v106, 0
	v_mov_b32_e32 v107, 0
	v_mov_b32_e32 v108, 0
	v_mov_b32_e32 v109, 0
	v_mov_b32_e32 v110, 0
	v_mov_b32_e32 v111, 0
	v_mov_b32_e32 v112, 0
	v_mov_b32_e32 v113, 0
	v_mov_b32_e32 v114, 0
	v_mov_b32_e32 v115, 0
	v_mov_b32_e32 v116, 0
	v_mov_b32_e32 v117, 0
	v_mov_b32_e32 v118, 0
	v_mov_b32_e32 v119, 0
	v_mov_b32_e32 v120, 0
	v_mov_b32_e32 v121, 0
	v_mov_b32_e32 v122, 0
	v_mov_b32_e32 v123, 0
	v_mov_b32_e32 v124, 0
	v_mov_b32_e32 v125, 0
	v_mov_b32_e32 v126, 0
	v_mov_b32_e32 v127, 0
	s_mov_b32 s31, 0
	s_mov_b32 s30, 0
	; software pipelining prologue: address block for iteration 0, barrier, loads for 1, k0 reads of stage 0
	s_add_i32 s1, s31, 1
	s_cmp_lt_i32 s1, 2
	s_cselect_b32 s31, s1, 0
	s_add_i32 s33, s30, 1
	s_add_i32 s0, s0, s11
	s_lshl_b32 s2, s31, 14
	s_add_i32 s26, s26, s28
	s_lshl_b32 s1, s33, 6
	v_add3_u32 v157, s0, v139, v135
	s_lshr_b32 s0, s2, 5
	v_add_u32_e32 v138, s12, v138
	v_add_u32_e32 v140, s12, v140
	v_add_u32_e32 v156, s26, v145
	s_sub_i32 s3, s10, s1
	s_add_i32 s26, s0, s2
	v_add_u32_e32 v130, 64, v130
	v_lshlrev_b32_e32 v234, 1, v138
	v_lshlrev_b32_e32 v235, 1, v140
	v_cmp_gt_i32_e64 s[0:1], s3, v146
	s_lshl_b32 s26, s26, 1
	v_add_u32_e32 v132, 64, v132
	v_lshlrev_b32_e32 v230, 1, v130
	v_cmp_gt_i32_e32 vcc, s3, v128
	v_cndmask_b32_e64 v234, v143, v234, s[0:1]
	v_cndmask_b32_e64 v235, v143, v235, s[0:1]
	s_add_i32 s1, s26, s27
	v_add_u32_e32 v134, 64, v134
	v_lshlrev_b32_e32 v231, 1, v132
	v_cndmask_b32_e32 v230, v143, v230, vcc
	v_add_u32_e32 v136, 64, v136
	v_add_u32_e32 v142, s12, v142
	v_add_u32_e32 v144, s12, v144
	v_lshlrev_b32_e32 v232, 1, v134
	v_cndmask_b32_e32 v231, v143, v231, vcc
	v_lshlrev_b32_e32 v233, 1, v136
	v_lshlrev_b32_e32 v236, 1, v142
	v_lshlrev_b32_e32 v237, 1, v144
	v_cmp_gt_i32_e64 s[2:3], s3, v147
	v_cndmask_b32_e32 v232, v143, v232, vcc
	s_add_i32 s0, s26, 0x107e0
	v_cndmask_b32_e64 v236, v143, v236, s[2:3]
	v_cndmask_b32_e32 v233, v143, v233, vcc
	v_cndmask_b32_e64 v237, v143, v237, s[2:3]
	s_add_i32 s2, s0, s27
	v_add3_u32 v156, v156, v131, v133
	v_add3_u32 v157, v157, v137, v141
	s_mov_b32 s6, s22
	s_mov_b32 s7, s23
	s_mov_b32 s30, s33
	s_waitcnt vmcnt(0)
	s_barrier
	s_mov_b32 m0, s1
	ds_read_b64_tr_b16 v[250:251], v157
	buffer_load_dwordx4 v230, s[20:23], 0 offen lds
	s_add_i32 m0, s1, 0x2100
	ds_read_b64_tr_b16 v[252:253], v157 offset:8448
	buffer_load_dwordx4 v231, s[20:23], 0 offen lds
	s_add_i32 m0, s1, 0x4200
	ds_read_b128 v[238:241], v156
	buffer_load_dwordx4 v232, s[20:23], 0 offen lds
	s_add_i32 m0, s1, 0x6300
	ds_read_b128 v[242:245], v156 offset:256
	buffer_load_dwordx4 v233, s[20:23], 0 offen lds
	s_mov_b32 m0, s2
	ds_read_b128 v[246:249], v156 offset:512
	buffer_load_dwordx4 v234, s[4:7], 0 offen lds
	s_add_i32 m0, s2, 0x2100
	ds_read_b128 v[178:181], v156 offset:768
	buffer_load_dwordx4 v235, s[4:7], 0 offen lds
	s_add_i32 m0, s2, 0x4200
	ds_read_b128 v[186:189], v156 offset:16896
	buffer_load_dwordx4 v236, s[4:7], 0 offen lds
	s_add_i32 m0, s2, 0x6300
	ds_read_b128 v[194:197], v156 offset:17152
	buffer_load_dwordx4 v237, s[4:7], 0 offen lds
	ds_read_b128 v[202:205], v156 offset:17408
	ds_read_b128 v[210:213], v156 offset:17664
	ds_read_b64_tr_b16 v[218:219], v157 offset:128
	ds_read_b64_tr_b16 v[220:221], v157 offset:8576
	ds_read_b64_tr_b16 v[222:223], v157 offset:256
	ds_read_b64_tr_b16 v[224:225], v157 offset:8704
	ds_read_b64_tr_b16 v[226:227], v157 offset:384
	ds_read_b64_tr_b16 v[228:229], v157 offset:8832
.LBB0_2:                                ; =>This Inner Loop Header: Depth=1
	; k-step 0 MFMAs (operands prefetched in previous iteration), k-step 1 LDS reads interleaved
	s_waitcnt lgkmcnt(13)
	v_mfma_f32_16x16x32_f16 v[0:3], v[250:253], v[238:241], v[0:3]
	ds_read_b64_tr_b16 v[148:149], v157 offset:16896
	s_waitcnt lgkmcnt(13)
	v_mfma_f32_16x16x32_f16 v[16:19], v[250:253], v[242:245], v[16:19]
	ds_read_b64_tr_b16 v[150:151], v157 offset:25344
	s_waitcnt lgkmcnt(13)
	v_mfma_f32_16x16x32_f16 v[32:35], v[250:253], v[246:249], v[32:35]
	ds_read_b128 v[158:161], v156 offset:64
	s_waitcnt lgkmcnt(13)
	v_mfma_f32_16x16x32_f16 v[48:51], v[250:253], v[178:181], v[48:51]
	ds_read_b128 v[166:169], v156 offset:320
	s_waitcnt lgkmcnt(13)
	v_mfma_f32_16x16x32_f16 v[64:67], v[250:253], v[186:189], v[64:67]
	ds_read_b128 v[174:177], v156 offset:576
	s_waitcnt lgkmcnt(13)
	v_mfma_f32_16x16x32_f16 v[80:83], v[250:253], v[194:197], v[80:83]
	ds_read_b128 v[182:185], v156 offset:832
	s_waitcnt lgkmcnt(13)
	v_mfma_f32_16x16x32_f16 v[96:99], v[250:253], v[202:205], v[96:99]
	ds_read_b128 v[190:193], v156 offset:16960
	s_waitcnt lgkmcnt(13)
	v_mfma_f32_16x16x32_f16 v[112:115], v[250:253], v[210:213], v[112:115]
	ds_read_b128 v[198:201], v156 offset:17216
	s_waitcnt lgkmcnt(12)
	v_mfma_f32_16x16x32_f16 v[4:7], v[218:221], v[238:241], v[4:7]
	ds_read_b128 v[206:209], v156 offset:17472
	v_mfma_f32_16x16x32_f16 v[20:23], v[218:221], v[242:245], v[20:23]
	ds_read_b128 v[214:217], v156 offset:17728
	v_mfma_f32_16x16x32_f16 v[36:39], v[218:221], v[246:249], v[36:39]
	ds_read_b64_tr_b16 v[152:153], v157 offset:17024
	v_mfma_f32_16x16x32_f16 v[52:55], v[218:221], v[178:181], v[52:55]
	ds_read_b64_tr_b16 v[154:155], v157 offset:25472
	v_mfma_f32_16x16x32_f16 v[68:71], v[218:221], v[186:189], v[68:71]
	v_mfma_f32_16x16x32_f16 v[84:87], v[218:221], v[194:197], v[84:87]
	v_mfma_f32_16x16x32_f16 v[100:103], v[218:221], v[202:205], v[100:103]
	v_mfma_f32_16x16x32_f16 v[116:119], v[218:221], v[210:213], v[116:119]
	s_waitcnt lgkmcnt(14)
	v_mfma_f32_16x16x32_f16 v[8:11], v[222:225], v[238:241], v[8:11]
	ds_read_b64_tr_b16 v[162:163], v157 offset:17152
	v_mfma_f32_16x16x32_f16 v[24:27], v[222:225], v[242:245], v[24:27]
	ds_read_b64_tr_b16 v[164:165], v157 offset:25600
	v_mfma_f32_16x16x32_f16 v[40:43], v[222:225], v[246:249], v[40:43]
	v_mfma_f32_16x16x32_f16 v[56:59], v[222:225], v[178:181], v[56:59]
	v_mfma_f32_16x16x32_f16 v[72:75], v[222:225], v[186:189], v[72:75]
	v_mfma_f32_16x16x32_f16 v[88:91], v[222:225], v[194:197], v[88:91]
	v_mfma_f32_16x16x32_f16 v[104:107], v[222:225], v[202:205], v[104:107]
	v_mfma_f32_16x16x32_f16 v[120:123], v[222:225], v[210:213], v[120:123]
	s_waitcnt lgkmcnt(14)
	v_mfma_f32_16x16x32_f16 v[12:15], v[226:229], v[238:241], v[12:15]
	ds_read_b64_tr_b16 v[170:171], v157 offset:17280
	v_mfma_f32_16x16x32_f16 v[28:31], v[226:229], v[242:245], v[28:31]
	ds_read_b64_tr_b16 v[172:173], v157 offset:25728
	v_mfma_f32_16x16x32_f16 v[44:47], v[226:229], v[246:249], v[44:47]
	v_mfma_f32_16x16x32_f16 v[60:63], v[226:229], v[178:181], v[60:63]
	v_mfma_f32_16x16x32_f16 v[76:79], v[226:229], v[186:189], v[76:79]
	v_mfma_f32_16x16x32_f16 v[92:95], v[226:229], v[194:197], v[92:95]
	v_mfma_f32_16x16x32_f16 v[108:111], v[226:229], v[202:205], v[108:111]
	v_mfma_f32_16x16x32_f16 v[124:127], v[226:229], v[210:213], v[124:127]
	; k-step 1 MFMAs, column 0
	s_waitcnt lgkmcnt(13)
	v_mfma_f32_16x16x32_f16 v[0:3], v[148:151], v[158:161], v[0:3]
	s_waitcnt lgkmcnt(12)
	v_mfma_f32_16x16x32_f16 v[16:19], v[148:151], v[166:169], v[16:19]
	s_waitcnt lgkmcnt(11)
	v_mfma_f32_16x16x32_f16 v[32:35], v[148:151], v[174:177], v[32:35]
	s_waitcnt lgkmcnt(10)
	v_mfma_f32_16x16x32_f16 v[48:51], v[148:151], v[182:185], v[48:51]
	s_waitcnt lgkmcnt(9)
	v_mfma_f32_16x16x32_f16 v[64:67], v[148:151], v[190:193], v[64:67]
	s_waitcnt lgkmcnt(8)
	v_mfma_f32_16x16x32_f16 v[80:83], v[148:151], v[198:201], v[80:83]
	s_waitcnt lgkmcnt(7)
	v_mfma_f32_16x16x32_f16 v[96:99], v[148:151], v[206:209], v[96:99]
	s_waitcnt lgkmcnt(6)
	v_mfma_f32_16x16x32_f16 v[112:115], v[148:151], v[214:217], v[112:115]
	s_add_i32 s1, s29, 1
	s_cmp_eq_u32 s30, s1
	s_cbranch_scc1 .LBB0_9
	; column 1, interleaved with next-iteration address computation
	s_waitcnt lgkmcnt(4)
	v_mfma_f32_16x16x32_f16 v[4:7], v[152:155], v[158:161], v[4:7]
	s_add_i32 s1, s31, 1
	s_cmp_lt_i32 s1, 2
	s_cselect_b32 s31, s1, 0
	s_add_i32 s33, s30, 1
	s_add_i32 s0, s0, s11
	s_lshl_b32 s2, s31, 14
	v_mfma_f32_16x16x32_f16 v[20:23], v[152:155], v[166:169], v[20:23]
	s_add_i32 s26, s26, s28
	s_lshl_b32 s1, s33, 6
	v_add3_u32 v157, s0, v139, v135
	s_lshr_b32 s0, s2, 5
	v_add_u32_e32 v138, s12, v138
	v_add_u32_e32 v140, s12, v140
	v_mfma_f32_16x16x32_f16 v[36:39], v[152:155], v[174:177], v[36:39]
	v_add_u32_e32 v156, s26, v145
	s_sub_i32 s3, s10, s1
	s_add_i32 s26, s0, s2
	v_add_u32_e32 v130, 64, v130
	v_lshlrev_b32_e32 v234, 1, v138
	v_lshlrev_b32_e32 v235, 1, v140
	v_mfma_f32_16x16x32_f16 v[52:55], v[152:155], v[182:185], v[52:55]
	v_cmp_gt_i32_e64 s[0:1], s3, v146
	s_lshl_b32 s26, s26, 1
	v_add_u32_e32 v132, 64, v132
	v_lshlrev_b32_e32 v230, 1, v130
	v_cmp_gt_i32_e32 vcc, s3, v128
	v_cndmask_b32_e64 v234, v143, v234, s[0:1]
	v_mfma_f32_16x16x32_f16 v[68:71], v[152:155], v[190:193], v[68:71]
	v_cndmask_b32_e64 v235, v143, v235, s[0:1]
	s_add_i32 s1, s26, s27
	v_add_u32_e32 v134, 64, v134
	v_lshlrev_b32_e32 v231, 1, v132
	v_cndmask_b32_e32 v230, v143, v230, vcc
	v_add_u32_e32 v136, 64, v136
	v_mfma_f32_16x16x32_f16 v[84:87], v[152:155], v[198:201], v[84:87]
	v_add_u32_e32 v142, s12, v142
	v_add_u32_e32 v144, s12, v144
	v_lshlrev_b32_e32 v232, 1, v134
	v_cndmask_b32_e32 v231, v143, v231, vcc
	v_lshlrev_b32_e32 v233, 1, v136
	v_lshlrev_b32_e32 v236, 1, v142
	v_mfma_f32_16x16x32_f16 v[100:103], v[152:155], v[206:209], v[100:103]
	v_lshlrev_b32_e32 v237, 1, v144
	v_cmp_gt_i32_e64 s[2:3], s3, v147
	v_cndmask_b32_e32 v232, v143, v232, vcc
	s_add_i32 s0, s26, 0x107e0
	v_cndmask_b32_e64 v236, v143, v236, s[2:3]
	v_cndmask_b32_e32 v233, v143, v233, vcc
	v_mfma_f32_16x16x32_f16 v[116:119], v[152:155], v[214:217], v[116:119]
	v_cndmask_b32_e64 v237, v143, v237, s[2:3]
	s_add_i32 s2, s0, s27
	v_add3_u32 v156, v156, v131, v133
	v_add3_u32 v157, v157, v137, v141
	s_mov_b32 s6, s22
	s_mov_b32 s7, s23
	s_mov_b32 s30, s33
	s_waitcnt vmcnt(0) lgkmcnt(0)
	s_barrier
	; columns 2-3, interleaved with global->LDS loads for i+2 and k-step 0 LDS reads for i+1
	s_mov_b32 m0, s1
	ds_read_b64_tr_b16 v[250:251], v157
	ds_read_b64_tr_b16 v[252:253], v157 offset:8448
	v_mfma_f32_16x16x32_f16 v[8:11], v[162:165], v[158:161], v[8:11]
	buffer_load_dwordx4 v230, s[20:23], 0 offen lds
	s_add_i32 m0, s1, 0x2100
	ds_read_b128 v[238:241], v156
	v_mfma_f32_16x16x32_f16 v[24:27], v[162:165], v[166:169], v[24:27]
	buffer_load_dwordx4 v231, s[20:23], 0 offen lds
	s_add_i32 m0, s1, 0x4200
	ds_read_b128 v[242:245], v156 offset:256
	v_mfma_f32_16x16x32_f16 v[40:43], v[162:165], v[174:177], v[40:43]
	buffer_load_dwordx4 v232, s[20:23], 0 offen lds
	s_add_i32 m0, s1, 0x6300
	ds_read_b128 v[246:249], v156 offset:512
	v_mfma_f32_16x16x32_f16 v[56:59], v[162:165], v[182:185], v[56:59]
	buffer_load_dwordx4 v233, s[20:23], 0 offen lds
	s_mov_b32 m0, s2
	ds_read_b128 v[178:181], v156 offset:768
	v_mfma_f32_16x16x32_f16 v[72:75], v[162:165], v[190:193], v[72:75]
	buffer_load_dwordx4 v234, s[4:7], 0 offen lds
	s_add_i32 m0, s2, 0x2100
	ds_read_b128 v[186:189], v156 offset:16896
	v_mfma_f32_16x16x32_f16 v[88:91], v[162:165], v[198:201], v[88:91]
	buffer_load_dwordx4 v235, s[4:7], 0 offen lds
	s_add_i32 m0, s2, 0x4200
	ds_read_b128 v[194:197], v156 offset:17152
	v_mfma_f32_16x16x32_f16 v[104:107], v[162:165], v[206:209], v[104:107]
	buffer_load_dwordx4 v236, s[4:7], 0 offen lds
	s_add_i32 m0, s2, 0x6300
	ds_read_b128 v[202:205], v156 offset:17408
	v_mfma_f32_16x16x32_f16 v[120:123], v[162:165], v[214:217], v[120:123]
	buffer_load_dwordx4 v237, s[4:7], 0 offen lds
	ds_read_b128 v[210:213], v156 offset:17664
	v_mfma_f32_16x16x32_f16 v[12:15], v[170:173], v[158:161], v[12:15]
	ds_read_b64_tr_b16 v[218:219], v157 offset:128
	ds_read_b64_tr_b16 v[220:221], v157 offset:8576
	v_mfma_f32_16x16x32_f16 v[28:31], v[170:173], v[166:169], v[28:31]
	ds_read_b64_tr_b16 v[222:223], v157 offset:256
	ds_read_b64_tr_b16 v[224:225], v157 offset:8704
	v_mfma_f32_16x16x32_f16 v[44:47], v[170:173], v[174:177], v[44:47]
	ds_read_b64_tr_b16 v[226:227], v157 offset:384
	ds_read_b64_tr_b16 v[228:229], v157 offset:8832
	v_mfma_f32_16x16x32_f16 v[60:63], v[170:173], v[182:185], v[60:63]
	v_mfma_f32_16x16x32_f16 v[76:79], v[170:173], v[190:193], v[76:79]
	v_mfma_f32_16x16x32_f16 v[92:95], v[170:173], v[198:201], v[92:95]
	v_mfma_f32_16x16x32_f16 v[108:111], v[170:173], v[206:209], v[108:111]
	v_mfma_f32_16x16x32_f16 v[124:127], v[170:173], v[214:217], v[124:127]
	s_branch .LBB0_2
.LBB0_9:                                ; last iteration: no address block, no barrier, no prefetch
	s_waitcnt lgkmcnt(4)
	v_mfma_f32_16x16x32_f16 v[4:7], v[152:155], v[158:161], v[4:7]
	v_mfma_f32_16x16x32_f16 v[20:23], v[152:155], v[166:169], v[20:23]
	v_mfma_f32_16x16x32_f16 v[36:39], v[152:155], v[174:177], v[36:39]
	v_mfma_f32_16x16x32_f16 v[52:55], v[152:155], v[182:185], v[52:55]
	v_mfma_f32_16x16x32_f16 v[68:71], v[152:155], v[190:193], v[68:71]
	v_mfma_f32_16x16x32_f16 v[84:87], v[152:155], v[198:201], v[84:87]
	v_mfma_f32_16x16x32_f16 v[100:103], v[152:155], v[206:209], v[100:103]
	v_mfma_f32_16x16x32_f16 v[116:119], v[152:155], v[214:217], v[116:119]
	s_waitcnt lgkmcnt(2)
	v_mfma_f32_16x16x32_f16 v[8:11], v[162:165], v[158:161], v[8:11]
	v_mfma_f32_16x16x32_f16 v[24:27], v[162:165], v[166:169], v[24:27]
	v_mfma_f32_16x16x32_f16 v[40:43], v[162:165], v[174:177], v[40:43]
	v_mfma_f32_16x16x32_f16 v[56:59], v[162:165], v[182:185], v[56:59]
	v_mfma_f32_16x16x32_f16 v[72:75], v[162:165], v[190:193], v[72:75]
	v_mfma_f32_16x16x32_f16 v[88:91], v[162:165], v[198:201], v[88:91]
	v_mfma_f32_16x16x32_f16 v[104:107], v[162:165], v[206:209], v[104:107]
	v_mfma_f32_16x16x32_f16 v[120:123], v[162:165], v[214:217], v[120:123]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_16x16x32_f16 v[12:15], v[170:173], v[158:161], v[12:15]
	v_mfma_f32_16x16x32_f16 v[28:31], v[170:173], v[166:169], v[28:31]
	v_mfma_f32_16x16x32_f16 v[44:47], v[170:173], v[174:177], v[44:47]
	v_mfma_f32_16x16x32_f16 v[60:63], v[170:173], v[182:185], v[60:63]
	v_mfma_f32_16x16x32_f16 v[76:79], v[170:173], v[190:193], v[76:79]
	v_mfma_f32_16x16x32_f16 v[92:95], v[170:173], v[198:201], v[92:95]
	v_mfma_f32_16x16x32_f16 v[108:111], v[170:173], v[206:209], v[108:111]
	v_mfma_f32_16x16x32_f16 v[124:127], v[170:173], v[214:217], v[124:127]
	s_branch .LBB0_4
.LBB0_3:                                ; %.._crit_edge_crit_edge
	.loc	1 44 13                         ; matmul.py:44:13
	v_lshlrev_b32_e32 v0, 8, v0
	v_and_b32_e32 v135, 0x1c00, v0
	v_and_b32_e32 v137, 24, v1
	s_lshr_b32 s11, s2, 1
	v_lshlrev_b32_e32 v139, 4, v2
	v_lshrrev_b32_e32 v141, 5, v135
	.loc	1 41 19                         ; matmul.py:41:19
	v_mov_b32_e32 v0, 0
	v_mov_b32_e32 v1, 0
	v_mov_b32_e32 v2, 0
	v_mov_b32_e32 v3, 0
	v_mov_b32_e32 v4, 0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, 0
	v_mov_b32_e32 v7, 0
	v_mov_b32_e32 v8, 0
	v_mov_b32_e32 v9, 0
	v_mov_b32_e32 v10, 0
	v_mov_b32_e32 v11, 0
	v_mov_b32_e32 v12, 0
	v_mov_b32_e32 v13, 0
	v_mov_b32_e32 v14, 0
	v_mov_b32_e32 v15, 0
	v_mov_b32_e32 v16, 0
	v_mov_b32_e32 v17, 0
	v_mov_b32_e32 v18, 0
	v_mov_b32_e32 v19, 0
	v_mov_b32_e32 v20, 0
	v_mov_b32_e32 v21, 0
	v_mov_b32_e32 v22, 0
	v_mov_b32_e32 v23, 0
	v_mov_b32_e32 v24, 0
	v_mov_b32_e32 v25, 0
	v_mov_b32_e32 v26, 0
	v_mov_b32_e32 v27, 0
	v_mov_b32_e32 v28, 0
	v_mov_b32_e32 v29, 0
	v_mov_b32_e32 v30, 0
	v_mov_b32_e32 v31, 0
	v_mov_b32_e32 v32, 0
	v_mov_b32_e32 v33, 0
	v_mov_b32_e32 v34, 0
	v_mov_b32_e32 v35, 0
	v_mov_b32_e32 v36, 0
	v_mov_b32_e32 v37, 0
	v_mov_b32_e32 v38, 0
	v_mov_b32_e32 v39, 0
	v_mov_b32_e32 v40, 0
	v_mov_b32_e32 v41, 0
	v_mov_b32_e32 v42, 0
	v_mov_b32_e32 v43, 0
	v_mov_b32_e32 v44, 0
	v_mov_b32_e32 v45, 0
	v_mov_b32_e32 v46, 0
	v_mov_b32_e32 v47, 0
	v_mov_b32_e32 v48, 0
	v_mov_b32_e32 v49, 0
	v_mov_b32_e32 v50, 0
	v_mov_b32_e32 v51, 0
	v_mov_b32_e32 v52, 0
	v_mov_b32_e32 v53, 0
	v_mov_b32_e32 v54, 0
	v_mov_b32_e32 v55, 0
	v_mov_b32_e32 v56, 0
	v_mov_b32_e32 v57, 0
	v_mov_b32_e32 v58, 0
	v_mov_b32_e32 v59, 0
	v_mov_b32_e32 v60, 0
	v_mov_b32_e32 v61, 0
	v_mov_b32_e32 v62, 0
	v_mov_b32_e32 v63, 0
	v_mov_b32_e32 v64, 0
	v_mov_b32_e32 v65, 0
	v_mov_b32_e32 v66, 0
	v_mov_b32_e32 v67, 0
	v_mov_b32_e32 v68, 0
	v_mov_b32_e32 v69, 0
	v_mov_b32_e32 v70, 0
	v_mov_b32_e32 v71, 0
	v_mov_b32_e32 v72, 0
	v_mov_b32_e32 v73, 0
	v_mov_b32_e32 v74, 0
	v_mov_b32_e32 v75, 0
	v_mov_b32_e32 v76, 0
	v_mov_b32_e32 v77, 0
	v_mov_b32_e32 v78, 0
	v_mov_b32_e32 v79, 0
	v_mov_b32_e32 v80, 0
	v_mov_b32_e32 v81, 0
	v_mov_b32_e32 v82, 0
	v_mov_b32_e32 v83, 0
	v_mov_b32_e32 v84, 0
	v_mov_b32_e32 v85, 0
	v_mov_b32_e32 v86, 0
	v_mov_b32_e32 v87, 0
	v_mov_b32_e32 v88, 0
	v_mov_b32_e32 v89, 0
	v_mov_b32_e32 v90, 0
	v_mov_b32_e32 v91, 0
	v_mov_b32_e32 v92, 0
	v_mov_b32_e32 v93, 0
	v_mov_b32_e32 v94, 0
	v_mov_b32_e32 v95, 0
	v_mov_b32_e32 v96, 0
	v_mov_b32_e32 v97, 0
	v_mov_b32_e32 v98, 0
	v_mov_b32_e32 v99, 0
	v_mov_b32_e32 v100, 0
	v_mov_b32_e32 v101, 0
	v_mov_b32_e32 v102, 0
	v_mov_b32_e32 v103, 0
	v_mov_b32_e32 v104, 0
	v_mov_b32_e32 v105, 0
	v_mov_b32_e32 v106, 0
	v_mov_b32_e32 v107, 0
	v_mov_b32_e32 v108, 0
	v_mov_b32_e32 v109, 0
	v_mov_b32_e32 v110, 0
	v_mov_b32_e32 v111, 0
	v_mov_b32_e32 v112, 0
	v_mov_b32_e32 v113, 0
	v_mov_b32_e32 v114, 0
	v_mov_b32_e32 v115, 0
	v_mov_b32_e32 v116, 0
	v_mov_b32_e32 v117, 0
	v_mov_b32_e32 v118, 0
	v_mov_b32_e32 v119, 0
	v_mov_b32_e32 v120, 0
	v_mov_b32_e32 v121, 0
	v_mov_b32_e32 v122, 0
	v_mov_b32_e32 v123, 0
	v_mov_b32_e32 v124, 0
	v_mov_b32_e32 v125, 0
	v_mov_b32_e32 v126, 0
	v_mov_b32_e32 v127, 0
.LBB0_4:                                ; %._crit_edge
	.loc	1 0 0 is_stmt 0                 ; matmul.py:0
	s_and_b32 s1, s19, 0x1c0
	.loc	1 45 23 is_stmt 1               ; matmul.py:45:23
	s_and_b64 vcc, exec, s[14:15]
	; wait_asyncmark(0, stages=all)
	.loc	1 43 13                         ; matmul.py:43:13
	s_waitcnt vmcnt(0)
	s_barrier
	.loc	1 45 23                         ; matmul.py:45:23
	s_cbranch_vccz .LBB0_6
; %bb.5:
	.loc	1 0 23 is_stmt 0                ; matmul.py:0:23
	s_add_i32 s0, s0, s11
	v_add3_u32 v128, s0, v139, v135
	v_add3_u32 v128, v128, v137, v141
	.loc	1 43 13 is_stmt 1               ; matmul.py:43:13
	s_lshr_b32 s0, s18, 1
	ds_read_b64_tr_b16 v[136:137], v128 offset:8448
	ds_read_b64_tr_b16 v[138:139], v128 offset:16896
	ds_read_b64_tr_b16 v[140:141], v128 offset:25344
	ds_read_b64_tr_b16 v[134:135], v128
	ds_read_b64_tr_b16 v[142:143], v128 offset:128
	ds_read_b64_tr_b16 v[146:147], v128 offset:256
	ds_read_b64_tr_b16 v[150:151], v128 offset:384
	s_add_i32 s0, s26, s0
	v_lshl_add_u32 v130, v129, 10, s0
	v_add3_u32 v130, v130, v131, v133
	ds_read_b128 v[154:157], v130 offset:64
	ds_read_b128 v[158:161], v130
	ds_read_b64_tr_b16 v[144:145], v128 offset:8576
	ds_read_b64_tr_b16 v[148:149], v128 offset:8704
	ds_read_b64_tr_b16 v[152:153], v128 offset:8832
	ds_read_b64_tr_b16 v[162:163], v128 offset:17024
	ds_read_b64_tr_b16 v[166:167], v128 offset:17152
	ds_read_b64_tr_b16 v[170:171], v128 offset:17280
	ds_read_b64_tr_b16 v[164:165], v128 offset:25472
	ds_read_b64_tr_b16 v[168:169], v128 offset:25600
	ds_read_b64_tr_b16 v[172:173], v128 offset:25728
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(9)
	v_mfma_f32_16x16x32_f16 v[0:3], v[134:137], v[158:161], v[0:3]
	s_waitcnt lgkmcnt(8)
	v_mfma_f32_16x16x32_f16 v[4:7], v[142:145], v[158:161], v[4:7]
	s_waitcnt lgkmcnt(7)
	v_mfma_f32_16x16x32_f16 v[8:11], v[146:149], v[158:161], v[8:11]
	s_waitcnt lgkmcnt(6)
	v_mfma_f32_16x16x32_f16 v[12:15], v[150:153], v[158:161], v[12:15]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[158:161], v130 offset:320
	.loc	1 45 23                         ; matmul.py:45:23
	v_mfma_f32_16x16x32_f16 v[0:3], v[138:141], v[154:157], v[0:3]
	s_waitcnt lgkmcnt(3)
	v_mfma_f32_16x16x32_f16 v[4:7], v[162:165], v[154:157], v[4:7]
	s_waitcnt lgkmcnt(2)
	v_mfma_f32_16x16x32_f16 v[8:11], v[166:169], v[154:157], v[8:11]
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_16x16x32_f16 v[12:15], v[170:173], v[154:157], v[12:15]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[154:157], v130 offset:256
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_16x16x32_f16 v[16:19], v[134:137], v[154:157], v[16:19]
	v_mfma_f32_16x16x32_f16 v[20:23], v[142:145], v[154:157], v[20:23]
	v_mfma_f32_16x16x32_f16 v[24:27], v[146:149], v[154:157], v[24:27]
	v_mfma_f32_16x16x32_f16 v[28:31], v[150:153], v[154:157], v[28:31]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[154:157], v130 offset:512
	.loc	1 45 23                         ; matmul.py:45:23
	v_mfma_f32_16x16x32_f16 v[16:19], v[138:141], v[158:161], v[16:19]
	v_mfma_f32_16x16x32_f16 v[20:23], v[162:165], v[158:161], v[20:23]
	v_mfma_f32_16x16x32_f16 v[24:27], v[166:169], v[158:161], v[24:27]
	v_mfma_f32_16x16x32_f16 v[28:31], v[170:173], v[158:161], v[28:31]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[158:161], v130 offset:576
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_16x16x32_f16 v[32:35], v[134:137], v[154:157], v[32:35]
	v_mfma_f32_16x16x32_f16 v[36:39], v[142:145], v[154:157], v[36:39]
	v_mfma_f32_16x16x32_f16 v[40:43], v[146:149], v[154:157], v[40:43]
	v_mfma_f32_16x16x32_f16 v[44:47], v[150:153], v[154:157], v[44:47]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[154:157], v130 offset:768
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_16x16x32_f16 v[32:35], v[138:141], v[158:161], v[32:35]
	v_mfma_f32_16x16x32_f16 v[36:39], v[162:165], v[158:161], v[36:39]
	v_mfma_f32_16x16x32_f16 v[40:43], v[166:169], v[158:161], v[40:43]
	v_mfma_f32_16x16x32_f16 v[44:47], v[170:173], v[158:161], v[44:47]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[158:161], v130 offset:832
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_16x16x32_f16 v[48:51], v[134:137], v[154:157], v[48:51]
	v_mfma_f32_16x16x32_f16 v[52:55], v[142:145], v[154:157], v[52:55]
	v_mfma_f32_16x16x32_f16 v[56:59], v[146:149], v[154:157], v[56:59]
	v_mfma_f32_16x16x32_f16 v[60:63], v[150:153], v[154:157], v[60:63]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[154:157], v130 offset:16896
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_16x16x32_f16 v[48:51], v[138:141], v[158:161], v[48:51]
	v_mfma_f32_16x16x32_f16 v[52:55], v[162:165], v[158:161], v[52:55]
	v_mfma_f32_16x16x32_f16 v[56:59], v[166:169], v[158:161], v[56:59]
	v_mfma_f32_16x16x32_f16 v[60:63], v[170:173], v[158:161], v[60:63]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[158:161], v130 offset:16960
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_16x16x32_f16 v[64:67], v[134:137], v[154:157], v[64:67]
	v_mfma_f32_16x16x32_f16 v[68:71], v[142:145], v[154:157], v[68:71]
	v_mfma_f32_16x16x32_f16 v[72:75], v[146:149], v[154:157], v[72:75]
	v_mfma_f32_16x16x32_f16 v[76:79], v[150:153], v[154:157], v[76:79]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[154:157], v130 offset:17152
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_16x16x32_f16 v[64:67], v[138:141], v[158:161], v[64:67]
	v_mfma_f32_16x16x32_f16 v[68:71], v[162:165], v[158:161], v[68:71]
	v_mfma_f32_16x16x32_f16 v[72:75], v[166:169], v[158:161], v[72:75]
	v_mfma_f32_16x16x32_f16 v[76:79], v[170:173], v[158:161], v[76:79]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[158:161], v130 offset:17216
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_16x16x32_f16 v[80:83], v[134:137], v[154:157], v[80:83]
	v_mfma_f32_16x16x32_f16 v[84:87], v[142:145], v[154:157], v[84:87]
	v_mfma_f32_16x16x32_f16 v[88:91], v[146:149], v[154:157], v[88:91]
	v_mfma_f32_16x16x32_f16 v[92:95], v[150:153], v[154:157], v[92:95]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[154:157], v130 offset:17408
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_16x16x32_f16 v[80:83], v[138:141], v[158:161], v[80:83]
	v_mfma_f32_16x16x32_f16 v[84:87], v[162:165], v[158:161], v[84:87]
	v_mfma_f32_16x16x32_f16 v[88:91], v[166:169], v[158:161], v[88:91]
	v_mfma_f32_16x16x32_f16 v[92:95], v[170:173], v[158:161], v[92:95]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[158:161], v130 offset:17472
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_16x16x32_f16 v[96:99], v[134:137], v[154:157], v[96:99]
	v_mfma_f32_16x16x32_f16 v[100:103], v[142:145], v[154:157], v[100:103]
	v_mfma_f32_16x16x32_f16 v[104:107], v[146:149], v[154:157], v[104:107]
	v_mfma_f32_16x16x32_f16 v[108:111], v[150:153], v[154:157], v[108:111]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[154:157], v130 offset:17664
	.loc	1 45 23                         ; matmul.py:45:23
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_16x16x32_f16 v[112:115], v[134:137], v[154:157], v[112:115]
	.loc	1 43 13                         ; matmul.py:43:13
	ds_read_b128 v[132:135], v130 offset:17728
	.loc	1 45 23                         ; matmul.py:45:23
	v_mfma_f32_16x16x32_f16 v[116:119], v[142:145], v[154:157], v[116:119]
	v_mfma_f32_16x16x32_f16 v[120:123], v[146:149], v[154:157], v[120:123]
	v_mfma_f32_16x16x32_f16 v[124:127], v[150:153], v[154:157], v[124:127]
	v_mfma_f32_16x16x32_f16 v[96:99], v[138:141], v[158:161], v[96:99]
	v_mfma_f32_16x16x32_f16 v[100:103], v[162:165], v[158:161], v[100:103]
	v_mfma_f32_16x16x32_f16 v[104:107], v[166:169], v[158:161], v[104:107]
	v_mfma_f32_16x16x32_f16 v[108:111], v[170:173], v[158:161], v[108:111]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_16x16x32_f16 v[112:115], v[138:141], v[132:135], v[112:115]
	v_mfma_f32_16x16x32_f16 v[116:119], v[162:165], v[132:135], v[116:119]
	v_mfma_f32_16x16x32_f16 v[120:123], v[166:169], v[132:135], v[120:123]
	v_mfma_f32_16x16x32_f16 v[124:127], v[170:173], v[132:135], v[124:127]
.LBB0_6:
	.loc	1 36 39                         ; matmul.py:36:39
	v_or_b32_e32 v128, s1, v131
	v_lshrrev_b32_e32 v128, 2, v128
	s_lshr_b32 s0, s18, 4
	v_and_b32_e32 v130, 60, v128
	v_or_b32_e32 v129, s0, v129
	.loc	1 51 14                         ; matmul.py:51:14
	s_mul_i32 s0, s16, s13
	.loc	1 36 39                         ; matmul.py:36:39
	v_or_b32_e32 v131, 0xc0, v128
	v_or_b32_e32 v133, 0x80, v130
	v_or_b32_e32 v128, 64, v128
	.loc	1 37 16                         ; matmul.py:37:16
	v_or_b32_e32 v136, s17, v130
	.loc	1 36 39                         ; matmul.py:36:39
	v_or_b32_e32 v137, 0xe0, v129
	v_or_b32_e32 v139, 0xc0, v129
	v_or_b32_e32 v141, 0xa0, v129
	v_or_b32_e32 v143, 0x80, v129
	v_or_b32_e32 v145, 0x60, v129
	v_or_b32_e32 v147, 64, v129
	v_or_b32_e32 v149, 32, v129
	.loc	1 36 16 is_stmt 0               ; matmul.py:36:16
	v_or_b32_e32 v151, s16, v129
	.loc	1 51 14 is_stmt 1               ; matmul.py:51:14
	s_add_i32 s0, s0, s17
	.loc	1 37 16                         ; matmul.py:37:16
	v_or_b32_e32 v132, s17, v131
	v_or_b32_e32 v134, s17, v133
	v_or_b32_e32 v135, s17, v128
	.loc	1 36 16                         ; matmul.py:36:16
	v_or_b32_e32 v138, s16, v137
	v_or_b32_e32 v140, s16, v139
	v_or_b32_e32 v142, s16, v141
	v_or_b32_e32 v144, s16, v143
	v_or_b32_e32 v146, s16, v145
	v_or_b32_e32 v148, s16, v147
	v_or_b32_e32 v150, s16, v149
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v0, v0, v1
	v_cvt_pk_f16_f32 v1, v2, v3
	v_cvt_pk_f16_f32 v2, v4, v5
	v_cvt_pk_f16_f32 v4, v8, v9
	v_cvt_pk_f16_f32 v8, v16, v17
	v_cvt_pk_f16_f32 v9, v18, v19
	v_cvt_pk_f16_f32 v16, v32, v33
	v_cvt_pk_f16_f32 v18, v36, v37
	v_cvt_pk_f16_f32 v32, v64, v65
	v_cvt_pk_f16_f32 v36, v72, v73
	.loc	1 51 14                         ; matmul.py:51:14
	v_mul_lo_u32 v64, v129, s13
	v_or_b32_e32 v72, s0, v130
	.loc	1 52 15                         ; matmul.py:52:15
	v_cmp_gt_i32_e64 s[14:15], s8, v151
	.loc	1 52 40 is_stmt 0               ; matmul.py:52:40
	v_cmp_gt_i32_e64 s[6:7], s9, v136
	.loc	1 48 9 is_stmt 1                ; matmul.py:48:9
	v_cvt_pk_f16_f32 v17, v34, v35
	v_cvt_pk_f16_f32 v19, v38, v39
	v_cvt_pk_f16_f32 v33, v66, v67
	v_cvt_pk_f16_f32 v34, v68, v69
	v_cvt_pk_f16_f32 v35, v70, v71
	v_cvt_pk_f16_f32 v37, v74, v75
	v_cvt_pk_f16_f32 v38, v76, v77
	.loc	1 51 14                         ; matmul.py:51:14
	v_mul_lo_u32 v65, v149, s13
	v_mul_lo_u32 v66, v147, s13
	v_mul_lo_u32 v67, v145, s13
	v_mul_lo_u32 v68, v143, s13
	v_mul_lo_u32 v69, v141, s13
	v_mul_lo_u32 v70, v139, s13
	v_mul_lo_u32 v71, v137, s13
	v_or_b32_e32 v73, s0, v128
	v_or_b32_e32 v74, s0, v133
	v_or_b32_e32 v75, s0, v131
	.loc	1 52 15                         ; matmul.py:52:15
	v_cmp_gt_i32_e64 s[16:17], s8, v150
	v_cmp_gt_i32_e64 s[18:19], s8, v148
	v_cmp_gt_i32_e64 s[20:21], s8, v146
	v_cmp_gt_i32_e64 s[22:23], s8, v144
	v_cmp_gt_i32_e64 s[10:11], s8, v142
	v_cmp_gt_i32_e64 s[12:13], s8, v140
	v_cmp_gt_i32_e32 vcc, s8, v138
	.loc	1 52 40 is_stmt 0               ; matmul.py:52:40
	v_cmp_gt_i32_e64 s[4:5], s9, v135
	v_cmp_gt_i32_e64 s[2:3], s9, v134
	v_cmp_gt_i32_e64 s[0:1], s9, v132
	.loc	1 53 5 is_stmt 1                ; matmul.py:53:5
	v_add_lshl_u32 v76, v72, v64, 1
	v_bfrev_b32_e32 v77, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[14:15], s[6:7]
	.loc	1 53 5                          ; matmul.py:53:5
	s_and_b32 s25, s25, 0xffff
	s_mov_b32 s27, 0x27000
	s_mov_b32 s26, 0x7ffffffe
	v_cndmask_b32_e64 v76, v77, v76, s[8:9]
	buffer_store_dwordx2 v[0:1], v76, s[24:27], 0 offen
	v_add_lshl_u32 v0, v73, v64, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[14:15], s[4:5]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v3, v6, v7
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[2:3], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v74, v64, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[14:15], s[2:3]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v5, v10, v11
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[4:5], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v75, v64, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[14:15], s[0:1]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v6, v12, v13
	v_cvt_pk_f16_f32 v7, v14, v15
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[6:7], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v72, v65, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[6:7], s[16:17]
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[8:9], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v73, v65, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[4:5], s[16:17]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v10, v20, v21
	v_cvt_pk_f16_f32 v11, v22, v23
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[10:11], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v74, v65, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[16:17], s[2:3]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v12, v24, v25
	v_cvt_pk_f16_f32 v13, v26, v27
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[12:13], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v75, v65, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[0:1], s[16:17]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v14, v28, v29
	v_cvt_pk_f16_f32 v15, v30, v31
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[14:15], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v72, v66, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[6:7], s[18:19]
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[16:17], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v73, v66, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[4:5], s[18:19]
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[18:19], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v74, v66, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[18:19], s[2:3]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v20, v40, v41
	v_cvt_pk_f16_f32 v21, v42, v43
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[20:21], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v75, v66, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[0:1], s[18:19]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v22, v44, v45
	v_cvt_pk_f16_f32 v23, v46, v47
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[22:23], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v72, v67, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[6:7], s[20:21]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v24, v48, v49
	v_cvt_pk_f16_f32 v25, v50, v51
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[24:25], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v73, v67, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[4:5], s[20:21]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v26, v52, v53
	v_cvt_pk_f16_f32 v27, v54, v55
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[26:27], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v74, v67, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[20:21], s[2:3]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v28, v56, v57
	v_cvt_pk_f16_f32 v29, v58, v59
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[28:29], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v75, v67, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[0:1], s[20:21]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v30, v60, v61
	v_cvt_pk_f16_f32 v31, v62, v63
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[30:31], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v72, v68, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[6:7], s[22:23]
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[32:33], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v73, v68, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[4:5], s[22:23]
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[34:35], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v74, v68, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[22:23], s[2:3]
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[36:37], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v75, v68, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[0:1], s[22:23]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v39, v78, v79
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[38:39], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v72, v69, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[6:7], s[10:11]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v40, v80, v81
	v_cvt_pk_f16_f32 v41, v82, v83
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[40:41], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v73, v69, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[4:5], s[10:11]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v42, v84, v85
	v_cvt_pk_f16_f32 v43, v86, v87
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[42:43], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v74, v69, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[10:11], s[2:3]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v44, v88, v89
	v_cvt_pk_f16_f32 v45, v90, v91
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[44:45], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v75, v69, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[0:1], s[10:11]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v46, v92, v93
	v_cvt_pk_f16_f32 v47, v94, v95
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[46:47], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v72, v70, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[6:7], s[12:13]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v48, v96, v97
	v_cvt_pk_f16_f32 v49, v98, v99
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[48:49], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v73, v70, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[4:5], s[12:13]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v50, v100, v101
	v_cvt_pk_f16_f32 v51, v102, v103
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[50:51], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v74, v70, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[12:13], s[2:3]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v52, v104, v105
	v_cvt_pk_f16_f32 v53, v106, v107
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[52:53], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v75, v70, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[8:9], s[0:1], s[12:13]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v54, v108, v109
	v_cvt_pk_f16_f32 v55, v110, v111
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[8:9]
	buffer_store_dwordx2 v[54:55], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v72, v71, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[6:7], s[6:7], vcc
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v56, v112, v113
	v_cvt_pk_f16_f32 v57, v114, v115
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[6:7]
	buffer_store_dwordx2 v[56:57], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v73, v71, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[4:5], s[4:5], vcc
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v58, v116, v117
	v_cvt_pk_f16_f32 v59, v118, v119
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[4:5]
	buffer_store_dwordx2 v[58:59], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v74, v71, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 s[2:3], vcc, s[2:3]
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v60, v120, v121
	v_cvt_pk_f16_f32 v61, v122, v123
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e64 v0, v77, v0, s[2:3]
	buffer_store_dwordx2 v[60:61], v0, s[24:27], 0 offen
	v_add_lshl_u32 v0, v75, v71, 1
	.loc	1 52 14                         ; matmul.py:52:14
	s_and_b64 vcc, s[0:1], vcc
	.loc	1 48 9                          ; matmul.py:48:9
	v_cvt_pk_f16_f32 v62, v124, v125
	v_cvt_pk_f16_f32 v63, v126, v127
	.loc	1 53 5                          ; matmul.py:53:5
	v_cndmask_b32_e32 v0, v77, v0, vcc
	buffer_store_dwordx2 v[62:63], v0, s[24:27], 0 offen
	.loc	1 16 1                          ; matmul.py:16:1
	s_endpgm
.Ltmp17:
.Lfunc_end0:
	.size	matmul_kernel, .Lfunc_end0-matmul_kernel
	.cfi_endproc
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel matmul_kernel
		.amdhsa_group_segment_fixed_size 135104
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 64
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
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 254
		.amdhsa_next_free_sgpr 96
		.amdhsa_accum_offset 256
		.amdhsa_reserve_vcc 1
		.amdhsa_reserve_xnack_mask 1
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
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
	.set .Lmatmul_kernel.num_vgpr, 254
	.set .Lmatmul_kernel.num_agpr, 0
	.set .Lmatmul_kernel.numbered_sgpr, 34
	.set .Lmatmul_kernel.num_named_barrier, 0
	.set .Lmatmul_kernel.private_seg_size, 0
	.set .Lmatmul_kernel.uses_vcc, 1
	.set .Lmatmul_kernel.uses_flat_scratch, 0
	.set .Lmatmul_kernel.has_dyn_sized_stack, 0
	.set .Lmatmul_kernel.has_recursion, 0
	.set .Lmatmul_kernel.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 6416
; TotalNumSgprs: 40
; NumVgprs: 254
; NumAgprs: 0
; TotalNumVgprs: 254
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 135104 bytes/workgroup (compile time only)
; SGPRBlocks: 12
; VGPRBlocks: 31
; NumSGPRsForWavesPerEU: 102
; NumVGPRsForWavesPerEU: 254
; AccumOffset: 256
; Occupancy: 2
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 16
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 57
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
	.byte	0                               ; DW_CHILDREN_no
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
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
	.byte	0                               ; EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 ; Length of Unit
.Ldebug_info_start0:
	.short	4                               ; DWARF version number
	.long	.debug_abbrev                   ; Offset Into Abbrev. Section
	.byte	8                               ; Address Size (in bytes)
	.byte	1                               ; Abbrev [1] 0xb:0x64 DW_TAG_compile_unit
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
	.byte	3                               ; Abbrev [3] 0x30:0x3e DW_TAG_subprogram
	.quad	.Lfunc_begin0                   ; DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       ; DW_AT_high_pc
	.long	42                              ; DW_AT_abstract_origin
	.byte	4                               ; Abbrev [4] 0x41:0x14 DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.quad	.Ltmp1                          ; DW_AT_low_pc
	.long	.Ltmp2-.Ltmp1                   ; DW_AT_high_pc
	.byte	1                               ; DW_AT_call_file
	.byte	21                              ; DW_AT_call_line
	.byte	17                              ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x55:0xc DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges0                 ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	20                              ; DW_AT_call_line
	.byte	17                              ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x61:0xc DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges1                 ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	42                              ; DW_AT_call_line
	.byte	23                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.quad	.Ltmp3-.Lfunc_begin0
	.quad	.Ltmp4-.Lfunc_begin0
	.quad	.Ltmp5-.Lfunc_begin0
	.quad	.Ltmp6-.Lfunc_begin0
	.quad	.Ltmp7-.Lfunc_begin0
	.quad	.Ltmp8-.Lfunc_begin0
	.quad	.Ltmp9-.Lfunc_begin0
	.quad	.Ltmp10-.Lfunc_begin0
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp12-.Lfunc_begin0
	.quad	0
	.quad	0
.Ldebug_ranges1:
	.quad	.Ltmp13-.Lfunc_begin0
	.quad	.Ltmp14-.Lfunc_begin0
	.quad	.Ltmp15-.Lfunc_begin0
	.quad	.Ltmp16-.Lfunc_begin0
	.quad	0
	.quad	0
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"triton"                        ; string offset=0 ; triton
.Linfo_string1:
	.asciz	"matmul.py"                     ; string offset=7 ; matmul.py
.Linfo_string2:
	.asciz	"/home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23/benches" ; string offset=17 ; /home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23/benches
.Linfo_string3:
	.asciz	"matmul_kernel"                 ; string offset=102 ; matmul_kernel
	.section	".note.GNU-stack","",@progbits
	.amdgpu_metadata
---
amdhsa.kernels:
  - .agpr_count:     0
    .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .offset:         24
        .size:           4
        .value_kind:     by_value
      - .offset:         28
        .size:           4
        .value_kind:     by_value
      - .offset:         32
        .size:           4
        .value_kind:     by_value
      - .offset:         36
        .size:           4
        .value_kind:     by_value
      - .offset:         40
        .size:           4
        .value_kind:     by_value
      - .offset:         44
        .size:           4
        .value_kind:     by_value
      - .address_space:  global
        .offset:         48
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         56
        .size:           8
        .value_kind:     global_buffer
    .group_segment_fixed_size: 135104
    .kernarg_segment_align: 8
    .kernarg_segment_size: 64
    .max_flat_workgroup_size: 512
    .name:           matmul_kernel
    .private_segment_fixed_size: 0
    .sgpr_count:     40
    .sgpr_spill_count: 0
    .symbol:         matmul_kernel.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     254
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
