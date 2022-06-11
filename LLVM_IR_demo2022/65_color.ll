; ModuleID = '65_color.c'
source_filename = "65_color.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@maxn = dso_local constant i32 18, align 4
@mod = dso_local constant i32 1000000007, align 4
@dp = dso_local global [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]] zeroinitializer, align 4
@list = dso_local global [200 x i32] zeroinitializer, align 4
@cns = dso_local global [20 x i32] zeroinitializer, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @equal(i32 %0, i32 %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, i32* %4, align 4
  store i32 %1, i32* %5, align 4
  %6 = load i32, i32* %4, align 4
  %7 = load i32, i32* %5, align 4
  %8 = icmp eq i32 %6, %7
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  store i32 1, i32* %3, align 4
  br label %11

10:                                               ; preds = %2
  store i32 0, i32* %3, align 4
  br label %11

11:                                               ; preds = %10, %9
  %12 = load i32, i32* %3, align 4
  ret i32 %12
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @dfs(i32 %0, i32 %1, i32 %2, i32 %3, i32 %4, i32 %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  store i32 %0, i32* %8, align 4
  store i32 %1, i32* %9, align 4
  store i32 %2, i32* %10, align 4
  store i32 %3, i32* %11, align 4
  store i32 %4, i32* %12, align 4
  store i32 %5, i32* %13, align 4
  %15 = load i32, i32* %8, align 4
  %16 = getelementptr inbounds [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]], [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]]* @dp, i32 0, i32 %15
  %17 = load i32, i32* %9, align 4
  %18 = getelementptr inbounds [18 x [18 x [18 x [18 x [7 x i32]]]]], [18 x [18 x [18 x [18 x [7 x i32]]]]]* %16, i32 0, i32 %17
  %19 = load i32, i32* %10, align 4
  %20 = getelementptr inbounds [18 x [18 x [18 x [7 x i32]]]], [18 x [18 x [18 x [7 x i32]]]]* %18, i32 0, i32 %19
  %21 = load i32, i32* %11, align 4
  %22 = getelementptr inbounds [18 x [18 x [7 x i32]]], [18 x [18 x [7 x i32]]]* %20, i32 0, i32 %21
  %23 = load i32, i32* %12, align 4
  %24 = getelementptr inbounds [18 x [7 x i32]], [18 x [7 x i32]]* %22, i32 0, i32 %23
  %25 = load i32, i32* %13, align 4
  %26 = getelementptr inbounds [7 x i32], [7 x i32]* %24, i32 0, i32 %25
  %27 = load i32, i32* %26, align 4
  %28 = icmp ne i32 %27, -1
  br i1 %28, label %29, label %43

29:                                               ; preds = %6
  %30 = load i32, i32* %8, align 4
  %31 = getelementptr inbounds [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]], [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]]* @dp, i32 0, i32 %30
  %32 = load i32, i32* %9, align 4
  %33 = getelementptr inbounds [18 x [18 x [18 x [18 x [7 x i32]]]]], [18 x [18 x [18 x [18 x [7 x i32]]]]]* %31, i32 0, i32 %32
  %34 = load i32, i32* %10, align 4
  %35 = getelementptr inbounds [18 x [18 x [18 x [7 x i32]]]], [18 x [18 x [18 x [7 x i32]]]]* %33, i32 0, i32 %34
  %36 = load i32, i32* %11, align 4
  %37 = getelementptr inbounds [18 x [18 x [7 x i32]]], [18 x [18 x [7 x i32]]]* %35, i32 0, i32 %36
  %38 = load i32, i32* %12, align 4
  %39 = getelementptr inbounds [18 x [7 x i32]], [18 x [7 x i32]]* %37, i32 0, i32 %38
  %40 = load i32, i32* %13, align 4
  %41 = getelementptr inbounds [7 x i32], [7 x i32]* %39, i32 0, i32 %40
  %42 = load i32, i32* %41, align 4
  store i32 %42, i32* %7, align 4
  br label %179

