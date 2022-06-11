; ModuleID = '88_many_params2.c'
source_filename = "88_many_params2.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

; Function Attrs: noinline nounwind optnone
define dso_local i32 @func(i32 %0, [59 x i32]* %1, i32 %2, i32* %3, i32 %4, i32 %5, i32* %6, i32 %7, i32 %8) #0 {
  %10 = alloca i32, align 4
  %11 = alloca [59 x i32]*, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32*, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32*, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  store i32 %0, i32* %10, align 4
  store [59 x i32]* %1, [59 x i32]** %11, align 4
  store i32 %2, i32* %12, align 4
  store i32* %3, i32** %13, align 4
  store i32 %4, i32* %14, align 4
  store i32 %5, i32* %15, align 4
  store i32* %6, i32** %16, align 4
  store i32 %7, i32* %17, align 4
  store i32 %8, i32* %18, align 4
  store i32 0, i32* %19, align 4
  br label %20

20:                                               ; preds = %23, %9
  %21 = load i32, i32* %19, align 4
  %22 = icmp slt i32 %21, 10
  br i1 %22, label %23, label %33

23:                                               ; preds = %20
  %24 = load [59 x i32]*, [59 x i32]** %11, align 4
  %25 = load i32, i32* %10, align 4
  %26 = getelementptr inbounds [59 x i32], [59 x i32]* %24, i32 %25
  %27 = load i32, i32* %19, align 4
  %28 = getelementptr inbounds [59 x i32], [59 x i32]* %26, i32 0, i32 %27
  %29 = load i32, i32* %28, align 4
  %30 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %29)
  %31 = load i32, i32* %19, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, i32* %19, align 4
  br label %20, !llvm.loop !4

33:                                               ; preds = %20
  %34 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %35 = load i32*, i32** %13, align 4
  %36 = load i32, i32* %12, align 4
  %37 = getelementptr inbounds i32, i32* %35, i32 %36
  %38 = load i32, i32* %37, align 4
  %39 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %38)
  %40 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  br label %41

41:                                               ; preds = %44, %33
  %42 = load i32, i32* %18, align 4
  %43 = icmp slt i32 %42, 10
  br i1 %43, label %44, label %55

44:                                               ; preds = %41
  %45 = load i32, i32* %17, align 4
  %46 = mul nsw i32 %45, 128875
  %47 = srem i32 %46, 3724
  %48 = load i32*, i32** %16, align 4
  %49 = load i32, i32* %18, align 4
  %50 = getelementptr inbounds i32, i32* %48, i32 %49
  store i32 %47, i32* %50, align 4
  %51 = load i32, i32* %18, align 4
  %52 = add nsw i32 %51, 1
  store i32 %52, i32* %18, align 4
  %53 = load i32, i32* %17, align 4
  %54 = add nsw i32 %53, 7
  store i32 %54, i32* %17, align 4
  br label %41, !llvm.loop !6

55:                                               ; preds = %41
  %56 = load i32, i32* %14, align 4
  %57 = load i32, i32* %15, align 4
  %58 = add nsw i32 %56, %57
  ret i32 %58
}

declare dso_local i32 @putint(...) #1

