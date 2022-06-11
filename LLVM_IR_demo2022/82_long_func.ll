; ModuleID = '82_long_func.c'
source_filename = "82_long_func.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv6kz-unknown-linux-gnueabihf"

@SHIFT_TABLE = dso_local constant [16 x i32] [i32 1, i32 2, i32 4, i32 8, i32 16, i32 32, i32 64, i32 128, i32 256, i32 512, i32 1024, i32 2048, i32 4096, i32 8192, i32 16384, i32 32768], align 4

; Function Attrs: noinline nounwind optnone
define dso_local i32 @long_func() #0 {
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
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  %38 = alloca i32, align 4
  %39 = alloca i32, align 4
  %40 = alloca i32, align 4
  %41 = alloca i32, align 4
  %42 = alloca i32, align 4
  %43 = alloca i32, align 4
  %44 = alloca i32, align 4
  %45 = alloca i32, align 4
  %46 = alloca i32, align 4
  %47 = alloca i32, align 4
  %48 = alloca i32, align 4
  %49 = alloca i32, align 4
  %50 = alloca i32, align 4
  %51 = alloca i32, align 4
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca i32, align 4
  %55 = alloca i32, align 4
  %56 = alloca i32, align 4
  %57 = alloca i32, align 4
  %58 = alloca i32, align 4
  %59 = alloca i32, align 4
  %60 = alloca i32, align 4
  %61 = alloca i32, align 4
  %62 = alloca i32, align 4
  %63 = alloca i32, align 4
  %64 = alloca i32, align 4
  %65 = alloca i32, align 4
  %66 = alloca i32, align 4
  %67 = alloca i32, align 4
  %68 = alloca i32, align 4
  %69 = alloca i32, align 4
  %70 = alloca i32, align 4
  %71 = alloca i32, align 4
  %72 = alloca i32, align 4
  %73 = alloca i32, align 4
  %74 = alloca i32, align 4
  %75 = alloca i32, align 4
  %76 = alloca i32, align 4
  %77 = alloca i32, align 4
  %78 = alloca i32, align 4
  %79 = alloca i32, align 4
  %80 = alloca i32, align 4
  %81 = alloca i32, align 4
  %82 = alloca i32, align 4
  %83 = alloca i32, align 4
  %84 = alloca i32, align 4
  %85 = alloca i32, align 4
  %86 = alloca i32, align 4
  %87 = alloca i32, align 4
  %88 = alloca i32, align 4
  %89 = alloca i32, align 4
  %90 = alloca i32, align 4
  store i32 2, i32* %7, align 4
  store i32 0, i32* %8, align 4
  store i32 1, i32* %9, align 4
  br label %91

91:                                               ; preds = %771, %0
  %92 = load i32, i32* %8, align 4
  %93 = icmp sgt i32 %92, 0
  br i1 %93, label %94, label %773

94:                                               ; preds = %91
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %95 = load i32, i32* %8, align 4
  store i32 %95, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %96

96:                                               ; preds = %114, %94
  %97 = load i32, i32* %3, align 4
  %98 = icmp slt i32 %97, 16
  br i1 %98, label %99, label %121

99:                                               ; preds = %96
  %100 = load i32, i32* %4, align 4
  %101 = srem i32 %100, 2
  %102 = icmp ne i32 %101, 0
  br i1 %102, label %103, label %114

103:                                              ; preds = %99
  %104 = load i32, i32* %5, align 4
  %105 = srem i32 %104, 2
  %106 = icmp ne i32 %105, 0
  br i1 %106, label %107, label %114

107:                                              ; preds = %103
  %108 = load i32, i32* %2, align 4
  %109 = load i32, i32* %3, align 4
  %110 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %109
  %111 = load i32, i32* %110, align 4
  %112 = mul nsw i32 1, %111
  %113 = add nsw i32 %108, %112
  store i32 %113, i32* %2, align 4
  br label %114

114:                                              ; preds = %107, %103, %99
  %115 = load i32, i32* %4, align 4
  %116 = sdiv i32 %115, 2
  store i32 %116, i32* %4, align 4
  %117 = load i32, i32* %5, align 4
  %118 = sdiv i32 %117, 2
  store i32 %118, i32* %5, align 4
  %119 = load i32, i32* %3, align 4
  %120 = add nsw i32 %119, 1
  store i32 %120, i32* %3, align 4
  br label %96, !llvm.loop !4

121:                                              ; preds = %96
  %122 = load i32, i32* %2, align 4
  %123 = icmp ne i32 %122, 0
  br i1 %123, label %124, label %428

124:                                              ; preds = %121
  %125 = load i32, i32* %9, align 4
  store i32 %125, i32* %10, align 4
  %126 = load i32, i32* %7, align 4
  store i32 %126, i32* %11, align 4
  store i32 0, i32* %12, align 4
  br label %127

127:                                              ; preds = %423, %124
  %128 = load i32, i32* %11, align 4
  %129 = icmp ne i32 %128, 0
  br i1 %129, label %130, label %425

130:                                              ; preds = %127
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %131 = load i32, i32* %11, align 4
  store i32 %131, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %132

132:                                              ; preds = %150, %130
  %133 = load i32, i32* %3, align 4
  %134 = icmp slt i32 %133, 16
  br i1 %134, label %135, label %157

135:                                              ; preds = %132
  %136 = load i32, i32* %4, align 4
  %137 = srem i32 %136, 2
  %138 = icmp ne i32 %137, 0
  br i1 %138, label %139, label %150

139:                                              ; preds = %135
  %140 = load i32, i32* %5, align 4
  %141 = srem i32 %140, 2
  %142 = icmp ne i32 %141, 0
  br i1 %142, label %143, label %150

143:                                              ; preds = %139
  %144 = load i32, i32* %2, align 4
  %145 = load i32, i32* %3, align 4
  %146 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %145
  %147 = load i32, i32* %146, align 4
  %148 = mul nsw i32 1, %147
  %149 = add nsw i32 %144, %148
  store i32 %149, i32* %2, align 4
  br label %150

150:                                              ; preds = %143, %139, %135
  %151 = load i32, i32* %4, align 4
  %152 = sdiv i32 %151, 2
  store i32 %152, i32* %4, align 4
  %153 = load i32, i32* %5, align 4
  %154 = sdiv i32 %153, 2
  store i32 %154, i32* %5, align 4
  %155 = load i32, i32* %3, align 4
  %156 = add nsw i32 %155, 1
  store i32 %156, i32* %3, align 4
  br label %132, !llvm.loop !6

157:                                              ; preds = %132
  %158 = load i32, i32* %2, align 4
  %159 = icmp ne i32 %158, 0
  br i1 %159, label %160, label %272

160:                                              ; preds = %157
  %161 = load i32, i32* %12, align 4
  store i32 %161, i32* %13, align 4
  %162 = load i32, i32* %10, align 4
  store i32 %162, i32* %14, align 4
  br label %163

163:                                              ; preds = %266, %160
  %164 = load i32, i32* %14, align 4
  %165 = icmp ne i32 %164, 0
  br i1 %165, label %166, label %269

166:                                              ; preds = %163
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %167 = load i32, i32* %13, align 4
  store i32 %167, i32* %4, align 4
  %168 = load i32, i32* %14, align 4
  store i32 %168, i32* %5, align 4
  br label %169

169:                                              ; preds = %200, %166
  %170 = load i32, i32* %3, align 4
  %171 = icmp slt i32 %170, 16
  br i1 %171, label %172, label %207

172:                                              ; preds = %169
  %173 = load i32, i32* %4, align 4
  %174 = srem i32 %173, 2
  %175 = icmp ne i32 %174, 0
  br i1 %175, label %176, label %188

176:                                              ; preds = %172
  %177 = load i32, i32* %5, align 4
  %178 = srem i32 %177, 2
  %179 = icmp eq i32 %178, 0
  br i1 %179, label %180, label %187

180:                                              ; preds = %176
  %181 = load i32, i32* %2, align 4
  %182 = load i32, i32* %3, align 4
  %183 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %182
  %184 = load i32, i32* %183, align 4
  %185 = mul nsw i32 1, %184
  %186 = add nsw i32 %181, %185
  store i32 %186, i32* %2, align 4
  br label %187

187:                                              ; preds = %180, %176
  br label %200

188:                                              ; preds = %172
  %189 = load i32, i32* %5, align 4
  %190 = srem i32 %189, 2
  %191 = icmp ne i32 %190, 0
  br i1 %191, label %192, label %199

192:                                              ; preds = %188
  %193 = load i32, i32* %2, align 4
  %194 = load i32, i32* %3, align 4
  %195 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %194
  %196 = load i32, i32* %195, align 4
  %197 = mul nsw i32 1, %196
  %198 = add nsw i32 %193, %197
  store i32 %198, i32* %2, align 4
  br label %199

199:                                              ; preds = %192, %188
  br label %200

200:                                              ; preds = %199, %187
  %201 = load i32, i32* %4, align 4
  %202 = sdiv i32 %201, 2
  store i32 %202, i32* %4, align 4
  %203 = load i32, i32* %5, align 4
  %204 = sdiv i32 %203, 2
  store i32 %204, i32* %5, align 4
  %205 = load i32, i32* %3, align 4
  %206 = add nsw i32 %205, 1
  store i32 %206, i32* %3, align 4
  br label %169, !llvm.loop !7

207:                                              ; preds = %169
  %208 = load i32, i32* %2, align 4
  store i32 %208, i32* %15, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %209 = load i32, i32* %13, align 4
  store i32 %209, i32* %4, align 4
  %210 = load i32, i32* %14, align 4
  store i32 %210, i32* %5, align 4
  br label %211

211:                                              ; preds = %229, %207
  %212 = load i32, i32* %3, align 4
  %213 = icmp slt i32 %212, 16
  br i1 %213, label %214, label %236

214:                                              ; preds = %211
  %215 = load i32, i32* %4, align 4
  %216 = srem i32 %215, 2
  %217 = icmp ne i32 %216, 0
  br i1 %217, label %218, label %229

218:                                              ; preds = %214
  %219 = load i32, i32* %5, align 4
  %220 = srem i32 %219, 2
  %221 = icmp ne i32 %220, 0
  br i1 %221, label %222, label %229

222:                                              ; preds = %218
  %223 = load i32, i32* %2, align 4
  %224 = load i32, i32* %3, align 4
  %225 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %224
  %226 = load i32, i32* %225, align 4
  %227 = mul nsw i32 1, %226
  %228 = add nsw i32 %223, %227
  store i32 %228, i32* %2, align 4
  br label %229

229:                                              ; preds = %222, %218, %214
  %230 = load i32, i32* %4, align 4
  %231 = sdiv i32 %230, 2
  store i32 %231, i32* %4, align 4
  %232 = load i32, i32* %5, align 4
  %233 = sdiv i32 %232, 2
  store i32 %233, i32* %5, align 4
  %234 = load i32, i32* %3, align 4
  %235 = add nsw i32 %234, 1
  store i32 %235, i32* %3, align 4
  br label %211, !llvm.loop !8

236:                                              ; preds = %211
  %237 = load i32, i32* %2, align 4
  store i32 %237, i32* %14, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %238 = load i32, i32* %14, align 4
  %239 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %240 = mul nsw i32 %238, %239
  store i32 %240, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %241

241:                                              ; preds = %259, %236
  %242 = load i32, i32* %3, align 4
  %243 = icmp slt i32 %242, 16
  br i1 %243, label %244, label %266

244:                                              ; preds = %241
  %245 = load i32, i32* %4, align 4
  %246 = srem i32 %245, 2
  %247 = icmp ne i32 %246, 0
  br i1 %247, label %248, label %259

248:                                              ; preds = %244
  %249 = load i32, i32* %5, align 4
  %250 = srem i32 %249, 2
  %251 = icmp ne i32 %250, 0
  br i1 %251, label %252, label %259

252:                                              ; preds = %248
  %253 = load i32, i32* %2, align 4
  %254 = load i32, i32* %3, align 4
  %255 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %254
  %256 = load i32, i32* %255, align 4
  %257 = mul nsw i32 1, %256
  %258 = add nsw i32 %253, %257
  store i32 %258, i32* %2, align 4
  br label %259

259:                                              ; preds = %252, %248, %244
  %260 = load i32, i32* %4, align 4
  %261 = sdiv i32 %260, 2
  store i32 %261, i32* %4, align 4
  %262 = load i32, i32* %5, align 4
  %263 = sdiv i32 %262, 2
  store i32 %263, i32* %5, align 4
  %264 = load i32, i32* %3, align 4
  %265 = add nsw i32 %264, 1
  store i32 %265, i32* %3, align 4
  br label %241, !llvm.loop !9

266:                                              ; preds = %241
  %267 = load i32, i32* %2, align 4
  store i32 %267, i32* %14, align 4
  %268 = load i32, i32* %15, align 4
  store i32 %268, i32* %13, align 4
  br label %163, !llvm.loop !10

269:                                              ; preds = %163
  %270 = load i32, i32* %13, align 4
  store i32 %270, i32* %2, align 4
  %271 = load i32, i32* %2, align 4
  store i32 %271, i32* %12, align 4
  br label %272

272:                                              ; preds = %269, %157
  %273 = load i32, i32* %10, align 4
  store i32 %273, i32* %16, align 4
  %274 = load i32, i32* %10, align 4
  store i32 %274, i32* %17, align 4
  br label %275

275:                                              ; preds = %378, %272
  %276 = load i32, i32* %17, align 4
  %277 = icmp ne i32 %276, 0
  br i1 %277, label %278, label %381

278:                                              ; preds = %275
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %279 = load i32, i32* %16, align 4
  store i32 %279, i32* %4, align 4
  %280 = load i32, i32* %17, align 4
  store i32 %280, i32* %5, align 4
  br label %281

281:                                              ; preds = %312, %278
  %282 = load i32, i32* %3, align 4
  %283 = icmp slt i32 %282, 16
  br i1 %283, label %284, label %319

284:                                              ; preds = %281
  %285 = load i32, i32* %4, align 4
  %286 = srem i32 %285, 2
  %287 = icmp ne i32 %286, 0
  br i1 %287, label %288, label %300

288:                                              ; preds = %284
  %289 = load i32, i32* %5, align 4
  %290 = srem i32 %289, 2
  %291 = icmp eq i32 %290, 0
  br i1 %291, label %292, label %299

292:                                              ; preds = %288
  %293 = load i32, i32* %2, align 4
  %294 = load i32, i32* %3, align 4
  %295 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %294
  %296 = load i32, i32* %295, align 4
  %297 = mul nsw i32 1, %296
  %298 = add nsw i32 %293, %297
  store i32 %298, i32* %2, align 4
  br label %299

299:                                              ; preds = %292, %288
  br label %312

300:                                              ; preds = %284
  %301 = load i32, i32* %5, align 4
  %302 = srem i32 %301, 2
  %303 = icmp ne i32 %302, 0
  br i1 %303, label %304, label %311

304:                                              ; preds = %300
  %305 = load i32, i32* %2, align 4
  %306 = load i32, i32* %3, align 4
  %307 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %306
  %308 = load i32, i32* %307, align 4
  %309 = mul nsw i32 1, %308
  %310 = add nsw i32 %305, %309
  store i32 %310, i32* %2, align 4
  br label %311

311:                                              ; preds = %304, %300
  br label %312

312:                                              ; preds = %311, %299
  %313 = load i32, i32* %4, align 4
  %314 = sdiv i32 %313, 2
  store i32 %314, i32* %4, align 4
  %315 = load i32, i32* %5, align 4
  %316 = sdiv i32 %315, 2
  store i32 %316, i32* %5, align 4
  %317 = load i32, i32* %3, align 4
  %318 = add nsw i32 %317, 1
  store i32 %318, i32* %3, align 4
  br label %281, !llvm.loop !11

319:                                              ; preds = %281
  %320 = load i32, i32* %2, align 4
  store i32 %320, i32* %18, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %321 = load i32, i32* %16, align 4
  store i32 %321, i32* %4, align 4
  %322 = load i32, i32* %17, align 4
  store i32 %322, i32* %5, align 4
  br label %323

323:                                              ; preds = %341, %319
  %324 = load i32, i32* %3, align 4
  %325 = icmp slt i32 %324, 16
  br i1 %325, label %326, label %348

326:                                              ; preds = %323
  %327 = load i32, i32* %4, align 4
  %328 = srem i32 %327, 2
  %329 = icmp ne i32 %328, 0
  br i1 %329, label %330, label %341

330:                                              ; preds = %326
  %331 = load i32, i32* %5, align 4
  %332 = srem i32 %331, 2
  %333 = icmp ne i32 %332, 0
  br i1 %333, label %334, label %341

334:                                              ; preds = %330
  %335 = load i32, i32* %2, align 4
  %336 = load i32, i32* %3, align 4
  %337 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %336
  %338 = load i32, i32* %337, align 4
  %339 = mul nsw i32 1, %338
  %340 = add nsw i32 %335, %339
  store i32 %340, i32* %2, align 4
  br label %341

341:                                              ; preds = %334, %330, %326
  %342 = load i32, i32* %4, align 4
  %343 = sdiv i32 %342, 2
  store i32 %343, i32* %4, align 4
  %344 = load i32, i32* %5, align 4
  %345 = sdiv i32 %344, 2
  store i32 %345, i32* %5, align 4
  %346 = load i32, i32* %3, align 4
  %347 = add nsw i32 %346, 1
  store i32 %347, i32* %3, align 4
  br label %323, !llvm.loop !12

348:                                              ; preds = %323
  %349 = load i32, i32* %2, align 4
  store i32 %349, i32* %17, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %350 = load i32, i32* %17, align 4
  %351 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %352 = mul nsw i32 %350, %351
  store i32 %352, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %353

353:                                              ; preds = %371, %348
  %354 = load i32, i32* %3, align 4
  %355 = icmp slt i32 %354, 16
  br i1 %355, label %356, label %378

356:                                              ; preds = %353
  %357 = load i32, i32* %4, align 4
  %358 = srem i32 %357, 2
  %359 = icmp ne i32 %358, 0
  br i1 %359, label %360, label %371

360:                                              ; preds = %356
  %361 = load i32, i32* %5, align 4
  %362 = srem i32 %361, 2
  %363 = icmp ne i32 %362, 0
  br i1 %363, label %364, label %371

364:                                              ; preds = %360
  %365 = load i32, i32* %2, align 4
  %366 = load i32, i32* %3, align 4
  %367 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %366
  %368 = load i32, i32* %367, align 4
  %369 = mul nsw i32 1, %368
  %370 = add nsw i32 %365, %369
  store i32 %370, i32* %2, align 4
  br label %371

371:                                              ; preds = %364, %360, %356
  %372 = load i32, i32* %4, align 4
  %373 = sdiv i32 %372, 2
  store i32 %373, i32* %4, align 4
  %374 = load i32, i32* %5, align 4
  %375 = sdiv i32 %374, 2
  store i32 %375, i32* %5, align 4
  %376 = load i32, i32* %3, align 4
  %377 = add nsw i32 %376, 1
  store i32 %377, i32* %3, align 4
  br label %353, !llvm.loop !13

378:                                              ; preds = %353
  %379 = load i32, i32* %2, align 4
  store i32 %379, i32* %17, align 4
  %380 = load i32, i32* %18, align 4
  store i32 %380, i32* %16, align 4
  br label %275, !llvm.loop !14

381:                                              ; preds = %275
  %382 = load i32, i32* %16, align 4
  store i32 %382, i32* %2, align 4
  %383 = load i32, i32* %2, align 4
  store i32 %383, i32* %10, align 4
  %384 = load i32, i32* %11, align 4
  store i32 %384, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %385 = load i32, i32* %5, align 4
  %386 = icmp sge i32 %385, 15
  br i1 %386, label %387, label %393

387:                                              ; preds = %381
  %388 = load i32, i32* %4, align 4
  %389 = icmp slt i32 %388, 0
  br i1 %389, label %390, label %391

390:                                              ; preds = %387
  store i32 65535, i32* %2, align 4
  br label %392

391:                                              ; preds = %387
  store i32 0, i32* %2, align 4
  br label %392

392:                                              ; preds = %391, %390
  br label %423

393:                                              ; preds = %381
  %394 = load i32, i32* %5, align 4
  %395 = icmp sgt i32 %394, 0
  br i1 %395, label %396, label %420

396:                                              ; preds = %393
  %397 = load i32, i32* %4, align 4
  %398 = icmp sgt i32 %397, 32767
  br i1 %398, label %399, label %413

399:                                              ; preds = %396
  %400 = load i32, i32* %4, align 4
  %401 = load i32, i32* %5, align 4
  %402 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %401
  %403 = load i32, i32* %402, align 4
  %404 = sdiv i32 %400, %403
  store i32 %404, i32* %4, align 4
  %405 = load i32, i32* %4, align 4
  %406 = add nsw i32 %405, 65536
  %407 = load i32, i32* %5, align 4
  %408 = sub nsw i32 15, %407
  %409 = add nsw i32 %408, 1
  %410 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %409
  %411 = load i32, i32* %410, align 4
  %412 = sub nsw i32 %406, %411
  store i32 %412, i32* %2, align 4
  br label %419

413:                                              ; preds = %396
  %414 = load i32, i32* %4, align 4
  %415 = load i32, i32* %5, align 4
  %416 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %415
  %417 = load i32, i32* %416, align 4
  %418 = sdiv i32 %414, %417
  store i32 %418, i32* %2, align 4
  br label %419

419:                                              ; preds = %413, %399
  br label %422

420:                                              ; preds = %393
  %421 = load i32, i32* %4, align 4
  store i32 %421, i32* %2, align 4
  br label %422

422:                                              ; preds = %420, %419
  br label %423

423:                                              ; preds = %422, %392
  %424 = load i32, i32* %2, align 4
  store i32 %424, i32* %11, align 4
  br label %127, !llvm.loop !15

425:                                              ; preds = %127
  %426 = load i32, i32* %12, align 4
  store i32 %426, i32* %2, align 4
  %427 = load i32, i32* %2, align 4
  store i32 %427, i32* %9, align 4
  br label %428

428:                                              ; preds = %425, %121
  %429 = load i32, i32* %7, align 4
  store i32 %429, i32* %19, align 4
  %430 = load i32, i32* %7, align 4
  store i32 %430, i32* %20, align 4
  store i32 0, i32* %21, align 4
  br label %431

