; ModuleID = '59_sort_test5.c'
source_filename = "59_sort_test5.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@n = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @swap(i32* %0, i32 %1, i32 %2) #0 {
  %4 = alloca i32*, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32* %0, i32** %4, align 4
  store i32 %1, i32* %5, align 4
  store i32 %2, i32* %6, align 4
  %8 = load i32*, i32** %4, align 4
  %9 = load i32, i32* %5, align 4
  %10 = getelementptr inbounds i32, i32* %8, i32 %9
  %11 = load i32, i32* %10, align 4
  store i32 %11, i32* %7, align 4
  %12 = load i32*, i32** %4, align 4
  %13 = load i32, i32* %6, align 4
  %14 = getelementptr inbounds i32, i32* %12, i32 %13
  %15 = load i32, i32* %14, align 4
  %16 = load i32*, i32** %4, align 4
  %17 = load i32, i32* %5, align 4
  %18 = getelementptr inbounds i32, i32* %16, i32 %17
  store i32 %15, i32* %18, align 4
  %19 = load i32, i32* %7, align 4
  %20 = load i32*, i32** %4, align 4
  %21 = load i32, i32* %6, align 4
  %22 = getelementptr inbounds i32, i32* %20, i32 %21
  store i32 %19, i32* %22, align 4
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @heap_ajust(i32* %0, i32 %1, i32 %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32*, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  store i32* %0, i32** %5, align 4
  store i32 %1, i32* %6, align 4
  store i32 %2, i32* %7, align 4
  %10 = load i32, i32* %6, align 4
  store i32 %10, i32* %8, align 4
  %11 = load i32, i32* %8, align 4
  %12 = mul nsw i32 %11, 2
  %13 = add nsw i32 %12, 1
  store i32 %13, i32* %9, align 4
  br label %14

14:                                               ; preds = %57, %3
  %15 = load i32, i32* %9, align 4
  %16 = load i32, i32* %7, align 4
  %17 = add nsw i32 %16, 1
  %18 = icmp slt i32 %15, %17
  br i1 %18, label %19, label %58

19:                                               ; preds = %14
  %20 = load i32, i32* %9, align 4
  %21 = load i32, i32* %7, align 4
  %22 = icmp slt i32 %20, %21
  br i1 %22, label %23, label %37

23:                                               ; preds = %19
  %24 = load i32*, i32** %5, align 4
  %25 = load i32, i32* %9, align 4
  %26 = getelementptr inbounds i32, i32* %24, i32 %25
  %27 = load i32, i32* %26, align 4
  %28 = load i32*, i32** %5, align 4
  %29 = load i32, i32* %9, align 4
  %30 = add nsw i32 %29, 1
  %31 = getelementptr inbounds i32, i32* %28, i32 %30
  %32 = load i32, i32* %31, align 4
  %33 = icmp slt i32 %27, %32
  br i1 %33, label %34, label %37

34:                                               ; preds = %23
  %35 = load i32, i32* %9, align 4
  %36 = add nsw i32 %35, 1
  store i32 %36, i32* %9, align 4
  br label %37

37:                                               ; preds = %34, %23, %19
  %38 = load i32*, i32** %5, align 4
  %39 = load i32, i32* %8, align 4
  %40 = getelementptr inbounds i32, i32* %38, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = load i32*, i32** %5, align 4
  %43 = load i32, i32* %9, align 4
  %44 = getelementptr inbounds i32, i32* %42, i32 %43
  %45 = load i32, i32* %44, align 4
  %46 = icmp sgt i32 %41, %45
  br i1 %46, label %47, label %48

47:                                               ; preds = %37
  store i32 0, i32* %4, align 4
  br label %59

48:                                               ; preds = %37
  %49 = load i32*, i32** %5, align 4
  %50 = load i32, i32* %8, align 4
  %51 = load i32, i32* %9, align 4
  %52 = call i32 @swap(i32* %49, i32 %50, i32 %51)
  store i32 %52, i32* %8, align 4
  %53 = load i32, i32* %9, align 4
  store i32 %53, i32* %8, align 4
  %54 = load i32, i32* %8, align 4
  %55 = mul nsw i32 %54, 2
  %56 = add nsw i32 %55, 1
  store i32 %56, i32* %9, align 4
  br label %57

57:                                               ; preds = %48
  br label %14, !llvm.loop !4

58:                                               ; preds = %14
  store i32 0, i32* %4, align 4
  br label %59

59:                                               ; preds = %58, %47
  %60 = load i32, i32* %4, align 4
  ret i32 %60
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @heap_sort(i32* %0, i32 %1) #0 {
  %3 = alloca i32*, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32* %0, i32** %3, align 4
  store i32 %1, i32* %4, align 4
  %8 = load i32, i32* %4, align 4
  %9 = sdiv i32 %8, 2
  %10 = sub nsw i32 %9, 1
  store i32 %10, i32* %5, align 4
  br label %11

11:                                               ; preds = %14, %2
  %12 = load i32, i32* %5, align 4
  %13 = icmp sgt i32 %12, -1
  br i1 %13, label %14, label %23

14:                                               ; preds = %11
  %15 = load i32, i32* %4, align 4
  %16 = sub nsw i32 %15, 1
  store i32 %16, i32* %6, align 4
  %17 = load i32*, i32** %3, align 4
  %18 = load i32, i32* %5, align 4
  %19 = load i32, i32* %6, align 4
  %20 = call i32 @heap_ajust(i32* %17, i32 %18, i32 %19)
  store i32 %20, i32* %6, align 4
  %21 = load i32, i32* %5, align 4
  %22 = sub nsw i32 %21, 1
  store i32 %22, i32* %5, align 4
  br label %11, !llvm.loop !6

23:                                               ; preds = %11
  %24 = load i32, i32* %4, align 4
  %25 = sub nsw i32 %24, 1
  store i32 %25, i32* %5, align 4
  br label %26

26:                                               ; preds = %29, %23
  %27 = load i32, i32* %5, align 4
  %28 = icmp sgt i32 %27, 0
  br i1 %28, label %29, label %42

29:                                               ; preds = %26
  store i32 0, i32* %7, align 4
  %30 = load i32*, i32** %3, align 4
  %31 = load i32, i32* %7, align 4
  %32 = load i32, i32* %5, align 4
  %33 = call i32 @swap(i32* %30, i32 %31, i32 %32)
  store i32 %33, i32* %6, align 4
  %34 = load i32, i32* %5, align 4
  %35 = sub nsw i32 %34, 1
  store i32 %35, i32* %6, align 4
  %36 = load i32*, i32** %3, align 4
  %37 = load i32, i32* %7, align 4
  %38 = load i32, i32* %6, align 4
  %39 = call i32 @heap_ajust(i32* %36, i32 %37, i32 %38)
  store i32 %39, i32* %6, align 4
  %40 = load i32, i32* %5, align 4
  %41 = sub nsw i32 %40, 1
  store i32 %41, i32* %5, align 4
  br label %26, !llvm.loop !7

42:                                               ; preds = %26
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [10 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  store i32 10, i32* @n, align 4
  %5 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 0
  store i32 4, i32* %5, align 4
  %6 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 1
  store i32 3, i32* %6, align 4
  %7 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 2
  store i32 9, i32* %7, align 4
  %8 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 3
  store i32 2, i32* %8, align 4
  %9 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 4
  store i32 0, i32* %9, align 4
  %10 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 5
  store i32 1, i32* %10, align 4
  %11 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 6
  store i32 6, i32* %11, align 4
  %12 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 7
  store i32 5, i32* %12, align 4
  %13 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 8
  store i32 7, i32* %13, align 4
  %14 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 9
  store i32 8, i32* %14, align 4
  store i32 0, i32* %3, align 4
  %15 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 0
  %16 = load i32, i32* @n, align 4
  %17 = call i32 @heap_sort(i32* %15, i32 %16)
  store i32 %17, i32* %3, align 4
  br label %18

18:                                               ; preds = %22, %0
  %19 = load i32, i32* %3, align 4
  %20 = load i32, i32* @n, align 4
  %21 = icmp slt i32 %19, %20
  br i1 %21, label %22, label %32

22:                                               ; preds = %18
  %23 = load i32, i32* %3, align 4
  %24 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 %23
  %25 = load i32, i32* %24, align 4
  store i32 %25, i32* %4, align 4
  %26 = load i32, i32* %4, align 4
  %27 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %26)
  store i32 10, i32* %4, align 4
  %28 = load i32, i32* %4, align 4
  %29 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %28)
  %30 = load i32, i32* %3, align 4
  %31 = add nsw i32 %30, 1
  store i32 %31, i32* %3, align 4
  br label %18, !llvm.loop !8

32:                                               ; preds = %18
  ret i32 0
}

declare dso_local i32 @putint(...) #1

declare dso_local i32 @putch(...) #1

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"min_enum_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"Homebrew clang version 13.0.1"}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.mustprogress"}
!6 = distinct !{!6, !5}
!7 = distinct !{!7, !5}
!8 = distinct !{!8, !5}
