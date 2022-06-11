; ModuleID = '83_long_array.c'
source_filename = "83_long_array.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@N = dso_local constant i32 10000, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @long_array(i32 %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i8*, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  %8 = call i8* @llvm.stacksave()
  store i8* %8, i8** %3, align 4
  %9 = alloca i32, i32 10000, align 4
  %10 = alloca i32, i32 10000, align 4
  %11 = alloca i32, i32 10000, align 4
  store i32 0, i32* %4, align 4
  br label %12

12:                                               ; preds = %15, %1
  %13 = load i32, i32* %4, align 4
  %14 = icmp slt i32 %13, 10000
  br i1 %14, label %15, label %24

15:                                               ; preds = %12
  %16 = load i32, i32* %4, align 4
  %17 = load i32, i32* %4, align 4
  %18 = mul nsw i32 %16, %17
  %19 = srem i32 %18, 10
  %20 = load i32, i32* %4, align 4
  %21 = getelementptr inbounds i32, i32* %9, i32 %20
  store i32 %19, i32* %21, align 4
  %22 = load i32, i32* %4, align 4
  %23 = add nsw i32 %22, 1
  store i32 %23, i32* %4, align 4
  br label %12, !llvm.loop !4

24:                                               ; preds = %12
  store i32 0, i32* %4, align 4
  br label %25

25:                                               ; preds = %28, %24
  %26 = load i32, i32* %4, align 4
  %27 = icmp slt i32 %26, 10000
  br i1 %27, label %28, label %41

28:                                               ; preds = %25
  %29 = load i32, i32* %4, align 4
  %30 = getelementptr inbounds i32, i32* %9, i32 %29
  %31 = load i32, i32* %30, align 4
  %32 = load i32, i32* %4, align 4
  %33 = getelementptr inbounds i32, i32* %9, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = mul nsw i32 %31, %34
  %36 = srem i32 %35, 10
  %37 = load i32, i32* %4, align 4
  %38 = getelementptr inbounds i32, i32* %10, i32 %37
  store i32 %36, i32* %38, align 4
  %39 = load i32, i32* %4, align 4
  %40 = add nsw i32 %39, 1
  store i32 %40, i32* %4, align 4
  br label %25, !llvm.loop !6

41:                                               ; preds = %25
  store i32 0, i32* %4, align 4
  br label %42

42:                                               ; preds = %45, %41
  %43 = load i32, i32* %4, align 4
  %44 = icmp slt i32 %43, 10000
  br i1 %44, label %45, label %62

45:                                               ; preds = %42
  %46 = load i32, i32* %4, align 4
  %47 = getelementptr inbounds i32, i32* %10, i32 %46
  %48 = load i32, i32* %47, align 4
  %49 = load i32, i32* %4, align 4
  %50 = getelementptr inbounds i32, i32* %10, i32 %49
  %51 = load i32, i32* %50, align 4
  %52 = mul nsw i32 %48, %51
  %53 = srem i32 %52, 100
  %54 = load i32, i32* %4, align 4
  %55 = getelementptr inbounds i32, i32* %9, i32 %54
  %56 = load i32, i32* %55, align 4
  %57 = add nsw i32 %53, %56
  %58 = load i32, i32* %4, align 4
  %59 = getelementptr inbounds i32, i32* %11, i32 %58
  store i32 %57, i32* %59, align 4
  %60 = load i32, i32* %4, align 4
  %61 = add nsw i32 %60, 1
  store i32 %61, i32* %4, align 4
  br label %42, !llvm.loop !7

62:                                               ; preds = %42
  store i32 0, i32* %5, align 4
  store i32 0, i32* %4, align 4
  br label %63

63:                                               ; preds = %150, %62
  %64 = load i32, i32* %4, align 4
  %65 = icmp slt i32 %64, 10000
  br i1 %65, label %66, label %153

66:                                               ; preds = %63
  %67 = load i32, i32* %4, align 4
  %68 = icmp slt i32 %67, 10
  br i1 %68, label %69, label %78

69:                                               ; preds = %66
  %70 = load i32, i32* %5, align 4
  %71 = load i32, i32* %4, align 4
  %72 = getelementptr inbounds i32, i32* %11, i32 %71
  %73 = load i32, i32* %72, align 4
  %74 = add nsw i32 %70, %73
  %75 = srem i32 %74, 1333
  store i32 %75, i32* %5, align 4
  %76 = load i32, i32* %5, align 4
  %77 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %76)
  br label %150

78:                                               ; preds = %66
  %79 = load i32, i32* %4, align 4
  %80 = icmp slt i32 %79, 20
  br i1 %80, label %81, label %100

81:                                               ; preds = %78
  store i32 5000, i32* %6, align 4
  br label %82

