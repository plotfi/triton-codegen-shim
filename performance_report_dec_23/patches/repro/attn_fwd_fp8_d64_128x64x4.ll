; ModuleID = 'shim-module'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-p10:32:32-p11:32:32-p12:32:32-p13:32:32-p14:32:32-p15:32:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgpu9.50-amd-amdhsa"

@global_smem = internal unnamed_addr addrspace(3) global [8192 x i8] undef, align 16

; Function Attrs: norecurse nounwind denormal_fpenv(float: preservesign)
define amdgpu_kernel void @_attn_fwd(float inreg %0, ptr addrspace(1) inreg nofree writeonly captures(none) %1, i32 inreg %2, i32 inreg %3, ptr addrspace(1) inreg nofree readonly captures(none) %4, ptr addrspace(1) inreg nofree readonly captures(none) %5, ptr addrspace(1) inreg nofree readonly captures(none) %6, ptr addrspace(1) inreg nofree writeonly captures(none) %7, i32 inreg %8, ptr addrspace(1) inreg nofree readnone captures(none) %9, ptr addrspace(1) inreg nofree readnone captures(none) %10) local_unnamed_addr #0 !dbg !6 {
  tail call void @llvm.amdgcn.s.setreg(i32 1473, i32 1), !dbg !23
  %12 = tail call i32 @llvm.amdgcn.workitem.id.x(), !dbg !24
  %13 = tail call i32 @llvm.amdgcn.readfirstlane.i32(i32 %12), !dbg !25
  %14 = and i32 %13, 192, !dbg !24
  %15 = tail call i32 @llvm.amdgcn.workgroup.id.x(), !dbg !26
  %16 = tail call i32 @llvm.amdgcn.workgroup.id.y(), !dbg !27
  %17 = mul i32 %3, %2, !dbg !28
  %18 = mul i32 %8, %17, !dbg !28
  %19 = zext i32 %18 to i64, !dbg !28
  %20 = shl i32 %17, 6, !dbg !29
  %21 = zext i32 %20 to i64, !dbg !29
  %22 = zext nneg i32 %8 to i64, !dbg !23
  %23 = shl i32 %15, 7, !dbg !30
  %reass.mul = mul i32 %16, %8, !dbg !31
  %24 = add i32 %reass.mul, %23, !dbg !31
  %25 = and i32 %12, 63, !dbg !32
  %26 = or disjoint i32 %14, %25, !dbg !32
  %27 = and i32 %12, 31, !dbg !32
  %28 = lshr i32 %26, 2, !dbg !32
  %29 = or disjoint i32 %28, 64, !dbg !32
  %30 = fmul float %0, f0x3FB8AA3B, !dbg !33
  %31 = sext i32 %24 to i64, !dbg !31
  %32 = zext nneg i32 %28 to i64, !dbg !34
  %33 = zext nneg i32 %29 to i64, !dbg !34
  %34 = add nsw i64 %31, %32, !dbg !34
  %35 = add nsw i64 %31, %33, !dbg !34
  %36 = and i32 %12, 32, !dbg !34
  %37 = and i32 %12, 3, !dbg !34
  %38 = shl nuw nsw i32 %37, 4, !dbg !34
  %39 = zext nneg i32 %38 to i64, !dbg !34
  %40 = shl nsw i64 %31, 6, !dbg !34
  %41 = shl nuw nsw i64 %32, 6, !dbg !34
  %42 = shl nuw nsw i64 %33, 6, !dbg !34
  %43 = or disjoint i64 %41, %39, !dbg !34
  %44 = add nsw i64 %40, %43, !dbg !34
  %45 = or disjoint i64 %40, %39, !dbg !34
  %46 = add nsw i64 %45, %42, !dbg !34
  %47 = trunc i64 %44 to i32, !dbg !34
  %48 = trunc i64 %46 to i32, !dbg !34
  %49 = icmp ult i64 %34, %19, !dbg !34
  %50 = icmp ult i64 %35, %19, !dbg !34
  %51 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %4, i16 0, i32 2147483646, i32 159744), !dbg !34
  %52 = select i1 %49, i32 %47, i32 -2147483648, !dbg !34
  %53 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %51, i32 %52, i32 0, i32 0), !dbg !34
  %54 = select i1 %50, i32 %48, i32 -2147483648, !dbg !34
  %55 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %51, i32 %54, i32 0, i32 0), !dbg !34
  %56 = shl nuw nsw i32 %26, 4, !dbg !34
  %57 = and i32 %12, 48, !dbg !34
  %58 = xor i32 %56, %57, !dbg !34
  %59 = getelementptr inbounds nuw i8, ptr addrspace(3) @global_smem, i32 %58, !dbg !34
  store <4 x i32> %53, ptr addrspace(3) %59, align 16, !dbg !34
  %60 = getelementptr inbounds nuw i8, ptr addrspace(3) %59, i32 4096, !dbg !34
  store <4 x i32> %55, ptr addrspace(3) %60, align 16, !dbg !34
  fence syncscope("workgroup") release, !dbg !34, !mmra !17
  tail call void @llvm.amdgcn.s.barrier(), !dbg !34
  fence syncscope("workgroup") acquire, !dbg !34, !mmra !17
  %61 = shl i32 %16, 6, !dbg !35
  %62 = sext i32 %61 to i64, !dbg !35
  %63 = or disjoint i64 %32, %62, !dbg !25
  %64 = icmp sgt i32 %61, -1, !dbg !25
  %65 = icmp slt i64 %63, %21, !dbg !25
  %66 = and i1 %64, %65, !dbg !25
  %invariant.op = sub nsw i64 %22, %39, !dbg !36
  %67 = icmp sgt i32 %8, 0, !dbg !36
  br i1 %67, label %.lr.ph, label %._crit_edge, !dbg !36

.lr.ph:                                           ; preds = %11
  %68 = shl nuw nsw i32 %14, 5, !dbg !34
  %69 = shl nuw nsw i32 %27, 6, !dbg !34
  %70 = or disjoint i32 %68, %69, !dbg !34
  %71 = shl nuw nsw i32 %12, 2, !dbg !34
  %72 = and i32 %71, 48, !dbg !34
  %73 = lshr exact i32 %36, 1, !dbg !34
  %74 = xor i32 %72, %73, !dbg !34
  %75 = or disjoint i32 %70, %74, !dbg !34
  %76 = xor i32 %75, 32, !dbg !34
  %77 = getelementptr inbounds nuw i8, ptr addrspace(3) @global_smem, i32 %76, !dbg !34
  %78 = load <16 x i8>, ptr addrspace(3) %77, align 16, !dbg !34
  %79 = getelementptr inbounds nuw i8, ptr addrspace(3) @global_smem, i32 %75, !dbg !34
  %80 = load <16 x i8>, ptr addrspace(3) %79, align 16, !dbg !34
  %81 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %5, i16 0, i32 2147483646, i32 159744)
  %82 = shl nuw nsw i32 %37, 6
  %83 = shl nuw nsw i32 %26, 2
  %84 = and i32 %83, 816
  %85 = and i32 %12, 16
  %86 = icmp eq i32 %85, 0
  %87 = select i1 %86, i32 0, i32 2432
  %88 = icmp eq i32 %36, 0
  %89 = select i1 %88, i32 0, i32 3520
  %90 = or disjoint i32 %84, %82
  %91 = xor i32 %87, %89
  %92 = xor i32 %91, %90
  %93 = getelementptr inbounds nuw i8, ptr addrspace(3) @global_smem, i32 %92
  %94 = shl nuw nsw i32 %12, 4
  %95 = and i32 %94, 304
  %96 = and i32 %12, 4
  %97 = icmp eq i32 %96, 0
  %98 = select i1 %97, i32 0, i32 2432
  %99 = and i32 %12, 8
  %100 = icmp eq i32 %99, 0
  %101 = select i1 %100, i32 0, i32 3520
  %102 = shl nuw nsw i32 %36, 1
  %103 = or disjoint i32 %102, %95
  %104 = xor i32 %103, %98
  %105 = xor i32 %104, %101
  %106 = getelementptr inbounds nuw i8, ptr addrspace(3) @global_smem, i32 %105
  %107 = getelementptr inbounds nuw i8, ptr addrspace(3) %106, i32 512
  %108 = xor i32 %105, 128
  %109 = getelementptr inbounds nuw i8, ptr addrspace(3) @global_smem, i32 %108
  %110 = getelementptr inbounds nuw i8, ptr addrspace(3) %109, i32 512
  %111 = shufflevector <16 x i8> %80, <16 x i8> %78, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  %112 = bitcast <32 x i8> %111 to <8 x i32>
  %reass.add1 = or disjoint i32 %28, %61
  %reass.mul2 = mul i32 %reass.add1, %8
  %invariant.op7 = add i32 %38, %reass.mul2, !dbg !36
  %113 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %6, i16 0, i32 2147483646, i32 159744)
  %114 = insertelement <2 x float> poison, float %30, i64 0, !dbg !37
  %115 = shufflevector <2 x float> %114, <2 x float> poison, <2 x i32> zeroinitializer, !dbg !37
  br label %116, !dbg !36

