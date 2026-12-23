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
	.file	1 "/home/plotfi/TRITON_AMD/triton/python/tutorials" "09-persistent-matmul.py"
	.loc	1 115 0 prologue_end            ; 09-persistent-matmul.py:115:0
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
	s_mov_b64 s[20:21], s[6:7]
.Ltmp1:
	.file	2 "/home/plotfi/TRITON_AMD/triton/python/triton/language" "standard.py"
	.loc	2 44 13 is_stmt 1               ; standard.py:44:13 @[ 09-persistent-matmul.py:127:17 ]
	s_add_i32 s7, s9, 0x7f
	.loc	2 44 12 is_stmt 0               ; standard.py:44:12 @[ 09-persistent-matmul.py:127:17 ]
	s_ashr_i32 s14, s7, 31
	s_lshr_b32 s14, s14, 25
	s_add_i32 s7, s7, s14
	s_ashr_i32 s14, s7, 7
.Ltmp2:
	.loc	1 128 24 is_stmt 1              ; 09-persistent-matmul.py:128:24
	s_lshl_b32 s14, s14, 3
	.loc	1 129 16                        ; 09-persistent-matmul.py:129:16
	s_abs_i32 s15, s14
	v_cvt_f32_u32_e32 v1, s15
	s_sub_i32 s19, 0, s15
	s_mov_b64 s[0:1], s[2:3]
.Ltmp3:
	.loc	2 44 13                         ; standard.py:44:13 @[ 09-persistent-matmul.py:126:17 ]
	s_add_i32 s3, s8, 0x7f
.Ltmp4:
	.loc	1 129 16                        ; 09-persistent-matmul.py:129:16
	v_rcp_f32_e32 v1, v1
	s_abs_i32 s18, s16
.Ltmp5:
	.loc	2 44 12                         ; standard.py:44:12 @[ 09-persistent-matmul.py:126:17 ]
	s_ashr_i32 s17, s3, 31
	s_lshr_b32 s17, s17, 25
.Ltmp6:
	.loc	1 129 16                        ; 09-persistent-matmul.py:129:16
	v_mul_f32_e32 v1, 0x4f7ffffe, v1
	v_cvt_u32_f32_e32 v1, v1
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	v_readfirstlane_b32 s2, v0
.Ltmp7:
	.loc	2 44 12                         ; standard.py:44:12 @[ 09-persistent-matmul.py:126:17 ]
	s_add_i32 s3, s3, s17
.Ltmp8:
	.loc	1 129 16                        ; 09-persistent-matmul.py:129:16
	s_ashr_i32 s17, s16, 31
	v_readfirstlane_b32 s22, v1
	s_mul_i32 s19, s19, s22
	s_mul_hi_u32 s19, s22, s19
	s_add_i32 s22, s22, s19
	s_mul_hi_u32 s19, s18, s22
	s_mul_i32 s22, s19, s15
	s_ashr_i32 s7, s7, 31
	s_sub_i32 s22, s18, s22
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	s_lshr_b32 s6, s2, 6
.Ltmp9:
	.loc	2 44 12                         ; standard.py:44:12 @[ 09-persistent-matmul.py:126:17 ]
	s_ashr_i32 s3, s3, 7
