	.amdgcn_target "amdgpu9.50-amd-amdhsa-unknown-gfx950"
	.amdhsa_code_object_version 5
	.text
	.globl	_layer_norm_fwd_fused           ; -- Begin function _layer_norm_fwd_fused
	.p2align	8
	.type	_layer_norm_fwd_fused,@function
_layer_norm_fwd_fused:                  ; @_layer_norm_fwd_fused
.Lfunc_begin0:
	.cfi_sections .debug_frame
	.cfi_startproc
; %bb.15:
	.file	1 "/home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23/benches" "layernorm.py"
	.loc	1 12 0 prologue_end             ; layernorm.py:12:0
	s_load_dwordx2 s[2:3], s[0:1], 0x0
	s_load_dwordx8 s[4:11], s[0:1], 0x8
	s_load_dwordx4 s[12:15], s[0:1], 0x28
	s_waitcnt lgkmcnt(0)
	s_branch .LBB0_0
	.loc	1 0 0 is_stmt 0                 ; :0:0
.Ltmp0:
	.p2align	8
; %bb.16:
.LBB0_0:
	.cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02 ; CFA is 0 in private_wave aspace
	.cfi_undefined 16
	s_mov_b64 s[24:25], s[2:3]
	s_cmp_eq_u32 s15, 0x2000
	s_cbranch_scc1 .Lfull_width
.Ltmp1:
	.loc	1 32 5 is_stmt 1                ; layernorm.py:32:5
	v_readfirstlane_b32 s2, v0
	s_mov_b64 s[20:21], s[6:7]
	s_lshr_b32 s6, s2, 6
	.loc	1 19 22                         ; layernorm.py:19:22
	v_and_b32_e32 v21, 63, v0
	s_lshl_b32 s18, s6, 9
	v_lshlrev_b32_e32 v22, 3, v21
	.loc	1 18 5                          ; layernorm.py:18:5
	s_cmp_gt_i32 s15, 0
	.loc	1 14 10                         ; layernorm.py:14:10
	s_mul_i32 s7, s14, s16
	.loc	1 18 5                          ; layernorm.py:18:5
	s_mov_b32 s14, 0
	s_cselect_b64 s[2:3], -1, 0
	s_cmp_lt_i32 s15, 1
.Ltmp2:
	.file	2 "/home/plotfi/TRITON_AMD/triton/python/triton/language" "standard.py"
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:22:12 ]
	v_mov_b32_e32 v2, 0
	v_add_u32_e32 v20, s18, v22
.Ltmp3:
	.loc	1 18 5                          ; layernorm.py:18:5
	s_cbranch_scc1 .LBB0_4
; %bb.1:                                ; %.lr.ph
	s_add_i32 s17, s7, s18
	v_add_lshl_u32 v1, s17, v22, 1
	s_mov_b32 s31, 0x27000
	s_mov_b32 s30, 0x7ffffffe
	s_and_b32 s29, s25, 0xffff
	v_add_u32_e32 v3, 0x2000, v1
	.loc	1 19 16                         ; layernorm.py:19:16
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
	v_bfrev_b32_e32 v23, 1
	s_mov_b32 s28, s24
.LBB0_2:                                ; =>This Inner Loop Header: Depth=1
	.loc	1 19 16                         ; layernorm.py:19:16
	v_add_u32_e32 v24, s14, v20
	.loc	1 20 36                         ; layernorm.py:20:36
	v_add_u32_e32 v28, 0x1000, v24
	v_cmp_gt_i32_e32 vcc, s15, v24
	.loc	1 18 5                          ; layernorm.py:18:5
	s_addk_i32 s14, 0x2000
	s_cmp_lt_i32 s14, s15
	.loc	1 20 13                         ; layernorm.py:20:13
	v_cndmask_b32_e32 v24, v23, v1, vcc
	.loc	1 20 36 is_stmt 0               ; layernorm.py:20:36
	v_cmp_gt_i32_e32 vcc, s15, v28
	.loc	1 20 13                         ; layernorm.py:20:13
	buffer_load_dwordx4 v[24:27], v24, s[28:31], 0 offen
	.loc	1 18 5 is_stmt 1                ; layernorm.py:18:5
	v_add_u32_e32 v1, 0x4000, v1
	.loc	1 20 13                         ; layernorm.py:20:13
	v_cndmask_b32_e32 v28, v23, v3, vcc
	buffer_load_dwordx4 v[28:31], v28, s[28:31], 0 offen
	.loc	1 18 5                          ; layernorm.py:18:5
	v_add_u32_e32 v3, 0x4000, v3
	.loc	1 20 13                         ; layernorm.py:20:13
	s_waitcnt vmcnt(1)
	v_cvt_f32_f16_e32 v32, v24
	v_cvt_f32_f16_sdwa v33, v24 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v24, v25
	v_cvt_f32_f16_sdwa v25, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v34, v26
	v_cvt_f32_f16_sdwa v35, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v26, v27
	v_cvt_f32_f16_sdwa v27, v27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	.loc	1 21 9                          ; layernorm.py:21:9
	v_pk_add_f32 v[18:19], v[18:19], v[32:33]
	v_pk_add_f32 v[16:17], v[16:17], v[24:25]
	v_pk_add_f32 v[14:15], v[14:15], v[34:35]
	v_pk_add_f32 v[12:13], v[12:13], v[26:27]
	.loc	1 20 13                         ; layernorm.py:20:13
	s_waitcnt vmcnt(0)
	v_cvt_f32_f16_e32 v36, v28
	v_cvt_f32_f16_sdwa v37, v28 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v28, v29
	v_cvt_f32_f16_sdwa v29, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v38, v30
	v_cvt_f32_f16_sdwa v39, v30 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v30, v31
	v_cvt_f32_f16_sdwa v31, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	.loc	1 21 9                          ; layernorm.py:21:9
	v_pk_add_f32 v[10:11], v[10:11], v[36:37]
	v_pk_add_f32 v[8:9], v[8:9], v[28:29]
	v_pk_add_f32 v[6:7], v[6:7], v[38:39]
	v_pk_add_f32 v[4:5], v[4:5], v[30:31]
	.loc	1 18 5                          ; layernorm.py:18:5
	s_cbranch_scc1 .LBB0_2
; %bb.3:                                ; %._crit_edge.loopexit
.Ltmp4:
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:22:12 ]
	v_pk_add_f32 v[16:17], v[18:19], v[16:17]
	v_pk_add_f32 v[12:13], v[14:15], v[12:13]
	v_pk_add_f32 v[8:9], v[10:11], v[8:9]
	v_pk_add_f32 v[4:5], v[6:7], v[4:5]
	v_pk_add_f32 v[6:7], v[16:17], v[12:13]
	v_pk_add_f32 v[4:5], v[8:9], v[4:5]
	v_pk_add_f32 v[4:5], v[6:7], v[4:5]
	s_branch .LBB0_5
.Ltmp5:
.LBB0_4:
	.loc	1 0 0 is_stmt 0                 ; layernorm.py:0
	v_mov_b32_e32 v4, 0
	v_mov_b32_e32 v5, 0
