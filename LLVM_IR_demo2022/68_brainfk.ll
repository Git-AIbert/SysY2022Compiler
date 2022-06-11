; ModuleID = '68_brainfk.c'
source_filename = "68_brainfk.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@TAPE_LEN = dso_local constant i32 65536, align 4
@BUFFER_LEN = dso_local constant i32 32768, align 4
@ptr = dso_local global i32 0, align 4
@program = dso_local global [32768 x i32] zeroinitializer, align 4
@tape = dso_local global [65536 x i32] zeroinitializer, align 4

; Function Attrs: noinline nounwind optnone
define dso_local void @read_program() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %3 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %3, i32* %2, align 4
  br label %4

4:                                                ; preds = %8, %0
  %5 = load i32, i32* %1, align 4
  %6 = load i32, i32* %2, align 4
  %7 = icmp slt i32 %5, %6
  br i1 %7, label %8, label %14

8:                                                ; preds = %4
  %9 = call i32 bitcast (i32 (...)* @getch to i32 ()*)()
  %10 = load i32, i32* %1, align 4
  %11 = getelementptr inbounds [32768 x i32], [32768 x i32]* @program, i32 0, i32 %10
  store i32 %9, i32* %11, align 4
  %12 = load i32, i32* %1, align 4
  %13 = add nsw i32 %12, 1
  store i32 %13, i32* %1, align 4
  br label %4, !llvm.loop !4

14:                                               ; preds = %4
  %15 = load i32, i32* %1, align 4
  %16 = getelementptr inbounds [32768 x i32], [32768 x i32]* @program, i32 0, i32 %15
  store i32 0, i32* %16, align 4
  ret void
}

declare dso_local i32 @getint(...) #1

declare dso_local i32 @getch(...) #1

; Function Attrs: noinline nounwind optnone
define dso_local void @interpret(i32* %0) #0 {
  %2 = alloca i32*, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32* %0, i32** %2, align 4
  store i32 0, i32* %5, align 4
  br label %6

6:                                                ; preds = %102, %1
  %7 = load i32*, i32** %2, align 4
  %8 = load i32, i32* %5, align 4
  %9 = getelementptr inbounds i32, i32* %7, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %12, label %105

12:                                               ; preds = %6
  %13 = load i32*, i32** %2, align 4
  %14 = load i32, i32* %5, align 4
  %15 = getelementptr inbounds i32, i32* %13, i32 %14
  %16 = load i32, i32* %15, align 4
  store i32 %16, i32* %3, align 4
  %17 = load i32, i32* %3, align 4
  %18 = icmp eq i32 %17, 62
  br i1 %18, label %19, label %22

19:                                               ; preds = %12
  %20 = load i32, i32* @ptr, align 4
  %21 = add nsw i32 %20, 1
  store i32 %21, i32* @ptr, align 4
  br label %102

22:                                               ; preds = %12
  %23 = load i32, i32* %3, align 4
  %24 = icmp eq i32 %23, 60
  br i1 %24, label %25, label %28

25:                                               ; preds = %22
  %26 = load i32, i32* @ptr, align 4
  %27 = sub nsw i32 %26, 1
  store i32 %27, i32* @ptr, align 4
  br label %101

28:                                               ; preds = %22
  %29 = load i32, i32* %3, align 4
  %30 = icmp eq i32 %29, 43
  br i1 %30, label %31, label %38

