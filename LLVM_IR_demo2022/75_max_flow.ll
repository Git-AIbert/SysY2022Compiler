; ModuleID = '75_max_flow.c'
source_filename = "75_max_flow.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@INF = dso_local constant i32 1879048192, align 4
@to = dso_local global [10 x [10 x i32]] zeroinitializer, align 4
@size = dso_local global [10 x i32] zeroinitializer, align 4
@cap = dso_local global [10 x [10 x i32]] zeroinitializer, align 4
@rev = dso_local global [10 x [10 x i32]] zeroinitializer, align 4
@used = dso_local global [10 x i32] zeroinitializer, align 4

; Function Attrs: noinline nounwind optnone
define dso_local void @my_memset(i32* %0, i32 %1, i32 %2) #0 {
  %4 = alloca i32*, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32* %0, i32** %4, align 4
  store i32 %1, i32* %5, align 4
  store i32 %2, i32* %6, align 4
  store i32 0, i32* %7, align 4
  br label %8

8:                                                ; preds = %12, %3
  %9 = load i32, i32* %7, align 4
  %10 = load i32, i32* %6, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %12, label %19

12:                                               ; preds = %8
  %13 = load i32, i32* %5, align 4
  %14 = load i32*, i32** %4, align 4
  %15 = load i32, i32* %7, align 4
  %16 = getelementptr inbounds i32, i32* %14, i32 %15
  store i32 %13, i32* %16, align 4
  %17 = load i32, i32* %7, align 4
  %18 = add nsw i32 %17, 1
  store i32 %18, i32* %7, align 4
  br label %8, !llvm.loop !4

