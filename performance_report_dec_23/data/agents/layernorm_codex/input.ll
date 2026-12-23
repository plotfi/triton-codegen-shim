; ModuleID = 'shim-module'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-p10:32:32-p11:32:32-p12:32:32-p13:32:32-p14:32:32-p15:32:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgpu9.50-amd-amdhsa"

@global_smem = internal unnamed_addr addrspace(3) global [32 x i8] undef, align 16

; Function Attrs: norecurse nounwind denormal_fpenv(ieee)
define amdgpu_kernel void @_layer_norm_fwd_fused(ptr addrspace(1) inreg nofree readonly captures(none) %0, ptr addrspace(1) inreg nofree writeonly captures(none) %1, ptr addrspace(1) inreg nofree readonly captures(none) %2, ptr addrspace(1) inreg nofree readonly captures(none) %3, ptr addrspace(1) inreg nofree writeonly captures(none) %4, ptr addrspace(1) inreg nofree writeonly captures(none) %5, i32 inreg %6, i32 inreg %7, float inreg %8, ptr addrspace(1) inreg nofree readnone captures(none) %9, ptr addrspace(1) inreg nofree readnone captures(none) %10) local_unnamed_addr #0 !dbg !4 {
  %12 = tail call i32 @llvm.amdgcn.workitem.id.x(), !dbg !22
  %13 = tail call i32 @llvm.amdgcn.readfirstlane.i32(i32 %12), !dbg !22
  %14 = lshr i32 %13, 6, !dbg !22
  %15 = and i32 %14, 7, !dbg !22
  %16 = tail call i32 @llvm.amdgcn.workgroup.id.x(), !dbg !23
  %17 = mul i32 %6, %16, !dbg !24
  %18 = and i32 %12, 63, !dbg !25
  %19 = shl nuw nsw i32 %15, 9, !dbg !25
  %20 = shl nuw nsw i32 %18, 3, !dbg !25
  %21 = or disjoint i32 %19, %20, !dbg !25
  %22 = or disjoint i32 %21, 4096, !dbg !25
  %invariant.op = add i32 %17, %21, !dbg !26
  %invariant.op5 = add i32 %17, %22, !dbg !26
  %23 = icmp sgt i32 %7, 0, !dbg !26
  br i1 %23, label %.lr.ph, label %._crit_edge, !dbg !26

.lr.ph:                                           ; preds = %11
  %24 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %0, i16 0, i32 2147483646, i32 159744)
  br label %25, !dbg !26

25:                                               ; preds = %25, %.lr.ph
  %26 = phi i32 [ 0, %.lr.ph ], [ %71, %25 ]
  %27 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %63, %25 ]
  %28 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %64, %25 ]
  %29 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %65, %25 ]
  %30 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %66, %25 ]
  %31 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %67, %25 ]
  %32 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %68, %25 ]
  %33 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %69, %25 ]
  %34 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %70, %25 ]
  %35 = or disjoint i32 %26, %21, !dbg !27
  %36 = or disjoint i32 %26, %22, !dbg !27
  %37 = icmp slt i32 %35, %7, !dbg !28
  %38 = icmp slt i32 %36, %7, !dbg !28
  %.reass = add i32 %26, %invariant.op
  %.reass6 = add i32 %26, %invariant.op5
  %39 = shl i32 %.reass, 1, !dbg !29
  %40 = select i1 %37, i32 %39, i32 -2147483648, !dbg !29
  %41 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %24, i32 %40, i32 0, i32 0), !dbg !29
  %42 = bitcast <4 x i32> %41 to <8 x half>, !dbg !29
  %43 = shl i32 %.reass6, 1, !dbg !29
  %44 = select i1 %38, i32 %43, i32 -2147483648, !dbg !29
  %45 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %24, i32 %44, i32 0, i32 0), !dbg !29
  %46 = bitcast <4 x i32> %45 to <8 x half>, !dbg !29
  %47 = shufflevector <8 x half> %42, <8 x half> poison, <2 x i32> <i32 0, i32 1>, !dbg !29
  %48 = fpext <2 x half> %47 to <2 x float>, !dbg !29
  %49 = shufflevector <8 x half> %42, <8 x half> poison, <2 x i32> <i32 2, i32 3>, !dbg !29
  %50 = fpext <2 x half> %49 to <2 x float>, !dbg !29
  %51 = shufflevector <8 x half> %42, <8 x half> poison, <2 x i32> <i32 4, i32 5>, !dbg !29
  %52 = fpext <2 x half> %51 to <2 x float>, !dbg !29
  %53 = shufflevector <8 x half> %42, <8 x half> poison, <2 x i32> <i32 6, i32 7>, !dbg !29
  %54 = fpext <2 x half> %53 to <2 x float>, !dbg !29
  %55 = shufflevector <8 x half> %46, <8 x half> poison, <2 x i32> <i32 0, i32 1>, !dbg !29
  %56 = fpext <2 x half> %55 to <2 x float>, !dbg !29
  %57 = shufflevector <8 x half> %46, <8 x half> poison, <2 x i32> <i32 2, i32 3>, !dbg !29
  %58 = fpext <2 x half> %57 to <2 x float>, !dbg !29
  %59 = shufflevector <8 x half> %46, <8 x half> poison, <2 x i32> <i32 4, i32 5>, !dbg !29
  %60 = fpext <2 x half> %59 to <2 x float>, !dbg !29
  %61 = shufflevector <8 x half> %46, <8 x half> poison, <2 x i32> <i32 6, i32 7>, !dbg !29
  %62 = fpext <2 x half> %61 to <2 x float>, !dbg !29
  %63 = fadd <2 x float> %27, %48, !dbg !30
  %64 = fadd <2 x float> %28, %50, !dbg !30
  %65 = fadd <2 x float> %29, %52, !dbg !30
  %66 = fadd <2 x float> %30, %54, !dbg !30
  %67 = fadd <2 x float> %31, %56, !dbg !30
  %68 = fadd <2 x float> %32, %58, !dbg !30
  %69 = fadd <2 x float> %33, %60, !dbg !30
  %70 = fadd <2 x float> %34, %62, !dbg !30
  %71 = add i32 %26, 8192, !dbg !26
  %72 = icmp slt i32 %71, %7, !dbg !26
  br i1 %72, label %25, label %._crit_edge.loopexit, !dbg !26

