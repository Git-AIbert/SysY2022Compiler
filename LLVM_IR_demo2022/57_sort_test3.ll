; ModuleID = '57_sort_test3.c'
source_filename = "57_sort_test3.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@n = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @QuickSort(i32* %0, i32 %1, i32 %2) #0 {
  %4 = alloca i32*, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store i32* %0, i32** %4, align 4
  store i32 %1, i32* %5, align 4
  store i32 %2, i32* %6, align 4
  %11 = load i32, i32* %5, align 4
  %12 = load i32, i32* %6, align 4
  %13 = icmp slt i32 %11, %12
  br i1 %13, label %14, label %106

14:                                               ; preds = %3
  %15 = load i32, i32* %5, align 4
  store i32 %15, i32* %7, align 4
  %16 = load i32, i32* %6, align 4
  store i32 %16, i32* %8, align 4
  %17 = load i32*, i32** %4, align 4
  %18 = load i32, i32* %5, align 4
  %19 = getelementptr inbounds i32, i32* %17, i32 %18
  %20 = load i32, i32* %19, align 4
  store i32 %20, i32* %9, align 4
  br label %21

21:                                               ; preds = %88, %14
  %22 = load i32, i32* %7, align 4
  %23 = load i32, i32* %8, align 4
  %24 = icmp slt i32 %22, %23
  br i1 %24, label %25, label %89

25:                                               ; preds = %21
  br label %26

26:                                               ; preds = %40, %25
  %27 = load i32, i32* %7, align 4
  %28 = load i32, i32* %8, align 4
  %29 = icmp slt i32 %27, %28
  br i1 %29, label %30, label %38

30:                                               ; preds = %26
  %31 = load i32*, i32** %4, align 4
  %32 = load i32, i32* %8, align 4
  %33 = getelementptr inbounds i32, i32* %31, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = load i32, i32* %9, align 4
  %36 = sub nsw i32 %35, 1
  %37 = icmp sgt i32 %34, %36
  br label %38

38:                                               ; preds = %30, %26
  %39 = phi i1 [ false, %26 ], [ %37, %30 ]
  br i1 %39, label %40, label %43

40:                                               ; preds = %38
  %41 = load i32, i32* %8, align 4
  %42 = sub nsw i32 %41, 1
  store i32 %42, i32* %8, align 4
  br label %26, !llvm.loop !4

43:                                               ; preds = %38
  %44 = load i32, i32* %7, align 4
  %45 = load i32, i32* %8, align 4
  %46 = icmp slt i32 %44, %45
  br i1 %46, label %47, label %57

47:                                               ; preds = %43
  %48 = load i32*, i32** %4, align 4
  %49 = load i32, i32* %8, align 4
  %50 = getelementptr inbounds i32, i32* %48, i32 %49
  %51 = load i32, i32* %50, align 4
  %52 = load i32*, i32** %4, align 4
  %53 = load i32, i32* %7, align 4
  %54 = getelementptr inbounds i32, i32* %52, i32 %53
  store i32 %51, i32* %54, align 4
  %55 = load i32, i32* %7, align 4
  %56 = add nsw i32 %55, 1
  store i32 %56, i32* %7, align 4
  br label %57

57:                                               ; preds = %47, %43
  br label %58

58:                                               ; preds = %71, %57
  %59 = load i32, i32* %7, align 4
  %60 = load i32, i32* %8, align 4
  %61 = icmp slt i32 %59, %60
  br i1 %61, label %62, label %69

62:                                               ; preds = %58
  %63 = load i32*, i32** %4, align 4
  %64 = load i32, i32* %7, align 4
  %65 = getelementptr inbounds i32, i32* %63, i32 %64
  %66 = load i32, i32* %65, align 4
  %67 = load i32, i32* %9, align 4
  %68 = icmp slt i32 %66, %67
  br label %69

69:                                               ; preds = %62, %58
  %70 = phi i1 [ false, %58 ], [ %68, %62 ]
  br i1 %70, label %71, label %74