.LBB0_5:                                ; %._crit_edge
.Ltmp6:
	.loc	2 331 12 is_stmt 1              ; standard.py:331:12 @[ standard.py:358:12 @[ layernorm.py:22:12 ] ]
	v_add_f32_e32 v1, v4, v5
.Ltmp7:
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:22:12 ]
	s_lshl_b32 s17, s6, 2
	v_lshlrev_b32_e32 v0, 2, v0
.Ltmp8:
	.loc	2 331 12                        ; standard.py:331:12 @[ standard.py:358:12 @[ layernorm.py:22:12 ] ]
	v_add_f32_dpp v1, v1, v1 row_shr:8 row_mask:0xf bank_mask:0xf bound_ctrl:1
.Ltmp9:
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:22:12 ]
	v_and_b32_e32 v19, 28, v0
.Ltmp10:
	.loc	1 22 12                         ; layernorm.py:22:12
	v_cvt_f32_i32_e32 v18, s15
.Ltmp11:
	.loc	2 331 12                        ; standard.py:331:12 @[ standard.py:358:12 @[ layernorm.py:22:12 ] ]
	v_add_f32_dpp v1, v1, v1 row_shr:4 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_shr:2 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_shr:1 row_mask:0xf bank_mask:0xf bound_ctrl:1
.Ltmp12:
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:22:12 ]
	v_mov_b32_e32 v3, v1
	s_nop 1
	v_mov_b32_dpp v3, v3 row_bcast:15 row_mask:0xa bank_mask:0xf bound_ctrl:1
.Ltmp13:
	.loc	2 331 12                        ; standard.py:331:12 @[ standard.py:358:12 @[ layernorm.py:22:12 ] ]
	v_add_f32_e32 v1, v1, v3
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_bcast:31 row_mask:0xf bank_mask:0xf bound_ctrl:1
.Ltmp14:
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:22:12 ]
	s_nop 0
	v_readlane_b32 s14, v1, 63
	v_mov_b32_e32 v1, s17
	s_nop 0
	v_mov_b32_e32 v3, s14
	ds_write_b32 v1, v3
	s_waitcnt lgkmcnt(0)
	s_barrier
	ds_read_b32 v0, v19
	s_load_dword s14, s[0:1], 0x38
.Ltmp15:
	.loc	1 24 5                          ; layernorm.py:24:5
	s_and_b64 s[0:1], s[2:3], exec
.Ltmp16:
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:22:12 ]
	s_waitcnt lgkmcnt(0)
	v_mov_b32_dpp v1, v0 row_half_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
.Ltmp17:
	.loc	2 331 12                        ; standard.py:331:12 @[ standard.py:358:12 @[ layernorm.py:22:12 ] ]
	s_nop 1
	v_add_f32_dpp v0, v1, v0 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v0, v0, v0 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v0, v0, v0 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1
.Ltmp18:
	.loc	1 22 12                         ; layernorm.py:22:12
	v_div_scale_f32 v1, s[22:23], v18, v18, v0
	v_rcp_f32_e32 v3, v1
	s_nop 0
	v_fma_f32 v4, -v1, v3, 1.0
	v_fmac_f32_e32 v3, v4, v3
	v_div_scale_f32 v4, vcc, v0, v18, v0
	v_mul_f32_e32 v5, v4, v3
	v_fma_f32 v6, -v1, v5, v4
	v_fmac_f32_e32 v5, v6, v3
	v_fma_f32 v1, -v1, v5, v4
	v_div_fmas_f32 v1, v1, v3, v5
	v_div_fixup_f32 v0, v1, v18, v0
	v_mov_b32_e32 v3, 0
	.loc	1 24 5                          ; layernorm.py:24:5
	s_cbranch_scc0 .LBB0_9
; %bb.6:                                ; %.lr.ph12
	s_add_i32 s0, s7, s18
	v_add_lshl_u32 v22, s0, v22, 1
	s_mov_b32 s31, 0x27000
	s_mov_b32 s30, 0x7ffffffe
	s_and_b32 s29, s25, 0xffff
	.loc	1 24 5                          ; layernorm.py:24:5
	v_add_u32_e32 v23, 0x2000, v22
	s_mov_b32 s18, 0
	.loc	1 25 16                         ; layernorm.py:25:16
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
	v_bfrev_b32_e32 v24, 1
	s_mov_b32 s28, s24
