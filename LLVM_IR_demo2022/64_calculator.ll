; ModuleID = '64_calculator.c'
source_filename = "64_calculator.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@i = dso_local global i32 0, align 4
@ii = dso_local global i32 1, align 4
@intt = dso_local global i32 0, align 4
@ints = dso_local global [10000 x i32] zeroinitializer, align 4
@chat = dso_local global i32 0, align 4
@chas = dso_local global [10000 x i32] zeroinitializer, align 4
@c = dso_local global i32 0, align 4
@get2 = dso_local global [10000 x i32] zeroinitializer, align 4
@get = dso_local global [10000 x i32] zeroinitializer, align 4

; Function Attrs: noinline nounwind optnone readonly willreturn
define dso_local i32 @isdigit(i32 %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  %4 = load i32, i32* %3, align 4
  %5 = icmp sge i32 %4, 48
  br i1 %5, label %6, label %10

6:                                                ; preds = %1
  %7 = load i32, i32* %3, align 4
  %8 = icmp sle i32 %7, 57
  br i1 %8, label %9, label %10

9:                                                ; preds = %6
  store i32 1, i32* %2, align 4
  br label %11

10:                                               ; preds = %6, %1
  store i32 0, i32* %2, align 4
  br label %11

11:                                               ; preds = %10, %9
  %12 = load i32, i32* %2, align 4
  ret i32 %12
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @power(i32 %0, i32 %1) #1 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  store i32 %1, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %6

6:                                                ; preds = %9, %2
  %7 = load i32, i32* %4, align 4
  %8 = icmp ne i32 %7, 0
  br i1 %8, label %9, label %15

9:                                                ; preds = %6
  %10 = load i32, i32* %5, align 4
  %11 = load i32, i32* %3, align 4
  %12 = mul nsw i32 %10, %11
  store i32 %12, i32* %5, align 4
  %13 = load i32, i32* %4, align 4
  %14 = sub nsw i32 %13, 1
  store i32 %14, i32* %4, align 4
  br label %6, !llvm.loop !4

15:                                               ; preds = %6
  %16 = load i32, i32* %5, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @getstr(i32* %0) #1 {
  %2 = alloca i32*, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32* %0, i32** %2, align 4
  %5 = call i32 bitcast (i32 (...)* @getch to i32 ()*)()
  store i32 %5, i32* %3, align 4
  store i32 0, i32* %4, align 4
  br label %6

6:                                                ; preds = %14, %1
  %7 = load i32, i32* %3, align 4
  %8 = icmp ne i32 %7, 13
  br i1 %8, label %9, label %12

9:                                                ; preds = %6
  %10 = load i32, i32* %3, align 4
  %11 = icmp ne i32 %10, 10
  br label %12

12:                                               ; preds = %9, %6
  %13 = phi i1 [ false, %6 ], [ %11, %9 ]
  br i1 %13, label %14, label %22

14:                                               ; preds = %12
  %15 = load i32, i32* %3, align 4
  %16 = load i32*, i32** %2, align 4
  %17 = load i32, i32* %4, align 4
  %18 = getelementptr inbounds i32, i32* %16, i32 %17
  store i32 %15, i32* %18, align 4
  %19 = load i32, i32* %4, align 4
  %20 = add nsw i32 %19, 1
  store i32 %20, i32* %4, align 4
  %21 = call i32 bitcast (i32 (...)* @getch to i32 ()*)()
  store i32 %21, i32* %3, align 4
  br label %6, !llvm.loop !6

22:                                               ; preds = %12
  %23 = load i32, i32* %4, align 4
  ret i32 %23
}

declare dso_local i32 @getch(...) #2