431:                                              ; preds = %727, %428
  %432 = load i32, i32* %20, align 4
  %433 = icmp ne i32 %432, 0
  br i1 %433, label %434, label %729

434:                                              ; preds = %431
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %435 = load i32, i32* %20, align 4
  store i32 %435, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %436

436:                                              ; preds = %454, %434
  %437 = load i32, i32* %3, align 4
  %438 = icmp slt i32 %437, 16
  br i1 %438, label %439, label %461

439:                                              ; preds = %436
  %440 = load i32, i32* %4, align 4
  %441 = srem i32 %440, 2
  %442 = icmp ne i32 %441, 0
  br i1 %442, label %443, label %454

443:                                              ; preds = %439
  %444 = load i32, i32* %5, align 4
  %445 = srem i32 %444, 2
  %446 = icmp ne i32 %445, 0
  br i1 %446, label %447, label %454

447:                                              ; preds = %443
  %448 = load i32, i32* %2, align 4
  %449 = load i32, i32* %3, align 4
  %450 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %449
  %451 = load i32, i32* %450, align 4
  %452 = mul nsw i32 1, %451
  %453 = add nsw i32 %448, %452
  store i32 %453, i32* %2, align 4
  br label %454

454:                                              ; preds = %447, %443, %439
  %455 = load i32, i32* %4, align 4
  %456 = sdiv i32 %455, 2
  store i32 %456, i32* %4, align 4
  %457 = load i32, i32* %5, align 4
  %458 = sdiv i32 %457, 2
  store i32 %458, i32* %5, align 4
  %459 = load i32, i32* %3, align 4
  %460 = add nsw i32 %459, 1
  store i32 %460, i32* %3, align 4
  br label %436, !llvm.loop !16

461:                                              ; preds = %436
  %462 = load i32, i32* %2, align 4
  %463 = icmp ne i32 %462, 0
  br i1 %463, label %464, label %576

464:                                              ; preds = %461
  %465 = load i32, i32* %21, align 4
  store i32 %465, i32* %22, align 4
  %466 = load i32, i32* %19, align 4
  store i32 %466, i32* %23, align 4
  br label %467

467:                                              ; preds = %570, %464
  %468 = load i32, i32* %23, align 4
  %469 = icmp ne i32 %468, 0
  br i1 %469, label %470, label %573

470:                                              ; preds = %467
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %471 = load i32, i32* %22, align 4
  store i32 %471, i32* %4, align 4
  %472 = load i32, i32* %23, align 4
  store i32 %472, i32* %5, align 4
  br label %473

473:                                              ; preds = %504, %470
  %474 = load i32, i32* %3, align 4
  %475 = icmp slt i32 %474, 16
  br i1 %475, label %476, label %511

476:                                              ; preds = %473
  %477 = load i32, i32* %4, align 4
  %478 = srem i32 %477, 2
  %479 = icmp ne i32 %478, 0
  br i1 %479, label %480, label %492

480:                                              ; preds = %476
  %481 = load i32, i32* %5, align 4
  %482 = srem i32 %481, 2
  %483 = icmp eq i32 %482, 0
  br i1 %483, label %484, label %491

484:                                              ; preds = %480
  %485 = load i32, i32* %2, align 4
  %486 = load i32, i32* %3, align 4
  %487 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %486
  %488 = load i32, i32* %487, align 4
  %489 = mul nsw i32 1, %488
  %490 = add nsw i32 %485, %489
  store i32 %490, i32* %2, align 4
  br label %491

491:                                              ; preds = %484, %480
  br label %504

492:                                              ; preds = %476
  %493 = load i32, i32* %5, align 4
  %494 = srem i32 %493, 2
  %495 = icmp ne i32 %494, 0
  br i1 %495, label %496, label %503

496:                                              ; preds = %492
  %497 = load i32, i32* %2, align 4
  %498 = load i32, i32* %3, align 4
  %499 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %498
  %500 = load i32, i32* %499, align 4
  %501 = mul nsw i32 1, %500
  %502 = add nsw i32 %497, %501
  store i32 %502, i32* %2, align 4
  br label %503

503:                                              ; preds = %496, %492
  br label %504

504:                                              ; preds = %503, %491
  %505 = load i32, i32* %4, align 4
  %506 = sdiv i32 %505, 2
  store i32 %506, i32* %4, align 4
  %507 = load i32, i32* %5, align 4
  %508 = sdiv i32 %507, 2
  store i32 %508, i32* %5, align 4
  %509 = load i32, i32* %3, align 4
  %510 = add nsw i32 %509, 1
  store i32 %510, i32* %3, align 4
  br label %473, !llvm.loop !17

511:                                              ; preds = %473
  %512 = load i32, i32* %2, align 4
  store i32 %512, i32* %24, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %513 = load i32, i32* %22, align 4
  store i32 %513, i32* %4, align 4
  %514 = load i32, i32* %23, align 4
  store i32 %514, i32* %5, align 4
  br label %515

515:                                              ; preds = %533, %511
  %516 = load i32, i32* %3, align 4
  %517 = icmp slt i32 %516, 16
  br i1 %517, label %518, label %540

518:                                              ; preds = %515
  %519 = load i32, i32* %4, align 4
  %520 = srem i32 %519, 2
  %521 = icmp ne i32 %520, 0
  br i1 %521, label %522, label %533

522:                                              ; preds = %518
  %523 = load i32, i32* %5, align 4
  %524 = srem i32 %523, 2
  %525 = icmp ne i32 %524, 0
  br i1 %525, label %526, label %533

526:                                              ; preds = %522
  %527 = load i32, i32* %2, align 4
  %528 = load i32, i32* %3, align 4
  %529 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %528
  %530 = load i32, i32* %529, align 4
  %531 = mul nsw i32 1, %530
  %532 = add nsw i32 %527, %531
  store i32 %532, i32* %2, align 4
  br label %533

533:                                              ; preds = %526, %522, %518
  %534 = load i32, i32* %4, align 4
  %535 = sdiv i32 %534, 2
  store i32 %535, i32* %4, align 4
  %536 = load i32, i32* %5, align 4
  %537 = sdiv i32 %536, 2
  store i32 %537, i32* %5, align 4
  %538 = load i32, i32* %3, align 4
  %539 = add nsw i32 %538, 1
  store i32 %539, i32* %3, align 4
  br label %515, !llvm.loop !18

540:                                              ; preds = %515
  %541 = load i32, i32* %2, align 4
  store i32 %541, i32* %23, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %542 = load i32, i32* %23, align 4
  %543 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %544 = mul nsw i32 %542, %543
  store i32 %544, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %545

545:                                              ; preds = %563, %540
  %546 = load i32, i32* %3, align 4
  %547 = icmp slt i32 %546, 16
  br i1 %547, label %548, label %570

548:                                              ; preds = %545
  %549 = load i32, i32* %4, align 4
  %550 = srem i32 %549, 2
  %551 = icmp ne i32 %550, 0
  br i1 %551, label %552, label %563

552:                                              ; preds = %548
  %553 = load i32, i32* %5, align 4
  %554 = srem i32 %553, 2
  %555 = icmp ne i32 %554, 0
  br i1 %555, label %556, label %563

556:                                              ; preds = %552
  %557 = load i32, i32* %2, align 4
  %558 = load i32, i32* %3, align 4
  %559 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %558
  %560 = load i32, i32* %559, align 4
  %561 = mul nsw i32 1, %560
  %562 = add nsw i32 %557, %561
  store i32 %562, i32* %2, align 4
  br label %563

563:                                              ; preds = %556, %552, %548
  %564 = load i32, i32* %4, align 4
  %565 = sdiv i32 %564, 2
  store i32 %565, i32* %4, align 4
  %566 = load i32, i32* %5, align 4
  %567 = sdiv i32 %566, 2
  store i32 %567, i32* %5, align 4
  %568 = load i32, i32* %3, align 4
  %569 = add nsw i32 %568, 1
  store i32 %569, i32* %3, align 4
  br label %545, !llvm.loop !19

570:                                              ; preds = %545
  %571 = load i32, i32* %2, align 4
  store i32 %571, i32* %23, align 4
  %572 = load i32, i32* %24, align 4
  store i32 %572, i32* %22, align 4
  br label %467, !llvm.loop !20

573:                                              ; preds = %467
  %574 = load i32, i32* %22, align 4
  store i32 %574, i32* %2, align 4
  %575 = load i32, i32* %2, align 4
  store i32 %575, i32* %21, align 4
  br label %576

576:                                              ; preds = %573, %461
  %577 = load i32, i32* %19, align 4
  store i32 %577, i32* %25, align 4
  %578 = load i32, i32* %19, align 4
  store i32 %578, i32* %26, align 4
  br label %579

579:                                              ; preds = %682, %576
  %580 = load i32, i32* %26, align 4
  %581 = icmp ne i32 %580, 0
  br i1 %581, label %582, label %685

582:                                              ; preds = %579
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %583 = load i32, i32* %25, align 4
  store i32 %583, i32* %4, align 4
  %584 = load i32, i32* %26, align 4
  store i32 %584, i32* %5, align 4
  br label %585

585:                                              ; preds = %616, %582
  %586 = load i32, i32* %3, align 4
  %587 = icmp slt i32 %586, 16
  br i1 %587, label %588, label %623

588:                                              ; preds = %585
  %589 = load i32, i32* %4, align 4
  %590 = srem i32 %589, 2
  %591 = icmp ne i32 %590, 0
  br i1 %591, label %592, label %604

592:                                              ; preds = %588
  %593 = load i32, i32* %5, align 4
  %594 = srem i32 %593, 2
  %595 = icmp eq i32 %594, 0
  br i1 %595, label %596, label %603

596:                                              ; preds = %592
  %597 = load i32, i32* %2, align 4
  %598 = load i32, i32* %3, align 4
  %599 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %598
  %600 = load i32, i32* %599, align 4
  %601 = mul nsw i32 1, %600
  %602 = add nsw i32 %597, %601
  store i32 %602, i32* %2, align 4
  br label %603

603:                                              ; preds = %596, %592
  br label %616

604:                                              ; preds = %588
  %605 = load i32, i32* %5, align 4
  %606 = srem i32 %605, 2
  %607 = icmp ne i32 %606, 0
  br i1 %607, label %608, label %615

608:                                              ; preds = %604
  %609 = load i32, i32* %2, align 4
  %610 = load i32, i32* %3, align 4
  %611 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %610
  %612 = load i32, i32* %611, align 4
  %613 = mul nsw i32 1, %612
  %614 = add nsw i32 %609, %613
  store i32 %614, i32* %2, align 4
  br label %615

615:                                              ; preds = %608, %604
  br label %616

616:                                              ; preds = %615, %603
  %617 = load i32, i32* %4, align 4
  %618 = sdiv i32 %617, 2
  store i32 %618, i32* %4, align 4
  %619 = load i32, i32* %5, align 4
  %620 = sdiv i32 %619, 2
  store i32 %620, i32* %5, align 4
  %621 = load i32, i32* %3, align 4
  %622 = add nsw i32 %621, 1
  store i32 %622, i32* %3, align 4
  br label %585, !llvm.loop !21

623:                                              ; preds = %585
  %624 = load i32, i32* %2, align 4
  store i32 %624, i32* %27, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %625 = load i32, i32* %25, align 4
  store i32 %625, i32* %4, align 4
  %626 = load i32, i32* %26, align 4
  store i32 %626, i32* %5, align 4
  br label %627

627:                                              ; preds = %645, %623
  %628 = load i32, i32* %3, align 4
  %629 = icmp slt i32 %628, 16
  br i1 %629, label %630, label %652

630:                                              ; preds = %627
  %631 = load i32, i32* %4, align 4
  %632 = srem i32 %631, 2
  %633 = icmp ne i32 %632, 0
  br i1 %633, label %634, label %645

634:                                              ; preds = %630
  %635 = load i32, i32* %5, align 4
  %636 = srem i32 %635, 2
  %637 = icmp ne i32 %636, 0
  br i1 %637, label %638, label %645

638:                                              ; preds = %634
  %639 = load i32, i32* %2, align 4
  %640 = load i32, i32* %3, align 4
  %641 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %640
  %642 = load i32, i32* %641, align 4
  %643 = mul nsw i32 1, %642
  %644 = add nsw i32 %639, %643
  store i32 %644, i32* %2, align 4
  br label %645

645:                                              ; preds = %638, %634, %630
  %646 = load i32, i32* %4, align 4
  %647 = sdiv i32 %646, 2
  store i32 %647, i32* %4, align 4
  %648 = load i32, i32* %5, align 4
  %649 = sdiv i32 %648, 2
  store i32 %649, i32* %5, align 4
  %650 = load i32, i32* %3, align 4
  %651 = add nsw i32 %650, 1
  store i32 %651, i32* %3, align 4
  br label %627, !llvm.loop !22

652:                                              ; preds = %627
  %653 = load i32, i32* %2, align 4
  store i32 %653, i32* %26, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %654 = load i32, i32* %26, align 4
  %655 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %656 = mul nsw i32 %654, %655
  store i32 %656, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %657

657:                                              ; preds = %675, %652
  %658 = load i32, i32* %3, align 4
  %659 = icmp slt i32 %658, 16
  br i1 %659, label %660, label %682

660:                                              ; preds = %657
  %661 = load i32, i32* %4, align 4
  %662 = srem i32 %661, 2
  %663 = icmp ne i32 %662, 0
  br i1 %663, label %664, label %675

664:                                              ; preds = %660
  %665 = load i32, i32* %5, align 4
  %666 = srem i32 %665, 2
  %667 = icmp ne i32 %666, 0
  br i1 %667, label %668, label %675

668:                                              ; preds = %664
  %669 = load i32, i32* %2, align 4
  %670 = load i32, i32* %3, align 4
  %671 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %670
  %672 = load i32, i32* %671, align 4
  %673 = mul nsw i32 1, %672
  %674 = add nsw i32 %669, %673
  store i32 %674, i32* %2, align 4
  br label %675

675:                                              ; preds = %668, %664, %660
  %676 = load i32, i32* %4, align 4
  %677 = sdiv i32 %676, 2
  store i32 %677, i32* %4, align 4
  %678 = load i32, i32* %5, align 4
  %679 = sdiv i32 %678, 2
  store i32 %679, i32* %5, align 4
  %680 = load i32, i32* %3, align 4
  %681 = add nsw i32 %680, 1
  store i32 %681, i32* %3, align 4
  br label %657, !llvm.loop !23

682:                                              ; preds = %657
  %683 = load i32, i32* %2, align 4
  store i32 %683, i32* %26, align 4
  %684 = load i32, i32* %27, align 4
  store i32 %684, i32* %25, align 4
  br label %579, !llvm.loop !24

685:                                              ; preds = %579
  %686 = load i32, i32* %25, align 4
  store i32 %686, i32* %2, align 4
  %687 = load i32, i32* %2, align 4
  store i32 %687, i32* %19, align 4
  %688 = load i32, i32* %20, align 4
  store i32 %688, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %689 = load i32, i32* %5, align 4
  %690 = icmp sge i32 %689, 15
  br i1 %690, label %691, label %697

691:                                              ; preds = %685
  %692 = load i32, i32* %4, align 4
  %693 = icmp slt i32 %692, 0
  br i1 %693, label %694, label %695

694:                                              ; preds = %691
  store i32 65535, i32* %2, align 4
  br label %696

695:                                              ; preds = %691
  store i32 0, i32* %2, align 4
  br label %696

696:                                              ; preds = %695, %694
  br label %727

697:                                              ; preds = %685
  %698 = load i32, i32* %5, align 4
  %699 = icmp sgt i32 %698, 0
  br i1 %699, label %700, label %724

700:                                              ; preds = %697
  %701 = load i32, i32* %4, align 4
  %702 = icmp sgt i32 %701, 32767
  br i1 %702, label %703, label %717

703:                                              ; preds = %700
  %704 = load i32, i32* %4, align 4
  %705 = load i32, i32* %5, align 4
  %706 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %705
  %707 = load i32, i32* %706, align 4
  %708 = sdiv i32 %704, %707
  store i32 %708, i32* %4, align 4
  %709 = load i32, i32* %4, align 4
  %710 = add nsw i32 %709, 65536
  %711 = load i32, i32* %5, align 4
  %712 = sub nsw i32 15, %711
  %713 = add nsw i32 %712, 1
  %714 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %713
  %715 = load i32, i32* %714, align 4
  %716 = sub nsw i32 %710, %715
  store i32 %716, i32* %2, align 4
  br label %723

717:                                              ; preds = %700
  %718 = load i32, i32* %4, align 4
  %719 = load i32, i32* %5, align 4
  %720 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %719
  %721 = load i32, i32* %720, align 4
  %722 = sdiv i32 %718, %721
  store i32 %722, i32* %2, align 4
  br label %723

723:                                              ; preds = %717, %703
  br label %726

724:                                              ; preds = %697
  %725 = load i32, i32* %4, align 4
  store i32 %725, i32* %2, align 4
  br label %726

726:                                              ; preds = %724, %723
  br label %727

727:                                              ; preds = %726, %696
  %728 = load i32, i32* %2, align 4
  store i32 %728, i32* %20, align 4
  br label %431, !llvm.loop !25

729:                                              ; preds = %431
  %730 = load i32, i32* %21, align 4
  store i32 %730, i32* %2, align 4
  %731 = load i32, i32* %2, align 4
  store i32 %731, i32* %7, align 4
  %732 = load i32, i32* %8, align 4
  store i32 %732, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %733 = load i32, i32* %5, align 4
  %734 = icmp sge i32 %733, 15
  br i1 %734, label %735, label %741

735:                                              ; preds = %729
  %736 = load i32, i32* %4, align 4
  %737 = icmp slt i32 %736, 0
  br i1 %737, label %738, label %739

738:                                              ; preds = %735
  store i32 65535, i32* %2, align 4
  br label %740

739:                                              ; preds = %735
  store i32 0, i32* %2, align 4
  br label %740

740:                                              ; preds = %739, %738
  br label %771

741:                                              ; preds = %729
  %742 = load i32, i32* %5, align 4
  %743 = icmp sgt i32 %742, 0
  br i1 %743, label %744, label %768

744:                                              ; preds = %741
  %745 = load i32, i32* %4, align 4
  %746 = icmp sgt i32 %745, 32767
  br i1 %746, label %747, label %761

747:                                              ; preds = %744
  %748 = load i32, i32* %4, align 4
  %749 = load i32, i32* %5, align 4
  %750 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %749
  %751 = load i32, i32* %750, align 4
  %752 = sdiv i32 %748, %751
  store i32 %752, i32* %4, align 4
  %753 = load i32, i32* %4, align 4
  %754 = add nsw i32 %753, 65536
  %755 = load i32, i32* %5, align 4
  %756 = sub nsw i32 15, %755
  %757 = add nsw i32 %756, 1
  %758 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %757
  %759 = load i32, i32* %758, align 4
  %760 = sub nsw i32 %754, %759
  store i32 %760, i32* %2, align 4
  br label %767

761:                                              ; preds = %744
  %762 = load i32, i32* %4, align 4
  %763 = load i32, i32* %5, align 4
  %764 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %763
  %765 = load i32, i32* %764, align 4
  %766 = sdiv i32 %762, %765
  store i32 %766, i32* %2, align 4
  br label %767

767:                                              ; preds = %761, %747
  br label %770

768:                                              ; preds = %741
  %769 = load i32, i32* %4, align 4
  store i32 %769, i32* %2, align 4
  br label %770

770:                                              ; preds = %768, %767
  br label %771

771:                                              ; preds = %770, %740
  %772 = load i32, i32* %2, align 4
  store i32 %772, i32* %8, align 4
  br label %91, !llvm.loop !26

773:                                              ; preds = %91
  %774 = load i32, i32* %9, align 4
  store i32 %774, i32* %2, align 4
  %775 = load i32, i32* %2, align 4
  %776 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %775)
  %777 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  store i32 2, i32* %28, align 4
  store i32 1, i32* %29, align 4
  store i32 1, i32* %30, align 4
  br label %778

778:                                              ; preds = %1458, %773
  %779 = load i32, i32* %29, align 4
  %780 = icmp sgt i32 %779, 0
  br i1 %780, label %781, label %1460

781:                                              ; preds = %778
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %782 = load i32, i32* %29, align 4
  store i32 %782, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %783

783:                                              ; preds = %801, %781
  %784 = load i32, i32* %3, align 4
  %785 = icmp slt i32 %784, 16
  br i1 %785, label %786, label %808

786:                                              ; preds = %783
  %787 = load i32, i32* %4, align 4
  %788 = srem i32 %787, 2
  %789 = icmp ne i32 %788, 0
  br i1 %789, label %790, label %801

790:                                              ; preds = %786
  %791 = load i32, i32* %5, align 4
  %792 = srem i32 %791, 2
  %793 = icmp ne i32 %792, 0
  br i1 %793, label %794, label %801

794:                                              ; preds = %790
  %795 = load i32, i32* %2, align 4
  %796 = load i32, i32* %3, align 4
  %797 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %796
  %798 = load i32, i32* %797, align 4
  %799 = mul nsw i32 1, %798
  %800 = add nsw i32 %795, %799
  store i32 %800, i32* %2, align 4
  br label %801

801:                                              ; preds = %794, %790, %786
  %802 = load i32, i32* %4, align 4
  %803 = sdiv i32 %802, 2
  store i32 %803, i32* %4, align 4
  %804 = load i32, i32* %5, align 4
  %805 = sdiv i32 %804, 2
  store i32 %805, i32* %5, align 4
  %806 = load i32, i32* %3, align 4
  %807 = add nsw i32 %806, 1
  store i32 %807, i32* %3, align 4
  br label %783, !llvm.loop !27

808:                                              ; preds = %783
  %809 = load i32, i32* %2, align 4
  %810 = icmp ne i32 %809, 0
  br i1 %810, label %811, label %1115

811:                                              ; preds = %808
  %812 = load i32, i32* %30, align 4
  store i32 %812, i32* %31, align 4
  %813 = load i32, i32* %28, align 4
  store i32 %813, i32* %32, align 4
  store i32 0, i32* %33, align 4
  br label %814

