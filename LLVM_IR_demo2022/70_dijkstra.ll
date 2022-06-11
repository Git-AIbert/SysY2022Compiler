; ModuleID = '70_dijkstra.c'
source_filename = "70_dijkstra.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@INF = dso_local constant i32 65535, align 4
@n = dso_local global i32 0, align 4
@e = dso_local global [16 x [16 x i32]] zeroinitializer, align 4
@dis = dso_local global [16 x i32] zeroinitializer, align 4
@book = dso_local global [16 x i32] zeroinitializer, align 4
@m = dso_local global i32 0, align 4
@v1 = dso_local global i32 0, align 4
@v2 = dso_local global i32 0, align 4
@w = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local void @Dijkstra() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 1, i32* %1, align 4
  br label %7

7:                                                ; preds = %11, %0
  %8 = load i32, i32* %1, align 4
  %9 = load i32, i32* @n, align 4
  %10 = icmp sle i32 %8, %9
  br i1 %10, label %11, label %21

11:                                               ; preds = %7
  %12 = load i32, i32* %1, align 4
  %13 = getelementptr inbounds [16 x i32], [16 x i32]* getelementptr inbounds ([16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 1), i32 0, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = load i32, i32* %1, align 4
  %16 = getelementptr inbounds [16 x i32], [16 x i32]* @dis, i32 0, i32 %15
  store i32 %14, i32* %16, align 4
  %17 = load i32, i32* %1, align 4
  %18 = getelementptr inbounds [16 x i32], [16 x i32]* @book, i32 0, i32 %17
  store i32 0, i32* %18, align 4
  %19 = load i32, i32* %1, align 4
  %20 = add nsw i32 %19, 1
  store i32 %20, i32* %1, align 4
  br label %7, !llvm.loop !4

21:                                               ; preds = %7
  store i32 1, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @book, i32 0, i32 1), align 4
  store i32 1, i32* %1, align 4
  br label %22

22:                                               ; preds = %95, %21
  %23 = load i32, i32* %1, align 4
  %24 = load i32, i32* @n, align 4
  %25 = sub nsw i32 %24, 1
  %26 = icmp sle i32 %23, %25
  br i1 %26, label %27, label %98

27:                                               ; preds = %22
  store i32 65535, i32* %3, align 4
  store i32 0, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %28

28:                                               ; preds = %48, %27
  %29 = load i32, i32* %5, align 4
  %30 = load i32, i32* @n, align 4
  %31 = icmp sle i32 %29, %30
  br i1 %31, label %32, label %51

32:                                               ; preds = %28
  %33 = load i32, i32* %3, align 4
  %34 = load i32, i32* %5, align 4
  %35 = getelementptr inbounds [16 x i32], [16 x i32]* @dis, i32 0, i32 %34
  %36 = load i32, i32* %35, align 4
  %37 = icmp sgt i32 %33, %36
  br i1 %37, label %38, label %48

38:                                               ; preds = %32
  %39 = load i32, i32* %5, align 4
  %40 = getelementptr inbounds [16 x i32], [16 x i32]* @book, i32 0, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = icmp eq i32 %41, 0
  br i1 %42, label %43, label %48

43:                                               ; preds = %38
  %44 = load i32, i32* %5, align 4
  %45 = getelementptr inbounds [16 x i32], [16 x i32]* @dis, i32 0, i32 %44
  %46 = load i32, i32* %45, align 4
  store i32 %46, i32* %3, align 4
  %47 = load i32, i32* %5, align 4
  store i32 %47, i32* %4, align 4
  br label %48

48:                                               ; preds = %43, %38, %32
  %49 = load i32, i32* %5, align 4
  %50 = add nsw i32 %49, 1
  store i32 %50, i32* %5, align 4
  br label %28, !llvm.loop !6

51:                                               ; preds = %28
  %52 = load i32, i32* %4, align 4
  %53 = getelementptr inbounds [16 x i32], [16 x i32]* @book, i32 0, i32 %52
  store i32 1, i32* %53, align 4
  store i32 1, i32* %6, align 4
  br label %54

54:                                               ; preds = %92, %51
  %55 = load i32, i32* %6, align 4
  %56 = load i32, i32* @n, align 4
  %57 = icmp sle i32 %55, %56
  br i1 %57, label %58, label %95

58:                                               ; preds = %54
  %59 = load i32, i32* %4, align 4
  %60 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %59
  %61 = load i32, i32* %6, align 4
  %62 = getelementptr inbounds [16 x i32], [16 x i32]* %60, i32 0, i32 %61
  %63 = load i32, i32* %62, align 4
  %64 = icmp slt i32 %63, 65535
  br i1 %64, label %65, label %92

65:                                               ; preds = %58
  %66 = load i32, i32* %6, align 4
  %67 = getelementptr inbounds [16 x i32], [16 x i32]* @dis, i32 0, i32 %66
  %68 = load i32, i32* %67, align 4
  %69 = load i32, i32* %4, align 4
  %70 = getelementptr inbounds [16 x i32], [16 x i32]* @dis, i32 0, i32 %69
  %71 = load i32, i32* %70, align 4
  %72 = load i32, i32* %4, align 4
  %73 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %72
  %74 = load i32, i32* %6, align 4
  %75 = getelementptr inbounds [16 x i32], [16 x i32]* %73, i32 0, i32 %74
  %76 = load i32, i32* %75, align 4
  %77 = add nsw i32 %71, %76
  %78 = icmp sgt i32 %68, %77
  br i1 %78, label %79, label %91

