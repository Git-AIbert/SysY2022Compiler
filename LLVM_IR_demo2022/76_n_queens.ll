; ModuleID = '76_n_queens.c'
source_filename = "76_n_queens.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@sum = dso_local global i32 0, align 4
@n = dso_local global i32 0, align 4
@ans = dso_local global [50 x i32] zeroinitializer, align 4
@row = dso_local global [50 x i32] zeroinitializer, align 4
@line1 = dso_local global [50 x i32] zeroinitializer, align 4
@line2 = dso_local global [100 x i32] zeroinitializer, align 4

; Function Attrs: noinline nounwind optnone
define dso_local void @printans() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, i32* @sum, align 4
  %3 = add nsw i32 %2, 1
  store i32 %3, i32* @sum, align 4
  store i32 1, i32* %1, align 4
  br label %4

4:                                                ; preds = %20, %0
  %5 = load i32, i32* %1, align 4
  %6 = load i32, i32* @n, align 4
  %7 = icmp sle i32 %5, %6
  br i1 %7, label %8, label %23

8:                                                ; preds = %4
  %9 = load i32, i32* %1, align 4
  %10 = getelementptr inbounds [50 x i32], [50 x i32]* @ans, i32 0, i32 %9
  %11 = load i32, i32* %10, align 4
  %12 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %11)
  %13 = load i32, i32* %1, align 4
  %14 = load i32, i32* @n, align 4
  %15 = icmp eq i32 %13, %14
  br i1 %15, label %16, label %18

16:                                               ; preds = %8
  %17 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  br label %23

18:                                               ; preds = %8
  %19 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 32)
  br label %20

20:                                               ; preds = %18
  %21 = load i32, i32* %1, align 4
  %22 = add nsw i32 %21, 1
  store i32 %22, i32* %1, align 4
  br label %4, !llvm.loop !4

23:                                               ; preds = %16, %4
  ret void
}

declare dso_local i32 @putint(...) #1

declare dso_local i32 @putch(...) #1

; Function Attrs: noinline nounwind optnone
define dso_local void @f(i32 %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  store i32 1, i32* %3, align 4
  br label %4

4:                                                ; preds = %64, %1
  %5 = load i32, i32* %3, align 4
  %6 = load i32, i32* @n, align 4
  %7 = icmp sle i32 %5, %6
  br i1 %7, label %8, label %67

8:                                                ; preds = %4
  %9 = load i32, i32* %3, align 4
  %10 = getelementptr inbounds [50 x i32], [50 x i32]* @row, i32 0, i32 %9
  %11 = load i32, i32* %10, align 4
  %12 = icmp ne i32 %11, 1
  br i1 %12, label %13, label %64

13:                                               ; preds = %8
  %14 = load i32, i32* %2, align 4
  %15 = load i32, i32* %3, align 4
  %16 = add nsw i32 %14, %15
  %17 = getelementptr inbounds [50 x i32], [50 x i32]* @line1, i32 0, i32 %16
  %18 = load i32, i32* %17, align 4
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %20, label %64

20:                                               ; preds = %13
  %21 = load i32, i32* @n, align 4
  %22 = load i32, i32* %2, align 4
  %23 = add nsw i32 %21, %22
  %24 = load i32, i32* %3, align 4
  %25 = sub nsw i32 %23, %24
  %26 = getelementptr inbounds [100 x i32], [100 x i32]* @line2, i32 0, i32 %25
  %27 = load i32, i32* %26, align 4
  %28 = icmp ne i32 %27, 0
  br i1 %28, label %64, label %29

29:                                               ; preds = %20
  %30 = load i32, i32* %3, align 4
  %31 = load i32, i32* %2, align 4
  %32 = getelementptr inbounds [50 x i32], [50 x i32]* @ans, i32 0, i32 %31
  store i32 %30, i32* %32, align 4
  %33 = load i32, i32* %2, align 4
  %34 = load i32, i32* @n, align 4
  %35 = icmp eq i32 %33, %34
  br i1 %35, label %36, label %37

36:                                               ; preds = %29
  call void @printans()
  br label %37

37:                                               ; preds = %36, %29
  %38 = load i32, i32* %3, align 4
  %39 = getelementptr inbounds [50 x i32], [50 x i32]* @row, i32 0, i32 %38
  store i32 1, i32* %39, align 4
  %40 = load i32, i32* %2, align 4
  %41 = load i32, i32* %3, align 4
  %42 = add nsw i32 %40, %41
  %43 = getelementptr inbounds [50 x i32], [50 x i32]* @line1, i32 0, i32 %42
  store i32 1, i32* %43, align 4
  %44 = load i32, i32* @n, align 4
  %45 = load i32, i32* %2, align 4
  %46 = add nsw i32 %44, %45
  %47 = load i32, i32* %3, align 4
  %48 = sub nsw i32 %46, %47
  %49 = getelementptr inbounds [100 x i32], [100 x i32]* @line2, i32 0, i32 %48
  store i32 1, i32* %49, align 4
  %50 = load i32, i32* %2, align 4
  %51 = add nsw i32 %50, 1
  call void @f(i32 %51)
  %52 = load i32, i32* %3, align 4
  %53 = getelementptr inbounds [50 x i32], [50 x i32]* @row, i32 0, i32 %52
  store i32 0, i32* %53, align 4
  %54 = load i32, i32* %2, align 4
  %55 = load i32, i32* %3, align 4
  %56 = add nsw i32 %54, %55
  %57 = getelementptr inbounds [50 x i32], [50 x i32]* @line1, i32 0, i32 %56
  store i32 0, i32* %57, align 4
  %58 = load i32, i32* @n, align 4
  %59 = load i32, i32* %2, align 4
  %60 = add nsw i32 %58, %59
  %61 = load i32, i32* %3, align 4
  %62 = sub nsw i32 %60, %61
  %63 = getelementptr inbounds [100 x i32], [100 x i32]* @line2, i32 0, i32 %62
  store i32 0, i32* %63, align 4
  br label %64

64:                                               ; preds = %37, %20, %13, %8
  %65 = load i32, i32* %3, align 4
  %66 = add nsw i32 %65, 1
  store i32 %66, i32* %3, align 4
  br label %4, !llvm.loop !6

67:                                               ; preds = %4
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %3 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %3, i32* %2, align 4
  br label %4

4:                                                ; preds = %7, %0
  %5 = load i32, i32* %2, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %7, label %11

7:                                                ; preds = %4
  %8 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %8, i32* @n, align 4
  call void @f(i32 1)
  %9 = load i32, i32* %2, align 4
  %10 = sub nsw i32 %9, 1
  store i32 %10, i32* %2, align 4
  br label %4, !llvm.loop !7

11:                                               ; preds = %4
  %12 = load i32, i32* @sum, align 4
  ret i32 %12
}

declare dso_local i32 @getint(...) #1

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