814:                                              ; preds = %1110, %811
  %815 = load i32, i32* %32, align 4
  %816 = icmp ne i32 %815, 0
  br i1 %816, label %817, label %1112

817:                                              ; preds = %814
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %818 = load i32, i32* %32, align 4
  store i32 %818, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %819

819:                                              ; preds = %837, %817
  %820 = load i32, i32* %3, align 4
  %821 = icmp slt i32 %820, 16
  br i1 %821, label %822, label %844

822:                                              ; preds = %819
  %823 = load i32, i32* %4, align 4
  %824 = srem i32 %823, 2
  %825 = icmp ne i32 %824, 0
  br i1 %825, label %826, label %837

826:                                              ; preds = %822
  %827 = load i32, i32* %5, align 4
  %828 = srem i32 %827, 2
  %829 = icmp ne i32 %828, 0
  br i1 %829, label %830, label %837

830:                                              ; preds = %826
  %831 = load i32, i32* %2, align 4
  %832 = load i32, i32* %3, align 4
  %833 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %832
  %834 = load i32, i32* %833, align 4
  %835 = mul nsw i32 1, %834
  %836 = add nsw i32 %831, %835
  store i32 %836, i32* %2, align 4
  br label %837

837:                                              ; preds = %830, %826, %822
  %838 = load i32, i32* %4, align 4
  %839 = sdiv i32 %838, 2
  store i32 %839, i32* %4, align 4
  %840 = load i32, i32* %5, align 4
  %841 = sdiv i32 %840, 2
  store i32 %841, i32* %5, align 4
  %842 = load i32, i32* %3, align 4
  %843 = add nsw i32 %842, 1
  store i32 %843, i32* %3, align 4
  br label %819, !llvm.loop !28

844:                                              ; preds = %819
  %845 = load i32, i32* %2, align 4
  %846 = icmp ne i32 %845, 0
  br i1 %846, label %847, label %959

847:                                              ; preds = %844
  %848 = load i32, i32* %33, align 4
  store i32 %848, i32* %34, align 4
  %849 = load i32, i32* %31, align 4
  store i32 %849, i32* %35, align 4
  br label %850

850:                                              ; preds = %953, %847
  %851 = load i32, i32* %35, align 4
  %852 = icmp ne i32 %851, 0
  br i1 %852, label %853, label %956

853:                                              ; preds = %850
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %854 = load i32, i32* %34, align 4
  store i32 %854, i32* %4, align 4
  %855 = load i32, i32* %35, align 4
  store i32 %855, i32* %5, align 4
  br label %856

856:                                              ; preds = %887, %853
  %857 = load i32, i32* %3, align 4
  %858 = icmp slt i32 %857, 16
  br i1 %858, label %859, label %894

859:                                              ; preds = %856
  %860 = load i32, i32* %4, align 4
  %861 = srem i32 %860, 2
  %862 = icmp ne i32 %861, 0
  br i1 %862, label %863, label %875

863:                                              ; preds = %859
  %864 = load i32, i32* %5, align 4
  %865 = srem i32 %864, 2
  %866 = icmp eq i32 %865, 0
  br i1 %866, label %867, label %874

867:                                              ; preds = %863
  %868 = load i32, i32* %2, align 4
  %869 = load i32, i32* %3, align 4
  %870 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %869
  %871 = load i32, i32* %870, align 4
  %872 = mul nsw i32 1, %871
  %873 = add nsw i32 %868, %872
  store i32 %873, i32* %2, align 4
  br label %874

874:                                              ; preds = %867, %863
  br label %887

875:                                              ; preds = %859
  %876 = load i32, i32* %5, align 4
  %877 = srem i32 %876, 2
  %878 = icmp ne i32 %877, 0
  br i1 %878, label %879, label %886

879:                                              ; preds = %875
  %880 = load i32, i32* %2, align 4
  %881 = load i32, i32* %3, align 4
  %882 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %881
  %883 = load i32, i32* %882, align 4
  %884 = mul nsw i32 1, %883
  %885 = add nsw i32 %880, %884
  store i32 %885, i32* %2, align 4
  br label %886

886:                                              ; preds = %879, %875
  br label %887

887:                                              ; preds = %886, %874
  %888 = load i32, i32* %4, align 4
  %889 = sdiv i32 %888, 2
  store i32 %889, i32* %4, align 4
  %890 = load i32, i32* %5, align 4
  %891 = sdiv i32 %890, 2
  store i32 %891, i32* %5, align 4
  %892 = load i32, i32* %3, align 4
  %893 = add nsw i32 %892, 1
  store i32 %893, i32* %3, align 4
  br label %856, !llvm.loop !29

894:                                              ; preds = %856
  %895 = load i32, i32* %2, align 4
  store i32 %895, i32* %36, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %896 = load i32, i32* %34, align 4
  store i32 %896, i32* %4, align 4
  %897 = load i32, i32* %35, align 4
  store i32 %897, i32* %5, align 4
  br label %898

898:                                              ; preds = %916, %894
  %899 = load i32, i32* %3, align 4
  %900 = icmp slt i32 %899, 16
  br i1 %900, label %901, label %923

901:                                              ; preds = %898
  %902 = load i32, i32* %4, align 4
  %903 = srem i32 %902, 2
  %904 = icmp ne i32 %903, 0
  br i1 %904, label %905, label %916

905:                                              ; preds = %901
  %906 = load i32, i32* %5, align 4
  %907 = srem i32 %906, 2
  %908 = icmp ne i32 %907, 0
  br i1 %908, label %909, label %916

909:                                              ; preds = %905
  %910 = load i32, i32* %2, align 4
  %911 = load i32, i32* %3, align 4
  %912 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %911
  %913 = load i32, i32* %912, align 4
  %914 = mul nsw i32 1, %913
  %915 = add nsw i32 %910, %914
  store i32 %915, i32* %2, align 4
  br label %916

916:                                              ; preds = %909, %905, %901
  %917 = load i32, i32* %4, align 4
  %918 = sdiv i32 %917, 2
  store i32 %918, i32* %4, align 4
  %919 = load i32, i32* %5, align 4
  %920 = sdiv i32 %919, 2
  store i32 %920, i32* %5, align 4
  %921 = load i32, i32* %3, align 4
  %922 = add nsw i32 %921, 1
  store i32 %922, i32* %3, align 4
  br label %898, !llvm.loop !30

923:                                              ; preds = %898
  %924 = load i32, i32* %2, align 4
  store i32 %924, i32* %35, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %925 = load i32, i32* %35, align 4
  %926 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %927 = mul nsw i32 %925, %926
  store i32 %927, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %928

928:                                              ; preds = %946, %923
  %929 = load i32, i32* %3, align 4
  %930 = icmp slt i32 %929, 16
  br i1 %930, label %931, label %953

931:                                              ; preds = %928
  %932 = load i32, i32* %4, align 4
  %933 = srem i32 %932, 2
  %934 = icmp ne i32 %933, 0
  br i1 %934, label %935, label %946

935:                                              ; preds = %931
  %936 = load i32, i32* %5, align 4
  %937 = srem i32 %936, 2
  %938 = icmp ne i32 %937, 0
  br i1 %938, label %939, label %946

939:                                              ; preds = %935
  %940 = load i32, i32* %2, align 4
  %941 = load i32, i32* %3, align 4
  %942 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %941
  %943 = load i32, i32* %942, align 4
  %944 = mul nsw i32 1, %943
  %945 = add nsw i32 %940, %944
  store i32 %945, i32* %2, align 4
  br label %946

946:                                              ; preds = %939, %935, %931
  %947 = load i32, i32* %4, align 4
  %948 = sdiv i32 %947, 2
  store i32 %948, i32* %4, align 4
  %949 = load i32, i32* %5, align 4
  %950 = sdiv i32 %949, 2
  store i32 %950, i32* %5, align 4
  %951 = load i32, i32* %3, align 4
  %952 = add nsw i32 %951, 1
  store i32 %952, i32* %3, align 4
  br label %928, !llvm.loop !31

953:                                              ; preds = %928
  %954 = load i32, i32* %2, align 4
  store i32 %954, i32* %35, align 4
  %955 = load i32, i32* %36, align 4
  store i32 %955, i32* %34, align 4
  br label %850, !llvm.loop !32

956:                                              ; preds = %850
  %957 = load i32, i32* %34, align 4
  store i32 %957, i32* %2, align 4
  %958 = load i32, i32* %2, align 4
  store i32 %958, i32* %33, align 4
  br label %959

959:                                              ; preds = %956, %844
  %960 = load i32, i32* %31, align 4
  store i32 %960, i32* %37, align 4
  %961 = load i32, i32* %31, align 4
  store i32 %961, i32* %38, align 4
  br label %962

962:                                              ; preds = %1065, %959
  %963 = load i32, i32* %38, align 4
  %964 = icmp ne i32 %963, 0
  br i1 %964, label %965, label %1068

965:                                              ; preds = %962
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %966 = load i32, i32* %37, align 4
  store i32 %966, i32* %4, align 4
  %967 = load i32, i32* %38, align 4
  store i32 %967, i32* %5, align 4
  br label %968

968:                                              ; preds = %999, %965
  %969 = load i32, i32* %3, align 4
  %970 = icmp slt i32 %969, 16
  br i1 %970, label %971, label %1006

971:                                              ; preds = %968
  %972 = load i32, i32* %4, align 4
  %973 = srem i32 %972, 2
  %974 = icmp ne i32 %973, 0
  br i1 %974, label %975, label %987

975:                                              ; preds = %971
  %976 = load i32, i32* %5, align 4
  %977 = srem i32 %976, 2
  %978 = icmp eq i32 %977, 0
  br i1 %978, label %979, label %986

979:                                              ; preds = %975
  %980 = load i32, i32* %2, align 4
  %981 = load i32, i32* %3, align 4
  %982 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %981
  %983 = load i32, i32* %982, align 4
  %984 = mul nsw i32 1, %983
  %985 = add nsw i32 %980, %984
  store i32 %985, i32* %2, align 4
  br label %986

986:                                              ; preds = %979, %975
  br label %999

987:                                              ; preds = %971
  %988 = load i32, i32* %5, align 4
  %989 = srem i32 %988, 2
  %990 = icmp ne i32 %989, 0
  br i1 %990, label %991, label %998

991:                                              ; preds = %987
  %992 = load i32, i32* %2, align 4
  %993 = load i32, i32* %3, align 4
  %994 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %993
  %995 = load i32, i32* %994, align 4
  %996 = mul nsw i32 1, %995
  %997 = add nsw i32 %992, %996
  store i32 %997, i32* %2, align 4
  br label %998

998:                                              ; preds = %991, %987
  br label %999

999:                                              ; preds = %998, %986
  %1000 = load i32, i32* %4, align 4
  %1001 = sdiv i32 %1000, 2
  store i32 %1001, i32* %4, align 4
  %1002 = load i32, i32* %5, align 4
  %1003 = sdiv i32 %1002, 2
  store i32 %1003, i32* %5, align 4
  %1004 = load i32, i32* %3, align 4
  %1005 = add nsw i32 %1004, 1
  store i32 %1005, i32* %3, align 4
  br label %968, !llvm.loop !33

1006:                                             ; preds = %968
  %1007 = load i32, i32* %2, align 4
  store i32 %1007, i32* %39, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1008 = load i32, i32* %37, align 4
  store i32 %1008, i32* %4, align 4
  %1009 = load i32, i32* %38, align 4
  store i32 %1009, i32* %5, align 4
  br label %1010

1010:                                             ; preds = %1028, %1006
  %1011 = load i32, i32* %3, align 4
  %1012 = icmp slt i32 %1011, 16
  br i1 %1012, label %1013, label %1035

1013:                                             ; preds = %1010
  %1014 = load i32, i32* %4, align 4
  %1015 = srem i32 %1014, 2
  %1016 = icmp ne i32 %1015, 0
  br i1 %1016, label %1017, label %1028

1017:                                             ; preds = %1013
  %1018 = load i32, i32* %5, align 4
  %1019 = srem i32 %1018, 2
  %1020 = icmp ne i32 %1019, 0
  br i1 %1020, label %1021, label %1028

1021:                                             ; preds = %1017
  %1022 = load i32, i32* %2, align 4
  %1023 = load i32, i32* %3, align 4
  %1024 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1023
  %1025 = load i32, i32* %1024, align 4
  %1026 = mul nsw i32 1, %1025
  %1027 = add nsw i32 %1022, %1026
  store i32 %1027, i32* %2, align 4
  br label %1028

1028:                                             ; preds = %1021, %1017, %1013
  %1029 = load i32, i32* %4, align 4
  %1030 = sdiv i32 %1029, 2
  store i32 %1030, i32* %4, align 4
  %1031 = load i32, i32* %5, align 4
  %1032 = sdiv i32 %1031, 2
  store i32 %1032, i32* %5, align 4
  %1033 = load i32, i32* %3, align 4
  %1034 = add nsw i32 %1033, 1
  store i32 %1034, i32* %3, align 4
  br label %1010, !llvm.loop !34

1035:                                             ; preds = %1010
  %1036 = load i32, i32* %2, align 4
  store i32 %1036, i32* %38, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1037 = load i32, i32* %38, align 4
  %1038 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %1039 = mul nsw i32 %1037, %1038
  store i32 %1039, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %1040

1040:                                             ; preds = %1058, %1035
  %1041 = load i32, i32* %3, align 4
  %1042 = icmp slt i32 %1041, 16
  br i1 %1042, label %1043, label %1065

1043:                                             ; preds = %1040
  %1044 = load i32, i32* %4, align 4
  %1045 = srem i32 %1044, 2
  %1046 = icmp ne i32 %1045, 0
  br i1 %1046, label %1047, label %1058

1047:                                             ; preds = %1043
  %1048 = load i32, i32* %5, align 4
  %1049 = srem i32 %1048, 2
  %1050 = icmp ne i32 %1049, 0
  br i1 %1050, label %1051, label %1058

1051:                                             ; preds = %1047
  %1052 = load i32, i32* %2, align 4
  %1053 = load i32, i32* %3, align 4
  %1054 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1053
  %1055 = load i32, i32* %1054, align 4
  %1056 = mul nsw i32 1, %1055
  %1057 = add nsw i32 %1052, %1056
  store i32 %1057, i32* %2, align 4
  br label %1058

1058:                                             ; preds = %1051, %1047, %1043
  %1059 = load i32, i32* %4, align 4
  %1060 = sdiv i32 %1059, 2
  store i32 %1060, i32* %4, align 4
  %1061 = load i32, i32* %5, align 4
  %1062 = sdiv i32 %1061, 2
  store i32 %1062, i32* %5, align 4
  %1063 = load i32, i32* %3, align 4
  %1064 = add nsw i32 %1063, 1
  store i32 %1064, i32* %3, align 4
  br label %1040, !llvm.loop !35

1065:                                             ; preds = %1040
  %1066 = load i32, i32* %2, align 4
  store i32 %1066, i32* %38, align 4
  %1067 = load i32, i32* %39, align 4
  store i32 %1067, i32* %37, align 4
  br label %962, !llvm.loop !36

1068:                                             ; preds = %962
  %1069 = load i32, i32* %37, align 4
  store i32 %1069, i32* %2, align 4
  %1070 = load i32, i32* %2, align 4
  store i32 %1070, i32* %31, align 4
  %1071 = load i32, i32* %32, align 4
  store i32 %1071, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %1072 = load i32, i32* %5, align 4
  %1073 = icmp sge i32 %1072, 15
  br i1 %1073, label %1074, label %1080

1074:                                             ; preds = %1068
  %1075 = load i32, i32* %4, align 4
  %1076 = icmp slt i32 %1075, 0
  br i1 %1076, label %1077, label %1078

1077:                                             ; preds = %1074
  store i32 65535, i32* %2, align 4
  br label %1079

1078:                                             ; preds = %1074
  store i32 0, i32* %2, align 4
  br label %1079

1079:                                             ; preds = %1078, %1077
  br label %1110

1080:                                             ; preds = %1068
  %1081 = load i32, i32* %5, align 4
  %1082 = icmp sgt i32 %1081, 0
  br i1 %1082, label %1083, label %1107

1083:                                             ; preds = %1080
  %1084 = load i32, i32* %4, align 4
  %1085 = icmp sgt i32 %1084, 32767
  br i1 %1085, label %1086, label %1100

1086:                                             ; preds = %1083
  %1087 = load i32, i32* %4, align 4
  %1088 = load i32, i32* %5, align 4
  %1089 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1088
  %1090 = load i32, i32* %1089, align 4
  %1091 = sdiv i32 %1087, %1090
  store i32 %1091, i32* %4, align 4
  %1092 = load i32, i32* %4, align 4
  %1093 = add nsw i32 %1092, 65536
  %1094 = load i32, i32* %5, align 4
  %1095 = sub nsw i32 15, %1094
  %1096 = add nsw i32 %1095, 1
  %1097 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1096
  %1098 = load i32, i32* %1097, align 4
  %1099 = sub nsw i32 %1093, %1098
  store i32 %1099, i32* %2, align 4
  br label %1106

1100:                                             ; preds = %1083
  %1101 = load i32, i32* %4, align 4
  %1102 = load i32, i32* %5, align 4
  %1103 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1102
  %1104 = load i32, i32* %1103, align 4
  %1105 = sdiv i32 %1101, %1104
  store i32 %1105, i32* %2, align 4
  br label %1106

1106:                                             ; preds = %1100, %1086
  br label %1109

1107:                                             ; preds = %1080
  %1108 = load i32, i32* %4, align 4
  store i32 %1108, i32* %2, align 4
  br label %1109

1109:                                             ; preds = %1107, %1106
  br label %1110

1110:                                             ; preds = %1109, %1079
  %1111 = load i32, i32* %2, align 4
  store i32 %1111, i32* %32, align 4
  br label %814, !llvm.loop !37

1112:                                             ; preds = %814
  %1113 = load i32, i32* %33, align 4
  store i32 %1113, i32* %2, align 4
  %1114 = load i32, i32* %2, align 4
  store i32 %1114, i32* %30, align 4
  br label %1115

1115:                                             ; preds = %1112, %808
  %1116 = load i32, i32* %28, align 4
  store i32 %1116, i32* %40, align 4
  %1117 = load i32, i32* %28, align 4
  store i32 %1117, i32* %41, align 4
  store i32 0, i32* %42, align 4
  br label %1118

1118:                                             ; preds = %1414, %1115
  %1119 = load i32, i32* %41, align 4
  %1120 = icmp ne i32 %1119, 0
  br i1 %1120, label %1121, label %1416

1121:                                             ; preds = %1118
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1122 = load i32, i32* %41, align 4
  store i32 %1122, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %1123

1123:                                             ; preds = %1141, %1121
  %1124 = load i32, i32* %3, align 4
  %1125 = icmp slt i32 %1124, 16
  br i1 %1125, label %1126, label %1148

1126:                                             ; preds = %1123
  %1127 = load i32, i32* %4, align 4
  %1128 = srem i32 %1127, 2
  %1129 = icmp ne i32 %1128, 0
  br i1 %1129, label %1130, label %1141

1130:                                             ; preds = %1126
  %1131 = load i32, i32* %5, align 4
  %1132 = srem i32 %1131, 2
  %1133 = icmp ne i32 %1132, 0
  br i1 %1133, label %1134, label %1141

1134:                                             ; preds = %1130
  %1135 = load i32, i32* %2, align 4
  %1136 = load i32, i32* %3, align 4
  %1137 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1136
  %1138 = load i32, i32* %1137, align 4
  %1139 = mul nsw i32 1, %1138
  %1140 = add nsw i32 %1135, %1139
  store i32 %1140, i32* %2, align 4
  br label %1141

1141:                                             ; preds = %1134, %1130, %1126
  %1142 = load i32, i32* %4, align 4
  %1143 = sdiv i32 %1142, 2
  store i32 %1143, i32* %4, align 4
  %1144 = load i32, i32* %5, align 4
  %1145 = sdiv i32 %1144, 2
  store i32 %1145, i32* %5, align 4
  %1146 = load i32, i32* %3, align 4
  %1147 = add nsw i32 %1146, 1
  store i32 %1147, i32* %3, align 4
  br label %1123, !llvm.loop !38

1148:                                             ; preds = %1123
  %1149 = load i32, i32* %2, align 4
  %1150 = icmp ne i32 %1149, 0
  br i1 %1150, label %1151, label %1263

1151:                                             ; preds = %1148
  %1152 = load i32, i32* %42, align 4
  store i32 %1152, i32* %43, align 4
  %1153 = load i32, i32* %40, align 4
  store i32 %1153, i32* %44, align 4
  br label %1154

1154:                                             ; preds = %1257, %1151
  %1155 = load i32, i32* %44, align 4
  %1156 = icmp ne i32 %1155, 0
  br i1 %1156, label %1157, label %1260

1157:                                             ; preds = %1154
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1158 = load i32, i32* %43, align 4
  store i32 %1158, i32* %4, align 4
  %1159 = load i32, i32* %44, align 4
  store i32 %1159, i32* %5, align 4
  br label %1160

1160:                                             ; preds = %1191, %1157
  %1161 = load i32, i32* %3, align 4
  %1162 = icmp slt i32 %1161, 16
  br i1 %1162, label %1163, label %1198

1163:                                             ; preds = %1160
  %1164 = load i32, i32* %4, align 4
  %1165 = srem i32 %1164, 2
  %1166 = icmp ne i32 %1165, 0
  br i1 %1166, label %1167, label %1179

1167:                                             ; preds = %1163
  %1168 = load i32, i32* %5, align 4
  %1169 = srem i32 %1168, 2
  %1170 = icmp eq i32 %1169, 0
  br i1 %1170, label %1171, label %1178

1171:                                             ; preds = %1167
  %1172 = load i32, i32* %2, align 4
  %1173 = load i32, i32* %3, align 4
  %1174 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1173
  %1175 = load i32, i32* %1174, align 4
  %1176 = mul nsw i32 1, %1175
  %1177 = add nsw i32 %1172, %1176
  store i32 %1177, i32* %2, align 4
  br label %1178

1178:                                             ; preds = %1171, %1167
  br label %1191

1179:                                             ; preds = %1163
  %1180 = load i32, i32* %5, align 4
  %1181 = srem i32 %1180, 2
  %1182 = icmp ne i32 %1181, 0
  br i1 %1182, label %1183, label %1190

