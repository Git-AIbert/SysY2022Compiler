; ModuleID = '99_matrix_tran.c'
source_filename = "99_matrix_tran.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@N = dso_local global i32 0, align 4
@M = dso_local global i32 0, align 4
@L = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @tran(float* %0, float* %1, float* %2, float* %3, float* %4, float* %5, float* %6, float* %7, float* %8) #0 {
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
  %20 = load float*, float** %12, align 4
  %21 = getelementptr inbounds float, float* %20, i32 1
  %22 = load float, float* %21, align 4
  %23 = load float*, float** %17, align 4
  %24 = getelementptr inbounds float, float* %23, i32 2
  store float %22, float* %24, align 4
  %25 = load float*, float** %11, align 4
  %26 = getelementptr inbounds float, float* %25, i32 2
  %27 = load float, float* %26, align 4
  %28 = load float*, float** %18, align 4
  %29 = getelementptr inbounds float, float* %28, i32 1
  store float %27, float* %29, align 4
  %30 = load float*, float** %11, align 4
  %31 = getelementptr inbounds float, float* %30, i32 0
  %32 = load float, float* %31, align 4
  %33 = load float*, float** %16, align 4
  %34 = getelementptr inbounds float, float* %33, i32 1
  store float %32, float* %34, align 4
  %35 = load float*, float** %12, align 4
  %36 = getelementptr inbounds float, float* %35, i32 0
  %37 = load float, float* %36, align 4
  %38 = load float*, float** %16, align 4
  %39 = getelementptr inbounds float, float* %38, i32 2
  store float %37, float* %39, align 4
  %40 = load float*, float** %10, align 4
  %41 = getelementptr inbounds float, float* %40, i32 1
  %42 = load float, float* %41, align 4
  %43 = load float*, float** %17, align 4
  %44 = getelementptr inbounds float, float* %43, i32 0
  store float %42, float* %44, align 4
  %45 = load float*, float** %10, align 4
  %46 = getelementptr inbounds float, float* %45, i32 2
  %47 = load float, float* %46, align 4
  %48 = load float*, float** %18, align 4
  %49 = getelementptr inbounds float, float* %48, i32 0
  store float %47, float* %49, align 4
  %50 = load float*, float** %11, align 4
  %51 = getelementptr inbounds float, float* %50, i32 1
  %52 = load float, float* %51, align 4
  %53 = load float*, float** %17, align 4
  %54 = getelementptr inbounds float, float* %53, i32 1
  store float %52, float* %54, align 4
  %55 = load float*, float** %12, align 4
  %56 = getelementptr inbounds float, float* %55, i32 2
  %57 = load float, float* %56, align 4
  %58 = load float*, float** %18, align 4
  %59 = getelementptr inbounds float, float* %58, i32 2
  store float %57, float* %59, align 4
  %60 = load float*, float** %10, align 4
  %61 = getelementptr inbounds float, float* %60, i32 0
  %62 = load float, float* %61, align 4
  %63 = load float*, float** %16, align 4
  %64 = getelementptr inbounds float, float* %63, i32 0
  store float %62, float* %64, align 4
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

13:                                               ; preds = %17, %0
  %14 = load i32, i32* %11, align 4
  %15 = load i32, i32* @M, align 4
  %16 = icmp slt i32 %14, %15
  br i1 %16, label %17, label %44

17:                                               ; preds = %13
  %18 = load i32, i32* %11, align 4
  %19 = sitofp i32 %18 to float
  %20 = load i32, i32* %11, align 4
  %21 = getelementptr inbounds [3 x float], [3 x float]* %2, i32 0, i32 %20
  store float %19, float* %21, align 4
  %22 = load i32, i32* %11, align 4
  %23 = sitofp i32 %22 to float
  %24 = load i32, i32* %11, align 4
  %25 = getelementptr inbounds [3 x float], [3 x float]* %3, i32 0, i32 %24
  store float %23, float* %25, align 4
  %26 = load i32, i32* %11, align 4
  %27 = sitofp i32 %26 to float
  %28 = load i32, i32* %11, align 4
  %29 = getelementptr inbounds [3 x float], [3 x float]* %4, i32 0, i32 %28
  store float %27, float* %29, align 4
  %30 = load i32, i32* %11, align 4
  %31 = sitofp i32 %30 to float
  %32 = load i32, i32* %11, align 4
  %33 = getelementptr inbounds [3 x float], [3 x float]* %5, i32 0, i32 %32
  store float %31, float* %33, align 4
  %34 = load i32, i32* %11, align 4
  %35 = sitofp i32 %34 to float
  %36 = load i32, i32* %11, align 4
  %37 = getelementptr inbounds [3 x float], [3 x float]* %6, i32 0, i32 %36
  store float %35, float* %37, align 4
  %38 = load i32, i32* %11, align 4
  %39 = sitofp i32 %38 to float
  %40 = load i32, i32* %11, align 4
  %41 = getelementptr inbounds [3 x float], [3 x float]* %7, i32 0, i32 %40
  store float %39, float* %41, align 4
  %42 = load i32, i32* %11, align 4
  %43 = add nsw i32 %42, 1
  store i32 %43, i32* %11, align 4
  br label %13, !llvm.loop !4

