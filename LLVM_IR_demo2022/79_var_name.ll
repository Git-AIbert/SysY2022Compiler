; ModuleID = '79_var_name.c'
source_filename = "79_var_name.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca [20 x i32], align 4
  %5 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  store i32 2, i32* %2, align 4
  store i32 20, i32* %3, align 4
  %6 = bitcast [20 x i32]* %4 to i8*
  call void @llvm.memset.p0i8.i32(i8* align 4 %6, i8 0, i32 80, i1 false)
  %7 = bitcast i8* %6 to <{ i32, i32, [18 x i32] }>*
  %8 = getelementptr inbounds <{ i32, i32, [18 x i32] }>, <{ i32, i32, [18 x i32] }>* %7, i32 0, i32 0
  store i32 1, i32* %8, align 4
  %9 = getelementptr inbounds <{ i32, i32, [18 x i32] }>, <{ i32, i32, [18 x i32] }>* %7, i32 0, i32 1
  store i32 2, i32* %9, align 4
  store i32 0, i32* %5, align 4
  br label %10

10:                                               ; preds = %13, %0
  %11 = load i32, i32* %2, align 4
  %12 = icmp slt i32 %11, 20
  br i1 %12, label %13, label %41

13:                                               ; preds = %10
  %14 = load i32, i32* %2, align 4
  %15 = getelementptr inbounds [20 x i32], [20 x i32]* %4, i32 0, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = load i32, i32* %2, align 4
  %18 = sub nsw i32 %17, 1
  %19 = getelementptr inbounds [20 x i32], [20 x i32]* %4, i32 0, i32 %18
  %20 = load i32, i32* %19, align 4
  %21 = add nsw i32 %16, %20
  %22 = load i32, i32* %2, align 4
  %23 = sub nsw i32 %22, 2
  %24 = getelementptr inbounds [20 x i32], [20 x i32]* %4, i32 0, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = add nsw i32 %21, %25
  %27 = load i32, i32* %2, align 4
  %28 = getelementptr inbounds [20 x i32], [20 x i32]* %4, i32 0, i32 %27
  store i32 %26, i32* %28, align 4
  %29 = load i32, i32* %5, align 4
  %30 = load i32, i32* %2, align 4
  %31 = getelementptr inbounds [20 x i32], [20 x i32]* %4, i32 0, i32 %30
  %32 = load i32, i32* %31, align 4
  %33 = add nsw i32 %29, %32
  store i32 %33, i32* %5, align 4
  %34 = load i32, i32* %2, align 4
  %35 = getelementptr inbounds [20 x i32], [20 x i32]* %4, i32 0, i32 %34
  %36 = load i32, i32* %35, align 4
  %37 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %36)
  %38 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %39 = load i32, i32* %2, align 4
  %40 = add nsw i32 %39, 1
  store i32 %40, i32* %2, align 4
  br label %10, !llvm.loop !4

41:                                               ; preds = %10
  %42 = load i32, i32* %5, align 4
  ret i32 %42
}

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i32(i8* nocapture writeonly, i8, i32, i1 immarg) #1

declare dso_local i32 @putint(...) #2

declare dso_local i32 @putch(...) #2

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { argmemonly nofree nounwind willreturn writeonly }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="arm1176jzf-s" "target-features"="+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"min_enum_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{!"Homebrew clang version 13.0.1"}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.mustprogress"}