.LBB0_7:                                ; =>This Inner Loop Header: Depth=1
	.loc	1 25 16                         ; layernorm.py:25:16
	v_add_u32_e32 v25, s18, v20
	.loc	1 26 36                         ; layernorm.py:26:36
	v_add_u32_e32 v30, 0x1000, v25
	v_cmp_gt_i32_e32 vcc, s15, v25
	v_cmp_gt_i32_e64 s[0:1], s15, v30
	.loc	1 24 5                          ; layernorm.py:24:5
	s_addk_i32 s18, 0x2000
	.loc	1 26 13                         ; layernorm.py:26:13
	v_cndmask_b32_e32 v25, v24, v22, vcc
	buffer_load_dwordx4 v[26:29], v25, s[28:31], 0 offen
	v_cndmask_b32_e64 v25, v24, v23, s[0:1]
	buffer_load_dwordx4 v[30:33], v25, s[28:31], 0 offen
	.loc	1 24 5                          ; layernorm.py:24:5
	v_add_u32_e32 v22, 0x4000, v22
	s_cmp_lt_i32 s18, s15
	v_add_u32_e32 v23, 0x4000, v23
	.loc	1 26 13                         ; layernorm.py:26:13
	s_waitcnt vmcnt(1)
	v_cvt_f32_f16_e32 v34, v26
	v_cvt_f32_f16_sdwa v35, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v26, v27
	v_cvt_f32_f16_sdwa v27, v27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v36, v28
	v_cvt_f32_f16_sdwa v37, v28 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v28, v29
	v_cvt_f32_f16_sdwa v29, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	.loc	1 27 32                         ; layernorm.py:27:32
	v_pk_add_f32 v[34:35], v[34:35], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[26:27], v[26:27], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[36:37], v[36:37], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[28:29], v[28:29], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	.loc	1 27 13 is_stmt 0               ; layernorm.py:27:13
	v_cndmask_b32_e32 v35, 0, v35, vcc
	v_cndmask_b32_e32 v34, 0, v34, vcc
	v_cndmask_b32_e32 v27, 0, v27, vcc
	v_cndmask_b32_e32 v26, 0, v26, vcc
	v_cndmask_b32_e32 v37, 0, v37, vcc
	v_cndmask_b32_e32 v36, 0, v36, vcc
	v_cndmask_b32_e32 v29, 0, v29, vcc
	v_cndmask_b32_e32 v28, 0, v28, vcc
	.loc	1 28 17 is_stmt 1               ; layernorm.py:28:17
	v_pk_mul_f32 v[34:35], v[34:35], v[34:35]
	v_pk_mul_f32 v[26:27], v[26:27], v[26:27]
	v_pk_mul_f32 v[36:37], v[36:37], v[36:37]
	v_pk_mul_f32 v[28:29], v[28:29], v[28:29]
	.loc	1 28 9 is_stmt 0                ; layernorm.py:28:9
	v_pk_add_f32 v[16:17], v[16:17], v[34:35]
	v_pk_add_f32 v[14:15], v[14:15], v[26:27]
	v_pk_add_f32 v[12:13], v[12:13], v[36:37]
	v_pk_add_f32 v[10:11], v[10:11], v[28:29]
	.loc	1 26 13 is_stmt 1               ; layernorm.py:26:13
	s_waitcnt vmcnt(0)
	v_cvt_f32_f16_e32 v38, v30
	v_cvt_f32_f16_sdwa v39, v30 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v30, v31
	v_cvt_f32_f16_sdwa v31, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v40, v32
	v_cvt_f32_f16_sdwa v41, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v32, v33
	v_cvt_f32_f16_sdwa v33, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	.loc	1 27 32                         ; layernorm.py:27:32
	v_pk_add_f32 v[38:39], v[38:39], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[30:31], v[30:31], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[40:41], v[40:41], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[32:33], v[32:33], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	.loc	1 27 13 is_stmt 0               ; layernorm.py:27:13
	v_cndmask_b32_e64 v39, 0, v39, s[0:1]
	v_cndmask_b32_e64 v38, 0, v38, s[0:1]
	v_cndmask_b32_e64 v31, 0, v31, s[0:1]
	v_cndmask_b32_e64 v30, 0, v30, s[0:1]
	v_cndmask_b32_e64 v41, 0, v41, s[0:1]
	v_cndmask_b32_e64 v40, 0, v40, s[0:1]
	v_cndmask_b32_e64 v33, 0, v33, s[0:1]
	v_cndmask_b32_e64 v32, 0, v32, s[0:1]
	.loc	1 28 17 is_stmt 1               ; layernorm.py:28:17
	v_pk_mul_f32 v[38:39], v[38:39], v[38:39]
	v_pk_mul_f32 v[30:31], v[30:31], v[30:31]
	v_pk_mul_f32 v[40:41], v[40:41], v[40:41]
	v_pk_mul_f32 v[32:33], v[32:33], v[32:33]
	.loc	1 28 9 is_stmt 0                ; layernorm.py:28:9
	v_pk_add_f32 v[8:9], v[8:9], v[38:39]
	v_pk_add_f32 v[6:7], v[6:7], v[30:31]
	v_pk_add_f32 v[4:5], v[4:5], v[40:41]
	v_pk_add_f32 v[2:3], v[2:3], v[32:33]
	.loc	1 24 5 is_stmt 1                ; layernorm.py:24:5
	s_cbranch_scc1 .LBB0_7
; %bb.8:                                ; %._crit_edge13.loopexit
.Ltmp19:
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:29:11 ]
	v_pk_add_f32 v[14:15], v[16:17], v[14:15]
	v_pk_add_f32 v[10:11], v[12:13], v[10:11]
	v_pk_add_f32 v[6:7], v[8:9], v[6:7]
	v_pk_add_f32 v[2:3], v[4:5], v[2:3]
	v_pk_add_f32 v[4:5], v[14:15], v[10:11]
	v_pk_add_f32 v[2:3], v[6:7], v[2:3]
	v_pk_add_f32 v[2:3], v[4:5], v[2:3]
.LBB0_9:                                ; %._crit_edge13
.Ltmp20:
	.loc	2 331 12                        ; standard.py:331:12 @[ standard.py:358:12 @[ layernorm.py:29:11 ] ]
	v_add_f32_e32 v1, v2, v3
.Ltmp21:
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:29:11 ]
	s_barrier
.Ltmp22:
	.loc	2 331 12                        ; standard.py:331:12 @[ standard.py:358:12 @[ layernorm.py:29:11 ] ]
	s_nop 0
	v_add_f32_dpp v1, v1, v1 row_shr:8 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_shr:4 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_shr:2 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_shr:1 row_mask:0xf bank_mask:0xf bound_ctrl:1
.Ltmp23:
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:29:11 ]
	v_mov_b32_e32 v2, v1
	s_nop 1
	v_mov_b32_dpp v2, v2 row_bcast:15 row_mask:0xa bank_mask:0xf bound_ctrl:1
.Ltmp24:
	.loc	2 331 12                        ; standard.py:331:12 @[ standard.py:358:12 @[ layernorm.py:29:11 ] ]
	v_add_f32_e32 v1, v1, v2
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_bcast:31 row_mask:0xf bank_mask:0xf bound_ctrl:1
.Ltmp25:
	.loc	2 358 12                        ; standard.py:358:12 @[ layernorm.py:29:11 ]
	s_nop 0
	v_readlane_b32 s0, v1, 63
	v_mov_b32_e32 v1, s17
	s_nop 0
	v_mov_b32_e32 v2, s0
	ds_write_b32 v1, v2
	s_waitcnt lgkmcnt(0)
	s_barrier
	ds_read_b32 v1, v19
	s_waitcnt lgkmcnt(0)
	s_nop 0
	v_mov_b32_dpp v2, v1 row_half_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
.Ltmp26:
	.loc	2 331 12                        ; standard.py:331:12 @[ standard.py:358:12 @[ layernorm.py:29:11 ] ]
	s_nop 1
	v_add_f32_dpp v1, v2, v1 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1
.Ltmp27:
	.loc	1 29 11                         ; layernorm.py:29:11
	v_div_scale_f32 v2, s[0:1], v18, v18, v1
	v_rcp_f32_e32 v3, v2
	s_nop 0
	v_fma_f32 v4, -v2, v3, 1.0
	v_fmac_f32_e32 v3, v4, v3
	v_div_scale_f32 v4, vcc, v1, v18, v1
	v_mul_f32_e32 v5, v4, v3
	v_fma_f32 v6, -v2, v5, v4
	v_fmac_f32_e32 v5, v6, v3
	v_fma_f32 v2, -v2, v5, v4
	v_div_fmas_f32 v2, v2, v3, v5
	v_div_fixup_f32 v1, v2, v18, v1
	.loc	1 30 24                         ; layernorm.py:30:24
	v_add_f32_e32 v1, s14, v1
	.loc	1 30 16 is_stmt 0               ; layernorm.py:30:16
	v_sqrt_f32_e32 v1, v1
	.loc	1 31 5 is_stmt 1                ; layernorm.py:31:5
	v_or_b32_e32 v4, s6, v21
	.loc	1 30 12                         ; layernorm.py:30:12
	v_div_scale_f32 v2, s[0:1], v1, v1, 1.0
	v_rcp_f32_e32 v3, v2
	v_div_scale_f32 v5, vcc, 1.0, v1, 1.0
	v_fma_f32 v6, -v2, v3, 1.0
	v_fmac_f32_e32 v3, v6, v3
	v_mul_f32_e32 v6, v5, v3
	v_fma_f32 v7, -v2, v6, v5
	v_fmac_f32_e32 v6, v7, v3
	v_fma_f32 v2, -v2, v6, v5
	v_div_fmas_f32 v2, v2, v3, v6
	v_div_fixup_f32 v2, v2, v1, 1.0
	.loc	1 31 5                          ; layernorm.py:31:5
	v_cmp_eq_u32_e32 vcc, 0, v4
	s_and_saveexec_b64 s[0:1], vcc
	s_cbranch_execz .LBB0_11