44:                                               ; preds = %13
  %45 = getelementptr inbounds [3 x float], [3 x float]* %2, i32 0, i32 0
  %46 = getelementptr inbounds [3 x float], [3 x float]* %3, i32 0, i32 0
  %47 = getelementptr inbounds [3 x float], [3 x float]* %4, i32 0, i32 0
  %48 = getelementptr inbounds [3 x float], [3 x float]* %5, i32 0, i32 0
  %49 = getelementptr inbounds [3 x float], [3 x float]* %6, i32 0, i32 0
  %50 = getelementptr inbounds [3 x float], [3 x float]* %7, i32 0, i32 0
  %51 = getelementptr inbounds [6 x float], [6 x float]* %8, i32 0, i32 0
  %52 = getelementptr inbounds [3 x float], [3 x float]* %9, i32 0, i32 0
  %53 = getelementptr inbounds [3 x float], [3 x float]* %10, i32 0, i32 0
  %54 = call i32 @tran(float* %45, float* %46, float* %47, float* %48, float* %49, float* %50, float* %51, float* %52, float* %53)
  store i32 %54, i32* %11, align 4
  br label %55

55:                                               ; preds = %59, %44
  %56 = load i32, i32* %11, align 4
  %57 = load i32, i32* @N, align 4
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %59, label %68

59:                                               ; preds = %55
  %60 = load i32, i32* %11, align 4
  %61 = getelementptr inbounds [6 x float], [6 x float]* %8, i32 0, i32 %60
  %62 = load float, float* %61, align 4
  %63 = fptosi float %62 to i32
  store i32 %63, i32* %12, align 4
  %64 = load i32, i32* %12, align 4
  %65 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %64)
  %66 = load i32, i32* %11, align 4
  %67 = add nsw i32 %66, 1
  store i32 %67, i32* %11, align 4
  br label %55, !llvm.loop !6

68:                                               ; preds = %55
  store i32 10, i32* %12, align 4
  %69 = load i32, i32* %12, align 4
  %70 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %69)
  store i32 0, i32* %11, align 4
  br label %71

71:                                               ; preds = %75, %68
  %72 = load i32, i32* %11, align 4
  %73 = load i32, i32* @N, align 4
  %74 = icmp slt i32 %72, %73
  br i1 %74, label %75, label %84

75:                                               ; preds = %71
  %76 = load i32, i32* %11, align 4
  %77 = getelementptr inbounds [3 x float], [3 x float]* %9, i32 0, i32 %76
  %78 = load float, float* %77, align 4
  %79 = fptosi float %78 to i32
  store i32 %79, i32* %12, align 4
  %80 = load i32, i32* %12, align 4
  %81 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %80)
  %82 = load i32, i32* %11, align 4
  %83 = add nsw i32 %82, 1
  store i32 %83, i32* %11, align 4
  br label %71, !llvm.loop !7

84:                                               ; preds = %71
  store i32 10, i32* %12, align 4
  store i32 0, i32* %11, align 4
  %85 = load i32, i32* %12, align 4
  %86 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %85)
  br label %87

87:                                               ; preds = %91, %84
  %88 = load i32, i32* %11, align 4
  %89 = load i32, i32* @N, align 4
  %90 = icmp slt i32 %88, %89
  br i1 %90, label %91, label %100

91:                                               ; preds = %87
  %92 = load i32, i32* %11, align 4
  %93 = getelementptr inbounds [3 x float], [3 x float]* %10, i32 0, i32 %92
  %94 = load float, float* %93, align 4
  %95 = fptosi float %94 to i32
  store i32 %95, i32* %12, align 4
  %96 = load i32, i32* %12, align 4
  %97 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %96)
  %98 = load i32, i32* %11, align 4
  %99 = add nsw i32 %98, 1
  store i32 %99, i32* %11, align 4
  br label %87, !llvm.loop !8

100:                                              ; preds = %87
  store i32 10, i32* %12, align 4
  %101 = load i32, i32* %12, align 4
  %102 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %101)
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
