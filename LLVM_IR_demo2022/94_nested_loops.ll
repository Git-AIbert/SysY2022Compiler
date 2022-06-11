; ModuleID = '94_nested_loops.c'
source_filename = "94_nested_loops.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@arr1 = dso_local global [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]] zeroinitializer, align 4
@arr2 = dso_local global [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]] zeroinitializer, align 4

; Function Attrs: noinline nounwind optnone
define dso_local void @loop1(i32 %0, i32 %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  store i32 %1, i32* %4, align 4
  store i32 0, i32* %5, align 4
  br label %12

12:                                               ; preds = %95, %2
  %13 = load i32, i32* %5, align 4
  %14 = load i32, i32* %3, align 4
  %15 = icmp slt i32 %13, %14
  br i1 %15, label %16, label %20

16:                                               ; preds = %12
  %17 = load i32, i32* %5, align 4
  %18 = load i32, i32* %4, align 4
  %19 = icmp slt i32 %17, %18
  br label %20

20:                                               ; preds = %16, %12
  %21 = phi i1 [ false, %12 ], [ %19, %16 ]
  br i1 %21, label %22, label %98

22:                                               ; preds = %20
  store i32 0, i32* %6, align 4
  br label %23

23:                                               ; preds = %92, %22
  %24 = load i32, i32* %6, align 4
  %25 = icmp slt i32 %24, 2
  br i1 %25, label %26, label %95

26:                                               ; preds = %23
  store i32 0, i32* %7, align 4
  br label %27

27:                                               ; preds = %89, %26
  %28 = load i32, i32* %7, align 4
  %29 = icmp slt i32 %28, 3
  br i1 %29, label %30, label %92

30:                                               ; preds = %27
  store i32 0, i32* %8, align 4
  br label %31

31:                                               ; preds = %86, %30
  %32 = load i32, i32* %8, align 4
  %33 = icmp slt i32 %32, 4
  br i1 %33, label %34, label %89

34:                                               ; preds = %31
  store i32 0, i32* %9, align 4
  br label %35

35:                                               ; preds = %83, %34
  %36 = load i32, i32* %9, align 4
  %37 = icmp slt i32 %36, 5
  br i1 %37, label %38, label %86

38:                                               ; preds = %35
  store i32 0, i32* %10, align 4
  br label %39

39:                                               ; preds = %80, %38
  %40 = load i32, i32* %10, align 4
  %41 = icmp slt i32 %40, 6
  br i1 %41, label %42, label %83

42:                                               ; preds = %39
  store i32 0, i32* %11, align 4
  br label %43

43:                                               ; preds = %46, %42
  %44 = load i32, i32* %11, align 4
  %45 = icmp slt i32 %44, 2
  br i1 %45, label %46, label %80

46:                                               ; preds = %43
  %47 = load i32, i32* %5, align 4
  %48 = load i32, i32* %6, align 4
  %49 = add nsw i32 %47, %48
  %50 = load i32, i32* %7, align 4
  %51 = add nsw i32 %49, %50
  %52 = load i32, i32* %8, align 4
  %53 = add nsw i32 %51, %52
  %54 = load i32, i32* %9, align 4
  %55 = add nsw i32 %53, %54
  %56 = load i32, i32* %10, align 4
  %57 = add nsw i32 %55, %56
  %58 = load i32, i32* %11, align 4
  %59 = add nsw i32 %57, %58
  %60 = load i32, i32* %3, align 4
  %61 = add nsw i32 %59, %60
  %62 = load i32, i32* %4, align 4
  %63 = add nsw i32 %61, %62
  %64 = load i32, i32* %5, align 4
  %65 = getelementptr inbounds [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]], [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]]* @arr1, i32 0, i32 %64
  %66 = load i32, i32* %6, align 4
  %67 = getelementptr inbounds [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]], [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]* %65, i32 0, i32 %66
  %68 = load i32, i32* %7, align 4
  %69 = getelementptr inbounds [3 x [4 x [5 x [6 x [2 x i32]]]]], [3 x [4 x [5 x [6 x [2 x i32]]]]]* %67, i32 0, i32 %68
  %70 = load i32, i32* %8, align 4
  %71 = getelementptr inbounds [4 x [5 x [6 x [2 x i32]]]], [4 x [5 x [6 x [2 x i32]]]]* %69, i32 0, i32 %70
  %72 = load i32, i32* %9, align 4
  %73 = getelementptr inbounds [5 x [6 x [2 x i32]]], [5 x [6 x [2 x i32]]]* %71, i32 0, i32 %72
  %74 = load i32, i32* %10, align 4
  %75 = getelementptr inbounds [6 x [2 x i32]], [6 x [2 x i32]]* %73, i32 0, i32 %74
  %76 = load i32, i32* %11, align 4
  %77 = getelementptr inbounds [2 x i32], [2 x i32]* %75, i32 0, i32 %76
  store i32 %63, i32* %77, align 4
  %78 = load i32, i32* %11, align 4
  %79 = add nsw i32 %78, 1
  store i32 %79, i32* %11, align 4
  br label %43, !llvm.loop !4