1183:                                             ; preds = %1179
  %1184 = load i32, i32* %2, align 4
  %1185 = load i32, i32* %3, align 4
  %1186 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1185
  %1187 = load i32, i32* %1186, align 4
  %1188 = mul nsw i32 1, %1187
  %1189 = add nsw i32 %1184, %1188
  store i32 %1189, i32* %2, align 4
  br label %1190

1190:                                             ; preds = %1183, %1179
  br label %1191

1191:                                             ; preds = %1190, %1178
  %1192 = load i32, i32* %4, align 4
  %1193 = sdiv i32 %1192, 2
  store i32 %1193, i32* %4, align 4
  %1194 = load i32, i32* %5, align 4
  %1195 = sdiv i32 %1194, 2
  store i32 %1195, i32* %5, align 4
  %1196 = load i32, i32* %3, align 4
  %1197 = add nsw i32 %1196, 1
  store i32 %1197, i32* %3, align 4
  br label %1160, !llvm.loop !39

1198:                                             ; preds = %1160
  %1199 = load i32, i32* %2, align 4
  store i32 %1199, i32* %45, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1200 = load i32, i32* %43, align 4
  store i32 %1200, i32* %4, align 4
  %1201 = load i32, i32* %44, align 4
  store i32 %1201, i32* %5, align 4
  br label %1202

1202:                                             ; preds = %1220, %1198
  %1203 = load i32, i32* %3, align 4
  %1204 = icmp slt i32 %1203, 16
  br i1 %1204, label %1205, label %1227

1205:                                             ; preds = %1202
  %1206 = load i32, i32* %4, align 4
  %1207 = srem i32 %1206, 2
  %1208 = icmp ne i32 %1207, 0
  br i1 %1208, label %1209, label %1220

1209:                                             ; preds = %1205
  %1210 = load i32, i32* %5, align 4
  %1211 = srem i32 %1210, 2
  %1212 = icmp ne i32 %1211, 0
  br i1 %1212, label %1213, label %1220

1213:                                             ; preds = %1209
  %1214 = load i32, i32* %2, align 4
  %1215 = load i32, i32* %3, align 4
  %1216 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1215
  %1217 = load i32, i32* %1216, align 4
  %1218 = mul nsw i32 1, %1217
  %1219 = add nsw i32 %1214, %1218
  store i32 %1219, i32* %2, align 4
  br label %1220

1220:                                             ; preds = %1213, %1209, %1205
  %1221 = load i32, i32* %4, align 4
  %1222 = sdiv i32 %1221, 2
  store i32 %1222, i32* %4, align 4
  %1223 = load i32, i32* %5, align 4
  %1224 = sdiv i32 %1223, 2
  store i32 %1224, i32* %5, align 4
  %1225 = load i32, i32* %3, align 4
  %1226 = add nsw i32 %1225, 1
  store i32 %1226, i32* %3, align 4
  br label %1202, !llvm.loop !40

1227:                                             ; preds = %1202
  %1228 = load i32, i32* %2, align 4
  store i32 %1228, i32* %44, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1229 = load i32, i32* %44, align 4
  %1230 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %1231 = mul nsw i32 %1229, %1230
  store i32 %1231, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %1232

1232:                                             ; preds = %1250, %1227
  %1233 = load i32, i32* %3, align 4
  %1234 = icmp slt i32 %1233, 16
  br i1 %1234, label %1235, label %1257

1235:                                             ; preds = %1232
  %1236 = load i32, i32* %4, align 4
  %1237 = srem i32 %1236, 2
  %1238 = icmp ne i32 %1237, 0
  br i1 %1238, label %1239, label %1250

1239:                                             ; preds = %1235
  %1240 = load i32, i32* %5, align 4
  %1241 = srem i32 %1240, 2
  %1242 = icmp ne i32 %1241, 0
  br i1 %1242, label %1243, label %1250

1243:                                             ; preds = %1239
  %1244 = load i32, i32* %2, align 4
  %1245 = load i32, i32* %3, align 4
  %1246 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1245
  %1247 = load i32, i32* %1246, align 4
  %1248 = mul nsw i32 1, %1247
  %1249 = add nsw i32 %1244, %1248
  store i32 %1249, i32* %2, align 4
  br label %1250

1250:                                             ; preds = %1243, %1239, %1235
  %1251 = load i32, i32* %4, align 4
  %1252 = sdiv i32 %1251, 2
  store i32 %1252, i32* %4, align 4
  %1253 = load i32, i32* %5, align 4
  %1254 = sdiv i32 %1253, 2
  store i32 %1254, i32* %5, align 4
  %1255 = load i32, i32* %3, align 4
  %1256 = add nsw i32 %1255, 1
  store i32 %1256, i32* %3, align 4
  br label %1232, !llvm.loop !41

1257:                                             ; preds = %1232
  %1258 = load i32, i32* %2, align 4
  store i32 %1258, i32* %44, align 4
  %1259 = load i32, i32* %45, align 4
  store i32 %1259, i32* %43, align 4
  br label %1154, !llvm.loop !42

1260:                                             ; preds = %1154
  %1261 = load i32, i32* %43, align 4
  store i32 %1261, i32* %2, align 4
  %1262 = load i32, i32* %2, align 4
  store i32 %1262, i32* %42, align 4
  br label %1263

1263:                                             ; preds = %1260, %1148
  %1264 = load i32, i32* %40, align 4
  store i32 %1264, i32* %46, align 4
  %1265 = load i32, i32* %40, align 4
  store i32 %1265, i32* %47, align 4
  br label %1266

1266:                                             ; preds = %1369, %1263
  %1267 = load i32, i32* %47, align 4
  %1268 = icmp ne i32 %1267, 0
  br i1 %1268, label %1269, label %1372

1269:                                             ; preds = %1266
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1270 = load i32, i32* %46, align 4
  store i32 %1270, i32* %4, align 4
  %1271 = load i32, i32* %47, align 4
  store i32 %1271, i32* %5, align 4
  br label %1272

1272:                                             ; preds = %1303, %1269
  %1273 = load i32, i32* %3, align 4
  %1274 = icmp slt i32 %1273, 16
  br i1 %1274, label %1275, label %1310

1275:                                             ; preds = %1272
  %1276 = load i32, i32* %4, align 4
  %1277 = srem i32 %1276, 2
  %1278 = icmp ne i32 %1277, 0
  br i1 %1278, label %1279, label %1291

1279:                                             ; preds = %1275
  %1280 = load i32, i32* %5, align 4
  %1281 = srem i32 %1280, 2
  %1282 = icmp eq i32 %1281, 0
  br i1 %1282, label %1283, label %1290

1283:                                             ; preds = %1279
  %1284 = load i32, i32* %2, align 4
  %1285 = load i32, i32* %3, align 4
  %1286 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1285
  %1287 = load i32, i32* %1286, align 4
  %1288 = mul nsw i32 1, %1287
  %1289 = add nsw i32 %1284, %1288
  store i32 %1289, i32* %2, align 4
  br label %1290

1290:                                             ; preds = %1283, %1279
  br label %1303

1291:                                             ; preds = %1275
  %1292 = load i32, i32* %5, align 4
  %1293 = srem i32 %1292, 2
  %1294 = icmp ne i32 %1293, 0
  br i1 %1294, label %1295, label %1302

1295:                                             ; preds = %1291
  %1296 = load i32, i32* %2, align 4
  %1297 = load i32, i32* %3, align 4
  %1298 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1297
  %1299 = load i32, i32* %1298, align 4
  %1300 = mul nsw i32 1, %1299
  %1301 = add nsw i32 %1296, %1300
  store i32 %1301, i32* %2, align 4
  br label %1302

1302:                                             ; preds = %1295, %1291
  br label %1303

1303:                                             ; preds = %1302, %1290
  %1304 = load i32, i32* %4, align 4
  %1305 = sdiv i32 %1304, 2
  store i32 %1305, i32* %4, align 4
  %1306 = load i32, i32* %5, align 4
  %1307 = sdiv i32 %1306, 2
  store i32 %1307, i32* %5, align 4
  %1308 = load i32, i32* %3, align 4
  %1309 = add nsw i32 %1308, 1
  store i32 %1309, i32* %3, align 4
  br label %1272, !llvm.loop !43

1310:                                             ; preds = %1272
  %1311 = load i32, i32* %2, align 4
  store i32 %1311, i32* %48, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1312 = load i32, i32* %46, align 4
  store i32 %1312, i32* %4, align 4
  %1313 = load i32, i32* %47, align 4
  store i32 %1313, i32* %5, align 4
  br label %1314

1314:                                             ; preds = %1332, %1310
  %1315 = load i32, i32* %3, align 4
  %1316 = icmp slt i32 %1315, 16
  br i1 %1316, label %1317, label %1339

1317:                                             ; preds = %1314
  %1318 = load i32, i32* %4, align 4
  %1319 = srem i32 %1318, 2
  %1320 = icmp ne i32 %1319, 0
  br i1 %1320, label %1321, label %1332

1321:                                             ; preds = %1317
  %1322 = load i32, i32* %5, align 4
  %1323 = srem i32 %1322, 2
  %1324 = icmp ne i32 %1323, 0
  br i1 %1324, label %1325, label %1332

1325:                                             ; preds = %1321
  %1326 = load i32, i32* %2, align 4
  %1327 = load i32, i32* %3, align 4
  %1328 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1327
  %1329 = load i32, i32* %1328, align 4
  %1330 = mul nsw i32 1, %1329
  %1331 = add nsw i32 %1326, %1330
  store i32 %1331, i32* %2, align 4
  br label %1332

1332:                                             ; preds = %1325, %1321, %1317
  %1333 = load i32, i32* %4, align 4
  %1334 = sdiv i32 %1333, 2
  store i32 %1334, i32* %4, align 4
  %1335 = load i32, i32* %5, align 4
  %1336 = sdiv i32 %1335, 2
  store i32 %1336, i32* %5, align 4
  %1337 = load i32, i32* %3, align 4
  %1338 = add nsw i32 %1337, 1
  store i32 %1338, i32* %3, align 4
  br label %1314, !llvm.loop !44

1339:                                             ; preds = %1314
  %1340 = load i32, i32* %2, align 4
  store i32 %1340, i32* %47, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1341 = load i32, i32* %47, align 4
  %1342 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %1343 = mul nsw i32 %1341, %1342
  store i32 %1343, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %1344

1344:                                             ; preds = %1362, %1339
  %1345 = load i32, i32* %3, align 4
  %1346 = icmp slt i32 %1345, 16
  br i1 %1346, label %1347, label %1369

1347:                                             ; preds = %1344
  %1348 = load i32, i32* %4, align 4
  %1349 = srem i32 %1348, 2
  %1350 = icmp ne i32 %1349, 0
  br i1 %1350, label %1351, label %1362

1351:                                             ; preds = %1347
  %1352 = load i32, i32* %5, align 4
  %1353 = srem i32 %1352, 2
  %1354 = icmp ne i32 %1353, 0
  br i1 %1354, label %1355, label %1362

1355:                                             ; preds = %1351
  %1356 = load i32, i32* %2, align 4
  %1357 = load i32, i32* %3, align 4
  %1358 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1357
  %1359 = load i32, i32* %1358, align 4
  %1360 = mul nsw i32 1, %1359
  %1361 = add nsw i32 %1356, %1360
  store i32 %1361, i32* %2, align 4
  br label %1362

1362:                                             ; preds = %1355, %1351, %1347
  %1363 = load i32, i32* %4, align 4
  %1364 = sdiv i32 %1363, 2
  store i32 %1364, i32* %4, align 4
  %1365 = load i32, i32* %5, align 4
  %1366 = sdiv i32 %1365, 2
  store i32 %1366, i32* %5, align 4
  %1367 = load i32, i32* %3, align 4
  %1368 = add nsw i32 %1367, 1
  store i32 %1368, i32* %3, align 4
  br label %1344, !llvm.loop !45

1369:                                             ; preds = %1344
  %1370 = load i32, i32* %2, align 4
  store i32 %1370, i32* %47, align 4
  %1371 = load i32, i32* %48, align 4
  store i32 %1371, i32* %46, align 4
  br label %1266, !llvm.loop !46

1372:                                             ; preds = %1266
  %1373 = load i32, i32* %46, align 4
  store i32 %1373, i32* %2, align 4
  %1374 = load i32, i32* %2, align 4
  store i32 %1374, i32* %40, align 4
  %1375 = load i32, i32* %41, align 4
  store i32 %1375, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %1376 = load i32, i32* %5, align 4
  %1377 = icmp sge i32 %1376, 15
  br i1 %1377, label %1378, label %1384

1378:                                             ; preds = %1372
  %1379 = load i32, i32* %4, align 4
  %1380 = icmp slt i32 %1379, 0
  br i1 %1380, label %1381, label %1382

1381:                                             ; preds = %1378
  store i32 65535, i32* %2, align 4
  br label %1383

1382:                                             ; preds = %1378
  store i32 0, i32* %2, align 4
  br label %1383

1383:                                             ; preds = %1382, %1381
  br label %1414

1384:                                             ; preds = %1372
  %1385 = load i32, i32* %5, align 4
  %1386 = icmp sgt i32 %1385, 0
  br i1 %1386, label %1387, label %1411

1387:                                             ; preds = %1384
  %1388 = load i32, i32* %4, align 4
  %1389 = icmp sgt i32 %1388, 32767
  br i1 %1389, label %1390, label %1404

1390:                                             ; preds = %1387
  %1391 = load i32, i32* %4, align 4
  %1392 = load i32, i32* %5, align 4
  %1393 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1392
  %1394 = load i32, i32* %1393, align 4
  %1395 = sdiv i32 %1391, %1394
  store i32 %1395, i32* %4, align 4
  %1396 = load i32, i32* %4, align 4
  %1397 = add nsw i32 %1396, 65536
  %1398 = load i32, i32* %5, align 4
  %1399 = sub nsw i32 15, %1398
  %1400 = add nsw i32 %1399, 1
  %1401 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1400
  %1402 = load i32, i32* %1401, align 4
  %1403 = sub nsw i32 %1397, %1402
  store i32 %1403, i32* %2, align 4
  br label %1410

1404:                                             ; preds = %1387
  %1405 = load i32, i32* %4, align 4
  %1406 = load i32, i32* %5, align 4
  %1407 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1406
  %1408 = load i32, i32* %1407, align 4
  %1409 = sdiv i32 %1405, %1408
  store i32 %1409, i32* %2, align 4
  br label %1410

1410:                                             ; preds = %1404, %1390
  br label %1413

1411:                                             ; preds = %1384
  %1412 = load i32, i32* %4, align 4
  store i32 %1412, i32* %2, align 4
  br label %1413

1413:                                             ; preds = %1411, %1410
  br label %1414

1414:                                             ; preds = %1413, %1383
  %1415 = load i32, i32* %2, align 4
  store i32 %1415, i32* %41, align 4
  br label %1118, !llvm.loop !47

1416:                                             ; preds = %1118
  %1417 = load i32, i32* %42, align 4
  store i32 %1417, i32* %2, align 4
  %1418 = load i32, i32* %2, align 4
  store i32 %1418, i32* %28, align 4
  %1419 = load i32, i32* %29, align 4
  store i32 %1419, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %1420 = load i32, i32* %5, align 4
  %1421 = icmp sge i32 %1420, 15
  br i1 %1421, label %1422, label %1428

1422:                                             ; preds = %1416
  %1423 = load i32, i32* %4, align 4
  %1424 = icmp slt i32 %1423, 0
  br i1 %1424, label %1425, label %1426

1425:                                             ; preds = %1422
  store i32 65535, i32* %2, align 4
  br label %1427

1426:                                             ; preds = %1422
  store i32 0, i32* %2, align 4
  br label %1427

1427:                                             ; preds = %1426, %1425
  br label %1458

1428:                                             ; preds = %1416
  %1429 = load i32, i32* %5, align 4
  %1430 = icmp sgt i32 %1429, 0
  br i1 %1430, label %1431, label %1455

1431:                                             ; preds = %1428
  %1432 = load i32, i32* %4, align 4
  %1433 = icmp sgt i32 %1432, 32767
  br i1 %1433, label %1434, label %1448

1434:                                             ; preds = %1431
  %1435 = load i32, i32* %4, align 4
  %1436 = load i32, i32* %5, align 4
  %1437 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1436
  %1438 = load i32, i32* %1437, align 4
  %1439 = sdiv i32 %1435, %1438
  store i32 %1439, i32* %4, align 4
  %1440 = load i32, i32* %4, align 4
  %1441 = add nsw i32 %1440, 65536
  %1442 = load i32, i32* %5, align 4
  %1443 = sub nsw i32 15, %1442
  %1444 = add nsw i32 %1443, 1
  %1445 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1444
  %1446 = load i32, i32* %1445, align 4
  %1447 = sub nsw i32 %1441, %1446
  store i32 %1447, i32* %2, align 4
  br label %1454

1448:                                             ; preds = %1431
  %1449 = load i32, i32* %4, align 4
  %1450 = load i32, i32* %5, align 4
  %1451 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1450
  %1452 = load i32, i32* %1451, align 4
  %1453 = sdiv i32 %1449, %1452
  store i32 %1453, i32* %2, align 4
  br label %1454

1454:                                             ; preds = %1448, %1434
  br label %1457

1455:                                             ; preds = %1428
  %1456 = load i32, i32* %4, align 4
  store i32 %1456, i32* %2, align 4
  br label %1457

1457:                                             ; preds = %1455, %1454
  br label %1458

1458:                                             ; preds = %1457, %1427
  %1459 = load i32, i32* %2, align 4
  store i32 %1459, i32* %29, align 4
  br label %778, !llvm.loop !48

1460:                                             ; preds = %778
  %1461 = load i32, i32* %30, align 4
  store i32 %1461, i32* %2, align 4
  %1462 = load i32, i32* %2, align 4
  %1463 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %1462)
  %1464 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  store i32 2, i32* %6, align 4
  br label %1465

1465:                                             ; preds = %2152, %1460
  %1466 = load i32, i32* %6, align 4
  %1467 = icmp slt i32 %1466, 16
  br i1 %1467, label %1468, label %2159

1468:                                             ; preds = %1465
  store i32 2, i32* %49, align 4
  %1469 = load i32, i32* %6, align 4
  store i32 %1469, i32* %50, align 4
  store i32 1, i32* %51, align 4
  br label %1470

1470:                                             ; preds = %2150, %1468
  %1471 = load i32, i32* %50, align 4
  %1472 = icmp sgt i32 %1471, 0
  br i1 %1472, label %1473, label %2152

1473:                                             ; preds = %1470
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1474 = load i32, i32* %50, align 4
  store i32 %1474, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %1475

1475:                                             ; preds = %1493, %1473
  %1476 = load i32, i32* %3, align 4
  %1477 = icmp slt i32 %1476, 16
  br i1 %1477, label %1478, label %1500

1478:                                             ; preds = %1475
  %1479 = load i32, i32* %4, align 4
  %1480 = srem i32 %1479, 2
  %1481 = icmp ne i32 %1480, 0
  br i1 %1481, label %1482, label %1493

1482:                                             ; preds = %1478
  %1483 = load i32, i32* %5, align 4
  %1484 = srem i32 %1483, 2
  %1485 = icmp ne i32 %1484, 0
  br i1 %1485, label %1486, label %1493

1486:                                             ; preds = %1482
  %1487 = load i32, i32* %2, align 4
  %1488 = load i32, i32* %3, align 4
  %1489 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1488
  %1490 = load i32, i32* %1489, align 4
  %1491 = mul nsw i32 1, %1490
  %1492 = add nsw i32 %1487, %1491
  store i32 %1492, i32* %2, align 4
  br label %1493

1493:                                             ; preds = %1486, %1482, %1478
  %1494 = load i32, i32* %4, align 4
  %1495 = sdiv i32 %1494, 2
  store i32 %1495, i32* %4, align 4
  %1496 = load i32, i32* %5, align 4
  %1497 = sdiv i32 %1496, 2
  store i32 %1497, i32* %5, align 4
  %1498 = load i32, i32* %3, align 4
  %1499 = add nsw i32 %1498, 1
  store i32 %1499, i32* %3, align 4
  br label %1475, !llvm.loop !49

1500:                                             ; preds = %1475
  %1501 = load i32, i32* %2, align 4
  %1502 = icmp ne i32 %1501, 0
  br i1 %1502, label %1503, label %1807

1503:                                             ; preds = %1500
  %1504 = load i32, i32* %51, align 4
  store i32 %1504, i32* %52, align 4
  %1505 = load i32, i32* %49, align 4
  store i32 %1505, i32* %53, align 4
  store i32 0, i32* %54, align 4
  br label %1506

1506:                                             ; preds = %1802, %1503
  %1507 = load i32, i32* %53, align 4
  %1508 = icmp ne i32 %1507, 0
  br i1 %1508, label %1509, label %1804

1509:                                             ; preds = %1506
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1510 = load i32, i32* %53, align 4
  store i32 %1510, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %1511

1511:                                             ; preds = %1529, %1509
  %1512 = load i32, i32* %3, align 4
  %1513 = icmp slt i32 %1512, 16
  br i1 %1513, label %1514, label %1536

1514:                                             ; preds = %1511
  %1515 = load i32, i32* %4, align 4
  %1516 = srem i32 %1515, 2
  %1517 = icmp ne i32 %1516, 0
  br i1 %1517, label %1518, label %1529

1518:                                             ; preds = %1514
  %1519 = load i32, i32* %5, align 4
  %1520 = srem i32 %1519, 2
  %1521 = icmp ne i32 %1520, 0
  br i1 %1521, label %1522, label %1529

1522:                                             ; preds = %1518
  %1523 = load i32, i32* %2, align 4
  %1524 = load i32, i32* %3, align 4
  %1525 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1524
  %1526 = load i32, i32* %1525, align 4
  %1527 = mul nsw i32 1, %1526
  %1528 = add nsw i32 %1523, %1527
  store i32 %1528, i32* %2, align 4
  br label %1529

