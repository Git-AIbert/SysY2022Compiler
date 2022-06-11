; ModuleID = '93_nested_calls.c'
source_filename = "93_nested_calls.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

; Function Attrs: noinline nounwind optnone
define dso_local i32 @func1(i32 %0, i32 %1, i32 %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 %0, i32* %5, align 4
  store i32 %1, i32* %6, align 4
  store i32 %2, i32* %7, align 4
  %8 = load i32, i32* %7, align 4
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %10, label %14

10:                                               ; preds = %3
  %11 = load i32, i32* %5, align 4
  %12 = load i32, i32* %6, align 4
  %13 = mul nsw i32 %11, %12
  store i32 %13, i32* %4, align 4
  br label %20

14:                                               ; preds = %3
  %15 = load i32, i32* %5, align 4
  %16 = load i32, i32* %6, align 4
  %17 = load i32, i32* %7, align 4
  %18 = sub nsw i32 %16, %17
  %19 = call i32 @func1(i32 %15, i32 %18, i32 0)
  store i32 %19, i32* %4, align 4
  br label %20

20:                                               ; preds = %14, %10
  %21 = load i32, i32* %4, align 4
  ret i32 %21
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @func2(i32 %0, i32 %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, i32* %4, align 4
  store i32 %1, i32* %5, align 4
  %6 = load i32, i32* %5, align 4
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %8, label %13

8:                                                ; preds = %2
  %9 = load i32, i32* %4, align 4
  %10 = load i32, i32* %5, align 4
  %11 = srem i32 %9, %10
  %12 = call i32 @func2(i32 %11, i32 0)
  store i32 %12, i32* %3, align 4
  br label %15

13:                                               ; preds = %2
  %14 = load i32, i32* %4, align 4
  store i32 %14, i32* %3, align 4
  br label %15

15:                                               ; preds = %13, %8
  %16 = load i32, i32* %3, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @func3(i32 %0, i32 %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, i32* %4, align 4
  store i32 %1, i32* %5, align 4
  %6 = load i32, i32* %5, align 4
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %11

8:                                                ; preds = %2
  %9 = load i32, i32* %4, align 4
  %10 = add nsw i32 %9, 1
  store i32 %10, i32* %3, align 4
  br label %16

11:                                               ; preds = %2
  %12 = load i32, i32* %4, align 4
  %13 = load i32, i32* %5, align 4
  %14 = add nsw i32 %12, %13
  %15 = call i32 @func3(i32 %14, i32 0)
  store i32 %15, i32* %3, align 4
  br label %16

16:                                               ; preds = %11, %8
  %17 = load i32, i32* %3, align 4
  ret i32 %17
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @func4(i32 %0, i32 %1, i32 %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 %0, i32* %5, align 4
  store i32 %1, i32* %6, align 4
  store i32 %2, i32* %7, align 4
  %8 = load i32, i32* %5, align 4
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %3
  %11 = load i32, i32* %6, align 4
  store i32 %11, i32* %4, align 4
  br label %14

12:                                               ; preds = %3
  %13 = load i32, i32* %7, align 4
  store i32 %13, i32* %4, align 4
  br label %14

14:                                               ; preds = %12, %10
  %15 = load i32, i32* %4, align 4
  ret i32 %15
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @func5(i32 %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  %3 = load i32, i32* %2, align 4
  %4 = sub nsw i32 0, %3
  ret i32 %4
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @func6(i32 %0, i32 %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, i32* %4, align 4
  store i32 %1, i32* %5, align 4
  %6 = load i32, i32* %4, align 4
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %2
  %9 = load i32, i32* %5, align 4
  %10 = icmp ne i32 %9, 0
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  store i32 1, i32* %3, align 4
  br label %13

12:                                               ; preds = %8, %2
  store i32 0, i32* %3, align 4
  br label %13

13:                                               ; preds = %12, %11
  %14 = load i32, i32* %3, align 4
  ret i32 %14
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @func7(i32 %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  %4 = load i32, i32* %3, align 4
  %5 = icmp ne i32 %4, 0
  br i1 %5, label %7, label %6

6:                                                ; preds = %1
  store i32 1, i32* %2, align 4
  br label %8

7:                                                ; preds = %1
  store i32 0, i32* %2, align 4
  br label %8

8:                                                ; preds = %7, %6
  %9 = load i32, i32* %2, align 4
  ret i32 %9
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca [10 x i32], align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %9 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %9, i32* %2, align 4
  %10 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %10, i32* %3, align 4
  %11 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %11, i32* %4, align 4
  %12 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %12, i32* %5, align 4
  store i32 0, i32* %7, align 4
  br label %13

13:                                               ; preds = %16, %0
  %14 = load i32, i32* %7, align 4
  %15 = icmp slt i32 %14, 10
  br i1 %15, label %16, label %22

16:                                               ; preds = %13
  %17 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  %18 = load i32, i32* %7, align 4
  %19 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 %18
  store i32 %17, i32* %19, align 4
  %20 = load i32, i32* %7, align 4
  %21 = add nsw i32 %20, 1
  store i32 %21, i32* %7, align 4
  br label %13, !llvm.loop !4

22:                                               ; preds = %13
  %23 = load i32, i32* %2, align 4
  %24 = call i32 @func7(i32 %23)
  %25 = load i32, i32* %3, align 4
  %26 = call i32 @func5(i32 %25)
  %27 = call i32 @func6(i32 %24, i32 %26)
  %28 = load i32, i32* %4, align 4
  %29 = call i32 @func2(i32 %27, i32 %28)
  %30 = load i32, i32* %5, align 4
  %31 = call i32 @func3(i32 %29, i32 %30)
  %32 = call i32 @func5(i32 %31)
  %33 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 0
  %34 = load i32, i32* %33, align 4
  %35 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 1
  %36 = load i32, i32* %35, align 4
  %37 = call i32 @func5(i32 %36)
  %38 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 2
  %39 = load i32, i32* %38, align 4
  %40 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 3
  %41 = load i32, i32* %40, align 4
  %42 = call i32 @func7(i32 %41)
  %43 = call i32 @func6(i32 %39, i32 %42)
  %44 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 4
  %45 = load i32, i32* %44, align 4
  %46 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 5
  %47 = load i32, i32* %46, align 4
  %48 = call i32 @func7(i32 %47)
  %49 = call i32 @func2(i32 %45, i32 %48)
  %50 = call i32 @func4(i32 %37, i32 %43, i32 %49)
  %51 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 6
  %52 = load i32, i32* %51, align 4
  %53 = call i32 @func3(i32 %50, i32 %52)
  %54 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 7
  %55 = load i32, i32* %54, align 4
  %56 = call i32 @func2(i32 %53, i32 %55)
  %57 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 8
  %58 = load i32, i32* %57, align 4
  %59 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 9
  %60 = load i32, i32* %59, align 4
  %61 = call i32 @func7(i32 %60)
  %62 = call i32 @func3(i32 %58, i32 %61)
  %63 = load i32, i32* %2, align 4
  %64 = call i32 @func1(i32 %56, i32 %62, i32 %63)
  %65 = call i32 @func4(i32 %32, i32 %34, i32 %64)
  %66 = load i32, i32* %3, align 4
  %67 = load i32, i32* %4, align 4
  %68 = call i32 @func7(i32 %67)
  %69 = load i32, i32* %5, align 4
  %70 = call i32 @func3(i32 %68, i32 %69)
  %71 = call i32 @func2(i32 %66, i32 %70)
  %72 = call i32 @func3(i32 %65, i32 %71)
  %73 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 0
  %74 = load i32, i32* %73, align 4
  %75 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 1
  %76 = load i32, i32* %75, align 4
  %77 = call i32 @func1(i32 %72, i32 %74, i32 %76)
  %78 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 2
  %79 = load i32, i32* %78, align 4
  %80 = call i32 @func2(i32 %77, i32 %79)
  %81 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 3
  %82 = load i32, i32* %81, align 4
  %83 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 4
  %84 = load i32, i32* %83, align 4
  %85 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 5
  %86 = load i32, i32* %85, align 4
  %87 = call i32 @func5(i32 %86)
  %88 = call i32 @func3(i32 %84, i32 %87)
  %89 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 6
  %90 = load i32, i32* %89, align 4
  %91 = call i32 @func5(i32 %90)
  %92 = call i32 @func2(i32 %88, i32 %91)
  %93 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 7
  %94 = load i32, i32* %93, align 4
  %95 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 8
  %96 = load i32, i32* %95, align 4
  %97 = call i32 @func7(i32 %96)
  %98 = call i32 @func1(i32 %92, i32 %94, i32 %97)
  %99 = getelementptr inbounds [10 x i32], [10 x i32]* %6, i32 0, i32 9
  %100 = load i32, i32* %99, align 4
  %101 = call i32 @func5(i32 %100)
  %102 = call i32 @func2(i32 %98, i32 %101)
  %103 = load i32, i32* %2, align 4
  %104 = call i32 @func3(i32 %102, i32 %103)
  %105 = call i32 @func1(i32 %80, i32 %82, i32 %104)
  store i32 %105, i32* %8, align 4
  %106 = load i32, i32* %8, align 4
  ret i32 %106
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
