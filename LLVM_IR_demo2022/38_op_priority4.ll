; ModuleID = '38_op_priority4.c'
source_filename = "38_op_priority4.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@a = dso_local global i32 0, align 4
@b = dso_local global i32 0, align 4
@c = dso_local global i32 0, align 4
@d = dso_local global i32 0, align 4
@e = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %3 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %3, i32* @a, align 4
  %4 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %4, i32* @b, align 4
  %5 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %5, i32* @c, align 4
  %6 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %6, i32* @d, align 4
  %7 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %7, i32* @e, align 4
  store i32 0, i32* %2, align 4
  %8 = load i32, i32* @a, align 4
  %9 = load i32, i32* @b, align 4
  %10 = load i32, i32* @c, align 4
  %11 = mul nsw i32 %9, %10
  %12 = sub nsw i32 %8, %11
  %13 = load i32, i32* @d, align 4
  %14 = load i32, i32* @a, align 4
  %15 = load i32, i32* @c, align 4
  %16 = sdiv i32 %14, %15
  %17 = sub nsw i32 %13, %16
  %18 = icmp ne i32 %12, %17
  br i1 %18, label %39, label %19

19:                                               ; preds = %0
  %20 = load i32, i32* @a, align 4
  %21 = load i32, i32* @b, align 4
  %22 = mul nsw i32 %20, %21
  %23 = load i32, i32* @c, align 4
  %24 = sdiv i32 %22, %23
  %25 = load i32, i32* @e, align 4
  %26 = load i32, i32* @d, align 4
  %27 = add nsw i32 %25, %26
  %28 = icmp eq i32 %24, %27
  br i1 %28, label %39, label %29

29:                                               ; preds = %19
  %30 = load i32, i32* @a, align 4
  %31 = load i32, i32* @b, align 4
  %32 = add nsw i32 %30, %31
  %33 = load i32, i32* @c, align 4
  %34 = add nsw i32 %32, %33
  %35 = load i32, i32* @d, align 4
  %36 = load i32, i32* @e, align 4
  %37 = add nsw i32 %35, %36
  %38 = icmp eq i32 %34, %37
  br i1 %38, label %39, label %40

39:                                               ; preds = %29, %19, %0
  store i32 1, i32* %2, align 4
  br label %40

40:                                               ; preds = %39, %29
  %41 = load i32, i32* %2, align 4
  ret i32 %41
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
