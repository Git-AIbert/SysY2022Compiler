; ModuleID = '78_side_effect.c'
source_filename = "78_side_effect.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@a = dso_local global i32 -1, align 4
@b = dso_local global i32 1, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @inc_a() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, i32* @a, align 4
  store i32 %2, i32* %1, align 4
  %3 = load i32, i32* %1, align 4
  %4 = add nsw i32 %3, 1
  store i32 %4, i32* %1, align 4
  %5 = load i32, i32* %1, align 4
  store i32 %5, i32* @a, align 4
  %6 = load i32, i32* @a, align 4
  ret i32 %6
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  store i32 5, i32* %2, align 4
  br label %3

3:                                                ; preds = %42, %0
  %4 = load i32, i32* %2, align 4
  %5 = icmp sge i32 %4, 0
  br i1 %5, label %6, label %45

6:                                                ; preds = %3
  %7 = call i32 @inc_a()
  %8 = icmp ne i32 %7, 0
  br i1 %8, label %9, label %22

9:                                                ; preds = %6
  %10 = call i32 @inc_a()
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %12, label %22

12:                                               ; preds = %9
  %13 = call i32 @inc_a()
  %14 = icmp ne i32 %13, 0
  br i1 %14, label %15, label %22

15:                                               ; preds = %12
  %16 = load i32, i32* @a, align 4
  %17 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %16)
  %18 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 32)
  %19 = load i32, i32* @b, align 4
  %20 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %19)
  %21 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  br label %22

22:                                               ; preds = %15, %12, %9, %6
  %23 = call i32 @inc_a()
  %24 = icmp slt i32 %23, 14
  br i1 %24, label %34, label %25

25:                                               ; preds = %22
  %26 = call i32 @inc_a()
  %27 = icmp ne i32 %26, 0
  br i1 %27, label %28, label %40

28:                                               ; preds = %25
  %29 = call i32 @inc_a()
  %30 = call i32 @inc_a()
  %31 = sub nsw i32 %29, %30
  %32 = add nsw i32 %31, 1
  %33 = icmp ne i32 %32, 0
  br i1 %33, label %34, label %40

34:                                               ; preds = %28, %22
  %35 = load i32, i32* @a, align 4
  %36 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %35)
  %37 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %38 = load i32, i32* @b, align 4
  %39 = mul nsw i32 %38, 2
  store i32 %39, i32* @b, align 4
  br label %42

40:                                               ; preds = %28, %25
  %41 = call i32 @inc_a()
  br label %42

42:                                               ; preds = %40, %34
  %43 = load i32, i32* %2, align 4
  %44 = sub nsw i32 %43, 1
  store i32 %44, i32* %2, align 4
  br label %3, !llvm.loop !4

45:                                               ; preds = %3
  %46 = load i32, i32* @a, align 4
  %47 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %46)
  %48 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 32)
  %49 = load i32, i32* @b, align 4
  %50 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %49)
  %51 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %52 = load i32, i32* @a, align 4
  ret i32 %52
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
