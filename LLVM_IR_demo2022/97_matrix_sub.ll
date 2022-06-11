; ModuleID = '97_matrix_sub.c'
source_filename = "97_matrix_sub.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@N = dso_local global i32 0, align 4
@M = dso_local global i32 0, align 4
@L = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @sub(float* %0, float* %1, float* %2, float* %3, float* %4, float* %5, float* %6, float* %7, float* %8) #0 {
  %10 = alloca float*, align 4
  %11 = alloca float*, align 4
  %12 = alloca float*, align 4
  %13 = alloca float*, align 4
  %14 = alloca float*, align 4
  %15 = alloca float*, align 4
  %16 = alloca float*, align 4
  %17 = alloca float*, align 4
  %18 = alloca float*, align 4
  %19 = alloca i32, align 4
  store float* %0, float** %10, align 4
  store float* %1, float** %11, align 4
  store float* %2, float** %12, align 4
  store float* %3, float** %13, align 4
  store float* %4, float** %14, align 4
  store float* %5, float** %15, align 4
  store float* %6, float** %16, align 4
  store float* %7, float** %17, align 4
  store float* %8, float** %18, align 4
  store i32 0, i32* %19, align 4
  br label %20

20:                                               ; preds = %23, %9
  %21 = load i32, i32* %19, align 4
  %22 = icmp slt i32 %21, 3
  br i1 %22, label %23, label %62

23:                                               ; preds = %20
  %24 = load float*, float** %10, align 4
  %25 = load i32, i32* %19, align 4
  %26 = getelementptr inbounds float, float* %24, i32 %25
  %27 = load float, float* %26, align 4
  %28 = load float*, float** %13, align 4
  %29 = load i32, i32* %19, align 4
  %30 = getelementptr inbounds float, float* %28, i32 %29
  %31 = load float, float* %30, align 4
  %32 = fsub float %27, %31
  %33 = load float*, float** %16, align 4
  %34 = load i32, i32* %19, align 4
  %35 = getelementptr inbounds float, float* %33, i32 %34
  store float %32, float* %35, align 4
  %36 = load float*, float** %11, align 4
  %37 = load i32, i32* %19, align 4
  %38 = getelementptr inbounds float, float* %36, i32 %37
  %39 = load float, float* %38, align 4
  %40 = load float*, float** %14, align 4
  %41 = load i32, i32* %19, align 4
  %42 = getelementptr inbounds float, float* %40, i32 %41
  %43 = load float, float* %42, align 4
  %44 = fsub float %39, %43
  %45 = load float*, float** %17, align 4
  %46 = load i32, i32* %19, align 4
  %47 = getelementptr inbounds float, float* %45, i32 %46
  store float %44, float* %47, align 4
  %48 = load float*, float** %12, align 4
  %49 = load i32, i32* %19, align 4
  %50 = getelementptr inbounds float, float* %48, i32 %49
  %51 = load float, float* %50, align 4
  %52 = load float*, float** %15, align 4
  %53 = load i32, i32* %19, align 4
  %54 = getelementptr inbounds float, float* %52, i32 %53
  %55 = load float, float* %54, align 4
  %56 = fsub float %51, %55
  %57 = load float*, float** %18, align 4
  %58 = load i32, i32* %19, align 4
  %59 = getelementptr inbounds float, float* %57, i32 %58
  store float %56, float* %59, align 4
  %60 = load i32, i32* %19, align 4
  %61 = add nsw i32 %60, 1
  store i32 %61, i32* %19, align 4
  br label %20, !llvm.loop !4

62:                                               ; preds = %20
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x float], align 4
  %3 = alloca [3 x float], align 4
  %4 = alloca [3 x float], align 4
  %5 = alloca [3 x float], align 4
  %6 = alloca [3 x float], align 4
  %7 = alloca [3 x float], align 4
  %8 = alloca [6 x float], align 4
  %9 = alloca [3 x float], align 4
  %10 = alloca [3 x float], align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  store i32 3, i32* @N, align 4
  store i32 3, i32* @M, align 4
  store i32 3, i32* @L, align 4
  store i32 0, i32* %11, align 4
  br label %13

13:                                               ; preds = %16, %0
  %14 = load i32, i32* %11, align 4
  %15 = icmp slt i32 %14, 3
  br i1 %15, label %16, label %43