._crit_edge.loopexit:                             ; preds = %25
  %73 = fadd <2 x float> %63, %64, !dbg !18
  %74 = fadd <2 x float> %65, %66, !dbg !18
  %75 = fadd <2 x float> %67, %68, !dbg !18
  %76 = fadd <2 x float> %69, %70, !dbg !18
  %77 = fadd <2 x float> %73, %74, !dbg !18
  %78 = fadd <2 x float> %75, %76, !dbg !18
  %79 = fadd <2 x float> %77, %78, !dbg !18
  br label %._crit_edge, !dbg !18

._crit_edge:                                      ; preds = %._crit_edge.loopexit, %11
  %80 = phi <2 x float> [ zeroinitializer, %11 ], [ %79, %._crit_edge.loopexit ], !dbg !18
  %81 = extractelement <2 x float> %80, i64 0, !dbg !18
  %82 = extractelement <2 x float> %80, i64 1, !dbg !18
  %83 = fadd float %81, %82, !dbg !31
  %84 = tail call float @llvm.amdgcn.update.dpp.f32(float poison, float %83, i32 280, i32 15, i32 15, i1 true), !dbg !18
  %85 = fadd float %83, %84, !dbg !31
  %86 = tail call float @llvm.amdgcn.update.dpp.f32(float poison, float %85, i32 276, i32 15, i32 15, i1 true), !dbg !18
  %87 = fadd float %85, %86, !dbg !31
  %88 = tail call float @llvm.amdgcn.update.dpp.f32(float poison, float %87, i32 274, i32 15, i32 15, i1 true), !dbg !18
  %89 = fadd float %87, %88, !dbg !31
  %90 = tail call float @llvm.amdgcn.update.dpp.f32(float poison, float %89, i32 273, i32 15, i32 15, i1 true), !dbg !18
  %91 = fadd float %89, %90, !dbg !31
  %92 = tail call float @llvm.amdgcn.update.dpp.f32(float %91, float %91, i32 322, i32 10, i32 15, i1 true), !dbg !18
  %93 = fadd float %91, %92, !dbg !31
  %94 = tail call float @llvm.amdgcn.update.dpp.f32(float poison, float %93, i32 323, i32 15, i32 15, i1 true), !dbg !18
  %95 = fadd float %93, %94, !dbg !31
  %96 = tail call float @llvm.amdgcn.readlane.f32(float %95, i32 63), !dbg !18
  %97 = shl nuw nsw i32 %15, 2, !dbg !18
  %98 = getelementptr inbounds nuw i8, ptr addrspace(3) @global_smem, i32 %97, !dbg !18
  store float %96, ptr addrspace(3) %98, align 4, !dbg !18
  fence syncscope("workgroup") release, !dbg !18, !mmra !19
  tail call void @llvm.amdgcn.s.barrier(), !dbg !18
  fence syncscope("workgroup") acquire, !dbg !18, !mmra !19
  %99 = shl nuw nsw i32 %12, 2, !dbg !18
  %100 = and i32 %99, 28, !dbg !18
  %101 = getelementptr inbounds nuw i8, ptr addrspace(3) @global_smem, i32 %100, !dbg !18
  %102 = load <1 x i32>, ptr addrspace(3) %101, align 4, !dbg !18
  %103 = extractelement <1 x i32> %102, i64 0, !dbg !18
  %104 = bitcast i32 %103 to float, !dbg !18
  %105 = tail call i32 @llvm.amdgcn.update.dpp.i32(i32 poison, i32 %103, i32 321, i32 15, i32 15, i1 true), !dbg !18
  %106 = tail call i32 @llvm.amdgcn.update.dpp.i32(i32 poison, i32 %105, i32 27, i32 15, i32 15, i1 true), !dbg !18
  %107 = bitcast i32 %106 to float, !dbg !18
  %108 = fadd float %104, %107, !dbg !31
  %109 = bitcast float %108 to i32, !dbg !18
  %110 = tail call i32 @llvm.amdgcn.update.dpp.i32(i32 poison, i32 %109, i32 78, i32 15, i32 15, i1 true), !dbg !18
  %111 = bitcast i32 %110 to float, !dbg !18
  %112 = fadd float %108, %111, !dbg !31
  %113 = bitcast float %112 to i32, !dbg !18
  %114 = tail call i32 @llvm.amdgcn.update.dpp.i32(i32 poison, i32 %113, i32 177, i32 15, i32 15, i1 true), !dbg !18
  %115 = bitcast i32 %114 to float, !dbg !18
  %116 = fadd float %112, %115, !dbg !31
  %117 = sitofp i32 %7 to float, !dbg !32
  %118 = fdiv float %116, %117, !dbg !32
  br i1 %23, label %.lr.ph12, label %._crit_edge13, !dbg !33