71:                                               ; preds = %69
  %72 = load i32, i32* %7, align 4
  %73 = add nsw i32 %72, 1
  store i32 %73, i32* %7, align 4
  br label %58, !llvm.loop !6

74:                                               ; preds = %69
  %75 = load i32, i32* %7, align 4
  %76 = load i32, i32* %8, align 4
  %77 = icmp slt i32 %75, %76
  br i1 %77, label %78, label %88

78:                                               ; preds = %74
  %79 = load i32*, i32** %4, align 4
  %80 = load i32, i32* %7, align 4
  %81 = getelementptr inbounds i32, i32* %79, i32 %80
  %82 = load i32, i32* %81, align 4
  %83 = load i32*, i32** %4, align 4
  %84 = load i32, i32* %8, align 4
  %85 = getelementptr inbounds i32, i32* %83, i32 %84
  store i32 %82, i32* %85, align 4
  %86 = load i32, i32* %8, align 4
  %87 = sub nsw i32 %86, 1
  store i32 %87, i32* %8, align 4
  br label %88

88:                                               ; preds = %78, %74
  br label %21, !llvm.loop !7

89:                                               ; preds = %21
  %90 = load i32, i32* %9, align 4
  %91 = load i32*, i32** %4, align 4
  %92 = load i32, i32* %7, align 4
  %93 = getelementptr inbounds i32, i32* %91, i32 %92
  store i32 %90, i32* %93, align 4
  %94 = load i32, i32* %7, align 4
  %95 = sub nsw i32 %94, 1
  store i32 %95, i32* %10, align 4
  %96 = load i32*, i32** %4, align 4
  %97 = load i32, i32* %5, align 4
  %98 = load i32, i32* %10, align 4
  %99 = call i32 @QuickSort(i32* %96, i32 %97, i32 %98)
  store i32 %99, i32* %10, align 4
  %100 = load i32, i32* %7, align 4
  %101 = add nsw i32 %100, 1
  store i32 %101, i32* %10, align 4
  %102 = load i32*, i32** %4, align 4
  %103 = load i32, i32* %10, align 4
  %104 = load i32, i32* %6, align 4
  %105 = call i32 @QuickSort(i32* %102, i32 %103, i32 %104)
  store i32 %105, i32* %10, align 4
  br label %106

106:                                              ; preds = %89, %3
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [10 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  store i32 10, i32* @n, align 4
  %6 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 0
  store i32 4, i32* %6, align 4
  %7 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 1
  store i32 3, i32* %7, align 4
  %8 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 2
  store i32 9, i32* %8, align 4
  %9 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 3
  store i32 2, i32* %9, align 4
  %10 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 4
  store i32 0, i32* %10, align 4
  %11 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 5
  store i32 1, i32* %11, align 4
  %12 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 6
  store i32 6, i32* %12, align 4
  %13 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 7
  store i32 5, i32* %13, align 4
  %14 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 8
  store i32 7, i32* %14, align 4
  %15 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 9
  store i32 8, i32* %15, align 4
  store i32 0, i32* %3, align 4
  store i32 9, i32* %4, align 4
  %16 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 0
  %17 = load i32, i32* %3, align 4
  %18 = load i32, i32* %4, align 4
  %19 = call i32 @QuickSort(i32* %16, i32 %17, i32 %18)
  store i32 %19, i32* %3, align 4
  br label %20

20:                                               ; preds = %24, %0
  %21 = load i32, i32* %3, align 4
  %22 = load i32, i32* @n, align 4
  %23 = icmp slt i32 %21, %22
  br i1 %23, label %24, label %34

24:                                               ; preds = %20
  %25 = load i32, i32* %3, align 4
  %26 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 %25
  %27 = load i32, i32* %26, align 4
  store i32 %27, i32* %5, align 4
  %28 = load i32, i32* %5, align 4
  %29 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %28)
  store i32 10, i32* %5, align 4
  %30 = load i32, i32* %5, align 4
  %31 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %30)
  %32 = load i32, i32* %3, align 4
  %33 = add nsw i32 %32, 1
  store i32 %33, i32* %3, align 4
  br label %20, !llvm.loop !8

34:                                               ; preds = %20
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