.Ltmp10:
	.loc	1 129 16                        ; 09-persistent-matmul.py:129:16
	s_xor_b32 s7, s17, s7
	s_add_i32 s23, s19, 1
	s_sub_i32 s24, s22, s15
	s_cmp_ge_u32 s22, s15
	s_cselect_b32 s19, s23, s19
	s_cselect_b32 s22, s24, s22
	s_add_i32 s23, s19, 1
	s_cmp_ge_u32 s22, s15
	s_cselect_b32 s15, s23, s19
	s_xor_b32 s15, s15, s7
	s_sub_i32 s7, s15, s7
	.loc	1 130 19                        ; 09-persistent-matmul.py:130:19
	s_lshl_b32 s15, s7, 3
	.loc	1 131 24                        ; 09-persistent-matmul.py:131:24
	s_sub_i32 s3, s3, s15
	.loc	1 131 20 is_stmt 0              ; 09-persistent-matmul.py:131:20
	s_min_i32 s3, s3, 8
	.loc	1 132 28 is_stmt 1              ; 09-persistent-matmul.py:132:28
	s_abs_i32 s19, s3
	v_cvt_f32_u32_e32 v1, s19
	s_sub_i32 s22, 0, s19
	.loc	1 133 14                        ; 09-persistent-matmul.py:133:14
	s_mul_i32 s7, s7, s14
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_lshlrev_b32_e32 v2, 3, v0
	.loc	1 132 28                        ; 09-persistent-matmul.py:132:28
	v_rcp_f32_e32 v1, v1
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_and_b32_e32 v3, 64, v2
	v_and_b32_e32 v84, 16, v0
	v_lshl_or_b32 v3, v84, 1, v3
	.loc	1 132 28                        ; 09-persistent-matmul.py:132:28
	v_mul_f32_e32 v1, 0x4f7ffffe, v1
	v_cvt_u32_f32_e32 v1, v1
	.loc	1 146 54                        ; 09-persistent-matmul.py:146:54
	v_and_b32_e32 v66, 56, v2
	.loc	1 132 28                        ; 09-persistent-matmul.py:132:28
	v_readfirstlane_b32 s23, v1
	s_mul_i32 s22, s22, s23
	s_mul_hi_u32 s22, s23, s22
	s_add_i32 s23, s23, s22
	s_mul_hi_u32 s22, s18, s23
	s_mul_i32 s22, s22, s19
	s_sub_i32 s18, s18, s22
	s_sub_i32 s22, s18, s19
	s_cmp_ge_u32 s18, s19
	s_cselect_b32 s18, s22, s18
	s_sub_i32 s22, s18, s19
	s_cmp_ge_u32 s18, s19
	s_cselect_b32 s18, s22, s18
	.loc	1 133 14                        ; 09-persistent-matmul.py:133:14
	s_sub_i32 s7, s16, s7
	.loc	1 133 13 is_stmt 0              ; 09-persistent-matmul.py:133:13
	s_xor_b32 s3, s7, s3
	s_abs_i32 s7, s7
	s_mul_hi_u32 s14, s7, s23
	.loc	1 132 28 is_stmt 1              ; 09-persistent-matmul.py:132:28
	s_xor_b32 s18, s18, s17
	.loc	1 133 13                        ; 09-persistent-matmul.py:133:13
	s_mul_i32 s16, s14, s19
	.loc	1 132 28                        ; 09-persistent-matmul.py:132:28
	s_sub_i32 s17, s18, s17
	.loc	1 133 13                        ; 09-persistent-matmul.py:133:13
	s_sub_i32 s7, s7, s16
	.loc	1 132 13                        ; 09-persistent-matmul.py:132:13
	s_add_i32 s15, s15, s17
	.loc	1 133 13                        ; 09-persistent-matmul.py:133:13
	s_ashr_i32 s3, s3, 31
	s_add_i32 s16, s14, 1
	s_sub_i32 s17, s7, s19
	s_cmp_ge_u32 s7, s19
	s_cselect_b32 s14, s16, s14
	s_cselect_b32 s7, s17, s7
	s_add_i32 s16, s14, 1
	s_cmp_ge_u32 s7, s19
	s_cselect_b32 s7, s16, s14
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_and_b32_e32 v1, 32, v0
	.loc	1 133 13                        ; 09-persistent-matmul.py:133:13
	s_xor_b32 s7, s7, s3
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_lshrrev_b32_e32 v67, 1, v1
	.loc	1 133 13                        ; 09-persistent-matmul.py:133:13
	s_sub_i32 s3, s7, s3
	.loc	1 135 15                        ; 09-persistent-matmul.py:135:15
	s_lshl_b32 s17, s15, 7
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_or3_b32 v3, v3, v67, s6
	.loc	1 136 15                        ; 09-persistent-matmul.py:136:15
	s_lshl_b32 s16, s3, 7
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_or_b32_e32 v4, 4, v3
	v_or_b32_e32 v5, 8, v3
	v_or_b32_e32 v6, 12, v3
	.loc	1 138 15 is_stmt 0              ; 09-persistent-matmul.py:138:15
	v_or_b32_e32 v7, s17, v3
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	s_and_b32 s18, s2, 0x80
	s_and_b32 s19, s2, 64
	.loc	1 138 15                        ; 09-persistent-matmul.py:138:15
	v_or_b32_e32 v8, s17, v4
	v_or_b32_e32 v9, s17, v5
	v_or_b32_e32 v10, s17, v6
	.loc	1 139 15 is_stmt 1              ; 09-persistent-matmul.py:139:15
	v_or_b32_e32 v3, s16, v3
	.loc	1 140 24                        ; 09-persistent-matmul.py:140:24
	v_cmp_gt_i32_e32 vcc, s8, v7
.Ltmp11:
	.loc	2 44 13                         ; standard.py:44:13 @[ 09-persistent-matmul.py:151:23 ]
	s_add_i32 s22, s10, 63
