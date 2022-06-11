; ModuleID = '54_hidden_var.c'
source_filename = "54_hidden_var.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@b = dso_local global i32 5, align 4
@c = dso_local global [4 x i32] [i32 6, i32 7, i32 8, i32 9], align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca [2 x [8 x i32]], align 4
  %6 = alloca i32, align 4
  %7 = alloca [7 x [1 x [5 x i32]]], align 4
  store i32 0, i32* %1, align 4
  store i32 1, i32* %2, align 4
  store i32 2, i32* %3, align 4
  store i32 3, i32* %3, align 4
  %8 = load i32, i32* %3, align 4
  %9 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %8)
  %10 = load i32, i32* %3, align 4
  %11 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %10)
  %12 = load i32, i32* %2, align 4
  %13 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %12)
  %14 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  br label %15

15:                                               ; preds = %24, %0
  %16 = load i32, i32* %2, align 4
  %17 = icmp slt i32 %16, 5
  br i1 %17, label %18, label %25

18:                                               ; preds = %15
  store i32 0, i32* %4, align 4
  %19 = load i32, i32* %4, align 4
  %20 = add nsw i32 %19, 1
  store i32 %20, i32* %4, align 4
  %21 = load i32, i32* %4, align 4
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %18
  br label %25

24:                                               ; preds = %18
  br label %15, !llvm.loop !4

25:                                               ; preds = %23, %15
  %26 = load i32, i32* %2, align 4
  %27 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %26)
  %28 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  store i32 1, i32* getelementptr inbounds ([4 x i32], [4 x i32]* @c, i32 0, i32 2), align 4
  %29 = bitcast [2 x [8 x i32]]* %5 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %29, i8 0, i32 64, i1 false)
  %30 = bitcast i8* %29 to [2 x [8 x i32]]*
  %31 = getelementptr inbounds [2 x [8 x i32]], [2 x [8 x i32]]* %30, i32 0, i32 0
  %32 = getelementptr inbounds [8 x i32], [8 x i32]* %31, i32 0, i32 1
  store i32 9, i32* %32, align 4
  %33 = getelementptr inbounds [2 x [8 x i32]], [2 x [8 x i32]]* %30, i32 0, i32 1
  %34 = getelementptr inbounds [8 x i32], [8 x i32]* %33, i32 0, i32 0
  store i32 8, i32* %34, align 4
  %35 = getelementptr inbounds [8 x i32], [8 x i32]* %33, i32 0, i32 1
  store i32 3, i32* %35, align 4
  store i32 2, i32* %6, align 4
  %36 = load i32, i32* getelementptr inbounds ([4 x i32], [4 x i32]* @c, i32 0, i32 2), align 4
  %37 = icmp ne i32 %36, 0
  br i1 %37, label %38, label %64

38:                                               ; preds = %25
  %39 = bitcast [7 x [1 x [5 x i32]]]* %7 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %39, i8 0, i32 140, i1 false)
  %40 = bitcast i8* %39 to [7 x [1 x [5 x i32]]]*
  %41 = getelementptr inbounds [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %40, i32 0, i32 2
  %42 = getelementptr inbounds [1 x [5 x i32]], [1 x [5 x i32]]* %41, i32 0, i32 0
  %43 = getelementptr inbounds [5 x i32], [5 x i32]* %42, i32 0, i32 0
  store i32 2, i32* %43, align 4
  %44 = getelementptr inbounds [5 x i32], [5 x i32]* %42, i32 0, i32 1
  store i32 1, i32* %44, align 4
  %45 = getelementptr inbounds [5 x i32], [5 x i32]* %42, i32 0, i32 2
  store i32 8, i32* %45, align 4
  %46 = load i32, i32* %6, align 4
  %47 = getelementptr inbounds [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %7, i32 0, i32 %46
  %48 = getelementptr inbounds [1 x [5 x i32]], [1 x [5 x i32]]* %47, i32 0, i32 0
  %49 = getelementptr inbounds [5 x i32], [5 x i32]* %48, i32 0, i32 0
  %50 = load i32, i32* %49, align 4
  %51 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %50)
  %52 = load i32, i32* %6, align 4
  %53 = getelementptr inbounds [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %7, i32 0, i32 %52
  %54 = getelementptr inbounds [1 x [5 x i32]], [1 x [5 x i32]]* %53, i32 0, i32 0
  %55 = getelementptr inbounds [5 x i32], [5 x i32]* %54, i32 0, i32 1
  %56 = load i32, i32* %55, align 4
  %57 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %56)
  %58 = load i32, i32* %6, align 4
  %59 = getelementptr inbounds [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %7, i32 0, i32 %58
  %60 = getelementptr inbounds [1 x [5 x i32]], [1 x [5 x i32]]* %59, i32 0, i32 0
  %61 = getelementptr inbounds [5 x i32], [5 x i32]* %60, i32 0, i32 2
  %62 = load i32, i32* %61, align 4
  %63 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %62)
  br label %64

64:                                               ; preds = %38, %25
  %65 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %66 = load i32, i32* @b, align 4
  %67 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %66)
  %68 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %69 = load i32, i32* getelementptr inbounds ([4 x i32], [4 x i32]* @c, i32 0, i32 0), align 4
  %70 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %69)
  %71 = load i32, i32* getelementptr inbounds ([4 x i32], [4 x i32]* @c, i32 0, i32 1), align 4
  %72 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %71)
  %73 = load i32, i32* getelementptr inbounds ([4 x i32], [4 x i32]* @c, i32 0, i32 2), align 4
  %74 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %73)
  %75 = load i32, i32* getelementptr inbounds ([4 x i32], [4 x i32]* @c, i32 0, i32 3), align 4
  %76 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %75)
  %77 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  ret i32 0
}

declare dso_local i32 @putint(...) #1

declare dso_local i32 @putch(...) #1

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
