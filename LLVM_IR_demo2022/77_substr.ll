; ModuleID = '77_substr.c'
source_filename = "77_substr.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@__const.main.A = private unnamed_addr constant [15 x i32] [i32 8, i32 7, i32 4, i32 1, i32 2, i32 7, i32 0, i32 1, i32 9, i32 3, i32 4, i32 8, i32 3, i32 7, i32 0], align 4
@__const.main.B = private unnamed_addr constant [13 x i32] [i32 3, i32 9, i32 7, i32 1, i32 4, i32 2, i32 4, i32 3, i32 6, i32 8, i32 0, i32 1, i32 5], align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @MAX(i32 %0, i32 %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, i32* %4, align 4
  store i32 %1, i32* %5, align 4
  %6 = load i32, i32* %4, align 4
  %7 = load i32, i32* %5, align 4
  %8 = icmp eq i32 %6, %7
  br i1 %8, label %9, label %11

9:                                                ; preds = %2
  %10 = load i32, i32* %4, align 4
  store i32 %10, i32* %3, align 4
  br label %19

11:                                               ; preds = %2
  %12 = load i32, i32* %4, align 4
  %13 = load i32, i32* %5, align 4
  %14 = icmp sgt i32 %12, %13
  br i1 %14, label %15, label %17

15:                                               ; preds = %11
  %16 = load i32, i32* %4, align 4
  store i32 %16, i32* %3, align 4
  br label %19

17:                                               ; preds = %11
  %18 = load i32, i32* %5, align 4
  store i32 %18, i32* %3, align 4
  br label %19

19:                                               ; preds = %17, %15, %9
  %20 = load i32, i32* %3, align 4
  ret i32 %20
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @max_sum_nonadjacent(i32* %0, i32 %1) #0 {
  %3 = alloca i32*, align 4
  %4 = alloca i32, align 4
  %5 = alloca [16 x i32], align 4
  %6 = alloca i32, align 4
  store i32* %0, i32** %3, align 4
  store i32 %1, i32* %4, align 4
  %7 = bitcast [16 x i32]* %5 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %7, i8 0, i32 64, i1 false)
  %8 = load i32*, i32** %3, align 4
  %9 = getelementptr inbounds i32, i32* %8, i32 0
  %10 = load i32, i32* %9, align 4
  %11 = getelementptr inbounds [16 x i32], [16 x i32]* %5, i32 0, i32 0
  store i32 %10, i32* %11, align 4
  %12 = load i32*, i32** %3, align 4
  %13 = getelementptr inbounds i32, i32* %12, i32 0
  %14 = load i32, i32* %13, align 4
  %15 = load i32*, i32** %3, align 4
  %16 = getelementptr inbounds i32, i32* %15, i32 1
  %17 = load i32, i32* %16, align 4
  %18 = call i32 @MAX(i32 %14, i32 %17)
  %19 = getelementptr inbounds [16 x i32], [16 x i32]* %5, i32 0, i32 1
  store i32 %18, i32* %19, align 4
  store i32 2, i32* %6, align 4
  br label %20

20:                                               ; preds = %24, %2
  %21 = load i32, i32* %6, align 4
  %22 = load i32, i32* %4, align 4
  %23 = icmp slt i32 %21, %22
  br i1 %23, label %24, label %43

24:                                               ; preds = %20
  %25 = load i32, i32* %6, align 4
  %26 = sub nsw i32 %25, 2
  %27 = getelementptr inbounds [16 x i32], [16 x i32]* %5, i32 0, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = load i32*, i32** %3, align 4
  %30 = load i32, i32* %6, align 4
  %31 = getelementptr inbounds i32, i32* %29, i32 %30
  %32 = load i32, i32* %31, align 4
  %33 = add nsw i32 %28, %32
  %34 = load i32, i32* %6, align 4
  %35 = sub nsw i32 %34, 1
  %36 = getelementptr inbounds [16 x i32], [16 x i32]* %5, i32 0, i32 %35
  %37 = load i32, i32* %36, align 4
  %38 = call i32 @MAX(i32 %33, i32 %37)
  %39 = load i32, i32* %6, align 4
  %40 = getelementptr inbounds [16 x i32], [16 x i32]* %5, i32 0, i32 %39
  store i32 %38, i32* %40, align 4
  %41 = load i32, i32* %6, align 4
  %42 = add nsw i32 %41, 1
  store i32 %42, i32* %6, align 4
  br label %20, !llvm.loop !4

43:                                               ; preds = %20
  %44 = load i32, i32* %4, align 4
  %45 = sub nsw i32 %44, 1
  %46 = getelementptr inbounds [16 x i32], [16 x i32]* %5, i32 0, i32 %45
  %47 = load i32, i32* %46, align 4
  ret i32 %47
}

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i32(i8* nocapture writeonly, i8, i32, i1 immarg) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @longest_common_subseq(i32* %0, i32 %1, i32* %2, i32 %3) #0 {
  %5 = alloca i32*, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32*, align 4
  %8 = alloca i32, align 4
  %9 = alloca [16 x [16 x i32]], align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store i32* %0, i32** %5, align 4
  store i32 %1, i32* %6, align 4
  store i32* %2, i32** %7, align 4
  store i32 %3, i32* %8, align 4
  %12 = bitcast [16 x [16 x i32]]* %9 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %12, i8 0, i32 1024, i1 false)
  store i32 1, i32* %10, align 4
  br label %13