43:                                               ; preds = %6
  %44 = load i32, i32* %8, align 4
  %45 = load i32, i32* %9, align 4
  %46 = add nsw i32 %44, %45
  %47 = load i32, i32* %10, align 4
  %48 = add nsw i32 %46, %47
  %49 = load i32, i32* %11, align 4
  %50 = add nsw i32 %48, %49
  %51 = load i32, i32* %12, align 4
  %52 = add nsw i32 %50, %51
  %53 = icmp eq i32 %52, 0
  br i1 %53, label %54, label %55

54:                                               ; preds = %43
  store i32 1, i32* %7, align 4
  br label %179

55:                                               ; preds = %43
  store i32 0, i32* %14, align 4
  %56 = load i32, i32* %8, align 4
  %57 = icmp ne i32 %56, 0
  br i1 %57, label %58, label %74

58:                                               ; preds = %55
  %59 = load i32, i32* %14, align 4
  %60 = load i32, i32* %8, align 4
  %61 = load i32, i32* %13, align 4
  %62 = call i32 @equal(i32 %61, i32 2)
  %63 = sub nsw i32 %60, %62
  %64 = load i32, i32* %8, align 4
  %65 = sub nsw i32 %64, 1
  %66 = load i32, i32* %9, align 4
  %67 = load i32, i32* %10, align 4
  %68 = load i32, i32* %11, align 4
  %69 = load i32, i32* %12, align 4
  %70 = call i32 @dfs(i32 %65, i32 %66, i32 %67, i32 %68, i32 %69, i32 1)
  %71 = mul nsw i32 %63, %70
  %72 = add nsw i32 %59, %71
  %73 = srem i32 %72, 1000000007
  store i32 %73, i32* %14, align 4
  br label %74

74:                                               ; preds = %58, %55
  %75 = load i32, i32* %9, align 4
  %76 = icmp ne i32 %75, 0
  br i1 %76, label %77, label %94

77:                                               ; preds = %74
  %78 = load i32, i32* %14, align 4
  %79 = load i32, i32* %9, align 4
  %80 = load i32, i32* %13, align 4
  %81 = call i32 @equal(i32 %80, i32 3)
  %82 = sub nsw i32 %79, %81
  %83 = load i32, i32* %8, align 4
  %84 = add nsw i32 %83, 1
  %85 = load i32, i32* %9, align 4
  %86 = sub nsw i32 %85, 1
  %87 = load i32, i32* %10, align 4
  %88 = load i32, i32* %11, align 4
  %89 = load i32, i32* %12, align 4
  %90 = call i32 @dfs(i32 %84, i32 %86, i32 %87, i32 %88, i32 %89, i32 2)
  %91 = mul nsw i32 %82, %90
  %92 = add nsw i32 %78, %91
  %93 = srem i32 %92, 1000000007
  store i32 %93, i32* %14, align 4
  br label %94

94:                                               ; preds = %77, %74
  %95 = load i32, i32* %10, align 4
  %96 = icmp ne i32 %95, 0
  br i1 %96, label %97, label %114

97:                                               ; preds = %94
  %98 = load i32, i32* %14, align 4
  %99 = load i32, i32* %10, align 4
  %100 = load i32, i32* %13, align 4
  %101 = call i32 @equal(i32 %100, i32 4)
  %102 = sub nsw i32 %99, %101
  %103 = load i32, i32* %8, align 4
  %104 = load i32, i32* %9, align 4
  %105 = add nsw i32 %104, 1
  %106 = load i32, i32* %10, align 4
  %107 = sub nsw i32 %106, 1
  %108 = load i32, i32* %11, align 4
  %109 = load i32, i32* %12, align 4
  %110 = call i32 @dfs(i32 %103, i32 %105, i32 %107, i32 %108, i32 %109, i32 3)
  %111 = mul nsw i32 %102, %110
  %112 = add nsw i32 %98, %111
  %113 = srem i32 %112, 1000000007
  store i32 %113, i32* %14, align 4
  br label %114