19:                                               ; preds = %8
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @add_node(i32 %0, i32 %1, i32 %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 %0, i32* %4, align 4
  store i32 %1, i32* %5, align 4
  store i32 %2, i32* %6, align 4
  %7 = load i32, i32* %5, align 4
  %8 = load i32, i32* %4, align 4
  %9 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %8
  %10 = load i32, i32* %4, align 4
  %11 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %10
  %12 = load i32, i32* %11, align 4
  %13 = getelementptr inbounds [10 x i32], [10 x i32]* %9, i32 0, i32 %12
  store i32 %7, i32* %13, align 4
  %14 = load i32, i32* %6, align 4
  %15 = load i32, i32* %4, align 4
  %16 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %15
  %17 = load i32, i32* %4, align 4
  %18 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = getelementptr inbounds [10 x i32], [10 x i32]* %16, i32 0, i32 %19
  store i32 %14, i32* %20, align 4
  %21 = load i32, i32* %5, align 4
  %22 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = load i32, i32* %4, align 4
  %25 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %24
  %26 = load i32, i32* %4, align 4
  %27 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = getelementptr inbounds [10 x i32], [10 x i32]* %25, i32 0, i32 %28
  store i32 %23, i32* %29, align 4
  %30 = load i32, i32* %4, align 4
  %31 = load i32, i32* %5, align 4
  %32 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %31
  %33 = load i32, i32* %5, align 4
  %34 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %33
  %35 = load i32, i32* %34, align 4
  %36 = getelementptr inbounds [10 x i32], [10 x i32]* %32, i32 0, i32 %35
  store i32 %30, i32* %36, align 4
  %37 = load i32, i32* %5, align 4
  %38 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %37
  %39 = load i32, i32* %5, align 4
  %40 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = getelementptr inbounds [10 x i32], [10 x i32]* %38, i32 0, i32 %41
  store i32 0, i32* %42, align 4
  %43 = load i32, i32* %4, align 4
  %44 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %43
  %45 = load i32, i32* %44, align 4
  %46 = load i32, i32* %5, align 4
  %47 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %46
  %48 = load i32, i32* %5, align 4
  %49 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %48
  %50 = load i32, i32* %49, align 4
  %51 = getelementptr inbounds [10 x i32], [10 x i32]* %47, i32 0, i32 %50
  store i32 %45, i32* %51, align 4
  %52 = load i32, i32* %4, align 4
  %53 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %52
  %54 = load i32, i32* %53, align 4
  %55 = add nsw i32 %54, 1
  %56 = load i32, i32* %4, align 4
  %57 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %56
  store i32 %55, i32* %57, align 4
  %58 = load i32, i32* %5, align 4
  %59 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %58
  %60 = load i32, i32* %59, align 4
  %61 = add nsw i32 %60, 1
  %62 = load i32, i32* %5, align 4
  %63 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %62
  store i32 %61, i32* %63, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @dfs(i32 %0, i32 %1, i32 %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store i32 %0, i32* %5, align 4
  store i32 %1, i32* %6, align 4
  store i32 %2, i32* %7, align 4
  %11 = load i32, i32* %5, align 4
  %12 = load i32, i32* %6, align 4
  %13 = icmp eq i32 %11, %12
  br i1 %13, label %14, label %16

14:                                               ; preds = %3
  %15 = load i32, i32* %7, align 4
  store i32 %15, i32* %4, align 4
  br label %118

16:                                               ; preds = %3
  %17 = load i32, i32* %5, align 4
  %18 = getelementptr inbounds [10 x i32], [10 x i32]* @used, i32 0, i32 %17
  store i32 1, i32* %18, align 4
  store i32 0, i32* %8, align 4
  br label %19

19:                                               ; preds = %114, %44, %34, %16
  %20 = load i32, i32* %8, align 4
  %21 = load i32, i32* %5, align 4
  %22 = getelementptr inbounds [10 x i32], [10 x i32]* @size, i32 0, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = icmp slt i32 %20, %23
  br i1 %24, label %25, label %117

25:                                               ; preds = %19
  %26 = load i32, i32* %5, align 4
  %27 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %26
  %28 = load i32, i32* %8, align 4
  %29 = getelementptr inbounds [10 x i32], [10 x i32]* %27, i32 0, i32 %28
  %30 = load i32, i32* %29, align 4
  %31 = getelementptr inbounds [10 x i32], [10 x i32]* @used, i32 0, i32 %30
  %32 = load i32, i32* %31, align 4
  %33 = icmp ne i32 %32, 0
  br i1 %33, label %34, label %37

34:                                               ; preds = %25
  %35 = load i32, i32* %8, align 4
  %36 = add nsw i32 %35, 1
  store i32 %36, i32* %8, align 4
  br label %19, !llvm.loop !6

37:                                               ; preds = %25
  %38 = load i32, i32* %5, align 4
  %39 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %38
  %40 = load i32, i32* %8, align 4
  %41 = getelementptr inbounds [10 x i32], [10 x i32]* %39, i32 0, i32 %40
  %42 = load i32, i32* %41, align 4
  %43 = icmp sle i32 %42, 0
  br i1 %43, label %44, label %47

44:                                               ; preds = %37
  %45 = load i32, i32* %8, align 4
  %46 = add nsw i32 %45, 1
  store i32 %46, i32* %8, align 4
  br label %19, !llvm.loop !6

47:                                               ; preds = %37
  %48 = load i32, i32* %7, align 4
  %49 = load i32, i32* %5, align 4
  %50 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %49
  %51 = load i32, i32* %8, align 4
  %52 = getelementptr inbounds [10 x i32], [10 x i32]* %50, i32 0, i32 %51
  %53 = load i32, i32* %52, align 4
  %54 = icmp slt i32 %48, %53
  br i1 %54, label %55, label %57

55:                                               ; preds = %47
  %56 = load i32, i32* %7, align 4
  store i32 %56, i32* %9, align 4
  br label %63

57:                                               ; preds = %47
  %58 = load i32, i32* %5, align 4
  %59 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %58
  %60 = load i32, i32* %8, align 4
  %61 = getelementptr inbounds [10 x i32], [10 x i32]* %59, i32 0, i32 %60
  %62 = load i32, i32* %61, align 4
  store i32 %62, i32* %9, align 4
  br label %63

63:                                               ; preds = %57, %55
  %64 = load i32, i32* %5, align 4
  %65 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %64
  %66 = load i32, i32* %8, align 4
  %67 = getelementptr inbounds [10 x i32], [10 x i32]* %65, i32 0, i32 %66
  %68 = load i32, i32* %67, align 4
  %69 = load i32, i32* %6, align 4
  %70 = load i32, i32* %9, align 4
  %71 = call i32 @dfs(i32 %68, i32 %69, i32 %70)
  store i32 %71, i32* %10, align 4
  %72 = load i32, i32* %10, align 4
  %73 = icmp sgt i32 %72, 0
  br i1 %73, label %74, label %114

74:                                               ; preds = %63
  %75 = load i32, i32* %5, align 4
  %76 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %75
  %77 = load i32, i32* %8, align 4
  %78 = getelementptr inbounds [10 x i32], [10 x i32]* %76, i32 0, i32 %77
  %79 = load i32, i32* %78, align 4
  %80 = load i32, i32* %10, align 4
  %81 = sub nsw i32 %79, %80
  %82 = load i32, i32* %5, align 4
  %83 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %82
  %84 = load i32, i32* %8, align 4
  %85 = getelementptr inbounds [10 x i32], [10 x i32]* %83, i32 0, i32 %84
  store i32 %81, i32* %85, align 4
  %86 = load i32, i32* %5, align 4
  %87 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %86
  %88 = load i32, i32* %8, align 4
  %89 = getelementptr inbounds [10 x i32], [10 x i32]* %87, i32 0, i32 %88
  %90 = load i32, i32* %89, align 4
  %91 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %90
  %92 = load i32, i32* %5, align 4
  %93 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %92
  %94 = load i32, i32* %8, align 4
  %95 = getelementptr inbounds [10 x i32], [10 x i32]* %93, i32 0, i32 %94
  %96 = load i32, i32* %95, align 4
  %97 = getelementptr inbounds [10 x i32], [10 x i32]* %91, i32 0, i32 %96
  %98 = load i32, i32* %97, align 4
  %99 = load i32, i32* %10, align 4
  %100 = add nsw i32 %98, %99
  %101 = load i32, i32* %5, align 4
  %102 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %101
  %103 = load i32, i32* %8, align 4
  %104 = getelementptr inbounds [10 x i32], [10 x i32]* %102, i32 0, i32 %103
  %105 = load i32, i32* %104, align 4
  %106 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %105
  %107 = load i32, i32* %5, align 4
  %108 = getelementptr inbounds [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %107
  %109 = load i32, i32* %8, align 4
  %110 = getelementptr inbounds [10 x i32], [10 x i32]* %108, i32 0, i32 %109
  %111 = load i32, i32* %110, align 4
  %112 = getelementptr inbounds [10 x i32], [10 x i32]* %106, i32 0, i32 %111
  store i32 %100, i32* %112, align 4
  %113 = load i32, i32* %10, align 4
  store i32 %113, i32* %4, align 4
  br label %118

114:                                              ; preds = %63
  %115 = load i32, i32* %8, align 4
  %116 = add nsw i32 %115, 1
  store i32 %116, i32* %8, align 4
  br label %19, !llvm.loop !6

117:                                              ; preds = %19
  store i32 0, i32* %4, align 4
  br label %118

118:                                              ; preds = %117, %74, %14
  %119 = load i32, i32* %4, align 4
  ret i32 %119
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @max_flow(i32 %0, i32 %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  store i32 %1, i32* %4, align 4
  store i32 0, i32* %5, align 4
  br label %7

7:                                                ; preds = %2, %15
  call void @my_memset(i32* getelementptr inbounds ([10 x i32], [10 x i32]* @used, i32 0, i32 0), i32 0, i32 10)
  %8 = load i32, i32* %3, align 4
  %9 = load i32, i32* %4, align 4
  %10 = call i32 @dfs(i32 %8, i32 %9, i32 1879048192)
  store i32 %10, i32* %6, align 4
  %11 = load i32, i32* %6, align 4
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %15

13:                                               ; preds = %7
  %14 = load i32, i32* %5, align 4
  ret i32 %14

15:                                               ; preds = %7
  %16 = load i32, i32* %5, align 4
  %17 = load i32, i32* %6, align 4
  %18 = add nsw i32 %16, %17
  store i32 %18, i32* %5, align 4
  br label %7
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %7 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %7, i32* %2, align 4
  %8 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %8, i32* %3, align 4
  call void @my_memset(i32* getelementptr inbounds ([10 x i32], [10 x i32]* @size, i32 0, i32 0), i32 0, i32 10)
  br label %9

9:                                                ; preds = %12, %0
  %10 = load i32, i32* %3, align 4
  %11 = icmp sgt i32 %10, 0
  br i1 %11, label %12, label %21

12:                                               ; preds = %9
  %13 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %13, i32* %4, align 4
  %14 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %14, i32* %5, align 4
  %15 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %15, i32* %6, align 4
  %16 = load i32, i32* %4, align 4
  %17 = load i32, i32* %5, align 4
  %18 = load i32, i32* %6, align 4
  call void @add_node(i32 %16, i32 %17, i32 %18)
  %19 = load i32, i32* %3, align 4
  %20 = sub nsw i32 %19, 1
  store i32 %20, i32* %3, align 4
  br label %9, !llvm.loop !7

21:                                               ; preds = %9
  %22 = load i32, i32* %2, align 4
  %23 = call i32 @max_flow(i32 1, i32 %22)
  %24 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %23)
  %25 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  ret i32 0
}

declare dso_local i32 @getint(...) #1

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