.lr.ph12:                                         ; preds = %._crit_edge
  %119 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %0, i16 0, i32 2147483646, i32 159744)
  %120 = insertelement <2 x float> poison, float %118, i64 0, !dbg !34
  %121 = shufflevector <2 x float> %120, <2 x float> poison, <2 x i32> zeroinitializer, !dbg !34
  br label %122, !dbg !33

122:                                              ; preds = %122, %.lr.ph12
  %123 = phi i32 [ 0, %.lr.ph12 ], [ %196, %122 ]
  %124 = phi <2 x float> [ zeroinitializer, %.lr.ph12 ], [ %188, %122 ]
  %125 = phi <2 x float> [ zeroinitializer, %.lr.ph12 ], [ %189, %122 ]
  %126 = phi <2 x float> [ zeroinitializer, %.lr.ph12 ], [ %190, %122 ]
  %127 = phi <2 x float> [ zeroinitializer, %.lr.ph12 ], [ %191, %122 ]
  %128 = phi <2 x float> [ zeroinitializer, %.lr.ph12 ], [ %192, %122 ]
  %129 = phi <2 x float> [ zeroinitializer, %.lr.ph12 ], [ %193, %122 ]
  %130 = phi <2 x float> [ zeroinitializer, %.lr.ph12 ], [ %194, %122 ]
  %131 = phi <2 x float> [ zeroinitializer, %.lr.ph12 ], [ %195, %122 ]
  %132 = or disjoint i32 %123, %21, !dbg !35
  %133 = or disjoint i32 %123, %22, !dbg !35
  %134 = icmp slt i32 %132, %7, !dbg !36
  %135 = icmp slt i32 %133, %7, !dbg !36
  %.reass8 = add i32 %123, %invariant.op
  %.reass10 = add i32 %123, %invariant.op5
  %136 = shl i32 %.reass8, 1, !dbg !37
  %137 = select i1 %134, i32 %136, i32 -2147483648, !dbg !37
  %138 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %119, i32 %137, i32 0, i32 0), !dbg !37
  %139 = bitcast <4 x i32> %138 to <8 x half>, !dbg !37
  %140 = shl i32 %.reass10, 1, !dbg !37
  %141 = select i1 %135, i32 %140, i32 -2147483648, !dbg !37
  %142 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %119, i32 %141, i32 0, i32 0), !dbg !37
  %143 = bitcast <4 x i32> %142 to <8 x half>, !dbg !37
  %144 = shufflevector <8 x half> %139, <8 x half> poison, <2 x i32> <i32 0, i32 1>, !dbg !37
  %145 = fpext <2 x half> %144 to <2 x float>, !dbg !37
  %146 = fsub <2 x float> %145, %121, !dbg !34
  %147 = insertelement <2 x i1> poison, i1 %134, i64 0, !dbg !38
  %148 = shufflevector <2 x i1> %147, <2 x i1> poison, <2 x i32> zeroinitializer, !dbg !38
  %149 = select <2 x i1> %148, <2 x float> %146, <2 x float> zeroinitializer, !dbg !38
  %150 = fmul <2 x float> %149, %149, !dbg !39
  %151 = shufflevector <8 x half> %139, <8 x half> poison, <2 x i32> <i32 2, i32 3>, !dbg !37
  %152 = fpext <2 x half> %151 to <2 x float>, !dbg !37
  %153 = fsub <2 x float> %152, %121, !dbg !34
  %154 = select <2 x i1> %148, <2 x float> %153, <2 x float> zeroinitializer, !dbg !38
  %155 = fmul <2 x float> %154, %154, !dbg !39
  %156 = shufflevector <8 x half> %139, <8 x half> poison, <2 x i32> <i32 4, i32 5>, !dbg !37
  %157 = fpext <2 x half> %156 to <2 x float>, !dbg !37
  %158 = fsub <2 x float> %157, %121, !dbg !34
  %159 = select <2 x i1> %148, <2 x float> %158, <2 x float> zeroinitializer, !dbg !38
  %160 = fmul <2 x float> %159, %159, !dbg !39
  %161 = shufflevector <8 x half> %139, <8 x half> poison, <2 x i32> <i32 6, i32 7>, !dbg !37
  %162 = fpext <2 x half> %161 to <2 x float>, !dbg !37
  %163 = fsub <2 x float> %162, %121, !dbg !34
  %164 = select <2 x i1> %148, <2 x float> %163, <2 x float> zeroinitializer, !dbg !38
  %165 = fmul <2 x float> %164, %164, !dbg !39
  %166 = shufflevector <8 x half> %143, <8 x half> poison, <2 x i32> <i32 0, i32 1>, !dbg !37
  %167 = fpext <2 x half> %166 to <2 x float>, !dbg !37
  %168 = fsub <2 x float> %167, %121, !dbg !34
  %169 = insertelement <2 x i1> poison, i1 %135, i64 0, !dbg !38
  %170 = shufflevector <2 x i1> %169, <2 x i1> poison, <2 x i32> zeroinitializer, !dbg !38
  %171 = select <2 x i1> %170, <2 x float> %168, <2 x float> zeroinitializer, !dbg !38
  %172 = fmul <2 x float> %171, %171, !dbg !39
  %173 = shufflevector <8 x half> %143, <8 x half> poison, <2 x i32> <i32 2, i32 3>, !dbg !37
  %174 = fpext <2 x half> %173 to <2 x float>, !dbg !37
  %175 = fsub <2 x float> %174, %121, !dbg !34
  %176 = select <2 x i1> %170, <2 x float> %175, <2 x float> zeroinitializer, !dbg !38
  %177 = fmul <2 x float> %176, %176, !dbg !39
  %178 = shufflevector <8 x half> %143, <8 x half> poison, <2 x i32> <i32 4, i32 5>, !dbg !37
  %179 = fpext <2 x half> %178 to <2 x float>, !dbg !37
  %180 = fsub <2 x float> %179, %121, !dbg !34
  %181 = select <2 x i1> %170, <2 x float> %180, <2 x float> zeroinitializer, !dbg !38
  %182 = fmul <2 x float> %181, %181, !dbg !39
  %183 = shufflevector <8 x half> %143, <8 x half> poison, <2 x i32> <i32 6, i32 7>, !dbg !37
  %184 = fpext <2 x half> %183 to <2 x float>, !dbg !37
  %185 = fsub <2 x float> %184, %121, !dbg !34
  %186 = select <2 x i1> %170, <2 x float> %185, <2 x float> zeroinitializer, !dbg !38
  %187 = fmul <2 x float> %186, %186, !dbg !39
  %188 = fadd <2 x float> %124, %150, !dbg !40
  %189 = fadd <2 x float> %125, %155, !dbg !40
  %190 = fadd <2 x float> %126, %160, !dbg !40
  %191 = fadd <2 x float> %127, %165, !dbg !40
  %192 = fadd <2 x float> %128, %172, !dbg !40
  %193 = fadd <2 x float> %129, %177, !dbg !40
  %194 = fadd <2 x float> %130, %182, !dbg !40
  %195 = fadd <2 x float> %131, %187, !dbg !40
  %196 = add i32 %123, 8192, !dbg !33
  %197 = icmp slt i32 %196, %7, !dbg !33
  br i1 %197, label %122, label %._crit_edge13.loopexit, !dbg !33