.Ltmp12:
	.loc	1 139 15                        ; 09-persistent-matmul.py:139:15
	v_or_b32_e32 v4, s16, v4
	v_or_b32_e32 v5, s16, v5
	v_or_b32_e32 v6, s16, v6
	.loc	1 140 15                        ; 09-persistent-matmul.py:140:15
	v_cndmask_b32_e32 v7, 0, v7, vcc
	v_cndmask_b32_e32 v8, 0, v8, vcc
	v_cndmask_b32_e32 v9, 0, v9, vcc
	v_cndmask_b32_e32 v10, 0, v10, vcc
	.loc	1 141 24                        ; 09-persistent-matmul.py:141:24
	v_cmp_gt_i32_e32 vcc, s9, v3
	.loc	1 151 5                         ; 09-persistent-matmul.py:151:5
	s_cmp_gt_i32 s22, 63
	.loc	1 146 14                        ; 09-persistent-matmul.py:146:14
	v_mad_u64_u32 v[68:69], s[2:3], v7, s11, v[66:67]
	.loc	1 141 15                        ; 09-persistent-matmul.py:141:15
	v_cndmask_b32_e32 v3, 0, v3, vcc
	v_cndmask_b32_e32 v4, 0, v4, vcc
	v_cndmask_b32_e32 v5, 0, v5, vcc
	v_cndmask_b32_e32 v6, 0, v6, vcc
	.loc	1 146 14                        ; 09-persistent-matmul.py:146:14
	v_mad_u64_u32 v[70:71], s[2:3], v8, s11, v[66:67]
	.loc	1 151 5                         ; 09-persistent-matmul.py:151:5
	s_cselect_b64 s[14:15], -1, 0
	.loc	1 152 34                        ; 09-persistent-matmul.py:152:34
	v_cmp_gt_i32_e32 vcc, s10, v66
	.loc	1 146 14                        ; 09-persistent-matmul.py:146:14
	v_mad_u64_u32 v[72:73], s[2:3], v9, s11, v[66:67]
	v_mad_u64_u32 v[74:75], s[2:3], v10, s11, v[66:67]
	.loc	1 147 14                        ; 09-persistent-matmul.py:147:14
	v_mad_u64_u32 v[76:77], s[2:3], v3, s12, v[66:67]
	v_mad_u64_u32 v[78:79], s[2:3], v4, s12, v[66:67]
	v_mad_u64_u32 v[80:81], s[2:3], v5, s12, v[66:67]
	v_mad_u64_u32 v[82:83], s[2:3], v6, s12, v[66:67]
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	s_mul_i32 s11, s6, 0x410
	v_lshlrev_b32_e32 v2, 1, v68
	v_bfrev_b32_e32 v71, 1
	.loc	1 151 5                         ; 09-persistent-matmul.py:151:5
	s_and_b64 vcc, vcc, s[14:15]
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	s_and_b32 s1, s1, 0xffff
	s_mov_b32 s3, 0x27000
	s_mov_b32 s2, 0x7ffffffe
	v_cndmask_b32_e32 v2, v71, v2, vcc
	s_mov_b32 m0, s11
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	s_and_b32 s5, s5, 0xffff
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	buffer_load_dwordx4 v2, s[0:3], 0 offen lds
	v_lshlrev_b32_e32 v2, 1, v70
	s_add_i32 m0, s11, 0x1040
	v_cndmask_b32_e32 v2, v71, v2, vcc
	buffer_load_dwordx4 v2, s[0:3], 0 offen lds
	v_lshlrev_b32_e32 v2, 1, v72
	s_add_i32 m0, s11, 0x2080
	v_cndmask_b32_e32 v2, v71, v2, vcc
	buffer_load_dwordx4 v2, s[0:3], 0 offen lds
	v_lshlrev_b32_e32 v2, 1, v74
	s_add_i32 m0, s11, 0x30c0
	v_cndmask_b32_e32 v2, v71, v2, vcc
	buffer_load_dwordx4 v2, s[0:3], 0 offen lds
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	v_lshlrev_b32_e32 v2, 1, v76
	s_mov_b32 s6, s2
	s_mov_b32 s7, s3
	s_add_i32 m0, s11, 0x81f0
	v_cndmask_b32_e32 v2, v71, v2, vcc
	; asyncmark(stages=all)
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_lshlrev_b32_e32 v2, 1, v78
	s_add_i32 m0, s11, 0x9230
	v_cndmask_b32_e32 v2, v71, v2, vcc
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_lshlrev_b32_e32 v2, 1, v80
	s_add_i32 m0, s11, 0xa270
	v_cndmask_b32_e32 v2, v71, v2, vcc
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_lshlrev_b32_e32 v2, 1, v82
	s_add_i32 m0, s11, 0xb2b0
	v_cndmask_b32_e32 v2, v71, v2, vcc
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	s_mov_b32 s12, 0
	s_mov_b32 s6, 0x81f0
	.loc	1 151 5                         ; 09-persistent-matmul.py:151:5
	s_cmpk_lt_i32 s22, 0x80
	v_lshlrev_b32_e32 v69, 10, v0
	; asyncmark(stages=all)
	s_cbranch_scc1 .LBB0_3