; %bb.10:
	.loc	1 0 5 is_stmt 0                 ; layernorm.py:0:5
	s_ashr_i32 s17, s16, 31
	s_lshl_b64 s[16:17], s[16:17], 2
	s_add_u32 s12, s12, s16
	s_addc_u32 s13, s13, s17
	s_add_u32 s10, s10, s16
	v_mov_b32_e32 v1, 0
	s_addc_u32 s11, s11, s17
	.loc	1 31 5                          ; layernorm.py:31:5
	global_store_dword v1, v0, s[10:11]
	.loc	1 32 5 is_stmt 1                ; layernorm.py:32:5
	global_store_dword v1, v2, s[12:13]
.LBB0_11:                               ; %.critedge
	.loc	1 0 5 is_stmt 0                 ; layernorm.py:0:5
	s_or_b64 exec, exec, s[0:1]
	.loc	1 33 5 is_stmt 1                ; layernorm.py:33:5
	s_and_b64 s[0:1], s[2:3], exec
	s_cbranch_scc0 .LBB0_14
; %bb.12:                               ; %.lr.ph19
	.loc	1 0 5 is_stmt 0                 ; layernorm.py:0:5
	s_mov_b32 s27, 0x27000
	s_mov_b32 s26, 0x7ffffffe
	.loc	1 33 5                          ; layernorm.py:33:5
	v_lshlrev_b32_e32 v4, 4, v21
	s_and_b32 s21, s21, 0xffff
	s_and_b32 s9, s9, 0xffff
	s_and_b32 s25, s25, 0xffff
	s_and_b32 s5, s5, 0xffff
	s_lshl_b32 s2, s7, 1
	v_lshl_or_b32 v4, s6, 10, v4
	s_mov_b32 s3, 0
	v_bfrev_b32_e32 v5, 1
	s_mov_b64 s[22:23], s[26:27]
	s_mov_b64 s[10:11], s[26:27]
	s_mov_b64 s[6:7], s[26:27]
.LBB0_13:                               ; =>This Inner Loop Header: Depth=1
	.loc	1 34 16                         ; layernorm.py:34:16
	v_add_u32_e32 v6, s3, v20
	.loc	1 38 13                         ; layernorm.py:38:13
	v_add_u32_e32 v15, s2, v4
	.loc	1 35 16                         ; layernorm.py:35:16
	v_add_u32_e32 v16, 0x1000, v6
	.loc	1 38 13                         ; layernorm.py:38:13
	v_add_u32_e32 v18, 0x2000, v15
	.loc	1 35 16                         ; layernorm.py:35:16
	v_cmp_gt_i32_e64 s[0:1], s15, v16
	v_cmp_gt_i32_e32 vcc, s15, v6
	.loc	1 36 13                         ; layernorm.py:36:13
	v_add_u32_e32 v14, 0x2000, v4
	.loc	1 38 13                         ; layernorm.py:38:13
	v_cndmask_b32_e64 v34, v5, v18, s[0:1]
	.loc	1 36 13                         ; layernorm.py:36:13
	v_cndmask_b32_e32 v17, v5, v4, vcc
	.loc	1 38 13                         ; layernorm.py:38:13
	v_cndmask_b32_e32 v21, v5, v15, vcc
	buffer_load_dwordx4 v[30:33], v34, s[24:27], 0 offen
	.loc	1 36 13                         ; layernorm.py:36:13
	buffer_load_dwordx4 v[6:9], v17, s[20:23], 0 offen
	.loc	1 37 13                         ; layernorm.py:37:13
	buffer_load_dwordx4 v[10:13], v17, s[8:11], 0 offen
	.loc	1 36 13                         ; layernorm.py:36:13
	v_cndmask_b32_e64 v19, v5, v14, s[0:1]
	.loc	1 38 13                         ; layernorm.py:38:13
	buffer_load_dwordx4 v[14:17], v21, s[24:27], 0 offen
	.loc	1 36 13                         ; layernorm.py:36:13
	buffer_load_dwordx4 v[22:25], v19, s[20:23], 0 offen
	.loc	1 37 13                         ; layernorm.py:37:13
	buffer_load_dwordx4 v[26:29], v19, s[8:11], 0 offen
	.loc	1 33 5                          ; layernorm.py:33:5
	s_addk_i32 s3, 0x2000
	v_add_u32_e32 v4, 0x4000, v4
	s_cmp_lt_i32 s3, s15
; Unpack the lower weights while other loads retire.
	s_waitcnt vmcnt(4)
	v_cvt_f32_f16_e32 v36, v6
	v_cvt_f32_f16_sdwa v37, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v6, v7
	v_cvt_f32_f16_sdwa v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v38, v8
	v_cvt_f32_f16_sdwa v39, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v8, v9
	v_cvt_f32_f16_sdwa v9, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
; Complete the lower half before reusing its FP32 temporaries.
	s_waitcnt vmcnt(2)
	v_cvt_f32_f16_e32 v40, v14
	v_cvt_f32_f16_sdwa v41, v14 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v14, v15
	v_cvt_f32_f16_sdwa v15, v15 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v42, v16
	v_cvt_f32_f16_sdwa v43, v16 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v16, v17
	v_cvt_f32_f16_sdwa v17, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v44, v10
	v_cvt_f32_f16_sdwa v45, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v10, v11
	v_cvt_f32_f16_sdwa v11, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v46, v12
	v_cvt_f32_f16_sdwa v47, v12 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v12, v13
	v_cvt_f32_f16_sdwa v13, v13 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_pk_add_f32 v[40:41], v[40:41], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[14:15], v[14:15], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[42:43], v[42:43], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[16:17], v[16:17], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_mul_f32 v[40:41], v[2:3], v[40:41] op_sel_hi:[0,1]
	v_pk_mul_f32 v[14:15], v[2:3], v[14:15] op_sel_hi:[0,1]
	v_pk_mul_f32 v[42:43], v[2:3], v[42:43] op_sel_hi:[0,1]
	v_pk_mul_f32 v[16:17], v[2:3], v[16:17] op_sel_hi:[0,1]
	v_pk_mul_f32 v[40:41], v[40:41], v[36:37]
	v_pk_mul_f32 v[14:15], v[14:15], v[6:7]
	v_pk_mul_f32 v[42:43], v[42:43], v[38:39]
	v_pk_mul_f32 v[16:17], v[16:17], v[8:9]
	v_pk_add_f32 v[40:41], v[40:41], v[44:45]
	v_pk_add_f32 v[14:15], v[14:15], v[10:11]
	v_pk_add_f32 v[42:43], v[42:43], v[46:47]
	v_pk_add_f32 v[16:17], v[16:17], v[12:13]
	v_cvt_pk_f16_f32 v6, v40, v41
	v_cvt_pk_f16_f32 v7, v14, v15
	v_cvt_pk_f16_f32 v8, v42, v43
	v_cvt_pk_f16_f32 v9, v16, v17
