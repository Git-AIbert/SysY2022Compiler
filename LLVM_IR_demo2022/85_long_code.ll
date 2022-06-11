; ModuleID = '85_long_code.c'
source_filename = "85_long_code.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@n = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @bubblesort(i32* %0) #0 {
  %2 = alloca i32*, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32* %0, i32** %2, align 4
  store i32 0, i32* %3, align 4
  br label %6

6:                                                ; preds = %51, %1
  %7 = load i32, i32* %3, align 4
  %8 = load i32, i32* @n, align 4
  %9 = sub nsw i32 %8, 1
  %10 = icmp slt i32 %7, %9
  br i1 %10, label %11, label %54

11:                                               ; preds = %6
  store i32 0, i32* %4, align 4
  br label %12

12:                                               ; preds = %48, %11
  %13 = load i32, i32* %4, align 4
  %14 = load i32, i32* @n, align 4
  %15 = load i32, i32* %3, align 4
  %16 = sub nsw i32 %14, %15
  %17 = sub nsw i32 %16, 1
  %18 = icmp slt i32 %13, %17
  br i1 %18, label %19, label %51

19:                                               ; preds = %12
  %20 = load i32*, i32** %2, align 4
  %21 = load i32, i32* %4, align 4
  %22 = getelementptr inbounds i32, i32* %20, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = load i32*, i32** %2, align 4
  %25 = load i32, i32* %4, align 4
  %26 = add nsw i32 %25, 1
  %27 = getelementptr inbounds i32, i32* %24, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = icmp sgt i32 %23, %28
  br i1 %29, label %30, label %48

30:                                               ; preds = %19
  %31 = load i32*, i32** %2, align 4
  %32 = load i32, i32* %4, align 4
  %33 = add nsw i32 %32, 1
  %34 = getelementptr inbounds i32, i32* %31, i32 %33
  %35 = load i32, i32* %34, align 4
  store i32 %35, i32* %5, align 4
  %36 = load i32*, i32** %2, align 4
  %37 = load i32, i32* %4, align 4
  %38 = getelementptr inbounds i32, i32* %36, i32 %37
  %39 = load i32, i32* %38, align 4
  %40 = load i32*, i32** %2, align 4
  %41 = load i32, i32* %4, align 4
  %42 = add nsw i32 %41, 1
  %43 = getelementptr inbounds i32, i32* %40, i32 %42
  store i32 %39, i32* %43, align 4
  %44 = load i32, i32* %5, align 4
  %45 = load i32*, i32** %2, align 4
  %46 = load i32, i32* %4, align 4
  %47 = getelementptr inbounds i32, i32* %45, i32 %46
  store i32 %44, i32* %47, align 4
  br label %48

48:                                               ; preds = %30, %19
  %49 = load i32, i32* %4, align 4
  %50 = add nsw i32 %49, 1
  store i32 %50, i32* %4, align 4
  br label %12, !llvm.loop !4

51:                                               ; preds = %12
  %52 = load i32, i32* %3, align 4
  %53 = add nsw i32 %52, 1
  store i32 %53, i32* %3, align 4
  br label %6, !llvm.loop !6

54:                                               ; preds = %6
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @insertsort(i32* %0) #0 {
  %2 = alloca i32*, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32* %0, i32** %2, align 4
  store i32 1, i32* %3, align 4
  br label %6

6:                                                ; preds = %40, %1
  %7 = load i32, i32* %3, align 4
  %8 = load i32, i32* @n, align 4
  %9 = icmp slt i32 %7, %8
  br i1 %9, label %10, label %48

10:                                               ; preds = %6
  %11 = load i32*, i32** %2, align 4
  %12 = load i32, i32* %3, align 4
  %13 = getelementptr inbounds i32, i32* %11, i32 %12
  %14 = load i32, i32* %13, align 4
  store i32 %14, i32* %4, align 4
  %15 = load i32, i32* %3, align 4
  %16 = sub nsw i32 %15, 1
  store i32 %16, i32* %5, align 4
  br label %17

17:                                               ; preds = %29, %10
  %18 = load i32, i32* %5, align 4
  %19 = icmp sgt i32 %18, -1
  br i1 %19, label %20, label %27

20:                                               ; preds = %17
  %21 = load i32, i32* %4, align 4
  %22 = load i32*, i32** %2, align 4
  %23 = load i32, i32* %5, align 4
  %24 = getelementptr inbounds i32, i32* %22, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = icmp slt i32 %21, %25
  br label %27