1529:                                             ; preds = %1522, %1518, %1514
  %1530 = load i32, i32* %4, align 4
  %1531 = sdiv i32 %1530, 2
  store i32 %1531, i32* %4, align 4
  %1532 = load i32, i32* %5, align 4
  %1533 = sdiv i32 %1532, 2
  store i32 %1533, i32* %5, align 4
  %1534 = load i32, i32* %3, align 4
  %1535 = add nsw i32 %1534, 1
  store i32 %1535, i32* %3, align 4
  br label %1511, !llvm.loop !50

1536:                                             ; preds = %1511
  %1537 = load i32, i32* %2, align 4
  %1538 = icmp ne i32 %1537, 0
  br i1 %1538, label %1539, label %1651

1539:                                             ; preds = %1536
  %1540 = load i32, i32* %54, align 4
  store i32 %1540, i32* %55, align 4
  %1541 = load i32, i32* %52, align 4
  store i32 %1541, i32* %56, align 4
  br label %1542

1542:                                             ; preds = %1645, %1539
  %1543 = load i32, i32* %56, align 4
  %1544 = icmp ne i32 %1543, 0
  br i1 %1544, label %1545, label %1648

1545:                                             ; preds = %1542
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1546 = load i32, i32* %55, align 4
  store i32 %1546, i32* %4, align 4
  %1547 = load i32, i32* %56, align 4
  store i32 %1547, i32* %5, align 4
  br label %1548

1548:                                             ; preds = %1579, %1545
  %1549 = load i32, i32* %3, align 4
  %1550 = icmp slt i32 %1549, 16
  br i1 %1550, label %1551, label %1586

1551:                                             ; preds = %1548
  %1552 = load i32, i32* %4, align 4
  %1553 = srem i32 %1552, 2
  %1554 = icmp ne i32 %1553, 0
  br i1 %1554, label %1555, label %1567

1555:                                             ; preds = %1551
  %1556 = load i32, i32* %5, align 4
  %1557 = srem i32 %1556, 2
  %1558 = icmp eq i32 %1557, 0
  br i1 %1558, label %1559, label %1566

1559:                                             ; preds = %1555
  %1560 = load i32, i32* %2, align 4
  %1561 = load i32, i32* %3, align 4
  %1562 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1561
  %1563 = load i32, i32* %1562, align 4
  %1564 = mul nsw i32 1, %1563
  %1565 = add nsw i32 %1560, %1564
  store i32 %1565, i32* %2, align 4
  br label %1566

1566:                                             ; preds = %1559, %1555
  br label %1579

1567:                                             ; preds = %1551
  %1568 = load i32, i32* %5, align 4
  %1569 = srem i32 %1568, 2
  %1570 = icmp ne i32 %1569, 0
  br i1 %1570, label %1571, label %1578

1571:                                             ; preds = %1567
  %1572 = load i32, i32* %2, align 4
  %1573 = load i32, i32* %3, align 4
  %1574 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1573
  %1575 = load i32, i32* %1574, align 4
  %1576 = mul nsw i32 1, %1575
  %1577 = add nsw i32 %1572, %1576
  store i32 %1577, i32* %2, align 4
  br label %1578

1578:                                             ; preds = %1571, %1567
  br label %1579

1579:                                             ; preds = %1578, %1566
  %1580 = load i32, i32* %4, align 4
  %1581 = sdiv i32 %1580, 2
  store i32 %1581, i32* %4, align 4
  %1582 = load i32, i32* %5, align 4
  %1583 = sdiv i32 %1582, 2
  store i32 %1583, i32* %5, align 4
  %1584 = load i32, i32* %3, align 4
  %1585 = add nsw i32 %1584, 1
  store i32 %1585, i32* %3, align 4
  br label %1548, !llvm.loop !51

1586:                                             ; preds = %1548
  %1587 = load i32, i32* %2, align 4
  store i32 %1587, i32* %57, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1588 = load i32, i32* %55, align 4
  store i32 %1588, i32* %4, align 4
  %1589 = load i32, i32* %56, align 4
  store i32 %1589, i32* %5, align 4
  br label %1590

1590:                                             ; preds = %1608, %1586
  %1591 = load i32, i32* %3, align 4
  %1592 = icmp slt i32 %1591, 16
  br i1 %1592, label %1593, label %1615

1593:                                             ; preds = %1590
  %1594 = load i32, i32* %4, align 4
  %1595 = srem i32 %1594, 2
  %1596 = icmp ne i32 %1595, 0
  br i1 %1596, label %1597, label %1608

1597:                                             ; preds = %1593
  %1598 = load i32, i32* %5, align 4
  %1599 = srem i32 %1598, 2
  %1600 = icmp ne i32 %1599, 0
  br i1 %1600, label %1601, label %1608

1601:                                             ; preds = %1597
  %1602 = load i32, i32* %2, align 4
  %1603 = load i32, i32* %3, align 4
  %1604 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1603
  %1605 = load i32, i32* %1604, align 4
  %1606 = mul nsw i32 1, %1605
  %1607 = add nsw i32 %1602, %1606
  store i32 %1607, i32* %2, align 4
  br label %1608

1608:                                             ; preds = %1601, %1597, %1593
  %1609 = load i32, i32* %4, align 4
  %1610 = sdiv i32 %1609, 2
  store i32 %1610, i32* %4, align 4
  %1611 = load i32, i32* %5, align 4
  %1612 = sdiv i32 %1611, 2
  store i32 %1612, i32* %5, align 4
  %1613 = load i32, i32* %3, align 4
  %1614 = add nsw i32 %1613, 1
  store i32 %1614, i32* %3, align 4
  br label %1590, !llvm.loop !52

1615:                                             ; preds = %1590
  %1616 = load i32, i32* %2, align 4
  store i32 %1616, i32* %56, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1617 = load i32, i32* %56, align 4
  %1618 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %1619 = mul nsw i32 %1617, %1618
  store i32 %1619, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %1620

1620:                                             ; preds = %1638, %1615
  %1621 = load i32, i32* %3, align 4
  %1622 = icmp slt i32 %1621, 16
  br i1 %1622, label %1623, label %1645

1623:                                             ; preds = %1620
  %1624 = load i32, i32* %4, align 4
  %1625 = srem i32 %1624, 2
  %1626 = icmp ne i32 %1625, 0
  br i1 %1626, label %1627, label %1638

1627:                                             ; preds = %1623
  %1628 = load i32, i32* %5, align 4
  %1629 = srem i32 %1628, 2
  %1630 = icmp ne i32 %1629, 0
  br i1 %1630, label %1631, label %1638

1631:                                             ; preds = %1627
  %1632 = load i32, i32* %2, align 4
  %1633 = load i32, i32* %3, align 4
  %1634 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1633
  %1635 = load i32, i32* %1634, align 4
  %1636 = mul nsw i32 1, %1635
  %1637 = add nsw i32 %1632, %1636
  store i32 %1637, i32* %2, align 4
  br label %1638

1638:                                             ; preds = %1631, %1627, %1623
  %1639 = load i32, i32* %4, align 4
  %1640 = sdiv i32 %1639, 2
  store i32 %1640, i32* %4, align 4
  %1641 = load i32, i32* %5, align 4
  %1642 = sdiv i32 %1641, 2
  store i32 %1642, i32* %5, align 4
  %1643 = load i32, i32* %3, align 4
  %1644 = add nsw i32 %1643, 1
  store i32 %1644, i32* %3, align 4
  br label %1620, !llvm.loop !53

1645:                                             ; preds = %1620
  %1646 = load i32, i32* %2, align 4
  store i32 %1646, i32* %56, align 4
  %1647 = load i32, i32* %57, align 4
  store i32 %1647, i32* %55, align 4
  br label %1542, !llvm.loop !54

1648:                                             ; preds = %1542
  %1649 = load i32, i32* %55, align 4
  store i32 %1649, i32* %2, align 4
  %1650 = load i32, i32* %2, align 4
  store i32 %1650, i32* %54, align 4
  br label %1651

1651:                                             ; preds = %1648, %1536
  %1652 = load i32, i32* %52, align 4
  store i32 %1652, i32* %58, align 4
  %1653 = load i32, i32* %52, align 4
  store i32 %1653, i32* %59, align 4
  br label %1654

1654:                                             ; preds = %1757, %1651
  %1655 = load i32, i32* %59, align 4
  %1656 = icmp ne i32 %1655, 0
  br i1 %1656, label %1657, label %1760

1657:                                             ; preds = %1654
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1658 = load i32, i32* %58, align 4
  store i32 %1658, i32* %4, align 4
  %1659 = load i32, i32* %59, align 4
  store i32 %1659, i32* %5, align 4
  br label %1660

1660:                                             ; preds = %1691, %1657
  %1661 = load i32, i32* %3, align 4
  %1662 = icmp slt i32 %1661, 16
  br i1 %1662, label %1663, label %1698

1663:                                             ; preds = %1660
  %1664 = load i32, i32* %4, align 4
  %1665 = srem i32 %1664, 2
  %1666 = icmp ne i32 %1665, 0
  br i1 %1666, label %1667, label %1679

1667:                                             ; preds = %1663
  %1668 = load i32, i32* %5, align 4
  %1669 = srem i32 %1668, 2
  %1670 = icmp eq i32 %1669, 0
  br i1 %1670, label %1671, label %1678

1671:                                             ; preds = %1667
  %1672 = load i32, i32* %2, align 4
  %1673 = load i32, i32* %3, align 4
  %1674 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1673
  %1675 = load i32, i32* %1674, align 4
  %1676 = mul nsw i32 1, %1675
  %1677 = add nsw i32 %1672, %1676
  store i32 %1677, i32* %2, align 4
  br label %1678

1678:                                             ; preds = %1671, %1667
  br label %1691

1679:                                             ; preds = %1663
  %1680 = load i32, i32* %5, align 4
  %1681 = srem i32 %1680, 2
  %1682 = icmp ne i32 %1681, 0
  br i1 %1682, label %1683, label %1690

1683:                                             ; preds = %1679
  %1684 = load i32, i32* %2, align 4
  %1685 = load i32, i32* %3, align 4
  %1686 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1685
  %1687 = load i32, i32* %1686, align 4
  %1688 = mul nsw i32 1, %1687
  %1689 = add nsw i32 %1684, %1688
  store i32 %1689, i32* %2, align 4
  br label %1690

1690:                                             ; preds = %1683, %1679
  br label %1691

1691:                                             ; preds = %1690, %1678
  %1692 = load i32, i32* %4, align 4
  %1693 = sdiv i32 %1692, 2
  store i32 %1693, i32* %4, align 4
  %1694 = load i32, i32* %5, align 4
  %1695 = sdiv i32 %1694, 2
  store i32 %1695, i32* %5, align 4
  %1696 = load i32, i32* %3, align 4
  %1697 = add nsw i32 %1696, 1
  store i32 %1697, i32* %3, align 4
  br label %1660, !llvm.loop !55

1698:                                             ; preds = %1660
  %1699 = load i32, i32* %2, align 4
  store i32 %1699, i32* %60, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1700 = load i32, i32* %58, align 4
  store i32 %1700, i32* %4, align 4
  %1701 = load i32, i32* %59, align 4
  store i32 %1701, i32* %5, align 4
  br label %1702

1702:                                             ; preds = %1720, %1698
  %1703 = load i32, i32* %3, align 4
  %1704 = icmp slt i32 %1703, 16
  br i1 %1704, label %1705, label %1727

1705:                                             ; preds = %1702
  %1706 = load i32, i32* %4, align 4
  %1707 = srem i32 %1706, 2
  %1708 = icmp ne i32 %1707, 0
  br i1 %1708, label %1709, label %1720

1709:                                             ; preds = %1705
  %1710 = load i32, i32* %5, align 4
  %1711 = srem i32 %1710, 2
  %1712 = icmp ne i32 %1711, 0
  br i1 %1712, label %1713, label %1720

1713:                                             ; preds = %1709
  %1714 = load i32, i32* %2, align 4
  %1715 = load i32, i32* %3, align 4
  %1716 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1715
  %1717 = load i32, i32* %1716, align 4
  %1718 = mul nsw i32 1, %1717
  %1719 = add nsw i32 %1714, %1718
  store i32 %1719, i32* %2, align 4
  br label %1720

1720:                                             ; preds = %1713, %1709, %1705
  %1721 = load i32, i32* %4, align 4
  %1722 = sdiv i32 %1721, 2
  store i32 %1722, i32* %4, align 4
  %1723 = load i32, i32* %5, align 4
  %1724 = sdiv i32 %1723, 2
  store i32 %1724, i32* %5, align 4
  %1725 = load i32, i32* %3, align 4
  %1726 = add nsw i32 %1725, 1
  store i32 %1726, i32* %3, align 4
  br label %1702, !llvm.loop !56

1727:                                             ; preds = %1702
  %1728 = load i32, i32* %2, align 4
  store i32 %1728, i32* %59, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1729 = load i32, i32* %59, align 4
  %1730 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %1731 = mul nsw i32 %1729, %1730
  store i32 %1731, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %1732

1732:                                             ; preds = %1750, %1727
  %1733 = load i32, i32* %3, align 4
  %1734 = icmp slt i32 %1733, 16
  br i1 %1734, label %1735, label %1757

1735:                                             ; preds = %1732
  %1736 = load i32, i32* %4, align 4
  %1737 = srem i32 %1736, 2
  %1738 = icmp ne i32 %1737, 0
  br i1 %1738, label %1739, label %1750

1739:                                             ; preds = %1735
  %1740 = load i32, i32* %5, align 4
  %1741 = srem i32 %1740, 2
  %1742 = icmp ne i32 %1741, 0
  br i1 %1742, label %1743, label %1750

1743:                                             ; preds = %1739
  %1744 = load i32, i32* %2, align 4
  %1745 = load i32, i32* %3, align 4
  %1746 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1745
  %1747 = load i32, i32* %1746, align 4
  %1748 = mul nsw i32 1, %1747
  %1749 = add nsw i32 %1744, %1748
  store i32 %1749, i32* %2, align 4
  br label %1750

1750:                                             ; preds = %1743, %1739, %1735
  %1751 = load i32, i32* %4, align 4
  %1752 = sdiv i32 %1751, 2
  store i32 %1752, i32* %4, align 4
  %1753 = load i32, i32* %5, align 4
  %1754 = sdiv i32 %1753, 2
  store i32 %1754, i32* %5, align 4
  %1755 = load i32, i32* %3, align 4
  %1756 = add nsw i32 %1755, 1
  store i32 %1756, i32* %3, align 4
  br label %1732, !llvm.loop !57

1757:                                             ; preds = %1732
  %1758 = load i32, i32* %2, align 4
  store i32 %1758, i32* %59, align 4
  %1759 = load i32, i32* %60, align 4
  store i32 %1759, i32* %58, align 4
  br label %1654, !llvm.loop !58

1760:                                             ; preds = %1654
  %1761 = load i32, i32* %58, align 4
  store i32 %1761, i32* %2, align 4
  %1762 = load i32, i32* %2, align 4
  store i32 %1762, i32* %52, align 4
  %1763 = load i32, i32* %53, align 4
  store i32 %1763, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %1764 = load i32, i32* %5, align 4
  %1765 = icmp sge i32 %1764, 15
  br i1 %1765, label %1766, label %1772

1766:                                             ; preds = %1760
  %1767 = load i32, i32* %4, align 4
  %1768 = icmp slt i32 %1767, 0
  br i1 %1768, label %1769, label %1770

1769:                                             ; preds = %1766
  store i32 65535, i32* %2, align 4
  br label %1771

1770:                                             ; preds = %1766
  store i32 0, i32* %2, align 4
  br label %1771

1771:                                             ; preds = %1770, %1769
  br label %1802

1772:                                             ; preds = %1760
  %1773 = load i32, i32* %5, align 4
  %1774 = icmp sgt i32 %1773, 0
  br i1 %1774, label %1775, label %1799

1775:                                             ; preds = %1772
  %1776 = load i32, i32* %4, align 4
  %1777 = icmp sgt i32 %1776, 32767
  br i1 %1777, label %1778, label %1792

1778:                                             ; preds = %1775
  %1779 = load i32, i32* %4, align 4
  %1780 = load i32, i32* %5, align 4
  %1781 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1780
  %1782 = load i32, i32* %1781, align 4
  %1783 = sdiv i32 %1779, %1782
  store i32 %1783, i32* %4, align 4
  %1784 = load i32, i32* %4, align 4
  %1785 = add nsw i32 %1784, 65536
  %1786 = load i32, i32* %5, align 4
  %1787 = sub nsw i32 15, %1786
  %1788 = add nsw i32 %1787, 1
  %1789 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1788
  %1790 = load i32, i32* %1789, align 4
  %1791 = sub nsw i32 %1785, %1790
  store i32 %1791, i32* %2, align 4
  br label %1798

1792:                                             ; preds = %1775
  %1793 = load i32, i32* %4, align 4
  %1794 = load i32, i32* %5, align 4
  %1795 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1794
  %1796 = load i32, i32* %1795, align 4
  %1797 = sdiv i32 %1793, %1796
  store i32 %1797, i32* %2, align 4
  br label %1798

1798:                                             ; preds = %1792, %1778
  br label %1801

1799:                                             ; preds = %1772
  %1800 = load i32, i32* %4, align 4
  store i32 %1800, i32* %2, align 4
  br label %1801

1801:                                             ; preds = %1799, %1798
  br label %1802

1802:                                             ; preds = %1801, %1771
  %1803 = load i32, i32* %2, align 4
  store i32 %1803, i32* %53, align 4
  br label %1506, !llvm.loop !59

1804:                                             ; preds = %1506
  %1805 = load i32, i32* %54, align 4
  store i32 %1805, i32* %2, align 4
  %1806 = load i32, i32* %2, align 4
  store i32 %1806, i32* %51, align 4
  br label %1807

1807:                                             ; preds = %1804, %1500
  %1808 = load i32, i32* %49, align 4
  store i32 %1808, i32* %61, align 4
  %1809 = load i32, i32* %49, align 4
  store i32 %1809, i32* %62, align 4
  store i32 0, i32* %63, align 4
  br label %1810

1810:                                             ; preds = %2106, %1807
  %1811 = load i32, i32* %62, align 4
  %1812 = icmp ne i32 %1811, 0
  br i1 %1812, label %1813, label %2108

1813:                                             ; preds = %1810
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1814 = load i32, i32* %62, align 4
  store i32 %1814, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %1815

1815:                                             ; preds = %1833, %1813
  %1816 = load i32, i32* %3, align 4
  %1817 = icmp slt i32 %1816, 16
  br i1 %1817, label %1818, label %1840

1818:                                             ; preds = %1815
  %1819 = load i32, i32* %4, align 4
  %1820 = srem i32 %1819, 2
  %1821 = icmp ne i32 %1820, 0
  br i1 %1821, label %1822, label %1833

1822:                                             ; preds = %1818
  %1823 = load i32, i32* %5, align 4
  %1824 = srem i32 %1823, 2
  %1825 = icmp ne i32 %1824, 0
  br i1 %1825, label %1826, label %1833

1826:                                             ; preds = %1822
  %1827 = load i32, i32* %2, align 4
  %1828 = load i32, i32* %3, align 4
  %1829 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1828
  %1830 = load i32, i32* %1829, align 4
  %1831 = mul nsw i32 1, %1830
  %1832 = add nsw i32 %1827, %1831
  store i32 %1832, i32* %2, align 4
  br label %1833

1833:                                             ; preds = %1826, %1822, %1818
  %1834 = load i32, i32* %4, align 4
  %1835 = sdiv i32 %1834, 2
  store i32 %1835, i32* %4, align 4
  %1836 = load i32, i32* %5, align 4
  %1837 = sdiv i32 %1836, 2
  store i32 %1837, i32* %5, align 4
  %1838 = load i32, i32* %3, align 4
  %1839 = add nsw i32 %1838, 1
  store i32 %1839, i32* %3, align 4
  br label %1815, !llvm.loop !60

1840:                                             ; preds = %1815
  %1841 = load i32, i32* %2, align 4
  %1842 = icmp ne i32 %1841, 0
  br i1 %1842, label %1843, label %1955

1843:                                             ; preds = %1840
  %1844 = load i32, i32* %63, align 4
  store i32 %1844, i32* %64, align 4
  %1845 = load i32, i32* %61, align 4
  store i32 %1845, i32* %65, align 4
  br label %1846

1846:                                             ; preds = %1949, %1843
  %1847 = load i32, i32* %65, align 4
  %1848 = icmp ne i32 %1847, 0
  br i1 %1848, label %1849, label %1952

1849:                                             ; preds = %1846
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1850 = load i32, i32* %64, align 4
  store i32 %1850, i32* %4, align 4
  %1851 = load i32, i32* %65, align 4
  store i32 %1851, i32* %5, align 4
  br label %1852

1852:                                             ; preds = %1883, %1849
  %1853 = load i32, i32* %3, align 4
  %1854 = icmp slt i32 %1853, 16
  br i1 %1854, label %1855, label %1890

1855:                                             ; preds = %1852
  %1856 = load i32, i32* %4, align 4
  %1857 = srem i32 %1856, 2
  %1858 = icmp ne i32 %1857, 0
  br i1 %1858, label %1859, label %1871

1859:                                             ; preds = %1855
  %1860 = load i32, i32* %5, align 4
  %1861 = srem i32 %1860, 2
  %1862 = icmp eq i32 %1861, 0
  br i1 %1862, label %1863, label %1870

1863:                                             ; preds = %1859
  %1864 = load i32, i32* %2, align 4
  %1865 = load i32, i32* %3, align 4
  %1866 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1865
  %1867 = load i32, i32* %1866, align 4
  %1868 = mul nsw i32 1, %1867
  %1869 = add nsw i32 %1864, %1868
  store i32 %1869, i32* %2, align 4
  br label %1870

1870:                                             ; preds = %1863, %1859
  br label %1883

1871:                                             ; preds = %1855
  %1872 = load i32, i32* %5, align 4
  %1873 = srem i32 %1872, 2
  %1874 = icmp ne i32 %1873, 0
  br i1 %1874, label %1875, label %1882

1875:                                             ; preds = %1871
  %1876 = load i32, i32* %2, align 4
  %1877 = load i32, i32* %3, align 4
  %1878 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1877
  %1879 = load i32, i32* %1878, align 4
  %1880 = mul nsw i32 1, %1879
  %1881 = add nsw i32 %1876, %1880
  store i32 %1881, i32* %2, align 4
  br label %1882