114:                                              ; preds = %97, %94
  %115 = load i32, i32* %11, align 4
  %116 = icmp ne i32 %115, 0
  br i1 %116, label %117, label %134

117:                                              ; preds = %114
  %118 = load i32, i32* %14, align 4
  %119 = load i32, i32* %11, align 4
  %120 = load i32, i32* %13, align 4
  %121 = call i32 @equal(i32 %120, i32 5)
  %122 = sub nsw i32 %119, %121
  %123 = load i32, i32* %8, align 4
  %124 = load i32, i32* %9, align 4
  %125 = load i32, i32* %10, align 4
  %126 = add nsw i32 %125, 1
  %127 = load i32, i32* %11, align 4
  %128 = sub nsw i32 %127, 1
  %129 = load i32, i32* %12, align 4
  %130 = call i32 @dfs(i32 %123, i32 %124, i32 %126, i32 %128, i32 %129, i32 4)
  %131 = mul nsw i32 %122, %130
  %132 = add nsw i32 %118, %131
  %133 = srem i32 %132, 1000000007
  store i32 %133, i32* %14, align 4
  br label %134

134:                                              ; preds = %117, %114
  %135 = load i32, i32* %12, align 4
  %136 = icmp ne i32 %135, 0
  br i1 %136, label %137, label %151

137:                                              ; preds = %134
  %138 = load i32, i32* %14, align 4
  %139 = load i32, i32* %12, align 4
  %140 = load i32, i32* %8, align 4
  %141 = load i32, i32* %9, align 4
  %142 = load i32, i32* %10, align 4
  %143 = load i32, i32* %11, align 4
  %144 = add nsw i32 %143, 1
  %145 = load i32, i32* %12, align 4
  %146 = sub nsw i32 %145, 1
  %147 = call i32 @dfs(i32 %140, i32 %141, i32 %142, i32 %144, i32 %146, i32 5)
  %148 = mul nsw i32 %139, %147
  %149 = add nsw i32 %138, %148
  %150 = srem i32 %149, 1000000007
  store i32 %150, i32* %14, align 4
  br label %151

151:                                              ; preds = %137, %134
  %152 = load i32, i32* %14, align 4
  %153 = srem i32 %152, 1000000007
  %154 = load i32, i32* %8, align 4
  %155 = getelementptr inbounds [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]], [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]]* @dp, i32 0, i32 %154
  %156 = load i32, i32* %9, align 4
  %157 = getelementptr inbounds [18 x [18 x [18 x [18 x [7 x i32]]]]], [18 x [18 x [18 x [18 x [7 x i32]]]]]* %155, i32 0, i32 %156
  %158 = load i32, i32* %10, align 4
  %159 = getelementptr inbounds [18 x [18 x [18 x [7 x i32]]]], [18 x [18 x [18 x [7 x i32]]]]* %157, i32 0, i32 %158
  %160 = load i32, i32* %11, align 4
  %161 = getelementptr inbounds [18 x [18 x [7 x i32]]], [18 x [18 x [7 x i32]]]* %159, i32 0, i32 %160
  %162 = load i32, i32* %12, align 4
  %163 = getelementptr inbounds [18 x [7 x i32]], [18 x [7 x i32]]* %161, i32 0, i32 %162
  %164 = load i32, i32* %13, align 4
  %165 = getelementptr inbounds [7 x i32], [7 x i32]* %163, i32 0, i32 %164
  store i32 %153, i32* %165, align 4
  %166 = load i32, i32* %8, align 4
  %167 = getelementptr inbounds [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]], [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]]* @dp, i32 0, i32 %166
  %168 = load i32, i32* %9, align 4
  %169 = getelementptr inbounds [18 x [18 x [18 x [18 x [7 x i32]]]]], [18 x [18 x [18 x [18 x [7 x i32]]]]]* %167, i32 0, i32 %168
  %170 = load i32, i32* %10, align 4
  %171 = getelementptr inbounds [18 x [18 x [18 x [7 x i32]]]], [18 x [18 x [18 x [7 x i32]]]]* %169, i32 0, i32 %170
  %172 = load i32, i32* %11, align 4
  %173 = getelementptr inbounds [18 x [18 x [7 x i32]]], [18 x [18 x [7 x i32]]]* %171, i32 0, i32 %172
  %174 = load i32, i32* %12, align 4
  %175 = getelementptr inbounds [18 x [7 x i32]], [18 x [7 x i32]]* %173, i32 0, i32 %174
  %176 = load i32, i32* %13, align 4
  %177 = getelementptr inbounds [7 x i32], [7 x i32]* %175, i32 0, i32 %176
  %178 = load i32, i32* %177, align 4
  store i32 %178, i32* %7, align 4
  br label %179