27:                                               ; preds = %20, %17
  %28 = phi i1 [ false, %17 ], [ %26, %20 ]
  br i1 %28, label %29, label %40

29:                                               ; preds = %27
  %30 = load i32*, i32** %2, align 4
  %31 = load i32, i32* %5, align 4
  %32 = getelementptr inbounds i32, i32* %30, i32 %31
  %33 = load i32, i32* %32, align 4
  %34 = load i32*, i32** %2, align 4
  %35 = load i32, i32* %5, align 4
  %36 = add nsw i32 %35, 1
  %37 = getelementptr inbounds i32, i32* %34, i32 %36
  store i32 %33, i32* %37, align 4
  %38 = load i32, i32* %5, align 4
  %39 = sub nsw i32 %38, 1
  store i32 %39, i32* %5, align 4
  br label %17, !llvm.loop !7

40:                                               ; preds = %27
  %41 = load i32, i32* %4, align 4
  %42 = load i32*, i32** %2, align 4
  %43 = load i32, i32* %5, align 4
  %44 = add nsw i32 %43, 1
  %45 = getelementptr inbounds i32, i32* %42, i32 %44
  store i32 %41, i32* %45, align 4
  %46 = load i32, i32* %3, align 4
  %47 = add nsw i32 %46, 1
  store i32 %47, i32* %3, align 4
  br label %6, !llvm.loop !8

48:                                               ; preds = %6
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @QuickSort(i32* %0, i32 %1, i32 %2) #0 {
  %4 = alloca i32*, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store i32* %0, i32** %4, align 4
  store i32 %1, i32* %5, align 4
  store i32 %2, i32* %6, align 4
  %11 = load i32, i32* %5, align 4
  %12 = load i32, i32* %6, align 4
  %13 = icmp slt i32 %11, %12
  br i1 %13, label %14, label %106

14:                                               ; preds = %3
  %15 = load i32, i32* %5, align 4
  store i32 %15, i32* %7, align 4
  %16 = load i32, i32* %6, align 4
  store i32 %16, i32* %8, align 4
  %17 = load i32*, i32** %4, align 4
  %18 = load i32, i32* %5, align 4
  %19 = getelementptr inbounds i32, i32* %17, i32 %18
  %20 = load i32, i32* %19, align 4
  store i32 %20, i32* %9, align 4
  br label %21

21:                                               ; preds = %88, %14
  %22 = load i32, i32* %7, align 4
  %23 = load i32, i32* %8, align 4
  %24 = icmp slt i32 %22, %23
  br i1 %24, label %25, label %89

25:                                               ; preds = %21
  br label %26

26:                                               ; preds = %40, %25
  %27 = load i32, i32* %7, align 4
  %28 = load i32, i32* %8, align 4
  %29 = icmp slt i32 %27, %28
  br i1 %29, label %30, label %38

30:                                               ; preds = %26
  %31 = load i32*, i32** %4, align 4
  %32 = load i32, i32* %8, align 4
  %33 = getelementptr inbounds i32, i32* %31, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = load i32, i32* %9, align 4
  %36 = sub nsw i32 %35, 1
  %37 = icmp sgt i32 %34, %36
  br label %38

38:                                               ; preds = %30, %26
  %39 = phi i1 [ false, %26 ], [ %37, %30 ]
  br i1 %39, label %40, label %43

40:                                               ; preds = %38
  %41 = load i32, i32* %8, align 4
  %42 = sub nsw i32 %41, 1
  store i32 %42, i32* %8, align 4
  br label %26, !llvm.loop !9

43:                                               ; preds = %38
  %44 = load i32, i32* %7, align 4
  %45 = load i32, i32* %8, align 4
  %46 = icmp slt i32 %44, %45
  br i1 %46, label %47, label %57

47:                                               ; preds = %43
  %48 = load i32*, i32** %4, align 4
  %49 = load i32, i32* %8, align 4
  %50 = getelementptr inbounds i32, i32* %48, i32 %49
  %51 = load i32, i32* %50, align 4
  %52 = load i32*, i32** %4, align 4
  %53 = load i32, i32* %7, align 4
  %54 = getelementptr inbounds i32, i32* %52, i32 %53
  store i32 %51, i32* %54, align 4
  %55 = load i32, i32* %7, align 4
  %56 = add nsw i32 %55, 1
  store i32 %56, i32* %7, align 4
  br label %57

57:                                               ; preds = %47, %43
  br label %58

