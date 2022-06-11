; ModuleID = '98_matrix_mul.c'
source_filename = "98_matrix_mul.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@N = dso_local global i32 0, align 4
@M = dso_local global i32 0, align 4
@L = dso_local global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @mul(float* %0, float* %1, float* %2, float* %3, float* %4, float* %5, float* %6, float* %7, float* %8) #0 {
  %10 = alloca float*, align 4
  %11 = alloca float*, align 4
  %12 = alloca float*, align 4
  %13 = alloca float*, align 4
  %14 = alloca float*, align 4
  %15 = alloca float*, align 4
  %16 = alloca float*, align 4
  %17 = alloca float*, align 4
  %18 = alloca float*, align 4
  %19 = alloca i32, align 4
  store float* %0, float** %10, align 4
  store float* %1, float** %11, align 4
  store float* %2, float** %12, align 4
  store float* %3, float** %13, align 4
  store float* %4, float** %14, align 4
  store float* %5, float** %15, align 4
  store float* %6, float** %16, align 4
  store float* %7, float** %17, align 4
  store float* %8, float** %18, align 4
  store i32 0, i32* %19, align 4
  %20 = load float*, float** %10, align 4
  %21 = getelementptr inbounds float, float* %20, i32 0
  %22 = load float, float* %21, align 4
  %23 = load float*, float** %13, align 4
  %24 = getelementptr inbounds float, float* %23, i32 0
  %25 = load float, float* %24, align 4
  %26 = fmul float %22, %25
  %27 = load float*, float** %10, align 4
  %28 = getelementptr inbounds float, float* %27, i32 1
  %29 = load float, float* %28, align 4
  %30 = load float*, float** %14, align 4
  %31 = getelementptr inbounds float, float* %30, i32 0
  %32 = load float, float* %31, align 4
  %33 = fmul float %29, %32
  %34 = fadd float %26, %33
  %35 = load float*, float** %10, align 4
  %36 = getelementptr inbounds float, float* %35, i32 2
  %37 = load float, float* %36, align 4
  %38 = load float*, float** %15, align 4
  %39 = getelementptr inbounds float, float* %38, i32 0
  %40 = load float, float* %39, align 4
  %41 = fmul float %37, %40
  %42 = fadd float %34, %41
  %43 = load float*, float** %16, align 4
  %44 = getelementptr inbounds float, float* %43, i32 0
  store float %42, float* %44, align 4
  %45 = load float*, float** %10, align 4
  %46 = getelementptr inbounds float, float* %45, i32 0
  %47 = load float, float* %46, align 4
  %48 = load float*, float** %13, align 4
  %49 = getelementptr inbounds float, float* %48, i32 1
  %50 = load float, float* %49, align 4
  %51 = fmul float %47, %50
  %52 = load float*, float** %10, align 4
  %53 = getelementptr inbounds float, float* %52, i32 1
  %54 = load float, float* %53, align 4
  %55 = load float*, float** %14, align 4
  %56 = getelementptr inbounds float, float* %55, i32 1
  %57 = load float, float* %56, align 4
  %58 = fmul float %54, %57
  %59 = fadd float %51, %58
  %60 = load float*, float** %10, align 4
  %61 = getelementptr inbounds float, float* %60, i32 2
  %62 = load float, float* %61, align 4
  %63 = load float*, float** %15, align 4
  %64 = getelementptr inbounds float, float* %63, i32 1
  %65 = load float, float* %64, align 4
  %66 = fmul float %62, %65
  %67 = fadd float %59, %66
  %68 = load float*, float** %16, align 4
  %69 = getelementptr inbounds float, float* %68, i32 1
  store float %67, float* %69, align 4
  %70 = load float*, float** %10, align 4
  %71 = getelementptr inbounds float, float* %70, i32 0
  %72 = load float, float* %71, align 4
  %73 = load float*, float** %13, align 4
  %74 = getelementptr inbounds float, float* %73, i32 2
  %75 = load float, float* %74, align 4
  %76 = fmul float %72, %75
  %77 = load float*, float** %10, align 4
  %78 = getelementptr inbounds float, float* %77, i32 1
  %79 = load float, float* %78, align 4
  %80 = load float*, float** %14, align 4
  %81 = getelementptr inbounds float, float* %80, i32 2
  %82 = load float, float* %81, align 4
  %83 = fmul float %79, %82
  %84 = fadd float %76, %83
  %85 = load float*, float** %10, align 4
  %86 = getelementptr inbounds float, float* %85, i32 2
  %87 = load float, float* %86, align 4
  %88 = load float*, float** %15, align 4
  %89 = getelementptr inbounds float, float* %88, i32 2
  %90 = load float, float* %89, align 4
  %91 = fmul float %87, %90
  %92 = fadd float %84, %91
  %93 = load float*, float** %16, align 4
  %94 = getelementptr inbounds float, float* %93, i32 2
  store float %92, float* %94, align 4
  %95 = load float*, float** %11, align 4
  %96 = getelementptr inbounds float, float* %95, i32 0
  %97 = load float, float* %96, align 4
  %98 = load float*, float** %13, align 4
  %99 = getelementptr inbounds float, float* %98, i32 0
  %100 = load float, float* %99, align 4
  %101 = fmul float %97, %100
  %102 = load float*, float** %11, align 4
  %103 = getelementptr inbounds float, float* %102, i32 1
  %104 = load float, float* %103, align 4
  %105 = load float*, float** %14, align 4
  %106 = getelementptr inbounds float, float* %105, i32 0
  %107 = load float, float* %106, align 4
  %108 = fmul float %104, %107
  %109 = fadd float %101, %108
  %110 = load float*, float** %11, align 4
  %111 = getelementptr inbounds float, float* %110, i32 2
  %112 = load float, float* %111, align 4
  %113 = load float*, float** %15, align 4
  %114 = getelementptr inbounds float, float* %113, i32 0
  %115 = load float, float* %114, align 4
  %116 = fmul float %112, %115
  %117 = fadd float %109, %116
  %118 = load float*, float** %17, align 4
  %119 = getelementptr inbounds float, float* %118, i32 0
  store float %117, float* %119, align 4
  %120 = load float*, float** %11, align 4
  %121 = getelementptr inbounds float, float* %120, i32 0
  %122 = load float, float* %121, align 4
  %123 = load float*, float** %13, align 4
  %124 = getelementptr inbounds float, float* %123, i32 1
  %125 = load float, float* %124, align 4
  %126 = fmul float %122, %125
  %127 = load float*, float** %11, align 4
  %128 = getelementptr inbounds float, float* %127, i32 1
  %129 = load float, float* %128, align 4
  %130 = load float*, float** %14, align 4
  %131 = getelementptr inbounds float, float* %130, i32 1
  %132 = load float, float* %131, align 4
  %133 = fmul float %129, %132
  %134 = fadd float %126, %133
  %135 = load float*, float** %11, align 4
  %136 = getelementptr inbounds float, float* %135, i32 2
  %137 = load float, float* %136, align 4
  %138 = load float*, float** %15, align 4
  %139 = getelementptr inbounds float, float* %138, i32 1
  %140 = load float, float* %139, align 4
  %141 = fmul float %137, %140
  %142 = fadd float %134, %141
  %143 = load float*, float** %17, align 4
  %144 = getelementptr inbounds float, float* %143, i32 1
  store float %142, float* %144, align 4
  %145 = load float*, float** %11, align 4
  %146 = getelementptr inbounds float, float* %145, i32 0
  %147 = load float, float* %146, align 4
  %148 = load float*, float** %13, align 4
  %149 = getelementptr inbounds float, float* %148, i32 2
  %150 = load float, float* %149, align 4
  %151 = fmul float %147, %150
  %152 = load float*, float** %11, align 4
  %153 = getelementptr inbounds float, float* %152, i32 1
  %154 = load float, float* %153, align 4
  %155 = load float*, float** %14, align 4
  %156 = getelementptr inbounds float, float* %155, i32 2
  %157 = load float, float* %156, align 4
  %158 = fmul float %154, %157
  %159 = fadd float %151, %158
  %160 = load float*, float** %11, align 4
  %161 = getelementptr inbounds float, float* %160, i32 2
  %162 = load float, float* %161, align 4
  %163 = load float*, float** %15, align 4
  %164 = getelementptr inbounds float, float* %163, i32 2
  %165 = load float, float* %164, align 4
  %166 = fmul float %162, %165
  %167 = fadd float %159, %166
  %168 = load float*, float** %17, align 4
  %169 = getelementptr inbounds float, float* %168, i32 2
  store float %167, float* %169, align 4
  %170 = load float*, float** %12, align 4
  %171 = getelementptr inbounds float, float* %170, i32 0
  %172 = load float, float* %171, align 4
  %173 = load float*, float** %13, align 4
  %174 = getelementptr inbounds float, float* %173, i32 0
  %175 = load float, float* %174, align 4
  %176 = fmul float %172, %175
  %177 = load float*, float** %12, align 4
  %178 = getelementptr inbounds float, float* %177, i32 1
  %179 = load float, float* %178, align 4
  %180 = load float*, float** %14, align 4
  %181 = getelementptr inbounds float, float* %180, i32 0
  %182 = load float, float* %181, align 4
  %183 = fmul float %179, %182
  %184 = fadd float %176, %183
  %185 = load float*, float** %12, align 4
  %186 = getelementptr inbounds float, float* %185, i32 2
  %187 = load float, float* %186, align 4
  %188 = load float*, float** %15, align 4
  %189 = getelementptr inbounds float, float* %188, i32 0
  %190 = load float, float* %189, align 4
  %191 = fmul float %187, %190
  %192 = fadd float %184, %191
  %193 = load float*, float** %18, align 4
  %194 = getelementptr inbounds float, float* %193, i32 0
  store float %192, float* %194, align 4
  %195 = load float*, float** %12, align 4
  %196 = getelementptr inbounds float, float* %195, i32 0
  %197 = load float, float* %196, align 4
  %198 = load float*, float** %13, align 4
  %199 = getelementptr inbounds float, float* %198, i32 1
  %200 = load float, float* %199, align 4
  %201 = fmul float %197, %200
  %202 = load float*, float** %12, align 4
  %203 = getelementptr inbounds float, float* %202, i32 1
  %204 = load float, float* %203, align 4
  %205 = load float*, float** %14, align 4
  %206 = getelementptr inbounds float, float* %205, i32 1
  %207 = load float, float* %206, align 4
  %208 = fmul float %204, %207
  %209 = fadd float %201, %208
  %210 = load float*, float** %12, align 4
  %211 = getelementptr inbounds float, float* %210, i32 2
  %212 = load float, float* %211, align 4
  %213 = load float*, float** %15, align 4
  %214 = getelementptr inbounds float, float* %213, i32 1
  %215 = load float, float* %214, align 4
  %216 = fmul float %212, %215
  %217 = fadd float %209, %216
  %218 = load float*, float** %18, align 4
  %219 = getelementptr inbounds float, float* %218, i32 1
  store float %217, float* %219, align 4
  %220 = load float*, float** %12, align 4
  %221 = getelementptr inbounds float, float* %220, i32 0
  %222 = load float, float* %221, align 4
  %223 = load float*, float** %13, align 4
  %224 = getelementptr inbounds float, float* %223, i32 2
  %225 = load float, float* %224, align 4
  %226 = fmul float %222, %225
  %227 = load float*, float** %12, align 4
  %228 = getelementptr inbounds float, float* %227, i32 1
  %229 = load float, float* %228, align 4
  %230 = load float*, float** %14, align 4
  %231 = getelementptr inbounds float, float* %230, i32 2
  %232 = load float, float* %231, align 4
  %233 = fmul float %229, %232
  %234 = fadd float %226, %233
  %235 = load float*, float** %12, align 4
  %236 = getelementptr inbounds float, float* %235, i32 2
  %237 = load float, float* %236, align 4
  %238 = load float*, float** %15, align 4
  %239 = getelementptr inbounds float, float* %238, i32 2
  %240 = load float, float* %239, align 4
  %241 = fmul float %237, %240
  %242 = fadd float %234, %241
  %243 = load float*, float** %18, align 4
  %244 = getelementptr inbounds float, float* %243, i32 2
  store float %242, float* %244, align 4
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x float], align 4
  %3 = alloca [3 x float], align 4
  %4 = alloca [3 x float], align 4
  %5 = alloca [3 x float], align 4
  %6 = alloca [3 x float], align 4
  %7 = alloca [3 x float], align 4
  %8 = alloca [6 x float], align 4
  %9 = alloca [3 x float], align 4
  %10 = alloca [3 x float], align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  store i32 3, i32* @N, align 4
  store i32 3, i32* @M, align 4
  store i32 3, i32* @L, align 4
  store i32 0, i32* %11, align 4
  br label %13