79:                                               ; preds = %65
  %80 = load i32, i32* %4, align 4
  %81 = getelementptr inbounds [16 x i32], [16 x i32]* @dis, i32 0, i32 %80
  %82 = load i32, i32* %81, align 4
  %83 = load i32, i32* %4, align 4
  %84 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %83
  %85 = load i32, i32* %6, align 4
  %86 = getelementptr inbounds [16 x i32], [16 x i32]* %84, i32 0, i32 %85
  %87 = load i32, i32* %86, align 4
  %88 = add nsw i32 %82, %87
  %89 = load i32, i32* %6, align 4
  %90 = getelementptr inbounds [16 x i32], [16 x i32]* @dis, i32 0, i32 %89
  store i32 %88, i32* %90, align 4
  br label %91

91:                                               ; preds = %79, %65
  br label %92

92:                                               ; preds = %91, %58
  %93 = load i32, i32* %6, align 4
  %94 = add nsw i32 %93, 1
  store i32 %94, i32* %6, align 4
  br label %54, !llvm.loop !7

95:                                               ; preds = %54
  %96 = load i32, i32* %1, align 4
  %97 = add nsw i32 %96, 1
  store i32 %97, i32* %1, align 4
  br label %22, !llvm.loop !8

98:                                               ; preds = %22
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %6 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %6, i32* @n, align 4
  %7 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %7, i32* @m, align 4
  store i32 1, i32* %2, align 4
  br label %8

8:                                                ; preds = %34, %0
  %9 = load i32, i32* %2, align 4
  %10 = load i32, i32* @n, align 4
  %11 = icmp sle i32 %9, %10
  br i1 %11, label %12, label %37

12:                                               ; preds = %8
  store i32 1, i32* %3, align 4
  br label %13

13:                                               ; preds = %31, %12
  %14 = load i32, i32* %3, align 4
  %15 = load i32, i32* @n, align 4
  %16 = icmp sle i32 %14, %15
  br i1 %16, label %17, label %34

17:                                               ; preds = %13
  %18 = load i32, i32* %2, align 4
  %19 = load i32, i32* %3, align 4
  %20 = icmp eq i32 %18, %19
  br i1 %20, label %21, label %26

21:                                               ; preds = %17
  %22 = load i32, i32* %2, align 4
  %23 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %22
  %24 = load i32, i32* %3, align 4
  %25 = getelementptr inbounds [16 x i32], [16 x i32]* %23, i32 0, i32 %24
  store i32 0, i32* %25, align 4
  br label %31

26:                                               ; preds = %17
  %27 = load i32, i32* %2, align 4
  %28 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %27
  %29 = load i32, i32* %3, align 4
  %30 = getelementptr inbounds [16 x i32], [16 x i32]* %28, i32 0, i32 %29
  store i32 65535, i32* %30, align 4
  br label %31

31:                                               ; preds = %26, %21
  %32 = load i32, i32* %3, align 4
  %33 = add nsw i32 %32, 1
  store i32 %33, i32* %3, align 4
  br label %13, !llvm.loop !9

34:                                               ; preds = %13
  %35 = load i32, i32* %2, align 4
  %36 = add nsw i32 %35, 1
  store i32 %36, i32* %2, align 4
  br label %8, !llvm.loop !10

37:                                               ; preds = %8
  store i32 1, i32* %2, align 4
  br label %38

38:                                               ; preds = %42, %37
  %39 = load i32, i32* %2, align 4
  %40 = load i32, i32* @m, align 4
  %41 = icmp sle i32 %39, %40
  br i1 %41, label %42, label %52

42:                                               ; preds = %38
  %43 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %43, i32* %4, align 4
  %44 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %44, i32* %5, align 4
  %45 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  %46 = load i32, i32* %4, align 4
  %47 = getelementptr inbounds [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %46
  %48 = load i32, i32* %5, align 4
  %49 = getelementptr inbounds [16 x i32], [16 x i32]* %47, i32 0, i32 %48
  store i32 %45, i32* %49, align 4
  %50 = load i32, i32* %2, align 4
  %51 = add nsw i32 %50, 1
  store i32 %51, i32* %2, align 4
  br label %38, !llvm.loop !11

52:                                               ; preds = %38
  call void @Dijkstra()
  store i32 1, i32* %2, align 4
  br label %53

53:                                               ; preds = %57, %52
  %54 = load i32, i32* %2, align 4
  %55 = load i32, i32* @n, align 4
  %56 = icmp sle i32 %54, %55
  br i1 %56, label %57, label %65

57:                                               ; preds = %53
  %58 = load i32, i32* %2, align 4
  %59 = getelementptr inbounds [16 x i32], [16 x i32]* @dis, i32 0, i32 %58
  %60 = load i32, i32* %59, align 4
  %61 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %60)
  %62 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 32)
  %63 = load i32, i32* %2, align 4
  %64 = add nsw i32 %63, 1
  store i32 %64, i32* %2, align 4
  br label %53, !llvm.loop !12

65:                                               ; preds = %53
  %66 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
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
!8 = distinct !{!8, !5}
!9 = distinct !{!9, !5}
!10 = distinct !{!10, !5}
!11 = distinct !{!11, !5}
!12 = distinct !{!12, !5}