; %bb.1:                                ; %.lr.ph
.Ltmp13:
	.loc	2 44 12                         ; standard.py:44:12 @[ 09-persistent-matmul.py:151:23 ]
	s_lshr_b32 s24, s22, 6
	v_and_b32_e32 v2, 0x3c00, v69
	s_lshl_b32 s22, s18, 1
	v_lshl_or_b32 v73, v84, 5, v2
	v_lshrrev_b32_e32 v75, 6, v2
	s_lshl_b32 s23, s19, 2
	s_add_i32 s24, s24, -2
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
	s_mov_b32 s26, 0
	s_mov_b32 s25, 0
.Ltmp14:
.LBB0_2:                                ; =>This Inner Loop Header: Depth=1
	.loc	1 151 5                         ; 09-persistent-matmul.py:151:5
	s_add_i32 s26, s26, 1
	s_cmp_lt_i32 s26, 2
	s_mov_b32 s27, s6
	s_cselect_b32 s26, s26, 0
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	v_add3_u32 v90, s27, v73, v67
	.loc	1 151 5                         ; 09-persistent-matmul.py:151:5
	s_add_i32 s27, s25, 1
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	s_lshl_b32 s28, s26, 13
	v_add3_u32 v85, s12, v73, v67
	.loc	1 152 56 is_stmt 0              ; 09-persistent-matmul.py:152:56
	s_lshl_b32 s12, s27, 6
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	s_lshr_b32 s29, s28, 6
	.loc	1 152 52                        ; 09-persistent-matmul.py:152:52
	s_sub_i32 s12, s10, s12
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	s_add_i32 s29, s29, s28
	.loc	1 155 9 is_stmt 1               ; 09-persistent-matmul.py:155:9
	v_add_u32_e32 v68, 64, v68
	.loc	1 152 34                        ; 09-persistent-matmul.py:152:34
	v_cmp_gt_i32_e32 vcc, s12, v66
	.loc	1 152 13 is_stmt 0              ; 09-persistent-matmul.py:152:13
	s_lshl_b32 s12, s29, 1
	.loc	1 155 9 is_stmt 1               ; 09-persistent-matmul.py:155:9
	v_add_u32_e32 v70, 64, v70
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	v_lshlrev_b32_e32 v77, 1, v68
	s_add_i32 s28, s12, s11
	.loc	1 155 9                         ; 09-persistent-matmul.py:155:9
	v_add_u32_e32 v72, 64, v72
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	v_lshlrev_b32_e32 v79, 1, v70
	v_cndmask_b32_e32 v77, v71, v77, vcc
	s_mov_b32 m0, s28
	; wait_asyncmark(0, stages=all)
	.loc	1 155 9                         ; 09-persistent-matmul.py:155:9
	s_waitcnt vmcnt(0)
	v_add_u32_e32 v74, 64, v74
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	s_barrier
	v_lshlrev_b32_e32 v81, 1, v72
	v_cndmask_b32_e32 v79, v71, v79, vcc
	buffer_load_dwordx4 v77, s[0:3], 0 offen lds
	s_add_i32 m0, s28, 0x1040
	.loc	1 156 9                         ; 09-persistent-matmul.py:156:9
	v_add_u32_e32 v76, 64, v76
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	v_lshlrev_b32_e32 v83, 1, v74
	v_cndmask_b32_e32 v81, v71, v81, vcc
	buffer_load_dwordx4 v79, s[0:3], 0 offen lds
	s_add_i32 m0, s28, 0x2080
	.loc	1 156 9                         ; 09-persistent-matmul.py:156:9
	v_add_u32_e32 v78, 64, v78
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	v_lshlrev_b32_e32 v86, 1, v76
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	v_cndmask_b32_e32 v83, v71, v83, vcc
	buffer_load_dwordx4 v81, s[0:3], 0 offen lds
	s_add_i32 m0, s28, 0x30c0
	.loc	1 156 9                         ; 09-persistent-matmul.py:156:9
	v_add_u32_e32 v80, 64, v80
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	s_mov_b32 s6, s2
	s_mov_b32 s7, s3
	v_lshlrev_b32_e32 v87, 1, v78
	v_cndmask_b32_e32 v86, v71, v86, vcc
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	buffer_load_dwordx4 v83, s[0:3], 0 offen lds
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	s_add_i32 m0, s28, 0x81f0
	.loc	1 156 9                         ; 09-persistent-matmul.py:156:9
	v_add_u32_e32 v82, 64, v82
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	v_lshlrev_b32_e32 v88, 1, v80
	v_cndmask_b32_e32 v87, v71, v87, vcc
	; asyncmark(stages=all)
	buffer_load_dwordx4 v86, s[4:7], 0 offen lds
	s_add_i32 m0, s28, 0x9230
	v_lshlrev_b32_e32 v89, 1, v82
	v_cndmask_b32_e32 v88, v71, v88, vcc
	buffer_load_dwordx4 v87, s[4:7], 0 offen lds
	s_add_i32 m0, s28, 0xa270
	v_cndmask_b32_e32 v89, v71, v89, vcc
	buffer_load_dwordx4 v88, s[4:7], 0 offen lds
	s_add_i32 m0, s28, 0xb2b0
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	v_add3_u32 v85, v85, s22, v75
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	buffer_load_dwordx4 v89, s[4:7], 0 offen lds
	v_add3_u32 v90, v90, s23, v75
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	ds_read_b128 v[92:95], v85
	ds_read_b128 v[96:99], v85 offset:32
	ds_read_b128 v[100:103], v85 offset:64
	ds_read_b128 v[104:107], v85 offset:96
	ds_read_b128 v[108:111], v85 offset:128
	ds_read_b128 v[112:115], v85 offset:160
	ds_read_b128 v[116:119], v85 offset:192
	ds_read_b128 v[120:123], v85 offset:224
	; asyncmark(stages=all)
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	ds_read_b128 v[86:89], v90
	ds_read_b128 v[124:127], v90 offset:32
	ds_read_b128 v[128:131], v90 offset:128
	ds_read_b128 v[132:135], v90 offset:160
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	s_waitcnt lgkmcnt(3)
	v_mfma_f32_32x32x16_f16 v[2:17], v[86:89], v[92:95], v[2:17]
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	s_add_i32 s6, s12, 0x81f0
	.loc	1 151 5                         ; 09-persistent-matmul.py:151:5
	s_cmp_lg_u32 s25, s24
	s_mov_b32 s25, s27
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_32x32x16_f16 v[18:33], v[128:131], v[92:95], v[18:33]
	v_mfma_f32_32x32x16_f16 v[34:49], v[86:89], v[108:111], v[34:49]
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	ds_read_b128 v[86:89], v90 offset:64
	ds_read_b128 v[92:95], v90 offset:96
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	v_mfma_f32_32x32x16_f16 v[50:65], v[128:131], v[108:111], v[50:65]
	v_mfma_f32_32x32x16_f16 v[2:17], v[124:127], v[96:99], v[2:17]
	s_waitcnt lgkmcnt(2)
	v_mfma_f32_32x32x16_f16 v[18:33], v[132:135], v[96:99], v[18:33]
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	ds_read_b128 v[96:99], v90 offset:192
	ds_read_b128 v[108:111], v90 offset:224
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	v_mfma_f32_32x32x16_f16 v[34:49], v[124:127], v[112:115], v[34:49]
	v_mfma_f32_32x32x16_f16 v[50:65], v[132:135], v[112:115], v[50:65]
	s_waitcnt lgkmcnt(3)
	v_mfma_f32_32x32x16_f16 v[2:17], v[86:89], v[100:103], v[2:17]
	s_waitcnt lgkmcnt(1)
	v_mfma_f32_32x32x16_f16 v[18:33], v[96:99], v[100:103], v[18:33]
	v_mfma_f32_32x32x16_f16 v[34:49], v[86:89], v[116:119], v[34:49]
	v_mfma_f32_32x32x16_f16 v[50:65], v[96:99], v[116:119], v[50:65]
	v_mfma_f32_32x32x16_f16 v[2:17], v[92:95], v[104:107], v[2:17]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[18:33], v[108:111], v[104:107], v[18:33]
	v_mfma_f32_32x32x16_f16 v[34:49], v[92:95], v[120:123], v[34:49]
	v_mfma_f32_32x32x16_f16 v[50:65], v[108:111], v[120:123], v[50:65]
	.loc	1 151 5                         ; 09-persistent-matmul.py:151:5
	s_cbranch_scc1 .LBB0_2
	s_branch .LBB0_4