80:                                               ; preds = %43
  %81 = load i32, i32* %10, align 4
  %82 = add nsw i32 %81, 1
  store i32 %82, i32* %10, align 4
  br label %39, !llvm.loop !6

83:                                               ; preds = %39
  %84 = load i32, i32* %9, align 4
  %85 = add nsw i32 %84, 1
  store i32 %85, i32* %9, align 4
  br label %35, !llvm.loop !7

86:                                               ; preds = %35
  %87 = load i32, i32* %8, align 4
  %88 = add nsw i32 %87, 1
  store i32 %88, i32* %8, align 4
  br label %31, !llvm.loop !8

89:                                               ; preds = %31
  %90 = load i32, i32* %7, align 4
  %91 = add nsw i32 %90, 1
  store i32 %91, i32* %7, align 4
  br label %27, !llvm.loop !9

92:                                               ; preds = %27
  %93 = load i32, i32* %6, align 4
  %94 = add nsw i32 %93, 1
  store i32 %94, i32* %6, align 4
  br label %23, !llvm.loop !10

95:                                               ; preds = %23
  %96 = load i32, i32* %5, align 4
  %97 = add nsw i32 %96, 1
  store i32 %97, i32* %5, align 4
  br label %12, !llvm.loop !11

98:                                               ; preds = %20
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @loop2() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  br label %8

8:                                                ; preds = %74, %0
  %9 = load i32, i32* %1, align 4
  %10 = icmp slt i32 %9, 10
  br i1 %10, label %11, label %77

11:                                               ; preds = %8
  store i32 0, i32* %2, align 4
  br label %12

12:                                               ; preds = %71, %11
  %13 = load i32, i32* %2, align 4
  %14 = icmp slt i32 %13, 2
  br i1 %14, label %15, label %74

15:                                               ; preds = %12
  store i32 0, i32* %3, align 4
  br label %16

16:                                               ; preds = %68, %15
  %17 = load i32, i32* %3, align 4
  %18 = icmp slt i32 %17, 3
  br i1 %18, label %19, label %71

19:                                               ; preds = %16
  store i32 0, i32* %4, align 4
  br label %20

20:                                               ; preds = %65, %19
  %21 = load i32, i32* %4, align 4
  %22 = icmp slt i32 %21, 2
  br i1 %22, label %23, label %68

23:                                               ; preds = %20
  store i32 0, i32* %5, align 4
  br label %24

24:                                               ; preds = %62, %23
  %25 = load i32, i32* %5, align 4
  %26 = icmp slt i32 %25, 4
  br i1 %26, label %27, label %65

27:                                               ; preds = %24
  store i32 0, i32* %6, align 4
  br label %28

28:                                               ; preds = %59, %27
  %29 = load i32, i32* %6, align 4
  %30 = icmp slt i32 %29, 8
  br i1 %30, label %31, label %62

31:                                               ; preds = %28
  store i32 0, i32* %7, align 4
  br label %32

32:                                               ; preds = %35, %31
  %33 = load i32, i32* %7, align 4
  %34 = icmp slt i32 %33, 7
  br i1 %34, label %35, label %59