116:                                              ; preds = %116, %.lr.ph
  %117 = phi i32 [ %reass.mul, %.lr.ph ], [ %519, %116 ]
  %118 = phi float [ -inf, %.lr.ph ], [ %226, %116 ]
  %119 = phi float [ 1.000000e+00, %.lr.ph ], [ %518, %116 ]
  %120 = phi i32 [ 0, %.lr.ph ], [ %520, %116 ]
  %121 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %522, %116 ]
  %122 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %523, %116 ]
  %123 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %524, %116 ]
  %124 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %525, %116 ]
  %125 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %526, %116 ]
  %126 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %527, %116 ]
  %127 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %528, %116 ]
  %128 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %529, %116 ]
  %129 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %530, %116 ]
  %130 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %531, %116 ]
  %131 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %532, %116 ]
  %132 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %533, %116 ]
  %133 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %534, %116 ]
  %134 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %535, %116 ]
  %135 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %536, %116 ]
  %136 = phi <2 x float> [ zeroinitializer, %.lr.ph ], [ %537, %116 ]
  %137 = sext i32 %117 to i64, !dbg !38
  %138 = add nsw i64 %137, %32, !dbg !39
  %139 = shl nsw i64 %137, 6, !dbg !39
  %140 = add nsw i64 %139, %43, !dbg !39
  %141 = trunc i64 %140 to i32, !dbg !39
  %142 = icmp ult i64 %138, %19, !dbg !39
  %143 = select i1 %142, i32 %141, i32 -2147483648, !dbg !39
  %144 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %81, i32 %143, i32 0, i32 0), !dbg !39
  fence syncscope("workgroup") release, !dbg !39, !mmra !17
  tail call void @llvm.amdgcn.s.barrier(), !dbg !39
  fence syncscope("workgroup") acquire, !dbg !39, !mmra !17
  store <4 x i32> %144, ptr addrspace(3) %93, align 16, !dbg !39
  fence syncscope("workgroup") release, !dbg !39, !mmra !17
  tail call void @llvm.amdgcn.s.barrier(), !dbg !39
  fence syncscope("workgroup") acquire, !dbg !39, !mmra !17
  %145 = load <16 x i8>, ptr addrspace(3) %106, align 16, !dbg !39
  %146 = load <16 x i8>, ptr addrspace(3) %107, align 16, !dbg !39
  %147 = load <16 x i8>, ptr addrspace(3) %109, align 16, !dbg !39
  %148 = load <16 x i8>, ptr addrspace(3) %110, align 16, !dbg !39
  %149 = shufflevector <16 x i8> %145, <16 x i8> %147, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>, !dbg !40
  %150 = bitcast <32 x i8> %149 to <8 x i32>, !dbg !40
  %151 = shufflevector <16 x i8> %146, <16 x i8> %148, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>, !dbg !40
  %152 = bitcast <32 x i8> %151 to <8 x i32>, !dbg !40
  %153 = tail call <16 x float> @llvm.amdgcn.mfma.scale.f32.32x32x64.f8f6f4.v8i32.v8i32(<8 x i32> %150, <8 x i32> %112, <16 x float> zeroinitializer, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0), !dbg !40
  %154 = extractelement <16 x float> %153, i64 0, !dbg !40
  %155 = extractelement <16 x float> %153, i64 1, !dbg !40
  %156 = extractelement <16 x float> %153, i64 2, !dbg !40
  %157 = extractelement <16 x float> %153, i64 3, !dbg !40
  %158 = extractelement <16 x float> %153, i64 4, !dbg !40
  %159 = extractelement <16 x float> %153, i64 5, !dbg !40
  %160 = extractelement <16 x float> %153, i64 6, !dbg !40
  %161 = extractelement <16 x float> %153, i64 7, !dbg !40
  %162 = extractelement <16 x float> %153, i64 8, !dbg !40
  %163 = extractelement <16 x float> %153, i64 9, !dbg !40
  %164 = extractelement <16 x float> %153, i64 10, !dbg !40
  %165 = extractelement <16 x float> %153, i64 11, !dbg !40
  %166 = extractelement <16 x float> %153, i64 12, !dbg !40
  %167 = extractelement <16 x float> %153, i64 13, !dbg !40
  %168 = extractelement <16 x float> %153, i64 14, !dbg !40
  %169 = extractelement <16 x float> %153, i64 15, !dbg !40
  %170 = tail call <16 x float> @llvm.amdgcn.mfma.scale.f32.32x32x64.f8f6f4.v8i32.v8i32(<8 x i32> %152, <8 x i32> %112, <16 x float> zeroinitializer, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0), !dbg !40
  %171 = extractelement <16 x float> %170, i64 0, !dbg !40
  %172 = extractelement <16 x float> %170, i64 1, !dbg !40
  %173 = extractelement <16 x float> %170, i64 2, !dbg !40
  %174 = extractelement <16 x float> %170, i64 3, !dbg !40
  %175 = extractelement <16 x float> %170, i64 4, !dbg !40
  %176 = extractelement <16 x float> %170, i64 5, !dbg !40
  %177 = extractelement <16 x float> %170, i64 6, !dbg !40
  %178 = extractelement <16 x float> %170, i64 7, !dbg !40
  %179 = extractelement <16 x float> %170, i64 8, !dbg !40
  %180 = extractelement <16 x float> %170, i64 9, !dbg !40
  %181 = extractelement <16 x float> %170, i64 10, !dbg !40
  %182 = extractelement <16 x float> %170, i64 11, !dbg !40
  %183 = extractelement <16 x float> %170, i64 12, !dbg !40
  %184 = extractelement <16 x float> %170, i64 13, !dbg !40
  %185 = extractelement <16 x float> %170, i64 14, !dbg !40
  %186 = extractelement <16 x float> %170, i64 15, !dbg !40
  %187 = tail call float @llvm.maxnum.f32(float %154, float %155), !dbg !41
  %188 = tail call float @llvm.maxnum.f32(float %187, float %156), !dbg !41
  %189 = tail call float @llvm.maxnum.f32(float %157, float %158), !dbg !41
  %190 = tail call float @llvm.maxnum.f32(float %189, float %159), !dbg !41
  %191 = tail call float @llvm.maxnum.f32(float %160, float %161), !dbg !41
  %192 = tail call float @llvm.maxnum.f32(float %191, float %162), !dbg !41
  %193 = tail call float @llvm.maxnum.f32(float %163, float %164), !dbg !41
  %194 = tail call float @llvm.maxnum.f32(float %193, float %165), !dbg !41
  %195 = tail call float @llvm.maxnum.f32(float %166, float %167), !dbg !41
  %196 = tail call float @llvm.maxnum.f32(float %195, float %168), !dbg !41
  %197 = tail call float @llvm.maxnum.f32(float %169, float %171), !dbg !41
  %198 = tail call float @llvm.maxnum.f32(float %197, float %172), !dbg !41
  %199 = tail call float @llvm.maxnum.f32(float %173, float %174), !dbg !41
  %200 = tail call float @llvm.maxnum.f32(float %199, float %175), !dbg !41
  %201 = tail call float @llvm.maxnum.f32(float %176, float %177), !dbg !41
  %202 = tail call float @llvm.maxnum.f32(float %201, float %178), !dbg !41
  %203 = tail call float @llvm.maxnum.f32(float %179, float %180), !dbg !41
  %204 = tail call float @llvm.maxnum.f32(float %203, float %181), !dbg !41
  %205 = tail call float @llvm.maxnum.f32(float %182, float %183), !dbg !41
  %206 = tail call float @llvm.maxnum.f32(float %205, float %184), !dbg !41
  %207 = tail call float @llvm.maxnum.f32(float %185, float %186), !dbg !41
  %208 = tail call float @llvm.maxnum.f32(float %188, float %190), !dbg !41
  %209 = tail call float @llvm.maxnum.f32(float %208, float %192), !dbg !41
  %210 = tail call float @llvm.maxnum.f32(float %194, float %196), !dbg !41
  %211 = tail call float @llvm.maxnum.f32(float %210, float %198), !dbg !41
  %212 = tail call float @llvm.maxnum.f32(float %200, float %202), !dbg !41
  %213 = tail call float @llvm.maxnum.f32(float %212, float %204), !dbg !41
  %214 = tail call float @llvm.maxnum.f32(float %206, float %207), !dbg !41
  %215 = tail call float @llvm.maxnum.f32(float %209, float %211), !dbg !41
  %216 = tail call float @llvm.maxnum.f32(float %215, float %213), !dbg !41
  %217 = tail call float @llvm.maxnum.f32(float %216, float %214), !dbg !41
  %218 = bitcast float %217 to i32, !dbg !20
  %219 = tail call { i32, i32 } @llvm.amdgcn.permlane32.swap(i32 %218, i32 %218, i1 false, i1 false), !dbg !20
  %220 = extractvalue { i32, i32 } %219, 0, !dbg !20
  %221 = extractvalue { i32, i32 } %219, 1, !dbg !20
  %222 = bitcast i32 %220 to float, !dbg !20
  %223 = bitcast i32 %221 to float, !dbg !20
  %224 = tail call float @llvm.maxnum.f32(float %222, float %223), !dbg !41
  %225 = fmul float %30, %224, !dbg !19
  %226 = tail call float @llvm.maxnum.f32(float %118, float %225), !dbg !42
  %227 = shufflevector <16 x float> %153, <16 x float> poison, <2 x i32> <i32 0, i32 1>, !dbg !37
  %228 = fmul <2 x float> %115, %227, !dbg !37
  %229 = insertelement <2 x float> poison, float %226, i64 0, !dbg !37
  %230 = shufflevector <2 x float> %229, <2 x float> poison, <2 x i32> zeroinitializer, !dbg !37
  %231 = fsub <2 x float> %228, %230, !dbg !37
  %232 = shufflevector <16 x float> %153, <16 x float> poison, <2 x i32> <i32 2, i32 3>, !dbg !37
  %233 = fmul <2 x float> %115, %232, !dbg !37
  %234 = fsub <2 x float> %233, %230, !dbg !37
  %235 = shufflevector <16 x float> %153, <16 x float> poison, <2 x i32> <i32 4, i32 5>, !dbg !37
  %236 = fmul <2 x float> %115, %235, !dbg !37
  %237 = fsub <2 x float> %236, %230, !dbg !37
  %238 = shufflevector <16 x float> %153, <16 x float> poison, <2 x i32> <i32 6, i32 7>, !dbg !37
  %239 = fmul <2 x float> %115, %238, !dbg !37
  %240 = fsub <2 x float> %239, %230, !dbg !37
  %241 = shufflevector <16 x float> %153, <16 x float> poison, <2 x i32> <i32 8, i32 9>, !dbg !37
  %242 = fmul <2 x float> %115, %241, !dbg !37
  %243 = fsub <2 x float> %242, %230, !dbg !37
  %244 = shufflevector <16 x float> %153, <16 x float> poison, <2 x i32> <i32 10, i32 11>, !dbg !37
  %245 = fmul <2 x float> %115, %244, !dbg !37
  %246 = fsub <2 x float> %245, %230, !dbg !37
  %247 = shufflevector <16 x float> %153, <16 x float> poison, <2 x i32> <i32 12, i32 13>, !dbg !37
  %248 = fmul <2 x float> %115, %247, !dbg !37
  %249 = fsub <2 x float> %248, %230, !dbg !37
  %250 = shufflevector <16 x float> %153, <16 x float> poison, <2 x i32> <i32 14, i32 15>, !dbg !37
  %251 = fmul <2 x float> %115, %250, !dbg !37
  %252 = fsub <2 x float> %251, %230, !dbg !37
  %253 = shufflevector <16 x float> %170, <16 x float> poison, <2 x i32> <i32 0, i32 1>, !dbg !37
  %254 = fmul <2 x float> %115, %253, !dbg !37
  %255 = fsub <2 x float> %254, %230, !dbg !37
  %256 = shufflevector <16 x float> %170, <16 x float> poison, <2 x i32> <i32 2, i32 3>, !dbg !37
  %257 = fmul <2 x float> %115, %256, !dbg !37
  %258 = fsub <2 x float> %257, %230, !dbg !37
  %259 = shufflevector <16 x float> %170, <16 x float> poison, <2 x i32> <i32 4, i32 5>, !dbg !37
  %260 = fmul <2 x float> %115, %259, !dbg !37
  %261 = fsub <2 x float> %260, %230, !dbg !37
  %262 = shufflevector <16 x float> %170, <16 x float> poison, <2 x i32> <i32 6, i32 7>, !dbg !37
  %263 = fmul <2 x float> %115, %262, !dbg !37
  %264 = fsub <2 x float> %263, %230, !dbg !37
  %265 = shufflevector <16 x float> %170, <16 x float> poison, <2 x i32> <i32 8, i32 9>, !dbg !37
  %266 = fmul <2 x float> %115, %265, !dbg !37
  %267 = fsub <2 x float> %266, %230, !dbg !37
  %268 = shufflevector <16 x float> %170, <16 x float> poison, <2 x i32> <i32 10, i32 11>, !dbg !37
  %269 = fmul <2 x float> %115, %268, !dbg !37
  %270 = fsub <2 x float> %269, %230, !dbg !37
  %271 = shufflevector <16 x float> %170, <16 x float> poison, <2 x i32> <i32 12, i32 13>, !dbg !37
  %272 = fmul <2 x float> %115, %271, !dbg !37
  %273 = fsub <2 x float> %272, %230, !dbg !37
  %274 = shufflevector <16 x float> %170, <16 x float> poison, <2 x i32> <i32 14, i32 15>, !dbg !37
  %275 = fmul <2 x float> %115, %274, !dbg !37
  %276 = fsub <2 x float> %275, %230, !dbg !37
  %277 = extractelement <2 x float> %231, i64 0, !dbg !43
  %278 = tail call float @llvm.amdgcn.exp2.f32(float %277), !dbg !43
  %279 = extractelement <2 x float> %231, i64 1, !dbg !43
  %280 = tail call float @llvm.amdgcn.exp2.f32(float %279), !dbg !43
  %281 = extractelement <2 x float> %234, i64 0, !dbg !43
  %282 = tail call float @llvm.amdgcn.exp2.f32(float %281), !dbg !43
  %283 = extractelement <2 x float> %234, i64 1, !dbg !43
  %284 = tail call float @llvm.amdgcn.exp2.f32(float %283), !dbg !43
  %285 = extractelement <2 x float> %237, i64 0, !dbg !43
  %286 = tail call float @llvm.amdgcn.exp2.f32(float %285), !dbg !43
  %287 = extractelement <2 x float> %237, i64 1, !dbg !43
  %288 = tail call float @llvm.amdgcn.exp2.f32(float %287), !dbg !43
  %289 = extractelement <2 x float> %240, i64 0, !dbg !43
  %290 = tail call float @llvm.amdgcn.exp2.f32(float %289), !dbg !43
  %291 = extractelement <2 x float> %240, i64 1, !dbg !43
  %292 = tail call float @llvm.amdgcn.exp2.f32(float %291), !dbg !43
  %293 = extractelement <2 x float> %243, i64 0, !dbg !43
  %294 = tail call float @llvm.amdgcn.exp2.f32(float %293), !dbg !43
  %295 = extractelement <2 x float> %243, i64 1, !dbg !43
  %296 = tail call float @llvm.amdgcn.exp2.f32(float %295), !dbg !43
  %297 = extractelement <2 x float> %246, i64 0, !dbg !43
  %298 = tail call float @llvm.amdgcn.exp2.f32(float %297), !dbg !43
  %299 = extractelement <2 x float> %246, i64 1, !dbg !43
  %300 = tail call float @llvm.amdgcn.exp2.f32(float %299), !dbg !43
  %301 = extractelement <2 x float> %249, i64 0, !dbg !43
  %302 = tail call float @llvm.amdgcn.exp2.f32(float %301), !dbg !43
  %303 = extractelement <2 x float> %249, i64 1, !dbg !43
  %304 = tail call float @llvm.amdgcn.exp2.f32(float %303), !dbg !43
  %305 = extractelement <2 x float> %252, i64 0, !dbg !43
  %306 = tail call float @llvm.amdgcn.exp2.f32(float %305), !dbg !43
  %307 = extractelement <2 x float> %252, i64 1, !dbg !43
  %308 = tail call float @llvm.amdgcn.exp2.f32(float %307), !dbg !43
  %309 = extractelement <2 x float> %255, i64 0, !dbg !43
  %310 = tail call float @llvm.amdgcn.exp2.f32(float %309), !dbg !43
  %311 = extractelement <2 x float> %255, i64 1, !dbg !43
  %312 = tail call float @llvm.amdgcn.exp2.f32(float %311), !dbg !43
  %313 = extractelement <2 x float> %258, i64 0, !dbg !43
  %314 = tail call float @llvm.amdgcn.exp2.f32(float %313), !dbg !43
  %315 = extractelement <2 x float> %258, i64 1, !dbg !43
  %316 = tail call float @llvm.amdgcn.exp2.f32(float %315), !dbg !43
  %317 = extractelement <2 x float> %261, i64 0, !dbg !43
  %318 = tail call float @llvm.amdgcn.exp2.f32(float %317), !dbg !43
  %319 = extractelement <2 x float> %261, i64 1, !dbg !43
  %320 = tail call float @llvm.amdgcn.exp2.f32(float %319), !dbg !43
  %321 = extractelement <2 x float> %264, i64 0, !dbg !43
  %322 = tail call float @llvm.amdgcn.exp2.f32(float %321), !dbg !43
  %323 = extractelement <2 x float> %264, i64 1, !dbg !43
  %324 = tail call float @llvm.amdgcn.exp2.f32(float %323), !dbg !43
  %325 = extractelement <2 x float> %267, i64 0, !dbg !43
  %326 = tail call float @llvm.amdgcn.exp2.f32(float %325), !dbg !43
  %327 = extractelement <2 x float> %267, i64 1, !dbg !43
  %328 = tail call float @llvm.amdgcn.exp2.f32(float %327), !dbg !43
  %329 = extractelement <2 x float> %270, i64 0, !dbg !43
  %330 = tail call float @llvm.amdgcn.exp2.f32(float %329), !dbg !43
  %331 = extractelement <2 x float> %270, i64 1, !dbg !43
  %332 = tail call float @llvm.amdgcn.exp2.f32(float %331), !dbg !43
  %333 = extractelement <2 x float> %273, i64 0, !dbg !43
  %334 = tail call float @llvm.amdgcn.exp2.f32(float %333), !dbg !43
  %335 = extractelement <2 x float> %273, i64 1, !dbg !43
  %336 = tail call float @llvm.amdgcn.exp2.f32(float %335), !dbg !43
  %337 = extractelement <2 x float> %276, i64 0, !dbg !43
  %338 = tail call float @llvm.amdgcn.exp2.f32(float %337), !dbg !43
  %339 = extractelement <2 x float> %276, i64 1, !dbg !43
  %340 = tail call float @llvm.amdgcn.exp2.f32(float %339), !dbg !43
  %341 = fsub float %118, %226, !dbg !44
  %342 = tail call float @llvm.amdgcn.exp2.f32(float %341), !dbg !45
  %343 = insertelement <2 x float> poison, float %278, i64 0, !dbg !22
  %344 = insertelement <2 x float> %343, float %280, i64 1, !dbg !22
  %345 = insertelement <2 x float> poison, float %282, i64 0, !dbg !22
  %346 = insertelement <2 x float> %345, float %284, i64 1, !dbg !22
  %347 = insertelement <2 x float> poison, float %286, i64 0, !dbg !22
  %348 = insertelement <2 x float> %347, float %288, i64 1, !dbg !22
  %349 = insertelement <2 x float> poison, float %290, i64 0, !dbg !22
  %350 = insertelement <2 x float> %349, float %292, i64 1, !dbg !22
  %351 = insertelement <2 x float> poison, float %294, i64 0, !dbg !22
  %352 = insertelement <2 x float> %351, float %296, i64 1, !dbg !22
  %353 = insertelement <2 x float> poison, float %298, i64 0, !dbg !22
  %354 = insertelement <2 x float> %353, float %300, i64 1, !dbg !22
  %355 = insertelement <2 x float> poison, float %302, i64 0, !dbg !22
  %356 = insertelement <2 x float> %355, float %304, i64 1, !dbg !22
  %357 = insertelement <2 x float> poison, float %306, i64 0, !dbg !22
  %358 = insertelement <2 x float> %357, float %308, i64 1, !dbg !22
  %359 = insertelement <2 x float> poison, float %310, i64 0, !dbg !22
  %360 = insertelement <2 x float> %359, float %312, i64 1, !dbg !22
  %361 = insertelement <2 x float> poison, float %314, i64 0, !dbg !22
  %362 = insertelement <2 x float> %361, float %316, i64 1, !dbg !22
  %363 = insertelement <2 x float> poison, float %318, i64 0, !dbg !22
  %364 = insertelement <2 x float> %363, float %320, i64 1, !dbg !22
  %365 = insertelement <2 x float> poison, float %322, i64 0, !dbg !22
  %366 = insertelement <2 x float> %365, float %324, i64 1, !dbg !22
  %367 = insertelement <2 x float> poison, float %326, i64 0, !dbg !22
  %368 = insertelement <2 x float> %367, float %328, i64 1, !dbg !22
  %369 = insertelement <2 x float> poison, float %330, i64 0, !dbg !22
  %370 = insertelement <2 x float> %369, float %332, i64 1, !dbg !22
  %371 = insertelement <2 x float> poison, float %334, i64 0, !dbg !22
  %372 = insertelement <2 x float> %371, float %336, i64 1, !dbg !22
  %373 = insertelement <2 x float> poison, float %338, i64 0, !dbg !22
  %374 = insertelement <2 x float> %373, float %340, i64 1, !dbg !22
  %375 = fadd <2 x float> %344, %346, !dbg !22
  %376 = fadd <2 x float> %348, %350, !dbg !22
  %377 = fadd <2 x float> %352, %354, !dbg !22
  %378 = fadd <2 x float> %356, %358, !dbg !22
  %379 = fadd <2 x float> %360, %362, !dbg !22
  %380 = fadd <2 x float> %364, %366, !dbg !22
  %381 = fadd <2 x float> %368, %370, !dbg !22
  %382 = fadd <2 x float> %372, %374, !dbg !22
  %383 = fadd <2 x float> %375, %376, !dbg !22
  %384 = fadd <2 x float> %377, %378, !dbg !22
  %385 = fadd <2 x float> %379, %380, !dbg !22
  %386 = fadd <2 x float> %381, %382, !dbg !22
  %387 = fadd <2 x float> %383, %384, !dbg !22
  %388 = fadd <2 x float> %385, %386, !dbg !22
  %389 = fadd <2 x float> %387, %388, !dbg !22
  %390 = extractelement <2 x float> %389, i64 0, !dbg !22
  %391 = extractelement <2 x float> %389, i64 1, !dbg !22
  %392 = fadd float %390, %391, !dbg !46
  %393 = bitcast float %392 to i32, !dbg !22
  %394 = tail call { i32, i32 } @llvm.amdgcn.permlane32.swap(i32 %393, i32 %393, i1 false, i1 false), !dbg !22
  %395 = extractvalue { i32, i32 } %394, 0, !dbg !22
  %396 = extractvalue { i32, i32 } %394, 1, !dbg !22
  %397 = bitcast i32 %395 to float, !dbg !22
  %398 = bitcast i32 %396 to float, !dbg !22
  %399 = fadd float %397, %398, !dbg !46
  %400 = insertelement <2 x float> poison, float %342, i64 0, !dbg !47
  %401 = shufflevector <2 x float> %400, <2 x float> poison, <2 x i32> zeroinitializer, !dbg !47
  %402 = fmul <2 x float> %129, %401, !dbg !47
  %403 = fmul <2 x float> %130, %401, !dbg !47
  %404 = fmul <2 x float> %131, %401, !dbg !47
  %405 = fmul <2 x float> %132, %401, !dbg !47
  %406 = fmul <2 x float> %133, %401, !dbg !47
  %407 = fmul <2 x float> %134, %401, !dbg !47
  %408 = fmul <2 x float> %135, %401, !dbg !47
  %409 = fmul <2 x float> %136, %401, !dbg !47
  %410 = fmul <2 x float> %121, %401, !dbg !47
  %411 = fmul <2 x float> %122, %401, !dbg !47
  %412 = fmul <2 x float> %123, %401, !dbg !47
  %413 = fmul <2 x float> %124, %401, !dbg !47
  %414 = fmul <2 x float> %125, %401, !dbg !47
  %415 = fmul <2 x float> %126, %401, !dbg !47
  %416 = fmul <2 x float> %127, %401, !dbg !47
  %417 = fmul <2 x float> %128, %401, !dbg !47
  %418 = sext i32 %120 to i64, !dbg !36
  %.reass = add i32 %120, %invariant.op7
  %419 = icmp sgt i64 %invariant.op, %418, !dbg !25
  %420 = and i1 %66, %419, !dbg !25
  %421 = select i1 %420, i32 %.reass, i32 -2147483648, !dbg !25
  %422 = tail call <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) %113, i32 %421, i32 0, i32 0), !dbg !25
  fence syncscope("workgroup") release, !dbg !25, !mmra !17
  tail call void @llvm.amdgcn.s.barrier(), !dbg !25
  fence syncscope("workgroup") acquire, !dbg !25, !mmra !17
  store <4 x i32> %422, ptr addrspace(3) %93, align 16, !dbg !25
  fence syncscope("workgroup") release, !dbg !25, !mmra !17
  tail call void @llvm.amdgcn.s.barrier(), !dbg !25
  fence syncscope("workgroup") acquire, !dbg !25, !mmra !17
  %423 = load <16 x i8>, ptr addrspace(3) %106, align 16, !dbg !25
  %424 = load <16 x i8>, ptr addrspace(3) %107, align 16, !dbg !25
  %425 = load <16 x i8>, ptr addrspace(3) %109, align 16, !dbg !25
  %426 = load <16 x i8>, ptr addrspace(3) %110, align 16, !dbg !25
  %427 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %278, float %280, float 1.000000e+00, i1 false), !dbg !48
  %428 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %427, float %282, float %284, float 1.000000e+00, i1 true), !dbg !48
  %429 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %286, float %288, float 1.000000e+00, i1 false), !dbg !48
  %430 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %429, float %290, float %292, float 1.000000e+00, i1 true), !dbg !48
  %431 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %294, float %296, float 1.000000e+00, i1 false), !dbg !48
  %432 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %431, float %298, float %300, float 1.000000e+00, i1 true), !dbg !48
  %433 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %302, float %304, float 1.000000e+00, i1 false), !dbg !48
  %434 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %433, float %306, float %308, float 1.000000e+00, i1 true), !dbg !48
  %435 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %310, float %312, float 1.000000e+00, i1 false), !dbg !48
  %436 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %435, float %314, float %316, float 1.000000e+00, i1 true), !dbg !48
  %437 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %318, float %320, float 1.000000e+00, i1 false), !dbg !48
  %438 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %437, float %322, float %324, float 1.000000e+00, i1 true), !dbg !48
  %439 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %326, float %328, float 1.000000e+00, i1 false), !dbg !48
  %440 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %439, float %330, float %332, float 1.000000e+00, i1 true), !dbg !48
  %441 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %334, float %336, float 1.000000e+00, i1 false), !dbg !48
  %442 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %441, float %338, float %340, float 1.000000e+00, i1 true), !dbg !48
  %443 = bitcast <2 x i16> %428 to i32, !dbg !48
  %444 = bitcast <2 x i16> %432 to i32, !dbg !48
  %445 = bitcast <2 x i16> %430 to i32, !dbg !48
  %446 = bitcast <2 x i16> %434 to i32, !dbg !48
  %447 = bitcast <2 x i16> %436 to i32, !dbg !48
  %448 = bitcast <2 x i16> %440 to i32, !dbg !48
  %449 = bitcast <2 x i16> %438 to i32, !dbg !48
  %450 = bitcast <2 x i16> %442 to i32, !dbg !48
  %451 = tail call { i32, i32 } @llvm.amdgcn.permlane32.swap(i32 %443, i32 %444, i1 false, i1 false), !dbg !48
  %452 = extractvalue { i32, i32 } %451, 0, !dbg !48
  %453 = extractvalue { i32, i32 } %451, 1, !dbg !48
  %454 = tail call { i32, i32 } @llvm.amdgcn.permlane32.swap(i32 %445, i32 %446, i1 false, i1 false), !dbg !48
  %455 = extractvalue { i32, i32 } %454, 0, !dbg !48
  %456 = extractvalue { i32, i32 } %454, 1, !dbg !48
  %457 = tail call { i32, i32 } @llvm.amdgcn.permlane32.swap(i32 %447, i32 %448, i1 false, i1 false), !dbg !48
  %458 = extractvalue { i32, i32 } %457, 0, !dbg !48
  %459 = extractvalue { i32, i32 } %457, 1, !dbg !48
  %460 = tail call { i32, i32 } @llvm.amdgcn.permlane32.swap(i32 %449, i32 %450, i1 false, i1 false), !dbg !48
  %461 = extractvalue { i32, i32 } %460, 0, !dbg !48
  %462 = extractvalue { i32, i32 } %460, 1, !dbg !48
  %463 = bitcast i32 %452 to <4 x i8>, !dbg !48
  %464 = bitcast i32 %453 to <4 x i8>, !dbg !48
  %465 = bitcast i32 %455 to <4 x i8>, !dbg !48
  %466 = shufflevector <4 x i8> %465, <4 x i8> poison, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !48
  %467 = bitcast i32 %456 to <4 x i8>, !dbg !48
  %468 = shufflevector <4 x i8> %467, <4 x i8> poison, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !48
  %469 = bitcast i32 %458 to <4 x i8>, !dbg !48
  %470 = shufflevector <4 x i8> %469, <4 x i8> poison, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !48
  %471 = bitcast i32 %459 to <4 x i8>, !dbg !48
  %472 = shufflevector <4 x i8> %471, <4 x i8> poison, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !48
  %473 = bitcast i32 %461 to <4 x i8>, !dbg !48
  %474 = shufflevector <4 x i8> %473, <4 x i8> poison, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !48
  %475 = bitcast i32 %462 to <4 x i8>, !dbg !48
  %476 = shufflevector <4 x i8> %475, <4 x i8> poison, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !48
  %477 = shufflevector <4 x i8> %463, <4 x i8> %464, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %478 = shufflevector <32 x i8> %477, <32 x i8> %466, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 32, i32 33, i32 34, i32 35, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %479 = shufflevector <32 x i8> %478, <32 x i8> %468, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 32, i32 33, i32 34, i32 35, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %480 = shufflevector <32 x i8> %479, <32 x i8> %470, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 32, i32 33, i32 34, i32 35, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %481 = shufflevector <32 x i8> %480, <32 x i8> %472, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 32, i32 33, i32 34, i32 35, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %482 = shufflevector <32 x i8> %481, <32 x i8> %474, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 32, i32 33, i32 34, i32 35, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %483 = shufflevector <32 x i8> %482, <32 x i8> %476, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 32, i32 33, i32 34, i32 35>, !dbg !49
  %484 = bitcast <32 x i8> %483 to <8 x i32>, !dbg !49
  %485 = shufflevector <16 x i8> %423, <16 x i8> %425, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>, !dbg !49
  %486 = bitcast <32 x i8> %485 to <8 x i32>, !dbg !49
  %487 = shufflevector <16 x i8> %424, <16 x i8> %426, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>, !dbg !49
  %488 = bitcast <32 x i8> %487 to <8 x i32>, !dbg !49
  %489 = shufflevector <2 x float> %402, <2 x float> %403, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %490 = shufflevector <2 x float> %404, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %491 = shufflevector <16 x float> %489, <16 x float> %490, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %492 = shufflevector <2 x float> %405, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %493 = shufflevector <16 x float> %491, <16 x float> %492, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 16, i32 17, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %494 = shufflevector <2 x float> %406, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %495 = shufflevector <16 x float> %493, <16 x float> %494, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %496 = shufflevector <2 x float> %407, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %497 = shufflevector <16 x float> %495, <16 x float> %496, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 16, i32 17, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %498 = shufflevector <2 x float> %408, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %499 = shufflevector <16 x float> %497, <16 x float> %498, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 16, i32 17, i32 poison, i32 poison>, !dbg !49
  %500 = shufflevector <2 x float> %409, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %501 = shufflevector <16 x float> %499, <16 x float> %500, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 16, i32 17>, !dbg !49
  %502 = tail call <16 x float> @llvm.amdgcn.mfma.scale.f32.32x32x64.f8f6f4.v8i32.v8i32(<8 x i32> %486, <8 x i32> %484, <16 x float> %501, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0), !dbg !49
  %503 = shufflevector <2 x float> %410, <2 x float> %411, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %504 = shufflevector <2 x float> %412, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %505 = shufflevector <16 x float> %503, <16 x float> %504, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 16, i32 17, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %506 = shufflevector <2 x float> %413, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %507 = shufflevector <16 x float> %505, <16 x float> %506, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 16, i32 17, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %508 = shufflevector <2 x float> %414, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %509 = shufflevector <16 x float> %507, <16 x float> %508, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 16, i32 17, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %510 = shufflevector <2 x float> %415, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %511 = shufflevector <16 x float> %509, <16 x float> %510, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 16, i32 17, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %512 = shufflevector <2 x float> %416, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %513 = shufflevector <16 x float> %511, <16 x float> %512, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 16, i32 17, i32 poison, i32 poison>, !dbg !49
  %514 = shufflevector <2 x float> %417, <2 x float> poison, <16 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !49
  %515 = shufflevector <16 x float> %513, <16 x float> %514, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 16, i32 17>, !dbg !49
  %516 = tail call <16 x float> @llvm.amdgcn.mfma.scale.f32.32x32x64.f8f6f4.v8i32.v8i32(<8 x i32> %488, <8 x i32> %484, <16 x float> %515, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0), !dbg !49
  %517 = fmul float %119, %342, !dbg !50
  %518 = fadd float %399, %517, !dbg !50
  %519 = add i32 %117, 64, !dbg !51
  %520 = add i32 %120, 64, !dbg !36
  %521 = icmp slt i32 %520, %8, !dbg !36
  %522 = shufflevector <16 x float> %516, <16 x float> poison, <2 x i32> <i32 0, i32 1>
  %523 = shufflevector <16 x float> %516, <16 x float> poison, <2 x i32> <i32 2, i32 3>
  %524 = shufflevector <16 x float> %516, <16 x float> poison, <2 x i32> <i32 4, i32 5>
  %525 = shufflevector <16 x float> %516, <16 x float> poison, <2 x i32> <i32 6, i32 7>
  %526 = shufflevector <16 x float> %516, <16 x float> poison, <2 x i32> <i32 8, i32 9>
  %527 = shufflevector <16 x float> %516, <16 x float> poison, <2 x i32> <i32 10, i32 11>
  %528 = shufflevector <16 x float> %516, <16 x float> poison, <2 x i32> <i32 12, i32 13>
  %529 = shufflevector <16 x float> %516, <16 x float> poison, <2 x i32> <i32 14, i32 15>
  %530 = shufflevector <16 x float> %502, <16 x float> poison, <2 x i32> <i32 0, i32 1>
  %531 = shufflevector <16 x float> %502, <16 x float> poison, <2 x i32> <i32 2, i32 3>
  %532 = shufflevector <16 x float> %502, <16 x float> poison, <2 x i32> <i32 4, i32 5>
  %533 = shufflevector <16 x float> %502, <16 x float> poison, <2 x i32> <i32 6, i32 7>
  %534 = shufflevector <16 x float> %502, <16 x float> poison, <2 x i32> <i32 8, i32 9>
  %535 = shufflevector <16 x float> %502, <16 x float> poison, <2 x i32> <i32 10, i32 11>
  %536 = shufflevector <16 x float> %502, <16 x float> poison, <2 x i32> <i32 12, i32 13>
  %537 = shufflevector <16 x float> %502, <16 x float> poison, <2 x i32> <i32 14, i32 15>
  br i1 %521, label %116, label %._crit_edge.loopexit, !dbg !36