13:                                               ; preds = %17, %0
  %14 = load i32, i32* %11, align 4
  %15 = load i32, i32* @M, align 4
  %16 = icmp slt i32 %14, %15
  br i1 %16, label %17, label %44

17:                                               ; preds = %13
  %18 = load i32, i32* %11, align 4
  %19 = sitofp i32 %18 to float
  %20 = load i32, i32* %11, align 4
  %21 = getelementptr inbounds [3 x float], [3 x float]* %2, i32 0, i32 %20
  store float %19, float* %21, align 4
  %22 = load i32, i32* %11, align 4
  %23 = sitofp i32 %22 to float
  %24 = load i32, i32* %11, align 4
  %25 = getelementptr inbounds [3 x float], [3 x float]* %3, i32 0, i32 %24
  store float %23, float* %25, align 4
  %26 = load i32, i32* %11, align 4
  %27 = sitofp i32 %26 to float
  %28 = load i32, i32* %11, align 4
  %29 = getelementptr inbounds [3 x float], [3 x float]* %4, i32 0, i32 %28
  store float %27, float* %29, align 4
  %30 = load i32, i32* %11, align 4
  %31 = sitofp i32 %30 to float
  %32 = load i32, i32* %11, align 4
  %33 = getelementptr inbounds [3 x float], [3 x float]* %5, i32 0, i32 %32
  store float %31, float* %33, align 4
  %34 = load i32, i32* %11, align 4
  %35 = sitofp i32 %34 to float
  %36 = load i32, i32* %11, align 4
  %37 = getelementptr inbounds [3 x float], [3 x float]* %6, i32 0, i32 %36
  store float %35, float* %37, align 4
  %38 = load i32, i32* %11, align 4
  %39 = sitofp i32 %38 to float
  %40 = load i32, i32* %11, align 4
  %41 = getelementptr inbounds [3 x float], [3 x float]* %7, i32 0, i32 %40
  store float %39, float* %41, align 4
  %42 = load i32, i32* %11, align 4
  %43 = add nsw i32 %42, 1
  store i32 %43, i32* %11, align 4
  br label %13, !llvm.loop !4

