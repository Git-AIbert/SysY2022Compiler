; ModuleID = '05_arr_defn4.c'
source_filename = "05_arr_defn4.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@__const.main.a = private unnamed_addr constant [4 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] [i32 3, i32 4], [2 x i32] zeroinitializer, [2 x i32] [i32 7, i32 0]], align 4
@__const.main.c = private unnamed_addr constant [4 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] [i32 3, i32 4], [2 x i32] [i32 5, i32 6], [2 x i32] [i32 7, i32 8]], align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x [2 x i32]], align 4
  %3 = alloca i32, align 4
  %4 = alloca [4 x [2 x i32]], align 4
  %5 = alloca [4 x [2 x i32]], align 4
  %6 = alloca [4 x [2 x i32]], align 4
  %7 = alloca [4 x [2 x [1 x i32]]], align 4
  store i32 0, i32* %1, align 4
  %8 = bitcast [4 x [2 x i32]]* %2 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %8, i8* align 4 bitcast ([4 x [2 x i32]]* @__const.main.a to i8*), i32 32, i1 false)
  store i32 3, i32* %3, align 4
  %9 = bitcast [4 x [2 x i32]]* %4 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %9, i8 0, i32 32, i1 false)
  %10 = bitcast [4 x [2 x i32]]* %5 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %10, i8* align 4 bitcast ([4 x [2 x i32]]* @__const.main.c to i8*), i32 32, i1 false)
  %11 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %6, i32 0, i32 0
  %12 = getelementptr inbounds [2 x i32], [2 x i32]* %11, i32 0, i32 0
  store i32 1, i32* %12, align 4
  %13 = getelementptr inbounds i32, i32* %12, i32 1
  store i32 2, i32* %13, align 4
  %14 = getelementptr inbounds [2 x i32], [2 x i32]* %11, i32 1
  %15 = getelementptr inbounds [2 x i32], [2 x i32]* %14, i32 0, i32 0
  store i32 3, i32* %15, align 4
  %16 = getelementptr inbounds i32, i32* %15, i32 1
  %17 = getelementptr inbounds i32, i32* %15, i32 2
  br label %18

18:                                               ; preds = %18, %0
  %19 = phi i32* [ %16, %0 ], [ %20, %18 ]
  store i32 0, i32* %19, align 4
  %20 = getelementptr inbounds i32, i32* %19, i32 1
  %21 = icmp eq i32* %20, %17
  br i1 %21, label %22, label %18

22:                                               ; preds = %18
  %23 = getelementptr inbounds [2 x i32], [2 x i32]* %14, i32 1
  %24 = getelementptr inbounds [2 x i32], [2 x i32]* %23, i32 0, i32 0
  store i32 5, i32* %24, align 4
  %25 = getelementptr inbounds i32, i32* %24, i32 1
  %26 = getelementptr inbounds i32, i32* %24, i32 2
  br label %27

27:                                               ; preds = %27, %22
  %28 = phi i32* [ %25, %22 ], [ %29, %27 ]
  store i32 0, i32* %28, align 4
  %29 = getelementptr inbounds i32, i32* %28, i32 1
  %30 = icmp eq i32* %29, %26
  br i1 %30, label %31, label %27