; Normalize the upper input while the upper bias load retires.
	s_waitcnt vmcnt(1)
	v_cvt_f32_f16_e32 v40, v30
	v_cvt_f32_f16_sdwa v41, v30 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v30, v31
	v_cvt_f32_f16_sdwa v31, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v42, v32
	v_cvt_f32_f16_sdwa v43, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v32, v33
	v_cvt_f32_f16_sdwa v33, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v36, v22
	v_cvt_f32_f16_sdwa v37, v22 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v22, v23
	v_cvt_f32_f16_sdwa v23, v23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v38, v24
	v_cvt_f32_f16_sdwa v39, v24 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v24, v25
	v_cvt_f32_f16_sdwa v25, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_pk_add_f32 v[40:41], v[40:41], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[30:31], v[30:31], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[42:43], v[42:43], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[32:33], v[32:33], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_mul_f32 v[40:41], v[2:3], v[40:41] op_sel_hi:[0,1]
	v_pk_mul_f32 v[30:31], v[2:3], v[30:31] op_sel_hi:[0,1]
	v_pk_mul_f32 v[42:43], v[2:3], v[42:43] op_sel_hi:[0,1]
	v_pk_mul_f32 v[32:33], v[2:3], v[32:33] op_sel_hi:[0,1]
; Pack the upper half and issue the pair of stores.
	s_waitcnt vmcnt(0)
	v_cvt_f32_f16_e32 v44, v26
	v_cvt_f32_f16_sdwa v45, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v26, v27
	v_cvt_f32_f16_sdwa v27, v27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v46, v28
	v_cvt_f32_f16_sdwa v47, v28 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v28, v29
	v_cvt_f32_f16_sdwa v29, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_pk_mul_f32 v[40:41], v[40:41], v[36:37]
	v_pk_mul_f32 v[30:31], v[30:31], v[22:23]
	v_pk_mul_f32 v[42:43], v[42:43], v[38:39]
	v_pk_mul_f32 v[32:33], v[32:33], v[24:25]
	v_pk_add_f32 v[40:41], v[40:41], v[44:45]
	v_pk_add_f32 v[30:31], v[30:31], v[26:27]
	v_pk_add_f32 v[42:43], v[42:43], v[46:47]
	v_pk_add_f32 v[32:33], v[32:33], v[28:29]
	v_cvt_pk_f16_f32 v10, v40, v41
	v_cvt_pk_f16_f32 v11, v30, v31
	v_cvt_pk_f16_f32 v12, v42, v43
	v_cvt_pk_f16_f32 v13, v32, v33
	buffer_store_dwordx4 v[6:9], v21, s[4:7], 0 offen
	buffer_store_dwordx4 v[10:13], v34, s[4:7], 0 offen
	s_cbranch_scc1 .LBB0_13
.LBB0_14:                               ; %._crit_edge20
	.loc	1 12 1                          ; layernorm.py:12:1
	s_endpgm
	.p2align 6
.Lfull_width:
; N == 8192: all lane masks are true and each pass has one iteration.
	.loc 1 19 16
	v_readfirstlane_b32 s2, v0
	s_mov_b64 s[20:21], s[6:7]
	s_lshr_b32 s6, s2, 6
	s_mul_i32 s7, s14, s16
	v_and_b32_e32 v21, 63, v0
	s_lshl_b32 s18, s6, 9
	s_mov_b32 s26, 0x7ffffffe
	v_lshlrev_b32_e32 v22, 3, v21
	s_add_i32 s17, s7, s18
	s_and_b32 s25, s25, 0xffff
	s_mov_b32 s27, 0x27000
	v_add_lshl_u32 v22, s17, v22, 1
	v_add_u32_e32 v34, 0x2000, v22
	buffer_load_dwordx4 v[24:27], v22, s[24:27], 0 offen
	buffer_load_dwordx4 v[28:31], v34, s[24:27], 0 offen
; Start the variance reads while the mean reads are pending. The intervening
; workgroup fences in input.ll cover only LDS.
	buffer_load_dwordx4 v[36:39], v22, s[24:27], 0 offen
	buffer_load_dwordx4 v[40:43], v34, s[24:27], 0 offen
	s_load_dword s14, s[0:1], 0x38
	s_mov_b32 s19, 0x297
	v_lshlrev_b32_e32 v20, 4, v21
	v_lshl_or_b32 v20, s6, 10, v20
	s_waitcnt vmcnt(3)
	v_cvt_f32_f16_e32 v18, v24
	v_cvt_f32_f16_sdwa v19, v24 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v16, v25
	v_cvt_f32_f16_sdwa v17, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v14, v26
	v_cvt_f32_f16_sdwa v15, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v12, v27
	v_cvt_f32_f16_sdwa v13, v27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_pk_add_f32 v[18:19], 0, v[18:19] op_sel_hi:[0,1]
	v_pk_add_f32 v[16:17], 0, v[16:17] op_sel_hi:[0,1]
	v_pk_add_f32 v[14:15], 0, v[14:15] op_sel_hi:[0,1]
	v_pk_add_f32 v[12:13], 0, v[12:13] op_sel_hi:[0,1]
	s_waitcnt vmcnt(2)
	v_cvt_f32_f16_e32 v10, v28
	v_cvt_f32_f16_sdwa v11, v28 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v8, v29
	v_cvt_f32_f16_sdwa v9, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v6, v30
	v_cvt_f32_f16_sdwa v7, v30 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v4, v31
	v_cvt_f32_f16_sdwa v5, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_pk_add_f32 v[10:11], 0, v[10:11] op_sel_hi:[0,1]
	v_pk_add_f32 v[8:9], 0, v[8:9] op_sel_hi:[0,1]
	v_pk_add_f32 v[6:7], 0, v[6:7] op_sel_hi:[0,1]
	v_pk_add_f32 v[4:5], 0, v[4:5] op_sel_hi:[0,1]
	v_pk_add_f32 v[16:17], v[18:19], v[16:17]
	v_pk_add_f32 v[12:13], v[14:15], v[12:13]
	v_pk_add_f32 v[8:9], v[10:11], v[8:9]
	v_pk_add_f32 v[4:5], v[6:7], v[4:5]
	v_pk_add_f32 v[6:7], v[16:17], v[12:13]
	v_pk_add_f32 v[4:5], v[8:9], v[4:5]
	v_pk_add_f32 v[4:5], v[6:7], v[4:5]
	v_add_f32_e32 v1, v4, v5
	s_lshl_b32 s17, s6, 2
	v_lshlrev_b32_e32 v0, 2, v0
	v_add_f32_dpp v1, v1, v1 row_shr:8 row_mask:0xf bank_mask:0xf bound_ctrl:1
	v_and_b32_e32 v19, 28, v0
	v_cvt_f32_i32_e32 v18, s15
	v_add_f32_dpp v1, v1, v1 row_shr:4 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_shr:2 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_shr:1 row_mask:0xf bank_mask:0xf bound_ctrl:1
	v_mov_b32_e32 v3, v1
	s_nop 1
	v_mov_b32_dpp v3, v3 row_bcast:15 row_mask:0xa bank_mask:0xf bound_ctrl:1
	v_add_f32_e32 v1, v1, v3
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_bcast:31 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 0
	v_readlane_b32 s28, v1, 63
	v_mov_b32_e32 v1, s17
	s_nop 0
	v_mov_b32_e32 v3, s28
	ds_write_b32 v1, v3
	s_waitcnt lgkmcnt(0)
	s_barrier
	ds_read_b32 v0, v19
	s_waitcnt lgkmcnt(0)
	v_mov_b32_dpp v1, v0 row_half_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v0, v1, v0 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v0, v0, v0 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v0, v0, v0 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1
