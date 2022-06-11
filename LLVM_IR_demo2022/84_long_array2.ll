; ModuleID = '84_long_array2.c'
source_filename = "84_long_array2.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@a = dso_local global [4096 x i32] zeroinitializer, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @f1(i32* %0) #0 {
  %2 = alloca i32*, align 4
  store i32* %0, i32** %2, align 4
  store i32 4000, i32* getelementptr inbounds ([4096 x i32], [4096 x i32]* @a, i32 0, i32 5), align 4
  store i32 3, i32* getelementptr inbounds ([4096 x i32], [4096 x i32]* @a, i32 0, i32 4000), align 4
  store i32 7, i32* getelementptr inbounds ([4096 x i32], [4096 x i32]* @a, i32 0, i32 4095), align 4
  %3 = load i32, i32* getelementptr inbounds ([4096 x i32], [4096 x i32]* @a, i32 0, i32 2216), align 4
  %4 = add nsw i32 %3, 9
  %5 = load i32*, i32** %2, align 4
  %6 = load i32, i32* getelementptr inbounds ([4096 x i32], [4096 x i32]* @a, i32 0, i32 4095), align 4
  %7 = getelementptr inbounds i32, i32* %5, i32 %6
  store i32 %4, i32* %7, align 4
  %8 = load i32, i32* getelementptr inbounds ([4096 x i32], [4096 x i32]* @a, i32 0, i32 5), align 4
  %9 = getelementptr inbounds [4096 x i32], [4096 x i32]* @a, i32 0, i32 %8
  %10 = load i32, i32* %9, align 4
  ret i32 %10
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x [1024 x i32]], align 4
  %3 = alloca [1024 x [4 x i32]], align 4
  store i32 0, i32* %1, align 4
  %4 = bitcast [4 x [1024 x i32]]* %2 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %4, i8 0, i32 16384, i1 false)
  %5 = bitcast i8* %4 to <{ [1024 x i32], <{ i32, [1023 x i32] }>, <{ i32, i32, [1022 x i32] }>, <{ i32, i32, i32, [1021 x i32] }> }>*
  %6 = getelementptr inbounds <{ [1024 x i32], <{ i32, [1023 x i32] }>, <{ i32, i32, [1022 x i32] }>, <{ i32, i32, i32, [1021 x i32] }> }>, <{ [1024 x i32], <{ i32, [1023 x i32] }>, <{ i32, i32, [1022 x i32] }>, <{ i32, i32, i32, [1021 x i32] }> }>* %5, i32 0, i32 1
  %7 = getelementptr inbounds <{ i32, [1023 x i32] }>, <{ i32, [1023 x i32] }>* %6, i32 0, i32 0
  store i32 1, i32* %7, align 4
  %8 = getelementptr inbounds <{ [1024 x i32], <{ i32, [1023 x i32] }>, <{ i32, i32, [1022 x i32] }>, <{ i32, i32, i32, [1021 x i32] }> }>, <{ [1024 x i32], <{ i32, [1023 x i32] }>, <{ i32, i32, [1022 x i32] }>, <{ i32, i32, i32, [1021 x i32] }> }>* %5, i32 0, i32 2
  %9 = getelementptr inbounds <{ i32, i32, [1022 x i32] }>, <{ i32, i32, [1022 x i32] }>* %8, i32 0, i32 0
  store i32 2, i32* %9, align 4
  %10 = getelementptr inbounds <{ i32, i32, [1022 x i32] }>, <{ i32, i32, [1022 x i32] }>* %8, i32 0, i32 1
  store i32 3, i32* %10, align 4
  %11 = getelementptr inbounds <{ [1024 x i32], <{ i32, [1023 x i32] }>, <{ i32, i32, [1022 x i32] }>, <{ i32, i32, i32, [1021 x i32] }> }>, <{ [1024 x i32], <{ i32, [1023 x i32] }>, <{ i32, i32, [1022 x i32] }>, <{ i32, i32, i32, [1021 x i32] }> }>* %5, i32 0, i32 3
  %12 = getelementptr inbounds <{ i32, i32, i32, [1021 x i32] }>, <{ i32, i32, i32, [1021 x i32] }>* %11, i32 0, i32 0
  store i32 4, i32* %12, align 4
  %13 = getelementptr inbounds <{ i32, i32, i32, [1021 x i32] }>, <{ i32, i32, i32, [1021 x i32] }>* %11, i32 0, i32 1
  store i32 5, i32* %13, align 4
  %14 = getelementptr inbounds <{ i32, i32, i32, [1021 x i32] }>, <{ i32, i32, i32, [1021 x i32] }>* %11, i32 0, i32 2
  store i32 6, i32* %14, align 4
  %15 = bitcast [1024 x [4 x i32]]* %3 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %15, i8 0, i32 16384, i1 false)
  %16 = bitcast i8* %15 to <{ [4 x i32], [4 x i32], [1022 x [4 x i32]] }>*
  %17 = getelementptr inbounds <{ [4 x i32], [4 x i32], [1022 x [4 x i32]] }>, <{ [4 x i32], [4 x i32], [1022 x [4 x i32]] }>* %16, i32 0, i32 0
  %18 = getelementptr inbounds [4 x i32], [4 x i32]* %17, i32 0, i32 0
  store i32 1, i32* %18, align 4
  %19 = getelementptr inbounds [4 x i32], [4 x i32]* %17, i32 0, i32 1
  store i32 2, i32* %19, align 4
  %20 = getelementptr inbounds <{ [4 x i32], [4 x i32], [1022 x [4 x i32]] }>, <{ [4 x i32], [4 x i32], [1022 x [4 x i32]] }>* %16, i32 0, i32 1
  %21 = getelementptr inbounds [4 x i32], [4 x i32]* %20, i32 0, i32 0
  store i32 3, i32* %21, align 4
  %22 = getelementptr inbounds [4 x i32], [4 x i32]* %20, i32 0, i32 1
  store i32 4, i32* %22, align 4
  %23 = getelementptr inbounds [1024 x [4 x i32]], [1024 x [4 x i32]]* %3, i32 0, i32 0
  %24 = getelementptr inbounds [4 x i32], [4 x i32]* %23, i32 0, i32 0
  %25 = call i32 @f1(i32* %24)
  %26 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %25)
  %27 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %28 = getelementptr inbounds [1024 x [4 x i32]], [1024 x [4 x i32]]* %3, i32 0, i32 2
  %29 = getelementptr inbounds [4 x i32], [4 x i32]* %28, i32 0, i32 0
  %30 = load i32, i32* %29, align 4
  ret i32 %30
}

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i32(i8* nocapture writeonly, i8, i32, i1 immarg) #1

declare dso_local i32 @putint(...) #2

declare dso_local i32 @putch(...) #2

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { argmemonly nofree nounwind willreturn writeonly }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"min_enum_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"Homebrew clang version 13.0.1"}
