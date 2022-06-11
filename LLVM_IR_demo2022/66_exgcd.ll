; ModuleID = '66_exgcd.c'
source_filename = "66_exgcd.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@__const.main.x = private unnamed_addr constant [1 x i32] [i32 1], align 4
@__const.main.y = private unnamed_addr constant [1 x i32] [i32 1], align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @exgcd(i32 %0, i32 %1, i32* %2, i32* %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32*, align 4
  %9 = alloca i32*, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store i32 %0, i32* %6, align 4
  store i32 %1, i32* %7, align 4
  store i32* %2, i32** %8, align 4
  store i32* %3, i32** %9, align 4
  %12 = load i32, i32* %7, align 4
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %20

14:                                               ; preds = %4
  %15 = load i32*, i32** %8, align 4
  %16 = getelementptr inbounds i32, i32* %15, i32 0
  store i32 1, i32* %16, align 4
  %17 = load i32*, i32** %9, align 4
  %18 = getelementptr inbounds i32, i32* %17, i32 0
  store i32 0, i32* %18, align 4
  %19 = load i32, i32* %6, align 4
  store i32 %19, i32* %5, align 4
  br label %48

20:                                               ; preds = %4
  %21 = load i32, i32* %7, align 4
  %22 = load i32, i32* %6, align 4
  %23 = load i32, i32* %7, align 4
  %24 = srem i32 %22, %23
  %25 = load i32*, i32** %8, align 4
  %26 = load i32*, i32** %9, align 4
  %27 = call i32 @exgcd(i32 %21, i32 %24, i32* %25, i32* %26)
  store i32 %27, i32* %10, align 4
  %28 = load i32*, i32** %8, align 4
  %29 = getelementptr inbounds i32, i32* %28, i32 0
  %30 = load i32, i32* %29, align 4
  store i32 %30, i32* %11, align 4
  %31 = load i32*, i32** %9, align 4
  %32 = getelementptr inbounds i32, i32* %31, i32 0
  %33 = load i32, i32* %32, align 4
  %34 = load i32*, i32** %8, align 4
  %35 = getelementptr inbounds i32, i32* %34, i32 0
  store i32 %33, i32* %35, align 4
  %36 = load i32, i32* %11, align 4
  %37 = load i32, i32* %6, align 4
  %38 = load i32, i32* %7, align 4
  %39 = sdiv i32 %37, %38
  %40 = load i32*, i32** %9, align 4
  %41 = getelementptr inbounds i32, i32* %40, i32 0
  %42 = load i32, i32* %41, align 4
  %43 = mul nsw i32 %39, %42
  %44 = sub nsw i32 %36, %43
  %45 = load i32*, i32** %9, align 4
  %46 = getelementptr inbounds i32, i32* %45, i32 0
  store i32 %44, i32* %46, align 4
  %47 = load i32, i32* %10, align 4
  store i32 %47, i32* %5, align 4
  br label %48

48:                                               ; preds = %20, %14
  %49 = load i32, i32* %5, align 4
  ret i32 %49
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca [1 x i32], align 4
  %5 = alloca [1 x i32], align 4
  store i32 0, i32* %1, align 4
  store i32 7, i32* %2, align 4
  store i32 15, i32* %3, align 4
  %6 = bitcast [1 x i32]* %4 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %6, i8* align 4 bitcast ([1 x i32]* @__const.main.x to i8*), i32 4, i1 false)
  %7 = bitcast [1 x i32]* %5 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %7, i8* align 4 bitcast ([1 x i32]* @__const.main.y to i8*), i32 4, i1 false)
  %8 = load i32, i32* %2, align 4
  %9 = load i32, i32* %3, align 4
  %10 = getelementptr inbounds [1 x i32], [1 x i32]* %4, i32 0, i32 0
  %11 = getelementptr inbounds [1 x i32], [1 x i32]* %5, i32 0, i32 0
  %12 = call i32 @exgcd(i32 %8, i32 %9, i32* %10, i32* %11)
  %13 = getelementptr inbounds [1 x i32], [1 x i32]* %4, i32 0, i32 0
  %14 = load i32, i32* %13, align 4
  %15 = load i32, i32* %3, align 4
  %16 = srem i32 %14, %15
  %17 = load i32, i32* %3, align 4
  %18 = add nsw i32 %16, %17
  %19 = load i32, i32* %3, align 4
  %20 = srem i32 %18, %19
  %21 = getelementptr inbounds [1 x i32], [1 x i32]* %4, i32 0, i32 0
  store i32 %20, i32* %21, align 4
  %22 = getelementptr inbounds [1 x i32], [1 x i32]* %4, i32 0, i32 0
  %23 = load i32, i32* %22, align 4
  %24 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %23)
  ret i32 0
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i32(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i32, i1 immarg) #1

declare dso_local i32 @putint(...) #2

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { argmemonly nofree nounwind willreturn }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"min_enum_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"Homebrew clang version 13.0.1"}