; Preserve the reference division for NaNs, infinities and subnormal numerators.
	v_cmp_class_f32_e64 vcc, v0, s19
	s_cbranch_vccnz .Lfull_mean_special
	v_mul_f32_e32 v0, 0x39000000, v0
.Lfull_mean_ready:
	s_waitcnt vmcnt(0)
	v_cvt_f32_f16_e32 v16, v36
	v_cvt_f32_f16_sdwa v17, v36 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v14, v37
	v_cvt_f32_f16_sdwa v15, v37 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v12, v38
	v_cvt_f32_f16_sdwa v13, v38 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v10, v39
	v_cvt_f32_f16_sdwa v11, v39 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_pk_add_f32 v[16:17], v[16:17], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[14:15], v[14:15], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[12:13], v[12:13], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[10:11], v[10:11], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_mul_f32 v[16:17], v[16:17], v[16:17]
	v_pk_mul_f32 v[14:15], v[14:15], v[14:15]
	v_pk_mul_f32 v[12:13], v[12:13], v[12:13]
	v_pk_mul_f32 v[10:11], v[10:11], v[10:11]
	v_pk_add_f32 v[16:17], 0, v[16:17] op_sel_hi:[0,1]
	v_pk_add_f32 v[14:15], 0, v[14:15] op_sel_hi:[0,1]
	v_pk_add_f32 v[12:13], 0, v[12:13] op_sel_hi:[0,1]
	v_pk_add_f32 v[10:11], 0, v[10:11] op_sel_hi:[0,1]
	v_cvt_f32_f16_e32 v8, v40
	v_cvt_f32_f16_sdwa v9, v40 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v6, v41
	v_cvt_f32_f16_sdwa v7, v41 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v4, v42
	v_cvt_f32_f16_sdwa v5, v42 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v2, v43
	v_cvt_f32_f16_sdwa v3, v43 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_pk_add_f32 v[8:9], v[8:9], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[6:7], v[6:7], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[4:5], v[4:5], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[2:3], v[2:3], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_mul_f32 v[8:9], v[8:9], v[8:9]
	v_pk_mul_f32 v[6:7], v[6:7], v[6:7]
	v_pk_mul_f32 v[4:5], v[4:5], v[4:5]
	v_pk_mul_f32 v[2:3], v[2:3], v[2:3]
	v_pk_add_f32 v[8:9], 0, v[8:9] op_sel_hi:[0,1]
	v_pk_add_f32 v[6:7], 0, v[6:7] op_sel_hi:[0,1]
	v_pk_add_f32 v[4:5], 0, v[4:5] op_sel_hi:[0,1]
	v_pk_add_f32 v[2:3], 0, v[2:3] op_sel_hi:[0,1]
	v_pk_add_f32 v[14:15], v[16:17], v[14:15]
	v_pk_add_f32 v[10:11], v[12:13], v[10:11]
	v_pk_add_f32 v[6:7], v[8:9], v[6:7]
	v_pk_add_f32 v[2:3], v[4:5], v[2:3]
	v_pk_add_f32 v[4:5], v[14:15], v[10:11]
	v_pk_add_f32 v[2:3], v[6:7], v[2:3]
	v_pk_add_f32 v[2:3], v[4:5], v[2:3]
	v_add_f32_e32 v1, v2, v3
	s_barrier
	s_nop 0
	v_add_f32_dpp v1, v1, v1 row_shr:8 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_shr:4 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_shr:2 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_shr:1 row_mask:0xf bank_mask:0xf bound_ctrl:1
	v_mov_b32_e32 v2, v1
	s_nop 1
	v_mov_b32_dpp v2, v2 row_bcast:15 row_mask:0xa bank_mask:0xf bound_ctrl:1
	v_add_f32_e32 v1, v1, v2
	s_nop 1
	v_add_f32_dpp v1, v1, v1 row_bcast:31 row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 0
	v_readlane_b32 s0, v1, 63
	v_mov_b32_e32 v1, s17
	s_nop 0
	v_mov_b32_e32 v2, s0
	ds_write_b32 v1, v2
	s_waitcnt lgkmcnt(0)
	s_barrier
	ds_read_b32 v1, v19
; Prepare the output descriptors while the variance LDS read completes.
	s_and_b32 s21, s21, 0xffff
	s_mov_b64 s[22:23], s[26:27]
	s_mov_b32 s28, s8
	s_and_b32 s29, s9, 0xffff
	s_mov_b64 s[30:31], s[26:27]
	s_and_b32 s5, s5, 0xffff
	v_add_u32_e32 v19, 0x2000, v20
	s_waitcnt lgkmcnt(0)
	s_nop 0
	v_mov_b32_dpp v2, v1 row_half_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v2, v1 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1
	s_nop 1
	v_add_f32_dpp v1, v1, v1 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1
; Preserve the reference division for NaNs, infinities and subnormal numerators.
	v_cmp_class_f32_e64 vcc, v1, s19
	s_cbranch_vccnz .Lfull_variance_special
	v_mul_f32_e32 v1, 0x39000000, v1
.Lfull_variance_ready:
	v_add_f32_e32 v1, s14, v1
	v_sqrt_f32_e32 v1, v1
	v_or_b32_e32 v4, s6, v21
	v_div_scale_f32 v2, s[0:1], v1, v1, 1.0
	v_rcp_f32_e32 v3, v2
	v_div_scale_f32 v5, vcc, 1.0, v1, 1.0
	v_fma_f32 v6, -v2, v3, 1.0
	v_fmac_f32_e32 v3, v6, v3
	v_mul_f32_e32 v6, v5, v3
	v_fma_f32 v7, -v2, v6, v5
	v_fmac_f32_e32 v6, v7, v3
	v_fma_f32 v2, -v2, v6, v5
	v_div_fmas_f32 v2, v2, v3, v6
	v_div_fixup_f32 v2, v2, v1, 1.0
	v_cmp_eq_u32_e32 vcc, 0, v4
	s_and_saveexec_b64 s[0:1], vcc
	s_cbranch_execz .Lfull_statistics_stored
	s_ashr_i32 s17, s16, 31
	s_lshl_b64 s[16:17], s[16:17], 2
	s_add_u32 s12, s12, s16
	s_addc_u32 s13, s13, s17
	s_add_u32 s10, s10, s16
	v_mov_b32_e32 v1, 0
	s_addc_u32 s11, s11, s17
	global_store_dword v1, v0, s[10:11]
	global_store_dword v1, v2, s[12:13]