.LBB0_3:
	.loc	1 0 0 is_stmt 0                 ; 09-persistent-matmul.py:0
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
.LBB0_4:                                ; %._crit_edge
	.loc	1 154 23 is_stmt 1              ; 09-persistent-matmul.py:154:23
	s_and_b64 s[0:1], s[14:15], exec
	; wait_asyncmark(0, stages=all)
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	s_waitcnt vmcnt(0)
	s_barrier
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	s_cbranch_scc0 .LBB0_6
; %bb.5:
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	v_and_b32_e32 v66, 0x3c00, v69
	v_lshl_or_b32 v68, v84, 5, v66
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	s_lshl_b32 s0, s19, 2
	v_lshrrev_b32_e32 v66, 6, v66
	v_add3_u32 v69, s6, v68, v67
	v_add3_u32 v69, v69, s0, v66
	ds_read_b128 v[70:73], v69
	ds_read_b128 v[102:105], v69 offset:128
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	s_lshl_b32 s0, s18, 1
	v_add3_u32 v67, s12, v68, v67
	v_add3_u32 v66, v67, s0, v66
	ds_read_b128 v[74:77], v66
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	ds_read_b128 v[78:81], v69 offset:32
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	ds_read_b128 v[82:85], v66 offset:32
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	ds_read_b128 v[86:89], v69 offset:64
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	ds_read_b128 v[90:93], v66 offset:64
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	s_waitcnt lgkmcnt(4)
	v_mfma_f32_32x32x16_f16 v[2:17], v[70:73], v[74:77], v[2:17]
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	ds_read_b128 v[94:97], v69 offset:96
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	ds_read_b128 v[98:101], v66 offset:96
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	v_mfma_f32_32x32x16_f16 v[18:33], v[102:105], v[74:77], v[18:33]
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	ds_read_b128 v[74:77], v69 offset:160
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	s_waitcnt lgkmcnt(5)
	v_mfma_f32_32x32x16_f16 v[2:17], v[78:81], v[82:85], v[2:17]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[18:33], v[74:77], v[82:85], v[18:33]
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	ds_read_b128 v[82:85], v69 offset:192
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	v_mfma_f32_32x32x16_f16 v[2:17], v[86:89], v[90:93], v[2:17]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[18:33], v[82:85], v[90:93], v[18:33]
	.loc	1 153 13                        ; 09-persistent-matmul.py:153:13
	ds_read_b128 v[90:93], v69 offset:224
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	v_mfma_f32_32x32x16_f16 v[2:17], v[94:97], v[98:101], v[2:17]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[18:33], v[90:93], v[98:101], v[18:33]
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	ds_read_b128 v[98:101], v66 offset:128
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[34:49], v[70:73], v[98:101], v[34:49]
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	ds_read_b128 v[68:71], v66 offset:160
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	v_mfma_f32_32x32x16_f16 v[50:65], v[102:105], v[98:101], v[50:65]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[34:49], v[78:81], v[68:71], v[34:49]
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	ds_read_b128 v[78:81], v66 offset:192
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	v_mfma_f32_32x32x16_f16 v[50:65], v[74:77], v[68:71], v[50:65]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[34:49], v[86:89], v[78:81], v[34:49]
	.loc	1 152 13                        ; 09-persistent-matmul.py:152:13
	ds_read_b128 v[86:89], v66 offset:224
	.loc	1 154 23                        ; 09-persistent-matmul.py:154:23
	v_mfma_f32_32x32x16_f16 v[50:65], v[82:85], v[78:81], v[50:65]
	s_waitcnt lgkmcnt(0)
	v_mfma_f32_32x32x16_f16 v[34:49], v[94:97], v[86:89], v[34:49]
	v_mfma_f32_32x32x16_f16 v[50:65], v[90:93], v[86:89], v[50:65]