1882:                                             ; preds = %1875, %1871
  br label %1883

1883:                                             ; preds = %1882, %1870
  %1884 = load i32, i32* %4, align 4
  %1885 = sdiv i32 %1884, 2
  store i32 %1885, i32* %4, align 4
  %1886 = load i32, i32* %5, align 4
  %1887 = sdiv i32 %1886, 2
  store i32 %1887, i32* %5, align 4
  %1888 = load i32, i32* %3, align 4
  %1889 = add nsw i32 %1888, 1
  store i32 %1889, i32* %3, align 4
  br label %1852, !llvm.loop !61

1890:                                             ; preds = %1852
  %1891 = load i32, i32* %2, align 4
  store i32 %1891, i32* %66, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1892 = load i32, i32* %64, align 4
  store i32 %1892, i32* %4, align 4
  %1893 = load i32, i32* %65, align 4
  store i32 %1893, i32* %5, align 4
  br label %1894

1894:                                             ; preds = %1912, %1890
  %1895 = load i32, i32* %3, align 4
  %1896 = icmp slt i32 %1895, 16
  br i1 %1896, label %1897, label %1919

1897:                                             ; preds = %1894
  %1898 = load i32, i32* %4, align 4
  %1899 = srem i32 %1898, 2
  %1900 = icmp ne i32 %1899, 0
  br i1 %1900, label %1901, label %1912

1901:                                             ; preds = %1897
  %1902 = load i32, i32* %5, align 4
  %1903 = srem i32 %1902, 2
  %1904 = icmp ne i32 %1903, 0
  br i1 %1904, label %1905, label %1912

1905:                                             ; preds = %1901
  %1906 = load i32, i32* %2, align 4
  %1907 = load i32, i32* %3, align 4
  %1908 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1907
  %1909 = load i32, i32* %1908, align 4
  %1910 = mul nsw i32 1, %1909
  %1911 = add nsw i32 %1906, %1910
  store i32 %1911, i32* %2, align 4
  br label %1912

1912:                                             ; preds = %1905, %1901, %1897
  %1913 = load i32, i32* %4, align 4
  %1914 = sdiv i32 %1913, 2
  store i32 %1914, i32* %4, align 4
  %1915 = load i32, i32* %5, align 4
  %1916 = sdiv i32 %1915, 2
  store i32 %1916, i32* %5, align 4
  %1917 = load i32, i32* %3, align 4
  %1918 = add nsw i32 %1917, 1
  store i32 %1918, i32* %3, align 4
  br label %1894, !llvm.loop !62

1919:                                             ; preds = %1894
  %1920 = load i32, i32* %2, align 4
  store i32 %1920, i32* %65, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1921 = load i32, i32* %65, align 4
  %1922 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %1923 = mul nsw i32 %1921, %1922
  store i32 %1923, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %1924

1924:                                             ; preds = %1942, %1919
  %1925 = load i32, i32* %3, align 4
  %1926 = icmp slt i32 %1925, 16
  br i1 %1926, label %1927, label %1949

1927:                                             ; preds = %1924
  %1928 = load i32, i32* %4, align 4
  %1929 = srem i32 %1928, 2
  %1930 = icmp ne i32 %1929, 0
  br i1 %1930, label %1931, label %1942

1931:                                             ; preds = %1927
  %1932 = load i32, i32* %5, align 4
  %1933 = srem i32 %1932, 2
  %1934 = icmp ne i32 %1933, 0
  br i1 %1934, label %1935, label %1942

1935:                                             ; preds = %1931
  %1936 = load i32, i32* %2, align 4
  %1937 = load i32, i32* %3, align 4
  %1938 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1937
  %1939 = load i32, i32* %1938, align 4
  %1940 = mul nsw i32 1, %1939
  %1941 = add nsw i32 %1936, %1940
  store i32 %1941, i32* %2, align 4
  br label %1942

1942:                                             ; preds = %1935, %1931, %1927
  %1943 = load i32, i32* %4, align 4
  %1944 = sdiv i32 %1943, 2
  store i32 %1944, i32* %4, align 4
  %1945 = load i32, i32* %5, align 4
  %1946 = sdiv i32 %1945, 2
  store i32 %1946, i32* %5, align 4
  %1947 = load i32, i32* %3, align 4
  %1948 = add nsw i32 %1947, 1
  store i32 %1948, i32* %3, align 4
  br label %1924, !llvm.loop !63

1949:                                             ; preds = %1924
  %1950 = load i32, i32* %2, align 4
  store i32 %1950, i32* %65, align 4
  %1951 = load i32, i32* %66, align 4
  store i32 %1951, i32* %64, align 4
  br label %1846, !llvm.loop !64

1952:                                             ; preds = %1846
  %1953 = load i32, i32* %64, align 4
  store i32 %1953, i32* %2, align 4
  %1954 = load i32, i32* %2, align 4
  store i32 %1954, i32* %63, align 4
  br label %1955

1955:                                             ; preds = %1952, %1840
  %1956 = load i32, i32* %61, align 4
  store i32 %1956, i32* %67, align 4
  %1957 = load i32, i32* %61, align 4
  store i32 %1957, i32* %68, align 4
  br label %1958

1958:                                             ; preds = %2061, %1955
  %1959 = load i32, i32* %68, align 4
  %1960 = icmp ne i32 %1959, 0
  br i1 %1960, label %1961, label %2064

1961:                                             ; preds = %1958
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %1962 = load i32, i32* %67, align 4
  store i32 %1962, i32* %4, align 4
  %1963 = load i32, i32* %68, align 4
  store i32 %1963, i32* %5, align 4
  br label %1964

1964:                                             ; preds = %1995, %1961
  %1965 = load i32, i32* %3, align 4
  %1966 = icmp slt i32 %1965, 16
  br i1 %1966, label %1967, label %2002

1967:                                             ; preds = %1964
  %1968 = load i32, i32* %4, align 4
  %1969 = srem i32 %1968, 2
  %1970 = icmp ne i32 %1969, 0
  br i1 %1970, label %1971, label %1983

1971:                                             ; preds = %1967
  %1972 = load i32, i32* %5, align 4
  %1973 = srem i32 %1972, 2
  %1974 = icmp eq i32 %1973, 0
  br i1 %1974, label %1975, label %1982

1975:                                             ; preds = %1971
  %1976 = load i32, i32* %2, align 4
  %1977 = load i32, i32* %3, align 4
  %1978 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1977
  %1979 = load i32, i32* %1978, align 4
  %1980 = mul nsw i32 1, %1979
  %1981 = add nsw i32 %1976, %1980
  store i32 %1981, i32* %2, align 4
  br label %1982

1982:                                             ; preds = %1975, %1971
  br label %1995

1983:                                             ; preds = %1967
  %1984 = load i32, i32* %5, align 4
  %1985 = srem i32 %1984, 2
  %1986 = icmp ne i32 %1985, 0
  br i1 %1986, label %1987, label %1994

1987:                                             ; preds = %1983
  %1988 = load i32, i32* %2, align 4
  %1989 = load i32, i32* %3, align 4
  %1990 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1989
  %1991 = load i32, i32* %1990, align 4
  %1992 = mul nsw i32 1, %1991
  %1993 = add nsw i32 %1988, %1992
  store i32 %1993, i32* %2, align 4
  br label %1994

1994:                                             ; preds = %1987, %1983
  br label %1995

1995:                                             ; preds = %1994, %1982
  %1996 = load i32, i32* %4, align 4
  %1997 = sdiv i32 %1996, 2
  store i32 %1997, i32* %4, align 4
  %1998 = load i32, i32* %5, align 4
  %1999 = sdiv i32 %1998, 2
  store i32 %1999, i32* %5, align 4
  %2000 = load i32, i32* %3, align 4
  %2001 = add nsw i32 %2000, 1
  store i32 %2001, i32* %3, align 4
  br label %1964, !llvm.loop !65

2002:                                             ; preds = %1964
  %2003 = load i32, i32* %2, align 4
  store i32 %2003, i32* %69, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2004 = load i32, i32* %67, align 4
  store i32 %2004, i32* %4, align 4
  %2005 = load i32, i32* %68, align 4
  store i32 %2005, i32* %5, align 4
  br label %2006

2006:                                             ; preds = %2024, %2002
  %2007 = load i32, i32* %3, align 4
  %2008 = icmp slt i32 %2007, 16
  br i1 %2008, label %2009, label %2031

2009:                                             ; preds = %2006
  %2010 = load i32, i32* %4, align 4
  %2011 = srem i32 %2010, 2
  %2012 = icmp ne i32 %2011, 0
  br i1 %2012, label %2013, label %2024

2013:                                             ; preds = %2009
  %2014 = load i32, i32* %5, align 4
  %2015 = srem i32 %2014, 2
  %2016 = icmp ne i32 %2015, 0
  br i1 %2016, label %2017, label %2024

2017:                                             ; preds = %2013
  %2018 = load i32, i32* %2, align 4
  %2019 = load i32, i32* %3, align 4
  %2020 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2019
  %2021 = load i32, i32* %2020, align 4
  %2022 = mul nsw i32 1, %2021
  %2023 = add nsw i32 %2018, %2022
  store i32 %2023, i32* %2, align 4
  br label %2024

2024:                                             ; preds = %2017, %2013, %2009
  %2025 = load i32, i32* %4, align 4
  %2026 = sdiv i32 %2025, 2
  store i32 %2026, i32* %4, align 4
  %2027 = load i32, i32* %5, align 4
  %2028 = sdiv i32 %2027, 2
  store i32 %2028, i32* %5, align 4
  %2029 = load i32, i32* %3, align 4
  %2030 = add nsw i32 %2029, 1
  store i32 %2030, i32* %3, align 4
  br label %2006, !llvm.loop !66

2031:                                             ; preds = %2006
  %2032 = load i32, i32* %2, align 4
  store i32 %2032, i32* %68, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2033 = load i32, i32* %68, align 4
  %2034 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %2035 = mul nsw i32 %2033, %2034
  store i32 %2035, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %2036

2036:                                             ; preds = %2054, %2031
  %2037 = load i32, i32* %3, align 4
  %2038 = icmp slt i32 %2037, 16
  br i1 %2038, label %2039, label %2061

2039:                                             ; preds = %2036
  %2040 = load i32, i32* %4, align 4
  %2041 = srem i32 %2040, 2
  %2042 = icmp ne i32 %2041, 0
  br i1 %2042, label %2043, label %2054

2043:                                             ; preds = %2039
  %2044 = load i32, i32* %5, align 4
  %2045 = srem i32 %2044, 2
  %2046 = icmp ne i32 %2045, 0
  br i1 %2046, label %2047, label %2054

2047:                                             ; preds = %2043
  %2048 = load i32, i32* %2, align 4
  %2049 = load i32, i32* %3, align 4
  %2050 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2049
  %2051 = load i32, i32* %2050, align 4
  %2052 = mul nsw i32 1, %2051
  %2053 = add nsw i32 %2048, %2052
  store i32 %2053, i32* %2, align 4
  br label %2054

2054:                                             ; preds = %2047, %2043, %2039
  %2055 = load i32, i32* %4, align 4
  %2056 = sdiv i32 %2055, 2
  store i32 %2056, i32* %4, align 4
  %2057 = load i32, i32* %5, align 4
  %2058 = sdiv i32 %2057, 2
  store i32 %2058, i32* %5, align 4
  %2059 = load i32, i32* %3, align 4
  %2060 = add nsw i32 %2059, 1
  store i32 %2060, i32* %3, align 4
  br label %2036, !llvm.loop !67

2061:                                             ; preds = %2036
  %2062 = load i32, i32* %2, align 4
  store i32 %2062, i32* %68, align 4
  %2063 = load i32, i32* %69, align 4
  store i32 %2063, i32* %67, align 4
  br label %1958, !llvm.loop !68

2064:                                             ; preds = %1958
  %2065 = load i32, i32* %67, align 4
  store i32 %2065, i32* %2, align 4
  %2066 = load i32, i32* %2, align 4
  store i32 %2066, i32* %61, align 4
  %2067 = load i32, i32* %62, align 4
  store i32 %2067, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %2068 = load i32, i32* %5, align 4
  %2069 = icmp sge i32 %2068, 15
  br i1 %2069, label %2070, label %2076

2070:                                             ; preds = %2064
  %2071 = load i32, i32* %4, align 4
  %2072 = icmp slt i32 %2071, 0
  br i1 %2072, label %2073, label %2074

2073:                                             ; preds = %2070
  store i32 65535, i32* %2, align 4
  br label %2075

2074:                                             ; preds = %2070
  store i32 0, i32* %2, align 4
  br label %2075

2075:                                             ; preds = %2074, %2073
  br label %2106

2076:                                             ; preds = %2064
  %2077 = load i32, i32* %5, align 4
  %2078 = icmp sgt i32 %2077, 0
  br i1 %2078, label %2079, label %2103

2079:                                             ; preds = %2076
  %2080 = load i32, i32* %4, align 4
  %2081 = icmp sgt i32 %2080, 32767
  br i1 %2081, label %2082, label %2096

2082:                                             ; preds = %2079
  %2083 = load i32, i32* %4, align 4
  %2084 = load i32, i32* %5, align 4
  %2085 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2084
  %2086 = load i32, i32* %2085, align 4
  %2087 = sdiv i32 %2083, %2086
  store i32 %2087, i32* %4, align 4
  %2088 = load i32, i32* %4, align 4
  %2089 = add nsw i32 %2088, 65536
  %2090 = load i32, i32* %5, align 4
  %2091 = sub nsw i32 15, %2090
  %2092 = add nsw i32 %2091, 1
  %2093 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2092
  %2094 = load i32, i32* %2093, align 4
  %2095 = sub nsw i32 %2089, %2094
  store i32 %2095, i32* %2, align 4
  br label %2102

2096:                                             ; preds = %2079
  %2097 = load i32, i32* %4, align 4
  %2098 = load i32, i32* %5, align 4
  %2099 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2098
  %2100 = load i32, i32* %2099, align 4
  %2101 = sdiv i32 %2097, %2100
  store i32 %2101, i32* %2, align 4
  br label %2102

2102:                                             ; preds = %2096, %2082
  br label %2105

2103:                                             ; preds = %2076
  %2104 = load i32, i32* %4, align 4
  store i32 %2104, i32* %2, align 4
  br label %2105

2105:                                             ; preds = %2103, %2102
  br label %2106

2106:                                             ; preds = %2105, %2075
  %2107 = load i32, i32* %2, align 4
  store i32 %2107, i32* %62, align 4
  br label %1810, !llvm.loop !69

2108:                                             ; preds = %1810
  %2109 = load i32, i32* %63, align 4
  store i32 %2109, i32* %2, align 4
  %2110 = load i32, i32* %2, align 4
  store i32 %2110, i32* %49, align 4
  %2111 = load i32, i32* %50, align 4
  store i32 %2111, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %2112 = load i32, i32* %5, align 4
  %2113 = icmp sge i32 %2112, 15
  br i1 %2113, label %2114, label %2120

2114:                                             ; preds = %2108
  %2115 = load i32, i32* %4, align 4
  %2116 = icmp slt i32 %2115, 0
  br i1 %2116, label %2117, label %2118

2117:                                             ; preds = %2114
  store i32 65535, i32* %2, align 4
  br label %2119

2118:                                             ; preds = %2114
  store i32 0, i32* %2, align 4
  br label %2119

2119:                                             ; preds = %2118, %2117
  br label %2150

2120:                                             ; preds = %2108
  %2121 = load i32, i32* %5, align 4
  %2122 = icmp sgt i32 %2121, 0
  br i1 %2122, label %2123, label %2147

2123:                                             ; preds = %2120
  %2124 = load i32, i32* %4, align 4
  %2125 = icmp sgt i32 %2124, 32767
  br i1 %2125, label %2126, label %2140

2126:                                             ; preds = %2123
  %2127 = load i32, i32* %4, align 4
  %2128 = load i32, i32* %5, align 4
  %2129 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2128
  %2130 = load i32, i32* %2129, align 4
  %2131 = sdiv i32 %2127, %2130
  store i32 %2131, i32* %4, align 4
  %2132 = load i32, i32* %4, align 4
  %2133 = add nsw i32 %2132, 65536
  %2134 = load i32, i32* %5, align 4
  %2135 = sub nsw i32 15, %2134
  %2136 = add nsw i32 %2135, 1
  %2137 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2136
  %2138 = load i32, i32* %2137, align 4
  %2139 = sub nsw i32 %2133, %2138
  store i32 %2139, i32* %2, align 4
  br label %2146

2140:                                             ; preds = %2123
  %2141 = load i32, i32* %4, align 4
  %2142 = load i32, i32* %5, align 4
  %2143 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2142
  %2144 = load i32, i32* %2143, align 4
  %2145 = sdiv i32 %2141, %2144
  store i32 %2145, i32* %2, align 4
  br label %2146

2146:                                             ; preds = %2140, %2126
  br label %2149

2147:                                             ; preds = %2120
  %2148 = load i32, i32* %4, align 4
  store i32 %2148, i32* %2, align 4
  br label %2149

2149:                                             ; preds = %2147, %2146
  br label %2150

2150:                                             ; preds = %2149, %2119
  %2151 = load i32, i32* %2, align 4
  store i32 %2151, i32* %50, align 4
  br label %1470, !llvm.loop !70

2152:                                             ; preds = %1470
  %2153 = load i32, i32* %51, align 4
  store i32 %2153, i32* %2, align 4
  %2154 = load i32, i32* %2, align 4
  %2155 = call i32 bitcast (i32 (...)* @putint to i32 (i32)*)(i32 %2154)
  %2156 = call i32 bitcast (i32 (...)* @putch to i32 (i32)*)(i32 10)
  %2157 = load i32, i32* %6, align 4
  %2158 = add nsw i32 %2157, 1
  store i32 %2158, i32* %6, align 4
  br label %1465, !llvm.loop !71

2159:                                             ; preds = %1465
  store i32 0, i32* %6, align 4
  br label %2160

2160:                                             ; preds = %2855, %2159
  %2161 = load i32, i32* %6, align 4
  %2162 = icmp slt i32 %2161, 16
  br i1 %2162, label %2163, label %2858

2163:                                             ; preds = %2160
  store i32 2, i32* %70, align 4
  %2164 = load i32, i32* %6, align 4
  store i32 %2164, i32* %71, align 4
  store i32 1, i32* %72, align 4
  br label %2165

2165:                                             ; preds = %2845, %2163
  %2166 = load i32, i32* %71, align 4
  %2167 = icmp sgt i32 %2166, 0
  br i1 %2167, label %2168, label %2847

2168:                                             ; preds = %2165
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2169 = load i32, i32* %71, align 4
  store i32 %2169, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %2170

2170:                                             ; preds = %2188, %2168
  %2171 = load i32, i32* %3, align 4
  %2172 = icmp slt i32 %2171, 16
  br i1 %2172, label %2173, label %2195

2173:                                             ; preds = %2170
  %2174 = load i32, i32* %4, align 4
  %2175 = srem i32 %2174, 2
  %2176 = icmp ne i32 %2175, 0
  br i1 %2176, label %2177, label %2188

2177:                                             ; preds = %2173
  %2178 = load i32, i32* %5, align 4
  %2179 = srem i32 %2178, 2
  %2180 = icmp ne i32 %2179, 0
  br i1 %2180, label %2181, label %2188

2181:                                             ; preds = %2177
  %2182 = load i32, i32* %2, align 4
  %2183 = load i32, i32* %3, align 4
  %2184 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2183
  %2185 = load i32, i32* %2184, align 4
  %2186 = mul nsw i32 1, %2185
  %2187 = add nsw i32 %2182, %2186
  store i32 %2187, i32* %2, align 4
  br label %2188

2188:                                             ; preds = %2181, %2177, %2173
  %2189 = load i32, i32* %4, align 4
  %2190 = sdiv i32 %2189, 2
  store i32 %2190, i32* %4, align 4
  %2191 = load i32, i32* %5, align 4
  %2192 = sdiv i32 %2191, 2
  store i32 %2192, i32* %5, align 4
  %2193 = load i32, i32* %3, align 4
  %2194 = add nsw i32 %2193, 1
  store i32 %2194, i32* %3, align 4
  br label %2170, !llvm.loop !72

2195:                                             ; preds = %2170
  %2196 = load i32, i32* %2, align 4
  %2197 = icmp ne i32 %2196, 0
  br i1 %2197, label %2198, label %2502

2198:                                             ; preds = %2195
  %2199 = load i32, i32* %72, align 4
  store i32 %2199, i32* %73, align 4
  %2200 = load i32, i32* %70, align 4
  store i32 %2200, i32* %74, align 4
  store i32 0, i32* %75, align 4
  br label %2201

2201:                                             ; preds = %2497, %2198
  %2202 = load i32, i32* %74, align 4
  %2203 = icmp ne i32 %2202, 0
  br i1 %2203, label %2204, label %2499

2204:                                             ; preds = %2201
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2205 = load i32, i32* %74, align 4
  store i32 %2205, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %2206

2206:                                             ; preds = %2224, %2204
  %2207 = load i32, i32* %3, align 4
  %2208 = icmp slt i32 %2207, 16
  br i1 %2208, label %2209, label %2231

2209:                                             ; preds = %2206
  %2210 = load i32, i32* %4, align 4
  %2211 = srem i32 %2210, 2
  %2212 = icmp ne i32 %2211, 0
  br i1 %2212, label %2213, label %2224

2213:                                             ; preds = %2209
  %2214 = load i32, i32* %5, align 4
  %2215 = srem i32 %2214, 2
  %2216 = icmp ne i32 %2215, 0
  br i1 %2216, label %2217, label %2224

2217:                                             ; preds = %2213
  %2218 = load i32, i32* %2, align 4
  %2219 = load i32, i32* %3, align 4
  %2220 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2219
  %2221 = load i32, i32* %2220, align 4
  %2222 = mul nsw i32 1, %2221
  %2223 = add nsw i32 %2218, %2222
  store i32 %2223, i32* %2, align 4
  br label %2224