35:                                               ; preds = %32
  %36 = load i32, i32* %1, align 4
  %37 = load i32, i32* %2, align 4
  %38 = add nsw i32 %36, %37
  %39 = load i32, i32* %4, align 4
  %40 = add nsw i32 %38, %39
  %41 = load i32, i32* %7, align 4
  %42 = add nsw i32 %40, %41
  %43 = load i32, i32* %1, align 4
  %44 = getelementptr inbounds [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]], [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]]* @arr2, i32 0, i32 %43
  %45 = load i32, i32* %2, align 4
  %46 = getelementptr inbounds [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]], [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]* %44, i32 0, i32 %45
  %47 = load i32, i32* %3, align 4
  %48 = getelementptr inbounds [3 x [2 x [4 x [8 x [7 x i32]]]]], [3 x [2 x [4 x [8 x [7 x i32]]]]]* %46, i32 0, i32 %47
  %49 = load i32, i32* %4, align 4
  %50 = getelementptr inbounds [2 x [4 x [8 x [7 x i32]]]], [2 x [4 x [8 x [7 x i32]]]]* %48, i32 0, i32 %49
  %51 = load i32, i32* %5, align 4
  %52 = getelementptr inbounds [4 x [8 x [7 x i32]]], [4 x [8 x [7 x i32]]]* %50, i32 0, i32 %51
  %53 = load i32, i32* %6, align 4
  %54 = getelementptr inbounds [8 x [7 x i32]], [8 x [7 x i32]]* %52, i32 0, i32 %53
  %55 = load i32, i32* %7, align 4
  %56 = getelementptr inbounds [7 x i32], [7 x i32]* %54, i32 0, i32 %55
  store i32 %42, i32* %56, align 4
  %57 = load i32, i32* %7, align 4
  %58 = add nsw i32 %57, 1
  store i32 %58, i32* %7, align 4
  br label %32, !llvm.loop !12

59:                                               ; preds = %32
  %60 = load i32, i32* %6, align 4
  %61 = add nsw i32 %60, 1
  store i32 %61, i32* %6, align 4
  br label %28, !llvm.loop !13

62:                                               ; preds = %28
  %63 = load i32, i32* %5, align 4
  %64 = add nsw i32 %63, 1
  store i32 %64, i32* %5, align 4
  br label %24, !llvm.loop !14

65:                                               ; preds = %24
  %66 = load i32, i32* %4, align 4
  %67 = add nsw i32 %66, 1
  store i32 %67, i32* %4, align 4
  br label %20, !llvm.loop !15

68:                                               ; preds = %20
  %69 = load i32, i32* %3, align 4
  %70 = add nsw i32 %69, 1
  store i32 %70, i32* %3, align 4
  br label %16, !llvm.loop !16

71:                                               ; preds = %16
  %72 = load i32, i32* %2, align 4
  %73 = add nsw i32 %72, 1
  store i32 %73, i32* %2, align 4
  br label %12, !llvm.loop !17

74:                                               ; preds = %12
  %75 = load i32, i32* %1, align 4
  %76 = add nsw i32 %75, 1
  store i32 %76, i32* %1, align 4
  br label %8, !llvm.loop !18

77:                                               ; preds = %8
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @loop3(i32 %0, i32 %1, i32 %2, i32 %3, i32 %4, i32 %5, i32 %6) #0 {
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  store i32 %0, i32* %8, align 4
  store i32 %1, i32* %9, align 4
  store i32 %2, i32* %10, align 4
  store i32 %3, i32* %11, align 4
  store i32 %4, i32* %12, align 4
  store i32 %5, i32* %13, align 4
  store i32 %6, i32* %14, align 4
  store i32 0, i32* %22, align 4
  store i32 0, i32* %15, align 4
  br label %23

23:                                               ; preds = %139, %7
  %24 = load i32, i32* %15, align 4
  %25 = icmp slt i32 %24, 10
  br i1 %25, label %26, label %140

26:                                               ; preds = %23
  store i32 0, i32* %16, align 4
  br label %27

27:                                               ; preds = %131, %26
  %28 = load i32, i32* %16, align 4
  %29 = icmp slt i32 %28, 100
  br i1 %29, label %30, label %132

30:                                               ; preds = %27
  store i32 0, i32* %17, align 4
  br label %31

31:                                               ; preds = %123, %30
  %32 = load i32, i32* %17, align 4
  %33 = icmp slt i32 %32, 1000
  br i1 %33, label %34, label %124

34:                                               ; preds = %31
  store i32 0, i32* %18, align 4
  br label %35

