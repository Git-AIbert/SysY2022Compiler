; ModuleID = '62_percolation.c'
source_filename = "62_percolation.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@array = dso_local global [110 x i32] zeroinitializer, align 4
@n = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local void @init(i32 %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  store i32 1, i32* %3, align 4
  br label %4

4:                                                ; preds = %11, %1
  %5 = load i32, i32* %3, align 4
  %6 = load i32, i32* %2, align 4
  %7 = load i32, i32* %2, align 4
  %8 = mul nsw i32 %6, %7
  %9 = add nsw i32 %8, 1
  %10 = icmp sle i32 %5, %9
  br i1 %10, label %11, label %16

11:                                               ; preds = %4
  %12 = load i32, i32* %3, align 4
  %13 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %12
  store i32 -1, i32* %13, align 4
  %14 = load i32, i32* %3, align 4
  %15 = add nsw i32 %14, 1
  store i32 %15, i32* %3, align 4
  br label %4, !llvm.loop !4

16:                                               ; preds = %4
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @findfa(i32 %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  %4 = load i32, i32* %3, align 4
  %5 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %4
  %6 = load i32, i32* %5, align 4
  %7 = load i32, i32* %3, align 4
  %8 = icmp eq i32 %6, %7
  br i1 %8, label %9, label %11

9:                                                ; preds = %1
  %10 = load i32, i32* %3, align 4
  store i32 %10, i32* %2, align 4
  br label %21

11:                                               ; preds = %1
  %12 = load i32, i32* %3, align 4
  %13 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = call i32 @findfa(i32 %14)
  %16 = load i32, i32* %3, align 4
  %17 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %16
  store i32 %15, i32* %17, align 4
  %18 = load i32, i32* %3, align 4
  %19 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %18
  %20 = load i32, i32* %19, align 4
  store i32 %20, i32* %2, align 4
  br label %21

21:                                               ; preds = %11, %9
  %22 = load i32, i32* %2, align 4
  ret i32 %22
}

; Function Attrs: noinline nounwind optnone
define dso_local void @mmerge(i32 %0, i32 %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  store i32 %1, i32* %4, align 4
  %7 = load i32, i32* %3, align 4
  %8 = call i32 @findfa(i32 %7)
  store i32 %8, i32* %5, align 4
  %9 = load i32, i32* %4, align 4
  %10 = call i32 @findfa(i32 %9)
  store i32 %10, i32* %6, align 4
  %11 = load i32, i32* %5, align 4
  %12 = load i32, i32* %6, align 4
  %13 = icmp ne i32 %11, %12
  br i1 %13, label %14, label %18

14:                                               ; preds = %2
  %15 = load i32, i32* %6, align 4
  %16 = load i32, i32* %5, align 4
  %17 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %16
  store i32 %15, i32* %17, align 4
  br label %18

18:                                               ; preds = %14, %2
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  store i32 1, i32* %2, align 4
  br label %11

11:                                               ; preds = %142, %0
  %12 = load i32, i32* %2, align 4
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %14, label %143

14:                                               ; preds = %11
  %15 = load i32, i32* %2, align 4
  %16 = sub nsw i32 %15, 1
  store i32 %16, i32* %2, align 4
  store i32 4, i32* @n, align 4
  store i32 10, i32* %3, align 4
  store i32 0, i32* %6, align 4
  store i32 0, i32* %7, align 4
  %17 = load i32, i32* @n, align 4
  call void @init(i32 %17)
  %18 = load i32, i32* @n, align 4
  %19 = load i32, i32* @n, align 4
  %20 = mul nsw i32 %18, %19
  %21 = add nsw i32 %20, 1
  store i32 %21, i32* %8, align 4
  br label %22

22:                                               ; preds = %133, %14
  %23 = load i32, i32* %6, align 4
  %24 = load i32, i32* %3, align 4
  %25 = icmp slt i32 %23, %24
  br i1 %25, label %26, label %136

26:                                               ; preds = %22
  %27 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %27, i32* %4, align 4
  %28 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %28, i32* %5, align 4
  %29 = load i32, i32* %7, align 4
  %30 = icmp ne i32 %29, 0
  br i1 %30, label %133, label %31

31:                                               ; preds = %26
  %32 = load i32, i32* @n, align 4
  %33 = load i32, i32* %4, align 4
  %34 = sub nsw i32 %33, 1
  %35 = mul nsw i32 %32, %34
  %36 = load i32, i32* %5, align 4
  %37 = add nsw i32 %35, %36
  store i32 %37, i32* %9, align 4
  %38 = load i32, i32* %9, align 4
  %39 = load i32, i32* %9, align 4
  %40 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %39
  store i32 %38, i32* %40, align 4
  %41 = load i32, i32* %4, align 4
  %42 = icmp eq i32 %41, 1
  br i1 %42, label %43, label %45

43:                                               ; preds = %31
  store i32 0, i32* getelementptr inbounds ([110 x i32], [110 x i32]* @array, i32 0, i32 0), align 4
  %44 = load i32, i32* %9, align 4
  call void @mmerge(i32 %44, i32 0)
  br label %45

45:                                               ; preds = %43, %31
  %46 = load i32, i32* %4, align 4
  %47 = load i32, i32* @n, align 4
  %48 = icmp eq i32 %46, %47
  br i1 %48, label %49, label %55

49:                                               ; preds = %45
  %50 = load i32, i32* %8, align 4
  %51 = load i32, i32* %8, align 4
  %52 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %51
  store i32 %50, i32* %52, align 4
  %53 = load i32, i32* %9, align 4
  %54 = load i32, i32* %8, align 4
  call void @mmerge(i32 %53, i32 %54)
  br label %55

55:                                               ; preds = %49, %45
  %56 = load i32, i32* %5, align 4
  %57 = load i32, i32* @n, align 4
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %59, label %69

59:                                               ; preds = %55
  %60 = load i32, i32* %9, align 4
  %61 = add nsw i32 %60, 1
  %62 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %61
  %63 = load i32, i32* %62, align 4
  %64 = icmp ne i32 %63, -1
  br i1 %64, label %65, label %69

65:                                               ; preds = %59
  %66 = load i32, i32* %9, align 4
  %67 = load i32, i32* %9, align 4
  %68 = add nsw i32 %67, 1
  call void @mmerge(i32 %66, i32 %68)
  br label %69

69:                                               ; preds = %65, %59, %55
  %70 = load i32, i32* %5, align 4
  %71 = icmp sgt i32 %70, 1
  br i1 %71, label %72, label %82

72:                                               ; preds = %69
  %73 = load i32, i32* %9, align 4
  %74 = sub nsw i32 %73, 1
  %75 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %74
  %76 = load i32, i32* %75, align 4
  %77 = icmp ne i32 %76, -1
  br i1 %77, label %78, label %82

78:                                               ; preds = %72
  %79 = load i32, i32* %9, align 4
  %80 = load i32, i32* %9, align 4
  %81 = sub nsw i32 %80, 1
  call void @mmerge(i32 %79, i32 %81)
  br label %82

82:                                               ; preds = %78, %72, %69
  %83 = load i32, i32* %4, align 4
  %84 = load i32, i32* @n, align 4
  %85 = icmp slt i32 %83, %84
  br i1 %85, label %86, label %98

86:                                               ; preds = %82
  %87 = load i32, i32* %9, align 4
  %88 = load i32, i32* @n, align 4
  %89 = add nsw i32 %87, %88
  %90 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %89
  %91 = load i32, i32* %90, align 4
  %92 = icmp ne i32 %91, -1
  br i1 %92, label %93, label %98

93:                                               ; preds = %86
  %94 = load i32, i32* %9, align 4
  %95 = load i32, i32* %9, align 4
  %96 = load i32, i32* @n, align 4
  %97 = add nsw i32 %95, %96
  call void @mmerge(i32 %94, i32 %97)
  br label %98

98:                                               ; preds = %93, %86, %82
  %99 = load i32, i32* %4, align 4
  %100 = icmp sgt i32 %99, 1
  br i1 %100, label %101, label %113

101:                                              ; preds = %98
  %102 = load i32, i32* %9, align 4
  %103 = load i32, i32* @n, align 4
  %104 = sub nsw i32 %102, %103
  %105 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %104
  %106 = load i32, i32* %105, align 4
  %107 = icmp ne i32 %106, -1
  br i1 %107, label %108, label %113

108:                                              ; preds = %101
  %109 = load i32, i32* %9, align 4
  %110 = load i32, i32* %9, align 4
  %111 = load i32, i32* @n, align 4
  %112 = sub nsw i32 %110, %111
  call void @mmerge(i32 %109, i32 %112)
  br label %113

113:                                              ; preds = %108, %101, %98
  %114 = load i32, i32* getelementptr inbounds ([110 x i32], [110 x i32]* @array, i32 0, i32 0), align 4
  %115 = icmp ne i32 %114, -1
  br i1 %115, label %116, label %132

116:                                              ; preds = %113
  %117 = load i32, i32* %8, align 4
  %118 = getelementptr inbounds [110 x i32], [110 x i32]* @array, i32 0, i32 %117
  %119 = load i32, i32* %118, align 4
  %120 = icmp ne i32 %119, -1
  br i1 %120, label %121, label %132

121:                                              ; preds = %116
  %122 = call i32 @findfa(i32 0)
  %123 = load i32, i32* %8, align 4
  %124 = call i32 @findfa(i32 %123)
  %125 = icmp eq i32 %122, %124
  br i1 %125, label %126, label %132

126:                                              ; preds = %121
  store i32 1, i32* %7, align 4
  %127 = load i32, i32* %6, align 4
  %128 = add nsw i32 %127, 1
  store i32 %128, i32* %10, align 4
  %129 = load i32, i32* %10, align 4
  %130 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %129)
  %131 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  br label %132

132:                                              ; preds = %126, %121, %116, %113
  br label %133

133:                                              ; preds = %132, %26
  %134 = load i32, i32* %6, align 4
  %135 = add nsw i32 %134, 1
  store i32 %135, i32* %6, align 4
  br label %22, !llvm.loop !6

136:                                              ; preds = %22
  %137 = load i32, i32* %7, align 4
  %138 = icmp ne i32 %137, 0
  br i1 %138, label %142, label %139

139:                                              ; preds = %136
  %140 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 -1)
  %141 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  br label %142

142:                                              ; preds = %139, %136
  br label %11, !llvm.loop !7

143:                                              ; preds = %11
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