2224:                                             ; preds = %2217, %2213, %2209
  %2225 = load i32, i32* %4, align 4
  %2226 = sdiv i32 %2225, 2
  store i32 %2226, i32* %4, align 4
  %2227 = load i32, i32* %5, align 4
  %2228 = sdiv i32 %2227, 2
  store i32 %2228, i32* %5, align 4
  %2229 = load i32, i32* %3, align 4
  %2230 = add nsw i32 %2229, 1
  store i32 %2230, i32* %3, align 4
  br label %2206, !llvm.loop !73

2231:                                             ; preds = %2206
  %2232 = load i32, i32* %2, align 4
  %2233 = icmp ne i32 %2232, 0
  br i1 %2233, label %2234, label %2346

2234:                                             ; preds = %2231
  %2235 = load i32, i32* %75, align 4
  store i32 %2235, i32* %76, align 4
  %2236 = load i32, i32* %73, align 4
  store i32 %2236, i32* %77, align 4
  br label %2237

2237:                                             ; preds = %2340, %2234
  %2238 = load i32, i32* %77, align 4
  %2239 = icmp ne i32 %2238, 0
  br i1 %2239, label %2240, label %2343

2240:                                             ; preds = %2237
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2241 = load i32, i32* %76, align 4
  store i32 %2241, i32* %4, align 4
  %2242 = load i32, i32* %77, align 4
  store i32 %2242, i32* %5, align 4
  br label %2243

2243:                                             ; preds = %2274, %2240
  %2244 = load i32, i32* %3, align 4
  %2245 = icmp slt i32 %2244, 16
  br i1 %2245, label %2246, label %2281

2246:                                             ; preds = %2243
  %2247 = load i32, i32* %4, align 4
  %2248 = srem i32 %2247, 2
  %2249 = icmp ne i32 %2248, 0
  br i1 %2249, label %2250, label %2262

2250:                                             ; preds = %2246
  %2251 = load i32, i32* %5, align 4
  %2252 = srem i32 %2251, 2
  %2253 = icmp eq i32 %2252, 0
  br i1 %2253, label %2254, label %2261

2254:                                             ; preds = %2250
  %2255 = load i32, i32* %2, align 4
  %2256 = load i32, i32* %3, align 4
  %2257 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2256
  %2258 = load i32, i32* %2257, align 4
  %2259 = mul nsw i32 1, %2258
  %2260 = add nsw i32 %2255, %2259
  store i32 %2260, i32* %2, align 4
  br label %2261

2261:                                             ; preds = %2254, %2250
  br label %2274

2262:                                             ; preds = %2246
  %2263 = load i32, i32* %5, align 4
  %2264 = srem i32 %2263, 2
  %2265 = icmp ne i32 %2264, 0
  br i1 %2265, label %2266, label %2273

2266:                                             ; preds = %2262
  %2267 = load i32, i32* %2, align 4
  %2268 = load i32, i32* %3, align 4
  %2269 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2268
  %2270 = load i32, i32* %2269, align 4
  %2271 = mul nsw i32 1, %2270
  %2272 = add nsw i32 %2267, %2271
  store i32 %2272, i32* %2, align 4
  br label %2273

2273:                                             ; preds = %2266, %2262
  br label %2274

2274:                                             ; preds = %2273, %2261
  %2275 = load i32, i32* %4, align 4
  %2276 = sdiv i32 %2275, 2
  store i32 %2276, i32* %4, align 4
  %2277 = load i32, i32* %5, align 4
  %2278 = sdiv i32 %2277, 2
  store i32 %2278, i32* %5, align 4
  %2279 = load i32, i32* %3, align 4
  %2280 = add nsw i32 %2279, 1
  store i32 %2280, i32* %3, align 4
  br label %2243, !llvm.loop !74

2281:                                             ; preds = %2243
  %2282 = load i32, i32* %2, align 4
  store i32 %2282, i32* %78, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2283 = load i32, i32* %76, align 4
  store i32 %2283, i32* %4, align 4
  %2284 = load i32, i32* %77, align 4
  store i32 %2284, i32* %5, align 4
  br label %2285

2285:                                             ; preds = %2303, %2281
  %2286 = load i32, i32* %3, align 4
  %2287 = icmp slt i32 %2286, 16
  br i1 %2287, label %2288, label %2310

2288:                                             ; preds = %2285
  %2289 = load i32, i32* %4, align 4
  %2290 = srem i32 %2289, 2
  %2291 = icmp ne i32 %2290, 0
  br i1 %2291, label %2292, label %2303

2292:                                             ; preds = %2288
  %2293 = load i32, i32* %5, align 4
  %2294 = srem i32 %2293, 2
  %2295 = icmp ne i32 %2294, 0
  br i1 %2295, label %2296, label %2303

2296:                                             ; preds = %2292
  %2297 = load i32, i32* %2, align 4
  %2298 = load i32, i32* %3, align 4
  %2299 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2298
  %2300 = load i32, i32* %2299, align 4
  %2301 = mul nsw i32 1, %2300
  %2302 = add nsw i32 %2297, %2301
  store i32 %2302, i32* %2, align 4
  br label %2303

2303:                                             ; preds = %2296, %2292, %2288
  %2304 = load i32, i32* %4, align 4
  %2305 = sdiv i32 %2304, 2
  store i32 %2305, i32* %4, align 4
  %2306 = load i32, i32* %5, align 4
  %2307 = sdiv i32 %2306, 2
  store i32 %2307, i32* %5, align 4
  %2308 = load i32, i32* %3, align 4
  %2309 = add nsw i32 %2308, 1
  store i32 %2309, i32* %3, align 4
  br label %2285, !llvm.loop !75

2310:                                             ; preds = %2285
  %2311 = load i32, i32* %2, align 4
  store i32 %2311, i32* %77, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2312 = load i32, i32* %77, align 4
  %2313 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %2314 = mul nsw i32 %2312, %2313
  store i32 %2314, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %2315

2315:                                             ; preds = %2333, %2310
  %2316 = load i32, i32* %3, align 4
  %2317 = icmp slt i32 %2316, 16
  br i1 %2317, label %2318, label %2340

2318:                                             ; preds = %2315
  %2319 = load i32, i32* %4, align 4
  %2320 = srem i32 %2319, 2
  %2321 = icmp ne i32 %2320, 0
  br i1 %2321, label %2322, label %2333

2322:                                             ; preds = %2318
  %2323 = load i32, i32* %5, align 4
  %2324 = srem i32 %2323, 2
  %2325 = icmp ne i32 %2324, 0
  br i1 %2325, label %2326, label %2333

2326:                                             ; preds = %2322
  %2327 = load i32, i32* %2, align 4
  %2328 = load i32, i32* %3, align 4
  %2329 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2328
  %2330 = load i32, i32* %2329, align 4
  %2331 = mul nsw i32 1, %2330
  %2332 = add nsw i32 %2327, %2331
  store i32 %2332, i32* %2, align 4
  br label %2333

2333:                                             ; preds = %2326, %2322, %2318
  %2334 = load i32, i32* %4, align 4
  %2335 = sdiv i32 %2334, 2
  store i32 %2335, i32* %4, align 4
  %2336 = load i32, i32* %5, align 4
  %2337 = sdiv i32 %2336, 2
  store i32 %2337, i32* %5, align 4
  %2338 = load i32, i32* %3, align 4
  %2339 = add nsw i32 %2338, 1
  store i32 %2339, i32* %3, align 4
  br label %2315, !llvm.loop !76

2340:                                             ; preds = %2315
  %2341 = load i32, i32* %2, align 4
  store i32 %2341, i32* %77, align 4
  %2342 = load i32, i32* %78, align 4
  store i32 %2342, i32* %76, align 4
  br label %2237, !llvm.loop !77

2343:                                             ; preds = %2237
  %2344 = load i32, i32* %76, align 4
  store i32 %2344, i32* %2, align 4
  %2345 = load i32, i32* %2, align 4
  store i32 %2345, i32* %75, align 4
  br label %2346

2346:                                             ; preds = %2343, %2231
  %2347 = load i32, i32* %73, align 4
  store i32 %2347, i32* %79, align 4
  %2348 = load i32, i32* %73, align 4
  store i32 %2348, i32* %80, align 4
  br label %2349

2349:                                             ; preds = %2452, %2346
  %2350 = load i32, i32* %80, align 4
  %2351 = icmp ne i32 %2350, 0
  br i1 %2351, label %2352, label %2455

2352:                                             ; preds = %2349
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2353 = load i32, i32* %79, align 4
  store i32 %2353, i32* %4, align 4
  %2354 = load i32, i32* %80, align 4
  store i32 %2354, i32* %5, align 4
  br label %2355

2355:                                             ; preds = %2386, %2352
  %2356 = load i32, i32* %3, align 4
  %2357 = icmp slt i32 %2356, 16
  br i1 %2357, label %2358, label %2393

2358:                                             ; preds = %2355
  %2359 = load i32, i32* %4, align 4
  %2360 = srem i32 %2359, 2
  %2361 = icmp ne i32 %2360, 0
  br i1 %2361, label %2362, label %2374

2362:                                             ; preds = %2358
  %2363 = load i32, i32* %5, align 4
  %2364 = srem i32 %2363, 2
  %2365 = icmp eq i32 %2364, 0
  br i1 %2365, label %2366, label %2373

2366:                                             ; preds = %2362
  %2367 = load i32, i32* %2, align 4
  %2368 = load i32, i32* %3, align 4
  %2369 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2368
  %2370 = load i32, i32* %2369, align 4
  %2371 = mul nsw i32 1, %2370
  %2372 = add nsw i32 %2367, %2371
  store i32 %2372, i32* %2, align 4
  br label %2373

2373:                                             ; preds = %2366, %2362
  br label %2386

2374:                                             ; preds = %2358
  %2375 = load i32, i32* %5, align 4
  %2376 = srem i32 %2375, 2
  %2377 = icmp ne i32 %2376, 0
  br i1 %2377, label %2378, label %2385

2378:                                             ; preds = %2374
  %2379 = load i32, i32* %2, align 4
  %2380 = load i32, i32* %3, align 4
  %2381 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2380
  %2382 = load i32, i32* %2381, align 4
  %2383 = mul nsw i32 1, %2382
  %2384 = add nsw i32 %2379, %2383
  store i32 %2384, i32* %2, align 4
  br label %2385

2385:                                             ; preds = %2378, %2374
  br label %2386

2386:                                             ; preds = %2385, %2373
  %2387 = load i32, i32* %4, align 4
  %2388 = sdiv i32 %2387, 2
  store i32 %2388, i32* %4, align 4
  %2389 = load i32, i32* %5, align 4
  %2390 = sdiv i32 %2389, 2
  store i32 %2390, i32* %5, align 4
  %2391 = load i32, i32* %3, align 4
  %2392 = add nsw i32 %2391, 1
  store i32 %2392, i32* %3, align 4
  br label %2355, !llvm.loop !78

2393:                                             ; preds = %2355
  %2394 = load i32, i32* %2, align 4
  store i32 %2394, i32* %81, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2395 = load i32, i32* %79, align 4
  store i32 %2395, i32* %4, align 4
  %2396 = load i32, i32* %80, align 4
  store i32 %2396, i32* %5, align 4
  br label %2397

2397:                                             ; preds = %2415, %2393
  %2398 = load i32, i32* %3, align 4
  %2399 = icmp slt i32 %2398, 16
  br i1 %2399, label %2400, label %2422

2400:                                             ; preds = %2397
  %2401 = load i32, i32* %4, align 4
  %2402 = srem i32 %2401, 2
  %2403 = icmp ne i32 %2402, 0
  br i1 %2403, label %2404, label %2415

2404:                                             ; preds = %2400
  %2405 = load i32, i32* %5, align 4
  %2406 = srem i32 %2405, 2
  %2407 = icmp ne i32 %2406, 0
  br i1 %2407, label %2408, label %2415

2408:                                             ; preds = %2404
  %2409 = load i32, i32* %2, align 4
  %2410 = load i32, i32* %3, align 4
  %2411 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2410
  %2412 = load i32, i32* %2411, align 4
  %2413 = mul nsw i32 1, %2412
  %2414 = add nsw i32 %2409, %2413
  store i32 %2414, i32* %2, align 4
  br label %2415

2415:                                             ; preds = %2408, %2404, %2400
  %2416 = load i32, i32* %4, align 4
  %2417 = sdiv i32 %2416, 2
  store i32 %2417, i32* %4, align 4
  %2418 = load i32, i32* %5, align 4
  %2419 = sdiv i32 %2418, 2
  store i32 %2419, i32* %5, align 4
  %2420 = load i32, i32* %3, align 4
  %2421 = add nsw i32 %2420, 1
  store i32 %2421, i32* %3, align 4
  br label %2397, !llvm.loop !79

2422:                                             ; preds = %2397
  %2423 = load i32, i32* %2, align 4
  store i32 %2423, i32* %80, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2424 = load i32, i32* %80, align 4
  %2425 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %2426 = mul nsw i32 %2424, %2425
  store i32 %2426, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %2427

2427:                                             ; preds = %2445, %2422
  %2428 = load i32, i32* %3, align 4
  %2429 = icmp slt i32 %2428, 16
  br i1 %2429, label %2430, label %2452

2430:                                             ; preds = %2427
  %2431 = load i32, i32* %4, align 4
  %2432 = srem i32 %2431, 2
  %2433 = icmp ne i32 %2432, 0
  br i1 %2433, label %2434, label %2445

2434:                                             ; preds = %2430
  %2435 = load i32, i32* %5, align 4
  %2436 = srem i32 %2435, 2
  %2437 = icmp ne i32 %2436, 0
  br i1 %2437, label %2438, label %2445

2438:                                             ; preds = %2434
  %2439 = load i32, i32* %2, align 4
  %2440 = load i32, i32* %3, align 4
  %2441 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2440
  %2442 = load i32, i32* %2441, align 4
  %2443 = mul nsw i32 1, %2442
  %2444 = add nsw i32 %2439, %2443
  store i32 %2444, i32* %2, align 4
  br label %2445

2445:                                             ; preds = %2438, %2434, %2430
  %2446 = load i32, i32* %4, align 4
  %2447 = sdiv i32 %2446, 2
  store i32 %2447, i32* %4, align 4
  %2448 = load i32, i32* %5, align 4
  %2449 = sdiv i32 %2448, 2
  store i32 %2449, i32* %5, align 4
  %2450 = load i32, i32* %3, align 4
  %2451 = add nsw i32 %2450, 1
  store i32 %2451, i32* %3, align 4
  br label %2427, !llvm.loop !80

2452:                                             ; preds = %2427
  %2453 = load i32, i32* %2, align 4
  store i32 %2453, i32* %80, align 4
  %2454 = load i32, i32* %81, align 4
  store i32 %2454, i32* %79, align 4
  br label %2349, !llvm.loop !81

2455:                                             ; preds = %2349
  %2456 = load i32, i32* %79, align 4
  store i32 %2456, i32* %2, align 4
  %2457 = load i32, i32* %2, align 4
  store i32 %2457, i32* %73, align 4
  %2458 = load i32, i32* %74, align 4
  store i32 %2458, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %2459 = load i32, i32* %5, align 4
  %2460 = icmp sge i32 %2459, 15
  br i1 %2460, label %2461, label %2467

2461:                                             ; preds = %2455
  %2462 = load i32, i32* %4, align 4
  %2463 = icmp slt i32 %2462, 0
  br i1 %2463, label %2464, label %2465

2464:                                             ; preds = %2461
  store i32 65535, i32* %2, align 4
  br label %2466

2465:                                             ; preds = %2461
  store i32 0, i32* %2, align 4
  br label %2466

2466:                                             ; preds = %2465, %2464
  br label %2497

2467:                                             ; preds = %2455
  %2468 = load i32, i32* %5, align 4
  %2469 = icmp sgt i32 %2468, 0
  br i1 %2469, label %2470, label %2494

2470:                                             ; preds = %2467
  %2471 = load i32, i32* %4, align 4
  %2472 = icmp sgt i32 %2471, 32767
  br i1 %2472, label %2473, label %2487

2473:                                             ; preds = %2470
  %2474 = load i32, i32* %4, align 4
  %2475 = load i32, i32* %5, align 4
  %2476 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2475
  %2477 = load i32, i32* %2476, align 4
  %2478 = sdiv i32 %2474, %2477
  store i32 %2478, i32* %4, align 4
  %2479 = load i32, i32* %4, align 4
  %2480 = add nsw i32 %2479, 65536
  %2481 = load i32, i32* %5, align 4
  %2482 = sub nsw i32 15, %2481
  %2483 = add nsw i32 %2482, 1
  %2484 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2483
  %2485 = load i32, i32* %2484, align 4
  %2486 = sub nsw i32 %2480, %2485
  store i32 %2486, i32* %2, align 4
  br label %2493

2487:                                             ; preds = %2470
  %2488 = load i32, i32* %4, align 4
  %2489 = load i32, i32* %5, align 4
  %2490 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2489
  %2491 = load i32, i32* %2490, align 4
  %2492 = sdiv i32 %2488, %2491
  store i32 %2492, i32* %2, align 4
  br label %2493

2493:                                             ; preds = %2487, %2473
  br label %2496

2494:                                             ; preds = %2467
  %2495 = load i32, i32* %4, align 4
  store i32 %2495, i32* %2, align 4
  br label %2496

2496:                                             ; preds = %2494, %2493
  br label %2497

2497:                                             ; preds = %2496, %2466
  %2498 = load i32, i32* %2, align 4
  store i32 %2498, i32* %74, align 4
  br label %2201, !llvm.loop !82

2499:                                             ; preds = %2201
  %2500 = load i32, i32* %75, align 4
  store i32 %2500, i32* %2, align 4
  %2501 = load i32, i32* %2, align 4
  store i32 %2501, i32* %72, align 4
  br label %2502

2502:                                             ; preds = %2499, %2195
  %2503 = load i32, i32* %70, align 4
  store i32 %2503, i32* %82, align 4
  %2504 = load i32, i32* %70, align 4
  store i32 %2504, i32* %83, align 4
  store i32 0, i32* %84, align 4
  br label %2505

2505:                                             ; preds = %2801, %2502
  %2506 = load i32, i32* %83, align 4
  %2507 = icmp ne i32 %2506, 0
  br i1 %2507, label %2508, label %2803

2508:                                             ; preds = %2505
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2509 = load i32, i32* %83, align 4
  store i32 %2509, i32* %4, align 4
  store i32 1, i32* %5, align 4
  br label %2510

2510:                                             ; preds = %2528, %2508
  %2511 = load i32, i32* %3, align 4
  %2512 = icmp slt i32 %2511, 16
  br i1 %2512, label %2513, label %2535

2513:                                             ; preds = %2510
  %2514 = load i32, i32* %4, align 4
  %2515 = srem i32 %2514, 2
  %2516 = icmp ne i32 %2515, 0
  br i1 %2516, label %2517, label %2528

2517:                                             ; preds = %2513
  %2518 = load i32, i32* %5, align 4
  %2519 = srem i32 %2518, 2
  %2520 = icmp ne i32 %2519, 0
  br i1 %2520, label %2521, label %2528

2521:                                             ; preds = %2517
  %2522 = load i32, i32* %2, align 4
  %2523 = load i32, i32* %3, align 4
  %2524 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2523
  %2525 = load i32, i32* %2524, align 4
  %2526 = mul nsw i32 1, %2525
  %2527 = add nsw i32 %2522, %2526
  store i32 %2527, i32* %2, align 4
  br label %2528

2528:                                             ; preds = %2521, %2517, %2513
  %2529 = load i32, i32* %4, align 4
  %2530 = sdiv i32 %2529, 2
  store i32 %2530, i32* %4, align 4
  %2531 = load i32, i32* %5, align 4
  %2532 = sdiv i32 %2531, 2
  store i32 %2532, i32* %5, align 4
  %2533 = load i32, i32* %3, align 4
  %2534 = add nsw i32 %2533, 1
  store i32 %2534, i32* %3, align 4
  br label %2510, !llvm.loop !83

2535:                                             ; preds = %2510
  %2536 = load i32, i32* %2, align 4
  %2537 = icmp ne i32 %2536, 0
  br i1 %2537, label %2538, label %2650

2538:                                             ; preds = %2535
  %2539 = load i32, i32* %84, align 4
  store i32 %2539, i32* %85, align 4
  %2540 = load i32, i32* %82, align 4
  store i32 %2540, i32* %86, align 4
  br label %2541

2541:                                             ; preds = %2644, %2538
  %2542 = load i32, i32* %86, align 4
  %2543 = icmp ne i32 %2542, 0
  br i1 %2543, label %2544, label %2647

2544:                                             ; preds = %2541
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2545 = load i32, i32* %85, align 4
  store i32 %2545, i32* %4, align 4
  %2546 = load i32, i32* %86, align 4
  store i32 %2546, i32* %5, align 4
  br label %2547

2547:                                             ; preds = %2578, %2544
  %2548 = load i32, i32* %3, align 4
  %2549 = icmp slt i32 %2548, 16
  br i1 %2549, label %2550, label %2585

2550:                                             ; preds = %2547
  %2551 = load i32, i32* %4, align 4
  %2552 = srem i32 %2551, 2
  %2553 = icmp ne i32 %2552, 0
  br i1 %2553, label %2554, label %2566

2554:                                             ; preds = %2550
  %2555 = load i32, i32* %5, align 4
  %2556 = srem i32 %2555, 2
  %2557 = icmp eq i32 %2556, 0
  br i1 %2557, label %2558, label %2565

2558:                                             ; preds = %2554
  %2559 = load i32, i32* %2, align 4
  %2560 = load i32, i32* %3, align 4
  %2561 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2560
  %2562 = load i32, i32* %2561, align 4
  %2563 = mul nsw i32 1, %2562
  %2564 = add nsw i32 %2559, %2563
  store i32 %2564, i32* %2, align 4
  br label %2565

2565:                                             ; preds = %2558, %2554
  br label %2578

2566:                                             ; preds = %2550
  %2567 = load i32, i32* %5, align 4
  %2568 = srem i32 %2567, 2
  %2569 = icmp ne i32 %2568, 0
  br i1 %2569, label %2570, label %2577

2570:                                             ; preds = %2566
  %2571 = load i32, i32* %2, align 4
  %2572 = load i32, i32* %3, align 4
  %2573 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2572
  %2574 = load i32, i32* %2573, align 4
  %2575 = mul nsw i32 1, %2574
  %2576 = add nsw i32 %2571, %2575
  store i32 %2576, i32* %2, align 4
  br label %2577