._crit_edge13.loopexit:                           ; preds = %122
  %198 = fadd <2 x float> %188, %189, !dbg !21
  %199 = fadd <2 x float> %190, %191, !dbg !21
  %200 = fadd <2 x float> %192, %193, !dbg !21
  %201 = fadd <2 x float> %194, %195, !dbg !21
  %202 = fadd <2 x float> %198, %199, !dbg !21
  %203 = fadd <2 x float> %200, %201, !dbg !21
  %204 = fadd <2 x float> %202, %203, !dbg !21
  br label %._crit_edge13, !dbg !21

._crit_edge13:                                    ; preds = %._crit_edge13.loopexit, %._crit_edge
  %205 = phi <2 x float> [ zeroinitializer, %._crit_edge ], [ %204, %._crit_edge13.loopexit ], !dbg !21
  fence syncscope("workgroup") release, !dbg !21, !mmra !19
  tail call void @llvm.amdgcn.s.barrier(), !dbg !21
  fence syncscope("workgroup") acquire, !dbg !21, !mmra !19
  %206 = extractelement <2 x float> %205, i64 0, !dbg !21
  %207 = extractelement <2 x float> %205, i64 1, !dbg !21
  %208 = fadd float %206, %207, !dbg !41
  %209 = tail call float @llvm.amdgcn.update.dpp.f32(float poison, float %208, i32 280, i32 15, i32 15, i1 true), !dbg !21
  %210 = fadd float %208, %209, !dbg !41
  %211 = tail call float @llvm.amdgcn.update.dpp.f32(float poison, float %210, i32 276, i32 15, i32 15, i1 true), !dbg !21
  %212 = fadd float %210, %211, !dbg !41
  %213 = tail call float @llvm.amdgcn.update.dpp.f32(float poison, float %212, i32 274, i32 15, i32 15, i1 true), !dbg !21
  %214 = fadd float %212, %213, !dbg !41
  %215 = tail call float @llvm.amdgcn.update.dpp.f32(float poison, float %214, i32 273, i32 15, i32 15, i1 true), !dbg !21
  %216 = fadd float %214, %215, !dbg !41
  %217 = tail call float @llvm.amdgcn.update.dpp.f32(float %216, float %216, i32 322, i32 10, i32 15, i1 true), !dbg !21
  %218 = fadd float %216, %217, !dbg !41
  %219 = tail call float @llvm.amdgcn.update.dpp.f32(float poison, float %218, i32 323, i32 15, i32 15, i1 true), !dbg !21
  %220 = fadd float %218, %219, !dbg !41
  %221 = tail call float @llvm.amdgcn.readlane.f32(float %220, i32 63), !dbg !21
  store float %221, ptr addrspace(3) %98, align 4, !dbg !21
  fence syncscope("workgroup") release, !dbg !21, !mmra !19
  tail call void @llvm.amdgcn.s.barrier(), !dbg !21
  fence syncscope("workgroup") acquire, !dbg !21, !mmra !19
  %222 = load <1 x i32>, ptr addrspace(3) %101, align 4, !dbg !21
  %223 = extractelement <1 x i32> %222, i64 0, !dbg !21
  %224 = bitcast i32 %223 to float, !dbg !21
  %225 = tail call i32 @llvm.amdgcn.update.dpp.i32(i32 poison, i32 %223, i32 321, i32 15, i32 15, i1 true), !dbg !21
  %226 = tail call i32 @llvm.amdgcn.update.dpp.i32(i32 poison, i32 %225, i32 27, i32 15, i32 15, i1 true), !dbg !21
  %227 = bitcast i32 %226 to float, !dbg !21
  %228 = fadd float %224, %227, !dbg !41
  %229 = bitcast float %228 to i32, !dbg !21
  %230 = tail call i32 @llvm.amdgcn.update.dpp.i32(i32 poison, i32 %229, i32 78, i32 15, i32 15, i1 true), !dbg !21
  %231 = bitcast i32 %230 to float, !dbg !21
  %232 = fadd float %228, %231, !dbg !41
  %233 = bitcast float %232 to i32, !dbg !21
  %234 = tail call i32 @llvm.amdgcn.update.dpp.i32(i32 poison, i32 %233, i32 177, i32 15, i32 15, i1 true), !dbg !21
  %235 = bitcast i32 %234 to float, !dbg !21
  %236 = fadd float %232, %235, !dbg !41
  %237 = fdiv float %236, %117, !dbg !42
  %238 = fadd float %8, %237, !dbg !43
  %239 = tail call float @llvm.amdgcn.sqrt.f32(float %238), !dbg !44
  %240 = fdiv float 1.000000e+00, %239, !dbg !45
  %241 = or i32 %15, %18, !dbg !46
  %242 = icmp eq i32 %241, 0, !dbg !46
  br i1 %242, label %243, label %.critedge, !dbg !46