.Lfull_statistics_stored:
	s_or_b64 exec, exec, s[0:1]
; Output loads must follow both statistic stores, including when pointers alias.
	s_mov_b64 s[6:7], s[26:27]
	v_mov_b32_e32 v21, v22
	buffer_load_dwordx4 v[30:33], v34, s[24:27], 0 offen
	buffer_load_dwordx4 v[6:9], v20, s[20:23], 0 offen
	buffer_load_dwordx4 v[10:13], v20, s[28:31], 0 offen
	buffer_load_dwordx4 v[14:17], v21, s[24:27], 0 offen
	buffer_load_dwordx4 v[22:25], v19, s[20:23], 0 offen
	buffer_load_dwordx4 v[26:29], v19, s[28:31], 0 offen
; Unpack the lower weights while other loads retire.
	s_waitcnt vmcnt(4)
	v_cvt_f32_f16_e32 v36, v6
	v_cvt_f32_f16_sdwa v37, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v6, v7
	v_cvt_f32_f16_sdwa v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v38, v8
	v_cvt_f32_f16_sdwa v39, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v8, v9
	v_cvt_f32_f16_sdwa v9, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
; Complete the lower half before reusing its FP32 temporaries.
	s_waitcnt vmcnt(2)
	v_cvt_f32_f16_e32 v40, v14
	v_cvt_f32_f16_sdwa v41, v14 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v14, v15
	v_cvt_f32_f16_sdwa v15, v15 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v42, v16
	v_cvt_f32_f16_sdwa v43, v16 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v16, v17
	v_cvt_f32_f16_sdwa v17, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v44, v10
	v_cvt_f32_f16_sdwa v45, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v10, v11
	v_cvt_f32_f16_sdwa v11, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v46, v12
	v_cvt_f32_f16_sdwa v47, v12 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v12, v13
	v_cvt_f32_f16_sdwa v13, v13 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_pk_add_f32 v[40:41], v[40:41], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[14:15], v[14:15], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[42:43], v[42:43], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[16:17], v[16:17], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_mul_f32 v[40:41], v[2:3], v[40:41] op_sel_hi:[0,1]
	v_pk_mul_f32 v[14:15], v[2:3], v[14:15] op_sel_hi:[0,1]
	v_pk_mul_f32 v[42:43], v[2:3], v[42:43] op_sel_hi:[0,1]
	v_pk_mul_f32 v[16:17], v[2:3], v[16:17] op_sel_hi:[0,1]
	v_pk_mul_f32 v[40:41], v[40:41], v[36:37]
	v_pk_mul_f32 v[14:15], v[14:15], v[6:7]
	v_pk_mul_f32 v[42:43], v[42:43], v[38:39]
	v_pk_mul_f32 v[16:17], v[16:17], v[8:9]
	v_pk_add_f32 v[40:41], v[40:41], v[44:45]
	v_pk_add_f32 v[14:15], v[14:15], v[10:11]
	v_pk_add_f32 v[42:43], v[42:43], v[46:47]
	v_pk_add_f32 v[16:17], v[16:17], v[12:13]
	v_cvt_pk_f16_f32 v6, v40, v41
	v_cvt_pk_f16_f32 v7, v14, v15
	v_cvt_pk_f16_f32 v8, v42, v43
	v_cvt_pk_f16_f32 v9, v16, v17
; Normalize the upper input while the upper bias load retires.
	s_waitcnt vmcnt(1)
	v_cvt_f32_f16_e32 v40, v30
	v_cvt_f32_f16_sdwa v41, v30 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v30, v31
	v_cvt_f32_f16_sdwa v31, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v42, v32
	v_cvt_f32_f16_sdwa v43, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v32, v33
	v_cvt_f32_f16_sdwa v33, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v36, v22
	v_cvt_f32_f16_sdwa v37, v22 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v22, v23
	v_cvt_f32_f16_sdwa v23, v23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v38, v24
	v_cvt_f32_f16_sdwa v39, v24 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v24, v25
	v_cvt_f32_f16_sdwa v25, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_pk_add_f32 v[40:41], v[40:41], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[30:31], v[30:31], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[42:43], v[42:43], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_add_f32 v[32:33], v[32:33], v[0:1] op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
	v_pk_mul_f32 v[40:41], v[2:3], v[40:41] op_sel_hi:[0,1]
	v_pk_mul_f32 v[30:31], v[2:3], v[30:31] op_sel_hi:[0,1]
	v_pk_mul_f32 v[42:43], v[2:3], v[42:43] op_sel_hi:[0,1]
	v_pk_mul_f32 v[32:33], v[2:3], v[32:33] op_sel_hi:[0,1]
; Pack the upper half and issue the pair of stores.
	s_waitcnt vmcnt(0)
	v_cvt_f32_f16_e32 v44, v26
	v_cvt_f32_f16_sdwa v45, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v26, v27
	v_cvt_f32_f16_sdwa v27, v27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v46, v28
	v_cvt_f32_f16_sdwa v47, v28 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_cvt_f32_f16_e32 v28, v29
	v_cvt_f32_f16_sdwa v29, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_pk_mul_f32 v[40:41], v[40:41], v[36:37]
	v_pk_mul_f32 v[30:31], v[30:31], v[22:23]
	v_pk_mul_f32 v[42:43], v[42:43], v[38:39]
	v_pk_mul_f32 v[32:33], v[32:33], v[24:25]
	v_pk_add_f32 v[40:41], v[40:41], v[44:45]
	v_pk_add_f32 v[30:31], v[30:31], v[26:27]
	v_pk_add_f32 v[42:43], v[42:43], v[46:47]
	v_pk_add_f32 v[32:33], v[32:33], v[28:29]
	v_cvt_pk_f16_f32 v10, v40, v41
	v_cvt_pk_f16_f32 v11, v30, v31
	v_cvt_pk_f16_f32 v12, v42, v43
	v_cvt_pk_f16_f32 v13, v32, v33
	buffer_store_dwordx4 v[6:9], v21, s[4:7], 0 offen
	buffer_store_dwordx4 v[10:13], v34, s[4:7], 0 offen
	s_endpgm
.Lfull_mean_special:
	v_div_scale_f32 v1, s[22:23], v18, v18, v0
	v_rcp_f32_e32 v3, v1
	s_nop 0
	v_fma_f32 v4, -v1, v3, 1.0
	v_fmac_f32_e32 v3, v4, v3
	v_div_scale_f32 v4, vcc, v0, v18, v0
	v_mul_f32_e32 v5, v4, v3
	v_fma_f32 v6, -v1, v5, v4
	v_fmac_f32_e32 v5, v6, v3
	v_fma_f32 v1, -v1, v5, v4
	v_div_fmas_f32 v1, v1, v3, v5
	v_div_fixup_f32 v0, v1, v18, v0
	s_branch .Lfull_mean_ready