58:                                               ; preds = %71, %57
  %59 = load i32, i32* %7, align 4
  %60 = load i32, i32* %8, align 4
  %61 = icmp slt i32 %59, %60
  br i1 %61, label %62, label %69

62:                                               ; preds = %58
  %63 = load i32*, i32** %4, align 4
  %64 = load i32, i32* %7, align 4
  %65 = getelementptr inbounds i32, i32* %63, i32 %64
  %66 = load i32, i32* %65, align 4
  %67 = load i32, i32* %9, align 4
  %68 = icmp slt i32 %66, %67
  br label %69

69:                                               ; preds = %62, %58
  %70 = phi i1 [ false, %58 ], [ %68, %62 ]
  br i1 %70, label %71, label %74

71:                                               ; preds = %69
  %72 = load i32, i32* %7, align 4
  %73 = add nsw i32 %72, 1
  store i32 %73, i32* %7, align 4
  br label %58, !llvm.loop !10

74:                                               ; preds = %69
  %75 = load i32, i32* %7, align 4
  %76 = load i32, i32* %8, align 4
  %77 = icmp slt i32 %75, %76
  br i1 %77, label %78, label %88

78:                                               ; preds = %74
  %79 = load i32*, i32** %4, align 4
  %80 = load i32, i32* %7, align 4
  %81 = getelementptr inbounds i32, i32* %79, i32 %80
  %82 = load i32, i32* %81, align 4
  %83 = load i32*, i32** %4, align 4
  %84 = load i32, i32* %8, align 4
  %85 = getelementptr inbounds i32, i32* %83, i32 %84
  store i32 %82, i32* %85, align 4
  %86 = load i32, i32* %8, align 4
  %87 = sub nsw i32 %86, 1
  store i32 %87, i32* %8, align 4
  br label %88

88:                                               ; preds = %78, %74
  br label %21, !llvm.loop !11

89:                                               ; preds = %21
  %90 = load i32, i32* %9, align 4
  %91 = load i32*, i32** %4, align 4
  %92 = load i32, i32* %7, align 4
  %93 = getelementptr inbounds i32, i32* %91, i32 %92
  store i32 %90, i32* %93, align 4
  %94 = load i32, i32* %7, align 4
  %95 = sub nsw i32 %94, 1
  store i32 %95, i32* %10, align 4
  %96 = load i32*, i32** %4, align 4
  %97 = load i32, i32* %5, align 4
  %98 = load i32, i32* %10, align 4
  %99 = call i32 @QuickSort(i32* %96, i32 %97, i32 %98)
  store i32 %99, i32* %10, align 4
  %100 = load i32, i32* %7, align 4
  %101 = add nsw i32 %100, 1
  store i32 %101, i32* %10, align 4
  %102 = load i32*, i32** %4, align 4
  %103 = load i32, i32* %10, align 4
  %104 = load i32, i32* %6, align 4
  %105 = call i32 @QuickSort(i32* %102, i32 %103, i32 %104)
  store i32 %105, i32* %10, align 4
  br label %106