243:                                              ; preds = %._crit_edge13
  %244 = sext i32 %16 to i64
  %245 = getelementptr [4 x i8], ptr addrspace(1) %5, i64 %244
  %246 = insertelement <1 x float> poison, float %240, i64 0
  %247 = getelementptr [4 x i8], ptr addrspace(1) %4, i64 %244
  %248 = insertelement <1 x float> poison, float %118, i64 0
  store <1 x float> %248, ptr addrspace(1) %247, align 4, !dbg !46
  store <1 x float> %246, ptr addrspace(1) %245, align 4, !dbg !22
  br label %.critedge, !dbg !22

.critedge:                                        ; preds = %243, %._crit_edge13
  br i1 %23, label %.lr.ph19, label %._crit_edge20, !dbg !47

.lr.ph19:                                         ; preds = %.critedge
  %249 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %2, i16 0, i32 2147483646, i32 159744)
  %250 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %3, i16 0, i32 2147483646, i32 159744)
  %251 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %0, i16 0, i32 2147483646, i32 159744)
  %252 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %1, i16 0, i32 2147483646, i32 159744)
  %253 = insertelement <2 x float> poison, float %240, i64 0, !dbg !48
  %254 = shufflevector <2 x float> %253, <2 x float> poison, <2 x i32> zeroinitializer, !dbg !48
  %255 = insertelement <2 x float> poison, float %118, i64 0, !dbg !49
  %256 = shufflevector <2 x float> %255, <2 x float> poison, <2 x i32> zeroinitializer, !dbg !49
  br label %257, !dbg !47