._crit_edge.loopexit:                             ; preds = %116
  %538 = extractelement <16 x float> %516, i64 15, !dbg !49
  %539 = extractelement <16 x float> %516, i64 14, !dbg !49
  %540 = extractelement <16 x float> %516, i64 13, !dbg !49
  %541 = extractelement <16 x float> %516, i64 12, !dbg !49
  %542 = extractelement <16 x float> %516, i64 11, !dbg !49
  %543 = extractelement <16 x float> %516, i64 10, !dbg !49
  %544 = extractelement <16 x float> %516, i64 9, !dbg !49
  %545 = extractelement <16 x float> %516, i64 8, !dbg !49
  %546 = extractelement <16 x float> %516, i64 7, !dbg !49
  %547 = extractelement <16 x float> %516, i64 6, !dbg !49
  %548 = extractelement <16 x float> %516, i64 5, !dbg !49
  %549 = extractelement <16 x float> %516, i64 4, !dbg !49
  %550 = extractelement <16 x float> %516, i64 3, !dbg !49
  %551 = extractelement <16 x float> %516, i64 2, !dbg !49
  %552 = extractelement <16 x float> %516, i64 1, !dbg !49
  %553 = extractelement <16 x float> %516, i64 0, !dbg !49
  %554 = extractelement <16 x float> %502, i64 15, !dbg !49
  %555 = extractelement <16 x float> %502, i64 14, !dbg !49
  %556 = extractelement <16 x float> %502, i64 13, !dbg !49
  %557 = extractelement <16 x float> %502, i64 12, !dbg !49
  %558 = extractelement <16 x float> %502, i64 11, !dbg !49
  %559 = extractelement <16 x float> %502, i64 10, !dbg !49
  %560 = extractelement <16 x float> %502, i64 9, !dbg !49
  %561 = extractelement <16 x float> %502, i64 8, !dbg !49
  %562 = extractelement <16 x float> %502, i64 7, !dbg !49
  %563 = extractelement <16 x float> %502, i64 6, !dbg !49
  %564 = extractelement <16 x float> %502, i64 5, !dbg !49
  %565 = extractelement <16 x float> %502, i64 4, !dbg !49
  %566 = extractelement <16 x float> %502, i64 3, !dbg !49
  %567 = extractelement <16 x float> %502, i64 2, !dbg !49
  %568 = extractelement <16 x float> %502, i64 1, !dbg !49
  %569 = extractelement <16 x float> %502, i64 0, !dbg !49
  br label %._crit_edge, !dbg !32