106:                                              ; preds = %89, %3
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @getMid(i32* %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32*, align 4
  %4 = alloca i32, align 4
  store i32* %0, i32** %3, align 4
  %5 = load i32, i32* @n, align 4
  %6 = srem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %22

8:                                                ; preds = %1
  %9 = load i32, i32* @n, align 4
  %10 = sdiv i32 %9, 2
  store i32 %10, i32* %4, align 4
  %11 = load i32*, i32** %3, align 4
  %12 = load i32, i32* %4, align 4
  %13 = getelementptr inbounds i32, i32* %11, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = load i32*, i32** %3, align 4
  %16 = load i32, i32* %4, align 4
  %17 = sub nsw i32 %16, 1
  %18 = getelementptr inbounds i32, i32* %15, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = add nsw i32 %14, %19
  %21 = sdiv i32 %20, 2
  store i32 %21, i32* %2, align 4
  br label %29

22:                                               ; preds = %1
  %23 = load i32, i32* @n, align 4
  %24 = sdiv i32 %23, 2
  store i32 %24, i32* %4, align 4
  %25 = load i32*, i32** %3, align 4
  %26 = load i32, i32* %4, align 4
  %27 = getelementptr inbounds i32, i32* %25, i32 %26
  %28 = load i32, i32* %27, align 4
  store i32 %28, i32* %2, align 4
  br label %29

29:                                               ; preds = %22, %8
  %30 = load i32, i32* %2, align 4
  ret i32 %30
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @getMost(i32* %0) #0 {
  %2 = alloca i32*, align 4
  %3 = alloca [1000 x i32], align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32* %0, i32** %2, align 4
  store i32 0, i32* %4, align 4
  br label %8

8:                                                ; preds = %11, %1
  %9 = load i32, i32* %4, align 4
  %10 = icmp slt i32 %9, 1000
  br i1 %10, label %11, label %16

11:                                               ; preds = %8
  %12 = load i32, i32* %4, align 4
  %13 = getelementptr inbounds [1000 x i32], [1000 x i32]* %3, i32 0, i32 %12
  store i32 0, i32* %13, align 4
  %14 = load i32, i32* %4, align 4
  %15 = add nsw i32 %14, 1
  store i32 %15, i32* %4, align 4
  br label %8, !llvm.loop !12

16:                                               ; preds = %8
  store i32 0, i32* %4, align 4
  store i32 0, i32* %5, align 4
  br label %17

17:                                               ; preds = %42, %16
  %18 = load i32, i32* %4, align 4
  %19 = load i32, i32* @n, align 4
  %20 = icmp slt i32 %18, %19
  br i1 %20, label %21, label %45

21:                                               ; preds = %17
  %22 = load i32*, i32** %2, align 4
  %23 = load i32, i32* %4, align 4
  %24 = getelementptr inbounds i32, i32* %22, i32 %23
  %25 = load i32, i32* %24, align 4
  store i32 %25, i32* %7, align 4
  %26 = load i32, i32* %7, align 4
  %27 = getelementptr inbounds [1000 x i32], [1000 x i32]* %3, i32 0, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = add nsw i32 %28, 1
  %30 = load i32, i32* %7, align 4
  %31 = getelementptr inbounds [1000 x i32], [1000 x i32]* %3, i32 0, i32 %30
  store i32 %29, i32* %31, align 4
  %32 = load i32, i32* %7, align 4
  %33 = getelementptr inbounds [1000 x i32], [1000 x i32]* %3, i32 0, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = load i32, i32* %5, align 4
  %36 = icmp sgt i32 %34, %35
  br i1 %36, label %37, label %42

37:                                               ; preds = %21
  %38 = load i32, i32* %7, align 4
  %39 = getelementptr inbounds [1000 x i32], [1000 x i32]* %3, i32 0, i32 %38
  %40 = load i32, i32* %39, align 4
  store i32 %40, i32* %5, align 4
  %41 = load i32, i32* %7, align 4
  store i32 %41, i32* %6, align 4
  br label %42

42:                                               ; preds = %37, %21
  %43 = load i32, i32* %4, align 4
  %44 = add nsw i32 %43, 1
  store i32 %44, i32* %4, align 4
  br label %17, !llvm.loop !13

45:                                               ; preds = %17
  %46 = load i32, i32* %6, align 4
  ret i32 %46
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @revert(i32* %0) #0 {
  %2 = alloca i32*, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32* %0, i32** %2, align 4
  store i32 0, i32* %4, align 4
  store i32 0, i32* %5, align 4
  br label %6

6:                                                ; preds = %10, %1
  %7 = load i32, i32* %4, align 4
  %8 = load i32, i32* %5, align 4
  %9 = icmp slt i32 %7, %8
  br i1 %9, label %10, label %30

10:                                               ; preds = %6
  %11 = load i32*, i32** %2, align 4
  %12 = load i32, i32* %4, align 4
  %13 = getelementptr inbounds i32, i32* %11, i32 %12
  %14 = load i32, i32* %13, align 4
  store i32 %14, i32* %3, align 4
  %15 = load i32*, i32** %2, align 4
  %16 = load i32, i32* %5, align 4
  %17 = getelementptr inbounds i32, i32* %15, i32 %16
  %18 = load i32, i32* %17, align 4
  %19 = load i32*, i32** %2, align 4
  %20 = load i32, i32* %4, align 4
  %21 = getelementptr inbounds i32, i32* %19, i32 %20
  store i32 %18, i32* %21, align 4
  %22 = load i32, i32* %3, align 4
  %23 = load i32*, i32** %2, align 4
  %24 = load i32, i32* %5, align 4
  %25 = getelementptr inbounds i32, i32* %23, i32 %24
  store i32 %22, i32* %25, align 4
  %26 = load i32, i32* %4, align 4
  %27 = add nsw i32 %26, 1
  store i32 %27, i32* %4, align 4
  %28 = load i32, i32* %5, align 4
  %29 = sub nsw i32 %28, 1
  store i32 %29, i32* %5, align 4
  br label %6, !llvm.loop !14

30:                                               ; preds = %6
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @arrCopy(i32* %0, i32* %1) #0 {
  %3 = alloca i32*, align 4
  %4 = alloca i32*, align 4
  %5 = alloca i32, align 4
  store i32* %0, i32** %3, align 4
  store i32* %1, i32** %4, align 4
  store i32 0, i32* %5, align 4
  br label %6

6:                                                ; preds = %10, %2
  %7 = load i32, i32* %5, align 4
  %8 = load i32, i32* @n, align 4
  %9 = icmp slt i32 %7, %8
  br i1 %9, label %10, label %20

10:                                               ; preds = %6
  %11 = load i32*, i32** %3, align 4
  %12 = load i32, i32* %5, align 4
  %13 = getelementptr inbounds i32, i32* %11, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = load i32*, i32** %4, align 4
  %16 = load i32, i32* %5, align 4
  %17 = getelementptr inbounds i32, i32* %15, i32 %16
  store i32 %14, i32* %17, align 4
  %18 = load i32, i32* %5, align 4
  %19 = add nsw i32 %18, 1
  store i32 %19, i32* %5, align 4
  br label %6, !llvm.loop !15

20:                                               ; preds = %6
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @calSum(i32* %0, i32 %1) #0 {
  %3 = alloca i32*, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32* %0, i32** %3, align 4
  store i32 %1, i32* %4, align 4
  store i32 0, i32* %5, align 4
  store i32 0, i32* %6, align 4
  br label %7

7:                                                ; preds = %33, %2
  %8 = load i32, i32* %6, align 4
  %9 = load i32, i32* @n, align 4
  %10 = icmp slt i32 %8, %9
  br i1 %10, label %11, label %36

11:                                               ; preds = %7
  %12 = load i32, i32* %5, align 4
  %13 = load i32*, i32** %3, align 4
  %14 = load i32, i32* %6, align 4
  %15 = getelementptr inbounds i32, i32* %13, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = add nsw i32 %12, %16
  store i32 %17, i32* %5, align 4
  %18 = load i32, i32* %6, align 4
  %19 = load i32, i32* %4, align 4
  %20 = srem i32 %18, %19
  %21 = load i32, i32* %4, align 4
  %22 = sub nsw i32 %21, 1
  %23 = icmp ne i32 %20, %22
  br i1 %23, label %24, label %28

24:                                               ; preds = %11
  %25 = load i32*, i32** %3, align 4
  %26 = load i32, i32* %6, align 4
  %27 = getelementptr inbounds i32, i32* %25, i32 %26
  store i32 0, i32* %27, align 4
  br label %33

28:                                               ; preds = %11
  %29 = load i32, i32* %5, align 4
  %30 = load i32*, i32** %3, align 4
  %31 = load i32, i32* %6, align 4
  %32 = getelementptr inbounds i32, i32* %30, i32 %31
  store i32 %29, i32* %32, align 4
  store i32 0, i32* %5, align 4
  br label %33

33:                                               ; preds = %28, %24
  %34 = load i32, i32* %6, align 4
  %35 = add nsw i32 %34, 1
  store i32 %35, i32* %6, align 4
  br label %7, !llvm.loop !16

36:                                               ; preds = %7
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @avgPooling(i32* %0, i32 %1) #0 {
  %3 = alloca i32*, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32* %0, i32** %3, align 4
  store i32 %1, i32* %4, align 4
  store i32 0, i32* %6, align 4
  store i32 0, i32* %5, align 4
  br label %8

8:                                                ; preds = %64, %2
  %9 = load i32, i32* %6, align 4
  %10 = load i32, i32* @n, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %12, label %67

12:                                               ; preds = %8
  %13 = load i32, i32* %6, align 4
  %14 = load i32, i32* %4, align 4
  %15 = sub nsw i32 %14, 1
  %16 = icmp slt i32 %13, %15
  br i1 %16, label %17, label %24

17:                                               ; preds = %12
  %18 = load i32, i32* %5, align 4
  %19 = load i32*, i32** %3, align 4
  %20 = load i32, i32* %6, align 4
  %21 = getelementptr inbounds i32, i32* %19, i32 %20
  %22 = load i32, i32* %21, align 4
  %23 = add nsw i32 %18, %22
  store i32 %23, i32* %5, align 4
  br label %64

24:                                               ; preds = %12
  %25 = load i32, i32* %6, align 4
  %26 = load i32, i32* %4, align 4
  %27 = sub nsw i32 %26, 1
  %28 = icmp eq i32 %25, %27
  br i1 %28, label %29, label %38

29:                                               ; preds = %24
  %30 = load i32*, i32** %3, align 4
  %31 = getelementptr inbounds i32, i32* %30, i32 0
  %32 = load i32, i32* %31, align 4
  store i32 %32, i32* %7, align 4
  %33 = load i32, i32* %5, align 4
  %34 = load i32, i32* %4, align 4
  %35 = sdiv i32 %33, %34
  %36 = load i32*, i32** %3, align 4
  %37 = getelementptr inbounds i32, i32* %36, i32 0
  store i32 %35, i32* %37, align 4
  br label %63

38:                                               ; preds = %24
  %39 = load i32, i32* %5, align 4
  %40 = load i32*, i32** %3, align 4
  %41 = load i32, i32* %6, align 4
  %42 = getelementptr inbounds i32, i32* %40, i32 %41
  %43 = load i32, i32* %42, align 4
  %44 = add nsw i32 %39, %43
  %45 = load i32, i32* %7, align 4
  %46 = sub nsw i32 %44, %45
  store i32 %46, i32* %5, align 4
  %47 = load i32*, i32** %3, align 4
  %48 = load i32, i32* %6, align 4
  %49 = load i32, i32* %4, align 4
  %50 = sub nsw i32 %48, %49
  %51 = add nsw i32 %50, 1
  %52 = getelementptr inbounds i32, i32* %47, i32 %51
  %53 = load i32, i32* %52, align 4
  store i32 %53, i32* %7, align 4
  %54 = load i32, i32* %5, align 4
  %55 = load i32, i32* %4, align 4
  %56 = sdiv i32 %54, %55
  %57 = load i32*, i32** %3, align 4
  %58 = load i32, i32* %6, align 4
  %59 = load i32, i32* %4, align 4
  %60 = sub nsw i32 %58, %59
  %61 = add nsw i32 %60, 1
  %62 = getelementptr inbounds i32, i32* %57, i32 %61
  store i32 %56, i32* %62, align 4
  br label %63

63:                                               ; preds = %38, %29
  br label %64

64:                                               ; preds = %63, %17
  %65 = load i32, i32* %6, align 4
  %66 = add nsw i32 %65, 1
  store i32 %66, i32* %6, align 4
  br label %8, !llvm.loop !17

67:                                               ; preds = %8
  %68 = load i32, i32* @n, align 4
  %69 = load i32, i32* %4, align 4
  %70 = sub nsw i32 %68, %69
  %71 = add nsw i32 %70, 1
  store i32 %71, i32* %6, align 4
  br label %72

72:                                               ; preds = %76, %67
  %73 = load i32, i32* %6, align 4
  %74 = load i32, i32* @n, align 4
  %75 = icmp slt i32 %73, %74
  br i1 %75, label %76, label %82

76:                                               ; preds = %72
  %77 = load i32*, i32** %3, align 4
  %78 = load i32, i32* %6, align 4
  %79 = getelementptr inbounds i32, i32* %77, i32 %78
  store i32 0, i32* %79, align 4
  %80 = load i32, i32* %6, align 4
  %81 = add nsw i32 %80, 1
  store i32 %81, i32* %6, align 4
  br label %72, !llvm.loop !18

82:                                               ; preds = %72
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [32 x i32], align 4
  %3 = alloca [32 x i32], align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  store i32 32, i32* @n, align 4
  %6 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 0
  store i32 7, i32* %6, align 4
  %7 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 1
  store i32 23, i32* %7, align 4
  %8 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 2
  store i32 89, i32* %8, align 4
  %9 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 3
  store i32 26, i32* %9, align 4
  %10 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 4
  store i32 282, i32* %10, align 4
  %11 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 5
  store i32 254, i32* %11, align 4
  %12 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 6
  store i32 27, i32* %12, align 4
  %13 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 7
  store i32 5, i32* %13, align 4
  %14 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 8
  store i32 83, i32* %14, align 4
  %15 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 9
  store i32 273, i32* %15, align 4
  %16 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 10
  store i32 574, i32* %16, align 4
  %17 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 11
  store i32 905, i32* %17, align 4
  %18 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 12
  store i32 354, i32* %18, align 4
  %19 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 13
  store i32 657, i32* %19, align 4
  %20 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 14
  store i32 935, i32* %20, align 4
  %21 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 15
  store i32 264, i32* %21, align 4
  %22 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 16
  store i32 639, i32* %22, align 4
  %23 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 17
  store i32 459, i32* %23, align 4
  %24 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 18
  store i32 29, i32* %24, align 4
  %25 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 19
  store i32 68, i32* %25, align 4
  %26 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 20
  store i32 929, i32* %26, align 4
  %27 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 21
  store i32 756, i32* %27, align 4
  %28 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 22
  store i32 452, i32* %28, align 4
  %29 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 23
  store i32 279, i32* %29, align 4
  %30 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 24
  store i32 58, i32* %30, align 4
  %31 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 25
  store i32 87, i32* %31, align 4
  %32 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 26
  store i32 96, i32* %32, align 4
  %33 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 27
  store i32 36, i32* %33, align 4
  %34 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 28
  store i32 39, i32* %34, align 4
  %35 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 29
  store i32 28, i32* %35, align 4
  %36 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 30
  store i32 1, i32* %36, align 4
  %37 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 31
  store i32 290, i32* %37, align 4
  %38 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 0
  %39 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %40 = call i32 @arrCopy(i32* %38, i32* %39)
  store i32 %40, i32* %4, align 4
  %41 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %42 = call i32 @revert(i32* %41)
  store i32 %42, i32* %4, align 4
  store i32 0, i32* %5, align 4
  br label %43

43:                                               ; preds = %46, %0
  %44 = load i32, i32* %5, align 4
  %45 = icmp slt i32 %44, 32
  br i1 %45, label %46, label %54

46:                                               ; preds = %43
  %47 = load i32, i32* %5, align 4
  %48 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 %47
  %49 = load i32, i32* %48, align 4
  store i32 %49, i32* %4, align 4
  %50 = load i32, i32* %4, align 4
  %51 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %50)
  %52 = load i32, i32* %5, align 4
  %53 = add nsw i32 %52, 1
  store i32 %53, i32* %5, align 4
  br label %43, !llvm.loop !19