35:                                               ; preds = %115, %34
  %36 = load i32, i32* %18, align 4
  %37 = icmp slt i32 %36, 10000
  br i1 %37, label %38, label %116

38:                                               ; preds = %35
  store i32 0, i32* %19, align 4
  br label %39

39:                                               ; preds = %107, %38
  %40 = load i32, i32* %19, align 4
  %41 = icmp slt i32 %40, 100000
  br i1 %41, label %42, label %108

42:                                               ; preds = %39
  store i32 0, i32* %20, align 4
  br label %43

43:                                               ; preds = %99, %42
  %44 = load i32, i32* %20, align 4
  %45 = icmp slt i32 %44, 1000000
  br i1 %45, label %46, label %100

46:                                               ; preds = %43
  store i32 0, i32* %21, align 4
  br label %47

47:                                               ; preds = %91, %46
  %48 = load i32, i32* %21, align 4
  %49 = icmp slt i32 %48, 10000000
  br i1 %49, label %50, label %92

50:                                               ; preds = %47
  %51 = load i32, i32* %22, align 4
  %52 = srem i32 %51, 817
  %53 = load i32, i32* %15, align 4
  %54 = getelementptr inbounds [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]], [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]]* @arr1, i32 0, i32 %53
  %55 = load i32, i32* %16, align 4
  %56 = getelementptr inbounds [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]], [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]* %54, i32 0, i32 %55
  %57 = load i32, i32* %17, align 4
  %58 = getelementptr inbounds [3 x [4 x [5 x [6 x [2 x i32]]]]], [3 x [4 x [5 x [6 x [2 x i32]]]]]* %56, i32 0, i32 %57
  %59 = load i32, i32* %18, align 4
  %60 = getelementptr inbounds [4 x [5 x [6 x [2 x i32]]]], [4 x [5 x [6 x [2 x i32]]]]* %58, i32 0, i32 %59
  %61 = load i32, i32* %19, align 4
  %62 = getelementptr inbounds [5 x [6 x [2 x i32]]], [5 x [6 x [2 x i32]]]* %60, i32 0, i32 %61
  %63 = load i32, i32* %20, align 4
  %64 = getelementptr inbounds [6 x [2 x i32]], [6 x [2 x i32]]* %62, i32 0, i32 %63
  %65 = load i32, i32* %21, align 4
  %66 = getelementptr inbounds [2 x i32], [2 x i32]* %64, i32 0, i32 %65
  %67 = load i32, i32* %66, align 4
  %68 = add nsw i32 %52, %67
  %69 = load i32, i32* %15, align 4
  %70 = getelementptr inbounds [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]], [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]]* @arr2, i32 0, i32 %69
  %71 = load i32, i32* %16, align 4
  %72 = getelementptr inbounds [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]], [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]* %70, i32 0, i32 %71
  %73 = load i32, i32* %17, align 4
  %74 = getelementptr inbounds [3 x [2 x [4 x [8 x [7 x i32]]]]], [3 x [2 x [4 x [8 x [7 x i32]]]]]* %72, i32 0, i32 %73
  %75 = load i32, i32* %18, align 4
  %76 = getelementptr inbounds [2 x [4 x [8 x [7 x i32]]]], [2 x [4 x [8 x [7 x i32]]]]* %74, i32 0, i32 %75
  %77 = load i32, i32* %19, align 4
  %78 = getelementptr inbounds [4 x [8 x [7 x i32]]], [4 x [8 x [7 x i32]]]* %76, i32 0, i32 %77
  %79 = load i32, i32* %20, align 4
  %80 = getelementptr inbounds [8 x [7 x i32]], [8 x [7 x i32]]* %78, i32 0, i32 %79
  %81 = load i32, i32* %21, align 4
  %82 = getelementptr inbounds [7 x i32], [7 x i32]* %80, i32 0, i32 %81
  %83 = load i32, i32* %82, align 4
  %84 = add nsw i32 %68, %83
  store i32 %84, i32* %22, align 4
  %85 = load i32, i32* %21, align 4
  %86 = add nsw i32 %85, 1
  store i32 %86, i32* %21, align 4
  %87 = load i32, i32* %21, align 4
  %88 = load i32, i32* %14, align 4
  %89 = icmp sge i32 %87, %88
  br i1 %89, label %90, label %91