._crit_edge:                                      ; preds = %._crit_edge.loopexit, %11
  %570 = phi float [ 0.000000e+00, %11 ], [ %569, %._crit_edge.loopexit ], !dbg !52
  %571 = phi float [ 0.000000e+00, %11 ], [ %568, %._crit_edge.loopexit ], !dbg !52
  %572 = phi float [ 0.000000e+00, %11 ], [ %567, %._crit_edge.loopexit ], !dbg !52
  %573 = phi float [ 0.000000e+00, %11 ], [ %566, %._crit_edge.loopexit ], !dbg !52
  %574 = phi float [ 0.000000e+00, %11 ], [ %565, %._crit_edge.loopexit ], !dbg !52
  %575 = phi float [ 0.000000e+00, %11 ], [ %564, %._crit_edge.loopexit ], !dbg !52
  %576 = phi float [ 0.000000e+00, %11 ], [ %563, %._crit_edge.loopexit ], !dbg !52
  %577 = phi float [ 0.000000e+00, %11 ], [ %562, %._crit_edge.loopexit ], !dbg !52
  %578 = phi float [ 0.000000e+00, %11 ], [ %561, %._crit_edge.loopexit ], !dbg !52
  %579 = phi float [ 0.000000e+00, %11 ], [ %560, %._crit_edge.loopexit ], !dbg !52
  %580 = phi float [ 0.000000e+00, %11 ], [ %559, %._crit_edge.loopexit ], !dbg !52
  %581 = phi float [ 0.000000e+00, %11 ], [ %558, %._crit_edge.loopexit ], !dbg !52
  %582 = phi float [ 0.000000e+00, %11 ], [ %557, %._crit_edge.loopexit ], !dbg !52
  %583 = phi float [ 0.000000e+00, %11 ], [ %556, %._crit_edge.loopexit ], !dbg !52
  %584 = phi float [ 0.000000e+00, %11 ], [ %555, %._crit_edge.loopexit ], !dbg !52
  %585 = phi float [ 0.000000e+00, %11 ], [ %554, %._crit_edge.loopexit ], !dbg !52
  %586 = phi float [ 0.000000e+00, %11 ], [ %553, %._crit_edge.loopexit ], !dbg !52
  %587 = phi float [ 0.000000e+00, %11 ], [ %552, %._crit_edge.loopexit ], !dbg !52
  %588 = phi float [ 0.000000e+00, %11 ], [ %551, %._crit_edge.loopexit ], !dbg !52
  %589 = phi float [ 0.000000e+00, %11 ], [ %550, %._crit_edge.loopexit ], !dbg !52
  %590 = phi float [ 0.000000e+00, %11 ], [ %549, %._crit_edge.loopexit ], !dbg !52
  %591 = phi float [ 0.000000e+00, %11 ], [ %548, %._crit_edge.loopexit ], !dbg !52
  %592 = phi float [ 0.000000e+00, %11 ], [ %547, %._crit_edge.loopexit ], !dbg !52
  %593 = phi float [ 0.000000e+00, %11 ], [ %546, %._crit_edge.loopexit ], !dbg !52
  %594 = phi float [ 0.000000e+00, %11 ], [ %545, %._crit_edge.loopexit ], !dbg !52
  %595 = phi float [ 0.000000e+00, %11 ], [ %544, %._crit_edge.loopexit ], !dbg !52
  %596 = phi float [ 0.000000e+00, %11 ], [ %543, %._crit_edge.loopexit ], !dbg !52
  %597 = phi float [ 0.000000e+00, %11 ], [ %542, %._crit_edge.loopexit ], !dbg !52
  %598 = phi float [ 0.000000e+00, %11 ], [ %541, %._crit_edge.loopexit ], !dbg !52
  %599 = phi float [ 0.000000e+00, %11 ], [ %540, %._crit_edge.loopexit ], !dbg !52
  %600 = phi float [ 0.000000e+00, %11 ], [ %539, %._crit_edge.loopexit ], !dbg !52
  %601 = phi float [ 0.000000e+00, %11 ], [ %538, %._crit_edge.loopexit ], !dbg !52
  %.lcssa3 = phi float [ 1.000000e+00, %11 ], [ %518, %._crit_edge.loopexit ], !dbg !52
  %.lcssa = phi float [ -inf, %11 ], [ %226, %._crit_edge.loopexit ], !dbg !52
  %602 = lshr exact i32 %14, 1, !dbg !32
  %603 = or disjoint i32 %602, %27, !dbg !32
  %604 = zext nneg i32 %603 to i64, !dbg !34
  %605 = add nsw i64 %31, %604, !dbg !34
  %606 = icmp ult i64 %605, %19, !dbg !34
  %607 = lshr exact i32 %36, 3, !dbg !34
  %608 = or disjoint i32 %607, 56, !dbg !34
  %609 = zext nneg i32 %608 to i64, !dbg !34
  %610 = or disjoint i32 %607, 48, !dbg !34
  %611 = zext nneg i32 %610 to i64, !dbg !34
  %612 = or disjoint i32 %607, 40, !dbg !34
  %613 = zext nneg i32 %612 to i64, !dbg !34
  %614 = or disjoint i32 %607, 32, !dbg !34
  %615 = zext nneg i32 %614 to i64, !dbg !34
  %616 = or disjoint i32 %607, 24, !dbg !34
  %617 = zext nneg i32 %616 to i64, !dbg !34
  %618 = or disjoint i32 %607, 16, !dbg !34
  %619 = zext nneg i32 %618 to i64, !dbg !34
  %620 = or disjoint i32 %607, 8, !dbg !34
  %621 = zext nneg i32 %620 to i64, !dbg !34
  %622 = zext nneg i32 %607 to i64, !dbg !34
  %623 = tail call noundef float @llvm.log2.f32(float %.lcssa3), !dbg !53
  %624 = fadd float %.lcssa, %623, !dbg !54
  %625 = fdiv float %570, %.lcssa3, !dbg !55
  %626 = fdiv float %571, %.lcssa3, !dbg !55
  %627 = fdiv float %572, %.lcssa3, !dbg !55
  %628 = fdiv float %573, %.lcssa3, !dbg !55
  %629 = fdiv float %574, %.lcssa3, !dbg !55
  %630 = fdiv float %575, %.lcssa3, !dbg !55
  %631 = fdiv float %576, %.lcssa3, !dbg !55
  %632 = fdiv float %577, %.lcssa3, !dbg !55
  %633 = fdiv float %578, %.lcssa3, !dbg !55
  %634 = fdiv float %579, %.lcssa3, !dbg !55
  %635 = fdiv float %580, %.lcssa3, !dbg !55
  %636 = fdiv float %581, %.lcssa3, !dbg !55
  %637 = fdiv float %582, %.lcssa3, !dbg !55
  %638 = fdiv float %583, %.lcssa3, !dbg !55
  %639 = fdiv float %584, %.lcssa3, !dbg !55
  %640 = fdiv float %585, %.lcssa3, !dbg !55
  %641 = fdiv float %586, %.lcssa3, !dbg !55
  %642 = fdiv float %587, %.lcssa3, !dbg !55
  %643 = fdiv float %588, %.lcssa3, !dbg !55
  %644 = fdiv float %589, %.lcssa3, !dbg !55
  %645 = fdiv float %590, %.lcssa3, !dbg !55
  %646 = fdiv float %591, %.lcssa3, !dbg !55
  %647 = fdiv float %592, %.lcssa3, !dbg !55
  %648 = fdiv float %593, %.lcssa3, !dbg !55
  %649 = fdiv float %594, %.lcssa3, !dbg !55
  %650 = fdiv float %595, %.lcssa3, !dbg !55
  %651 = fdiv float %596, %.lcssa3, !dbg !55
  %652 = fdiv float %597, %.lcssa3, !dbg !55
  %653 = fdiv float %598, %.lcssa3, !dbg !55
  %654 = fdiv float %599, %.lcssa3, !dbg !55
  %655 = fdiv float %600, %.lcssa3, !dbg !55
  %656 = fdiv float %601, %.lcssa3, !dbg !55
  %657 = add i32 %24, %603, !dbg !56
  %658 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %1, i16 0, i32 2147483646, i32 159744), !dbg !24
  %659 = icmp eq i32 %36, 0, !dbg !24
  %660 = shl i32 %657, 2, !dbg !24
  %661 = select i1 %659, i32 %660, i32 -2147483648, !dbg !24
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.f32(float %624, ptr addrspace(8) %658, i32 %661, i32 0, i32 0), !dbg !24
  %662 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %625, float %626, float 1.000000e+00, i1 false), !dbg !57
  %663 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %662, float %627, float %628, float 1.000000e+00, i1 true), !dbg !57
  %664 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %629, float %630, float 1.000000e+00, i1 false), !dbg !57
  %665 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %664, float %631, float %632, float 1.000000e+00, i1 true), !dbg !57
  %666 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %633, float %634, float 1.000000e+00, i1 false), !dbg !57
  %667 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %666, float %635, float %636, float 1.000000e+00, i1 true), !dbg !57
  %668 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %637, float %638, float 1.000000e+00, i1 false), !dbg !57
  %669 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %668, float %639, float %640, float 1.000000e+00, i1 true), !dbg !57
  %670 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %641, float %642, float 1.000000e+00, i1 false), !dbg !57
  %671 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %670, float %643, float %644, float 1.000000e+00, i1 true), !dbg !57
  %672 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %645, float %646, float 1.000000e+00, i1 false), !dbg !57
  %673 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %672, float %647, float %648, float 1.000000e+00, i1 true), !dbg !57
  %674 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %649, float %650, float 1.000000e+00, i1 false), !dbg !57
  %675 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %674, float %651, float %652, float 1.000000e+00, i1 true), !dbg !57
  %676 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> undef, float %653, float %654, float 1.000000e+00, i1 false), !dbg !57
  %677 = tail call <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16> %676, float %655, float %656, float 1.000000e+00, i1 true), !dbg !57
  %678 = shl nuw nsw i64 %604, 6, !dbg !58
  %679 = or disjoint i64 %40, %622, !dbg !58
  %680 = add nsw i64 %679, %678, !dbg !58
  %681 = or disjoint i64 %40, %621, !dbg !58
  %682 = add nsw i64 %681, %678, !dbg !58
  %683 = or disjoint i64 %40, %619, !dbg !58
  %684 = add nsw i64 %683, %678, !dbg !58
  %685 = or disjoint i64 %40, %617, !dbg !58
  %686 = add nsw i64 %685, %678, !dbg !58
  %687 = or disjoint i64 %40, %615, !dbg !58
  %688 = add nsw i64 %687, %678, !dbg !58
  %689 = or disjoint i64 %40, %613, !dbg !58
  %690 = add nsw i64 %689, %678, !dbg !58
  %691 = or disjoint i64 %40, %611, !dbg !58
  %692 = add nsw i64 %691, %678, !dbg !58
  %693 = or disjoint i64 %40, %609, !dbg !58
  %694 = add nsw i64 %693, %678, !dbg !58
  %695 = trunc i64 %680 to i32, !dbg !58
  %696 = trunc i64 %682 to i32, !dbg !58
  %697 = trunc i64 %684 to i32, !dbg !58
  %698 = trunc i64 %686 to i32, !dbg !58
  %699 = trunc i64 %688 to i32, !dbg !58
  %700 = trunc i64 %690 to i32, !dbg !58
  %701 = trunc i64 %692 to i32, !dbg !58
  %702 = trunc i64 %694 to i32, !dbg !58
  %703 = tail call ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) %7, i16 0, i32 2147483646, i32 159744), !dbg !58
  %704 = bitcast <2 x i16> %663 to i32, !dbg !58
  %705 = select i1 %606, i32 %695, i32 -2147483648, !dbg !58
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.i32(i32 %704, ptr addrspace(8) %703, i32 %705, i32 0, i32 0), !dbg !58
  %706 = bitcast <2 x i16> %665 to i32, !dbg !58
  %707 = select i1 %606, i32 %696, i32 -2147483648, !dbg !58
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.i32(i32 %706, ptr addrspace(8) %703, i32 %707, i32 0, i32 0), !dbg !58
  %708 = bitcast <2 x i16> %667 to i32, !dbg !58
  %709 = select i1 %606, i32 %697, i32 -2147483648, !dbg !58
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.i32(i32 %708, ptr addrspace(8) %703, i32 %709, i32 0, i32 0), !dbg !58
  %710 = bitcast <2 x i16> %669 to i32, !dbg !58
  %711 = select i1 %606, i32 %698, i32 -2147483648, !dbg !58
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.i32(i32 %710, ptr addrspace(8) %703, i32 %711, i32 0, i32 0), !dbg !58
  %712 = bitcast <2 x i16> %671 to i32, !dbg !58
  %713 = select i1 %606, i32 %699, i32 -2147483648, !dbg !58
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.i32(i32 %712, ptr addrspace(8) %703, i32 %713, i32 0, i32 0), !dbg !58
  %714 = bitcast <2 x i16> %673 to i32, !dbg !58
  %715 = select i1 %606, i32 %700, i32 -2147483648, !dbg !58
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.i32(i32 %714, ptr addrspace(8) %703, i32 %715, i32 0, i32 0), !dbg !58
  %716 = bitcast <2 x i16> %675 to i32, !dbg !58
  %717 = select i1 %606, i32 %701, i32 -2147483648, !dbg !58
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.i32(i32 %716, ptr addrspace(8) %703, i32 %717, i32 0, i32 0), !dbg !58
  %718 = bitcast <2 x i16> %677 to i32, !dbg !58
  %719 = select i1 %606, i32 %702, i32 -2147483648, !dbg !58
  tail call void @llvm.amdgcn.raw.ptr.buffer.store.i32(i32 %718, ptr addrspace(8) %703, i32 %719, i32 0, i32 0), !dbg !58
  ret void, !dbg !23
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.setreg(i32 immarg, i32) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x() #2

