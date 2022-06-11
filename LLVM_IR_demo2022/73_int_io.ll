; ModuleID = '73_int_io.c'
source_filename = "73_int_io.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@ascii_0 = dso_local constant i32 48, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @my_getint() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  br label %3

3:                                                ; preds = %0, %11
  %4 = call i32 bitcast (i32 (...)* @getch to i32 ()*)()
  %5 = sub nsw i32 %4, 48
  store i32 %5, i32* %2, align 4
  %6 = load i32, i32* %2, align 4
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %11, label %8

8:                                                ; preds = %3
  %9 = load i32, i32* %2, align 4
  %10 = icmp sgt i32 %9, 9
  br i1 %10, label %11, label %12

11:                                               ; preds = %8, %3
  br label %3

12:                                               ; preds = %8
  br label %13

13:                                               ; preds = %12
  %14 = load i32, i32* %2, align 4
  store i32 %14, i32* %1, align 4
  br label %15

15:                                               ; preds = %13, %29
  %16 = call i32 bitcast (i32 (...)* @getch to i32 ()*)()
  %17 = sub nsw i32 %16, 48
  store i32 %17, i32* %2, align 4
  %18 = load i32, i32* %2, align 4
  %19 = icmp sge i32 %18, 0
  br i1 %19, label %20, label %28

20:                                               ; preds = %15
  %21 = load i32, i32* %2, align 4
  %22 = icmp sle i32 %21, 9
  br i1 %22, label %23, label %28

23:                                               ; preds = %20
  %24 = load i32, i32* %1, align 4
  %25 = mul nsw i32 %24, 10
  %26 = load i32, i32* %2, align 4
  %27 = add nsw i32 %25, %26
  store i32 %27, i32* %1, align 4
  br label %29

28:                                               ; preds = %20, %15
  br label %30

29:                                               ; preds = %23
  br label %15

30:                                               ; preds = %28
  %31 = load i32, i32* %1, align 4
  ret i32 %31
}

declare dso_local i32 @getch(...) #1

; Function Attrs: noinline nounwind optnone
define dso_local void @my_putint(i32 %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca [16 x i32], align 4
  %4 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  store i32 0, i32* %4, align 4
  br label %5

5:                                                ; preds = %8, %1
  %6 = load i32, i32* %2, align 4
  %7 = icmp sgt i32 %6, 0
  br i1 %7, label %8, label %18

8:                                                ; preds = %5
  %9 = load i32, i32* %2, align 4
  %10 = srem i32 %9, 10
  %11 = add nsw i32 %10, 48
  %12 = load i32, i32* %4, align 4
  %13 = getelementptr inbounds [16 x i32], [16 x i32]* %3, i32 0, i32 %12
  store i32 %11, i32* %13, align 4
  %14 = load i32, i32* %2, align 4
  %15 = sdiv i32 %14, 10
  store i32 %15, i32* %2, align 4
  %16 = load i32, i32* %4, align 4
  %17 = add nsw i32 %16, 1
  store i32 %17, i32* %4, align 4
  br label %5, !llvm.loop !4

18:                                               ; preds = %5
  br label %19

19:                                               ; preds = %22, %18
  %20 = load i32, i32* %4, align 4
  %21 = icmp sgt i32 %20, 0
  br i1 %21, label %22, label %29

22:                                               ; preds = %19
  %23 = load i32, i32* %4, align 4
  %24 = sub nsw i32 %23, 1
  store i32 %24, i32* %4, align 4
  %25 = load i32, i32* %4, align 4
  %26 = getelementptr inbounds [16 x i32], [16 x i32]* %3, i32 0, i32 %25
  %27 = load i32, i32* %26, align 4
  %28 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %27)
  br label %19, !llvm.loop !6

29:                                               ; preds = %19
  ret void
}

declare dso_local i32 @putch(...) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %4 = call i32 @my_getint()
  store i32 %4, i32* %2, align 4
  br label %5

5:                                                ; preds = %8, %0
  %6 = load i32, i32* %2, align 4
  %7 = icmp sgt i32 %6, 0
  br i1 %7, label %8, label %14

8:                                                ; preds = %5
  %9 = call i32 @my_getint()
  store i32 %9, i32* %3, align 4
  %10 = load i32, i32* %3, align 4
  call void @my_putint(i32 %10)
  %11 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %12 = load i32, i32* %2, align 4
  %13 = sub nsw i32 %12, 1
  store i32 %13, i32* %2, align 4
  br label %5, !llvm.loop !7

14:                                               ; preds = %5
  ret i32 0
}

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