179:                                              ; preds = %151, %54, %29
  %180 = load i32, i32* %7, align 4
  ret i32 %180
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
  store i32 0, i32* %1, align 4
  %10 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %10, i32* %2, align 4
  store i32 0, i32* %3, align 4
  br label %11

11:                                               ; preds = %61, %0
  %12 = load i32, i32* %3, align 4
  %13 = icmp slt i32 %12, 18
  br i1 %13, label %14, label %64

14:                                               ; preds = %11
  store i32 0, i32* %4, align 4
  br label %15

15:                                               ; preds = %58, %14
  %16 = load i32, i32* %4, align 4
  %17 = icmp slt i32 %16, 18
  br i1 %17, label %18, label %61

18:                                               ; preds = %15
  store i32 0, i32* %5, align 4
  br label %19

19:                                               ; preds = %55, %18
  %20 = load i32, i32* %5, align 4
  %21 = icmp slt i32 %20, 18
  br i1 %21, label %22, label %58

22:                                               ; preds = %19
  store i32 0, i32* %6, align 4
  br label %23

23:                                               ; preds = %52, %22
  %24 = load i32, i32* %6, align 4
  %25 = icmp slt i32 %24, 18
  br i1 %25, label %26, label %55

26:                                               ; preds = %23
  store i32 0, i32* %7, align 4
  br label %27

27:                                               ; preds = %49, %26
  %28 = load i32, i32* %7, align 4
  %29 = icmp slt i32 %28, 18
  br i1 %29, label %30, label %52

30:                                               ; preds = %27
  store i32 0, i32* %8, align 4
  br label %31

31:                                               ; preds = %34, %30
  %32 = load i32, i32* %8, align 4
  %33 = icmp slt i32 %32, 7
  br i1 %33, label %34, label %49

34:                                               ; preds = %31
  %35 = load i32, i32* %3, align 4
  %36 = getelementptr inbounds [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]], [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]]* @dp, i32 0, i32 %35
  %37 = load i32, i32* %4, align 4
  %38 = getelementptr inbounds [18 x [18 x [18 x [18 x [7 x i32]]]]], [18 x [18 x [18 x [18 x [7 x i32]]]]]* %36, i32 0, i32 %37
  %39 = load i32, i32* %5, align 4
  %40 = getelementptr inbounds [18 x [18 x [18 x [7 x i32]]]], [18 x [18 x [18 x [7 x i32]]]]* %38, i32 0, i32 %39
  %41 = load i32, i32* %6, align 4
  %42 = getelementptr inbounds [18 x [18 x [7 x i32]]], [18 x [18 x [7 x i32]]]* %40, i32 0, i32 %41
  %43 = load i32, i32* %7, align 4
  %44 = getelementptr inbounds [18 x [7 x i32]], [18 x [7 x i32]]* %42, i32 0, i32 %43
  %45 = load i32, i32* %8, align 4
  %46 = getelementptr inbounds [7 x i32], [7 x i32]* %44, i32 0, i32 %45
  store i32 -1, i32* %46, align 4
  %47 = load i32, i32* %8, align 4
  %48 = add nsw i32 %47, 1
  store i32 %48, i32* %8, align 4
  br label %31, !llvm.loop !4

