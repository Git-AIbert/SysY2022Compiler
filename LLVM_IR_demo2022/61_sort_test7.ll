; ModuleID = '61_sort_test7.c'
source_filename = "61_sort_test7.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@buf = dso_local global [2 x [100 x i32]] zeroinitializer, align 4

; Function Attrs: noinline nounwind optnone
define dso_local void @merge_sort(i32 %0, i32 %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  store i32 %1, i32* %4, align 4
  %9 = load i32, i32* %3, align 4
  %10 = add nsw i32 %9, 1
  %11 = load i32, i32* %4, align 4
  %12 = icmp sge i32 %10, %11
  br i1 %12, label %13, label %14

13:                                               ; preds = %2
  br label %106

14:                                               ; preds = %2
  %15 = load i32, i32* %3, align 4
  %16 = load i32, i32* %4, align 4
  %17 = add nsw i32 %15, %16
  %18 = sdiv i32 %17, 2
  store i32 %18, i32* %5, align 4
  %19 = load i32, i32* %3, align 4
  %20 = load i32, i32* %5, align 4
  call void @merge_sort(i32 %19, i32 %20)
  %21 = load i32, i32* %5, align 4
  %22 = load i32, i32* %4, align 4
  call void @merge_sort(i32 %21, i32 %22)
  %23 = load i32, i32* %3, align 4
  store i32 %23, i32* %6, align 4
  %24 = load i32, i32* %5, align 4
  store i32 %24, i32* %7, align 4
  %25 = load i32, i32* %3, align 4
  store i32 %25, i32* %8, align 4
  br label %26

26:                                               ; preds = %60, %14
  %27 = load i32, i32* %6, align 4
  %28 = load i32, i32* %5, align 4
  %29 = icmp slt i32 %27, %28
  br i1 %29, label %30, label %34

30:                                               ; preds = %26
  %31 = load i32, i32* %7, align 4
  %32 = load i32, i32* %4, align 4
  %33 = icmp slt i32 %31, %32
  br label %34

34:                                               ; preds = %30, %26
  %35 = phi i1 [ false, %26 ], [ %33, %30 ]
  br i1 %35, label %36, label %63

36:                                               ; preds = %34
  %37 = load i32, i32* %6, align 4
  %38 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0), i32 0, i32 %37
  %39 = load i32, i32* %38, align 4
  %40 = load i32, i32* %7, align 4
  %41 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0), i32 0, i32 %40
  %42 = load i32, i32* %41, align 4
  %43 = icmp slt i32 %39, %42
  br i1 %43, label %44, label %52

44:                                               ; preds = %36
  %45 = load i32, i32* %6, align 4
  %46 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0), i32 0, i32 %45
  %47 = load i32, i32* %46, align 4
  %48 = load i32, i32* %8, align 4
  %49 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1), i32 0, i32 %48
  store i32 %47, i32* %49, align 4
  %50 = load i32, i32* %6, align 4
  %51 = add nsw i32 %50, 1
  store i32 %51, i32* %6, align 4
  br label %60

52:                                               ; preds = %36
  %53 = load i32, i32* %7, align 4
  %54 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0), i32 0, i32 %53
  %55 = load i32, i32* %54, align 4
  %56 = load i32, i32* %8, align 4
  %57 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1), i32 0, i32 %56
  store i32 %55, i32* %57, align 4
  %58 = load i32, i32* %7, align 4
  %59 = add nsw i32 %58, 1
  store i32 %59, i32* %7, align 4
  br label %60

60:                                               ; preds = %52, %44
  %61 = load i32, i32* %8, align 4
  %62 = add nsw i32 %61, 1
  store i32 %62, i32* %8, align 4
  br label %26, !llvm.loop !4

63:                                               ; preds = %34
  br label %64

64:                                               ; preds = %68, %63
  %65 = load i32, i32* %6, align 4
  %66 = load i32, i32* %5, align 4
  %67 = icmp slt i32 %65, %66
  br i1 %67, label %68, label %78

68:                                               ; preds = %64
  %69 = load i32, i32* %6, align 4
  %70 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0), i32 0, i32 %69
  %71 = load i32, i32* %70, align 4
  %72 = load i32, i32* %8, align 4
  %73 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1), i32 0, i32 %72
  store i32 %71, i32* %73, align 4
  %74 = load i32, i32* %6, align 4
  %75 = add nsw i32 %74, 1
  store i32 %75, i32* %6, align 4
  %76 = load i32, i32* %8, align 4
  %77 = add nsw i32 %76, 1
  store i32 %77, i32* %8, align 4
  br label %64, !llvm.loop !6

78:                                               ; preds = %64
  br label %79

79:                                               ; preds = %83, %78
  %80 = load i32, i32* %7, align 4
  %81 = load i32, i32* %4, align 4
  %82 = icmp slt i32 %80, %81
  br i1 %82, label %83, label %93

83:                                               ; preds = %79
  %84 = load i32, i32* %7, align 4
  %85 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0), i32 0, i32 %84
  %86 = load i32, i32* %85, align 4
  %87 = load i32, i32* %8, align 4
  %88 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1), i32 0, i32 %87
  store i32 %86, i32* %88, align 4
  %89 = load i32, i32* %7, align 4
  %90 = add nsw i32 %89, 1
  store i32 %90, i32* %7, align 4
  %91 = load i32, i32* %8, align 4
  %92 = add nsw i32 %91, 1
  store i32 %92, i32* %8, align 4
  br label %79, !llvm.loop !7

93:                                               ; preds = %79
  br label %94

94:                                               ; preds = %98, %93
  %95 = load i32, i32* %3, align 4
  %96 = load i32, i32* %4, align 4
  %97 = icmp slt i32 %95, %96
  br i1 %97, label %98, label %106

98:                                               ; preds = %94
  %99 = load i32, i32* %3, align 4
  %100 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1), i32 0, i32 %99
  %101 = load i32, i32* %100, align 4
  %102 = load i32, i32* %3, align 4
  %103 = getelementptr inbounds [100 x i32], [100 x i32]* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0), i32 0, i32 %102
  store i32 %101, i32* %103, align 4
  %104 = load i32, i32* %3, align 4
  %105 = add nsw i32 %104, 1
  store i32 %105, i32* %3, align 4
  br label %94, !llvm.loop !8

106:                                              ; preds = %13, %94
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %3 = call i32 bitcast (i32 (...)* @getarray to i32 (i32*)*)(i32* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 0))
  store i32 %3, i32* %2, align 4
  %4 = load i32, i32* %2, align 4
  call void @merge_sort(i32 0, i32 %4)
  %5 = load i32, i32* %2, align 4
  %6 = call i32 bitcast (i32 (...)* @putarray to i32 (i32, i32*)*)(i32 %5, i32* getelementptr inbounds ([2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 0))
  ret i32 0
}

declare dso_local i32 @getarray(...) #1

declare dso_local i32 @putarray(...) #1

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