31:                                               ; preds = %28
  %32 = load i32, i32* @ptr, align 4
  %33 = getelementptr inbounds [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = add nsw i32 %34, 1
  %36 = load i32, i32* @ptr, align 4
  %37 = getelementptr inbounds [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %36
  store i32 %35, i32* %37, align 4
  br label %100

38:                                               ; preds = %28
  %39 = load i32, i32* %3, align 4
  %40 = icmp eq i32 %39, 45
  br i1 %40, label %41, label %48

41:                                               ; preds = %38
  %42 = load i32, i32* @ptr, align 4
  %43 = getelementptr inbounds [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %42
  %44 = load i32, i32* %43, align 4
  %45 = sub nsw i32 %44, 1
  %46 = load i32, i32* @ptr, align 4
  %47 = getelementptr inbounds [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %46
  store i32 %45, i32* %47, align 4
  br label %99

48:                                               ; preds = %38
  %49 = load i32, i32* %3, align 4
  %50 = icmp eq i32 %49, 46
  br i1 %50, label %51, label %56

51:                                               ; preds = %48
  %52 = load i32, i32* @ptr, align 4
  %53 = getelementptr inbounds [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %52
  %54 = load i32, i32* %53, align 4
  %55 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %54)
  br label %98

56:                                               ; preds = %48
  %57 = load i32, i32* %3, align 4
  %58 = icmp eq i32 %57, 44
  br i1 %58, label %59, label %63

59:                                               ; preds = %56
  %60 = call i32 bitcast (i32 (...)* @getch to i32 ()*)()
  %61 = load i32, i32* @ptr, align 4
  %62 = getelementptr inbounds [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %61
  store i32 %60, i32* %62, align 4
  br label %97

63:                                               ; preds = %56
  %64 = load i32, i32* %3, align 4
  %65 = icmp eq i32 %64, 93
  br i1 %65, label %66, label %96

66:                                               ; preds = %63
  %67 = load i32, i32* @ptr, align 4
  %68 = getelementptr inbounds [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %67
  %69 = load i32, i32* %68, align 4
  %70 = icmp ne i32 %69, 0
  br i1 %70, label %71, label %96

71:                                               ; preds = %66
  store i32 1, i32* %4, align 4
  br label %72

72:                                               ; preds = %94, %71
  %73 = load i32, i32* %4, align 4
  %74 = icmp sgt i32 %73, 0
  br i1 %74, label %75, label %95

75:                                               ; preds = %72
  %76 = load i32, i32* %5, align 4
  %77 = sub nsw i32 %76, 1
  store i32 %77, i32* %5, align 4
  %78 = load i32*, i32** %2, align 4
  %79 = load i32, i32* %5, align 4
  %80 = getelementptr inbounds i32, i32* %78, i32 %79
  %81 = load i32, i32* %80, align 4
  store i32 %81, i32* %3, align 4
  %82 = load i32, i32* %3, align 4
  %83 = icmp eq i32 %82, 91
  br i1 %83, label %84, label %87

84:                                               ; preds = %75
  %85 = load i32, i32* %4, align 4
  %86 = sub nsw i32 %85, 1
  store i32 %86, i32* %4, align 4
  br label %94

87:                                               ; preds = %75
  %88 = load i32, i32* %3, align 4
  %89 = icmp eq i32 %88, 93
  br i1 %89, label %90, label %93

90:                                               ; preds = %87
  %91 = load i32, i32* %4, align 4
  %92 = add nsw i32 %91, 1
  store i32 %92, i32* %4, align 4
  br label %93

93:                                               ; preds = %90, %87
  br label %94

94:                                               ; preds = %93, %84
  br label %72, !llvm.loop !6

95:                                               ; preds = %72
  br label %96

96:                                               ; preds = %95, %66, %63
  br label %97

97:                                               ; preds = %96, %59
  br label %98

98:                                               ; preds = %97, %51
  br label %99

99:                                               ; preds = %98, %41
  br label %100

100:                                              ; preds = %99, %31
  br label %101

101:                                              ; preds = %100, %25
  br label %102

102:                                              ; preds = %101, %19
  %103 = load i32, i32* %5, align 4
  %104 = add nsw i32 %103, 1
  store i32 %104, i32* %5, align 4
  br label %6, !llvm.loop !7

105:                                              ; preds = %6
  ret void
}

declare dso_local i32 @putch(...) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  call void @read_program()
  call void @interpret(i32* getelementptr inbounds ([32768 x i32], [32768 x i32]* @program, i32 0, i32 0))
  ret i32 0
}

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