257:                                              ; preds = %257, %.lr.ph19
  %258 = phi i32 [ 0, %.lr.ph19 ], [ %383, %257 ]
  %259 = or disjoint i32 %258, %21, !dbg !50
  %260 = or disjoint i32 %258, %22, !dbg !50
  %261 = icmp slt i32 %259, %7, !dbg !51
  %262 = icmp slt i32 %260, %7, !dbg !51
  %263 = shl i32 %259, 1, !dbg !52
  %264 = select i1 %261, i32 %263, i32 -2147483648, !dbg !52
  %265 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %249, i32 %264, i32 0, i32 0), !dbg !52
  %266 = bitcast <4 x i32> %265 to <8 x half>, !dbg !52
  %267 = shl i32 %260, 1, !dbg !52
  %268 = select i1 %262, i32 %267, i32 -2147483648, !dbg !52
  %269 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %249, i32 %268, i32 0, i32 0), !dbg !52
  %270 = bitcast <4 x i32> %269 to <8 x half>, !dbg !52
  %271 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %250, i32 %264, i32 0, i32 0), !dbg !53
  %272 = bitcast <4 x i32> %271 to <8 x half>, !dbg !53
  %273 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %250, i32 %268, i32 0, i32 0), !dbg !53
  %274 = bitcast <4 x i32> %273 to <8 x half>, !dbg !53
  %.reass16 = add i32 %258, %invariant.op
  %.reass18 = add i32 %258, %invariant.op5
  %275 = shl i32 %.reass16, 1, !dbg !54
  %276 = select i1 %261, i32 %275, i32 -2147483648, !dbg !54
  %277 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %251, i32 %276, i32 0, i32 0), !dbg !54
  %278 = bitcast <4 x i32> %277 to <8 x half>, !dbg !54
  %279 = shl i32 %.reass18, 1, !dbg !54
  %280 = select i1 %262, i32 %279, i32 -2147483648, !dbg !54
  %281 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %251, i32 %280, i32 0, i32 0), !dbg !54
  %282 = bitcast <4 x i32> %281 to <8 x half>, !dbg !54
  %283 = shufflevector <8 x half> %278, <8 x half> poison, <2 x i32> <i32 0, i32 1>, !dbg !54
  %284 = fpext <2 x half> %283 to <2 x float>, !dbg !54
  %285 = fsub <2 x float> %284, %256, !dbg !49
  %286 = fmul <2 x float> %254, %285, !dbg !48
  %287 = shufflevector <8 x half> %266, <8 x half> poison, <2 x i32> <i32 0, i32 1>, !dbg !55
  %288 = fpext <2 x half> %287 to <2 x float>, !dbg !55
  %289 = fmul <2 x float> %286, %288, !dbg !55
  %290 = shufflevector <8 x half> %272, <8 x half> poison, <2 x i32> <i32 0, i32 1>, !dbg !55
  %291 = fpext <2 x half> %290 to <2 x float>, !dbg !55
  %292 = fadd <2 x float> %289, %291, !dbg !55
  %293 = shufflevector <8 x half> %278, <8 x half> poison, <2 x i32> <i32 2, i32 3>, !dbg !54
  %294 = fpext <2 x half> %293 to <2 x float>, !dbg !54
  %295 = fsub <2 x float> %294, %256, !dbg !49
  %296 = fmul <2 x float> %254, %295, !dbg !48
  %297 = shufflevector <8 x half> %266, <8 x half> poison, <2 x i32> <i32 2, i32 3>, !dbg !55
  %298 = fpext <2 x half> %297 to <2 x float>, !dbg !55
  %299 = fmul <2 x float> %296, %298, !dbg !55
  %300 = shufflevector <8 x half> %272, <8 x half> poison, <2 x i32> <i32 2, i32 3>, !dbg !55
  %301 = fpext <2 x half> %300 to <2 x float>, !dbg !55
  %302 = fadd <2 x float> %299, %301, !dbg !55
  %303 = shufflevector <8 x half> %278, <8 x half> poison, <2 x i32> <i32 4, i32 5>, !dbg !54
  %304 = fpext <2 x half> %303 to <2 x float>, !dbg !54
  %305 = fsub <2 x float> %304, %256, !dbg !49
  %306 = fmul <2 x float> %254, %305, !dbg !48
  %307 = shufflevector <8 x half> %266, <8 x half> poison, <2 x i32> <i32 4, i32 5>, !dbg !55
  %308 = fpext <2 x half> %307 to <2 x float>, !dbg !55
  %309 = fmul <2 x float> %306, %308, !dbg !55
  %310 = shufflevector <8 x half> %272, <8 x half> poison, <2 x i32> <i32 4, i32 5>, !dbg !55
  %311 = fpext <2 x half> %310 to <2 x float>, !dbg !55
  %312 = fadd <2 x float> %309, %311, !dbg !55
  %313 = shufflevector <8 x half> %278, <8 x half> poison, <2 x i32> <i32 6, i32 7>, !dbg !54
  %314 = fpext <2 x half> %313 to <2 x float>, !dbg !54
  %315 = fsub <2 x float> %314, %256, !dbg !49
  %316 = fmul <2 x float> %254, %315, !dbg !48
  %317 = shufflevector <8 x half> %266, <8 x half> poison, <2 x i32> <i32 6, i32 7>, !dbg !55
  %318 = fpext <2 x half> %317 to <2 x float>, !dbg !55
  %319 = fmul <2 x float> %316, %318, !dbg !55
  %320 = shufflevector <8 x half> %272, <8 x half> poison, <2 x i32> <i32 6, i32 7>, !dbg !55
  %321 = fpext <2 x half> %320 to <2 x float>, !dbg !55
  %322 = fadd <2 x float> %319, %321, !dbg !55
  %323 = shufflevector <8 x half> %282, <8 x half> poison, <2 x i32> <i32 0, i32 1>, !dbg !54
  %324 = fpext <2 x half> %323 to <2 x float>, !dbg !54
  %325 = fsub <2 x float> %324, %256, !dbg !49
  %326 = fmul <2 x float> %254, %325, !dbg !48
  %327 = shufflevector <8 x half> %270, <8 x half> poison, <2 x i32> <i32 0, i32 1>, !dbg !55
  %328 = fpext <2 x half> %327 to <2 x float>, !dbg !55
  %329 = fmul <2 x float> %326, %328, !dbg !55
  %330 = shufflevector <8 x half> %274, <8 x half> poison, <2 x i32> <i32 0, i32 1>, !dbg !55
  %331 = fpext <2 x half> %330 to <2 x float>, !dbg !55
  %332 = fadd <2 x float> %329, %331, !dbg !55
  %333 = shufflevector <8 x half> %282, <8 x half> poison, <2 x i32> <i32 2, i32 3>, !dbg !54
  %334 = fpext <2 x half> %333 to <2 x float>, !dbg !54
  %335 = fsub <2 x float> %334, %256, !dbg !49
  %336 = fmul <2 x float> %254, %335, !dbg !48
  %337 = shufflevector <8 x half> %270, <8 x half> poison, <2 x i32> <i32 2, i32 3>, !dbg !55
  %338 = fpext <2 x half> %337 to <2 x float>, !dbg !55
  %339 = fmul <2 x float> %336, %338, !dbg !55
  %340 = shufflevector <8 x half> %274, <8 x half> poison, <2 x i32> <i32 2, i32 3>, !dbg !55
  %341 = fpext <2 x half> %340 to <2 x float>, !dbg !55
  %342 = fadd <2 x float> %339, %341, !dbg !55
  %343 = shufflevector <8 x half> %282, <8 x half> poison, <2 x i32> <i32 4, i32 5>, !dbg !54
  %344 = fpext <2 x half> %343 to <2 x float>, !dbg !54
  %345 = fsub <2 x float> %344, %256, !dbg !49
  %346 = fmul <2 x float> %254, %345, !dbg !48
  %347 = shufflevector <8 x half> %270, <8 x half> poison, <2 x i32> <i32 4, i32 5>, !dbg !55
  %348 = fpext <2 x half> %347 to <2 x float>, !dbg !55
  %349 = fmul <2 x float> %346, %348, !dbg !55
  %350 = shufflevector <8 x half> %274, <8 x half> poison, <2 x i32> <i32 4, i32 5>, !dbg !55
  %351 = fpext <2 x half> %350 to <2 x float>, !dbg !55
  %352 = fadd <2 x float> %349, %351, !dbg !55
  %353 = shufflevector <8 x half> %282, <8 x half> poison, <2 x i32> <i32 6, i32 7>, !dbg !54
  %354 = fpext <2 x half> %353 to <2 x float>, !dbg !54
  %355 = fsub <2 x float> %354, %256, !dbg !49
  %356 = fmul <2 x float> %254, %355, !dbg !48
  %357 = shufflevector <8 x half> %270, <8 x half> poison, <2 x i32> <i32 6, i32 7>, !dbg !55
  %358 = fpext <2 x half> %357 to <2 x float>, !dbg !55
  %359 = fmul <2 x float> %356, %358, !dbg !55
  %360 = shufflevector <8 x half> %274, <8 x half> poison, <2 x i32> <i32 6, i32 7>, !dbg !55
  %361 = fpext <2 x half> %360 to <2 x float>, !dbg !55
  %362 = fadd <2 x float> %359, %361, !dbg !55
  %363 = fptrunc <2 x float> %292 to <2 x half>, !dbg !56
  %364 = fptrunc <2 x float> %302 to <2 x half>, !dbg !56
  %365 = fptrunc <2 x float> %312 to <2 x half>, !dbg !56
  %366 = shufflevector <2 x half> %365, <2 x half> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !56
  %367 = fptrunc <2 x float> %322 to <2 x half>, !dbg !56
  %368 = shufflevector <2 x half> %367, <2 x half> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !56
  %369 = fptrunc <2 x float> %332 to <2 x half>, !dbg !56
  %370 = fptrunc <2 x float> %342 to <2 x half>, !dbg !56
  %371 = fptrunc <2 x float> %352 to <2 x half>, !dbg !56
  %372 = shufflevector <2 x half> %371, <2 x half> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !56
  %373 = fptrunc <2 x float> %362 to <2 x half>, !dbg !56
  %374 = shufflevector <2 x half> %373, <2 x half> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !56
  %375 = shufflevector <2 x half> %363, <2 x half> %364, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !56
  %376 = shufflevector <8 x half> %375, <8 x half> %366, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 poison, i32 poison>, !dbg !56
  %377 = shufflevector <8 x half> %376, <8 x half> %368, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 8, i32 9>, !dbg !56
  %378 = bitcast <8 x half> %377 to <4 x i32>, !dbg !56
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.v4i32(<4 x i32> %378, ptr addrspace(8) %252, i32 %276, i32 0, i32 0), !dbg !56
  %379 = shufflevector <2 x half> %369, <2 x half> %370, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !56
  %380 = shufflevector <8 x half> %379, <8 x half> %372, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 9, i32 poison, i32 poison>, !dbg !56
  %381 = shufflevector <8 x half> %380, <8 x half> %374, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 8, i32 9>, !dbg !56
  %382 = bitcast <8 x half> %381 to <4 x i32>, !dbg !56
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.v4i32(<4 x i32> %382, ptr addrspace(8) %252, i32 %280, i32 0, i32 0), !dbg !56
  %383 = add i32 %258, 8192, !dbg !47
  %384 = icmp slt i32 %383, %7, !dbg !47
  br i1 %384, label %257, label %._crit_edge20, !dbg !47