16:                                               ; preds = %13
  %17 = load i32, i32* %11, align 4
  %18 = sitofp i32 %17 to float
  %19 = load i32, i32* %11, align 4
  %20 = getelementptr inbounds [3 x float], [3 x float]* %2, i32 0, i32 %19
  store float %18, float* %20, align 4
  %21 = load i32, i32* %11, align 4
  %22 = sitofp i32 %21 to float
  %23 = load i32, i32* %11, align 4
  %24 = getelementptr inbounds [3 x float], [3 x float]* %3, i32 0, i32 %23
  store float %22, float* %24, align 4
  %25 = load i32, i32* %11, align 4
  %26 = sitofp i32 %25 to float
  %27 = load i32, i32* %11, align 4
  %28 = getelementptr inbounds [3 x float], [3 x float]* %4, i32 0, i32 %27
  store float %26, float* %28, align 4
  %29 = load i32, i32* %11, align 4
  %30 = sitofp i32 %29 to float
  %31 = load i32, i32* %11, align 4
  %32 = getelementptr inbounds [3 x float], [3 x float]* %5, i32 0, i32 %31
  store float %30, float* %32, align 4
  %33 = load i32, i32* %11, align 4
  %34 = sitofp i32 %33 to float
  %35 = load i32, i32* %11, align 4
  %36 = getelementptr inbounds [3 x float], [3 x float]* %6, i32 0, i32 %35
  store float %34, float* %36, align 4
  %37 = load i32, i32* %11, align 4
  %38 = sitofp i32 %37 to float
  %39 = load i32, i32* %11, align 4
  %40 = getelementptr inbounds [3 x float], [3 x float]* %7, i32 0, i32 %39
  store float %38, float* %40, align 4
  %41 = load i32, i32* %11, align 4
  %42 = add nsw i32 %41, 1
  store i32 %42, i32* %11, align 4
  br label %13, !llvm.loop !6

43:                                               ; preds = %13
  %44 = getelementptr inbounds [3 x float], [3 x float]* %2, i32 0, i32 0
  %45 = getelementptr inbounds [3 x float], [3 x float]* %3, i32 0, i32 0
  %46 = getelementptr inbounds [3 x float], [3 x float]* %4, i32 0, i32 0
  %47 = getelementptr inbounds [3 x float], [3 x float]* %5, i32 0, i32 0
  %48 = getelementptr inbounds [3 x float], [3 x float]* %6, i32 0, i32 0
  %49 = getelementptr inbounds [3 x float], [3 x float]* %7, i32 0, i32 0
  %50 = getelementptr inbounds [6 x float], [6 x float]* %8, i32 0, i32 0
  %51 = getelementptr inbounds [3 x float], [3 x float]* %9, i32 0, i32 0
  %52 = getelementptr inbounds [3 x float], [3 x float]* %10, i32 0, i32 0
  %53 = call i32 @sub(float* %44, float* %45, float* %46, float* %47, float* %48, float* %49, float* %50, float* %51, float* %52)
  store i32 %53, i32* %11, align 4
  br label %54

54:                                               ; preds = %57, %43
  %55 = load i32, i32* %11, align 4
  %56 = icmp slt i32 %55, 3
  br i1 %56, label %57, label %66

57:                                               ; preds = %54
  %58 = load i32, i32* %11, align 4
  %59 = getelementptr inbounds [6 x float], [6 x float]* %8, i32 0, i32 %58
  %60 = load float, float* %59, align 4
  %61 = fptosi float %60 to i32
  store i32 %61, i32* %12, align 4
  %62 = load i32, i32* %12, align 4
  %63 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %62)
  %64 = load i32, i32* %11, align 4
  %65 = add nsw i32 %64, 1
  store i32 %65, i32* %11, align 4
  br label %54, !llvm.loop !7

66:                                               ; preds = %54
  store i32 10, i32* %12, align 4
  store i32 0, i32* %11, align 4
  %67 = load i32, i32* %12, align 4
  %68 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %67)
  br label %69

69:                                               ; preds = %72, %66
  %70 = load i32, i32* %11, align 4
  %71 = icmp slt i32 %70, 3
  br i1 %71, label %72, label %81

72:                                               ; preds = %69
  %73 = load i32, i32* %11, align 4
  %74 = getelementptr inbounds [3 x float], [3 x float]* %9, i32 0, i32 %73
  %75 = load float, float* %74, align 4
  %76 = fptosi float %75 to i32
  store i32 %76, i32* %12, align 4
  %77 = load i32, i32* %12, align 4
  %78 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %77)
  %79 = load i32, i32* %11, align 4
  %80 = add nsw i32 %79, 1
  store i32 %80, i32* %11, align 4
  br label %69, !llvm.loop !8

81:                                               ; preds = %69
  store i32 10, i32* %12, align 4
  store i32 0, i32* %11, align 4
  %82 = load i32, i32* %12, align 4
  %83 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %82)
  br label %84

84:                                               ; preds = %87, %81
  %85 = load i32, i32* %11, align 4
  %86 = icmp slt i32 %85, 3
  br i1 %86, label %87, label %96

87:                                               ; preds = %84
  %88 = load i32, i32* %11, align 4
  %89 = getelementptr inbounds [3 x float], [3 x float]* %10, i32 0, i32 %88
  %90 = load float, float* %89, align 4
  %91 = fptosi float %90 to i32
  store i32 %91, i32* %12, align 4
  %92 = load i32, i32* %12, align 4
  %93 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %92)
  %94 = load i32, i32* %11, align 4
  %95 = add nsw i32 %94, 1
  store i32 %95, i32* %11, align 4
  br label %84, !llvm.loop !9

96:                                               ; preds = %84
  store i32 10, i32* %12, align 4
  %97 = load i32, i32* %12, align 4
  %98 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %97)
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