44:                                               ; preds = %13
  %45 = getelementptr inbounds [3 x float], [3 x float]* %2, i32 0, i32 0
  %46 = getelementptr inbounds [3 x float], [3 x float]* %3, i32 0, i32 0
  %47 = getelementptr inbounds [3 x float], [3 x float]* %4, i32 0, i32 0
  %48 = getelementptr inbounds [3 x float], [3 x float]* %5, i32 0, i32 0
  %49 = getelementptr inbounds [3 x float], [3 x float]* %6, i32 0, i32 0
  %50 = getelementptr inbounds [3 x float], [3 x float]* %7, i32 0, i32 0
  %51 = getelementptr inbounds [6 x float], [6 x float]* %8, i32 0, i32 0
  %52 = getelementptr inbounds [3 x float], [3 x float]* %9, i32 0, i32 0
  %53 = getelementptr inbounds [3 x float], [3 x float]* %10, i32 0, i32 0
  %54 = call i32 @mul(float* %45, float* %46, float* %47, float* %48, float* %49, float* %50, float* %51, float* %52, float* %53)
  store i32 %54, i32* %11, align 4
  br label %55

55:                                               ; preds = %59, %44
  %56 = load i32, i32* %11, align 4
  %57 = load i32, i32* @N, align 4
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %59, label %68

