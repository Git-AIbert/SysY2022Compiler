; ModuleID = '56_sort_test2.c'
source_filename = "56_sort_test2.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@n = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @insertsort(i32* %0) #0 {
  %2 = alloca i32*, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32* %0, i32** %2, align 4
  store i32 1, i32* %3, align 4
  br label %6

6:                                                ; preds = %40, %1
  %7 = load i32, i32* %3, align 4
  %8 = load i32, i32* @n, align 4
  %9 = icmp slt i32 %7, %8
  br i1 %9, label %10, label %48

10:                                               ; preds = %6
  %11 = load i32*, i32** %2, align 4
  %12 = load i32, i32* %3, align 4
  %13 = getelementptr inbounds i32, i32* %11, i32 %12
  %14 = load i32, i32* %13, align 4
  store i32 %14, i32* %4, align 4
  %15 = load i32, i32* %3, align 4
  %16 = sub nsw i32 %15, 1
  store i32 %16, i32* %5, align 4
  br label %17

17:                                               ; preds = %29, %10
  %18 = load i32, i32* %5, align 4
  %19 = icmp sgt i32 %18, -1
  br i1 %19, label %20, label %27

20:                                               ; preds = %17
  %21 = load i32, i32* %4, align 4
  %22 = load i32*, i32** %2, align 4
  %23 = load i32, i32* %5, align 4
  %24 = getelementptr inbounds i32, i32* %22, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = icmp slt i32 %21, %25
  br label %27

27:                                               ; preds = %20, %17
  %28 = phi i1 [ false, %17 ], [ %26, %20 ]
  br i1 %28, label %29, label %40

29:                                               ; preds = %27
  %30 = load i32*, i32** %2, align 4
  %31 = load i32, i32* %5, align 4
  %32 = getelementptr inbounds i32, i32* %30, i32 %31
  %33 = load i32, i32* %32, align 4
  %34 = load i32*, i32** %2, align 4
  %35 = load i32, i32* %5, align 4
  %36 = add nsw i32 %35, 1
  %37 = getelementptr inbounds i32, i32* %34, i32 %36
  store i32 %33, i32* %37, align 4
  %38 = load i32, i32* %5, align 4
  %39 = sub nsw i32 %38, 1
  store i32 %39, i32* %5, align 4
  br label %17, !llvm.loop !4

40:                                               ; preds = %27
  %41 = load i32, i32* %4, align 4
  %42 = load i32*, i32** %2, align 4
  %43 = load i32, i32* %5, align 4
  %44 = add nsw i32 %43, 1
  %45 = getelementptr inbounds i32, i32* %42, i32 %44
  store i32 %41, i32* %45, align 4
  %46 = load i32, i32* %3, align 4
  %47 = add nsw i32 %46, 1
  store i32 %47, i32* %3, align 4
  br label %6, !llvm.loop !6

48:                                               ; preds = %6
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
  %15 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 0
  %16 = call i32 @insertsort(i32* %15)
  store i32 %16, i32* %3, align 4
  br label %17

17:                                               ; preds = %21, %0
  %18 = load i32, i32* %3, align 4
  %19 = load i32, i32* @n, align 4
  %20 = icmp slt i32 %18, %19
  br i1 %20, label %21, label %31

21:                                               ; preds = %17
  %22 = load i32, i32* %3, align 4
  %23 = getelementptr inbounds [10 x i32], [10 x i32]* %2, i32 0, i32 %22
  %24 = load i32, i32* %23, align 4
  store i32 %24, i32* %4, align 4
  %25 = load i32, i32* %4, align 4
  %26 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %25)
  store i32 10, i32* %4, align 4
  %27 = load i32, i32* %4, align 4
  %28 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %27)
  %29 = load i32, i32* %3, align 4
  %30 = add nsw i32 %29, 1
  store i32 %30, i32* %3, align 4
  br label %17, !llvm.loop !7

31:                                               ; preds = %17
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
