; ModuleID = '95_float.c'
source_filename = "95_float.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@RADIUS = dso_local constant float 5.500000e+00, align 4
@PI = dso_local constant float 0x400921FB60000000, align 4
@EPS = dso_local constant float 0x3EB0C6F7A0000000, align 4
@PI_HEX = dso_local constant float 0x400921FB60000000, align 4
@HEX2 = dso_local constant float 7.812500e-02, align 4
@FACT = dso_local constant float -3.300000e+04, align 4
@EVAL1 = dso_local constant float 0x4057C21FC0000000, align 4
@EVAL2 = dso_local constant float 0x4041475CE0000000, align 4
@EVAL3 = dso_local constant float 0x4041475CE0000000, align 4
@CONV1 = dso_local constant float 2.330000e+02, align 4
@CONV2 = dso_local constant float 4.095000e+03, align 4
@MAX = dso_local constant i32 1000000000, align 4
@TWO = dso_local constant i32 2, align 4
@THREE = dso_local constant i32 3, align 4
@FIVE = dso_local constant i32 5, align 4

; Function Attrs: noinline nounwind optnone
define dso_local float @float_abs(float %0) #0 {
  %2 = alloca float, align 4
  %3 = alloca float, align 4
  store float %0, float* %3, align 4
  %4 = load float, float* %3, align 4
  %5 = fcmp olt float %4, 0.000000e+00
  br i1 %5, label %6, label %9

6:                                                ; preds = %1
  %7 = load float, float* %3, align 4
  %8 = fneg float %7
  store float %8, float* %2, align 4
  br label %11

9:                                                ; preds = %1
  %10 = load float, float* %3, align 4
  store float %10, float* %2, align 4
  br label %11

11:                                               ; preds = %9, %6
  %12 = load float, float* %2, align 4
  ret float %12
}

; Function Attrs: noinline nounwind optnone
define dso_local float @circle_area(i32 %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  %3 = load i32, i32* %2, align 4
  %4 = sitofp i32 %3 to float
  %5 = fmul float 0x400921FB60000000, %4
  %6 = load i32, i32* %2, align 4
  %7 = sitofp i32 %6 to float
  %8 = fmul float %5, %7
  %9 = load i32, i32* %2, align 4
  %10 = load i32, i32* %2, align 4
  %11 = mul nsw i32 %9, %10
  %12 = sitofp i32 %11 to float
  %13 = fmul float %12, 0x400921FB60000000
  %14 = fadd float %8, %13
  %15 = fdiv float %14, 2.000000e+00
  ret float %15
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @float_eq(float %0, float %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca float, align 4
  %5 = alloca float, align 4
  store float %0, float* %4, align 4
  store float %1, float* %5, align 4
  %6 = load float, float* %4, align 4
  %7 = load float, float* %5, align 4
  %8 = fsub float %6, %7
  %9 = call float @float_abs(float %8)
  %10 = fcmp olt float %9, 0x3EB0C6F7A0000000
  br i1 %10, label %11, label %12

11:                                               ; preds = %2
  store i32 1, i32* %3, align 4
  br label %13

12:                                               ; preds = %2
  store i32 0, i32* %3, align 4
  br label %13

13:                                               ; preds = %12, %11
  %14 = load i32, i32* %3, align 4
  ret i32 %14
}

; Function Attrs: noinline nounwind optnone
define dso_local void @error() #0 {
  %1 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 101)
  %2 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 114)
  %3 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 114)
  %4 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 111)
  %5 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 114)
  %6 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  ret void
}

declare dso_local i32 @putch(...) #1