82:                                               ; preds = %85, %81
  %83 = load i32, i32* %6, align 4
  %84 = icmp slt i32 %83, 10000
  br i1 %84, label %85, label %97

85:                                               ; preds = %82
  %86 = load i32, i32* %5, align 4
  %87 = load i32, i32* %4, align 4
  %88 = getelementptr inbounds i32, i32* %11, i32 %87
  %89 = load i32, i32* %88, align 4
  %90 = add nsw i32 %86, %89
  %91 = load i32, i32* %6, align 4
  %92 = getelementptr inbounds i32, i32* %9, i32 %91
  %93 = load i32, i32* %92, align 4
  %94 = sub nsw i32 %90, %93
  store i32 %94, i32* %5, align 4
  %95 = load i32, i32* %6, align 4
  %96 = add nsw i32 %95, 1
  store i32 %96, i32* %6, align 4
  br label %82, !llvm.loop !8

97:                                               ; preds = %82
  %98 = load i32, i32* %5, align 4
  %99 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %98)
  br label %149

100:                                              ; preds = %78
  %101 = load i32, i32* %4, align 4
  %102 = icmp slt i32 %101, 30
  br i1 %102, label %103, label %139

103:                                              ; preds = %100
  store i32 5000, i32* %7, align 4
  br label %104

104:                                              ; preds = %135, %103
  %105 = load i32, i32* %7, align 4
  %106 = icmp slt i32 %105, 10000
  br i1 %106, label %107, label %136

107:                                              ; preds = %104
  %108 = load i32, i32* %7, align 4
  %109 = icmp sgt i32 %108, 2233
  br i1 %109, label %110, label %122

110:                                              ; preds = %107
  %111 = load i32, i32* %5, align 4
  %112 = load i32, i32* %4, align 4
  %113 = getelementptr inbounds i32, i32* %10, i32 %112
  %114 = load i32, i32* %113, align 4
  %115 = add nsw i32 %111, %114
  %116 = load i32, i32* %7, align 4
  %117 = getelementptr inbounds i32, i32* %9, i32 %116
  %118 = load i32, i32* %117, align 4
  %119 = sub nsw i32 %115, %118
  store i32 %119, i32* %5, align 4
  %120 = load i32, i32* %7, align 4
  %121 = add nsw i32 %120, 1
  store i32 %121, i32* %7, align 4
  br label %135

122:                                              ; preds = %107
  %123 = load i32, i32* %5, align 4
  %124 = load i32, i32* %4, align 4
  %125 = getelementptr inbounds i32, i32* %9, i32 %124
  %126 = load i32, i32* %125, align 4
  %127 = add nsw i32 %123, %126
  %128 = load i32, i32* %7, align 4
  %129 = getelementptr inbounds i32, i32* %11, i32 %128
  %130 = load i32, i32* %129, align 4
  %131 = add nsw i32 %127, %130
  %132 = srem i32 %131, 13333
  store i32 %132, i32* %5, align 4
  %133 = load i32, i32* %7, align 4
  %134 = add nsw i32 %133, 2
  store i32 %134, i32* %7, align 4
  br label %135

135:                                              ; preds = %122, %110
  br label %104, !llvm.loop !9

136:                                              ; preds = %104
  %137 = load i32, i32* %5, align 4
  %138 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %137)
  br label %148

139:                                              ; preds = %100
  %140 = load i32, i32* %5, align 4
  %141 = load i32, i32* %4, align 4
  %142 = getelementptr inbounds i32, i32* %11, i32 %141
  %143 = load i32, i32* %142, align 4
  %144 = load i32, i32* %2, align 4
  %145 = mul nsw i32 %143, %144
  %146 = add nsw i32 %140, %145
  %147 = srem i32 %146, 99988
  store i32 %147, i32* %5, align 4
  br label %148

148:                                              ; preds = %139, %136
  br label %149

149:                                              ; preds = %148, %97
  br label %150

150:                                              ; preds = %149, %69
  %151 = load i32, i32* %4, align 4
  %152 = add nsw i32 %151, 1
  store i32 %152, i32* %4, align 4
  br label %63, !llvm.loop !10

153:                                              ; preds = %63
  %154 = load i32, i32* %5, align 4
  %155 = load i8*, i8** %3, align 4
  call void @llvm.stackrestore(i8* %155)
  ret i32 %154
}

; Function Attrs: nofree nosync nounwind willreturn
declare i8* @llvm.stacksave() #1

declare dso_local i32 @putint(...) #2

; Function Attrs: nofree nosync nounwind willreturn
declare void @llvm.stackrestore(i8*) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %2 = call i32 @long_array(i32 9)
  ret i32 %2
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nofree nosync nounwind willreturn }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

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