54:                                               ; preds = %43
  %55 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %56 = call i32 @bubblesort(i32* %55)
  store i32 %56, i32* %4, align 4
  store i32 0, i32* %5, align 4
  br label %57

57:                                               ; preds = %60, %54
  %58 = load i32, i32* %5, align 4
  %59 = icmp slt i32 %58, 32
  br i1 %59, label %60, label %68

60:                                               ; preds = %57
  %61 = load i32, i32* %5, align 4
  %62 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 %61
  %63 = load i32, i32* %62, align 4
  store i32 %63, i32* %4, align 4
  %64 = load i32, i32* %4, align 4
  %65 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %64)
  %66 = load i32, i32* %5, align 4
  %67 = add nsw i32 %66, 1
  store i32 %67, i32* %5, align 4
  br label %57, !llvm.loop !20

68:                                               ; preds = %57
  %69 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %70 = call i32 @getMid(i32* %69)
  store i32 %70, i32* %4, align 4
  %71 = load i32, i32* %4, align 4
  %72 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %71)
  %73 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %74 = call i32 @getMost(i32* %73)
  store i32 %74, i32* %4, align 4
  %75 = load i32, i32* %4, align 4
  %76 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %75)
  %77 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 0
  %78 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %79 = call i32 @arrCopy(i32* %77, i32* %78)
  store i32 %79, i32* %4, align 4
  %80 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %81 = call i32 @bubblesort(i32* %80)
  store i32 %81, i32* %4, align 4
  store i32 0, i32* %5, align 4
  br label %82

