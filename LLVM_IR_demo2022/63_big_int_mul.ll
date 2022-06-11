; ModuleID = '63_big_int_mul.c'
source_filename = "63_big_int_mul.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@len = dso_local constant i32 20, align 4
@__const.main.mult1 = private unnamed_addr constant [20 x i32] [i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 0], align 4
@__const.main.mult2 = private unnamed_addr constant [20 x i32] [i32 2, i32 3, i32 4, i32 2, i32 5, i32 7, i32 9, i32 9, i32 0, i32 1, i32 9, i32 8, i32 7, i32 6, i32 4, i32 3, i32 2, i32 1, i32 2, i32 2], align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca [20 x i32], align 4
  %8 = alloca [20 x i32], align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i8*, align 4
  %12 = alloca [40 x i32], align 4
  store i32 0, i32* %1, align 4
  %13 = bitcast [20 x i32]* %7 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %13, i8* align 4 bitcast ([20 x i32]* @__const.main.mult1 to i8*), i32 80, i1 false)
  %14 = bitcast [20 x i32]* %8 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i32(i8* align 4 %14, i8* align 4 bitcast ([20 x i32]* @__const.main.mult2 to i8*), i32 80, i1 false)
  store i32 20, i32* %9, align 4
  store i32 20, i32* %10, align 4
  %15 = call i8* @llvm.stacksave()
  store i8* %15, i8** %11, align 4
  %16 = alloca i32, i32 25, align 4
  %17 = alloca i32, i32 25, align 4
  %18 = bitcast [40 x i32]* %12 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %18, i8 0, i32 160, i1 false)
  store i32 0, i32* %2, align 4
  br label %19

19:                                               ; preds = %23, %0
  %20 = load i32, i32* %2, align 4
  %21 = load i32, i32* %9, align 4
  %22 = icmp slt i32 %20, %21
  br i1 %22, label %23, label %31

23:                                               ; preds = %19
  %24 = load i32, i32* %2, align 4
  %25 = getelementptr inbounds [20 x i32], [20 x i32]* %7, i32 0, i32 %24
  %26 = load i32, i32* %25, align 4
  %27 = load i32, i32* %2, align 4
  %28 = getelementptr inbounds i32, i32* %16, i32 %27
  store i32 %26, i32* %28, align 4
  %29 = load i32, i32* %2, align 4
  %30 = add nsw i32 %29, 1
  store i32 %30, i32* %2, align 4
  br label %19, !llvm.loop !4

31:                                               ; preds = %19
  store i32 0, i32* %2, align 4
  br label %32

32:                                               ; preds = %36, %31
  %33 = load i32, i32* %2, align 4
  %34 = load i32, i32* %10, align 4
  %35 = icmp slt i32 %33, %34
  br i1 %35, label %36, label %44

36:                                               ; preds = %32
  %37 = load i32, i32* %2, align 4
  %38 = getelementptr inbounds [20 x i32], [20 x i32]* %8, i32 0, i32 %37
  %39 = load i32, i32* %38, align 4
  %40 = load i32, i32* %2, align 4
  %41 = getelementptr inbounds i32, i32* %17, i32 %40
  store i32 %39, i32* %41, align 4
  %42 = load i32, i32* %2, align 4
  %43 = add nsw i32 %42, 1
  store i32 %43, i32* %2, align 4
  br label %32, !llvm.loop !6

44:                                               ; preds = %32
  %45 = load i32, i32* %9, align 4
  %46 = load i32, i32* %10, align 4
  %47 = add nsw i32 %45, %46
  %48 = sub nsw i32 %47, 1
  store i32 %48, i32* %5, align 4
  store i32 0, i32* %2, align 4
  br label %49

49:                                               ; preds = %53, %44
  %50 = load i32, i32* %2, align 4
  %51 = load i32, i32* %5, align 4
  %52 = icmp sle i32 %50, %51
  br i1 %52, label %53, label %58

53:                                               ; preds = %49
  %54 = load i32, i32* %2, align 4
  %55 = getelementptr inbounds [40 x i32], [40 x i32]* %12, i32 0, i32 %54
  store i32 0, i32* %55, align 4
  %56 = load i32, i32* %2, align 4
  %57 = add nsw i32 %56, 1
  store i32 %57, i32* %2, align 4
  br label %49, !llvm.loop !7

58:                                               ; preds = %49
  store i32 0, i32* %6, align 4
  %59 = load i32, i32* %10, align 4
  %60 = sub nsw i32 %59, 1
  store i32 %60, i32* %2, align 4
  br label %61

61:                                               ; preds = %108, %58
  %62 = load i32, i32* %2, align 4
  %63 = icmp sgt i32 %62, -1
  br i1 %63, label %64, label %115

64:                                               ; preds = %61
  %65 = load i32, i32* %2, align 4
  %66 = getelementptr inbounds i32, i32* %17, i32 %65
  %67 = load i32, i32* %66, align 4
  store i32 %67, i32* %4, align 4
  %68 = load i32, i32* %9, align 4
  %69 = sub nsw i32 %68, 1
  store i32 %69, i32* %3, align 4
  br label %70