59:                                               ; preds = %55
  %60 = load i32, i32* %11, align 4
  %61 = getelementptr inbounds [6 x float], [6 x float]* %8, i32 0, i32 %60
  %62 = load float, float* %61, align 4
  %63 = fptosi float %62 to i32
  store i32 %63, i32* %12, align 4
  %64 = load i32, i32* %12, align 4
  %65 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %64)
  %66 = load i32, i32* %11, align 4
  %67 = add nsw i32 %66, 1
  store i32 %67, i32* %11, align 4
  br label %55, !llvm.loop !6

68:                                               ; preds = %55
  store i32 10, i32* %12, align 4
  store i32 0, i32* %11, align 4
  %69 = load i32, i32* %12, align 4
  %70 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %69)
  br label %71

71:                                               ; preds = %75, %68
  %72 = load i32, i32* %11, align 4
  %73 = load i32, i32* @N, align 4
  %74 = icmp slt i32 %72, %73
  br i1 %74, label %75, label %84

75:                                               ; preds = %71
  %76 = load i32, i32* %11, align 4
  %77 = getelementptr inbounds [3 x float], [3 x float]* %9, i32 0, i32 %76
  %78 = load float, float* %77, align 4
  %79 = fptosi float %78 to i32
  store i32 %79, i32* %12, align 4
  %80 = load i32, i32* %12, align 4
  %81 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %80)
  %82 = load i32, i32* %11, align 4
  %83 = add nsw i32 %82, 1
  store i32 %83, i32* %11, align 4
  br label %71, !llvm.loop !7

84:                                               ; preds = %71
  store i32 10, i32* %12, align 4
  store i32 0, i32* %11, align 4
  %85 = load i32, i32* %12, align 4
  %86 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %85)
  br label %87

87:                                               ; preds = %91, %84
  %88 = load i32, i32* %11, align 4
  %89 = load i32, i32* @N, align 4
  %90 = icmp slt i32 %88, %89
  br i1 %90, label %91, label %100

91:                                               ; preds = %87
  %92 = load i32, i32* %11, align 4
  %93 = getelementptr inbounds [3 x float], [3 x float]* %10, i32 0, i32 %92
  %94 = load float, float* %93, align 4
  %95 = fptosi float %94 to i32
  store i32 %95, i32* %12, align 4
  %96 = load i32, i32* %12, align 4
  %97 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %96)
  %98 = load i32, i32* %11, align 4
  %99 = add nsw i32 %98, 1
  store i32 %99, i32* %11, align 4
  br label %87, !llvm.loop !8

100:                                              ; preds = %87
  store i32 10, i32* %12, align 4
  %101 = load i32, i32* %12, align 4
  %102 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 %101)
  ret i32 0
}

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
!6 = distinct !{!6, !5}
!7 = distinct !{!7, !5}
!8 = distinct !{!8, !5}