82:                                               ; preds = %85, %68
  %83 = load i32, i32* %5, align 4
  %84 = icmp slt i32 %83, 32
  br i1 %84, label %85, label %93

85:                                               ; preds = %82
  %86 = load i32, i32* %5, align 4
  %87 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 %86
  %88 = load i32, i32* %87, align 4
  store i32 %88, i32* %4, align 4
  %89 = load i32, i32* %4, align 4
  %90 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %89)
  %91 = load i32, i32* %5, align 4
  %92 = add nsw i32 %91, 1
  store i32 %92, i32* %5, align 4
  br label %82, !llvm.loop !21

93:                                               ; preds = %82
  %94 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 0
  %95 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %96 = call i32 @arrCopy(i32* %94, i32* %95)
  store i32 %96, i32* %4, align 4
  %97 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %98 = call i32 @insertsort(i32* %97)
  store i32 %98, i32* %4, align 4
  store i32 0, i32* %5, align 4
  br label %99

99:                                               ; preds = %102, %93
  %100 = load i32, i32* %5, align 4
  %101 = icmp slt i32 %100, 32
  br i1 %101, label %102, label %110

102:                                              ; preds = %99
  %103 = load i32, i32* %5, align 4
  %104 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 %103
  %105 = load i32, i32* %104, align 4
  store i32 %105, i32* %4, align 4
  %106 = load i32, i32* %4, align 4
  %107 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %106)
  %108 = load i32, i32* %5, align 4
  %109 = add nsw i32 %108, 1
  store i32 %109, i32* %5, align 4
  br label %99, !llvm.loop !22