49:                                               ; preds = %31
  %50 = load i32, i32* %7, align 4
  %51 = add nsw i32 %50, 1
  store i32 %51, i32* %7, align 4
  br label %27, !llvm.loop !6

52:                                               ; preds = %27
  %53 = load i32, i32* %6, align 4
  %54 = add nsw i32 %53, 1
  store i32 %54, i32* %6, align 4
  br label %23, !llvm.loop !7

55:                                               ; preds = %23
  %56 = load i32, i32* %5, align 4
  %57 = add nsw i32 %56, 1
  store i32 %57, i32* %5, align 4
  br label %19, !llvm.loop !8

58:                                               ; preds = %19
  %59 = load i32, i32* %4, align 4
  %60 = add nsw i32 %59, 1
  store i32 %60, i32* %4, align 4
  br label %15, !llvm.loop !9

61:                                               ; preds = %15
  %62 = load i32, i32* %3, align 4
  %63 = add nsw i32 %62, 1
  store i32 %63, i32* %3, align 4
  br label %11, !llvm.loop !10

64:                                               ; preds = %11
  store i32 0, i32* %3, align 4
  br label %65

65:                                               ; preds = %69, %64
  %66 = load i32, i32* %3, align 4
  %67 = load i32, i32* %2, align 4
  %68 = icmp slt i32 %66, %67
  br i1 %68, label %69, label %85

69:                                               ; preds = %65
  %70 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  %71 = load i32, i32* %3, align 4
  %72 = getelementptr inbounds [200 x i32], [200 x i32]* @list, i32 0, i32 %71
  store i32 %70, i32* %72, align 4
  %73 = load i32, i32* %3, align 4
  %74 = getelementptr inbounds [200 x i32], [200 x i32]* @list, i32 0, i32 %73
  %75 = load i32, i32* %74, align 4
  %76 = getelementptr inbounds [20 x i32], [20 x i32]* @cns, i32 0, i32 %75
  %77 = load i32, i32* %76, align 4
  %78 = add nsw i32 %77, 1
  %79 = load i32, i32* %3, align 4
  %80 = getelementptr inbounds [200 x i32], [200 x i32]* @list, i32 0, i32 %79
  %81 = load i32, i32* %80, align 4
  %82 = getelementptr inbounds [20 x i32], [20 x i32]* @cns, i32 0, i32 %81
  store i32 %78, i32* %82, align 4
  %83 = load i32, i32* %3, align 4
  %84 = add nsw i32 %83, 1
  store i32 %84, i32* %3, align 4
  br label %65, !llvm.loop !11

85:                                               ; preds = %65
  %86 = load i32, i32* getelementptr inbounds ([20 x i32], [20 x i32]* @cns, i32 0, i32 1), align 4
  %87 = load i32, i32* getelementptr inbounds ([20 x i32], [20 x i32]* @cns, i32 0, i32 2), align 4
  %88 = load i32, i32* getelementptr inbounds ([20 x i32], [20 x i32]* @cns, i32 0, i32 3), align 4
  %89 = load i32, i32* getelementptr inbounds ([20 x i32], [20 x i32]* @cns, i32 0, i32 4), align 4
  %90 = load i32, i32* getelementptr inbounds ([20 x i32], [20 x i32]* @cns, i32 0, i32 5), align 4
  %91 = call i32 @dfs(i32 %86, i32 %87, i32 %88, i32 %89, i32 %90, i32 0)
  store i32 %91, i32* %9, align 4
  %92 = load i32, i32* %9, align 4
  %93 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %92)
  %94 = load i32, i32* %9, align 4
  ret i32 %94
}

declare dso_local i32 @getint(...) #1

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
