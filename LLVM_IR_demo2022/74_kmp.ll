; ModuleID = '74_kmp.c'
source_filename = "74_kmp.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

; Function Attrs: noinline nounwind optnone
define dso_local void @get_next(i32* %0, i32* %1) #0 {
  %3 = alloca i32*, align 4
  %4 = alloca i32*, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32* %0, i32** %3, align 4
  store i32* %1, i32** %4, align 4
  %7 = load i32*, i32** %4, align 4
  %8 = getelementptr inbounds i32, i32* %7, i32 0
  store i32 -1, i32* %8, align 4
  store i32 0, i32* %5, align 4
  store i32 -1, i32* %6, align 4
  br label %9

9:                                                ; preds = %42, %2
  %10 = load i32*, i32** %3, align 4
  %11 = load i32, i32* %5, align 4
  %12 = getelementptr inbounds i32, i32* %10, i32 %11
  %13 = load i32, i32* %12, align 4
  %14 = icmp ne i32 %13, 0
  br i1 %14, label %15, label %43

15:                                               ; preds = %9
  %16 = load i32, i32* %6, align 4
  %17 = icmp eq i32 %16, -1
  br i1 %17, label %28, label %18

18:                                               ; preds = %15
  %19 = load i32*, i32** %3, align 4
  %20 = load i32, i32* %5, align 4
  %21 = getelementptr inbounds i32, i32* %19, i32 %20
  %22 = load i32, i32* %21, align 4
  %23 = load i32*, i32** %3, align 4
  %24 = load i32, i32* %6, align 4
  %25 = getelementptr inbounds i32, i32* %23, i32 %24
  %26 = load i32, i32* %25, align 4
  %27 = icmp eq i32 %22, %26
  br i1 %27, label %28, label %37

28:                                               ; preds = %18, %15
  %29 = load i32, i32* %6, align 4
  %30 = add nsw i32 %29, 1
  store i32 %30, i32* %6, align 4
  %31 = load i32, i32* %5, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, i32* %5, align 4
  %33 = load i32, i32* %6, align 4
  %34 = load i32*, i32** %4, align 4
  %35 = load i32, i32* %5, align 4
  %36 = getelementptr inbounds i32, i32* %34, i32 %35
  store i32 %33, i32* %36, align 4
  br label %42

37:                                               ; preds = %18
  %38 = load i32*, i32** %4, align 4
  %39 = load i32, i32* %6, align 4
  %40 = getelementptr inbounds i32, i32* %38, i32 %39
  %41 = load i32, i32* %40, align 4
  store i32 %41, i32* %6, align 4
  br label %42

42:                                               ; preds = %37, %28
  br label %9, !llvm.loop !4

