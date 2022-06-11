; ModuleID = '04_arr_defn3.c'
source_filename = "04_arr_defn3.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@__const.main.b = private unnamed_addr constant [4 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] [i32 3, i32 4], [2 x i32] [i32 5, i32 6], [2 x i32] [i32 7, i32 8]], align 4
@__const.main.c = private unnamed_addr constant [4 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] [i32 3, i32 4], [2 x i32] [i32 5, i32 6], [2 x i32] [i32 7, i32 8]], align 4
@__const.main.d = private unnamed_addr constant [4 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] [i32 3, i32 0], [2 x i32] [i32 5, i32 0], [2 x i32] [i32 7, i32 8]], align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x [2 x i32]], align 4
  %3 = alloca [4 x [2 x i32]], align 4
  %4 = alloca [4 x [2 x i32]], align 4
  %5 = alloca [4 x [2 x i32]], align 4
  %6 = alloca [4 x [2 x i32]], align 4
  store i32 0, i32* %1, align 4
  %7 = bitcast [4 x [2 x i32]]* %2 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %7, i8 0, i32 32, i1 false)
  %8 = bitcast [4 x [2 x i32]]* %3 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %8, i8* align 4 bitcast ([4 x [2 x i32]]* @__const.main.b to i8*), i32 32, i1 false)
  %9 = bitcast [4 x [2 x i32]]* %4 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %9, i8* align 4 bitcast ([4 x [2 x i32]]* @__const.main.c to i8*), i32 32, i1 false)
  %10 = bitcast [4 x [2 x i32]]* %5 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %10, i8* align 4 bitcast ([4 x [2 x i32]]* @__const.main.d to i8*), i32 32, i1 false)
  %11 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %6, i32 0, i32 0
  %12 = getelementptr inbounds [2 x i32], [2 x i32]* %11, i32 0, i32 0
  %13 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %5, i32 0, i32 2
  %14 = getelementptr inbounds [2 x i32], [2 x i32]* %13, i32 0, i32 1
  %15 = load i32, i32* %14, align 4
  store i32 %15, i32* %12, align 4
  %16 = getelementptr inbounds i32, i32* %12, i32 1
  %17 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %4, i32 0, i32 2
  %18 = getelementptr inbounds [2 x i32], [2 x i32]* %17, i32 0, i32 1
  %19 = load i32, i32* %18, align 4
  store i32 %19, i32* %16, align 4
  %20 = getelementptr inbounds [2 x i32], [2 x i32]* %11, i32 1
  %21 = getelementptr inbounds [2 x i32], [2 x i32]* %20, i32 0, i32 0
  store i32 3, i32* %21, align 4
  %22 = getelementptr inbounds i32, i32* %21, i32 1
  store i32 4, i32* %22, align 4
  %23 = getelementptr inbounds [2 x i32], [2 x i32]* %20, i32 1
  %24 = getelementptr inbounds [2 x i32], [2 x i32]* %23, i32 0, i32 0
  store i32 5, i32* %24, align 4
  %25 = getelementptr inbounds i32, i32* %24, i32 1
  store i32 6, i32* %25, align 4
  %26 = getelementptr inbounds [2 x i32], [2 x i32]* %23, i32 1
  %27 = getelementptr inbounds [2 x i32], [2 x i32]* %26, i32 0, i32 0
  store i32 7, i32* %27, align 4
  %28 = getelementptr inbounds i32, i32* %27, i32 1
  store i32 8, i32* %28, align 4
  %29 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %6, i32 0, i32 3
  %30 = getelementptr inbounds [2 x i32], [2 x i32]* %29, i32 0, i32 1
  %31 = load i32, i32* %30, align 4
  %32 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %6, i32 0, i32 0
  %33 = getelementptr inbounds [2 x i32], [2 x i32]* %32, i32 0, i32 0
  %34 = load i32, i32* %33, align 4
  %35 = add nsw i32 %31, %34
  %36 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %6, i32 0, i32 0
  %37 = getelementptr inbounds [2 x i32], [2 x i32]* %36, i32 0, i32 1
  %38 = load i32, i32* %37, align 4
  %39 = add nsw i32 %35, %38
  %40 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %2, i32 0, i32 2
  %41 = getelementptr inbounds [2 x i32], [2 x i32]* %40, i32 0, i32 0
  %42 = load i32, i32* %41, align 4
  %43 = add nsw i32 %39, %42
  ret i32 %43
}

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i32(i8* nocapture writeonly, i8, i32, i1 immarg) #1

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i32(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i32, i1 immarg) #2

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { argmemonly nofree nounwind willreturn writeonly }
attributes #2 = { argmemonly nofree nounwind willreturn }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"min_enum_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"Homebrew clang version 13.0.1"}