13:                                               ; preds = %68, %4
  %14 = load i32, i32* %10, align 4
  %15 = load i32, i32* %6, align 4
  %16 = icmp sle i32 %14, %15
  br i1 %16, label %17, label %71

17:                                               ; preds = %13
  store i32 1, i32* %11, align 4
  br label %18

18:                                               ; preds = %65, %17
  %19 = load i32, i32* %11, align 4
  %20 = load i32, i32* %8, align 4
  %21 = icmp sle i32 %19, %20
  br i1 %21, label %22, label %68

22:                                               ; preds = %18
  %23 = load i32*, i32** %5, align 4
  %24 = load i32, i32* %10, align 4
  %25 = sub nsw i32 %24, 1
  %26 = getelementptr inbounds i32, i32* %23, i32 %25
  %27 = load i32, i32* %26, align 4
  %28 = load i32*, i32** %7, align 4
  %29 = load i32, i32* %11, align 4
  %30 = sub nsw i32 %29, 1
  %31 = getelementptr inbounds i32, i32* %28, i32 %30
  %32 = load i32, i32* %31, align 4
  %33 = icmp eq i32 %27, %32
  br i1 %33, label %34, label %47

34:                                               ; preds = %22
  %35 = load i32, i32* %10, align 4
  %36 = sub nsw i32 %35, 1
  %37 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* %9, i32 0, i32 %36
  %38 = load i32, i32* %11, align 4
  %39 = sub nsw i32 %38, 1
  %40 = getelementptr inbounds [16 x i32], [16 x i32]* %37, i32 0, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = add nsw i32 %41, 1
  %43 = load i32, i32* %10, align 4
  %44 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* %9, i32 0, i32 %43
  %45 = load i32, i32* %11, align 4
  %46 = getelementptr inbounds [16 x i32], [16 x i32]* %44, i32 0, i32 %45
  store i32 %42, i32* %46, align 4
  br label %65

47:                                               ; preds = %22
  %48 = load i32, i32* %10, align 4
  %49 = sub nsw i32 %48, 1
  %50 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* %9, i32 0, i32 %49
  %51 = load i32, i32* %11, align 4
  %52 = getelementptr inbounds [16 x i32], [16 x i32]* %50, i32 0, i32 %51
  %53 = load i32, i32* %52, align 4
  %54 = load i32, i32* %10, align 4
  %55 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* %9, i32 0, i32 %54
  %56 = load i32, i32* %11, align 4
  %57 = sub nsw i32 %56, 1
  %58 = getelementptr inbounds [16 x i32], [16 x i32]* %55, i32 0, i32 %57
  %59 = load i32, i32* %58, align 4
  %60 = call i32 @MAX(i32 %53, i32 %59)
  %61 = load i32, i32* %10, align 4
  %62 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* %9, i32 0, i32 %61
  %63 = load i32, i32* %11, align 4
  %64 = getelementptr inbounds [16 x i32], [16 x i32]* %62, i32 0, i32 %63
  store i32 %60, i32* %64, align 4
  br label %65

65:                                               ; preds = %47, %34
  %66 = load i32, i32* %11, align 4
  %67 = add nsw i32 %66, 1
  store i32 %67, i32* %11, align 4
  br label %18, !llvm.loop !6

68:                                               ; preds = %18
  %69 = load i32, i32* %10, align 4
  %70 = add nsw i32 %69, 1
  store i32 %70, i32* %10, align 4
  br label %13, !llvm.loop !7

71:                                               ; preds = %13
  %72 = load i32, i32* %6, align 4
  %73 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* %9, i32 0, i32 %72
  %74 = load i32, i32* %8, align 4
  %75 = getelementptr inbounds [16 x i32], [16 x i32]* %73, i32 0, i32 %74
  %76 = load i32, i32* %75, align 4
  ret i32 %76
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [15 x i32], align 4
  %3 = alloca [13 x i32], align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %6 = bitcast [15 x i32]* %2 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %6, i8* align 4 bitcast ([15 x i32]* @__const.main.A to i8*), i32 60, i1 false)
  %7 = bitcast [13 x i32]* %3 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %7, i8* align 4 bitcast ([13 x i32]* @__const.main.B to i8*), i32 52, i1 false)
  %8 = getelementptr inbounds [15 x i32], [15 x i32]* %2, i32 0, i32 0
  %9 = call i32 @max_sum_nonadjacent(i32* %8, i32 15)
  %10 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %9)
  %11 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %12 = getelementptr inbounds [15 x i32], [15 x i32]* %2, i32 0, i32 0
  %13 = getelementptr inbounds [13 x i32], [13 x i32]* %3, i32 0, i32 0
  %14 = call i32 @longest_common_subseq(i32* %12, i32 15, i32* %13, i32 13)
  %15 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %14)
  %16 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  ret i32 0
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i32(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i32, i1 immarg) #2

declare dso_local i32 @putint(...) #3

declare dso_local i32 @putch(...) #3

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { argmemonly nofree nounwind willreturn writeonly }
attributes #2 = { argmemonly nofree nounwind willreturn }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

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
