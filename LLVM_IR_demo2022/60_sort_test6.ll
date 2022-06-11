; ModuleID = '60_sort_test6.c'
source_filename = "60_sort_test6.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@n = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @counting_sort(i32* %0, i32* %1, i32 %2) #0 {
  %4 = alloca i32*, align 4
  %5 = alloca i32*, align 4
  %6 = alloca i32, align 4
  %7 = alloca [10 x i32], align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store i32* %0, i32** %4, align 4
  store i32* %1, i32** %5, align 4
  store i32 %2, i32* %6, align 4
  store i32 0, i32* %10, align 4
  store i32 0, i32* %8, align 4
  store i32 0, i32* %9, align 4
  br label %11

11:                                               ; preds = %14, %3
  %12 = load i32, i32* %10, align 4
  %13 = icmp slt i32 %12, 10
  br i1 %13, label %14, label %19

14:                                               ; preds = %11
  %15 = load i32, i32* %10, align 4
  %16 = getelementptr inbounds [10 x i32], [10 x i32]* %7, i32 0, i32 %15
  store i32 0, i32* %16, align 4
  %17 = load i32, i32* %10, align 4
  %18 = add nsw i32 %17, 1
  store i32 %18, i32* %10, align 4
  br label %11, !llvm.loop !4

19:                                               ; preds = %11
  br label %20

20:                                               ; preds = %24, %19
  %21 = load i32, i32* %8, align 4
  %22 = load i32, i32* %6, align 4
  %23 = icmp slt i32 %21, %22
  br i1 %23, label %24, label %39

24:                                               ; preds = %20
  %25 = load i32*, i32** %4, align 4
  %26 = load i32, i32* %8, align 4
  %27 = getelementptr inbounds i32, i32* %25, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = getelementptr inbounds [10 x i32], [10 x i32]* %7, i32 0, i32 %28
  %30 = load i32, i32* %29, align 4
  %31 = add nsw i32 %30, 1
  %32 = load i32*, i32** %4, align 4
  %33 = load i32, i32* %8, align 4
  %34 = getelementptr inbounds i32, i32* %32, i32 %33
  %35 = load i32, i32* %34, align 4
  %36 = getelementptr inbounds [10 x i32], [10 x i32]* %7, i32 0, i32 %35
  store i32 %31, i32* %36, align 4
  %37 = load i32, i32* %8, align 4
  %38 = add nsw i32 %37, 1
  store i32 %38, i32* %8, align 4
  br label %20, !llvm.loop !6

39:                                               ; preds = %20
  store i32 1, i32* %10, align 4
  br label %40

40:                                               ; preds = %43, %39
  %41 = load i32, i32* %10, align 4
  %42 = icmp slt i32 %41, 10
  br i1 %42, label %43, label %56

43:                                               ; preds = %40
  %44 = load i32, i32* %10, align 4
  %45 = getelementptr inbounds [10 x i32], [10 x i32]* %7, i32 0, i32 %44
  %46 = load i32, i32* %45, align 4
  %47 = load i32, i32* %10, align 4
  %48 = sub nsw i32 %47, 1
  %49 = getelementptr inbounds [10 x i32], [10 x i32]* %7, i32 0, i32 %48
  %50 = load i32, i32* %49, align 4
  %51 = add nsw i32 %46, %50
  %52 = load i32, i32* %10, align 4
  %53 = getelementptr inbounds [10 x i32], [10 x i32]* %7, i32 0, i32 %52
  store i32 %51, i32* %53, align 4
  %54 = load i32, i32* %10, align 4
  %55 = add nsw i32 %54, 1
  store i32 %55, i32* %10, align 4
  br label %40, !llvm.loop !7

56:                                               ; preds = %40
  %57 = load i32, i32* %6, align 4
  store i32 %57, i32* %9, align 4
  br label %58

58:                                               ; preds = %61, %56
  %59 = load i32, i32* %9, align 4
  %60 = icmp sgt i32 %59, 0
  br i1 %60, label %61, label %92

61:                                               ; preds = %58
  %62 = load i32*, i32** %4, align 4
  %63 = load i32, i32* %9, align 4
  %64 = sub nsw i32 %63, 1
  %65 = getelementptr inbounds i32, i32* %62, i32 %64
  %66 = load i32, i32* %65, align 4
  %67 = getelementptr inbounds [10 x i32], [10 x i32]* %7, i32 0, i32 %66
  %68 = load i32, i32* %67, align 4
  %69 = sub nsw i32 %68, 1
  %70 = load i32*, i32** %4, align 4
  %71 = load i32, i32* %9, align 4
  %72 = sub nsw i32 %71, 1
  %73 = getelementptr inbounds i32, i32* %70, i32 %72
  %74 = load i32, i32* %73, align 4
  %75 = getelementptr inbounds [10 x i32], [10 x i32]* %7, i32 0, i32 %74
  store i32 %69, i32* %75, align 4
  %76 = load i32*, i32** %4, align 4
  %77 = load i32, i32* %9, align 4
  %78 = sub nsw i32 %77, 1
  %79 = getelementptr inbounds i32, i32* %76, i32 %78
  %80 = load i32, i32* %79, align 4
  %81 = load i32*, i32** %5, align 4
  %82 = load i32*, i32** %4, align 4
  %83 = load i32, i32* %9, align 4
  %84 = sub nsw i32 %83, 1
  %85 = getelementptr inbounds i32, i32* %82, i32 %84
  %86 = load i32, i32* %85, align 4
  %87 = getelementptr inbounds [10 x i32], [10 x i32]* %7, i32 0, i32 %86
  %88 = load i32, i32* %87, align 4
  %89 = getelementptr inbounds i32, i32* %81, i32 %88
  store i32 %80, i32* %89, align 4
  %90 = load i32, i32* %9, align 4
  %91 = sub nsw i32 %90, 1
  store i32 %91, i32* %9, align 4
  br label %58, !llvm.loop !8

92:                                               ; preds = %58
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [10 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca [10 x i32], align 4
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
  %16 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 0
  %17 = getelementptr inbounds [10 x i32], [10 x i32]* %4, i32 0, i32 0
  %18 = load i32, i32* @n, align 4
  %19 = call i32 @counting_sort(i32* %16, i32* %17, i32 %18)
  store i32 %19, i32* %3, align 4
  br label %20

20:                                               ; preds = %24, %0
  %21 = load i32, i32* %3, align 4
  %22 = load i32, i32* @n, align 4
  %23 = icmp slt i32 %21, %22
  br i1 %23, label %24, label %34

24:                                               ; preds = %20
  %25 = load i32, i32* %3, align 4
  %26 = getelementptr inbounds [10 x i32], [10 x i32]* %4, i32 0, i32 %25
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
  br label %20, !llvm.loop !9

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
!9 = distinct !{!9, !5}