110:                                              ; preds = %99
  %111 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 0
  %112 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %113 = call i32 @arrCopy(i32* %111, i32* %112)
  store i32 %113, i32* %4, align 4
  store i32 0, i32* %5, align 4
  store i32 31, i32* %4, align 4
  %114 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %115 = load i32, i32* %5, align 4
  %116 = load i32, i32* %4, align 4
  %117 = call i32 @QuickSort(i32* %114, i32 %115, i32 %116)
  store i32 %117, i32* %4, align 4
  br label %118

118:                                              ; preds = %121, %110
  %119 = load i32, i32* %5, align 4
  %120 = icmp slt i32 %119, 32
  br i1 %120, label %121, label %129

121:                                              ; preds = %118
  %122 = load i32, i32* %5, align 4
  %123 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 %122
  %124 = load i32, i32* %123, align 4
  store i32 %124, i32* %4, align 4
  %125 = load i32, i32* %4, align 4
  %126 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %125)
  %127 = load i32, i32* %5, align 4
  %128 = add nsw i32 %127, 1
  store i32 %128, i32* %5, align 4
  br label %118, !llvm.loop !23

129:                                              ; preds = %118
  %130 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 0
  %131 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %132 = call i32 @arrCopy(i32* %130, i32* %131)
  store i32 %132, i32* %4, align 4
  %133 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %134 = call i32 @calSum(i32* %133, i32 4)
  store i32 %134, i32* %4, align 4
  store i32 0, i32* %5, align 4
  br label %135