.LBB0_6:                                ; %._crit_edge._crit_edge
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_lshrrev_b32_e32 v1, 2, v1
	s_lshr_b32 s0, s19, 1
	v_or_b32_e32 v66, s0, v1
	s_lshr_b32 s0, s18, 2
	v_and_or_b32 v74, v0, 31, s0
	.loc	1 165 14                        ; 09-persistent-matmul.py:165:14
	s_mul_i32 s0, s17, s13
	.loc	1 139 15                        ; 09-persistent-matmul.py:139:15
	v_or_b32_e32 v73, s16, v66
	.loc	1 138 15                        ; 09-persistent-matmul.py:138:15
	v_or_b32_e32 v77, s17, v74
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_cvt_pk_f16_f32 v0, v2, v3
	v_cvt_pk_f16_f32 v2, v6, v7
	v_cvt_pk_f16_f32 v6, v14, v15
	v_cvt_pk_f16_f32 v15, v32, v33
	.loc	1 165 14                        ; 09-persistent-matmul.py:165:14
	v_mul_lo_u32 v32, v74, s13
	s_add_i32 s0, s0, s16
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_or_b32_e32 v71, 16, v66
	.loc	1 165 14                        ; 09-persistent-matmul.py:165:14
	v_add_u32_e32 v32, s0, v32
	.loc	1 166 15                        ; 09-persistent-matmul.py:166:15
	v_cmp_gt_i32_e32 vcc, s8, v77
	.loc	1 166 40 is_stmt 0              ; 09-persistent-matmul.py:166:40
	v_cmp_gt_i32_e64 s[2:3], s9, v73
	.loc	1 139 15 is_stmt 1              ; 09-persistent-matmul.py:139:15
	v_or_b32_e32 v72, s16, v71
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_cvt_pk_f16_f32 v1, v4, v5
	v_cvt_pk_f16_f32 v3, v8, v9
	v_cvt_pk_f16_f32 v7, v16, v17
	v_cvt_pk_f16_f32 v16, v34, v35
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	v_add_lshl_u32 v34, v32, v66, 1
	v_bfrev_b32_e32 v35, 1
	.loc	1 166 14                        ; 09-persistent-matmul.py:166:14
	s_and_b64 s[10:11], vcc, s[2:3]
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_or_b32_e32 v69, 64, v66
	.loc	1 166 40                        ; 09-persistent-matmul.py:166:40
	v_cmp_gt_i32_e64 s[4:5], s9, v72
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_permlane32_swap_b32_e32 v0, v2
	v_permlane32_swap_b32_e32 v1, v3
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	s_and_b32 s21, s21, 0xffff
	s_mov_b32 s23, 0x27000
	s_mov_b32 s22, 0x7ffffffe
	v_cndmask_b32_e64 v34, v35, v34, s[10:11]
	.loc	1 139 15                        ; 09-persistent-matmul.py:139:15
	v_or_b32_e32 v70, s16, v69
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_cvt_pk_f16_f32 v4, v10, v11
	v_cvt_pk_f16_f32 v5, v12, v13
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	buffer_store_dwordx4 v[0:3], v34, s[20:23], 0 offen
	.loc	1 166 14                        ; 09-persistent-matmul.py:166:14
	s_and_b64 s[10:11], vcc, s[4:5]
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_or_b32_e32 v67, 0x50, v66
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	v_add_lshl_u32 v0, v32, v71, 1
	.loc	1 138 25                        ; 09-persistent-matmul.py:138:25
	v_or_b32_e32 v75, 64, v74
	.loc	1 166 40                        ; 09-persistent-matmul.py:166:40
	v_cmp_gt_i32_e64 s[6:7], s9, v70
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_permlane32_swap_b32_e32 v4, v6
	v_permlane32_swap_b32_e32 v5, v7
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	v_cndmask_b32_e64 v0, v35, v0, s[10:11]
	.loc	1 139 15                        ; 09-persistent-matmul.py:139:15
	v_or_b32_e32 v68, s16, v67
	.loc	1 138 15                        ; 09-persistent-matmul.py:138:15
	v_or_b32_e32 v76, s17, v75
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_cvt_pk_f16_f32 v8, v18, v19
	v_cvt_pk_f16_f32 v9, v20, v21
	v_cvt_pk_f16_f32 v10, v22, v23
	v_cvt_pk_f16_f32 v11, v24, v25
	.loc	1 165 14                        ; 09-persistent-matmul.py:165:14
	v_mul_lo_u32 v33, v75, s13
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	buffer_store_dwordx4 v[4:7], v0, s[20:23], 0 offen
	v_add_lshl_u32 v0, v32, v69, 1
	.loc	1 166 14                        ; 09-persistent-matmul.py:166:14
	s_and_b64 s[10:11], vcc, s[6:7]
	.loc	1 165 14                        ; 09-persistent-matmul.py:165:14
	v_add_u32_e32 v33, s0, v33
	.loc	1 166 15                        ; 09-persistent-matmul.py:166:15
	v_cmp_gt_i32_e64 s[0:1], s8, v76
	.loc	1 166 40 is_stmt 0              ; 09-persistent-matmul.py:166:40
	v_cmp_gt_i32_e64 s[8:9], s9, v68
	.loc	1 161 13 is_stmt 1              ; 09-persistent-matmul.py:161:13
	v_permlane32_swap_b32_e32 v8, v10
	v_permlane32_swap_b32_e32 v9, v11
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	v_cndmask_b32_e64 v0, v35, v0, s[10:11]
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_cvt_pk_f16_f32 v12, v26, v27
	v_cvt_pk_f16_f32 v13, v28, v29
	v_cvt_pk_f16_f32 v14, v30, v31
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	buffer_store_dwordx4 v[8:11], v0, s[20:23], 0 offen
	v_add_lshl_u32 v0, v32, v67, 1
	.loc	1 166 14                        ; 09-persistent-matmul.py:166:14
	s_and_b64 vcc, vcc, s[8:9]
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_permlane32_swap_b32_e32 v12, v14
	v_permlane32_swap_b32_e32 v13, v15
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	v_cndmask_b32_e32 v0, v35, v0, vcc
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_cvt_pk_f16_f32 v17, v36, v37
	v_cvt_pk_f16_f32 v18, v38, v39
	v_cvt_pk_f16_f32 v19, v40, v41
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	buffer_store_dwordx4 v[12:15], v0, s[20:23], 0 offen
	v_add_lshl_u32 v0, v33, v66, 1
	.loc	1 166 14                        ; 09-persistent-matmul.py:166:14
	s_and_b64 vcc, s[2:3], s[0:1]
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_permlane32_swap_b32_e32 v16, v18
	v_permlane32_swap_b32_e32 v17, v19
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	v_cndmask_b32_e32 v0, v35, v0, vcc
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_cvt_pk_f16_f32 v20, v42, v43
	v_cvt_pk_f16_f32 v21, v44, v45
	v_cvt_pk_f16_f32 v22, v46, v47
	v_cvt_pk_f16_f32 v23, v48, v49
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	buffer_store_dwordx4 v[16:19], v0, s[20:23], 0 offen
	v_add_lshl_u32 v0, v33, v71, 1
	.loc	1 166 14                        ; 09-persistent-matmul.py:166:14
	s_and_b64 vcc, s[0:1], s[4:5]
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_permlane32_swap_b32_e32 v20, v22
	v_permlane32_swap_b32_e32 v21, v23
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	v_cndmask_b32_e32 v0, v35, v0, vcc
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_cvt_pk_f16_f32 v24, v50, v51
	v_cvt_pk_f16_f32 v25, v52, v53
	v_cvt_pk_f16_f32 v26, v54, v55
	v_cvt_pk_f16_f32 v27, v56, v57
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	buffer_store_dwordx4 v[20:23], v0, s[20:23], 0 offen
	v_add_lshl_u32 v0, v33, v69, 1
	.loc	1 166 14                        ; 09-persistent-matmul.py:166:14
	s_and_b64 vcc, s[0:1], s[6:7]
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_permlane32_swap_b32_e32 v24, v26
	v_permlane32_swap_b32_e32 v25, v27
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	v_cndmask_b32_e32 v0, v35, v0, vcc
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_cvt_pk_f16_f32 v28, v58, v59
	v_cvt_pk_f16_f32 v29, v60, v61
	v_cvt_pk_f16_f32 v30, v62, v63
	v_cvt_pk_f16_f32 v31, v64, v65
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	buffer_store_dwordx4 v[24:27], v0, s[20:23], 0 offen
	v_add_lshl_u32 v0, v33, v67, 1
	.loc	1 166 14                        ; 09-persistent-matmul.py:166:14
	s_and_b64 vcc, s[0:1], s[8:9]
	.loc	1 161 13                        ; 09-persistent-matmul.py:161:13
	v_permlane32_swap_b32_e32 v28, v30
	v_permlane32_swap_b32_e32 v29, v31
	.loc	1 167 5                         ; 09-persistent-matmul.py:167:5
	v_cndmask_b32_e32 v0, v35, v0, vcc
	buffer_store_dwordx4 v[28:31], v0, s[20:23], 0 offen
	.loc	1 115 1                         ; 09-persistent-matmul.py:115:1
	s_endpgm