31:                                               ; preds = %27
  %32 = getelementptr inbounds [2 x i32], [2 x i32]* %23, i32 1
  %33 = getelementptr inbounds [2 x i32], [2 x i32]* %32, i32 0, i32 0
  %34 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %2, i32 0, i32 3
  %35 = getelementptr inbounds [2 x i32], [2 x i32]* %34, i32 0, i32 0
  %36 = load i32, i32* %35, align 4
  store i32 %36, i32* %33, align 4
  %37 = getelementptr inbounds i32, i32* %33, i32 1
  store i32 8, i32* %37, align 4
  %38 = getelementptr inbounds [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %7, i32 0, i32 0
  %39 = getelementptr inbounds [2 x [1 x i32]], [2 x [1 x i32]]* %38, i32 0, i32 0
  %40 = getelementptr inbounds [1 x i32], [1 x i32]* %39, i32 0, i32 0
  %41 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %6, i32 0, i32 2
  %42 = getelementptr inbounds [2 x i32], [2 x i32]* %41, i32 0, i32 1
  %43 = load i32, i32* %42, align 4
  store i32 %43, i32* %40, align 4
  %44 = getelementptr inbounds [1 x i32], [1 x i32]* %39, i32 1
  %45 = getelementptr inbounds [1 x i32], [1 x i32]* %44, i32 0, i32 0
  %46 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %5, i32 0, i32 2
  %47 = getelementptr inbounds [2 x i32], [2 x i32]* %46, i32 0, i32 1
  %48 = load i32, i32* %47, align 4
  store i32 %48, i32* %45, align 4
  %49 = getelementptr inbounds [2 x [1 x i32]], [2 x [1 x i32]]* %38, i32 1
  %50 = getelementptr inbounds [2 x [1 x i32]], [2 x [1 x i32]]* %49, i32 0, i32 0
  %51 = getelementptr inbounds [1 x i32], [1 x i32]* %50, i32 0, i32 0
  store i32 3, i32* %51, align 4
  %52 = getelementptr inbounds [1 x i32], [1 x i32]* %50, i32 1
  %53 = getelementptr inbounds [1 x i32], [1 x i32]* %52, i32 0, i32 0
  store i32 4, i32* %53, align 4
  %54 = getelementptr inbounds [2 x [1 x i32]], [2 x [1 x i32]]* %49, i32 1
  %55 = getelementptr inbounds [2 x [1 x i32]], [2 x [1 x i32]]* %54, i32 0, i32 0
  %56 = getelementptr inbounds [1 x i32], [1 x i32]* %55, i32 0, i32 0
  store i32 5, i32* %56, align 4
  %57 = getelementptr inbounds [1 x i32], [1 x i32]* %55, i32 1
  %58 = getelementptr inbounds [1 x i32], [1 x i32]* %57, i32 0, i32 0
  store i32 6, i32* %58, align 4
  %59 = getelementptr inbounds [2 x [1 x i32]], [2 x [1 x i32]]* %54, i32 1
  %60 = getelementptr inbounds [2 x [1 x i32]], [2 x [1 x i32]]* %59, i32 0, i32 0
  %61 = getelementptr inbounds [1 x i32], [1 x i32]* %60, i32 0, i32 0
  store i32 7, i32* %61, align 4
  %62 = getelementptr inbounds [1 x i32], [1 x i32]* %60, i32 1
  %63 = getelementptr inbounds [1 x i32], [1 x i32]* %62, i32 0, i32 0
  store i32 8, i32* %63, align 4
  %64 = getelementptr inbounds [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %7, i32 0, i32 3
  %65 = getelementptr inbounds [2 x [1 x i32]], [2 x [1 x i32]]* %64, i32 0, i32 1
  %66 = getelementptr inbounds [1 x i32], [1 x i32]* %65, i32 0, i32 0
  %67 = load i32, i32* %66, align 4
  %68 = getelementptr inbounds [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %7, i32 0, i32 0
  %69 = getelementptr inbounds [2 x [1 x i32]], [2 x [1 x i32]]* %68, i32 0, i32 0
  %70 = getelementptr inbounds [1 x i32], [1 x i32]* %69, i32 0, i32 0
  %71 = load i32, i32* %70, align 4
  %72 = add nsw i32 %67, %71
  %73 = getelementptr inbounds [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %7, i32 0, i32 0
  %74 = getelementptr inbounds [2 x [1 x i32]], [2 x [1 x i32]]* %73, i32 0, i32 1
  %75 = getelementptr inbounds [1 x i32], [1 x i32]* %74, i32 0, i32 0
  %76 = load i32, i32* %75, align 4
  %77 = add nsw i32 %72, %76
  %78 = getelementptr inbounds [4 x [2 x i32]], [4 x [2 x i32]]* %6, i32 0, i32 3
  %79 = getelementptr inbounds [2 x i32], [2 x i32]* %78, i32 0, i32 0
  %80 = load i32, i32* %79, align 4
  %81 = add nsw i32 %77, %80
  ret i32 %81
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i32(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i32, i1 immarg) #1

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i32(i8* nocapture writeonly, i8, i32, i1 immarg) #2

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { argmemonly nofree nounwind willreturn }
attributes #2 = { argmemonly nofree nounwind willreturn writeonly }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"min_enum_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"Homebrew clang version 13.0.1"}