declare dso_local i32 @putch(...) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [61 x [67 x i32]], align 4
  %3 = alloca [53 x [59 x i32]], align 4
  %4 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %5 = bitcast [61 x [67 x i32]]* %2 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %5, i8 0, i32 16348, i1 false)
  %6 = bitcast [53 x [59 x i32]]* %3 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %6, i8 0, i32 12508, i1 false)
  %7 = getelementptr inbounds [61 x [67 x i32]], [61 x [67 x i32]]* %2, i32 0, i32 17
  %8 = getelementptr inbounds [67 x i32], [67 x i32]* %7, i32 0, i32 1
  store i32 6, i32* %8, align 4
  %9 = getelementptr inbounds [61 x [67 x i32]], [61 x [67 x i32]]* %2, i32 0, i32 17
  %10 = getelementptr inbounds [67 x i32], [67 x i32]* %9, i32 0, i32 3
  store i32 7, i32* %10, align 4
  %11 = getelementptr inbounds [61 x [67 x i32]], [61 x [67 x i32]]* %2, i32 0, i32 17
  %12 = getelementptr inbounds [67 x i32], [67 x i32]* %11, i32 0, i32 4
  store i32 4, i32* %12, align 4
  %13 = getelementptr inbounds [61 x [67 x i32]], [61 x [67 x i32]]* %2, i32 0, i32 17
  %14 = getelementptr inbounds [67 x i32], [67 x i32]* %13, i32 0, i32 7
  store i32 9, i32* %14, align 4
  %15 = getelementptr inbounds [61 x [67 x i32]], [61 x [67 x i32]]* %2, i32 0, i32 17
  %16 = getelementptr inbounds [67 x i32], [67 x i32]* %15, i32 0, i32 11
  store i32 11, i32* %16, align 4
  %17 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 6
  %18 = getelementptr inbounds [59 x i32], [59 x i32]* %17, i32 0, i32 1
  store i32 1, i32* %18, align 4
  %19 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 6
  %20 = getelementptr inbounds [59 x i32], [59 x i32]* %19, i32 0, i32 2
  store i32 2, i32* %20, align 4
  %21 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 6
  %22 = getelementptr inbounds [59 x i32], [59 x i32]* %21, i32 0, i32 3
  store i32 3, i32* %22, align 4
  %23 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 6
  %24 = getelementptr inbounds [59 x i32], [59 x i32]* %23, i32 0, i32 9
  store i32 9, i32* %24, align 4
  %25 = getelementptr inbounds [61 x [67 x i32]], [61 x [67 x i32]]* %2, i32 0, i32 17
  %26 = getelementptr inbounds [67 x i32], [67 x i32]* %25, i32 0, i32 1
  %27 = load i32, i32* %26, align 4
  %28 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 0
  %29 = getelementptr inbounds [61 x [67 x i32]], [61 x [67 x i32]]* %2, i32 0, i32 17
  %30 = getelementptr inbounds [67 x i32], [67 x i32]* %29, i32 0, i32 3
  %31 = load i32, i32* %30, align 4
  %32 = getelementptr inbounds [61 x [67 x i32]], [61 x [67 x i32]]* %2, i32 0, i32 17
  %33 = getelementptr inbounds [67 x i32], [67 x i32]* %32, i32 0, i32 0
  %34 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 6
  %35 = getelementptr inbounds [59 x i32], [59 x i32]* %34, i32 0, i32 3
  %36 = load i32, i32* %35, align 4
  %37 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 6
  %38 = getelementptr inbounds [59 x i32], [59 x i32]* %37, i32 0, i32 0
  %39 = load i32, i32* %38, align 4
  %40 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 6
  %41 = getelementptr inbounds [59 x i32], [59 x i32]* %40, i32 0, i32 0
  %42 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 34
  %43 = getelementptr inbounds [59 x i32], [59 x i32]* %42, i32 0, i32 4
  %44 = load i32, i32* %43, align 4
  %45 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 51
  %46 = getelementptr inbounds [59 x i32], [59 x i32]* %45, i32 0, i32 18
  %47 = load i32, i32* %46, align 4
  %48 = call i32 @func(i32 %27, [59 x i32]* %28, i32 %31, i32* %33, i32 %36, i32 %39, i32* %41, i32 %44, i32 %47)
  %49 = mul nsw i32 %48, 3
  store i32 %49, i32* %4, align 4
  br label %50

50:                                               ; preds = %53, %0
  %51 = load i32, i32* %4, align 4
  %52 = icmp sge i32 %51, 0
  br i1 %52, label %53, label %62

53:                                               ; preds = %50
  %54 = getelementptr inbounds [53 x [59 x i32]], [53 x [59 x i32]]* %3, i32 0, i32 6
  %55 = load i32, i32* %4, align 4
  %56 = getelementptr inbounds [59 x i32], [59 x i32]* %54, i32 0, i32 %55
  %57 = load i32, i32* %56, align 4
  %58 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %57)
  %59 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 32)
  %60 = load i32, i32* %4, align 4
  %61 = sub nsw i32 %60, 1
  store i32 %61, i32* %4, align 4
  br label %50, !llvm.loop !7

62:                                               ; preds = %50
  %63 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  ret i32 0
}

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i32(i8* nocapture writeonly, i8, i32, i1 immarg) #2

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
!6 = distinct !{!6, !5}
!7 = distinct !{!7, !5}