135:                                              ; preds = %138, %129
  %136 = load i32, i32* %5, align 4
  %137 = icmp slt i32 %136, 32
  br i1 %137, label %138, label %146

138:                                              ; preds = %135
  %139 = load i32, i32* %5, align 4
  %140 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 %139
  %141 = load i32, i32* %140, align 4
  store i32 %141, i32* %4, align 4
  %142 = load i32, i32* %4, align 4
  %143 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %142)
  %144 = load i32, i32* %5, align 4
  %145 = add nsw i32 %144, 1
  store i32 %145, i32* %5, align 4
  br label %135, !llvm.loop !24

146:                                              ; preds = %135
  %147 = getelementptr inbounds [32 x i32], [32 x i32]* %2, i32 0, i32 0
  %148 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %149 = call i32 @arrCopy(i32* %147, i32* %148)
  store i32 %149, i32* %4, align 4
  %150 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 0
  %151 = call i32 @avgPooling(i32* %150, i32 3)
  store i32 %151, i32* %4, align 4
  store i32 0, i32* %5, align 4
  br label %152

152:                                              ; preds = %155, %146
  %153 = load i32, i32* %5, align 4
  %154 = icmp slt i32 %153, 32
  br i1 %154, label %155, label %163

155:                                              ; preds = %152
  %156 = load i32, i32* %5, align 4
  %157 = getelementptr inbounds [32 x i32], [32 x i32]* %3, i32 0, i32 %156
  %158 = load i32, i32* %157, align 4
  store i32 %158, i32* %4, align 4
  %159 = load i32, i32* %4, align 4
  %160 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %159)
  %161 = load i32, i32* %5, align 4
  %162 = add nsw i32 %161, 1
  store i32 %162, i32* %5, align 4
  br label %152, !llvm.loop !25

163:                                              ; preds = %152
  ret i32 0
}

declare dso_local i32 @putint(...) #1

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
!13 = distinct !{!13, !5}
!14 = distinct !{!14, !5}
!15 = distinct !{!15, !5}
!16 = distinct !{!16, !5}
!17 = distinct !{!17, !5}
!18 = distinct !{!18, !5}
!19 = distinct !{!19, !5}
!20 = distinct !{!20, !5}
!21 = distinct !{!21, !5}
!22 = distinct !{!22, !5}
!23 = distinct !{!23, !5}
!24 = distinct !{!24, !5}
!25 = distinct !{!25, !5}