2577:                                             ; preds = %2570, %2566
  br label %2578

2578:                                             ; preds = %2577, %2565
  %2579 = load i32, i32* %4, align 4
  %2580 = sdiv i32 %2579, 2
  store i32 %2580, i32* %4, align 4
  %2581 = load i32, i32* %5, align 4
  %2582 = sdiv i32 %2581, 2
  store i32 %2582, i32* %5, align 4
  %2583 = load i32, i32* %3, align 4
  %2584 = add nsw i32 %2583, 1
  store i32 %2584, i32* %3, align 4
  br label %2547, !llvm.loop !84

2585:                                             ; preds = %2547
  %2586 = load i32, i32* %2, align 4
  store i32 %2586, i32* %87, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2587 = load i32, i32* %85, align 4
  store i32 %2587, i32* %4, align 4
  %2588 = load i32, i32* %86, align 4
  store i32 %2588, i32* %5, align 4
  br label %2589

2589:                                             ; preds = %2607, %2585
  %2590 = load i32, i32* %3, align 4
  %2591 = icmp slt i32 %2590, 16
  br i1 %2591, label %2592, label %2614

2592:                                             ; preds = %2589
  %2593 = load i32, i32* %4, align 4
  %2594 = srem i32 %2593, 2
  %2595 = icmp ne i32 %2594, 0
  br i1 %2595, label %2596, label %2607

2596:                                             ; preds = %2592
  %2597 = load i32, i32* %5, align 4
  %2598 = srem i32 %2597, 2
  %2599 = icmp ne i32 %2598, 0
  br i1 %2599, label %2600, label %2607

2600:                                             ; preds = %2596
  %2601 = load i32, i32* %2, align 4
  %2602 = load i32, i32* %3, align 4
  %2603 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2602
  %2604 = load i32, i32* %2603, align 4
  %2605 = mul nsw i32 1, %2604
  %2606 = add nsw i32 %2601, %2605
  store i32 %2606, i32* %2, align 4
  br label %2607

2607:                                             ; preds = %2600, %2596, %2592
  %2608 = load i32, i32* %4, align 4
  %2609 = sdiv i32 %2608, 2
  store i32 %2609, i32* %4, align 4
  %2610 = load i32, i32* %5, align 4
  %2611 = sdiv i32 %2610, 2
  store i32 %2611, i32* %5, align 4
  %2612 = load i32, i32* %3, align 4
  %2613 = add nsw i32 %2612, 1
  store i32 %2613, i32* %3, align 4
  br label %2589, !llvm.loop !85

2614:                                             ; preds = %2589
  %2615 = load i32, i32* %2, align 4
  store i32 %2615, i32* %86, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2616 = load i32, i32* %86, align 4
  %2617 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %2618 = mul nsw i32 %2616, %2617
  store i32 %2618, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %2619

2619:                                             ; preds = %2637, %2614
  %2620 = load i32, i32* %3, align 4
  %2621 = icmp slt i32 %2620, 16
  br i1 %2621, label %2622, label %2644

2622:                                             ; preds = %2619
  %2623 = load i32, i32* %4, align 4
  %2624 = srem i32 %2623, 2
  %2625 = icmp ne i32 %2624, 0
  br i1 %2625, label %2626, label %2637

2626:                                             ; preds = %2622
  %2627 = load i32, i32* %5, align 4
  %2628 = srem i32 %2627, 2
  %2629 = icmp ne i32 %2628, 0
  br i1 %2629, label %2630, label %2637

2630:                                             ; preds = %2626
  %2631 = load i32, i32* %2, align 4
  %2632 = load i32, i32* %3, align 4
  %2633 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2632
  %2634 = load i32, i32* %2633, align 4
  %2635 = mul nsw i32 1, %2634
  %2636 = add nsw i32 %2631, %2635
  store i32 %2636, i32* %2, align 4
  br label %2637

2637:                                             ; preds = %2630, %2626, %2622
  %2638 = load i32, i32* %4, align 4
  %2639 = sdiv i32 %2638, 2
  store i32 %2639, i32* %4, align 4
  %2640 = load i32, i32* %5, align 4
  %2641 = sdiv i32 %2640, 2
  store i32 %2641, i32* %5, align 4
  %2642 = load i32, i32* %3, align 4
  %2643 = add nsw i32 %2642, 1
  store i32 %2643, i32* %3, align 4
  br label %2619, !llvm.loop !86

2644:                                             ; preds = %2619
  %2645 = load i32, i32* %2, align 4
  store i32 %2645, i32* %86, align 4
  %2646 = load i32, i32* %87, align 4
  store i32 %2646, i32* %85, align 4
  br label %2541, !llvm.loop !87

2647:                                             ; preds = %2541
  %2648 = load i32, i32* %85, align 4
  store i32 %2648, i32* %2, align 4
  %2649 = load i32, i32* %2, align 4
  store i32 %2649, i32* %84, align 4
  br label %2650

2650:                                             ; preds = %2647, %2535
  %2651 = load i32, i32* %82, align 4
  store i32 %2651, i32* %88, align 4
  %2652 = load i32, i32* %82, align 4
  store i32 %2652, i32* %89, align 4
  br label %2653

2653:                                             ; preds = %2756, %2650
  %2654 = load i32, i32* %89, align 4
  %2655 = icmp ne i32 %2654, 0
  br i1 %2655, label %2656, label %2759

2656:                                             ; preds = %2653
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2657 = load i32, i32* %88, align 4
  store i32 %2657, i32* %4, align 4
  %2658 = load i32, i32* %89, align 4
  store i32 %2658, i32* %5, align 4
  br label %2659

2659:                                             ; preds = %2690, %2656
  %2660 = load i32, i32* %3, align 4
  %2661 = icmp slt i32 %2660, 16
  br i1 %2661, label %2662, label %2697

2662:                                             ; preds = %2659
  %2663 = load i32, i32* %4, align 4
  %2664 = srem i32 %2663, 2
  %2665 = icmp ne i32 %2664, 0
  br i1 %2665, label %2666, label %2678

2666:                                             ; preds = %2662
  %2667 = load i32, i32* %5, align 4
  %2668 = srem i32 %2667, 2
  %2669 = icmp eq i32 %2668, 0
  br i1 %2669, label %2670, label %2677

2670:                                             ; preds = %2666
  %2671 = load i32, i32* %2, align 4
  %2672 = load i32, i32* %3, align 4
  %2673 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2672
  %2674 = load i32, i32* %2673, align 4
  %2675 = mul nsw i32 1, %2674
  %2676 = add nsw i32 %2671, %2675
  store i32 %2676, i32* %2, align 4
  br label %2677

2677:                                             ; preds = %2670, %2666
  br label %2690

2678:                                             ; preds = %2662
  %2679 = load i32, i32* %5, align 4
  %2680 = srem i32 %2679, 2
  %2681 = icmp ne i32 %2680, 0
  br i1 %2681, label %2682, label %2689

2682:                                             ; preds = %2678
  %2683 = load i32, i32* %2, align 4
  %2684 = load i32, i32* %3, align 4
  %2685 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2684
  %2686 = load i32, i32* %2685, align 4
  %2687 = mul nsw i32 1, %2686
  %2688 = add nsw i32 %2683, %2687
  store i32 %2688, i32* %2, align 4
  br label %2689

2689:                                             ; preds = %2682, %2678
  br label %2690

2690:                                             ; preds = %2689, %2677
  %2691 = load i32, i32* %4, align 4
  %2692 = sdiv i32 %2691, 2
  store i32 %2692, i32* %4, align 4
  %2693 = load i32, i32* %5, align 4
  %2694 = sdiv i32 %2693, 2
  store i32 %2694, i32* %5, align 4
  %2695 = load i32, i32* %3, align 4
  %2696 = add nsw i32 %2695, 1
  store i32 %2696, i32* %3, align 4
  br label %2659, !llvm.loop !88

2697:                                             ; preds = %2659
  %2698 = load i32, i32* %2, align 4
  store i32 %2698, i32* %90, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2699 = load i32, i32* %88, align 4
  store i32 %2699, i32* %4, align 4
  %2700 = load i32, i32* %89, align 4
  store i32 %2700, i32* %5, align 4
  br label %2701

2701:                                             ; preds = %2719, %2697
  %2702 = load i32, i32* %3, align 4
  %2703 = icmp slt i32 %2702, 16
  br i1 %2703, label %2704, label %2726

2704:                                             ; preds = %2701
  %2705 = load i32, i32* %4, align 4
  %2706 = srem i32 %2705, 2
  %2707 = icmp ne i32 %2706, 0
  br i1 %2707, label %2708, label %2719

2708:                                             ; preds = %2704
  %2709 = load i32, i32* %5, align 4
  %2710 = srem i32 %2709, 2
  %2711 = icmp ne i32 %2710, 0
  br i1 %2711, label %2712, label %2719

2712:                                             ; preds = %2708
  %2713 = load i32, i32* %2, align 4
  %2714 = load i32, i32* %3, align 4
  %2715 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2714
  %2716 = load i32, i32* %2715, align 4
  %2717 = mul nsw i32 1, %2716
  %2718 = add nsw i32 %2713, %2717
  store i32 %2718, i32* %2, align 4
  br label %2719

2719:                                             ; preds = %2712, %2708, %2704
  %2720 = load i32, i32* %4, align 4
  %2721 = sdiv i32 %2720, 2
  store i32 %2721, i32* %4, align 4
  %2722 = load i32, i32* %5, align 4
  %2723 = sdiv i32 %2722, 2
  store i32 %2723, i32* %5, align 4
  %2724 = load i32, i32* %3, align 4
  %2725 = add nsw i32 %2724, 1
  store i32 %2725, i32* %3, align 4
  br label %2701, !llvm.loop !89

2726:                                             ; preds = %2701
  %2727 = load i32, i32* %2, align 4
  store i32 %2727, i32* %89, align 4
  store i32 0, i32* %2, align 4
  store i32 0, i32* %3, align 4
  %2728 = load i32, i32* %89, align 4
  %2729 = load i32, i32* getelementptr inbounds ([16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1), align 4
  %2730 = mul nsw i32 %2728, %2729
  store i32 %2730, i32* %4, align 4
  store i32 65535, i32* %5, align 4
  br label %2731

2731:                                             ; preds = %2749, %2726
  %2732 = load i32, i32* %3, align 4
  %2733 = icmp slt i32 %2732, 16
  br i1 %2733, label %2734, label %2756

2734:                                             ; preds = %2731
  %2735 = load i32, i32* %4, align 4
  %2736 = srem i32 %2735, 2
  %2737 = icmp ne i32 %2736, 0
  br i1 %2737, label %2738, label %2749

2738:                                             ; preds = %2734
  %2739 = load i32, i32* %5, align 4
  %2740 = srem i32 %2739, 2
  %2741 = icmp ne i32 %2740, 0
  br i1 %2741, label %2742, label %2749

2742:                                             ; preds = %2738
  %2743 = load i32, i32* %2, align 4
  %2744 = load i32, i32* %3, align 4
  %2745 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2744
  %2746 = load i32, i32* %2745, align 4
  %2747 = mul nsw i32 1, %2746
  %2748 = add nsw i32 %2743, %2747
  store i32 %2748, i32* %2, align 4
  br label %2749

2749:                                             ; preds = %2742, %2738, %2734
  %2750 = load i32, i32* %4, align 4
  %2751 = sdiv i32 %2750, 2
  store i32 %2751, i32* %4, align 4
  %2752 = load i32, i32* %5, align 4
  %2753 = sdiv i32 %2752, 2
  store i32 %2753, i32* %5, align 4
  %2754 = load i32, i32* %3, align 4
  %2755 = add nsw i32 %2754, 1
  store i32 %2755, i32* %3, align 4
  br label %2731, !llvm.loop !90

2756:                                             ; preds = %2731
  %2757 = load i32, i32* %2, align 4
  store i32 %2757, i32* %89, align 4
  %2758 = load i32, i32* %90, align 4
  store i32 %2758, i32* %88, align 4
  br label %2653, !llvm.loop !91

2759:                                             ; preds = %2653
  %2760 = load i32, i32* %88, align 4
  store i32 %2760, i32* %2, align 4
  %2761 = load i32, i32* %2, align 4
  store i32 %2761, i32* %82, align 4
  %2762 = load i32, i32* %83, align 4
  store i32 %2762, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %2763 = load i32, i32* %5, align 4
  %2764 = icmp sge i32 %2763, 15
  br i1 %2764, label %2765, label %2771

2765:                                             ; preds = %2759
  %2766 = load i32, i32* %4, align 4
  %2767 = icmp slt i32 %2766, 0
  br i1 %2767, label %2768, label %2769

2768:                                             ; preds = %2765
  store i32 65535, i32* %2, align 4
  br label %2770

2769:                                             ; preds = %2765
  store i32 0, i32* %2, align 4
  br label %2770

2770:                                             ; preds = %2769, %2768
  br label %2801

2771:                                             ; preds = %2759
  %2772 = load i32, i32* %5, align 4
  %2773 = icmp sgt i32 %2772, 0
  br i1 %2773, label %2774, label %2798

2774:                                             ; preds = %2771
  %2775 = load i32, i32* %4, align 4
  %2776 = icmp sgt i32 %2775, 32767
  br i1 %2776, label %2777, label %2791

2777:                                             ; preds = %2774
  %2778 = load i32, i32* %4, align 4
  %2779 = load i32, i32* %5, align 4
  %2780 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2779
  %2781 = load i32, i32* %2780, align 4
  %2782 = sdiv i32 %2778, %2781
  store i32 %2782, i32* %4, align 4
  %2783 = load i32, i32* %4, align 4
  %2784 = add nsw i32 %2783, 65536
  %2785 = load i32, i32* %5, align 4
  %2786 = sub nsw i32 15, %2785
  %2787 = add nsw i32 %2786, 1
  %2788 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2787
  %2789 = load i32, i32* %2788, align 4
  %2790 = sub nsw i32 %2784, %2789
  store i32 %2790, i32* %2, align 4
  br label %2797

2791:                                             ; preds = %2774
  %2792 = load i32, i32* %4, align 4
  %2793 = load i32, i32* %5, align 4
  %2794 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2793
  %2795 = load i32, i32* %2794, align 4
  %2796 = sdiv i32 %2792, %2795
  store i32 %2796, i32* %2, align 4
  br label %2797

2797:                                             ; preds = %2791, %2777
  br label %2800

2798:                                             ; preds = %2771
  %2799 = load i32, i32* %4, align 4
  store i32 %2799, i32* %2, align 4
  br label %2800

2800:                                             ; preds = %2798, %2797
  br label %2801

2801:                                             ; preds = %2800, %2770
  %2802 = load i32, i32* %2, align 4
  store i32 %2802, i32* %83, align 4
  br label %2505, !llvm.loop !92

2803:                                             ; preds = %2505
  %2804 = load i32, i32* %84, align 4
  store i32 %2804, i32* %2, align 4
  %2805 = load i32, i32* %2, align 4
  store i32 %2805, i32* %70, align 4
  %2806 = load i32, i32* %71, align 4
  store i32 %2806, i32* %4, align 4
  store i32 1, i32* %5, align 4
  %2807 = load i32, i32* %5, align 4
  %2808 = icmp sge i32 %2807, 15
  br i1 %2808, label %2809, label %2815

2809:                                             ; preds = %2803
  %2810 = load i32, i32* %4, align 4
  %2811 = icmp slt i32 %2810, 0
  br i1 %2811, label %2812, label %2813

2812:                                             ; preds = %2809
  store i32 65535, i32* %2, align 4
  br label %2814

2813:                                             ; preds = %2809
  store i32 0, i32* %2, align 4
  br label %2814

2814:                                             ; preds = %2813, %2812
  br label %2845

2815:                                             ; preds = %2803
  %2816 = load i32, i32* %5, align 4
  %2817 = icmp sgt i32 %2816, 0
  br i1 %2817, label %2818, label %2842

2818:                                             ; preds = %2815
  %2819 = load i32, i32* %4, align 4
  %2820 = icmp sgt i32 %2819, 32767
  br i1 %2820, label %2821, label %2835

2821:                                             ; preds = %2818
  %2822 = load i32, i32* %4, align 4
  %2823 = load i32, i32* %5, align 4
  %2824 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2823
  %2825 = load i32, i32* %2824, align 4
  %2826 = sdiv i32 %2822, %2825
  store i32 %2826, i32* %4, align 4
  %2827 = load i32, i32* %4, align 4
  %2828 = add nsw i32 %2827, 65536
  %2829 = load i32, i32* %5, align 4
  %2830 = sub nsw i32 15, %2829
  %2831 = add nsw i32 %2830, 1
  %2832 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2831
  %2833 = load i32, i32* %2832, align 4
  %2834 = sub nsw i32 %2828, %2833
  store i32 %2834, i32* %2, align 4
  br label %2841

2835:                                             ; preds = %2818
  %2836 = load i32, i32* %4, align 4
  %2837 = load i32, i32* %5, align 4
  %2838 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2837
  %2839 = load i32, i32* %2838, align 4
  %2840 = sdiv i32 %2836, %2839
  store i32 %2840, i32* %2, align 4
  br label %2841

2841:                                             ; preds = %2835, %2821
  br label %2844

2842:                                             ; preds = %2815
  %2843 = load i32, i32* %4, align 4
  store i32 %2843, i32* %2, align 4
  br label %2844

2844:                                             ; preds = %2842, %2841
  br label %2845

2845:                                             ; preds = %2844, %2814
  %2846 = load i32, i32* %2, align 4
  store i32 %2846, i32* %71, align 4
  br label %2165, !llvm.loop !93

2847:                                             ; preds = %2165
  %2848 = load i32, i32* %72, align 4
  store i32 %2848, i32* %2, align 4
  %2849 = load i32, i32* %6, align 4
  %2850 = getelementptr inbounds [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2849
  %2851 = load i32, i32* %2850, align 4
  %2852 = load i32, i32* %2, align 4
  %2853 = icmp ne i32 %2851, %2852
  br i1 %2853, label %2854, label %2855

2854:                                             ; preds = %2847
  store i32 1, i32* %1, align 4
  br label %2859

2855:                                             ; preds = %2847
  %2856 = load i32, i32* %6, align 4
  %2857 = add nsw i32 %2856, 1
  store i32 %2857, i32* %6, align 4
  br label %2160, !llvm.loop !94

2858:                                             ; preds = %2160
  store i32 0, i32* %1, align 4
  br label %2859

2859:                                             ; preds = %2858, %2854
  %2860 = load i32, i32* %1, align 4
  ret i32 %2860
}

declare dso_local i32 @putint(...) #1

declare dso_local i32 @putch(...) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %2 = call i32 @long_func()
  ret i32 %2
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
!8 = distinct !{!8, !5}
!9 = distinct !{!9, !5}
!10 = distinct !{!10, !5}
!11 = distinct !{!11, !5}
!12 = distinct !{!12, !5}
!13 = distinct !{!13, !5}
!14 = distinct !{!14, !5}
!15 = distinct !{!15, !5}
!16 = distinct !{!16, !5}
!17 = distinct !{!17, !5}
!18 = distinct !{!18, !5}
!19 = distinct !{!19, !5}
!20 = distinct !{!20, !5}
!21 = distinct !{!21, !5}
!22 = distinct !{!22, !5}
!23 = distinct !{!23, !5}
!24 = distinct !{!24, !5}
!25 = distinct !{!25, !5}
!26 = distinct !{!26, !5}
!27 = distinct !{!27, !5}
!28 = distinct !{!28, !5}
!29 = distinct !{!29, !5}
!30 = distinct !{!30, !5}
!31 = distinct !{!31, !5}
!32 = distinct !{!32, !5}
!33 = distinct !{!33, !5}
!34 = distinct !{!34, !5}
!35 = distinct !{!35, !5}
!36 = distinct !{!36, !5}
!37 = distinct !{!37, !5}
!38 = distinct !{!38, !5}
!39 = distinct !{!39, !5}
!40 = distinct !{!40, !5}
!41 = distinct !{!41, !5}
!42 = distinct !{!42, !5}
!43 = distinct !{!43, !5}
!44 = distinct !{!44, !5}
!45 = distinct !{!45, !5}
!46 = distinct !{!46, !5}
!47 = distinct !{!47, !5}
!48 = distinct !{!48, !5}
!49 = distinct !{!49, !5}
!50 = distinct !{!50, !5}
!51 = distinct !{!51, !5}
!52 = distinct !{!52, !5}
!53 = distinct !{!53, !5}
!54 = distinct !{!54, !5}
!55 = distinct !{!55, !5}
!56 = distinct !{!56, !5}
!57 = distinct !{!57, !5}
!58 = distinct !{!58, !5}
!59 = distinct !{!59, !5}
!60 = distinct !{!60, !5}
!61 = distinct !{!61, !5}
!62 = distinct !{!62, !5}
!63 = distinct !{!63, !5}
!64 = distinct !{!64, !5}
!65 = distinct !{!65, !5}
!66 = distinct !{!66, !5}
!67 = distinct !{!67, !5}
!68 = distinct !{!68, !5}
!69 = distinct !{!69, !5}
!70 = distinct !{!70, !5}
!71 = distinct !{!71, !5}
!72 = distinct !{!72, !5}
!73 = distinct !{!73, !5}
!74 = distinct !{!74, !5}
!75 = distinct !{!75, !5}
!76 = distinct !{!76, !5}
!77 = distinct !{!77, !5}
!78 = distinct !{!78, !5}
!79 = distinct !{!79, !5}
!80 = distinct !{!80, !5}
!81 = distinct !{!81, !5}
!82 = distinct !{!82, !5}
!83 = distinct !{!83, !5}
!84 = distinct !{!84, !5}
!85 = distinct !{!85, !5}
!86 = distinct !{!86, !5}
!87 = distinct !{!87, !5}
!88 = distinct !{!88, !5}
!89 = distinct !{!89, !5}
!90 = distinct !{!90, !5}
!91 = distinct !{!91, !5}
!92 = distinct !{!92, !5}
!93 = distinct !{!93, !5}
!94 = distinct !{!94, !5}