70:                                               ; preds = %103, %64
  %71 = load i32, i32* %3, align 4
  %72 = icmp sgt i32 %71, -1
  br i1 %72, label %73, label %108

73:                                               ; preds = %70
  %74 = load i32, i32* %5, align 4
  %75 = getelementptr inbounds [40 x i32], [40 x i32]* %12, i32 0, i32 %74
  %76 = load i32, i32* %75, align 4
  %77 = load i32, i32* %4, align 4
  %78 = load i32, i32* %3, align 4
  %79 = getelementptr inbounds i32, i32* %16, i32 %78
  %80 = load i32, i32* %79, align 4
  %81 = mul nsw i32 %77, %80
  %82 = add nsw i32 %76, %81
  store i32 %82, i32* %6, align 4
  %83 = load i32, i32* %6, align 4
  %84 = icmp sge i32 %83, 10
  br i1 %84, label %85, label %99

85:                                               ; preds = %73
  %86 = load i32, i32* %6, align 4
  %87 = load i32, i32* %5, align 4
  %88 = getelementptr inbounds [40 x i32], [40 x i32]* %12, i32 0, i32 %87
  store i32 %86, i32* %88, align 4
  %89 = load i32, i32* %5, align 4
  %90 = sub nsw i32 %89, 1
  %91 = getelementptr inbounds [40 x i32], [40 x i32]* %12, i32 0, i32 %90
  %92 = load i32, i32* %91, align 4
  %93 = load i32, i32* %6, align 4
  %94 = sdiv i32 %93, 10
  %95 = add nsw i32 %92, %94
  %96 = load i32, i32* %5, align 4
  %97 = sub nsw i32 %96, 1
  %98 = getelementptr inbounds [40 x i32], [40 x i32]* %12, i32 0, i32 %97
  store i32 %95, i32* %98, align 4
  br label %103

99:                                               ; preds = %73
  %100 = load i32, i32* %6, align 4
  %101 = load i32, i32* %5, align 4
  %102 = getelementptr inbounds [40 x i32], [40 x i32]* %12, i32 0, i32 %101
  store i32 %100, i32* %102, align 4
  br label %103

103:                                              ; preds = %99, %85
  %104 = load i32, i32* %3, align 4
  %105 = sub nsw i32 %104, 1
  store i32 %105, i32* %3, align 4
  %106 = load i32, i32* %5, align 4
  %107 = sub nsw i32 %106, 1
  store i32 %107, i32* %5, align 4
  br label %70, !llvm.loop !8

108:                                              ; preds = %70
  %109 = load i32, i32* %5, align 4
  %110 = load i32, i32* %9, align 4
  %111 = add nsw i32 %109, %110
  %112 = sub nsw i32 %111, 1
  store i32 %112, i32* %5, align 4
  %113 = load i32, i32* %2, align 4
  %114 = sub nsw i32 %113, 1
  store i32 %114, i32* %2, align 4
  br label %61, !llvm.loop !9

115:                                              ; preds = %61
  %116 = getelementptr inbounds [40 x i32], [40 x i32]* %12, i32 0, i32 0
  %117 = load i32, i32* %116, align 4
  %118 = icmp ne i32 %117, 0
  br i1 %118, label %119, label %123

119:                                              ; preds = %115
  %120 = getelementptr inbounds [40 x i32], [40 x i32]* %12, i32 0, i32 0
  %121 = load i32, i32* %120, align 4
  %122 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %121)
  br label %123

123:                                              ; preds = %119, %115
  store i32 1, i32* %2, align 4
  br label %124

124:                                              ; preds = %131, %123
  %125 = load i32, i32* %2, align 4
  %126 = load i32, i32* %9, align 4
  %127 = load i32, i32* %10, align 4
  %128 = add nsw i32 %126, %127
  %129 = sub nsw i32 %128, 1
  %130 = icmp sle i32 %125, %129
  br i1 %130, label %131, label %138

131:                                              ; preds = %124
  %132 = load i32, i32* %2, align 4
  %133 = getelementptr inbounds [40 x i32], [40 x i32]* %12, i32 0, i32 %132
  %134 = load i32, i32* %133, align 4
  %135 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %134)
  %136 = load i32, i32* %2, align 4
  %137 = add nsw i32 %136, 1
  store i32 %137, i32* %2, align 4
  br label %124, !llvm.loop !10

138:                                              ; preds = %124
  store i32 0, i32* %1, align 4
  %139 = load i8*, i8** %11, align 4
  call void @llvm.stackrestore(i8* %139)
  %140 = load i32, i32* %1, align 4
  ret i32 %140
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i32(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i32, i1 immarg) #1

; Function Attrs: nofree nosync nounwind willreturn
declare i8* @llvm.stacksave() #2

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i32(i8* nocapture writeonly, i8, i32, i1 immarg) #3

declare dso_local i32 @putint(...) #4

; Function Attrs: nofree nosync nounwind willreturn
declare void @llvm.stackrestore(i8*) #2

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { argmemonly nofree nounwind willreturn }
attributes #2 = { nofree nosync nounwind willreturn }
attributes #3 = { argmemonly nofree nounwind willreturn writeonly }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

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