43:                                               ; preds = %9
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @KMP(i32* %0, i32* %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32*, align 4
  %5 = alloca i32*, align 4
  %6 = alloca [4096 x i32], align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32* %0, i32** %4, align 4
  store i32* %1, i32** %5, align 4
  %9 = load i32*, i32** %4, align 4
  %10 = getelementptr inbounds [4096 x i32], [4096 x i32]* %6, i32 0, i32 0
  call void @get_next(i32* %9, i32* %10)
  store i32 0, i32* %7, align 4
  store i32 0, i32* %8, align 4
  br label %11

11:                                               ; preds = %52, %2
  %12 = load i32*, i32** %5, align 4
  %13 = load i32, i32* %8, align 4
  %14 = getelementptr inbounds i32, i32* %12, i32 %13
  %15 = load i32, i32* %14, align 4
  %16 = icmp ne i32 %15, 0
  br i1 %16, label %17, label %53

17:                                               ; preds = %11
  %18 = load i32*, i32** %4, align 4
  %19 = load i32, i32* %7, align 4
  %20 = getelementptr inbounds i32, i32* %18, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = load i32*, i32** %5, align 4
  %23 = load i32, i32* %8, align 4
  %24 = getelementptr inbounds i32, i32* %22, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = icmp eq i32 %21, %25
  br i1 %26, label %27, label %40

27:                                               ; preds = %17
  %28 = load i32, i32* %7, align 4
  %29 = add nsw i32 %28, 1
  store i32 %29, i32* %7, align 4
  %30 = load i32, i32* %8, align 4
  %31 = add nsw i32 %30, 1
  store i32 %31, i32* %8, align 4
  %32 = load i32*, i32** %4, align 4
  %33 = load i32, i32* %7, align 4
  %34 = getelementptr inbounds i32, i32* %32, i32 %33
  %35 = load i32, i32* %34, align 4
  %36 = icmp ne i32 %35, 0
  br i1 %36, label %39, label %37

37:                                               ; preds = %27
  %38 = load i32, i32* %8, align 4
  store i32 %38, i32* %3, align 4
  br label %54

39:                                               ; preds = %27
  br label %52

40:                                               ; preds = %17
  %41 = load i32, i32* %7, align 4
  %42 = getelementptr inbounds [4096 x i32], [4096 x i32]* %6, i32 0, i32 %41
  %43 = load i32, i32* %42, align 4
  store i32 %43, i32* %7, align 4
  %44 = load i32, i32* %7, align 4
  %45 = icmp eq i32 %44, -1
  br i1 %45, label %46, label %51

46:                                               ; preds = %40
  %47 = load i32, i32* %7, align 4
  %48 = add nsw i32 %47, 1
  store i32 %48, i32* %7, align 4
  %49 = load i32, i32* %8, align 4
  %50 = add nsw i32 %49, 1
  store i32 %50, i32* %8, align 4
  br label %51

51:                                               ; preds = %46, %40
  br label %52

52:                                               ; preds = %51, %39
  br label %11, !llvm.loop !6

53:                                               ; preds = %11
  store i32 -1, i32* %3, align 4
  br label %54

54:                                               ; preds = %53, %37
  %55 = load i32, i32* %3, align 4
  ret i32 %55
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @read_str(i32* %0) #0 {
  %2 = alloca i32*, align 4
  %3 = alloca i32, align 4
  store i32* %0, i32** %2, align 4
  store i32 0, i32* %3, align 4
  br label %4

4:                                                ; preds = %1, %15
  %5 = call i32 bitcast (i32 (...)* @getch to i32 ()*)()
  %6 = load i32*, i32** %2, align 4
  %7 = load i32, i32* %3, align 4
  %8 = getelementptr inbounds i32, i32* %6, i32 %7
  store i32 %5, i32* %8, align 4
  %9 = load i32*, i32** %2, align 4
  %10 = load i32, i32* %3, align 4
  %11 = getelementptr inbounds i32, i32* %9, i32 %10
  %12 = load i32, i32* %11, align 4
  %13 = icmp eq i32 %12, 10
  br i1 %13, label %14, label %15

14:                                               ; preds = %4
  br label %18

15:                                               ; preds = %4
  %16 = load i32, i32* %3, align 4
  %17 = add nsw i32 %16, 1
  store i32 %17, i32* %3, align 4
  br label %4

18:                                               ; preds = %14
  %19 = load i32*, i32** %2, align 4
  %20 = load i32, i32* %3, align 4
  %21 = getelementptr inbounds i32, i32* %19, i32 %20
  store i32 0, i32* %21, align 4
  %22 = load i32, i32* %3, align 4
  ret i32 %22
}

declare dso_local i32 @getch(...) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [4096 x i32], align 4
  %3 = alloca [4096 x i32], align 4
  store i32 0, i32* %1, align 4
  %4 = getelementptr inbounds [4096 x i32], [4096 x i32]* %2, i32 0, i32 0
  %5 = call i32 @read_str(i32* %4)
  %6 = getelementptr inbounds [4096 x i32], [4096 x i32]* %3, i32 0, i32 0
  %7 = call i32 @read_str(i32* %6)
  %8 = getelementptr inbounds [4096 x i32], [4096 x i32]* %2, i32 0, i32 0
  %9 = getelementptr inbounds [4096 x i32], [4096 x i32]* %3, i32 0, i32 0
  %10 = call i32 @KMP(i32* %8, i32* %9)
  %11 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %10)
  %12 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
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