90:                                               ; preds = %50
  br label %92

91:                                               ; preds = %50
  br label %47, !llvm.loop !19

92:                                               ; preds = %90, %47
  %93 = load i32, i32* %20, align 4
  %94 = add nsw i32 %93, 1
  store i32 %94, i32* %20, align 4
  %95 = load i32, i32* %20, align 4
  %96 = load i32, i32* %13, align 4
  %97 = icmp sge i32 %95, %96
  br i1 %97, label %98, label %99

98:                                               ; preds = %92
  br label %100

99:                                               ; preds = %92
  br label %43, !llvm.loop !20

100:                                              ; preds = %98, %43
  %101 = load i32, i32* %19, align 4
  %102 = add nsw i32 %101, 1
  store i32 %102, i32* %19, align 4
  %103 = load i32, i32* %19, align 4
  %104 = load i32, i32* %12, align 4
  %105 = icmp sge i32 %103, %104
  br i1 %105, label %106, label %107

106:                                              ; preds = %100
  br label %108

107:                                              ; preds = %100
  br label %39, !llvm.loop !21

108:                                              ; preds = %106, %39
  %109 = load i32, i32* %18, align 4
  %110 = add nsw i32 %109, 1
  store i32 %110, i32* %18, align 4
  %111 = load i32, i32* %18, align 4
  %112 = load i32, i32* %11, align 4
  %113 = icmp sge i32 %111, %112
  br i1 %113, label %114, label %115

114:                                              ; preds = %108
  br label %116

115:                                              ; preds = %108
  br label %35, !llvm.loop !22

116:                                              ; preds = %114, %35
  %117 = load i32, i32* %17, align 4
  %118 = add nsw i32 %117, 1
  store i32 %118, i32* %17, align 4
  %119 = load i32, i32* %17, align 4
  %120 = load i32, i32* %10, align 4
  %121 = icmp sge i32 %119, %120
  br i1 %121, label %122, label %123

122:                                              ; preds = %116
  br label %124

123:                                              ; preds = %116
  br label %31, !llvm.loop !23

124:                                              ; preds = %122, %31
  %125 = load i32, i32* %16, align 4
  %126 = add nsw i32 %125, 1
  store i32 %126, i32* %16, align 4
  %127 = load i32, i32* %16, align 4
  %128 = load i32, i32* %9, align 4
  %129 = icmp sge i32 %127, %128
  br i1 %129, label %130, label %131

130:                                              ; preds = %124
  br label %132

131:                                              ; preds = %124
  br label %27, !llvm.loop !24

132:                                              ; preds = %130, %27
  %133 = load i32, i32* %15, align 4
  %134 = add nsw i32 %133, 1
  store i32 %134, i32* %15, align 4
  %135 = load i32, i32* %15, align 4
  %136 = load i32, i32* %8, align 4
  %137 = icmp sge i32 %135, %136
  br i1 %137, label %138, label %139

138:                                              ; preds = %132
  br label %140

139:                                              ; preds = %132
  br label %23, !llvm.loop !25

140:                                              ; preds = %138, %23
  %141 = load i32, i32* %22, align 4
  ret i32 %141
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
  %11 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %11, i32* %2, align 4
  %12 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %12, i32* %3, align 4
  %13 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %13, i32* %4, align 4
  %14 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %14, i32* %5, align 4
  %15 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %15, i32* %6, align 4
  %16 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %16, i32* %7, align 4
  %17 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %17, i32* %8, align 4
  %18 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %18, i32* %9, align 4
  %19 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %19, i32* %10, align 4
  %20 = load i32, i32* %2, align 4
  %21 = load i32, i32* %3, align 4
  call void @loop1(i32 %20, i32 %21)
  call void @loop2()
  %22 = load i32, i32* %4, align 4
  %23 = load i32, i32* %5, align 4
  %24 = load i32, i32* %6, align 4
  %25 = load i32, i32* %7, align 4
  %26 = load i32, i32* %8, align 4
  %27 = load i32, i32* %9, align 4
  %28 = load i32, i32* %10, align 4
  %29 = call i32 @loop3(i32 %22, i32 %23, i32 %24, i32 %25, i32 %26, i32 %27, i32 %28)
  ret i32 %29
}

declare dso_local i32 @getint(...) #1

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