._crit_edge20:                                    ; preds = %257, %.critedge
  ret void, !dbg !57
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x() #1

; Function Attrs: convergent nocallback nocreateundeforpoison nofree nounwind willreturn memory(none)
declare i32 @llvm.amdgcn.readfirstlane.i32(i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef i32 @llvm.amdgcn.workgroup.id.x() #1

; Function Attrs: convergent nocallback nofree nounwind willreturn memory(none)
declare float @llvm.amdgcn.update.dpp.f32(float, float, i32 immarg, i32 immarg, i32 immarg, i1 immarg) #3

; Function Attrs: convergent nocallback nofree nounwind willreturn
declare void @llvm.amdgcn.s.barrier() #4

; Function Attrs: convergent nocallback nofree nounwind willreturn memory(none)
declare i32 @llvm.amdgcn.update.dpp.i32(i32, i32, i32 immarg, i32 immarg, i32 immarg, i1 immarg) #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.sqrt.f32(float) #5

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) readonly captures(none), i32, i32, i32 immarg) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.amdgcn.raw.ptr.buffer.store.v4i32(<4 x i32>, ptr addrspace(8) writeonly captures(none), i32, i32, i32 immarg) #7

; Function Attrs: convergent nocallback nofree nounwind willreturn memory(none)
declare float @llvm.amdgcn.readlane.f32(float, i32) #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) readnone, i16, i32, i32) #5