.Lfull_variance_special:
	v_div_scale_f32 v2, s[0:1], v18, v18, v1
	v_rcp_f32_e32 v3, v2
	s_nop 0
	v_fma_f32 v4, -v2, v3, 1.0
	v_fmac_f32_e32 v3, v4, v3
	v_div_scale_f32 v4, vcc, v1, v18, v1
	v_mul_f32_e32 v5, v4, v3
	v_fma_f32 v6, -v2, v5, v4
	v_fmac_f32_e32 v5, v6, v3
	v_fma_f32 v2, -v2, v5, v4
	v_div_fmas_f32 v2, v2, v3, v5
	v_div_fixup_f32 v1, v2, v18, v1
	s_branch .Lfull_variance_ready
.Ltmp28:
.Lfunc_end0:
	.size	_layer_norm_fwd_fused, .Lfunc_end0-_layer_norm_fwd_fused
	.cfi_endproc
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _layer_norm_fwd_fused
		.amdhsa_group_segment_fixed_size 32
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
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 48
		.amdhsa_next_free_sgpr 32
		.amdhsa_accum_offset 48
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
	.set .L_layer_norm_fwd_fused.num_vgpr, 48
	.set .L_layer_norm_fwd_fused.num_agpr, 0
	.set .L_layer_norm_fwd_fused.numbered_sgpr, 32
	.set .L_layer_norm_fwd_fused.num_named_barrier, 0
	.set .L_layer_norm_fwd_fused.private_seg_size, 0
	.set .L_layer_norm_fwd_fused.uses_vcc, 1
	.set .L_layer_norm_fwd_fused.uses_flat_scratch, 0
	.set .L_layer_norm_fwd_fused.has_dyn_sized_stack, 0
	.set .L_layer_norm_fwd_fused.has_recursion, 0
	.set .L_layer_norm_fwd_fused.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; TotalNumSgprs: 38
; NumVgprs: 48
; NumAgprs: 0
; TotalNumVgprs: 48
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 32 bytes/workgroup (compile time only)
; SGPRBlocks: 4
; VGPRBlocks: 5
; NumSGPRsForWavesPerEU: 38
; NumVGPRsForWavesPerEU: 48
; AccumOffset: 48
; Occupancy: 10
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 16
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 11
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
	.byte	5                               ; DW_FORM_data2
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	6                               ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	1                               ; DW_CHILDREN_yes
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
	.byte	0                               ; EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 ; Length of Unit
.Ldebug_info_start0:
	.short	4                               ; DWARF version number
	.long	.debug_abbrev                   ; Offset Into Abbrev. Section
	.byte	8                               ; Address Size (in bytes)
	.byte	1                               ; Abbrev [1] 0xb:0x74 DW_TAG_compile_unit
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
	.byte	3                               ; Abbrev [3] 0x30:0x4e DW_TAG_subprogram
	.quad	.Lfunc_begin0                   ; DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       ; DW_AT_high_pc
	.long	42                              ; DW_AT_abstract_origin
	.byte	4                               ; Abbrev [4] 0x41:0x1a DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges0                 ; DW_AT_ranges
	.byte	1                               ; DW_AT_call_file
	.byte	22                              ; DW_AT_call_line
	.byte	12                              ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x4d:0xd DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges1                 ; DW_AT_ranges
	.byte	2                               ; DW_AT_call_file
	.short	358                             ; DW_AT_call_line
	.byte	12                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	6                               ; Abbrev [6] 0x5b:0x22 DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.quad	.Ltmp19                         ; DW_AT_low_pc
	.long	.Ltmp27-.Ltmp19                 ; DW_AT_high_pc
	.byte	1                               ; DW_AT_call_file
	.byte	29                              ; DW_AT_call_line
	.byte	11                              ; DW_AT_call_column
	.byte	5                               ; Abbrev [5] 0x6f:0xd DW_TAG_inlined_subroutine
	.long	42                              ; DW_AT_abstract_origin
	.long	.Ldebug_ranges2                 ; DW_AT_ranges
	.byte	2                               ; DW_AT_call_file
	.short	358                             ; DW_AT_call_line
	.byte	12                              ; DW_AT_call_column
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.quad	.Ltmp2-.Lfunc_begin0
	.quad	.Ltmp3-.Lfunc_begin0
	.quad	.Ltmp4-.Lfunc_begin0
	.quad	.Ltmp5-.Lfunc_begin0
	.quad	.Ltmp6-.Lfunc_begin0
	.quad	.Ltmp10-.Lfunc_begin0
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp15-.Lfunc_begin0
	.quad	.Ltmp16-.Lfunc_begin0
	.quad	.Ltmp18-.Lfunc_begin0
	.quad	0
	.quad	0
.Ldebug_ranges1:
	.quad	.Ltmp6-.Lfunc_begin0
	.quad	.Ltmp7-.Lfunc_begin0
	.quad	.Ltmp8-.Lfunc_begin0
	.quad	.Ltmp9-.Lfunc_begin0
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp12-.Lfunc_begin0
	.quad	.Ltmp13-.Lfunc_begin0
	.quad	.Ltmp14-.Lfunc_begin0
	.quad	.Ltmp17-.Lfunc_begin0
	.quad	.Ltmp18-.Lfunc_begin0
	.quad	0
	.quad	0
.Ldebug_ranges2:
	.quad	.Ltmp20-.Lfunc_begin0
	.quad	.Ltmp21-.Lfunc_begin0
	.quad	.Ltmp22-.Lfunc_begin0
	.quad	.Ltmp23-.Lfunc_begin0
	.quad	.Ltmp24-.Lfunc_begin0
	.quad	.Ltmp25-.Lfunc_begin0
	.quad	.Ltmp26-.Lfunc_begin0
	.quad	.Ltmp27-.Lfunc_begin0
	.quad	0
	.quad	0
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"triton"                        ; string offset=0 ; triton
.Linfo_string1:
	.asciz	"layernorm.py"                  ; string offset=7 ; layernorm.py
.Linfo_string2:
	.asciz	"/home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23/benches" ; string offset=20 ; /home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23/benches
.Linfo_string3:
	.asciz	"_layer_norm_fwd_fused"         ; string offset=105 ; _layer_norm_fwd_fused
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
      - .offset:         48
        .size:           4
        .value_kind:     by_value
      - .offset:         52
        .size:           4
        .value_kind:     by_value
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
    .group_segment_fixed_size: 32
    .kernarg_segment_align: 8
    .kernarg_segment_size: 80
    .max_flat_workgroup_size: 512
    .name:           _layer_norm_fwd_fused
    .private_segment_fixed_size: 0
    .sgpr_count:     38
    .sgpr_spill_count: 0
    .symbol:         _layer_norm_fwd_fused.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     48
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