; Function Attrs: noinline nounwind optnone
define dso_local void @intpush(i32 %0) #1 {
  %2 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  %3 = load i32, i32* @intt, align 4
  %4 = add nsw i32 %3, 1
  store i32 %4, i32* @intt, align 4
  %5 = load i32, i32* %2, align 4
  %6 = load i32, i32* @intt, align 4
  %7 = getelementptr inbounds [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %6
  store i32 %5, i32* %7, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @chapush(i32 %0) #1 {
  %2 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  %3 = load i32, i32* @chat, align 4
  %4 = add nsw i32 %3, 1
  store i32 %4, i32* @chat, align 4
  %5 = load i32, i32* %2, align 4
  %6 = load i32, i32* @chat, align 4
  %7 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %6
  store i32 %5, i32* %7, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @intpop() #1 {
  %1 = load i32, i32* @intt, align 4
  %2 = sub nsw i32 %1, 1
  store i32 %2, i32* @intt, align 4
  %3 = load i32, i32* @intt, align 4
  %4 = add nsw i32 %3, 1
  %5 = getelementptr inbounds [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %4
  %6 = load i32, i32* %5, align 4
  ret i32 %6
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @chapop() #1 {
  %1 = load i32, i32* @chat, align 4
  %2 = sub nsw i32 %1, 1
  store i32 %2, i32* @chat, align 4
  %3 = load i32, i32* @chat, align 4
  %4 = add nsw i32 %3, 1
  %5 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %4
  %6 = load i32, i32* %5, align 4
  ret i32 %6
}

; Function Attrs: noinline nounwind optnone
define dso_local void @intadd(i32 %0) #1 {
  %2 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  %3 = load i32, i32* @intt, align 4
  %4 = getelementptr inbounds [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = mul nsw i32 %5, 10
  %7 = load i32, i32* @intt, align 4
  %8 = getelementptr inbounds [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %7
  store i32 %6, i32* %8, align 4
  %9 = load i32, i32* @intt, align 4
  %10 = getelementptr inbounds [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %9
  %11 = load i32, i32* %10, align 4
  %12 = load i32, i32* %2, align 4
  %13 = add nsw i32 %11, %12
  %14 = load i32, i32* @intt, align 4
  %15 = getelementptr inbounds [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %14
  store i32 %13, i32* %15, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @find() #1 {
  %1 = alloca i32, align 4
  %2 = call i32 @chapop()
  store i32 %2, i32* @c, align 4
  %3 = load i32, i32* @ii, align 4
  %4 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %3
  store i32 32, i32* %4, align 4
  %5 = load i32, i32* @c, align 4
  %6 = load i32, i32* @ii, align 4
  %7 = add nsw i32 %6, 1
  %8 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %7
  store i32 %5, i32* %8, align 4
  %9 = load i32, i32* @ii, align 4
  %10 = add nsw i32 %9, 2
  store i32 %10, i32* @ii, align 4
  %11 = load i32, i32* @chat, align 4
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %14

13:                                               ; preds = %0
  store i32 0, i32* %1, align 4
  br label %15

14:                                               ; preds = %0
  store i32 1, i32* %1, align 4
  br label %15

15:                                               ; preds = %14, %13
  %16 = load i32, i32* %1, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #1 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  store i32 0, i32* @intt, align 4
  store i32 0, i32* @chat, align 4
  %7 = call i32 @getstr(i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @get, i32 0, i32 0))
  store i32 %7, i32* %2, align 4
  br label %8

8:                                                ; preds = %254, %0
  %9 = load i32, i32* @i, align 4
  %10 = load i32, i32* %2, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %12, label %257

12:                                               ; preds = %8
  %13 = load i32, i32* @i, align 4
  %14 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get, i32 0, i32 %13
  %15 = load i32, i32* %14, align 4
  %16 = call i32 @isdigit(i32 %15) #3
  %17 = icmp eq i32 %16, 1
  br i1 %17, label %18, label %26

18:                                               ; preds = %12
  %19 = load i32, i32* @i, align 4
  %20 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get, i32 0, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = load i32, i32* @ii, align 4
  %23 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %22
  store i32 %21, i32* %23, align 4
  %24 = load i32, i32* @ii, align 4
  %25 = add nsw i32 %24, 1
  store i32 %25, i32* @ii, align 4
  br label %254

26:                                               ; preds = %12
  %27 = load i32, i32* @i, align 4
  %28 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get, i32 0, i32 %27
  %29 = load i32, i32* %28, align 4
  %30 = icmp eq i32 %29, 40
  br i1 %30, label %31, label %32

31:                                               ; preds = %26
  call void @chapush(i32 40)
  br label %32

32:                                               ; preds = %31, %26
  %33 = load i32, i32* @i, align 4
  %34 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get, i32 0, i32 %33
  %35 = load i32, i32* %34, align 4
  %36 = icmp eq i32 %35, 94
  br i1 %36, label %37, label %38

37:                                               ; preds = %32
  call void @chapush(i32 94)
  br label %38

38:                                               ; preds = %37, %32
  %39 = load i32, i32* @i, align 4
  %40 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get, i32 0, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = icmp eq i32 %41, 41
  br i1 %42, label %43, label %59

43:                                               ; preds = %38
  %44 = call i32 @chapop()
  store i32 %44, i32* @c, align 4
  br label %45

45:                                               ; preds = %48, %43
  %46 = load i32, i32* @c, align 4
  %47 = icmp ne i32 %46, 40
  br i1 %47, label %48, label %58

48:                                               ; preds = %45
  %49 = load i32, i32* @ii, align 4
  %50 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %49
  store i32 32, i32* %50, align 4
  %51 = load i32, i32* @c, align 4
  %52 = load i32, i32* @ii, align 4
  %53 = add nsw i32 %52, 1
  %54 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %53
  store i32 %51, i32* %54, align 4
  %55 = load i32, i32* @ii, align 4
  %56 = add nsw i32 %55, 2
  store i32 %56, i32* @ii, align 4
  %57 = call i32 @chapop()
  store i32 %57, i32* @c, align 4
  br label %45, !llvm.loop !7

58:                                               ; preds = %45
  br label %59

59:                                               ; preds = %58, %38
  %60 = load i32, i32* @i, align 4
  %61 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get, i32 0, i32 %60
  %62 = load i32, i32* %61, align 4
  %63 = icmp eq i32 %62, 43
  br i1 %63, label %64, label %103

64:                                               ; preds = %59
  br label %65

65:                                               ; preds = %101, %64
  %66 = load i32, i32* @chat, align 4
  %67 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %66
  %68 = load i32, i32* %67, align 4
  %69 = icmp eq i32 %68, 43
  br i1 %69, label %95, label %70

70:                                               ; preds = %65
  %71 = load i32, i32* @chat, align 4
  %72 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %71
  %73 = load i32, i32* %72, align 4
  %74 = icmp eq i32 %73, 45
  br i1 %74, label %95, label %75

75:                                               ; preds = %70
  %76 = load i32, i32* @chat, align 4
  %77 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %76
  %78 = load i32, i32* %77, align 4
  %79 = icmp eq i32 %78, 42
  br i1 %79, label %95, label %80

80:                                               ; preds = %75
  %81 = load i32, i32* @chat, align 4
  %82 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %81
  %83 = load i32, i32* %82, align 4
  %84 = icmp eq i32 %83, 47
  br i1 %84, label %95, label %85

85:                                               ; preds = %80
  %86 = load i32, i32* @chat, align 4
  %87 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %86
  %88 = load i32, i32* %87, align 4
  %89 = icmp eq i32 %88, 37
  br i1 %89, label %95, label %90

90:                                               ; preds = %85
  %91 = load i32, i32* @chat, align 4
  %92 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %91
  %93 = load i32, i32* %92, align 4
  %94 = icmp eq i32 %93, 94
  br label %95

95:                                               ; preds = %90, %85, %80, %75, %70, %65
  %96 = phi i1 [ true, %85 ], [ true, %80 ], [ true, %75 ], [ true, %70 ], [ true, %65 ], [ %94, %90 ]
  br i1 %96, label %97, label %102

97:                                               ; preds = %95
  %98 = call i32 @find()
  %99 = icmp eq i32 %98, 0
  br i1 %99, label %100, label %101

100:                                              ; preds = %97
  br label %102

101:                                              ; preds = %97
  br label %65, !llvm.loop !8

102:                                              ; preds = %100, %95
  call void @chapush(i32 43)
  br label %103

103:                                              ; preds = %102, %59
  %104 = load i32, i32* @i, align 4
  %105 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get, i32 0, i32 %104
  %106 = load i32, i32* %105, align 4
  %107 = icmp eq i32 %106, 45
  br i1 %107, label %108, label %147

108:                                              ; preds = %103
  br label %109

109:                                              ; preds = %145, %108
  %110 = load i32, i32* @chat, align 4
  %111 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %110
  %112 = load i32, i32* %111, align 4
  %113 = icmp eq i32 %112, 43
  br i1 %113, label %139, label %114

114:                                              ; preds = %109
  %115 = load i32, i32* @chat, align 4
  %116 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %115
  %117 = load i32, i32* %116, align 4
  %118 = icmp eq i32 %117, 45
  br i1 %118, label %139, label %119

119:                                              ; preds = %114
  %120 = load i32, i32* @chat, align 4
  %121 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %120
  %122 = load i32, i32* %121, align 4
  %123 = icmp eq i32 %122, 42
  br i1 %123, label %139, label %124

124:                                              ; preds = %119
  %125 = load i32, i32* @chat, align 4
  %126 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %125
  %127 = load i32, i32* %126, align 4
  %128 = icmp eq i32 %127, 47
  br i1 %128, label %139, label %129

129:                                              ; preds = %124
  %130 = load i32, i32* @chat, align 4
  %131 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %130
  %132 = load i32, i32* %131, align 4
  %133 = icmp eq i32 %132, 37
  br i1 %133, label %139, label %134

134:                                              ; preds = %129
  %135 = load i32, i32* @chat, align 4
  %136 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %135
  %137 = load i32, i32* %136, align 4
  %138 = icmp eq i32 %137, 94
  br label %139

139:                                              ; preds = %134, %129, %124, %119, %114, %109
  %140 = phi i1 [ true, %129 ], [ true, %124 ], [ true, %119 ], [ true, %114 ], [ true, %109 ], [ %138, %134 ]
  br i1 %140, label %141, label %146

141:                                              ; preds = %139
  %142 = call i32 @find()
  %143 = icmp eq i32 %142, 0
  br i1 %143, label %144, label %145

144:                                              ; preds = %141
  br label %146

145:                                              ; preds = %141
  br label %109, !llvm.loop !9

146:                                              ; preds = %144, %139
  call void @chapush(i32 45)
  br label %147

147:                                              ; preds = %146, %103
  %148 = load i32, i32* @i, align 4
  %149 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get, i32 0, i32 %148
  %150 = load i32, i32* %149, align 4
  %151 = icmp eq i32 %150, 42
  br i1 %151, label %152, label %181

152:                                              ; preds = %147
  br label %153

153:                                              ; preds = %179, %152
  %154 = load i32, i32* @chat, align 4
  %155 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %154
  %156 = load i32, i32* %155, align 4
  %157 = icmp eq i32 %156, 42
  br i1 %157, label %173, label %158

158:                                              ; preds = %153
  %159 = load i32, i32* @chat, align 4
  %160 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %159
  %161 = load i32, i32* %160, align 4
  %162 = icmp eq i32 %161, 47
  br i1 %162, label %173, label %163

163:                                              ; preds = %158
  %164 = load i32, i32* @chat, align 4
  %165 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %164
  %166 = load i32, i32* %165, align 4
  %167 = icmp eq i32 %166, 37
  br i1 %167, label %173, label %168

168:                                              ; preds = %163
  %169 = load i32, i32* @chat, align 4
  %170 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %169
  %171 = load i32, i32* %170, align 4
  %172 = icmp eq i32 %171, 94
  br label %173

173:                                              ; preds = %168, %163, %158, %153
  %174 = phi i1 [ true, %163 ], [ true, %158 ], [ true, %153 ], [ %172, %168 ]
  br i1 %174, label %175, label %180

175:                                              ; preds = %173
  %176 = call i32 @find()
  %177 = icmp eq i32 %176, 0
  br i1 %177, label %178, label %179

178:                                              ; preds = %175
  br label %180

179:                                              ; preds = %175
  br label %153, !llvm.loop !10

180:                                              ; preds = %178, %173
  call void @chapush(i32 42)
  br label %181

181:                                              ; preds = %180, %147
  %182 = load i32, i32* @i, align 4
  %183 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get, i32 0, i32 %182
  %184 = load i32, i32* %183, align 4
  %185 = icmp eq i32 %184, 47
  br i1 %185, label %186, label %215

186:                                              ; preds = %181
  br label %187

187:                                              ; preds = %213, %186
  %188 = load i32, i32* @chat, align 4
  %189 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %188
  %190 = load i32, i32* %189, align 4
  %191 = icmp eq i32 %190, 42
  br i1 %191, label %207, label %192

192:                                              ; preds = %187
  %193 = load i32, i32* @chat, align 4
  %194 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %193
  %195 = load i32, i32* %194, align 4
  %196 = icmp eq i32 %195, 47
  br i1 %196, label %207, label %197

197:                                              ; preds = %192
  %198 = load i32, i32* @chat, align 4
  %199 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %198
  %200 = load i32, i32* %199, align 4
  %201 = icmp eq i32 %200, 37
  br i1 %201, label %207, label %202

202:                                              ; preds = %197
  %203 = load i32, i32* @chat, align 4
  %204 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %203
  %205 = load i32, i32* %204, align 4
  %206 = icmp eq i32 %205, 94
  br label %207

207:                                              ; preds = %202, %197, %192, %187
  %208 = phi i1 [ true, %197 ], [ true, %192 ], [ true, %187 ], [ %206, %202 ]
  br i1 %208, label %209, label %214

209:                                              ; preds = %207
  %210 = call i32 @find()
  %211 = icmp eq i32 %210, 0
  br i1 %211, label %212, label %213

212:                                              ; preds = %209
  br label %214

213:                                              ; preds = %209
  br label %187, !llvm.loop !11

214:                                              ; preds = %212, %207
  call void @chapush(i32 47)
  br label %215

215:                                              ; preds = %214, %181
  %216 = load i32, i32* @i, align 4
  %217 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get, i32 0, i32 %216
  %218 = load i32, i32* %217, align 4
  %219 = icmp eq i32 %218, 37
  br i1 %219, label %220, label %249

220:                                              ; preds = %215
  br label %221

221:                                              ; preds = %247, %220
  %222 = load i32, i32* @chat, align 4
  %223 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %222
  %224 = load i32, i32* %223, align 4
  %225 = icmp eq i32 %224, 42
  br i1 %225, label %241, label %226

226:                                              ; preds = %221
  %227 = load i32, i32* @chat, align 4
  %228 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %227
  %229 = load i32, i32* %228, align 4
  %230 = icmp eq i32 %229, 47
  br i1 %230, label %241, label %231

231:                                              ; preds = %226
  %232 = load i32, i32* @chat, align 4
  %233 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %232
  %234 = load i32, i32* %233, align 4
  %235 = icmp eq i32 %234, 37
  br i1 %235, label %241, label %236

236:                                              ; preds = %231
  %237 = load i32, i32* @chat, align 4
  %238 = getelementptr inbounds [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %237
  %239 = load i32, i32* %238, align 4
  %240 = icmp eq i32 %239, 94
  br label %241

241:                                              ; preds = %236, %231, %226, %221
  %242 = phi i1 [ true, %231 ], [ true, %226 ], [ true, %221 ], [ %240, %236 ]
  br i1 %242, label %243, label %248

243:                                              ; preds = %241
  %244 = call i32 @find()
  %245 = icmp eq i32 %244, 0
  br i1 %245, label %246, label %247

246:                                              ; preds = %243
  br label %248

247:                                              ; preds = %243
  br label %221, !llvm.loop !12

248:                                              ; preds = %246, %241
  call void @chapush(i32 37)
  br label %249

249:                                              ; preds = %248, %215
  %250 = load i32, i32* @ii, align 4
  %251 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %250
  store i32 32, i32* %251, align 4
  %252 = load i32, i32* @ii, align 4
  %253 = add nsw i32 %252, 1
  store i32 %253, i32* @ii, align 4
  br label %254

254:                                              ; preds = %249, %18
  %255 = load i32, i32* @i, align 4
  %256 = add nsw i32 %255, 1
  store i32 %256, i32* @i, align 4
  br label %8, !llvm.loop !13

257:                                              ; preds = %8
  br label %258

258:                                              ; preds = %261, %257
  %259 = load i32, i32* @chat, align 4
  %260 = icmp sgt i32 %259, 0
  br i1 %260, label %261, label %271

261:                                              ; preds = %258
  %262 = call i32 @chapop()
  store i32 %262, i32* %3, align 4
  %263 = load i32, i32* @ii, align 4
  %264 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %263
  store i32 32, i32* %264, align 4
  %265 = load i32, i32* %3, align 4
  %266 = load i32, i32* @ii, align 4
  %267 = add nsw i32 %266, 1
  %268 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %267
  store i32 %265, i32* %268, align 4
  %269 = load i32, i32* @ii, align 4
  %270 = add nsw i32 %269, 2
  store i32 %270, i32* @ii, align 4
  br label %258, !llvm.loop !14

271:                                              ; preds = %258
  %272 = load i32, i32* @ii, align 4
  %273 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %272
  store i32 64, i32* %273, align 4
  store i32 1, i32* @i, align 4
  br label %274

274:                                              ; preds = %399, %271
  %275 = load i32, i32* @i, align 4
  %276 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %275
  %277 = load i32, i32* %276, align 4
  %278 = icmp ne i32 %277, 64
  br i1 %278, label %279, label %402

279:                                              ; preds = %274
  %280 = load i32, i32* @i, align 4
  %281 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %280
  %282 = load i32, i32* %281, align 4
  %283 = icmp eq i32 %282, 43
  br i1 %283, label %309, label %284

284:                                              ; preds = %279
  %285 = load i32, i32* @i, align 4
  %286 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %285
  %287 = load i32, i32* %286, align 4
  %288 = icmp eq i32 %287, 45
  br i1 %288, label %309, label %289

289:                                              ; preds = %284
  %290 = load i32, i32* @i, align 4
  %291 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %290
  %292 = load i32, i32* %291, align 4
  %293 = icmp eq i32 %292, 42
  br i1 %293, label %309, label %294

294:                                              ; preds = %289
  %295 = load i32, i32* @i, align 4
  %296 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %295
  %297 = load i32, i32* %296, align 4
  %298 = icmp eq i32 %297, 47
  br i1 %298, label %309, label %299

299:                                              ; preds = %294
  %300 = load i32, i32* @i, align 4
  %301 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %300
  %302 = load i32, i32* %301, align 4
  %303 = icmp eq i32 %302, 37
  br i1 %303, label %309, label %304

304:                                              ; preds = %299
  %305 = load i32, i32* @i, align 4
  %306 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %305
  %307 = load i32, i32* %306, align 4
  %308 = icmp eq i32 %307, 94
  br i1 %308, label %309, label %367

309:                                              ; preds = %304, %299, %294, %289, %284, %279
  %310 = call i32 @intpop()
  store i32 %310, i32* %4, align 4
  %311 = call i32 @intpop()
  store i32 %311, i32* %5, align 4
  %312 = load i32, i32* @i, align 4
  %313 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %312
  %314 = load i32, i32* %313, align 4
  %315 = icmp eq i32 %314, 43
  br i1 %315, label %316, label %320

316:                                              ; preds = %309
  %317 = load i32, i32* %4, align 4
  %318 = load i32, i32* %5, align 4
  %319 = add nsw i32 %317, %318
  store i32 %319, i32* %6, align 4
  br label %320

320:                                              ; preds = %316, %309
  %321 = load i32, i32* @i, align 4
  %322 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %321
  %323 = load i32, i32* %322, align 4
  %324 = icmp eq i32 %323, 45
  br i1 %324, label %325, label %329

325:                                              ; preds = %320
  %326 = load i32, i32* %5, align 4
  %327 = load i32, i32* %4, align 4
  %328 = sub nsw i32 %326, %327
  store i32 %328, i32* %6, align 4
  br label %329

329:                                              ; preds = %325, %320
  %330 = load i32, i32* @i, align 4
  %331 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %330
  %332 = load i32, i32* %331, align 4
  %333 = icmp eq i32 %332, 42
  br i1 %333, label %334, label %338

334:                                              ; preds = %329
  %335 = load i32, i32* %4, align 4
  %336 = load i32, i32* %5, align 4
  %337 = mul nsw i32 %335, %336
  store i32 %337, i32* %6, align 4
  br label %338

338:                                              ; preds = %334, %329
  %339 = load i32, i32* @i, align 4
  %340 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %339
  %341 = load i32, i32* %340, align 4
  %342 = icmp eq i32 %341, 47
  br i1 %342, label %343, label %347

343:                                              ; preds = %338
  %344 = load i32, i32* %5, align 4
  %345 = load i32, i32* %4, align 4
  %346 = sdiv i32 %344, %345
  store i32 %346, i32* %6, align 4
  br label %347

347:                                              ; preds = %343, %338
  %348 = load i32, i32* @i, align 4
  %349 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %348
  %350 = load i32, i32* %349, align 4
  %351 = icmp eq i32 %350, 37
  br i1 %351, label %352, label %356

352:                                              ; preds = %347
  %353 = load i32, i32* %5, align 4
  %354 = load i32, i32* %4, align 4
  %355 = srem i32 %353, %354
  store i32 %355, i32* %6, align 4
  br label %356

356:                                              ; preds = %352, %347
  %357 = load i32, i32* @i, align 4
  %358 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %357
  %359 = load i32, i32* %358, align 4
  %360 = icmp eq i32 %359, 94
  br i1 %360, label %361, label %365

361:                                              ; preds = %356
  %362 = load i32, i32* %5, align 4
  %363 = load i32, i32* %4, align 4
  %364 = call i32 @power(i32 %362, i32 %363)
  store i32 %364, i32* %6, align 4
  br label %365

365:                                              ; preds = %361, %356
  %366 = load i32, i32* %6, align 4
  call void @intpush(i32 %366)
  br label %399

367:                                              ; preds = %304
  %368 = load i32, i32* @i, align 4
  %369 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %368
  %370 = load i32, i32* %369, align 4
  %371 = icmp ne i32 %370, 32
  br i1 %371, label %372, label %398

372:                                              ; preds = %367
  %373 = load i32, i32* @i, align 4
  %374 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %373
  %375 = load i32, i32* %374, align 4
  %376 = sub nsw i32 %375, 48
  call void @intpush(i32 %376)
  store i32 1, i32* @ii, align 4
  br label %377

377:                                              ; preds = %384, %372
  %378 = load i32, i32* @i, align 4
  %379 = load i32, i32* @ii, align 4
  %380 = add nsw i32 %378, %379
  %381 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %380
  %382 = load i32, i32* %381, align 4
  %383 = icmp ne i32 %382, 32
  br i1 %383, label %384, label %393

384:                                              ; preds = %377
  %385 = load i32, i32* @i, align 4
  %386 = load i32, i32* @ii, align 4
  %387 = add nsw i32 %385, %386
  %388 = getelementptr inbounds [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %387
  %389 = load i32, i32* %388, align 4
  %390 = sub nsw i32 %389, 48
  call void @intadd(i32 %390)
  %391 = load i32, i32* @ii, align 4
  %392 = add nsw i32 %391, 1
  store i32 %392, i32* @ii, align 4
  br label %377, !llvm.loop !15

393:                                              ; preds = %377
  %394 = load i32, i32* @i, align 4
  %395 = load i32, i32* @ii, align 4
  %396 = add nsw i32 %394, %395
  %397 = sub nsw i32 %396, 1
  store i32 %397, i32* @i, align 4
  br label %398

398:                                              ; preds = %393, %367
  br label %399

399:                                              ; preds = %398, %365
  %400 = load i32, i32* @i, align 4
  %401 = add nsw i32 %400, 1
  store i32 %401, i32* @i, align 4
  br label %274, !llvm.loop !16

402:                                              ; preds = %274
  %403 = load i32, i32* getelementptr inbounds ([10000 x i32], [10000 x i32]* @ints, i32 0, i32 1), align 4
  %404 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %403)
  ret i32 0
}

declare dso_local i32 @putint(...) #2

attributes #0 = { noinline nounwind optnone readonly willreturn "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { nounwind readonly willreturn }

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