attributes #0 = { norecurse nounwind denormal_fpenv(ieee) "amdgpu-agpr-alloc"="0" "amdgpu-cluster-dims"="1,1,1" "amdgpu-flat-work-group-size"="1,512" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "uniform-work-group-size" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { convergent nocallback nocreateundeforpoison nofree nounwind willreturn memory(none) }
attributes #3 = { convergent nocallback nofree nounwind willreturn memory(none) }
attributes #4 = { convergent nocallback nofree nounwind willreturn }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "triton", isOptimized: true, runtimeVersion: 0, emissionKind: LineTablesOnly)
!1 = !DIFile(filename: "layernorm.py", directory: "/home/plotfi/TRITON_AMD/triton/triton-codegen-shim/performance_report_dec_23/benches")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"amdhsa_code_object_version", i32 500}
!4 = distinct !DISubprogram(name: "_layer_norm_fwd_fused", linkageName: "_layer_norm_fwd_fused", scope: !1, file: !1, line: 12, type: !15, scopeLine: 12, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!5 = distinct !DILexicalBlockFile(scope: !4, file: !16, discriminator: 0)
!6 = distinct !DILexicalBlockFile(scope: !4, file: !1, discriminator: 0)
!7 = !DIBasicType(name: "half", size: 16, encoding: DW_ATE_float)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "pointer", baseType: !7, size: 64, dwarfAddressSpace: 1)
!9 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "pointer", baseType: !9, size: 64, dwarfAddressSpace: 1)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIBasicType(name: "unknown_type", encoding: DW_ATE_signed)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "pointer", baseType: !12, size: 64, dwarfAddressSpace: 1)
!14 = !{null, !8, !8, !8, !8, !10, !10, !11, !11, !9, !13, !13}
!15 = !DISubroutineType(cc: DW_CC_normal, types: !14)
!16 = !DIFile(filename: "standard.py", directory: "/home/plotfi/TRITON_AMD/triton/python/triton/language")
!17 = !DILocation(line: 22, column: 12, scope: !6)
!18 = !DILocation(line: 358, column: 12, scope: !5, inlinedAt: !17)
!19 = !{!"amdgpu-synchronize-as", !"local"}
!20 = !DILocation(line: 29, column: 11, scope: !6)
!21 = !DILocation(line: 358, column: 12, scope: !5, inlinedAt: !20)
!22 = !DILocation(line: 32, column: 5, scope: !4)
!23 = !DILocation(line: 13, column: 11, scope: !4)
!24 = !DILocation(line: 14, column: 10, scope: !4)
!25 = !DILocation(line: 19, column: 22, scope: !4)
!26 = !DILocation(line: 18, column: 5, scope: !4)
!27 = !DILocation(line: 19, column: 16, scope: !4)
!28 = !DILocation(line: 20, column: 36, scope: !4)
!29 = !DILocation(line: 20, column: 13, scope: !4)
!30 = !DILocation(line: 21, column: 9, scope: !4)
!31 = !DILocation(line: 331, column: 12, scope: !5, inlinedAt: !18)
!32 = !DILocation(line: 22, column: 12, scope: !4)
!33 = !DILocation(line: 24, column: 5, scope: !4)
!34 = !DILocation(line: 27, column: 32, scope: !4)
!35 = !DILocation(line: 25, column: 16, scope: !4)
!36 = !DILocation(line: 26, column: 36, scope: !4)
!37 = !DILocation(line: 26, column: 13, scope: !4)
!38 = !DILocation(line: 27, column: 13, scope: !4)
!39 = !DILocation(line: 28, column: 17, scope: !4)
!40 = !DILocation(line: 28, column: 9, scope: !4)
!41 = !DILocation(line: 331, column: 12, scope: !5, inlinedAt: !21)
!42 = !DILocation(line: 29, column: 11, scope: !4)
!43 = !DILocation(line: 30, column: 24, scope: !4)
!44 = !DILocation(line: 30, column: 16, scope: !4)
!45 = !DILocation(line: 30, column: 12, scope: !4)
!46 = !DILocation(line: 31, column: 5, scope: !4)
!47 = !DILocation(line: 33, column: 5, scope: !4)
!48 = !DILocation(line: 39, column: 17, scope: !4)
!49 = !DILocation(line: 39, column: 18, scope: !4)
!50 = !DILocation(line: 34, column: 16, scope: !4)
!51 = !DILocation(line: 35, column: 16, scope: !4)
!52 = !DILocation(line: 36, column: 13, scope: !4)
!53 = !DILocation(line: 37, column: 13, scope: !4)
!54 = !DILocation(line: 38, column: 13, scope: !4)
!55 = !DILocation(line: 40, column: 13, scope: !4)
!56 = !DILocation(line: 41, column: 9, scope: !4)
!57 = !DILocation(line: 12, column: 1, scope: !4)