.Ltmp15:
.Lfunc_end0:
	.size	matmul_kernel, .Lfunc_end0-matmul_kernel
	.cfi_endproc
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel matmul_kernel
		.amdhsa_group_segment_fixed_size 66528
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
		.amdhsa_next_free_vgpr 169
		.amdhsa_next_free_sgpr 96
		.amdhsa_accum_offset 136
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
	.set .Lmatmul_kernel.num_vgpr, 136
	.set .Lmatmul_kernel.num_agpr, 0
	.set .Lmatmul_kernel.numbered_sgpr, 30
	.set .Lmatmul_kernel.num_named_barrier, 0
	.set .Lmatmul_kernel.private_seg_size, 0
	.set .Lmatmul_kernel.uses_vcc, 1
	.set .Lmatmul_kernel.uses_flat_scratch, 0
	.set .Lmatmul_kernel.has_dyn_sized_stack, 0
	.set .Lmatmul_kernel.has_recursion, 0
	.set .Lmatmul_kernel.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 3352
; TotalNumSgprs: 36
; NumVgprs: 136
; NumAgprs: 0
; TotalNumVgprs: 136
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 66528 bytes/workgroup (compile time only)
; SGPRBlocks: 12
; VGPRBlocks: 21
; NumSGPRsForWavesPerEU: 102
; NumVGPRsForWavesPerEU: 169
; AccumOffset: 136
; Occupancy: 2
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 16
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 33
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
	.byte	127                             ; DW_AT_call_line
	.byte	17                              ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x55:0xc DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges0                 ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	126                             ; DW_AT_call_line
	.byte	17                              ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x61:0xc DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges1                 ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	151                             ; DW_AT_call_line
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
	.quad	0
	.quad	0
.Ldebug_ranges1:
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp12-.Lfunc_begin0
	.quad	.Ltmp13-.Lfunc_begin0
	.quad	.Ltmp14-.Lfunc_begin0
	.quad	0
	.quad	0
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"triton"                        ; string offset=0 ; triton
.Linfo_string1:
	.asciz	"09-persistent-matmul.py"       ; string offset=7 ; 09-persistent-matmul.py
.Linfo_string2:
	.asciz	"/home/plotfi/TRITON_AMD/triton/python/tutorials" ; string offset=31 ; /home/plotfi/TRITON_AMD/triton/python/tutorials
.Linfo_string3:
	.asciz	"matmul_kernel"                 ; string offset=79 ; matmul_kernel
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
    .group_segment_fixed_size: 66528
    .kernarg_segment_align: 8
    .kernarg_segment_size: 64
    .max_flat_workgroup_size: 256
    .name:           matmul_kernel
    .private_segment_fixed_size: 0
    .sgpr_count:     36
    .sgpr_spill_count: 0
    .symbol:         matmul_kernel.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     136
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