; Function Attrs: noinline nounwind optnone
define dso_local void @ok() #0 {
  %1 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 111)
  %2 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 107)
  %3 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @assert(i32 %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  %3 = load i32, i32* %2, align 4
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %6, label %5

5:                                                ; preds = %1
  call void @error()
  br label %7

6:                                                ; preds = %1
  call void @ok()
  br label %7

7:                                                ; preds = %6, %5
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @assert_not(i32 %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  %3 = load i32, i32* %2, align 4
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  call void @error()
  br label %7

6:                                                ; preds = %1
  call void @ok()
  br label %7

7:                                                ; preds = %6, %5
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca [10 x float], align 4
  %5 = alloca i32, align 4
  %6 = alloca float, align 4
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  store i32 0, i32* %1, align 4
  %9 = call i32 @float_eq(float 7.812500e-02, float -3.300000e+04)
  call void @assert_not(i32 %9)
  %10 = call i32 @float_eq(float 0x4057C21FC0000000, float 0x4041475CE0000000)
  call void @assert_not(i32 %10)
  %11 = call i32 @float_eq(float 0x4041475CE0000000, float 0x4041475CE0000000)
  call void @assert(i32 %11)
  %12 = call float @circle_area(i32 5)
  %13 = call float @circle_area(i32 5)
  %14 = call i32 @float_eq(float %12, float %13)
  call void @assert(i32 %14)
  %15 = call i32 @float_eq(float 2.330000e+02, float 4.095000e+03)
  call void @assert_not(i32 %15)
  br i1 true, label %16, label %17

16:                                               ; preds = %0
  call void @ok()
  br label %17

17:                                               ; preds = %16, %0
  call void @ok()
  call void @ok()
  store i32 1, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %18 = bitcast [10 x float]* %4 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %18, i8 0, i32 40, i1 false)
  %19 = bitcast i8* %18 to <{ float, float, [8 x float] }>*
  %20 = getelementptr inbounds <{ float, float, [8 x float] }>, <{ float, float, [8 x float] }>* %19, i32 0, i32 0
  store float 1.000000e+00, float* %20, align 4
  %21 = getelementptr inbounds <{ float, float, [8 x float] }>, <{ float, float, [8 x float] }>* %19, i32 0, i32 1
  store float 2.000000e+00, float* %21, align 4
  %22 = getelementptr inbounds [10 x float], [10 x float]* %4, i32 0, i32 0
  %23 = call i32 bitcast (i32 (...)* @getfarray to i32 (float*)*)(float* %22)
  store i32 %23, i32* %5, align 4
  br label %24

24:                                               ; preds = %27, %17
  %25 = load i32, i32* %2, align 4
  %26 = icmp slt i32 %25, 1000000000
  br i1 %26, label %27, label %58

27:                                               ; preds = %24
  %28 = call i32 bitcast (i32 (...)* @getfloat to i32 ()*)()
  %29 = sitofp i32 %28 to float
  store float %29, float* %6, align 4
  %30 = load float, float* %6, align 4
  %31 = fmul float 0x400921FB60000000, %30
  %32 = load float, float* %6, align 4
  %33 = fmul float %31, %32
  store float %33, float* %7, align 4
  %34 = load float, float* %6, align 4
  %35 = fptosi float %34 to i32
  %36 = call float @circle_area(i32 %35)
  store float %36, float* %8, align 4
  %37 = load i32, i32* %3, align 4
  %38 = getelementptr inbounds [10 x float], [10 x float]* %4, i32 0, i32 %37
  %39 = load float, float* %38, align 4
  %40 = load float, float* %6, align 4
  %41 = fadd float %39, %40
  %42 = load i32, i32* %3, align 4
  %43 = getelementptr inbounds [10 x float], [10 x float]* %4, i32 0, i32 %42
  store float %41, float* %43, align 4
  %44 = load float, float* %7, align 4
  %45 = fpext float %44 to double
  %46 = call i32 bitcast (i32 (...)* @putfloat to i32 (double)*)(double %45)
  %47 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 32)
  %48 = load float, float* %8, align 4
  %49 = fpext float %48 to double
  %50 = call i32 bitcast (i32 (...)* @putint to i32 (double)*)(double %49)
  %51 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %52 = load i32, i32* %2, align 4
  %53 = sitofp i32 %52 to double
  %54 = fmul double %53, 1.000000e+01
  %55 = fptosi double %54 to i32
  store i32 %55, i32* %2, align 4
  %56 = load i32, i32* %3, align 4
  %57 = add nsw i32 %56, 1
  store i32 %57, i32* %3, align 4
  br label %24, !llvm.loop !4

58:                                               ; preds = %24
  %59 = load i32, i32* %5, align 4
  %60 = getelementptr inbounds [10 x float], [10 x float]* %4, i32 0, i32 0
  %61 = call i32 bitcast (i32 (...)* @putfarray to i32 (i32, float*)*)(i32 %59, float* %60)
  ret i32 0
}

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i32(i8* nocapture writeonly, i8, i32, i1 immarg) #2

declare dso_local i32 @getfarray(...) #1

declare dso_local i32 @getfloat(...) #1

declare dso_local i32 @putfloat(...) #1

declare dso_local i32 @putint(...) #1

declare dso_local i32 @putfarray(...) #1

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { argmemonly nofree nounwind willreturn writeonly }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"min_enum_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"Homebrew clang version 13.0.1"}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.mustprogress"}
