; ModuleID = '91_many_locals2.c'
source_filename = "91_many_locals2.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@n = dso_local global i32 0, align 4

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
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %35 = call i32 bitcast (i32 (...)* @getint to i32 ()*)()
  store i32 %35, i32* %32, align 4
  br label %36

36:                                               ; preds = %39, %0
  %37 = load i32, i32* %32, align 4
  %38 = icmp eq i32 %37, 5
  br i1 %38, label %39, label %42

39:                                               ; preds = %36
  %40 = load i32, i32* %32, align 4
  %41 = add nsw i32 %40, 1
  store i32 %41, i32* %32, align 4
  br label %36, !llvm.loop !4

42:                                               ; preds = %36
  store i32 0, i32* %2, align 4
  %43 = load i32, i32* %2, align 4
  %44 = add nsw i32 %43, 1
  store i32 %44, i32* %3, align 4
  %45 = load i32, i32* %3, align 4
  %46 = add nsw i32 %45, 1
  store i32 %46, i32* %4, align 4
  %47 = load i32, i32* %4, align 4
  %48 = add nsw i32 %47, 1
  store i32 %48, i32* %5, align 4
  %49 = load i32, i32* %5, align 4
  %50 = add nsw i32 %49, 1
  store i32 %50, i32* %6, align 4
  %51 = load i32, i32* %6, align 4
  %52 = add nsw i32 %51, 1
  store i32 %52, i32* %7, align 4
  %53 = load i32, i32* %7, align 4
  %54 = add nsw i32 %53, 1
  store i32 %54, i32* %8, align 4
  %55 = load i32, i32* %8, align 4
  %56 = add nsw i32 %55, 1
  store i32 %56, i32* %9, align 4
  %57 = load i32, i32* %9, align 4
  %58 = add nsw i32 %57, 1
  store i32 %58, i32* %10, align 4
  %59 = load i32, i32* %10, align 4
  %60 = add nsw i32 %59, 1
  store i32 %60, i32* %11, align 4
  %61 = load i32, i32* %11, align 4
  %62 = add nsw i32 %61, 1
  store i32 %62, i32* %12, align 4
  %63 = load i32, i32* %12, align 4
  %64 = add nsw i32 %63, 1
  store i32 %64, i32* %13, align 4
  %65 = load i32, i32* %13, align 4
  %66 = add nsw i32 %65, 1
  store i32 %66, i32* %14, align 4
  %67 = load i32, i32* %14, align 4
  %68 = add nsw i32 %67, 1
  store i32 %68, i32* %15, align 4
  %69 = load i32, i32* %15, align 4
  %70 = add nsw i32 %69, 1
  store i32 %70, i32* %16, align 4
  %71 = load i32, i32* %16, align 4
  %72 = add nsw i32 %71, 1
  store i32 %72, i32* %17, align 4
  %73 = load i32, i32* %17, align 4
  %74 = add nsw i32 %73, 1
  store i32 %74, i32* %18, align 4
  %75 = load i32, i32* %18, align 4
  %76 = add nsw i32 %75, 1
  store i32 %76, i32* %19, align 4
  %77 = load i32, i32* %19, align 4
  %78 = add nsw i32 %77, 1
  store i32 %78, i32* %20, align 4
  %79 = load i32, i32* %20, align 4
  %80 = add nsw i32 %79, 1
  store i32 %80, i32* %21, align 4
  %81 = load i32, i32* %21, align 4
  %82 = add nsw i32 %81, 1
  store i32 %82, i32* %22, align 4
  %83 = load i32, i32* %22, align 4
  %84 = add nsw i32 %83, 1
  store i32 %84, i32* %23, align 4
  %85 = load i32, i32* %23, align 4
  %86 = add nsw i32 %85, 1
  store i32 %86, i32* %24, align 4
  %87 = load i32, i32* %24, align 4
  %88 = add nsw i32 %87, 1
  store i32 %88, i32* %25, align 4
  %89 = load i32, i32* %25, align 4
  %90 = add nsw i32 %89, 1
  store i32 %90, i32* %26, align 4
  %91 = load i32, i32* %26, align 4
  %92 = add nsw i32 %91, 1
  store i32 %92, i32* %27, align 4
  %93 = load i32, i32* %27, align 4
  %94 = add nsw i32 %93, 1
  store i32 %94, i32* %28, align 4
  %95 = load i32, i32* %28, align 4
  %96 = add nsw i32 %95, 1
  store i32 %96, i32* %29, align 4
  %97 = load i32, i32* %29, align 4
  %98 = add nsw i32 %97, 1
  store i32 %98, i32* %30, align 4
  %99 = load i32, i32* %30, align 4
  %100 = add nsw i32 %99, 1
  store i32 %100, i32* %31, align 4
  %101 = load i32, i32* %2, align 4
  %102 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %101)
  %103 = load i32, i32* %3, align 4
  %104 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %103)
  %105 = load i32, i32* %4, align 4
  %106 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %105)
  %107 = load i32, i32* %5, align 4
  %108 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %107)
  %109 = load i32, i32* %6, align 4
  %110 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %109)
  %111 = load i32, i32* %7, align 4
  %112 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %111)
  %113 = load i32, i32* %8, align 4
  %114 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %113)
  %115 = load i32, i32* %9, align 4
  %116 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %115)
  %117 = load i32, i32* %10, align 4
  %118 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %117)
  %119 = load i32, i32* %11, align 4
  %120 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %119)
  %121 = load i32, i32* %12, align 4
  %122 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %121)
  %123 = load i32, i32* %13, align 4
  %124 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %123)
  %125 = load i32, i32* %14, align 4
  %126 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %125)
  %127 = load i32, i32* %15, align 4
  %128 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %127)
  %129 = load i32, i32* %16, align 4
  %130 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %129)
  %131 = load i32, i32* %17, align 4
  %132 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %131)
  %133 = load i32, i32* %18, align 4
  %134 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %133)
  %135 = load i32, i32* %19, align 4
  %136 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %135)
  %137 = load i32, i32* %20, align 4
  %138 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %137)
  %139 = load i32, i32* %21, align 4
  %140 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %139)
  %141 = load i32, i32* %22, align 4
  %142 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %141)
  %143 = load i32, i32* %23, align 4
  %144 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %143)
  %145 = load i32, i32* %24, align 4
  %146 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %145)
  %147 = load i32, i32* %25, align 4
  %148 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %147)
  %149 = load i32, i32* %26, align 4
  %150 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %149)
  %151 = load i32, i32* %27, align 4
  %152 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %151)
  %153 = load i32, i32* %28, align 4
  %154 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %153)
  %155 = load i32, i32* %29, align 4
  %156 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %155)
  %157 = load i32, i32* %30, align 4
  %158 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %157)
  %159 = load i32, i32* %31, align 4
  %160 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %159)
  store i32 10, i32* %34, align 4
  %161 = load i32, i32* %34, align 4
  %162 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %161)
  %163 = load i32, i32* %32, align 4
  %164 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %163)
  %165 = load i32, i32* %34, align 4
  %166 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %165)
  %167 = load i32, i32* %27, align 4
  ret i32 %167
}

declare dso_local i32 @getint(...) #1

declare dso_local i32 @putint(...) #1

declare dso_local i32 @putch(...) #1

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