; Function Attrs: convergent nocallback nocreateundeforpoison nofree nounwind willreturn memory(none)
declare i32 @llvm.amdgcn.readfirstlane.i32(i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef i32 @llvm.amdgcn.workgroup.id.x() #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef i32 @llvm.amdgcn.workgroup.id.y() #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <4 x i32> @llvm.amdgcn.raw.ptr.buffer.load.v4i32(ptr addrspace(8) readonly captures(none), i32, i32, i32 immarg) #4

; Function Attrs: convergent nocallback nofree nounwind willreturn
declare void @llvm.amdgcn.s.barrier() #5

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.amdgcn.raw.ptr.buffer.store.f32(float, ptr addrspace(8) writeonly captures(none), i32, i32, i32 immarg) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i16> @llvm.amdgcn.cvt.scalef32.pk.bf8.f32(<2 x i16>, float, float, float, i1 immarg) #7

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.amdgcn.raw.ptr.buffer.store.i32(i32, ptr addrspace(8) writeonly captures(none), i32, i32, i32 immarg) #6

; Function Attrs: convergent nocallback nocreateundeforpoison nofree nosync nounwind willreturn memory(none)
declare <16 x float> @llvm.amdgcn.mfma.scale.f32.32x32x64.f8f6f4.v8i32.v8i32(<8 x i32>, <8 x i32>, <16 x float>, i32 immarg, i32 immarg, i32 immarg, i32, i32 immarg, i32) #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.maxnum.f32(float, float) #7

; Function Attrs: convergent nocallback nofree nounwind willreturn memory(none)
declare { i32, i32 } @llvm.amdgcn.permlane32.swap(i32, i32, i1 immarg, i1 immarg) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.exp2.f32(float) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.log2.f32(float) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(8) @llvm.amdgcn.make.buffer.rsrc.p8.p1.i32(ptr addrspace(1) readnone, i16, i32, i32) #7

attributes #0 = { norecurse nounwind denormal_fpenv(float: preservesign) "amdgpu-agpr-alloc"="0" "amdgpu-cluster-dims"="1,1,1" "amdgpu-flat-work-group-size"="1,256" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "amdgpu-waves-per-eu"="3,3" "uniform-work-group-size" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { convergent nocallback nocreateundeforpoison nofree nounwind willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #5 = { convergent nocallback nofree nounwind willreturn }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { convergent nocallback nocreateundeforpoison nofree nosync nounwind willreturn memory(none) }
attributes #9 = { convergent nocallback nofree nounwind willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "triton", isOptimized: true, runtimeVersion: 0, emissionKind: LineTablesOnly)
!1 = !DIFile(filename: "06-fused-attention.py", directory: "/home/plotfi/TRITON_AMD/triton/python/tutorials")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"amdhsa_code_object_version", i32 500}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 0}
!6 = distinct !DISubprogram(name: "_attn_fwd", linkageName: "_attn_fwd", scope: !1, file: !1, line: 177, type: !15, scopeLine: 177, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!7 = distinct !DILexicalBlockFile(scope: !6, file: !1, discriminator: 0)
!8 = distinct !DILexicalBlockFile(scope: !6, file: !18, discriminator: 0)
!9 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "pointer", baseType: !9, size: 64, dwarfAddressSpace: 1)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIBasicType(name: "unknown_type", encoding: DW_ATE_signed)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "pointer", baseType: !12, size: 64, dwarfAddressSpace: 1)
!14 = !{null, !9, !10, !11, !11, !13, !13, !13, !13, !11, !13, !13}
!15 = !DISubroutineType(cc: DW_CC_normal, types: !14)
!16 = !DILocation(line: 226, column: 25, scope: !7)
!17 = !{!"amdgpu-synchronize-as", !"local"}
!18 = !DIFile(filename: "standard.py", directory: "/home/plotfi/TRITON_AMD/triton/python/triton/language")
!19 = !DILocation(line: 78, column: 36, scope: !7, inlinedAt: !16)
!20 = !DILocation(line: 228, column: 17, scope: !8, inlinedAt: !19)
!21 = !DILocation(line: 83, column: 16, scope: !7, inlinedAt: !16)
!22 = !DILocation(line: 358, column: 12, scope: !8, inlinedAt: !21)
!23 = !DILocation(line: 177, column: 1, scope: !6)
!24 = !DILocation(line: 244, column: 5, scope: !6)
!25 = !DILocation(line: 96, column: 17, scope: !7, inlinedAt: !16)
!26 = !DILocation(line: 189, column: 15, scope: !6)
!27 = !DILocation(line: 190, column: 14, scope: !6)
!28 = !DILocation(line: 194, column: 13, scope: !6)
!29 = !DILocation(line: 198, column: 57, scope: !6)
!30 = !DILocation(line: 209, column: 30, scope: !6)
!31 = !DILocation(line: 209, column: 19, scope: !6)
!32 = !DILocation(line: 211, column: 34, scope: !6)
!33 = !DILocation(line: 219, column: 5, scope: !6)
!34 = !DILocation(line: 221, column: 9, scope: !6)
!35 = !DILocation(line: 96, column: 30, scope: !7, inlinedAt: !16)
!36 = !DILocation(line: 67, column: 5, scope: !7, inlinedAt: !16)
!37 = !DILocation(line: 79, column: 18, scope: !7, inlinedAt: !16)
!38 = !DILocation(line: 64, column: 17, scope: !7, inlinedAt: !16)
!39 = !DILocation(line: 70, column: 13, scope: !7, inlinedAt: !16)
!40 = !DILocation(line: 71, column: 14, scope: !7, inlinedAt: !16)
!41 = !DILocation(line: 176, column: 12, scope: !8, inlinedAt: !20)
!42 = !DILocation(line: 78, column: 20, scope: !7, inlinedAt: !16)
!43 = !DILocation(line: 80, column: 13, scope: !7, inlinedAt: !16)
!44 = !DILocation(line: 82, column: 30, scope: !7, inlinedAt: !16)
!45 = !DILocation(line: 82, column: 17, scope: !7, inlinedAt: !16)
!46 = !DILocation(line: 331, column: 12, scope: !8, inlinedAt: !22)
!47 = !DILocation(line: 93, column: 19, scope: !7, inlinedAt: !16)
!48 = !DILocation(line: 99, column: 13, scope: !7, inlinedAt: !16)
!49 = !DILocation(line: 101, column: 15, scope: !7, inlinedAt: !16)
!50 = !DILocation(line: 104, column: 15, scope: !7, inlinedAt: !16)
!51 = !DILocation(line: 106, column: 9, scope: !7, inlinedAt: !16)
!52 = !DILocation(line: 226, column: 25, scope: !6)
!53 = !DILocation(line: 241, column: 12, scope: !6)
!54 = !DILocation(line: 241, column: 5, scope: !6)
!55 = !DILocation(line: 242, column: 11, scope: !6)
!56 = !DILocation(line: 243, column: 14, scope: !6)
!57 = !DILocation(line: 245, column: 36, scope: !6)
!58 = !DILocation(line: 245, column: 5, scope: !6)
