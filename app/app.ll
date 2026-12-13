; ModuleID = 'app'
source_filename = "app"

@global_memory = internal global [268435456 x i8] zeroinitializer
@ret_reg = internal global i64 0
@heap_ptr = internal global i64 67108864

define internal void @skib_main(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 512, ptr %1, align 4
  %2 = getelementptr inbounds i64, ptr %regs, i64 0
  %3 = load i64, ptr %2, align 4
  store i64 %3, ptr @global_memory, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 256, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %regs, i64 0
  %6 = load i64, ptr %5, align 4
  store i64 %6, ptr getelementptr inbounds (i8, ptr @global_memory, i64 8), align 4
  %7 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 90, ptr %7, align 4
  %8 = getelementptr inbounds i64, ptr %regs, i64 0
  %9 = load i64, ptr %8, align 4
  store i64 %9, ptr getelementptr inbounds (i8, ptr @global_memory, i64 16), align 4
  %10 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 30, ptr %10, align 4
  %11 = getelementptr inbounds i64, ptr %regs, i64 0
  %12 = load i64, ptr %11, align 4
  store i64 %12, ptr getelementptr inbounds (i8, ptr @global_memory, i64 24), align 4
  %13 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 10, ptr %13, align 4
  %14 = getelementptr inbounds i64, ptr %regs, i64 0
  %15 = load i64, ptr %14, align 4
  store i64 %15, ptr getelementptr inbounds (i8, ptr @global_memory, i64 32), align 4
  %16 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 10, ptr %16, align 4
  %17 = getelementptr inbounds i64, ptr %regs, i64 0
  %18 = load i64, ptr %17, align 4
  %19 = mul i64 %18, 8
  %20 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %19, ptr %20, align 4
  %21 = getelementptr inbounds i64, ptr %regs, i64 0
  %22 = load i64, ptr %21, align 4
  %23 = load i64, ptr @heap_ptr, align 4
  %24 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %23, ptr %24, align 4
  %25 = add i64 %23, %22
  store i64 %25, ptr @heap_ptr, align 4
  %26 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 0, ptr %26, align 4
  %27 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 4, ptr %27, align 4
  %28 = getelementptr inbounds i64, ptr %regs, i64 1
  %29 = load i64, ptr %28, align 4
  %30 = mul i64 %29, 8
  %31 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %30, ptr %31, align 4
  %32 = getelementptr inbounds i64, ptr %regs, i64 0
  %33 = load i64, ptr %32, align 4
  %34 = getelementptr inbounds i64, ptr %regs, i64 1
  %35 = load i64, ptr %34, align 4
  %36 = add i64 %33, %35
  %37 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %36, ptr %37, align 4
  %38 = getelementptr inbounds i64, ptr %regs, i64 1
  %39 = load i64, ptr %38, align 4
  %40 = getelementptr inbounds i64, ptr %regs, i64 2
  %41 = load i64, ptr %40, align 4
  %42 = getelementptr inbounds i8, ptr @global_memory, i64 %39
  store i64 %41, ptr %42, align 4
  %43 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 1, ptr %43, align 4
  %44 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1444665, ptr %44, align 4
  %45 = getelementptr inbounds i64, ptr %regs, i64 1
  %46 = load i64, ptr %45, align 4
  %47 = mul i64 %46, 8
  %48 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %47, ptr %48, align 4
  %49 = getelementptr inbounds i64, ptr %regs, i64 0
  %50 = load i64, ptr %49, align 4
  %51 = getelementptr inbounds i64, ptr %regs, i64 1
  %52 = load i64, ptr %51, align 4
  %53 = add i64 %50, %52
  %54 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %53, ptr %54, align 4
  %55 = getelementptr inbounds i64, ptr %regs, i64 1
  %56 = load i64, ptr %55, align 4
  %57 = getelementptr inbounds i64, ptr %regs, i64 2
  %58 = load i64, ptr %57, align 4
  %59 = getelementptr inbounds i8, ptr @global_memory, i64 %56
  store i64 %58, ptr %59, align 4
  %60 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 2, ptr %60, align 4
  %61 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 4328040, ptr %61, align 4
  %62 = getelementptr inbounds i64, ptr %regs, i64 1
  %63 = load i64, ptr %62, align 4
  %64 = mul i64 %63, 8
  %65 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %64, ptr %65, align 4
  %66 = getelementptr inbounds i64, ptr %regs, i64 0
  %67 = load i64, ptr %66, align 4
  %68 = getelementptr inbounds i64, ptr %regs, i64 1
  %69 = load i64, ptr %68, align 4
  %70 = add i64 %67, %69
  %71 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %70, ptr %71, align 4
  %72 = getelementptr inbounds i64, ptr %regs, i64 1
  %73 = load i64, ptr %72, align 4
  %74 = getelementptr inbounds i64, ptr %regs, i64 2
  %75 = load i64, ptr %74, align 4
  %76 = getelementptr inbounds i8, ptr @global_memory, i64 %73
  store i64 %75, ptr %76, align 4
  %77 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 3, ptr %77, align 4
  %78 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 6952814, ptr %78, align 4
  %79 = getelementptr inbounds i64, ptr %regs, i64 1
  %80 = load i64, ptr %79, align 4
  %81 = mul i64 %80, 8
  %82 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %81, ptr %82, align 4
  %83 = getelementptr inbounds i64, ptr %regs, i64 0
  %84 = load i64, ptr %83, align 4
  %85 = getelementptr inbounds i64, ptr %regs, i64 1
  %86 = load i64, ptr %85, align 4
  %87 = add i64 %84, %86
  %88 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %87, ptr %88, align 4
  %89 = getelementptr inbounds i64, ptr %regs, i64 1
  %90 = load i64, ptr %89, align 4
  %91 = getelementptr inbounds i64, ptr %regs, i64 2
  %92 = load i64, ptr %91, align 4
  %93 = getelementptr inbounds i8, ptr @global_memory, i64 %90
  store i64 %92, ptr %93, align 4
  %94 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 4, ptr %94, align 4
  %95 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 9643623, ptr %95, align 4
  %96 = getelementptr inbounds i64, ptr %regs, i64 1
  %97 = load i64, ptr %96, align 4
  %98 = mul i64 %97, 8
  %99 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %98, ptr %99, align 4
  %100 = getelementptr inbounds i64, ptr %regs, i64 0
  %101 = load i64, ptr %100, align 4
  %102 = getelementptr inbounds i64, ptr %regs, i64 1
  %103 = load i64, ptr %102, align 4
  %104 = add i64 %101, %103
  %105 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %104, ptr %105, align 4
  %106 = getelementptr inbounds i64, ptr %regs, i64 1
  %107 = load i64, ptr %106, align 4
  %108 = getelementptr inbounds i64, ptr %regs, i64 2
  %109 = load i64, ptr %108, align 4
  %110 = getelementptr inbounds i8, ptr @global_memory, i64 %107
  store i64 %109, ptr %110, align 4
  %111 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 5, ptr %111, align 4
  %112 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 12203605, ptr %112, align 4
  %113 = getelementptr inbounds i64, ptr %regs, i64 1
  %114 = load i64, ptr %113, align 4
  %115 = mul i64 %114, 8
  %116 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %115, ptr %116, align 4
  %117 = getelementptr inbounds i64, ptr %regs, i64 0
  %118 = load i64, ptr %117, align 4
  %119 = getelementptr inbounds i64, ptr %regs, i64 1
  %120 = load i64, ptr %119, align 4
  %121 = add i64 %118, %120
  %122 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %121, ptr %122, align 4
  %123 = getelementptr inbounds i64, ptr %regs, i64 1
  %124 = load i64, ptr %123, align 4
  %125 = getelementptr inbounds i64, ptr %regs, i64 2
  %126 = load i64, ptr %125, align 4
  %127 = getelementptr inbounds i8, ptr @global_memory, i64 %124
  store i64 %126, ptr %127, align 4
  %128 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 6, ptr %128, align 4
  %129 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 14504250, ptr %129, align 4
  %130 = getelementptr inbounds i64, ptr %regs, i64 1
  %131 = load i64, ptr %130, align 4
  %132 = mul i64 %131, 8
  %133 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %132, ptr %133, align 4
  %134 = getelementptr inbounds i64, ptr %regs, i64 0
  %135 = load i64, ptr %134, align 4
  %136 = getelementptr inbounds i64, ptr %regs, i64 1
  %137 = load i64, ptr %136, align 4
  %138 = add i64 %135, %137
  %139 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %138, ptr %139, align 4
  %140 = getelementptr inbounds i64, ptr %regs, i64 1
  %141 = load i64, ptr %140, align 4
  %142 = getelementptr inbounds i64, ptr %regs, i64 2
  %143 = load i64, ptr %142, align 4
  %144 = getelementptr inbounds i8, ptr @global_memory, i64 %141
  store i64 %143, ptr %144, align 4
  %145 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 7, ptr %145, align 4
  %146 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 15955986, ptr %146, align 4
  %147 = getelementptr inbounds i64, ptr %regs, i64 1
  %148 = load i64, ptr %147, align 4
  %149 = mul i64 %148, 8
  %150 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %149, ptr %150, align 4
  %151 = getelementptr inbounds i64, ptr %regs, i64 0
  %152 = load i64, ptr %151, align 4
  %153 = getelementptr inbounds i64, ptr %regs, i64 1
  %154 = load i64, ptr %153, align 4
  %155 = add i64 %152, %154
  %156 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %155, ptr %156, align 4
  %157 = getelementptr inbounds i64, ptr %regs, i64 1
  %158 = load i64, ptr %157, align 4
  %159 = getelementptr inbounds i64, ptr %regs, i64 2
  %160 = load i64, ptr %159, align 4
  %161 = getelementptr inbounds i8, ptr @global_memory, i64 %158
  store i64 %160, ptr %161, align 4
  %162 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 8, ptr %162, align 4
  %163 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 16557322, ptr %163, align 4
  %164 = getelementptr inbounds i64, ptr %regs, i64 1
  %165 = load i64, ptr %164, align 4
  %166 = mul i64 %165, 8
  %167 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %166, ptr %167, align 4
  %168 = getelementptr inbounds i64, ptr %regs, i64 0
  %169 = load i64, ptr %168, align 4
  %170 = getelementptr inbounds i64, ptr %regs, i64 1
  %171 = load i64, ptr %170, align 4
  %172 = add i64 %169, %171
  %173 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %172, ptr %173, align 4
  %174 = getelementptr inbounds i64, ptr %regs, i64 1
  %175 = load i64, ptr %174, align 4
  %176 = getelementptr inbounds i64, ptr %regs, i64 2
  %177 = load i64, ptr %176, align 4
  %178 = getelementptr inbounds i8, ptr @global_memory, i64 %175
  store i64 %177, ptr %178, align 4
  %179 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 9, ptr %179, align 4
  %180 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 16181408, ptr %180, align 4
  %181 = getelementptr inbounds i64, ptr %regs, i64 1
  %182 = load i64, ptr %181, align 4
  %183 = mul i64 %182, 8
  %184 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %183, ptr %184, align 4
  %185 = getelementptr inbounds i64, ptr %regs, i64 0
  %186 = load i64, ptr %185, align 4
  %187 = getelementptr inbounds i64, ptr %regs, i64 1
  %188 = load i64, ptr %187, align 4
  %189 = add i64 %186, %188
  %190 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %189, ptr %190, align 4
  %191 = getelementptr inbounds i64, ptr %regs, i64 1
  %192 = load i64, ptr %191, align 4
  %193 = getelementptr inbounds i64, ptr %regs, i64 2
  %194 = load i64, ptr %193, align 4
  %195 = getelementptr inbounds i8, ptr @global_memory, i64 %192
  store i64 %194, ptr %195, align 4
  %196 = getelementptr inbounds i64, ptr %regs, i64 0
  %197 = load i64, ptr %196, align 4
  store i64 %197, ptr getelementptr inbounds (i8, ptr @global_memory, i64 40), align 4
  %198 = add i64 %0, 0
  call void @simInit()
  %199 = add i64 %0, 0
  call void @"app#7"(i64 %199)
  %200 = add i64 %0, 0
  call void @simExit()
  ret void
}

define internal void @"interpolate#0"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 0
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 16, ptr %5, align 4
  %6 = getelementptr inbounds i64, ptr %regs, i64 0
  %7 = load i64, ptr %6, align 4
  %8 = getelementptr inbounds i64, ptr %regs, i64 1
  %9 = load i64, ptr %8, align 4
  %10 = lshr i64 %7, %9
  %11 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %10, ptr %11, align 4
  %12 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 255, ptr %12, align 4
  %13 = getelementptr inbounds i64, ptr %regs, i64 0
  %14 = load i64, ptr %13, align 4
  %15 = getelementptr inbounds i64, ptr %regs, i64 1
  %16 = load i64, ptr %15, align 4
  %17 = and i64 %14, %16
  %18 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %17, ptr %18, align 4
  %19 = getelementptr inbounds i64, ptr %regs, i64 0
  %20 = load i64, ptr %19, align 4
  %21 = uitofp i64 %20 to double
  %22 = fdiv double %21, 2.550000e+02
  %23 = fcmp ole double %22, 4.045000e-02
  %24 = fdiv double %22, 1.292000e+01
  %25 = fadd double %22, 5.500000e-02
  %26 = fdiv double %25, 1.055000e+00
  %27 = call double @llvm.pow.f64(double %26, double 2.400000e+00)
  %28 = select i1 %23, double %24, double %27
  %29 = bitcast double %28 to i64
  %30 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %29, ptr %30, align 4
  %31 = getelementptr inbounds i64, ptr %regs, i64 0
  %32 = load i64, ptr %31, align 4
  %33 = add i64 %0, 24
  %34 = getelementptr inbounds i8, ptr @global_memory, i64 %33
  store i64 %32, ptr %34, align 4
  %35 = add i64 %0, 0
  %36 = getelementptr inbounds i8, ptr @global_memory, i64 %35
  %37 = load i64, ptr %36, align 4
  %38 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %37, ptr %38, align 4
  %39 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 8, ptr %39, align 4
  %40 = getelementptr inbounds i64, ptr %regs, i64 0
  %41 = load i64, ptr %40, align 4
  %42 = getelementptr inbounds i64, ptr %regs, i64 1
  %43 = load i64, ptr %42, align 4
  %44 = lshr i64 %41, %43
  %45 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %44, ptr %45, align 4
  %46 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 255, ptr %46, align 4
  %47 = getelementptr inbounds i64, ptr %regs, i64 0
  %48 = load i64, ptr %47, align 4
  %49 = getelementptr inbounds i64, ptr %regs, i64 1
  %50 = load i64, ptr %49, align 4
  %51 = and i64 %48, %50
  %52 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %51, ptr %52, align 4
  %53 = getelementptr inbounds i64, ptr %regs, i64 0
  %54 = load i64, ptr %53, align 4
  %55 = uitofp i64 %54 to double
  %56 = fdiv double %55, 2.550000e+02
  %57 = fcmp ole double %56, 4.045000e-02
  %58 = fdiv double %56, 1.292000e+01
  %59 = fadd double %56, 5.500000e-02
  %60 = fdiv double %59, 1.055000e+00
  %61 = call double @llvm.pow.f64(double %60, double 2.400000e+00)
  %62 = select i1 %57, double %58, double %61
  %63 = bitcast double %62 to i64
  %64 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %63, ptr %64, align 4
  %65 = getelementptr inbounds i64, ptr %regs, i64 0
  %66 = load i64, ptr %65, align 4
  %67 = add i64 %0, 32
  %68 = getelementptr inbounds i8, ptr @global_memory, i64 %67
  store i64 %66, ptr %68, align 4
  %69 = add i64 %0, 0
  %70 = getelementptr inbounds i8, ptr @global_memory, i64 %69
  %71 = load i64, ptr %70, align 4
  %72 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %71, ptr %72, align 4
  %73 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 255, ptr %73, align 4
  %74 = getelementptr inbounds i64, ptr %regs, i64 0
  %75 = load i64, ptr %74, align 4
  %76 = getelementptr inbounds i64, ptr %regs, i64 1
  %77 = load i64, ptr %76, align 4
  %78 = and i64 %75, %77
  %79 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %78, ptr %79, align 4
  %80 = getelementptr inbounds i64, ptr %regs, i64 0
  %81 = load i64, ptr %80, align 4
  %82 = uitofp i64 %81 to double
  %83 = fdiv double %82, 2.550000e+02
  %84 = fcmp ole double %83, 4.045000e-02
  %85 = fdiv double %83, 1.292000e+01
  %86 = fadd double %83, 5.500000e-02
  %87 = fdiv double %86, 1.055000e+00
  %88 = call double @llvm.pow.f64(double %87, double 2.400000e+00)
  %89 = select i1 %84, double %85, double %88
  %90 = bitcast double %89 to i64
  %91 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %90, ptr %91, align 4
  %92 = getelementptr inbounds i64, ptr %regs, i64 0
  %93 = load i64, ptr %92, align 4
  %94 = add i64 %0, 40
  %95 = getelementptr inbounds i8, ptr @global_memory, i64 %94
  store i64 %93, ptr %95, align 4
  %96 = add i64 %0, 8
  %97 = getelementptr inbounds i8, ptr @global_memory, i64 %96
  %98 = load i64, ptr %97, align 4
  %99 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %98, ptr %99, align 4
  %100 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 16, ptr %100, align 4
  %101 = getelementptr inbounds i64, ptr %regs, i64 0
  %102 = load i64, ptr %101, align 4
  %103 = getelementptr inbounds i64, ptr %regs, i64 1
  %104 = load i64, ptr %103, align 4
  %105 = lshr i64 %102, %104
  %106 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %105, ptr %106, align 4
  %107 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 255, ptr %107, align 4
  %108 = getelementptr inbounds i64, ptr %regs, i64 0
  %109 = load i64, ptr %108, align 4
  %110 = getelementptr inbounds i64, ptr %regs, i64 1
  %111 = load i64, ptr %110, align 4
  %112 = and i64 %109, %111
  %113 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %112, ptr %113, align 4
  %114 = getelementptr inbounds i64, ptr %regs, i64 0
  %115 = load i64, ptr %114, align 4
  %116 = uitofp i64 %115 to double
  %117 = fdiv double %116, 2.550000e+02
  %118 = fcmp ole double %117, 4.045000e-02
  %119 = fdiv double %117, 1.292000e+01
  %120 = fadd double %117, 5.500000e-02
  %121 = fdiv double %120, 1.055000e+00
  %122 = call double @llvm.pow.f64(double %121, double 2.400000e+00)
  %123 = select i1 %118, double %119, double %122
  %124 = bitcast double %123 to i64
  %125 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %124, ptr %125, align 4
  %126 = getelementptr inbounds i64, ptr %regs, i64 0
  %127 = load i64, ptr %126, align 4
  %128 = add i64 %0, 48
  %129 = getelementptr inbounds i8, ptr @global_memory, i64 %128
  store i64 %127, ptr %129, align 4
  %130 = add i64 %0, 8
  %131 = getelementptr inbounds i8, ptr @global_memory, i64 %130
  %132 = load i64, ptr %131, align 4
  %133 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %132, ptr %133, align 4
  %134 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 8, ptr %134, align 4
  %135 = getelementptr inbounds i64, ptr %regs, i64 0
  %136 = load i64, ptr %135, align 4
  %137 = getelementptr inbounds i64, ptr %regs, i64 1
  %138 = load i64, ptr %137, align 4
  %139 = lshr i64 %136, %138
  %140 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %139, ptr %140, align 4
  %141 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 255, ptr %141, align 4
  %142 = getelementptr inbounds i64, ptr %regs, i64 0
  %143 = load i64, ptr %142, align 4
  %144 = getelementptr inbounds i64, ptr %regs, i64 1
  %145 = load i64, ptr %144, align 4
  %146 = and i64 %143, %145
  %147 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %146, ptr %147, align 4
  %148 = getelementptr inbounds i64, ptr %regs, i64 0
  %149 = load i64, ptr %148, align 4
  %150 = uitofp i64 %149 to double
  %151 = fdiv double %150, 2.550000e+02
  %152 = fcmp ole double %151, 4.045000e-02
  %153 = fdiv double %151, 1.292000e+01
  %154 = fadd double %151, 5.500000e-02
  %155 = fdiv double %154, 1.055000e+00
  %156 = call double @llvm.pow.f64(double %155, double 2.400000e+00)
  %157 = select i1 %152, double %153, double %156
  %158 = bitcast double %157 to i64
  %159 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %158, ptr %159, align 4
  %160 = getelementptr inbounds i64, ptr %regs, i64 0
  %161 = load i64, ptr %160, align 4
  %162 = add i64 %0, 56
  %163 = getelementptr inbounds i8, ptr @global_memory, i64 %162
  store i64 %161, ptr %163, align 4
  %164 = add i64 %0, 8
  %165 = getelementptr inbounds i8, ptr @global_memory, i64 %164
  %166 = load i64, ptr %165, align 4
  %167 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %166, ptr %167, align 4
  %168 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 255, ptr %168, align 4
  %169 = getelementptr inbounds i64, ptr %regs, i64 0
  %170 = load i64, ptr %169, align 4
  %171 = getelementptr inbounds i64, ptr %regs, i64 1
  %172 = load i64, ptr %171, align 4
  %173 = and i64 %170, %172
  %174 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %173, ptr %174, align 4
  %175 = getelementptr inbounds i64, ptr %regs, i64 0
  %176 = load i64, ptr %175, align 4
  %177 = uitofp i64 %176 to double
  %178 = fdiv double %177, 2.550000e+02
  %179 = fcmp ole double %178, 4.045000e-02
  %180 = fdiv double %178, 1.292000e+01
  %181 = fadd double %178, 5.500000e-02
  %182 = fdiv double %181, 1.055000e+00
  %183 = call double @llvm.pow.f64(double %182, double 2.400000e+00)
  %184 = select i1 %179, double %180, double %183
  %185 = bitcast double %184 to i64
  %186 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %185, ptr %186, align 4
  %187 = getelementptr inbounds i64, ptr %regs, i64 0
  %188 = load i64, ptr %187, align 4
  %189 = add i64 %0, 64
  %190 = getelementptr inbounds i8, ptr @global_memory, i64 %189
  store i64 %188, ptr %190, align 4
  %191 = add i64 %0, 48
  %192 = getelementptr inbounds i8, ptr @global_memory, i64 %191
  %193 = load i64, ptr %192, align 4
  %194 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %193, ptr %194, align 4
  %195 = add i64 %0, 24
  %196 = getelementptr inbounds i8, ptr @global_memory, i64 %195
  %197 = load i64, ptr %196, align 4
  %198 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %197, ptr %198, align 4
  %199 = getelementptr inbounds i64, ptr %regs, i64 0
  %200 = load i64, ptr %199, align 4
  %201 = bitcast i64 %200 to double
  %202 = getelementptr inbounds i64, ptr %regs, i64 1
  %203 = load i64, ptr %202, align 4
  %204 = bitcast i64 %203 to double
  %205 = fsub double %201, %204
  %206 = bitcast double %205 to i64
  %207 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %206, ptr %207, align 4
  %208 = add i64 %0, 16
  %209 = getelementptr inbounds i8, ptr @global_memory, i64 %208
  %210 = load i64, ptr %209, align 4
  %211 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %210, ptr %211, align 4
  %212 = getelementptr inbounds i64, ptr %regs, i64 0
  %213 = load i64, ptr %212, align 4
  %214 = bitcast i64 %213 to double
  %215 = getelementptr inbounds i64, ptr %regs, i64 1
  %216 = load i64, ptr %215, align 4
  %217 = bitcast i64 %216 to double
  %218 = fmul double %214, %217
  %219 = bitcast double %218 to i64
  %220 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %219, ptr %220, align 4
  %221 = add i64 %0, 24
  %222 = getelementptr inbounds i8, ptr @global_memory, i64 %221
  %223 = load i64, ptr %222, align 4
  %224 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %223, ptr %224, align 4
  %225 = getelementptr inbounds i64, ptr %regs, i64 0
  %226 = load i64, ptr %225, align 4
  %227 = bitcast i64 %226 to double
  %228 = getelementptr inbounds i64, ptr %regs, i64 1
  %229 = load i64, ptr %228, align 4
  %230 = bitcast i64 %229 to double
  %231 = fadd double %227, %230
  %232 = bitcast double %231 to i64
  %233 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %232, ptr %233, align 4
  %234 = getelementptr inbounds i64, ptr %regs, i64 0
  %235 = load i64, ptr %234, align 4
  %236 = bitcast i64 %235 to double
  %237 = call double @llvm.maxnum.f64(double %236, double 0.000000e+00)
  %238 = call double @llvm.minnum.f64(double %237, double 1.000000e+00)
  %239 = fcmp ole double %238, 3.130800e-03
  %240 = fmul double %238, 1.292000e+01
  %241 = call double @llvm.pow.f64(double %238, double 0x3FDAAAAAAAAAAAAB)
  %242 = fmul double 1.055000e+00, %241
  %243 = fsub double %242, 5.500000e-02
  %244 = select i1 %239, double %240, double %243
  %245 = fmul double %244, 2.550000e+02
  %246 = call double @llvm.round.f64(double %245)
  %247 = fptoui double %246 to i64
  %248 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %247, ptr %248, align 4
  %249 = getelementptr inbounds i64, ptr %regs, i64 0
  %250 = load i64, ptr %249, align 4
  %251 = add i64 %0, 72
  %252 = getelementptr inbounds i8, ptr @global_memory, i64 %251
  store i64 %250, ptr %252, align 4
  %253 = add i64 %0, 56
  %254 = getelementptr inbounds i8, ptr @global_memory, i64 %253
  %255 = load i64, ptr %254, align 4
  %256 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %255, ptr %256, align 4
  %257 = add i64 %0, 32
  %258 = getelementptr inbounds i8, ptr @global_memory, i64 %257
  %259 = load i64, ptr %258, align 4
  %260 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %259, ptr %260, align 4
  %261 = getelementptr inbounds i64, ptr %regs, i64 0
  %262 = load i64, ptr %261, align 4
  %263 = bitcast i64 %262 to double
  %264 = getelementptr inbounds i64, ptr %regs, i64 1
  %265 = load i64, ptr %264, align 4
  %266 = bitcast i64 %265 to double
  %267 = fsub double %263, %266
  %268 = bitcast double %267 to i64
  %269 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %268, ptr %269, align 4
  %270 = add i64 %0, 16
  %271 = getelementptr inbounds i8, ptr @global_memory, i64 %270
  %272 = load i64, ptr %271, align 4
  %273 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %272, ptr %273, align 4
  %274 = getelementptr inbounds i64, ptr %regs, i64 0
  %275 = load i64, ptr %274, align 4
  %276 = bitcast i64 %275 to double
  %277 = getelementptr inbounds i64, ptr %regs, i64 1
  %278 = load i64, ptr %277, align 4
  %279 = bitcast i64 %278 to double
  %280 = fmul double %276, %279
  %281 = bitcast double %280 to i64
  %282 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %281, ptr %282, align 4
  %283 = add i64 %0, 32
  %284 = getelementptr inbounds i8, ptr @global_memory, i64 %283
  %285 = load i64, ptr %284, align 4
  %286 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %285, ptr %286, align 4
  %287 = getelementptr inbounds i64, ptr %regs, i64 0
  %288 = load i64, ptr %287, align 4
  %289 = bitcast i64 %288 to double
  %290 = getelementptr inbounds i64, ptr %regs, i64 1
  %291 = load i64, ptr %290, align 4
  %292 = bitcast i64 %291 to double
  %293 = fadd double %289, %292
  %294 = bitcast double %293 to i64
  %295 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %294, ptr %295, align 4
  %296 = getelementptr inbounds i64, ptr %regs, i64 0
  %297 = load i64, ptr %296, align 4
  %298 = bitcast i64 %297 to double
  %299 = call double @llvm.maxnum.f64(double %298, double 0.000000e+00)
  %300 = call double @llvm.minnum.f64(double %299, double 1.000000e+00)
  %301 = fcmp ole double %300, 3.130800e-03
  %302 = fmul double %300, 1.292000e+01
  %303 = call double @llvm.pow.f64(double %300, double 0x3FDAAAAAAAAAAAAB)
  %304 = fmul double 1.055000e+00, %303
  %305 = fsub double %304, 5.500000e-02
  %306 = select i1 %301, double %302, double %305
  %307 = fmul double %306, 2.550000e+02
  %308 = call double @llvm.round.f64(double %307)
  %309 = fptoui double %308 to i64
  %310 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %309, ptr %310, align 4
  %311 = getelementptr inbounds i64, ptr %regs, i64 0
  %312 = load i64, ptr %311, align 4
  %313 = add i64 %0, 80
  %314 = getelementptr inbounds i8, ptr @global_memory, i64 %313
  store i64 %312, ptr %314, align 4
  %315 = add i64 %0, 64
  %316 = getelementptr inbounds i8, ptr @global_memory, i64 %315
  %317 = load i64, ptr %316, align 4
  %318 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %317, ptr %318, align 4
  %319 = add i64 %0, 40
  %320 = getelementptr inbounds i8, ptr @global_memory, i64 %319
  %321 = load i64, ptr %320, align 4
  %322 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %321, ptr %322, align 4
  %323 = getelementptr inbounds i64, ptr %regs, i64 0
  %324 = load i64, ptr %323, align 4
  %325 = bitcast i64 %324 to double
  %326 = getelementptr inbounds i64, ptr %regs, i64 1
  %327 = load i64, ptr %326, align 4
  %328 = bitcast i64 %327 to double
  %329 = fsub double %325, %328
  %330 = bitcast double %329 to i64
  %331 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %330, ptr %331, align 4
  %332 = add i64 %0, 16
  %333 = getelementptr inbounds i8, ptr @global_memory, i64 %332
  %334 = load i64, ptr %333, align 4
  %335 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %334, ptr %335, align 4
  %336 = getelementptr inbounds i64, ptr %regs, i64 0
  %337 = load i64, ptr %336, align 4
  %338 = bitcast i64 %337 to double
  %339 = getelementptr inbounds i64, ptr %regs, i64 1
  %340 = load i64, ptr %339, align 4
  %341 = bitcast i64 %340 to double
  %342 = fmul double %338, %341
  %343 = bitcast double %342 to i64
  %344 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %343, ptr %344, align 4
  %345 = add i64 %0, 40
  %346 = getelementptr inbounds i8, ptr @global_memory, i64 %345
  %347 = load i64, ptr %346, align 4
  %348 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %347, ptr %348, align 4
  %349 = getelementptr inbounds i64, ptr %regs, i64 0
  %350 = load i64, ptr %349, align 4
  %351 = bitcast i64 %350 to double
  %352 = getelementptr inbounds i64, ptr %regs, i64 1
  %353 = load i64, ptr %352, align 4
  %354 = bitcast i64 %353 to double
  %355 = fadd double %351, %354
  %356 = bitcast double %355 to i64
  %357 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %356, ptr %357, align 4
  %358 = getelementptr inbounds i64, ptr %regs, i64 0
  %359 = load i64, ptr %358, align 4
  %360 = bitcast i64 %359 to double
  %361 = call double @llvm.maxnum.f64(double %360, double 0.000000e+00)
  %362 = call double @llvm.minnum.f64(double %361, double 1.000000e+00)
  %363 = fcmp ole double %362, 3.130800e-03
  %364 = fmul double %362, 1.292000e+01
  %365 = call double @llvm.pow.f64(double %362, double 0x3FDAAAAAAAAAAAAB)
  %366 = fmul double 1.055000e+00, %365
  %367 = fsub double %366, 5.500000e-02
  %368 = select i1 %363, double %364, double %367
  %369 = fmul double %368, 2.550000e+02
  %370 = call double @llvm.round.f64(double %369)
  %371 = fptoui double %370 to i64
  %372 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %371, ptr %372, align 4
  %373 = getelementptr inbounds i64, ptr %regs, i64 0
  %374 = load i64, ptr %373, align 4
  %375 = add i64 %0, 88
  %376 = getelementptr inbounds i8, ptr @global_memory, i64 %375
  store i64 %374, ptr %376, align 4
  %377 = add i64 %0, 72
  %378 = getelementptr inbounds i8, ptr @global_memory, i64 %377
  %379 = load i64, ptr %378, align 4
  %380 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %379, ptr %380, align 4
  %381 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 16, ptr %381, align 4
  %382 = getelementptr inbounds i64, ptr %regs, i64 0
  %383 = load i64, ptr %382, align 4
  %384 = getelementptr inbounds i64, ptr %regs, i64 1
  %385 = load i64, ptr %384, align 4
  %386 = shl i64 %383, %385
  %387 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %386, ptr %387, align 4
  %388 = add i64 %0, 80
  %389 = getelementptr inbounds i8, ptr @global_memory, i64 %388
  %390 = load i64, ptr %389, align 4
  %391 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %390, ptr %391, align 4
  %392 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 8, ptr %392, align 4
  %393 = getelementptr inbounds i64, ptr %regs, i64 1
  %394 = load i64, ptr %393, align 4
  %395 = getelementptr inbounds i64, ptr %regs, i64 2
  %396 = load i64, ptr %395, align 4
  %397 = shl i64 %394, %396
  %398 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %397, ptr %398, align 4
  %399 = getelementptr inbounds i64, ptr %regs, i64 0
  %400 = load i64, ptr %399, align 4
  %401 = getelementptr inbounds i64, ptr %regs, i64 1
  %402 = load i64, ptr %401, align 4
  %403 = or i64 %400, %402
  %404 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %403, ptr %404, align 4
  %405 = add i64 %0, 88
  %406 = getelementptr inbounds i8, ptr @global_memory, i64 %405
  %407 = load i64, ptr %406, align 4
  %408 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %407, ptr %408, align 4
  %409 = getelementptr inbounds i64, ptr %regs, i64 0
  %410 = load i64, ptr %409, align 4
  %411 = getelementptr inbounds i64, ptr %regs, i64 1
  %412 = load i64, ptr %411, align 4
  %413 = or i64 %410, %412
  %414 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %413, ptr %414, align 4
  %415 = getelementptr inbounds i64, ptr %regs, i64 0
  %416 = load i64, ptr %415, align 4
  store i64 %416, ptr @ret_reg, align 4
  ret void
}

define internal void @"colorByTemp#1"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 0
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 4636737291354636288, ptr %5, align 4
  %6 = getelementptr inbounds i64, ptr %regs, i64 0
  %7 = load i64, ptr %6, align 4
  %8 = bitcast i64 %7 to double
  %9 = getelementptr inbounds i64, ptr %regs, i64 1
  %10 = load i64, ptr %9, align 4
  %11 = bitcast i64 %10 to double
  %12 = fcmp oge double %8, %11
  %13 = zext i1 %12 to i64
  %14 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %13, ptr %14, align 4
  %15 = getelementptr inbounds i64, ptr %regs, i64 0
  %16 = load i64, ptr %15, align 4
  %17 = icmp eq i64 %16, 0
  br i1 %17, label %"else#53", label %fallthrough

"else#53":                                        ; preds = %entry
  %18 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 0, ptr %18, align 4
  %19 = add i64 %0, 0
  %20 = getelementptr inbounds i8, ptr @global_memory, i64 %19
  %21 = load i64, ptr %20, align 4
  %22 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %21, ptr %22, align 4
  %23 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 4636737291354636288, ptr %23, align 4
  %24 = getelementptr inbounds i64, ptr %regs, i64 2
  %25 = load i64, ptr %24, align 4
  %26 = add i64 %0, 48
  %27 = getelementptr inbounds i8, ptr @global_memory, i64 %26
  store i64 %25, ptr %27, align 4
  %28 = getelementptr inbounds i64, ptr %regs, i64 1
  %29 = load i64, ptr %28, align 4
  %30 = add i64 %0, 40
  %31 = getelementptr inbounds i8, ptr @global_memory, i64 %30
  store i64 %29, ptr %31, align 4
  %32 = add i64 %0, 40
  %33 = add i64 %32, 0
  %34 = getelementptr inbounds i8, ptr @global_memory, i64 %33
  %35 = load i64, ptr %34, align 4
  %36 = bitcast i64 %35 to double
  %37 = add i64 %32, 8
  %38 = getelementptr inbounds i8, ptr @global_memory, i64 %37
  %39 = load i64, ptr %38, align 4
  %40 = bitcast i64 %39 to double
  %41 = call double @llvm.minnum.f64(double %36, double %40)
  %42 = bitcast double %41 to i64
  store i64 %42, ptr @ret_reg, align 4
  %43 = load i64, ptr @ret_reg, align 4
  %44 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %43, ptr %44, align 4
  %45 = getelementptr inbounds i64, ptr %regs, i64 1
  %46 = load i64, ptr %45, align 4
  %47 = add i64 %0, 48
  %48 = getelementptr inbounds i8, ptr @global_memory, i64 %47
  store i64 %46, ptr %48, align 4
  %49 = getelementptr inbounds i64, ptr %regs, i64 0
  %50 = load i64, ptr %49, align 4
  %51 = add i64 %0, 40
  %52 = getelementptr inbounds i8, ptr @global_memory, i64 %51
  store i64 %50, ptr %52, align 4
  %53 = add i64 %0, 40
  %54 = add i64 %53, 0
  %55 = getelementptr inbounds i8, ptr @global_memory, i64 %54
  %56 = load i64, ptr %55, align 4
  %57 = bitcast i64 %56 to double
  %58 = add i64 %53, 8
  %59 = getelementptr inbounds i8, ptr @global_memory, i64 %58
  %60 = load i64, ptr %59, align 4
  %61 = bitcast i64 %60 to double
  %62 = call double @llvm.maxnum.f64(double %57, double %61)
  %63 = bitcast double %62 to i64
  store i64 %63, ptr @ret_reg, align 4
  %64 = load i64, ptr @ret_reg, align 4
  %65 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %64, ptr %65, align 4
  %66 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 4636737291354636288, ptr %66, align 4
  %67 = getelementptr inbounds i64, ptr %regs, i64 0
  %68 = load i64, ptr %67, align 4
  %69 = bitcast i64 %68 to double
  %70 = getelementptr inbounds i64, ptr %regs, i64 1
  %71 = load i64, ptr %70, align 4
  %72 = bitcast i64 %71 to double
  %73 = fdiv double %69, %72
  %74 = bitcast double %73 to i64
  %75 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %74, ptr %75, align 4
  %76 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 4621256167635550208, ptr %76, align 4
  %77 = getelementptr inbounds i64, ptr %regs, i64 0
  %78 = load i64, ptr %77, align 4
  %79 = bitcast i64 %78 to double
  %80 = getelementptr inbounds i64, ptr %regs, i64 1
  %81 = load i64, ptr %80, align 4
  %82 = bitcast i64 %81 to double
  %83 = fmul double %79, %82
  %84 = bitcast double %83 to i64
  %85 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %84, ptr %85, align 4
  %86 = getelementptr inbounds i64, ptr %regs, i64 0
  %87 = load i64, ptr %86, align 4
  %88 = add i64 %0, 8
  %89 = getelementptr inbounds i8, ptr @global_memory, i64 %88
  store i64 %87, ptr %89, align 4
  %90 = add i64 %0, 8
  %91 = getelementptr inbounds i8, ptr @global_memory, i64 %90
  %92 = load i64, ptr %91, align 4
  %93 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %92, ptr %93, align 4
  %94 = getelementptr inbounds i64, ptr %regs, i64 0
  %95 = load i64, ptr %94, align 4
  %96 = add i64 %0, 40
  %97 = getelementptr inbounds i8, ptr @global_memory, i64 %96
  store i64 %95, ptr %97, align 4
  %98 = add i64 %0, 40
  %99 = add i64 %98, 0
  %100 = getelementptr inbounds i8, ptr @global_memory, i64 %99
  %101 = load i64, ptr %100, align 4
  %102 = bitcast i64 %101 to double
  %103 = fptoui double %102 to i64
  store i64 %103, ptr @ret_reg, align 4
  %104 = load i64, ptr @ret_reg, align 4
  %105 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %104, ptr %105, align 4
  %106 = getelementptr inbounds i64, ptr %regs, i64 0
  %107 = load i64, ptr %106, align 4
  %108 = add i64 %0, 16
  %109 = getelementptr inbounds i8, ptr @global_memory, i64 %108
  store i64 %107, ptr %109, align 4
  %110 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 40), align 4
  %111 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %110, ptr %111, align 4
  %112 = add i64 %0, 16
  %113 = getelementptr inbounds i8, ptr @global_memory, i64 %112
  %114 = load i64, ptr %113, align 4
  %115 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %114, ptr %115, align 4
  %116 = getelementptr inbounds i64, ptr %regs, i64 1
  %117 = load i64, ptr %116, align 4
  %118 = mul i64 %117, 8
  %119 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %118, ptr %119, align 4
  %120 = getelementptr inbounds i64, ptr %regs, i64 0
  %121 = load i64, ptr %120, align 4
  %122 = getelementptr inbounds i64, ptr %regs, i64 1
  %123 = load i64, ptr %122, align 4
  %124 = add i64 %121, %123
  %125 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %124, ptr %125, align 4
  %126 = getelementptr inbounds i64, ptr %regs, i64 0
  %127 = load i64, ptr %126, align 4
  %128 = getelementptr inbounds i8, ptr @global_memory, i64 %127
  %129 = load i64, ptr %128, align 4
  %130 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %129, ptr %130, align 4
  %131 = getelementptr inbounds i64, ptr %regs, i64 0
  %132 = load i64, ptr %131, align 4
  %133 = add i64 %0, 24
  %134 = getelementptr inbounds i8, ptr @global_memory, i64 %133
  store i64 %132, ptr %134, align 4
  %135 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 40), align 4
  %136 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %135, ptr %136, align 4
  %137 = add i64 %0, 16
  %138 = getelementptr inbounds i8, ptr @global_memory, i64 %137
  %139 = load i64, ptr %138, align 4
  %140 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %139, ptr %140, align 4
  %141 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %141, align 4
  %142 = getelementptr inbounds i64, ptr %regs, i64 1
  %143 = load i64, ptr %142, align 4
  %144 = getelementptr inbounds i64, ptr %regs, i64 2
  %145 = load i64, ptr %144, align 4
  %146 = add i64 %143, %145
  %147 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %146, ptr %147, align 4
  %148 = getelementptr inbounds i64, ptr %regs, i64 1
  %149 = load i64, ptr %148, align 4
  %150 = mul i64 %149, 8
  %151 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %150, ptr %151, align 4
  %152 = getelementptr inbounds i64, ptr %regs, i64 0
  %153 = load i64, ptr %152, align 4
  %154 = getelementptr inbounds i64, ptr %regs, i64 1
  %155 = load i64, ptr %154, align 4
  %156 = add i64 %153, %155
  %157 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %156, ptr %157, align 4
  %158 = getelementptr inbounds i64, ptr %regs, i64 0
  %159 = load i64, ptr %158, align 4
  %160 = getelementptr inbounds i8, ptr @global_memory, i64 %159
  %161 = load i64, ptr %160, align 4
  %162 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %161, ptr %162, align 4
  %163 = getelementptr inbounds i64, ptr %regs, i64 0
  %164 = load i64, ptr %163, align 4
  %165 = add i64 %0, 32
  %166 = getelementptr inbounds i8, ptr @global_memory, i64 %165
  store i64 %164, ptr %166, align 4
  %167 = add i64 %0, 24
  %168 = getelementptr inbounds i8, ptr @global_memory, i64 %167
  %169 = load i64, ptr %168, align 4
  %170 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %169, ptr %170, align 4
  %171 = add i64 %0, 32
  %172 = getelementptr inbounds i8, ptr @global_memory, i64 %171
  %173 = load i64, ptr %172, align 4
  %174 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %173, ptr %174, align 4
  %175 = add i64 %0, 8
  %176 = getelementptr inbounds i8, ptr @global_memory, i64 %175
  %177 = load i64, ptr %176, align 4
  %178 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %177, ptr %178, align 4
  %179 = add i64 %0, 16
  %180 = getelementptr inbounds i8, ptr @global_memory, i64 %179
  %181 = load i64, ptr %180, align 4
  %182 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %181, ptr %182, align 4
  %183 = getelementptr inbounds i64, ptr %regs, i64 3
  %184 = load i64, ptr %183, align 4
  %185 = uitofp i64 %184 to double
  %186 = bitcast double %185 to i64
  %187 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %186, ptr %187, align 4
  %188 = getelementptr inbounds i64, ptr %regs, i64 2
  %189 = load i64, ptr %188, align 4
  %190 = bitcast i64 %189 to double
  %191 = getelementptr inbounds i64, ptr %regs, i64 3
  %192 = load i64, ptr %191, align 4
  %193 = bitcast i64 %192 to double
  %194 = fsub double %190, %193
  %195 = bitcast double %194 to i64
  %196 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %195, ptr %196, align 4
  %197 = getelementptr inbounds i64, ptr %regs, i64 2
  %198 = load i64, ptr %197, align 4
  %199 = add i64 %0, 56
  %200 = getelementptr inbounds i8, ptr @global_memory, i64 %199
  store i64 %198, ptr %200, align 4
  %201 = getelementptr inbounds i64, ptr %regs, i64 1
  %202 = load i64, ptr %201, align 4
  %203 = add i64 %0, 48
  %204 = getelementptr inbounds i8, ptr @global_memory, i64 %203
  store i64 %202, ptr %204, align 4
  %205 = getelementptr inbounds i64, ptr %regs, i64 0
  %206 = load i64, ptr %205, align 4
  %207 = add i64 %0, 40
  %208 = getelementptr inbounds i8, ptr @global_memory, i64 %207
  store i64 %206, ptr %208, align 4
  %209 = add i64 %0, 40
  call void @"interpolate#0"(i64 %209)
  %210 = load i64, ptr @ret_reg, align 4
  %211 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %210, ptr %211, align 4
  br label %"next#51"

"next#51":                                        ; preds = %"else#53", %fallthrough
  %212 = getelementptr inbounds i64, ptr %regs, i64 0
  %213 = load i64, ptr %212, align 4
  store i64 %213, ptr @ret_reg, align 4
  ret void

fallthrough:                                      ; preds = %entry
  %214 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 40), align 4
  %215 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %214, ptr %215, align 4
  %216 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 32), align 4
  %217 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %216, ptr %217, align 4
  %218 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %218, align 4
  %219 = getelementptr inbounds i64, ptr %regs, i64 1
  %220 = load i64, ptr %219, align 4
  %221 = getelementptr inbounds i64, ptr %regs, i64 2
  %222 = load i64, ptr %221, align 4
  %223 = sub i64 %220, %222
  %224 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %223, ptr %224, align 4
  %225 = getelementptr inbounds i64, ptr %regs, i64 1
  %226 = load i64, ptr %225, align 4
  %227 = mul i64 %226, 8
  %228 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %227, ptr %228, align 4
  %229 = getelementptr inbounds i64, ptr %regs, i64 0
  %230 = load i64, ptr %229, align 4
  %231 = getelementptr inbounds i64, ptr %regs, i64 1
  %232 = load i64, ptr %231, align 4
  %233 = add i64 %230, %232
  %234 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %233, ptr %234, align 4
  %235 = getelementptr inbounds i64, ptr %regs, i64 0
  %236 = load i64, ptr %235, align 4
  %237 = getelementptr inbounds i8, ptr @global_memory, i64 %236
  %238 = load i64, ptr %237, align 4
  %239 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %238, ptr %239, align 4
  br label %"next#51"
}

define internal void @"calcTemp#2"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 16
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = add i64 %0, 8
  %6 = getelementptr inbounds i8, ptr @global_memory, i64 %5
  %7 = load i64, ptr %6, align 4
  %8 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %7, ptr %8, align 4
  %9 = load i64, ptr @global_memory, align 4
  %10 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %9, ptr %10, align 4
  %11 = getelementptr inbounds i64, ptr %regs, i64 1
  %12 = load i64, ptr %11, align 4
  %13 = getelementptr inbounds i64, ptr %regs, i64 2
  %14 = load i64, ptr %13, align 4
  %15 = mul i64 %12, %14
  %16 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %15, ptr %16, align 4
  %17 = add i64 %0, 0
  %18 = getelementptr inbounds i8, ptr @global_memory, i64 %17
  %19 = load i64, ptr %18, align 4
  %20 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %19, ptr %20, align 4
  %21 = getelementptr inbounds i64, ptr %regs, i64 1
  %22 = load i64, ptr %21, align 4
  %23 = getelementptr inbounds i64, ptr %regs, i64 2
  %24 = load i64, ptr %23, align 4
  %25 = add i64 %22, %24
  %26 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %25, ptr %26, align 4
  %27 = getelementptr inbounds i64, ptr %regs, i64 1
  %28 = load i64, ptr %27, align 4
  %29 = mul i64 %28, 8
  %30 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %29, ptr %30, align 4
  %31 = getelementptr inbounds i64, ptr %regs, i64 0
  %32 = load i64, ptr %31, align 4
  %33 = getelementptr inbounds i64, ptr %regs, i64 1
  %34 = load i64, ptr %33, align 4
  %35 = add i64 %32, %34
  %36 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %35, ptr %36, align 4
  %37 = getelementptr inbounds i64, ptr %regs, i64 0
  %38 = load i64, ptr %37, align 4
  %39 = getelementptr inbounds i8, ptr @global_memory, i64 %38
  %40 = load i64, ptr %39, align 4
  %41 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %40, ptr %41, align 4
  %42 = getelementptr inbounds i64, ptr %regs, i64 0
  %43 = load i64, ptr %42, align 4
  %44 = add i64 %0, 24
  %45 = getelementptr inbounds i8, ptr @global_memory, i64 %44
  store i64 %43, ptr %45, align 4
  %46 = add i64 %0, 8
  %47 = getelementptr inbounds i8, ptr @global_memory, i64 %46
  %48 = load i64, ptr %47, align 4
  %49 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %48, ptr %49, align 4
  %50 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 0, ptr %50, align 4
  %51 = getelementptr inbounds i64, ptr %regs, i64 0
  %52 = load i64, ptr %51, align 4
  %53 = getelementptr inbounds i64, ptr %regs, i64 1
  %54 = load i64, ptr %53, align 4
  %55 = icmp ugt i64 %52, %54
  %56 = zext i1 %55 to i64
  %57 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %56, ptr %57, align 4
  %58 = getelementptr inbounds i64, ptr %regs, i64 0
  %59 = load i64, ptr %58, align 4
  %60 = icmp eq i64 %59, 0
  br i1 %60, label %"else#75", label %fallthrough

"else#75":                                        ; preds = %entry
  %61 = add i64 %0, 24
  %62 = getelementptr inbounds i8, ptr @global_memory, i64 %61
  %63 = load i64, ptr %62, align 4
  %64 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %63, ptr %64, align 4
  br label %"store#73"

"store#73":                                       ; preds = %"else#75", %fallthrough
  %65 = getelementptr inbounds i64, ptr %regs, i64 0
  %66 = load i64, ptr %65, align 4
  %67 = add i64 %0, 32
  %68 = getelementptr inbounds i8, ptr @global_memory, i64 %67
  store i64 %66, ptr %68, align 4
  %69 = add i64 %0, 8
  %70 = getelementptr inbounds i8, ptr @global_memory, i64 %69
  %71 = load i64, ptr %70, align 4
  %72 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %71, ptr %72, align 4
  %73 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 8), align 4
  %74 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %73, ptr %74, align 4
  %75 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %75, align 4
  %76 = getelementptr inbounds i64, ptr %regs, i64 1
  %77 = load i64, ptr %76, align 4
  %78 = getelementptr inbounds i64, ptr %regs, i64 2
  %79 = load i64, ptr %78, align 4
  %80 = sub i64 %77, %79
  %81 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %80, ptr %81, align 4
  %82 = getelementptr inbounds i64, ptr %regs, i64 0
  %83 = load i64, ptr %82, align 4
  %84 = getelementptr inbounds i64, ptr %regs, i64 1
  %85 = load i64, ptr %84, align 4
  %86 = icmp ult i64 %83, %85
  %87 = zext i1 %86 to i64
  %88 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %87, ptr %88, align 4
  %89 = getelementptr inbounds i64, ptr %regs, i64 0
  %90 = load i64, ptr %89, align 4
  %91 = icmp eq i64 %90, 0
  br i1 %91, label %"else#81", label %fallthrough1

"else#81":                                        ; preds = %"store#73"
  %92 = add i64 %0, 24
  %93 = getelementptr inbounds i8, ptr @global_memory, i64 %92
  %94 = load i64, ptr %93, align 4
  %95 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %94, ptr %95, align 4
  br label %"store#79"

"store#79":                                       ; preds = %"else#81", %fallthrough1
  %96 = getelementptr inbounds i64, ptr %regs, i64 0
  %97 = load i64, ptr %96, align 4
  %98 = add i64 %0, 40
  %99 = getelementptr inbounds i8, ptr @global_memory, i64 %98
  store i64 %97, ptr %99, align 4
  %100 = add i64 %0, 0
  %101 = getelementptr inbounds i8, ptr @global_memory, i64 %100
  %102 = load i64, ptr %101, align 4
  %103 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %102, ptr %103, align 4
  %104 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 0, ptr %104, align 4
  %105 = getelementptr inbounds i64, ptr %regs, i64 0
  %106 = load i64, ptr %105, align 4
  %107 = getelementptr inbounds i64, ptr %regs, i64 1
  %108 = load i64, ptr %107, align 4
  %109 = icmp ugt i64 %106, %108
  %110 = zext i1 %109 to i64
  %111 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %110, ptr %111, align 4
  %112 = getelementptr inbounds i64, ptr %regs, i64 0
  %113 = load i64, ptr %112, align 4
  %114 = icmp eq i64 %113, 0
  br i1 %114, label %"else#87", label %fallthrough2

"else#87":                                        ; preds = %"store#79"
  %115 = add i64 %0, 24
  %116 = getelementptr inbounds i8, ptr @global_memory, i64 %115
  %117 = load i64, ptr %116, align 4
  %118 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %117, ptr %118, align 4
  br label %"store#85"

"store#85":                                       ; preds = %"else#87", %fallthrough2
  %119 = getelementptr inbounds i64, ptr %regs, i64 0
  %120 = load i64, ptr %119, align 4
  %121 = add i64 %0, 48
  %122 = getelementptr inbounds i8, ptr @global_memory, i64 %121
  store i64 %120, ptr %122, align 4
  %123 = add i64 %0, 0
  %124 = getelementptr inbounds i8, ptr @global_memory, i64 %123
  %125 = load i64, ptr %124, align 4
  %126 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %125, ptr %126, align 4
  %127 = load i64, ptr @global_memory, align 4
  %128 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %127, ptr %128, align 4
  %129 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %129, align 4
  %130 = getelementptr inbounds i64, ptr %regs, i64 1
  %131 = load i64, ptr %130, align 4
  %132 = getelementptr inbounds i64, ptr %regs, i64 2
  %133 = load i64, ptr %132, align 4
  %134 = sub i64 %131, %133
  %135 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %134, ptr %135, align 4
  %136 = getelementptr inbounds i64, ptr %regs, i64 0
  %137 = load i64, ptr %136, align 4
  %138 = getelementptr inbounds i64, ptr %regs, i64 1
  %139 = load i64, ptr %138, align 4
  %140 = icmp ult i64 %137, %139
  %141 = zext i1 %140 to i64
  %142 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %141, ptr %142, align 4
  %143 = getelementptr inbounds i64, ptr %regs, i64 0
  %144 = load i64, ptr %143, align 4
  %145 = icmp eq i64 %144, 0
  br i1 %145, label %"else#92", label %fallthrough3

"else#92":                                        ; preds = %"store#85"
  %146 = add i64 %0, 24
  %147 = getelementptr inbounds i8, ptr @global_memory, i64 %146
  %148 = load i64, ptr %147, align 4
  %149 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %148, ptr %149, align 4
  br label %"store#90"

"store#90":                                       ; preds = %"else#92", %fallthrough3
  %150 = getelementptr inbounds i64, ptr %regs, i64 0
  %151 = load i64, ptr %150, align 4
  %152 = add i64 %0, 56
  %153 = getelementptr inbounds i8, ptr @global_memory, i64 %152
  store i64 %151, ptr %153, align 4
  %154 = add i64 %0, 24
  %155 = getelementptr inbounds i8, ptr @global_memory, i64 %154
  %156 = load i64, ptr %155, align 4
  %157 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %156, ptr %157, align 4
  %158 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 4598175219545276416, ptr %158, align 4
  %159 = add i64 %0, 32
  %160 = getelementptr inbounds i8, ptr @global_memory, i64 %159
  %161 = load i64, ptr %160, align 4
  %162 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %161, ptr %162, align 4
  %163 = add i64 %0, 40
  %164 = getelementptr inbounds i8, ptr @global_memory, i64 %163
  %165 = load i64, ptr %164, align 4
  %166 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %165, ptr %166, align 4
  %167 = getelementptr inbounds i64, ptr %regs, i64 2
  %168 = load i64, ptr %167, align 4
  %169 = bitcast i64 %168 to double
  %170 = getelementptr inbounds i64, ptr %regs, i64 3
  %171 = load i64, ptr %170, align 4
  %172 = bitcast i64 %171 to double
  %173 = fadd double %169, %172
  %174 = bitcast double %173 to i64
  %175 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %174, ptr %175, align 4
  %176 = add i64 %0, 48
  %177 = getelementptr inbounds i8, ptr @global_memory, i64 %176
  %178 = load i64, ptr %177, align 4
  %179 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %178, ptr %179, align 4
  %180 = getelementptr inbounds i64, ptr %regs, i64 2
  %181 = load i64, ptr %180, align 4
  %182 = bitcast i64 %181 to double
  %183 = getelementptr inbounds i64, ptr %regs, i64 3
  %184 = load i64, ptr %183, align 4
  %185 = bitcast i64 %184 to double
  %186 = fadd double %182, %185
  %187 = bitcast double %186 to i64
  %188 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %187, ptr %188, align 4
  %189 = add i64 %0, 56
  %190 = getelementptr inbounds i8, ptr @global_memory, i64 %189
  %191 = load i64, ptr %190, align 4
  %192 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %191, ptr %192, align 4
  %193 = getelementptr inbounds i64, ptr %regs, i64 2
  %194 = load i64, ptr %193, align 4
  %195 = bitcast i64 %194 to double
  %196 = getelementptr inbounds i64, ptr %regs, i64 3
  %197 = load i64, ptr %196, align 4
  %198 = bitcast i64 %197 to double
  %199 = fadd double %195, %198
  %200 = bitcast double %199 to i64
  %201 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %200, ptr %201, align 4
  %202 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 4616189618054758400, ptr %202, align 4
  %203 = add i64 %0, 24
  %204 = getelementptr inbounds i8, ptr @global_memory, i64 %203
  %205 = load i64, ptr %204, align 4
  %206 = getelementptr inbounds i64, ptr %regs, i64 4
  store i64 %205, ptr %206, align 4
  %207 = getelementptr inbounds i64, ptr %regs, i64 3
  %208 = load i64, ptr %207, align 4
  %209 = bitcast i64 %208 to double
  %210 = getelementptr inbounds i64, ptr %regs, i64 4
  %211 = load i64, ptr %210, align 4
  %212 = bitcast i64 %211 to double
  %213 = fmul double %209, %212
  %214 = bitcast double %213 to i64
  %215 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %214, ptr %215, align 4
  %216 = getelementptr inbounds i64, ptr %regs, i64 2
  %217 = load i64, ptr %216, align 4
  %218 = bitcast i64 %217 to double
  %219 = getelementptr inbounds i64, ptr %regs, i64 3
  %220 = load i64, ptr %219, align 4
  %221 = bitcast i64 %220 to double
  %222 = fsub double %218, %221
  %223 = bitcast double %222 to i64
  %224 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %223, ptr %224, align 4
  %225 = getelementptr inbounds i64, ptr %regs, i64 1
  %226 = load i64, ptr %225, align 4
  %227 = bitcast i64 %226 to double
  %228 = getelementptr inbounds i64, ptr %regs, i64 2
  %229 = load i64, ptr %228, align 4
  %230 = bitcast i64 %229 to double
  %231 = fmul double %227, %230
  %232 = bitcast double %231 to i64
  %233 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %232, ptr %233, align 4
  %234 = getelementptr inbounds i64, ptr %regs, i64 0
  %235 = load i64, ptr %234, align 4
  %236 = bitcast i64 %235 to double
  %237 = getelementptr inbounds i64, ptr %regs, i64 1
  %238 = load i64, ptr %237, align 4
  %239 = bitcast i64 %238 to double
  %240 = fadd double %236, %239
  %241 = bitcast double %240 to i64
  %242 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %241, ptr %242, align 4
  %243 = getelementptr inbounds i64, ptr %regs, i64 0
  %244 = load i64, ptr %243, align 4
  store i64 %244, ptr @ret_reg, align 4
  ret void

fallthrough:                                      ; preds = %entry
  %245 = add i64 %0, 16
  %246 = getelementptr inbounds i8, ptr @global_memory, i64 %245
  %247 = load i64, ptr %246, align 4
  %248 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %247, ptr %248, align 4
  %249 = add i64 %0, 8
  %250 = getelementptr inbounds i8, ptr @global_memory, i64 %249
  %251 = load i64, ptr %250, align 4
  %252 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %251, ptr %252, align 4
  %253 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %253, align 4
  %254 = getelementptr inbounds i64, ptr %regs, i64 1
  %255 = load i64, ptr %254, align 4
  %256 = getelementptr inbounds i64, ptr %regs, i64 2
  %257 = load i64, ptr %256, align 4
  %258 = sub i64 %255, %257
  %259 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %258, ptr %259, align 4
  %260 = load i64, ptr @global_memory, align 4
  %261 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %260, ptr %261, align 4
  %262 = getelementptr inbounds i64, ptr %regs, i64 1
  %263 = load i64, ptr %262, align 4
  %264 = getelementptr inbounds i64, ptr %regs, i64 2
  %265 = load i64, ptr %264, align 4
  %266 = mul i64 %263, %265
  %267 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %266, ptr %267, align 4
  %268 = add i64 %0, 0
  %269 = getelementptr inbounds i8, ptr @global_memory, i64 %268
  %270 = load i64, ptr %269, align 4
  %271 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %270, ptr %271, align 4
  %272 = getelementptr inbounds i64, ptr %regs, i64 1
  %273 = load i64, ptr %272, align 4
  %274 = getelementptr inbounds i64, ptr %regs, i64 2
  %275 = load i64, ptr %274, align 4
  %276 = add i64 %273, %275
  %277 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %276, ptr %277, align 4
  %278 = getelementptr inbounds i64, ptr %regs, i64 1
  %279 = load i64, ptr %278, align 4
  %280 = mul i64 %279, 8
  %281 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %280, ptr %281, align 4
  %282 = getelementptr inbounds i64, ptr %regs, i64 0
  %283 = load i64, ptr %282, align 4
  %284 = getelementptr inbounds i64, ptr %regs, i64 1
  %285 = load i64, ptr %284, align 4
  %286 = add i64 %283, %285
  %287 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %286, ptr %287, align 4
  %288 = getelementptr inbounds i64, ptr %regs, i64 0
  %289 = load i64, ptr %288, align 4
  %290 = getelementptr inbounds i8, ptr @global_memory, i64 %289
  %291 = load i64, ptr %290, align 4
  %292 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %291, ptr %292, align 4
  br label %"store#73"

fallthrough1:                                     ; preds = %"store#73"
  %293 = add i64 %0, 16
  %294 = getelementptr inbounds i8, ptr @global_memory, i64 %293
  %295 = load i64, ptr %294, align 4
  %296 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %295, ptr %296, align 4
  %297 = add i64 %0, 8
  %298 = getelementptr inbounds i8, ptr @global_memory, i64 %297
  %299 = load i64, ptr %298, align 4
  %300 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %299, ptr %300, align 4
  %301 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %301, align 4
  %302 = getelementptr inbounds i64, ptr %regs, i64 1
  %303 = load i64, ptr %302, align 4
  %304 = getelementptr inbounds i64, ptr %regs, i64 2
  %305 = load i64, ptr %304, align 4
  %306 = add i64 %303, %305
  %307 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %306, ptr %307, align 4
  %308 = load i64, ptr @global_memory, align 4
  %309 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %308, ptr %309, align 4
  %310 = getelementptr inbounds i64, ptr %regs, i64 1
  %311 = load i64, ptr %310, align 4
  %312 = getelementptr inbounds i64, ptr %regs, i64 2
  %313 = load i64, ptr %312, align 4
  %314 = mul i64 %311, %313
  %315 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %314, ptr %315, align 4
  %316 = add i64 %0, 0
  %317 = getelementptr inbounds i8, ptr @global_memory, i64 %316
  %318 = load i64, ptr %317, align 4
  %319 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %318, ptr %319, align 4
  %320 = getelementptr inbounds i64, ptr %regs, i64 1
  %321 = load i64, ptr %320, align 4
  %322 = getelementptr inbounds i64, ptr %regs, i64 2
  %323 = load i64, ptr %322, align 4
  %324 = add i64 %321, %323
  %325 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %324, ptr %325, align 4
  %326 = getelementptr inbounds i64, ptr %regs, i64 1
  %327 = load i64, ptr %326, align 4
  %328 = mul i64 %327, 8
  %329 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %328, ptr %329, align 4
  %330 = getelementptr inbounds i64, ptr %regs, i64 0
  %331 = load i64, ptr %330, align 4
  %332 = getelementptr inbounds i64, ptr %regs, i64 1
  %333 = load i64, ptr %332, align 4
  %334 = add i64 %331, %333
  %335 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %334, ptr %335, align 4
  %336 = getelementptr inbounds i64, ptr %regs, i64 0
  %337 = load i64, ptr %336, align 4
  %338 = getelementptr inbounds i8, ptr @global_memory, i64 %337
  %339 = load i64, ptr %338, align 4
  %340 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %339, ptr %340, align 4
  br label %"store#79"

fallthrough2:                                     ; preds = %"store#79"
  %341 = add i64 %0, 16
  %342 = getelementptr inbounds i8, ptr @global_memory, i64 %341
  %343 = load i64, ptr %342, align 4
  %344 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %343, ptr %344, align 4
  %345 = add i64 %0, 8
  %346 = getelementptr inbounds i8, ptr @global_memory, i64 %345
  %347 = load i64, ptr %346, align 4
  %348 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %347, ptr %348, align 4
  %349 = load i64, ptr @global_memory, align 4
  %350 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %349, ptr %350, align 4
  %351 = getelementptr inbounds i64, ptr %regs, i64 1
  %352 = load i64, ptr %351, align 4
  %353 = getelementptr inbounds i64, ptr %regs, i64 2
  %354 = load i64, ptr %353, align 4
  %355 = mul i64 %352, %354
  %356 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %355, ptr %356, align 4
  %357 = add i64 %0, 0
  %358 = getelementptr inbounds i8, ptr @global_memory, i64 %357
  %359 = load i64, ptr %358, align 4
  %360 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %359, ptr %360, align 4
  %361 = getelementptr inbounds i64, ptr %regs, i64 1
  %362 = load i64, ptr %361, align 4
  %363 = getelementptr inbounds i64, ptr %regs, i64 2
  %364 = load i64, ptr %363, align 4
  %365 = add i64 %362, %364
  %366 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %365, ptr %366, align 4
  %367 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %367, align 4
  %368 = getelementptr inbounds i64, ptr %regs, i64 1
  %369 = load i64, ptr %368, align 4
  %370 = getelementptr inbounds i64, ptr %regs, i64 2
  %371 = load i64, ptr %370, align 4
  %372 = sub i64 %369, %371
  %373 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %372, ptr %373, align 4
  %374 = getelementptr inbounds i64, ptr %regs, i64 1
  %375 = load i64, ptr %374, align 4
  %376 = mul i64 %375, 8
  %377 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %376, ptr %377, align 4
  %378 = getelementptr inbounds i64, ptr %regs, i64 0
  %379 = load i64, ptr %378, align 4
  %380 = getelementptr inbounds i64, ptr %regs, i64 1
  %381 = load i64, ptr %380, align 4
  %382 = add i64 %379, %381
  %383 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %382, ptr %383, align 4
  %384 = getelementptr inbounds i64, ptr %regs, i64 0
  %385 = load i64, ptr %384, align 4
  %386 = getelementptr inbounds i8, ptr @global_memory, i64 %385
  %387 = load i64, ptr %386, align 4
  %388 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %387, ptr %388, align 4
  br label %"store#85"

fallthrough3:                                     ; preds = %"store#85"
  %389 = add i64 %0, 16
  %390 = getelementptr inbounds i8, ptr @global_memory, i64 %389
  %391 = load i64, ptr %390, align 4
  %392 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %391, ptr %392, align 4
  %393 = add i64 %0, 8
  %394 = getelementptr inbounds i8, ptr @global_memory, i64 %393
  %395 = load i64, ptr %394, align 4
  %396 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %395, ptr %396, align 4
  %397 = load i64, ptr @global_memory, align 4
  %398 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %397, ptr %398, align 4
  %399 = getelementptr inbounds i64, ptr %regs, i64 1
  %400 = load i64, ptr %399, align 4
  %401 = getelementptr inbounds i64, ptr %regs, i64 2
  %402 = load i64, ptr %401, align 4
  %403 = mul i64 %400, %402
  %404 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %403, ptr %404, align 4
  %405 = add i64 %0, 0
  %406 = getelementptr inbounds i8, ptr @global_memory, i64 %405
  %407 = load i64, ptr %406, align 4
  %408 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %407, ptr %408, align 4
  %409 = getelementptr inbounds i64, ptr %regs, i64 1
  %410 = load i64, ptr %409, align 4
  %411 = getelementptr inbounds i64, ptr %regs, i64 2
  %412 = load i64, ptr %411, align 4
  %413 = add i64 %410, %412
  %414 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %413, ptr %414, align 4
  %415 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %415, align 4
  %416 = getelementptr inbounds i64, ptr %regs, i64 1
  %417 = load i64, ptr %416, align 4
  %418 = getelementptr inbounds i64, ptr %regs, i64 2
  %419 = load i64, ptr %418, align 4
  %420 = add i64 %417, %419
  %421 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %420, ptr %421, align 4
  %422 = getelementptr inbounds i64, ptr %regs, i64 1
  %423 = load i64, ptr %422, align 4
  %424 = mul i64 %423, 8
  %425 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %424, ptr %425, align 4
  %426 = getelementptr inbounds i64, ptr %regs, i64 0
  %427 = load i64, ptr %426, align 4
  %428 = getelementptr inbounds i64, ptr %regs, i64 1
  %429 = load i64, ptr %428, align 4
  %430 = add i64 %427, %429
  %431 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %430, ptr %431, align 4
  %432 = getelementptr inbounds i64, ptr %regs, i64 0
  %433 = load i64, ptr %432, align 4
  %434 = getelementptr inbounds i8, ptr @global_memory, i64 %433
  %435 = load i64, ptr %434, align 4
  %436 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %435, ptr %436, align 4
  br label %"store#90"
}

define internal void @"recalculateField#3"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 0
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = add i64 %0, 8
  %6 = getelementptr inbounds i8, ptr @global_memory, i64 %5
  %7 = load i64, ptr %6, align 4
  %8 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %7, ptr %8, align 4
  %9 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 0, ptr %9, align 4
  %10 = getelementptr inbounds i64, ptr %regs, i64 2
  %11 = load i64, ptr %10, align 4
  %12 = add i64 %0, 32
  %13 = getelementptr inbounds i8, ptr @global_memory, i64 %12
  store i64 %11, ptr %13, align 4
  %14 = getelementptr inbounds i64, ptr %regs, i64 1
  %15 = load i64, ptr %14, align 4
  %16 = add i64 %0, 24
  %17 = getelementptr inbounds i8, ptr @global_memory, i64 %16
  store i64 %15, ptr %17, align 4
  %18 = getelementptr inbounds i64, ptr %regs, i64 0
  %19 = load i64, ptr %18, align 4
  %20 = add i64 %0, 16
  %21 = getelementptr inbounds i8, ptr @global_memory, i64 %20
  store i64 %19, ptr %21, align 4
  %22 = add i64 %0, 16
  call void @"f#111"(i64 %22)
  ret void
}

define internal void @"g#97"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 16
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = load i64, ptr @global_memory, align 4
  %6 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %5, ptr %6, align 4
  %7 = getelementptr inbounds i64, ptr %regs, i64 0
  %8 = load i64, ptr %7, align 4
  %9 = getelementptr inbounds i64, ptr %regs, i64 1
  %10 = load i64, ptr %9, align 4
  %11 = icmp uge i64 %8, %10
  %12 = zext i1 %11 to i64
  %13 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %12, ptr %13, align 4
  %14 = getelementptr inbounds i64, ptr %regs, i64 0
  %15 = load i64, ptr %14, align 4
  %16 = icmp eq i64 %15, 0
  br i1 %16, label %"else#100", label %fallthrough

"else#100":                                       ; preds = %entry
  %17 = add i64 %0, 16
  %18 = getelementptr inbounds i8, ptr @global_memory, i64 %17
  %19 = load i64, ptr %18, align 4
  %20 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %19, ptr %20, align 4
  %21 = add i64 %0, 24
  %22 = getelementptr inbounds i8, ptr @global_memory, i64 %21
  %23 = load i64, ptr %22, align 4
  %24 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %23, ptr %24, align 4
  %25 = add i64 %0, 8
  %26 = getelementptr inbounds i8, ptr @global_memory, i64 %25
  %27 = load i64, ptr %26, align 4
  %28 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %27, ptr %28, align 4
  %29 = getelementptr inbounds i64, ptr %regs, i64 2
  %30 = load i64, ptr %29, align 4
  %31 = add i64 %0, 56
  %32 = getelementptr inbounds i8, ptr @global_memory, i64 %31
  store i64 %30, ptr %32, align 4
  %33 = getelementptr inbounds i64, ptr %regs, i64 1
  %34 = load i64, ptr %33, align 4
  %35 = add i64 %0, 48
  %36 = getelementptr inbounds i8, ptr @global_memory, i64 %35
  store i64 %34, ptr %36, align 4
  %37 = getelementptr inbounds i64, ptr %regs, i64 0
  %38 = load i64, ptr %37, align 4
  %39 = add i64 %0, 40
  %40 = getelementptr inbounds i8, ptr @global_memory, i64 %39
  store i64 %38, ptr %40, align 4
  %41 = add i64 %0, 40
  call void @"calcTemp#2"(i64 %41)
  %42 = load i64, ptr @ret_reg, align 4
  %43 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %42, ptr %43, align 4
  %44 = getelementptr inbounds i64, ptr %regs, i64 0
  %45 = load i64, ptr %44, align 4
  %46 = add i64 %0, 32
  %47 = getelementptr inbounds i8, ptr @global_memory, i64 %46
  store i64 %45, ptr %47, align 4
  %48 = add i64 %0, 0
  %49 = getelementptr inbounds i8, ptr @global_memory, i64 %48
  %50 = load i64, ptr %49, align 4
  %51 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %50, ptr %51, align 4
  %52 = add i64 %0, 24
  %53 = getelementptr inbounds i8, ptr @global_memory, i64 %52
  %54 = load i64, ptr %53, align 4
  %55 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %54, ptr %55, align 4
  %56 = load i64, ptr @global_memory, align 4
  %57 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %56, ptr %57, align 4
  %58 = getelementptr inbounds i64, ptr %regs, i64 1
  %59 = load i64, ptr %58, align 4
  %60 = getelementptr inbounds i64, ptr %regs, i64 2
  %61 = load i64, ptr %60, align 4
  %62 = mul i64 %59, %61
  %63 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %62, ptr %63, align 4
  %64 = add i64 %0, 16
  %65 = getelementptr inbounds i8, ptr @global_memory, i64 %64
  %66 = load i64, ptr %65, align 4
  %67 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %66, ptr %67, align 4
  %68 = getelementptr inbounds i64, ptr %regs, i64 1
  %69 = load i64, ptr %68, align 4
  %70 = getelementptr inbounds i64, ptr %regs, i64 2
  %71 = load i64, ptr %70, align 4
  %72 = add i64 %69, %71
  %73 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %72, ptr %73, align 4
  %74 = add i64 %0, 32
  %75 = getelementptr inbounds i8, ptr @global_memory, i64 %74
  %76 = load i64, ptr %75, align 4
  %77 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %76, ptr %77, align 4
  %78 = getelementptr inbounds i64, ptr %regs, i64 1
  %79 = load i64, ptr %78, align 4
  %80 = mul i64 %79, 8
  %81 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %80, ptr %81, align 4
  %82 = getelementptr inbounds i64, ptr %regs, i64 0
  %83 = load i64, ptr %82, align 4
  %84 = getelementptr inbounds i64, ptr %regs, i64 1
  %85 = load i64, ptr %84, align 4
  %86 = add i64 %83, %85
  %87 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %86, ptr %87, align 4
  %88 = getelementptr inbounds i64, ptr %regs, i64 1
  %89 = load i64, ptr %88, align 4
  %90 = getelementptr inbounds i64, ptr %regs, i64 2
  %91 = load i64, ptr %90, align 4
  %92 = getelementptr inbounds i8, ptr @global_memory, i64 %89
  store i64 %91, ptr %92, align 4
  %93 = add i64 %0, 0
  %94 = getelementptr inbounds i8, ptr @global_memory, i64 %93
  %95 = load i64, ptr %94, align 4
  %96 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %95, ptr %96, align 4
  %97 = add i64 %0, 8
  %98 = getelementptr inbounds i8, ptr @global_memory, i64 %97
  %99 = load i64, ptr %98, align 4
  %100 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %99, ptr %100, align 4
  %101 = add i64 %0, 16
  %102 = getelementptr inbounds i8, ptr @global_memory, i64 %101
  %103 = load i64, ptr %102, align 4
  %104 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %103, ptr %104, align 4
  %105 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 1, ptr %105, align 4
  %106 = getelementptr inbounds i64, ptr %regs, i64 2
  %107 = load i64, ptr %106, align 4
  %108 = getelementptr inbounds i64, ptr %regs, i64 3
  %109 = load i64, ptr %108, align 4
  %110 = add i64 %107, %109
  %111 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %110, ptr %111, align 4
  %112 = add i64 %0, 24
  %113 = getelementptr inbounds i8, ptr @global_memory, i64 %112
  %114 = load i64, ptr %113, align 4
  %115 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %114, ptr %115, align 4
  %116 = getelementptr inbounds i64, ptr %regs, i64 3
  %117 = load i64, ptr %116, align 4
  %118 = add i64 %0, 64
  %119 = getelementptr inbounds i8, ptr @global_memory, i64 %118
  store i64 %117, ptr %119, align 4
  %120 = getelementptr inbounds i64, ptr %regs, i64 2
  %121 = load i64, ptr %120, align 4
  %122 = add i64 %0, 56
  %123 = getelementptr inbounds i8, ptr @global_memory, i64 %122
  store i64 %121, ptr %123, align 4
  %124 = getelementptr inbounds i64, ptr %regs, i64 1
  %125 = load i64, ptr %124, align 4
  %126 = add i64 %0, 48
  %127 = getelementptr inbounds i8, ptr @global_memory, i64 %126
  store i64 %125, ptr %127, align 4
  %128 = getelementptr inbounds i64, ptr %regs, i64 0
  %129 = load i64, ptr %128, align 4
  %130 = add i64 %0, 40
  %131 = getelementptr inbounds i8, ptr @global_memory, i64 %130
  store i64 %129, ptr %131, align 4
  %132 = add i64 %0, 40
  call void @"g#97"(i64 %132)
  br label %"next#98"

"next#98":                                        ; preds = %"else#100", %fallthrough
  ret void

fallthrough:                                      ; preds = %entry
  br label %"next#98"
}

define internal void @"f#111"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 16
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 8), align 4
  %6 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %5, ptr %6, align 4
  %7 = getelementptr inbounds i64, ptr %regs, i64 0
  %8 = load i64, ptr %7, align 4
  %9 = getelementptr inbounds i64, ptr %regs, i64 1
  %10 = load i64, ptr %9, align 4
  %11 = icmp uge i64 %8, %10
  %12 = zext i1 %11 to i64
  %13 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %12, ptr %13, align 4
  %14 = getelementptr inbounds i64, ptr %regs, i64 0
  %15 = load i64, ptr %14, align 4
  %16 = icmp eq i64 %15, 0
  br i1 %16, label %"else#114", label %fallthrough

"else#114":                                       ; preds = %entry
  %17 = add i64 %0, 8
  %18 = getelementptr inbounds i8, ptr @global_memory, i64 %17
  %19 = load i64, ptr %18, align 4
  %20 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %19, ptr %20, align 4
  %21 = add i64 %0, 0
  %22 = getelementptr inbounds i8, ptr @global_memory, i64 %21
  %23 = load i64, ptr %22, align 4
  %24 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %23, ptr %24, align 4
  %25 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 0, ptr %25, align 4
  %26 = add i64 %0, 16
  %27 = getelementptr inbounds i8, ptr @global_memory, i64 %26
  %28 = load i64, ptr %27, align 4
  %29 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %28, ptr %29, align 4
  %30 = getelementptr inbounds i64, ptr %regs, i64 3
  %31 = load i64, ptr %30, align 4
  %32 = add i64 %0, 48
  %33 = getelementptr inbounds i8, ptr @global_memory, i64 %32
  store i64 %31, ptr %33, align 4
  %34 = getelementptr inbounds i64, ptr %regs, i64 2
  %35 = load i64, ptr %34, align 4
  %36 = add i64 %0, 40
  %37 = getelementptr inbounds i8, ptr @global_memory, i64 %36
  store i64 %35, ptr %37, align 4
  %38 = getelementptr inbounds i64, ptr %regs, i64 1
  %39 = load i64, ptr %38, align 4
  %40 = add i64 %0, 32
  %41 = getelementptr inbounds i8, ptr @global_memory, i64 %40
  store i64 %39, ptr %41, align 4
  %42 = getelementptr inbounds i64, ptr %regs, i64 0
  %43 = load i64, ptr %42, align 4
  %44 = add i64 %0, 24
  %45 = getelementptr inbounds i8, ptr @global_memory, i64 %44
  store i64 %43, ptr %45, align 4
  %46 = add i64 %0, 24
  call void @"g#97"(i64 %46)
  %47 = add i64 %0, 0
  %48 = getelementptr inbounds i8, ptr @global_memory, i64 %47
  %49 = load i64, ptr %48, align 4
  %50 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %49, ptr %50, align 4
  %51 = add i64 %0, 8
  %52 = getelementptr inbounds i8, ptr @global_memory, i64 %51
  %53 = load i64, ptr %52, align 4
  %54 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %53, ptr %54, align 4
  %55 = add i64 %0, 16
  %56 = getelementptr inbounds i8, ptr @global_memory, i64 %55
  %57 = load i64, ptr %56, align 4
  %58 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %57, ptr %58, align 4
  %59 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 1, ptr %59, align 4
  %60 = getelementptr inbounds i64, ptr %regs, i64 2
  %61 = load i64, ptr %60, align 4
  %62 = getelementptr inbounds i64, ptr %regs, i64 3
  %63 = load i64, ptr %62, align 4
  %64 = add i64 %61, %63
  %65 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %64, ptr %65, align 4
  %66 = getelementptr inbounds i64, ptr %regs, i64 2
  %67 = load i64, ptr %66, align 4
  %68 = add i64 %0, 40
  %69 = getelementptr inbounds i8, ptr @global_memory, i64 %68
  store i64 %67, ptr %69, align 4
  %70 = getelementptr inbounds i64, ptr %regs, i64 1
  %71 = load i64, ptr %70, align 4
  %72 = add i64 %0, 32
  %73 = getelementptr inbounds i8, ptr @global_memory, i64 %72
  store i64 %71, ptr %73, align 4
  %74 = getelementptr inbounds i64, ptr %regs, i64 0
  %75 = load i64, ptr %74, align 4
  %76 = add i64 %0, 24
  %77 = getelementptr inbounds i8, ptr @global_memory, i64 %76
  store i64 %75, ptr %77, align 4
  %78 = add i64 %0, 24
  call void @"f#111"(i64 %78)
  br label %"next#112"

"next#112":                                       ; preds = %"else#114", %fallthrough
  ret void

fallthrough:                                      ; preds = %entry
  br label %"next#112"
}

define internal void @"drawField#4"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 0
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 0, ptr %5, align 4
  %6 = getelementptr inbounds i64, ptr %regs, i64 1
  %7 = load i64, ptr %6, align 4
  %8 = add i64 %0, 16
  %9 = getelementptr inbounds i8, ptr @global_memory, i64 %8
  store i64 %7, ptr %9, align 4
  %10 = getelementptr inbounds i64, ptr %regs, i64 0
  %11 = load i64, ptr %10, align 4
  %12 = add i64 %0, 8
  %13 = getelementptr inbounds i8, ptr @global_memory, i64 %12
  store i64 %11, ptr %13, align 4
  %14 = add i64 %0, 8
  call void @"f#137"(i64 %14)
  ret void
}

define internal void @"g#123"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 8
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = load i64, ptr @global_memory, align 4
  %6 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %5, ptr %6, align 4
  %7 = getelementptr inbounds i64, ptr %regs, i64 0
  %8 = load i64, ptr %7, align 4
  %9 = getelementptr inbounds i64, ptr %regs, i64 1
  %10 = load i64, ptr %9, align 4
  %11 = icmp uge i64 %8, %10
  %12 = zext i1 %11 to i64
  %13 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %12, ptr %13, align 4
  %14 = getelementptr inbounds i64, ptr %regs, i64 0
  %15 = load i64, ptr %14, align 4
  %16 = icmp eq i64 %15, 0
  br i1 %16, label %"else#126", label %fallthrough

"else#126":                                       ; preds = %entry
  %17 = add i64 %0, 8
  %18 = getelementptr inbounds i8, ptr @global_memory, i64 %17
  %19 = load i64, ptr %18, align 4
  %20 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %19, ptr %20, align 4
  %21 = add i64 %0, 16
  %22 = getelementptr inbounds i8, ptr @global_memory, i64 %21
  %23 = load i64, ptr %22, align 4
  %24 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %23, ptr %24, align 4
  %25 = add i64 %0, 0
  %26 = getelementptr inbounds i8, ptr @global_memory, i64 %25
  %27 = load i64, ptr %26, align 4
  %28 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %27, ptr %28, align 4
  %29 = add i64 %0, 16
  %30 = getelementptr inbounds i8, ptr @global_memory, i64 %29
  %31 = load i64, ptr %30, align 4
  %32 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %31, ptr %32, align 4
  %33 = load i64, ptr @global_memory, align 4
  %34 = getelementptr inbounds i64, ptr %regs, i64 4
  store i64 %33, ptr %34, align 4
  %35 = getelementptr inbounds i64, ptr %regs, i64 3
  %36 = load i64, ptr %35, align 4
  %37 = getelementptr inbounds i64, ptr %regs, i64 4
  %38 = load i64, ptr %37, align 4
  %39 = mul i64 %36, %38
  %40 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %39, ptr %40, align 4
  %41 = add i64 %0, 8
  %42 = getelementptr inbounds i8, ptr @global_memory, i64 %41
  %43 = load i64, ptr %42, align 4
  %44 = getelementptr inbounds i64, ptr %regs, i64 4
  store i64 %43, ptr %44, align 4
  %45 = getelementptr inbounds i64, ptr %regs, i64 3
  %46 = load i64, ptr %45, align 4
  %47 = getelementptr inbounds i64, ptr %regs, i64 4
  %48 = load i64, ptr %47, align 4
  %49 = add i64 %46, %48
  %50 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %49, ptr %50, align 4
  %51 = getelementptr inbounds i64, ptr %regs, i64 3
  %52 = load i64, ptr %51, align 4
  %53 = mul i64 %52, 8
  %54 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %53, ptr %54, align 4
  %55 = getelementptr inbounds i64, ptr %regs, i64 2
  %56 = load i64, ptr %55, align 4
  %57 = getelementptr inbounds i64, ptr %regs, i64 3
  %58 = load i64, ptr %57, align 4
  %59 = add i64 %56, %58
  %60 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %59, ptr %60, align 4
  %61 = getelementptr inbounds i64, ptr %regs, i64 2
  %62 = load i64, ptr %61, align 4
  %63 = getelementptr inbounds i8, ptr @global_memory, i64 %62
  %64 = load i64, ptr %63, align 4
  %65 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %64, ptr %65, align 4
  %66 = getelementptr inbounds i64, ptr %regs, i64 2
  %67 = load i64, ptr %66, align 4
  %68 = add i64 %0, 24
  %69 = getelementptr inbounds i8, ptr @global_memory, i64 %68
  store i64 %67, ptr %69, align 4
  %70 = add i64 %0, 24
  call void @"colorByTemp#1"(i64 %70)
  %71 = load i64, ptr @ret_reg, align 4
  %72 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %71, ptr %72, align 4
  %73 = getelementptr inbounds i64, ptr %regs, i64 2
  %74 = load i64, ptr %73, align 4
  %75 = add i64 %0, 40
  %76 = getelementptr inbounds i8, ptr @global_memory, i64 %75
  store i64 %74, ptr %76, align 4
  %77 = getelementptr inbounds i64, ptr %regs, i64 1
  %78 = load i64, ptr %77, align 4
  %79 = add i64 %0, 32
  %80 = getelementptr inbounds i8, ptr @global_memory, i64 %79
  store i64 %78, ptr %80, align 4
  %81 = getelementptr inbounds i64, ptr %regs, i64 0
  %82 = load i64, ptr %81, align 4
  %83 = add i64 %0, 24
  %84 = getelementptr inbounds i8, ptr @global_memory, i64 %83
  store i64 %82, ptr %84, align 4
  %85 = add i64 %0, 24
  %86 = add i64 %85, 0
  %87 = getelementptr inbounds i8, ptr @global_memory, i64 %86
  %88 = load i64, ptr %87, align 4
  %89 = trunc i64 %88 to i32
  %90 = add i64 %85, 8
  %91 = getelementptr inbounds i8, ptr @global_memory, i64 %90
  %92 = load i64, ptr %91, align 4
  %93 = trunc i64 %92 to i32
  %94 = add i64 %85, 16
  %95 = getelementptr inbounds i8, ptr @global_memory, i64 %94
  %96 = load i64, ptr %95, align 4
  %97 = trunc i64 %96 to i32
  call void @simPutPixel(i32 %89, i32 %93, i32 %97)
  %98 = add i64 %0, 0
  %99 = getelementptr inbounds i8, ptr @global_memory, i64 %98
  %100 = load i64, ptr %99, align 4
  %101 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %100, ptr %101, align 4
  %102 = add i64 %0, 8
  %103 = getelementptr inbounds i8, ptr @global_memory, i64 %102
  %104 = load i64, ptr %103, align 4
  %105 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %104, ptr %105, align 4
  %106 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %106, align 4
  %107 = getelementptr inbounds i64, ptr %regs, i64 1
  %108 = load i64, ptr %107, align 4
  %109 = getelementptr inbounds i64, ptr %regs, i64 2
  %110 = load i64, ptr %109, align 4
  %111 = add i64 %108, %110
  %112 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %111, ptr %112, align 4
  %113 = add i64 %0, 16
  %114 = getelementptr inbounds i8, ptr @global_memory, i64 %113
  %115 = load i64, ptr %114, align 4
  %116 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %115, ptr %116, align 4
  %117 = getelementptr inbounds i64, ptr %regs, i64 2
  %118 = load i64, ptr %117, align 4
  %119 = add i64 %0, 40
  %120 = getelementptr inbounds i8, ptr @global_memory, i64 %119
  store i64 %118, ptr %120, align 4
  %121 = getelementptr inbounds i64, ptr %regs, i64 1
  %122 = load i64, ptr %121, align 4
  %123 = add i64 %0, 32
  %124 = getelementptr inbounds i8, ptr @global_memory, i64 %123
  store i64 %122, ptr %124, align 4
  %125 = getelementptr inbounds i64, ptr %regs, i64 0
  %126 = load i64, ptr %125, align 4
  %127 = add i64 %0, 24
  %128 = getelementptr inbounds i8, ptr @global_memory, i64 %127
  store i64 %126, ptr %128, align 4
  %129 = add i64 %0, 24
  call void @"g#123"(i64 %129)
  br label %"next#124"

"next#124":                                       ; preds = %"else#126", %fallthrough
  ret void

fallthrough:                                      ; preds = %entry
  br label %"next#124"
}

define internal void @"f#137"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 8
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 8), align 4
  %6 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %5, ptr %6, align 4
  %7 = getelementptr inbounds i64, ptr %regs, i64 0
  %8 = load i64, ptr %7, align 4
  %9 = getelementptr inbounds i64, ptr %regs, i64 1
  %10 = load i64, ptr %9, align 4
  %11 = icmp uge i64 %8, %10
  %12 = zext i1 %11 to i64
  %13 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %12, ptr %13, align 4
  %14 = getelementptr inbounds i64, ptr %regs, i64 0
  %15 = load i64, ptr %14, align 4
  %16 = icmp eq i64 %15, 0
  br i1 %16, label %"else#140", label %fallthrough

"else#140":                                       ; preds = %entry
  %17 = add i64 %0, 0
  %18 = getelementptr inbounds i8, ptr @global_memory, i64 %17
  %19 = load i64, ptr %18, align 4
  %20 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %19, ptr %20, align 4
  %21 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 0, ptr %21, align 4
  %22 = add i64 %0, 8
  %23 = getelementptr inbounds i8, ptr @global_memory, i64 %22
  %24 = load i64, ptr %23, align 4
  %25 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %24, ptr %25, align 4
  %26 = getelementptr inbounds i64, ptr %regs, i64 2
  %27 = load i64, ptr %26, align 4
  %28 = add i64 %0, 32
  %29 = getelementptr inbounds i8, ptr @global_memory, i64 %28
  store i64 %27, ptr %29, align 4
  %30 = getelementptr inbounds i64, ptr %regs, i64 1
  %31 = load i64, ptr %30, align 4
  %32 = add i64 %0, 24
  %33 = getelementptr inbounds i8, ptr @global_memory, i64 %32
  store i64 %31, ptr %33, align 4
  %34 = getelementptr inbounds i64, ptr %regs, i64 0
  %35 = load i64, ptr %34, align 4
  %36 = add i64 %0, 16
  %37 = getelementptr inbounds i8, ptr @global_memory, i64 %36
  store i64 %35, ptr %37, align 4
  %38 = add i64 %0, 16
  call void @"g#123"(i64 %38)
  %39 = add i64 %0, 0
  %40 = getelementptr inbounds i8, ptr @global_memory, i64 %39
  %41 = load i64, ptr %40, align 4
  %42 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %41, ptr %42, align 4
  %43 = add i64 %0, 8
  %44 = getelementptr inbounds i8, ptr @global_memory, i64 %43
  %45 = load i64, ptr %44, align 4
  %46 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %45, ptr %46, align 4
  %47 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %47, align 4
  %48 = getelementptr inbounds i64, ptr %regs, i64 1
  %49 = load i64, ptr %48, align 4
  %50 = getelementptr inbounds i64, ptr %regs, i64 2
  %51 = load i64, ptr %50, align 4
  %52 = add i64 %49, %51
  %53 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %52, ptr %53, align 4
  %54 = getelementptr inbounds i64, ptr %regs, i64 1
  %55 = load i64, ptr %54, align 4
  %56 = add i64 %0, 24
  %57 = getelementptr inbounds i8, ptr @global_memory, i64 %56
  store i64 %55, ptr %57, align 4
  %58 = getelementptr inbounds i64, ptr %regs, i64 0
  %59 = load i64, ptr %58, align 4
  %60 = add i64 %0, 16
  %61 = getelementptr inbounds i8, ptr @global_memory, i64 %60
  store i64 %59, ptr %61, align 4
  %62 = add i64 %0, 16
  call void @"f#137"(i64 %62)
  br label %"next#138"

"next#138":                                       ; preds = %"else#140", %fallthrough
  ret void

fallthrough:                                      ; preds = %entry
  br label %"next#138"
}

define internal void @"addObjectCircle#5"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 0
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 16, ptr %5, align 4
  %6 = getelementptr inbounds i64, ptr %regs, i64 0
  %7 = load i64, ptr %6, align 4
  %8 = getelementptr inbounds i64, ptr %regs, i64 1
  %9 = load i64, ptr %8, align 4
  %10 = ashr i64 %7, %9
  %11 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %10, ptr %11, align 4
  %12 = getelementptr inbounds i64, ptr %regs, i64 0
  %13 = load i64, ptr %12, align 4
  %14 = add i64 %0, 16
  %15 = getelementptr inbounds i8, ptr @global_memory, i64 %14
  store i64 %13, ptr %15, align 4
  %16 = add i64 %0, 0
  %17 = getelementptr inbounds i8, ptr @global_memory, i64 %16
  %18 = load i64, ptr %17, align 4
  %19 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %18, ptr %19, align 4
  %20 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 65535, ptr %20, align 4
  %21 = getelementptr inbounds i64, ptr %regs, i64 0
  %22 = load i64, ptr %21, align 4
  %23 = getelementptr inbounds i64, ptr %regs, i64 1
  %24 = load i64, ptr %23, align 4
  %25 = and i64 %22, %24
  %26 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %25, ptr %26, align 4
  %27 = getelementptr inbounds i64, ptr %regs, i64 0
  %28 = load i64, ptr %27, align 4
  %29 = add i64 %0, 24
  %30 = getelementptr inbounds i8, ptr @global_memory, i64 %29
  store i64 %28, ptr %30, align 4
  %31 = add i64 %0, 24
  %32 = getelementptr inbounds i8, ptr @global_memory, i64 %31
  %33 = load i64, ptr %32, align 4
  %34 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %33, ptr %34, align 4
  %35 = add i64 %0, 16
  %36 = getelementptr inbounds i8, ptr @global_memory, i64 %35
  %37 = load i64, ptr %36, align 4
  %38 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %37, ptr %38, align 4
  %39 = add i64 %0, 8
  %40 = getelementptr inbounds i8, ptr @global_memory, i64 %39
  %41 = load i64, ptr %40, align 4
  %42 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %41, ptr %42, align 4
  %43 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 0, ptr %43, align 4
  %44 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 24), align 4
  %45 = getelementptr inbounds i64, ptr %regs, i64 4
  store i64 %44, ptr %45, align 4
  %46 = getelementptr inbounds i64, ptr %regs, i64 4
  %47 = load i64, ptr %46, align 4
  %48 = add i64 %0, 64
  %49 = getelementptr inbounds i8, ptr @global_memory, i64 %48
  store i64 %47, ptr %49, align 4
  %50 = getelementptr inbounds i64, ptr %regs, i64 3
  %51 = load i64, ptr %50, align 4
  %52 = add i64 %0, 56
  %53 = getelementptr inbounds i8, ptr @global_memory, i64 %52
  store i64 %51, ptr %53, align 4
  %54 = getelementptr inbounds i64, ptr %regs, i64 2
  %55 = load i64, ptr %54, align 4
  %56 = add i64 %0, 48
  %57 = getelementptr inbounds i8, ptr @global_memory, i64 %56
  store i64 %55, ptr %57, align 4
  %58 = getelementptr inbounds i64, ptr %regs, i64 1
  %59 = load i64, ptr %58, align 4
  %60 = add i64 %0, 40
  %61 = getelementptr inbounds i8, ptr @global_memory, i64 %60
  store i64 %59, ptr %61, align 4
  %62 = getelementptr inbounds i64, ptr %regs, i64 0
  %63 = load i64, ptr %62, align 4
  %64 = add i64 %0, 32
  %65 = getelementptr inbounds i8, ptr @global_memory, i64 %64
  store i64 %63, ptr %65, align 4
  %66 = add i64 %0, 32
  call void @"outer#212"(i64 %66)
  ret void
}

define internal void @"inner#151"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 16
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = add i64 %0, 32
  %6 = getelementptr inbounds i8, ptr @global_memory, i64 %5
  %7 = load i64, ptr %6, align 4
  %8 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %7, ptr %8, align 4
  %9 = getelementptr inbounds i64, ptr %regs, i64 0
  %10 = load i64, ptr %9, align 4
  %11 = getelementptr inbounds i64, ptr %regs, i64 1
  %12 = load i64, ptr %11, align 4
  %13 = add i64 %10, %12
  %14 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %13, ptr %14, align 4
  %15 = load i64, ptr @global_memory, align 4
  %16 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %15, ptr %16, align 4
  %17 = getelementptr inbounds i64, ptr %regs, i64 0
  %18 = load i64, ptr %17, align 4
  %19 = getelementptr inbounds i64, ptr %regs, i64 1
  %20 = load i64, ptr %19, align 4
  %21 = mul i64 %18, %20
  %22 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %21, ptr %22, align 4
  %23 = add i64 %0, 8
  %24 = getelementptr inbounds i8, ptr @global_memory, i64 %23
  %25 = load i64, ptr %24, align 4
  %26 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %25, ptr %26, align 4
  %27 = add i64 %0, 24
  %28 = getelementptr inbounds i8, ptr @global_memory, i64 %27
  %29 = load i64, ptr %28, align 4
  %30 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %29, ptr %30, align 4
  %31 = getelementptr inbounds i64, ptr %regs, i64 1
  %32 = load i64, ptr %31, align 4
  %33 = getelementptr inbounds i64, ptr %regs, i64 2
  %34 = load i64, ptr %33, align 4
  %35 = add i64 %32, %34
  %36 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %35, ptr %36, align 4
  %37 = getelementptr inbounds i64, ptr %regs, i64 0
  %38 = load i64, ptr %37, align 4
  %39 = getelementptr inbounds i64, ptr %regs, i64 1
  %40 = load i64, ptr %39, align 4
  %41 = add i64 %38, %40
  %42 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %41, ptr %42, align 4
  %43 = getelementptr inbounds i64, ptr %regs, i64 0
  %44 = load i64, ptr %43, align 4
  %45 = add i64 %0, 40
  %46 = getelementptr inbounds i8, ptr @global_memory, i64 %45
  store i64 %44, ptr %46, align 4
  %47 = add i64 %0, 16
  %48 = getelementptr inbounds i8, ptr @global_memory, i64 %47
  %49 = load i64, ptr %48, align 4
  %50 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %49, ptr %50, align 4
  %51 = add i64 %0, 32
  %52 = getelementptr inbounds i8, ptr @global_memory, i64 %51
  %53 = load i64, ptr %52, align 4
  %54 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %53, ptr %54, align 4
  %55 = getelementptr inbounds i64, ptr %regs, i64 0
  %56 = load i64, ptr %55, align 4
  %57 = getelementptr inbounds i64, ptr %regs, i64 1
  %58 = load i64, ptr %57, align 4
  %59 = sub i64 %56, %58
  %60 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %59, ptr %60, align 4
  %61 = load i64, ptr @global_memory, align 4
  %62 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %61, ptr %62, align 4
  %63 = getelementptr inbounds i64, ptr %regs, i64 0
  %64 = load i64, ptr %63, align 4
  %65 = getelementptr inbounds i64, ptr %regs, i64 1
  %66 = load i64, ptr %65, align 4
  %67 = mul i64 %64, %66
  %68 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %67, ptr %68, align 4
  %69 = add i64 %0, 8
  %70 = getelementptr inbounds i8, ptr @global_memory, i64 %69
  %71 = load i64, ptr %70, align 4
  %72 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %71, ptr %72, align 4
  %73 = add i64 %0, 24
  %74 = getelementptr inbounds i8, ptr @global_memory, i64 %73
  %75 = load i64, ptr %74, align 4
  %76 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %75, ptr %76, align 4
  %77 = getelementptr inbounds i64, ptr %regs, i64 1
  %78 = load i64, ptr %77, align 4
  %79 = getelementptr inbounds i64, ptr %regs, i64 2
  %80 = load i64, ptr %79, align 4
  %81 = add i64 %78, %80
  %82 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %81, ptr %82, align 4
  %83 = getelementptr inbounds i64, ptr %regs, i64 0
  %84 = load i64, ptr %83, align 4
  %85 = getelementptr inbounds i64, ptr %regs, i64 1
  %86 = load i64, ptr %85, align 4
  %87 = add i64 %84, %86
  %88 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %87, ptr %88, align 4
  %89 = getelementptr inbounds i64, ptr %regs, i64 0
  %90 = load i64, ptr %89, align 4
  %91 = add i64 %0, 48
  %92 = getelementptr inbounds i8, ptr @global_memory, i64 %91
  store i64 %90, ptr %92, align 4
  %93 = add i64 %0, 16
  %94 = getelementptr inbounds i8, ptr @global_memory, i64 %93
  %95 = load i64, ptr %94, align 4
  %96 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %95, ptr %96, align 4
  %97 = add i64 %0, 32
  %98 = getelementptr inbounds i8, ptr @global_memory, i64 %97
  %99 = load i64, ptr %98, align 4
  %100 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %99, ptr %100, align 4
  %101 = getelementptr inbounds i64, ptr %regs, i64 0
  %102 = load i64, ptr %101, align 4
  %103 = getelementptr inbounds i64, ptr %regs, i64 1
  %104 = load i64, ptr %103, align 4
  %105 = add i64 %102, %104
  %106 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %105, ptr %106, align 4
  %107 = load i64, ptr @global_memory, align 4
  %108 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %107, ptr %108, align 4
  %109 = getelementptr inbounds i64, ptr %regs, i64 0
  %110 = load i64, ptr %109, align 4
  %111 = getelementptr inbounds i64, ptr %regs, i64 1
  %112 = load i64, ptr %111, align 4
  %113 = mul i64 %110, %112
  %114 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %113, ptr %114, align 4
  %115 = add i64 %0, 8
  %116 = getelementptr inbounds i8, ptr @global_memory, i64 %115
  %117 = load i64, ptr %116, align 4
  %118 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %117, ptr %118, align 4
  %119 = add i64 %0, 24
  %120 = getelementptr inbounds i8, ptr @global_memory, i64 %119
  %121 = load i64, ptr %120, align 4
  %122 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %121, ptr %122, align 4
  %123 = getelementptr inbounds i64, ptr %regs, i64 1
  %124 = load i64, ptr %123, align 4
  %125 = getelementptr inbounds i64, ptr %regs, i64 2
  %126 = load i64, ptr %125, align 4
  %127 = sub i64 %124, %126
  %128 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %127, ptr %128, align 4
  %129 = getelementptr inbounds i64, ptr %regs, i64 0
  %130 = load i64, ptr %129, align 4
  %131 = getelementptr inbounds i64, ptr %regs, i64 1
  %132 = load i64, ptr %131, align 4
  %133 = add i64 %130, %132
  %134 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %133, ptr %134, align 4
  %135 = getelementptr inbounds i64, ptr %regs, i64 0
  %136 = load i64, ptr %135, align 4
  %137 = add i64 %0, 56
  %138 = getelementptr inbounds i8, ptr @global_memory, i64 %137
  store i64 %136, ptr %138, align 4
  %139 = add i64 %0, 16
  %140 = getelementptr inbounds i8, ptr @global_memory, i64 %139
  %141 = load i64, ptr %140, align 4
  %142 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %141, ptr %142, align 4
  %143 = add i64 %0, 32
  %144 = getelementptr inbounds i8, ptr @global_memory, i64 %143
  %145 = load i64, ptr %144, align 4
  %146 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %145, ptr %146, align 4
  %147 = getelementptr inbounds i64, ptr %regs, i64 0
  %148 = load i64, ptr %147, align 4
  %149 = getelementptr inbounds i64, ptr %regs, i64 1
  %150 = load i64, ptr %149, align 4
  %151 = sub i64 %148, %150
  %152 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %151, ptr %152, align 4
  %153 = load i64, ptr @global_memory, align 4
  %154 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %153, ptr %154, align 4
  %155 = getelementptr inbounds i64, ptr %regs, i64 0
  %156 = load i64, ptr %155, align 4
  %157 = getelementptr inbounds i64, ptr %regs, i64 1
  %158 = load i64, ptr %157, align 4
  %159 = mul i64 %156, %158
  %160 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %159, ptr %160, align 4
  %161 = add i64 %0, 8
  %162 = getelementptr inbounds i8, ptr @global_memory, i64 %161
  %163 = load i64, ptr %162, align 4
  %164 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %163, ptr %164, align 4
  %165 = add i64 %0, 24
  %166 = getelementptr inbounds i8, ptr @global_memory, i64 %165
  %167 = load i64, ptr %166, align 4
  %168 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %167, ptr %168, align 4
  %169 = getelementptr inbounds i64, ptr %regs, i64 1
  %170 = load i64, ptr %169, align 4
  %171 = getelementptr inbounds i64, ptr %regs, i64 2
  %172 = load i64, ptr %171, align 4
  %173 = sub i64 %170, %172
  %174 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %173, ptr %174, align 4
  %175 = getelementptr inbounds i64, ptr %regs, i64 0
  %176 = load i64, ptr %175, align 4
  %177 = getelementptr inbounds i64, ptr %regs, i64 1
  %178 = load i64, ptr %177, align 4
  %179 = add i64 %176, %178
  %180 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %179, ptr %180, align 4
  %181 = getelementptr inbounds i64, ptr %regs, i64 0
  %182 = load i64, ptr %181, align 4
  %183 = add i64 %0, 64
  %184 = getelementptr inbounds i8, ptr @global_memory, i64 %183
  store i64 %182, ptr %184, align 4
  %185 = add i64 %0, 16
  %186 = getelementptr inbounds i8, ptr @global_memory, i64 %185
  %187 = load i64, ptr %186, align 4
  %188 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %187, ptr %188, align 4
  %189 = add i64 %0, 24
  %190 = getelementptr inbounds i8, ptr @global_memory, i64 %189
  %191 = load i64, ptr %190, align 4
  %192 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %191, ptr %192, align 4
  %193 = getelementptr inbounds i64, ptr %regs, i64 0
  %194 = load i64, ptr %193, align 4
  %195 = getelementptr inbounds i64, ptr %regs, i64 1
  %196 = load i64, ptr %195, align 4
  %197 = add i64 %194, %196
  %198 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %197, ptr %198, align 4
  %199 = load i64, ptr @global_memory, align 4
  %200 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %199, ptr %200, align 4
  %201 = getelementptr inbounds i64, ptr %regs, i64 0
  %202 = load i64, ptr %201, align 4
  %203 = getelementptr inbounds i64, ptr %regs, i64 1
  %204 = load i64, ptr %203, align 4
  %205 = mul i64 %202, %204
  %206 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %205, ptr %206, align 4
  %207 = add i64 %0, 8
  %208 = getelementptr inbounds i8, ptr @global_memory, i64 %207
  %209 = load i64, ptr %208, align 4
  %210 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %209, ptr %210, align 4
  %211 = add i64 %0, 32
  %212 = getelementptr inbounds i8, ptr @global_memory, i64 %211
  %213 = load i64, ptr %212, align 4
  %214 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %213, ptr %214, align 4
  %215 = getelementptr inbounds i64, ptr %regs, i64 1
  %216 = load i64, ptr %215, align 4
  %217 = getelementptr inbounds i64, ptr %regs, i64 2
  %218 = load i64, ptr %217, align 4
  %219 = add i64 %216, %218
  %220 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %219, ptr %220, align 4
  %221 = getelementptr inbounds i64, ptr %regs, i64 0
  %222 = load i64, ptr %221, align 4
  %223 = getelementptr inbounds i64, ptr %regs, i64 1
  %224 = load i64, ptr %223, align 4
  %225 = add i64 %222, %224
  %226 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %225, ptr %226, align 4
  %227 = getelementptr inbounds i64, ptr %regs, i64 0
  %228 = load i64, ptr %227, align 4
  %229 = add i64 %0, 72
  %230 = getelementptr inbounds i8, ptr @global_memory, i64 %229
  store i64 %228, ptr %230, align 4
  %231 = add i64 %0, 16
  %232 = getelementptr inbounds i8, ptr @global_memory, i64 %231
  %233 = load i64, ptr %232, align 4
  %234 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %233, ptr %234, align 4
  %235 = add i64 %0, 24
  %236 = getelementptr inbounds i8, ptr @global_memory, i64 %235
  %237 = load i64, ptr %236, align 4
  %238 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %237, ptr %238, align 4
  %239 = getelementptr inbounds i64, ptr %regs, i64 0
  %240 = load i64, ptr %239, align 4
  %241 = getelementptr inbounds i64, ptr %regs, i64 1
  %242 = load i64, ptr %241, align 4
  %243 = sub i64 %240, %242
  %244 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %243, ptr %244, align 4
  %245 = load i64, ptr @global_memory, align 4
  %246 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %245, ptr %246, align 4
  %247 = getelementptr inbounds i64, ptr %regs, i64 0
  %248 = load i64, ptr %247, align 4
  %249 = getelementptr inbounds i64, ptr %regs, i64 1
  %250 = load i64, ptr %249, align 4
  %251 = mul i64 %248, %250
  %252 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %251, ptr %252, align 4
  %253 = add i64 %0, 8
  %254 = getelementptr inbounds i8, ptr @global_memory, i64 %253
  %255 = load i64, ptr %254, align 4
  %256 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %255, ptr %256, align 4
  %257 = add i64 %0, 32
  %258 = getelementptr inbounds i8, ptr @global_memory, i64 %257
  %259 = load i64, ptr %258, align 4
  %260 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %259, ptr %260, align 4
  %261 = getelementptr inbounds i64, ptr %regs, i64 1
  %262 = load i64, ptr %261, align 4
  %263 = getelementptr inbounds i64, ptr %regs, i64 2
  %264 = load i64, ptr %263, align 4
  %265 = add i64 %262, %264
  %266 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %265, ptr %266, align 4
  %267 = getelementptr inbounds i64, ptr %regs, i64 0
  %268 = load i64, ptr %267, align 4
  %269 = getelementptr inbounds i64, ptr %regs, i64 1
  %270 = load i64, ptr %269, align 4
  %271 = add i64 %268, %270
  %272 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %271, ptr %272, align 4
  %273 = getelementptr inbounds i64, ptr %regs, i64 0
  %274 = load i64, ptr %273, align 4
  %275 = add i64 %0, 80
  %276 = getelementptr inbounds i8, ptr @global_memory, i64 %275
  store i64 %274, ptr %276, align 4
  %277 = add i64 %0, 16
  %278 = getelementptr inbounds i8, ptr @global_memory, i64 %277
  %279 = load i64, ptr %278, align 4
  %280 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %279, ptr %280, align 4
  %281 = add i64 %0, 24
  %282 = getelementptr inbounds i8, ptr @global_memory, i64 %281
  %283 = load i64, ptr %282, align 4
  %284 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %283, ptr %284, align 4
  %285 = getelementptr inbounds i64, ptr %regs, i64 0
  %286 = load i64, ptr %285, align 4
  %287 = getelementptr inbounds i64, ptr %regs, i64 1
  %288 = load i64, ptr %287, align 4
  %289 = add i64 %286, %288
  %290 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %289, ptr %290, align 4
  %291 = load i64, ptr @global_memory, align 4
  %292 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %291, ptr %292, align 4
  %293 = getelementptr inbounds i64, ptr %regs, i64 0
  %294 = load i64, ptr %293, align 4
  %295 = getelementptr inbounds i64, ptr %regs, i64 1
  %296 = load i64, ptr %295, align 4
  %297 = mul i64 %294, %296
  %298 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %297, ptr %298, align 4
  %299 = add i64 %0, 8
  %300 = getelementptr inbounds i8, ptr @global_memory, i64 %299
  %301 = load i64, ptr %300, align 4
  %302 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %301, ptr %302, align 4
  %303 = add i64 %0, 32
  %304 = getelementptr inbounds i8, ptr @global_memory, i64 %303
  %305 = load i64, ptr %304, align 4
  %306 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %305, ptr %306, align 4
  %307 = getelementptr inbounds i64, ptr %regs, i64 1
  %308 = load i64, ptr %307, align 4
  %309 = getelementptr inbounds i64, ptr %regs, i64 2
  %310 = load i64, ptr %309, align 4
  %311 = sub i64 %308, %310
  %312 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %311, ptr %312, align 4
  %313 = getelementptr inbounds i64, ptr %regs, i64 0
  %314 = load i64, ptr %313, align 4
  %315 = getelementptr inbounds i64, ptr %regs, i64 1
  %316 = load i64, ptr %315, align 4
  %317 = add i64 %314, %316
  %318 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %317, ptr %318, align 4
  %319 = getelementptr inbounds i64, ptr %regs, i64 0
  %320 = load i64, ptr %319, align 4
  %321 = add i64 %0, 88
  %322 = getelementptr inbounds i8, ptr @global_memory, i64 %321
  store i64 %320, ptr %322, align 4
  %323 = add i64 %0, 16
  %324 = getelementptr inbounds i8, ptr @global_memory, i64 %323
  %325 = load i64, ptr %324, align 4
  %326 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %325, ptr %326, align 4
  %327 = add i64 %0, 24
  %328 = getelementptr inbounds i8, ptr @global_memory, i64 %327
  %329 = load i64, ptr %328, align 4
  %330 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %329, ptr %330, align 4
  %331 = getelementptr inbounds i64, ptr %regs, i64 0
  %332 = load i64, ptr %331, align 4
  %333 = getelementptr inbounds i64, ptr %regs, i64 1
  %334 = load i64, ptr %333, align 4
  %335 = sub i64 %332, %334
  %336 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %335, ptr %336, align 4
  %337 = load i64, ptr @global_memory, align 4
  %338 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %337, ptr %338, align 4
  %339 = getelementptr inbounds i64, ptr %regs, i64 0
  %340 = load i64, ptr %339, align 4
  %341 = getelementptr inbounds i64, ptr %regs, i64 1
  %342 = load i64, ptr %341, align 4
  %343 = mul i64 %340, %342
  %344 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %343, ptr %344, align 4
  %345 = add i64 %0, 8
  %346 = getelementptr inbounds i8, ptr @global_memory, i64 %345
  %347 = load i64, ptr %346, align 4
  %348 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %347, ptr %348, align 4
  %349 = add i64 %0, 32
  %350 = getelementptr inbounds i8, ptr @global_memory, i64 %349
  %351 = load i64, ptr %350, align 4
  %352 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %351, ptr %352, align 4
  %353 = getelementptr inbounds i64, ptr %regs, i64 1
  %354 = load i64, ptr %353, align 4
  %355 = getelementptr inbounds i64, ptr %regs, i64 2
  %356 = load i64, ptr %355, align 4
  %357 = sub i64 %354, %356
  %358 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %357, ptr %358, align 4
  %359 = getelementptr inbounds i64, ptr %regs, i64 0
  %360 = load i64, ptr %359, align 4
  %361 = getelementptr inbounds i64, ptr %regs, i64 1
  %362 = load i64, ptr %361, align 4
  %363 = add i64 %360, %362
  %364 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %363, ptr %364, align 4
  %365 = getelementptr inbounds i64, ptr %regs, i64 0
  %366 = load i64, ptr %365, align 4
  %367 = add i64 %0, 96
  %368 = getelementptr inbounds i8, ptr @global_memory, i64 %367
  store i64 %366, ptr %368, align 4
  %369 = add i64 %0, 0
  %370 = getelementptr inbounds i8, ptr @global_memory, i64 %369
  %371 = load i64, ptr %370, align 4
  %372 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %371, ptr %372, align 4
  %373 = add i64 %0, 40
  %374 = getelementptr inbounds i8, ptr @global_memory, i64 %373
  %375 = load i64, ptr %374, align 4
  %376 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %375, ptr %376, align 4
  %377 = add i64 %0, 0
  %378 = getelementptr inbounds i8, ptr @global_memory, i64 %377
  %379 = load i64, ptr %378, align 4
  %380 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %379, ptr %380, align 4
  %381 = add i64 %0, 40
  %382 = getelementptr inbounds i8, ptr @global_memory, i64 %381
  %383 = load i64, ptr %382, align 4
  %384 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %383, ptr %384, align 4
  %385 = getelementptr inbounds i64, ptr %regs, i64 3
  %386 = load i64, ptr %385, align 4
  %387 = mul i64 %386, 8
  %388 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %387, ptr %388, align 4
  %389 = getelementptr inbounds i64, ptr %regs, i64 2
  %390 = load i64, ptr %389, align 4
  %391 = getelementptr inbounds i64, ptr %regs, i64 3
  %392 = load i64, ptr %391, align 4
  %393 = add i64 %390, %392
  %394 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %393, ptr %394, align 4
  %395 = getelementptr inbounds i64, ptr %regs, i64 2
  %396 = load i64, ptr %395, align 4
  %397 = getelementptr inbounds i8, ptr @global_memory, i64 %396
  %398 = load i64, ptr %397, align 4
  %399 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %398, ptr %399, align 4
  %400 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 16), align 4
  %401 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %400, ptr %401, align 4
  %402 = getelementptr inbounds i64, ptr %regs, i64 3
  %403 = load i64, ptr %402, align 4
  %404 = uitofp i64 %403 to double
  %405 = bitcast double %404 to i64
  %406 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %405, ptr %406, align 4
  %407 = getelementptr inbounds i64, ptr %regs, i64 2
  %408 = load i64, ptr %407, align 4
  %409 = bitcast i64 %408 to double
  %410 = getelementptr inbounds i64, ptr %regs, i64 3
  %411 = load i64, ptr %410, align 4
  %412 = bitcast i64 %411 to double
  %413 = fadd double %409, %412
  %414 = bitcast double %413 to i64
  %415 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %414, ptr %415, align 4
  %416 = getelementptr inbounds i64, ptr %regs, i64 1
  %417 = load i64, ptr %416, align 4
  %418 = mul i64 %417, 8
  %419 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %418, ptr %419, align 4
  %420 = getelementptr inbounds i64, ptr %regs, i64 0
  %421 = load i64, ptr %420, align 4
  %422 = getelementptr inbounds i64, ptr %regs, i64 1
  %423 = load i64, ptr %422, align 4
  %424 = add i64 %421, %423
  %425 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %424, ptr %425, align 4
  %426 = getelementptr inbounds i64, ptr %regs, i64 1
  %427 = load i64, ptr %426, align 4
  %428 = getelementptr inbounds i64, ptr %regs, i64 2
  %429 = load i64, ptr %428, align 4
  %430 = getelementptr inbounds i8, ptr @global_memory, i64 %427
  store i64 %429, ptr %430, align 4
  %431 = add i64 %0, 0
  %432 = getelementptr inbounds i8, ptr @global_memory, i64 %431
  %433 = load i64, ptr %432, align 4
  %434 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %433, ptr %434, align 4
  %435 = add i64 %0, 48
  %436 = getelementptr inbounds i8, ptr @global_memory, i64 %435
  %437 = load i64, ptr %436, align 4
  %438 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %437, ptr %438, align 4
  %439 = add i64 %0, 0
  %440 = getelementptr inbounds i8, ptr @global_memory, i64 %439
  %441 = load i64, ptr %440, align 4
  %442 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %441, ptr %442, align 4
  %443 = add i64 %0, 48
  %444 = getelementptr inbounds i8, ptr @global_memory, i64 %443
  %445 = load i64, ptr %444, align 4
  %446 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %445, ptr %446, align 4
  %447 = getelementptr inbounds i64, ptr %regs, i64 3
  %448 = load i64, ptr %447, align 4
  %449 = mul i64 %448, 8
  %450 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %449, ptr %450, align 4
  %451 = getelementptr inbounds i64, ptr %regs, i64 2
  %452 = load i64, ptr %451, align 4
  %453 = getelementptr inbounds i64, ptr %regs, i64 3
  %454 = load i64, ptr %453, align 4
  %455 = add i64 %452, %454
  %456 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %455, ptr %456, align 4
  %457 = getelementptr inbounds i64, ptr %regs, i64 2
  %458 = load i64, ptr %457, align 4
  %459 = getelementptr inbounds i8, ptr @global_memory, i64 %458
  %460 = load i64, ptr %459, align 4
  %461 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %460, ptr %461, align 4
  %462 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 16), align 4
  %463 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %462, ptr %463, align 4
  %464 = getelementptr inbounds i64, ptr %regs, i64 3
  %465 = load i64, ptr %464, align 4
  %466 = uitofp i64 %465 to double
  %467 = bitcast double %466 to i64
  %468 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %467, ptr %468, align 4
  %469 = getelementptr inbounds i64, ptr %regs, i64 2
  %470 = load i64, ptr %469, align 4
  %471 = bitcast i64 %470 to double
  %472 = getelementptr inbounds i64, ptr %regs, i64 3
  %473 = load i64, ptr %472, align 4
  %474 = bitcast i64 %473 to double
  %475 = fadd double %471, %474
  %476 = bitcast double %475 to i64
  %477 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %476, ptr %477, align 4
  %478 = getelementptr inbounds i64, ptr %regs, i64 1
  %479 = load i64, ptr %478, align 4
  %480 = mul i64 %479, 8
  %481 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %480, ptr %481, align 4
  %482 = getelementptr inbounds i64, ptr %regs, i64 0
  %483 = load i64, ptr %482, align 4
  %484 = getelementptr inbounds i64, ptr %regs, i64 1
  %485 = load i64, ptr %484, align 4
  %486 = add i64 %483, %485
  %487 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %486, ptr %487, align 4
  %488 = getelementptr inbounds i64, ptr %regs, i64 1
  %489 = load i64, ptr %488, align 4
  %490 = getelementptr inbounds i64, ptr %regs, i64 2
  %491 = load i64, ptr %490, align 4
  %492 = getelementptr inbounds i8, ptr @global_memory, i64 %489
  store i64 %491, ptr %492, align 4
  %493 = add i64 %0, 0
  %494 = getelementptr inbounds i8, ptr @global_memory, i64 %493
  %495 = load i64, ptr %494, align 4
  %496 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %495, ptr %496, align 4
  %497 = add i64 %0, 56
  %498 = getelementptr inbounds i8, ptr @global_memory, i64 %497
  %499 = load i64, ptr %498, align 4
  %500 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %499, ptr %500, align 4
  %501 = add i64 %0, 0
  %502 = getelementptr inbounds i8, ptr @global_memory, i64 %501
  %503 = load i64, ptr %502, align 4
  %504 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %503, ptr %504, align 4
  %505 = add i64 %0, 56
  %506 = getelementptr inbounds i8, ptr @global_memory, i64 %505
  %507 = load i64, ptr %506, align 4
  %508 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %507, ptr %508, align 4
  %509 = getelementptr inbounds i64, ptr %regs, i64 3
  %510 = load i64, ptr %509, align 4
  %511 = mul i64 %510, 8
  %512 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %511, ptr %512, align 4
  %513 = getelementptr inbounds i64, ptr %regs, i64 2
  %514 = load i64, ptr %513, align 4
  %515 = getelementptr inbounds i64, ptr %regs, i64 3
  %516 = load i64, ptr %515, align 4
  %517 = add i64 %514, %516
  %518 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %517, ptr %518, align 4
  %519 = getelementptr inbounds i64, ptr %regs, i64 2
  %520 = load i64, ptr %519, align 4
  %521 = getelementptr inbounds i8, ptr @global_memory, i64 %520
  %522 = load i64, ptr %521, align 4
  %523 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %522, ptr %523, align 4
  %524 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 16), align 4
  %525 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %524, ptr %525, align 4
  %526 = getelementptr inbounds i64, ptr %regs, i64 3
  %527 = load i64, ptr %526, align 4
  %528 = uitofp i64 %527 to double
  %529 = bitcast double %528 to i64
  %530 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %529, ptr %530, align 4
  %531 = getelementptr inbounds i64, ptr %regs, i64 2
  %532 = load i64, ptr %531, align 4
  %533 = bitcast i64 %532 to double
  %534 = getelementptr inbounds i64, ptr %regs, i64 3
  %535 = load i64, ptr %534, align 4
  %536 = bitcast i64 %535 to double
  %537 = fadd double %533, %536
  %538 = bitcast double %537 to i64
  %539 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %538, ptr %539, align 4
  %540 = getelementptr inbounds i64, ptr %regs, i64 1
  %541 = load i64, ptr %540, align 4
  %542 = mul i64 %541, 8
  %543 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %542, ptr %543, align 4
  %544 = getelementptr inbounds i64, ptr %regs, i64 0
  %545 = load i64, ptr %544, align 4
  %546 = getelementptr inbounds i64, ptr %regs, i64 1
  %547 = load i64, ptr %546, align 4
  %548 = add i64 %545, %547
  %549 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %548, ptr %549, align 4
  %550 = getelementptr inbounds i64, ptr %regs, i64 1
  %551 = load i64, ptr %550, align 4
  %552 = getelementptr inbounds i64, ptr %regs, i64 2
  %553 = load i64, ptr %552, align 4
  %554 = getelementptr inbounds i8, ptr @global_memory, i64 %551
  store i64 %553, ptr %554, align 4
  %555 = add i64 %0, 0
  %556 = getelementptr inbounds i8, ptr @global_memory, i64 %555
  %557 = load i64, ptr %556, align 4
  %558 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %557, ptr %558, align 4
  %559 = add i64 %0, 64
  %560 = getelementptr inbounds i8, ptr @global_memory, i64 %559
  %561 = load i64, ptr %560, align 4
  %562 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %561, ptr %562, align 4
  %563 = add i64 %0, 0
  %564 = getelementptr inbounds i8, ptr @global_memory, i64 %563
  %565 = load i64, ptr %564, align 4
  %566 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %565, ptr %566, align 4
  %567 = add i64 %0, 64
  %568 = getelementptr inbounds i8, ptr @global_memory, i64 %567
  %569 = load i64, ptr %568, align 4
  %570 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %569, ptr %570, align 4
  %571 = getelementptr inbounds i64, ptr %regs, i64 3
  %572 = load i64, ptr %571, align 4
  %573 = mul i64 %572, 8
  %574 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %573, ptr %574, align 4
  %575 = getelementptr inbounds i64, ptr %regs, i64 2
  %576 = load i64, ptr %575, align 4
  %577 = getelementptr inbounds i64, ptr %regs, i64 3
  %578 = load i64, ptr %577, align 4
  %579 = add i64 %576, %578
  %580 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %579, ptr %580, align 4
  %581 = getelementptr inbounds i64, ptr %regs, i64 2
  %582 = load i64, ptr %581, align 4
  %583 = getelementptr inbounds i8, ptr @global_memory, i64 %582
  %584 = load i64, ptr %583, align 4
  %585 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %584, ptr %585, align 4
  %586 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 16), align 4
  %587 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %586, ptr %587, align 4
  %588 = getelementptr inbounds i64, ptr %regs, i64 3
  %589 = load i64, ptr %588, align 4
  %590 = uitofp i64 %589 to double
  %591 = bitcast double %590 to i64
  %592 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %591, ptr %592, align 4
  %593 = getelementptr inbounds i64, ptr %regs, i64 2
  %594 = load i64, ptr %593, align 4
  %595 = bitcast i64 %594 to double
  %596 = getelementptr inbounds i64, ptr %regs, i64 3
  %597 = load i64, ptr %596, align 4
  %598 = bitcast i64 %597 to double
  %599 = fadd double %595, %598
  %600 = bitcast double %599 to i64
  %601 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %600, ptr %601, align 4
  %602 = getelementptr inbounds i64, ptr %regs, i64 1
  %603 = load i64, ptr %602, align 4
  %604 = mul i64 %603, 8
  %605 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %604, ptr %605, align 4
  %606 = getelementptr inbounds i64, ptr %regs, i64 0
  %607 = load i64, ptr %606, align 4
  %608 = getelementptr inbounds i64, ptr %regs, i64 1
  %609 = load i64, ptr %608, align 4
  %610 = add i64 %607, %609
  %611 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %610, ptr %611, align 4
  %612 = getelementptr inbounds i64, ptr %regs, i64 1
  %613 = load i64, ptr %612, align 4
  %614 = getelementptr inbounds i64, ptr %regs, i64 2
  %615 = load i64, ptr %614, align 4
  %616 = getelementptr inbounds i8, ptr @global_memory, i64 %613
  store i64 %615, ptr %616, align 4
  %617 = add i64 %0, 0
  %618 = getelementptr inbounds i8, ptr @global_memory, i64 %617
  %619 = load i64, ptr %618, align 4
  %620 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %619, ptr %620, align 4
  %621 = add i64 %0, 72
  %622 = getelementptr inbounds i8, ptr @global_memory, i64 %621
  %623 = load i64, ptr %622, align 4
  %624 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %623, ptr %624, align 4
  %625 = add i64 %0, 0
  %626 = getelementptr inbounds i8, ptr @global_memory, i64 %625
  %627 = load i64, ptr %626, align 4
  %628 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %627, ptr %628, align 4
  %629 = add i64 %0, 72
  %630 = getelementptr inbounds i8, ptr @global_memory, i64 %629
  %631 = load i64, ptr %630, align 4
  %632 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %631, ptr %632, align 4
  %633 = getelementptr inbounds i64, ptr %regs, i64 3
  %634 = load i64, ptr %633, align 4
  %635 = mul i64 %634, 8
  %636 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %635, ptr %636, align 4
  %637 = getelementptr inbounds i64, ptr %regs, i64 2
  %638 = load i64, ptr %637, align 4
  %639 = getelementptr inbounds i64, ptr %regs, i64 3
  %640 = load i64, ptr %639, align 4
  %641 = add i64 %638, %640
  %642 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %641, ptr %642, align 4
  %643 = getelementptr inbounds i64, ptr %regs, i64 2
  %644 = load i64, ptr %643, align 4
  %645 = getelementptr inbounds i8, ptr @global_memory, i64 %644
  %646 = load i64, ptr %645, align 4
  %647 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %646, ptr %647, align 4
  %648 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 16), align 4
  %649 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %648, ptr %649, align 4
  %650 = getelementptr inbounds i64, ptr %regs, i64 3
  %651 = load i64, ptr %650, align 4
  %652 = uitofp i64 %651 to double
  %653 = bitcast double %652 to i64
  %654 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %653, ptr %654, align 4
  %655 = getelementptr inbounds i64, ptr %regs, i64 2
  %656 = load i64, ptr %655, align 4
  %657 = bitcast i64 %656 to double
  %658 = getelementptr inbounds i64, ptr %regs, i64 3
  %659 = load i64, ptr %658, align 4
  %660 = bitcast i64 %659 to double
  %661 = fadd double %657, %660
  %662 = bitcast double %661 to i64
  %663 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %662, ptr %663, align 4
  %664 = getelementptr inbounds i64, ptr %regs, i64 1
  %665 = load i64, ptr %664, align 4
  %666 = mul i64 %665, 8
  %667 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %666, ptr %667, align 4
  %668 = getelementptr inbounds i64, ptr %regs, i64 0
  %669 = load i64, ptr %668, align 4
  %670 = getelementptr inbounds i64, ptr %regs, i64 1
  %671 = load i64, ptr %670, align 4
  %672 = add i64 %669, %671
  %673 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %672, ptr %673, align 4
  %674 = getelementptr inbounds i64, ptr %regs, i64 1
  %675 = load i64, ptr %674, align 4
  %676 = getelementptr inbounds i64, ptr %regs, i64 2
  %677 = load i64, ptr %676, align 4
  %678 = getelementptr inbounds i8, ptr @global_memory, i64 %675
  store i64 %677, ptr %678, align 4
  %679 = add i64 %0, 0
  %680 = getelementptr inbounds i8, ptr @global_memory, i64 %679
  %681 = load i64, ptr %680, align 4
  %682 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %681, ptr %682, align 4
  %683 = add i64 %0, 80
  %684 = getelementptr inbounds i8, ptr @global_memory, i64 %683
  %685 = load i64, ptr %684, align 4
  %686 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %685, ptr %686, align 4
  %687 = add i64 %0, 0
  %688 = getelementptr inbounds i8, ptr @global_memory, i64 %687
  %689 = load i64, ptr %688, align 4
  %690 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %689, ptr %690, align 4
  %691 = add i64 %0, 80
  %692 = getelementptr inbounds i8, ptr @global_memory, i64 %691
  %693 = load i64, ptr %692, align 4
  %694 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %693, ptr %694, align 4
  %695 = getelementptr inbounds i64, ptr %regs, i64 3
  %696 = load i64, ptr %695, align 4
  %697 = mul i64 %696, 8
  %698 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %697, ptr %698, align 4
  %699 = getelementptr inbounds i64, ptr %regs, i64 2
  %700 = load i64, ptr %699, align 4
  %701 = getelementptr inbounds i64, ptr %regs, i64 3
  %702 = load i64, ptr %701, align 4
  %703 = add i64 %700, %702
  %704 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %703, ptr %704, align 4
  %705 = getelementptr inbounds i64, ptr %regs, i64 2
  %706 = load i64, ptr %705, align 4
  %707 = getelementptr inbounds i8, ptr @global_memory, i64 %706
  %708 = load i64, ptr %707, align 4
  %709 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %708, ptr %709, align 4
  %710 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 16), align 4
  %711 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %710, ptr %711, align 4
  %712 = getelementptr inbounds i64, ptr %regs, i64 3
  %713 = load i64, ptr %712, align 4
  %714 = uitofp i64 %713 to double
  %715 = bitcast double %714 to i64
  %716 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %715, ptr %716, align 4
  %717 = getelementptr inbounds i64, ptr %regs, i64 2
  %718 = load i64, ptr %717, align 4
  %719 = bitcast i64 %718 to double
  %720 = getelementptr inbounds i64, ptr %regs, i64 3
  %721 = load i64, ptr %720, align 4
  %722 = bitcast i64 %721 to double
  %723 = fadd double %719, %722
  %724 = bitcast double %723 to i64
  %725 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %724, ptr %725, align 4
  %726 = getelementptr inbounds i64, ptr %regs, i64 1
  %727 = load i64, ptr %726, align 4
  %728 = mul i64 %727, 8
  %729 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %728, ptr %729, align 4
  %730 = getelementptr inbounds i64, ptr %regs, i64 0
  %731 = load i64, ptr %730, align 4
  %732 = getelementptr inbounds i64, ptr %regs, i64 1
  %733 = load i64, ptr %732, align 4
  %734 = add i64 %731, %733
  %735 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %734, ptr %735, align 4
  %736 = getelementptr inbounds i64, ptr %regs, i64 1
  %737 = load i64, ptr %736, align 4
  %738 = getelementptr inbounds i64, ptr %regs, i64 2
  %739 = load i64, ptr %738, align 4
  %740 = getelementptr inbounds i8, ptr @global_memory, i64 %737
  store i64 %739, ptr %740, align 4
  %741 = add i64 %0, 0
  %742 = getelementptr inbounds i8, ptr @global_memory, i64 %741
  %743 = load i64, ptr %742, align 4
  %744 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %743, ptr %744, align 4
  %745 = add i64 %0, 88
  %746 = getelementptr inbounds i8, ptr @global_memory, i64 %745
  %747 = load i64, ptr %746, align 4
  %748 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %747, ptr %748, align 4
  %749 = add i64 %0, 0
  %750 = getelementptr inbounds i8, ptr @global_memory, i64 %749
  %751 = load i64, ptr %750, align 4
  %752 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %751, ptr %752, align 4
  %753 = add i64 %0, 88
  %754 = getelementptr inbounds i8, ptr @global_memory, i64 %753
  %755 = load i64, ptr %754, align 4
  %756 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %755, ptr %756, align 4
  %757 = getelementptr inbounds i64, ptr %regs, i64 3
  %758 = load i64, ptr %757, align 4
  %759 = mul i64 %758, 8
  %760 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %759, ptr %760, align 4
  %761 = getelementptr inbounds i64, ptr %regs, i64 2
  %762 = load i64, ptr %761, align 4
  %763 = getelementptr inbounds i64, ptr %regs, i64 3
  %764 = load i64, ptr %763, align 4
  %765 = add i64 %762, %764
  %766 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %765, ptr %766, align 4
  %767 = getelementptr inbounds i64, ptr %regs, i64 2
  %768 = load i64, ptr %767, align 4
  %769 = getelementptr inbounds i8, ptr @global_memory, i64 %768
  %770 = load i64, ptr %769, align 4
  %771 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %770, ptr %771, align 4
  %772 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 16), align 4
  %773 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %772, ptr %773, align 4
  %774 = getelementptr inbounds i64, ptr %regs, i64 3
  %775 = load i64, ptr %774, align 4
  %776 = uitofp i64 %775 to double
  %777 = bitcast double %776 to i64
  %778 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %777, ptr %778, align 4
  %779 = getelementptr inbounds i64, ptr %regs, i64 2
  %780 = load i64, ptr %779, align 4
  %781 = bitcast i64 %780 to double
  %782 = getelementptr inbounds i64, ptr %regs, i64 3
  %783 = load i64, ptr %782, align 4
  %784 = bitcast i64 %783 to double
  %785 = fadd double %781, %784
  %786 = bitcast double %785 to i64
  %787 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %786, ptr %787, align 4
  %788 = getelementptr inbounds i64, ptr %regs, i64 1
  %789 = load i64, ptr %788, align 4
  %790 = mul i64 %789, 8
  %791 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %790, ptr %791, align 4
  %792 = getelementptr inbounds i64, ptr %regs, i64 0
  %793 = load i64, ptr %792, align 4
  %794 = getelementptr inbounds i64, ptr %regs, i64 1
  %795 = load i64, ptr %794, align 4
  %796 = add i64 %793, %795
  %797 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %796, ptr %797, align 4
  %798 = getelementptr inbounds i64, ptr %regs, i64 1
  %799 = load i64, ptr %798, align 4
  %800 = getelementptr inbounds i64, ptr %regs, i64 2
  %801 = load i64, ptr %800, align 4
  %802 = getelementptr inbounds i8, ptr @global_memory, i64 %799
  store i64 %801, ptr %802, align 4
  %803 = add i64 %0, 0
  %804 = getelementptr inbounds i8, ptr @global_memory, i64 %803
  %805 = load i64, ptr %804, align 4
  %806 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %805, ptr %806, align 4
  %807 = add i64 %0, 96
  %808 = getelementptr inbounds i8, ptr @global_memory, i64 %807
  %809 = load i64, ptr %808, align 4
  %810 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %809, ptr %810, align 4
  %811 = add i64 %0, 0
  %812 = getelementptr inbounds i8, ptr @global_memory, i64 %811
  %813 = load i64, ptr %812, align 4
  %814 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %813, ptr %814, align 4
  %815 = add i64 %0, 96
  %816 = getelementptr inbounds i8, ptr @global_memory, i64 %815
  %817 = load i64, ptr %816, align 4
  %818 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %817, ptr %818, align 4
  %819 = getelementptr inbounds i64, ptr %regs, i64 3
  %820 = load i64, ptr %819, align 4
  %821 = mul i64 %820, 8
  %822 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %821, ptr %822, align 4
  %823 = getelementptr inbounds i64, ptr %regs, i64 2
  %824 = load i64, ptr %823, align 4
  %825 = getelementptr inbounds i64, ptr %regs, i64 3
  %826 = load i64, ptr %825, align 4
  %827 = add i64 %824, %826
  %828 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %827, ptr %828, align 4
  %829 = getelementptr inbounds i64, ptr %regs, i64 2
  %830 = load i64, ptr %829, align 4
  %831 = getelementptr inbounds i8, ptr @global_memory, i64 %830
  %832 = load i64, ptr %831, align 4
  %833 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %832, ptr %833, align 4
  %834 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 16), align 4
  %835 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %834, ptr %835, align 4
  %836 = getelementptr inbounds i64, ptr %regs, i64 3
  %837 = load i64, ptr %836, align 4
  %838 = uitofp i64 %837 to double
  %839 = bitcast double %838 to i64
  %840 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %839, ptr %840, align 4
  %841 = getelementptr inbounds i64, ptr %regs, i64 2
  %842 = load i64, ptr %841, align 4
  %843 = bitcast i64 %842 to double
  %844 = getelementptr inbounds i64, ptr %regs, i64 3
  %845 = load i64, ptr %844, align 4
  %846 = bitcast i64 %845 to double
  %847 = fadd double %843, %846
  %848 = bitcast double %847 to i64
  %849 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %848, ptr %849, align 4
  %850 = getelementptr inbounds i64, ptr %regs, i64 1
  %851 = load i64, ptr %850, align 4
  %852 = mul i64 %851, 8
  %853 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %852, ptr %853, align 4
  %854 = getelementptr inbounds i64, ptr %regs, i64 0
  %855 = load i64, ptr %854, align 4
  %856 = getelementptr inbounds i64, ptr %regs, i64 1
  %857 = load i64, ptr %856, align 4
  %858 = add i64 %855, %857
  %859 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %858, ptr %859, align 4
  %860 = getelementptr inbounds i64, ptr %regs, i64 1
  %861 = load i64, ptr %860, align 4
  %862 = getelementptr inbounds i64, ptr %regs, i64 2
  %863 = load i64, ptr %862, align 4
  %864 = getelementptr inbounds i8, ptr @global_memory, i64 %861
  store i64 %863, ptr %864, align 4
  %865 = add i64 %0, 32
  %866 = getelementptr inbounds i8, ptr @global_memory, i64 %865
  %867 = load i64, ptr %866, align 4
  %868 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %867, ptr %868, align 4
  %869 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 0, ptr %869, align 4
  %870 = getelementptr inbounds i64, ptr %regs, i64 0
  %871 = load i64, ptr %870, align 4
  %872 = getelementptr inbounds i64, ptr %regs, i64 1
  %873 = load i64, ptr %872, align 4
  %874 = icmp eq i64 %871, %873
  %875 = zext i1 %874 to i64
  %876 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %875, ptr %876, align 4
  %877 = getelementptr inbounds i64, ptr %regs, i64 0
  %878 = load i64, ptr %877, align 4
  %879 = icmp eq i64 %878, 0
  br i1 %879, label %"else#202", label %fallthrough

"else#202":                                       ; preds = %entry
  %880 = add i64 %0, 24
  %881 = getelementptr inbounds i8, ptr @global_memory, i64 %880
  %882 = load i64, ptr %881, align 4
  %883 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %882, ptr %883, align 4
  %884 = add i64 %0, 24
  %885 = getelementptr inbounds i8, ptr @global_memory, i64 %884
  %886 = load i64, ptr %885, align 4
  %887 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %886, ptr %887, align 4
  %888 = getelementptr inbounds i64, ptr %regs, i64 0
  %889 = load i64, ptr %888, align 4
  %890 = getelementptr inbounds i64, ptr %regs, i64 1
  %891 = load i64, ptr %890, align 4
  %892 = mul i64 %889, %891
  %893 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %892, ptr %893, align 4
  %894 = add i64 %0, 32
  %895 = getelementptr inbounds i8, ptr @global_memory, i64 %894
  %896 = load i64, ptr %895, align 4
  %897 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %896, ptr %897, align 4
  %898 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 1, ptr %898, align 4
  %899 = getelementptr inbounds i64, ptr %regs, i64 1
  %900 = load i64, ptr %899, align 4
  %901 = getelementptr inbounds i64, ptr %regs, i64 2
  %902 = load i64, ptr %901, align 4
  %903 = sub i64 %900, %902
  %904 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %903, ptr %904, align 4
  %905 = add i64 %0, 32
  %906 = getelementptr inbounds i8, ptr @global_memory, i64 %905
  %907 = load i64, ptr %906, align 4
  %908 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %907, ptr %908, align 4
  %909 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 1, ptr %909, align 4
  %910 = getelementptr inbounds i64, ptr %regs, i64 2
  %911 = load i64, ptr %910, align 4
  %912 = getelementptr inbounds i64, ptr %regs, i64 3
  %913 = load i64, ptr %912, align 4
  %914 = sub i64 %911, %913
  %915 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %914, ptr %915, align 4
  %916 = getelementptr inbounds i64, ptr %regs, i64 1
  %917 = load i64, ptr %916, align 4
  %918 = getelementptr inbounds i64, ptr %regs, i64 2
  %919 = load i64, ptr %918, align 4
  %920 = mul i64 %917, %919
  %921 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %920, ptr %921, align 4
  %922 = getelementptr inbounds i64, ptr %regs, i64 0
  %923 = load i64, ptr %922, align 4
  %924 = getelementptr inbounds i64, ptr %regs, i64 1
  %925 = load i64, ptr %924, align 4
  %926 = add i64 %923, %925
  %927 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %926, ptr %927, align 4
  %928 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 24), align 4
  %929 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %928, ptr %929, align 4
  %930 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 24), align 4
  %931 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %930, ptr %931, align 4
  %932 = getelementptr inbounds i64, ptr %regs, i64 1
  %933 = load i64, ptr %932, align 4
  %934 = getelementptr inbounds i64, ptr %regs, i64 2
  %935 = load i64, ptr %934, align 4
  %936 = mul i64 %933, %935
  %937 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %936, ptr %937, align 4
  %938 = getelementptr inbounds i64, ptr %regs, i64 0
  %939 = load i64, ptr %938, align 4
  %940 = getelementptr inbounds i64, ptr %regs, i64 1
  %941 = load i64, ptr %940, align 4
  %942 = icmp ult i64 %939, %941
  %943 = zext i1 %942 to i64
  %944 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %943, ptr %944, align 4
  %945 = getelementptr inbounds i64, ptr %regs, i64 0
  %946 = load i64, ptr %945, align 4
  %947 = icmp eq i64 %946, 0
  br i1 %947, label %"else#207", label %fallthrough1

"else#207":                                       ; preds = %"else#202"
  %948 = add i64 %0, 0
  %949 = getelementptr inbounds i8, ptr @global_memory, i64 %948
  %950 = load i64, ptr %949, align 4
  %951 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %950, ptr %951, align 4
  %952 = add i64 %0, 8
  %953 = getelementptr inbounds i8, ptr @global_memory, i64 %952
  %954 = load i64, ptr %953, align 4
  %955 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %954, ptr %955, align 4
  %956 = add i64 %0, 16
  %957 = getelementptr inbounds i8, ptr @global_memory, i64 %956
  %958 = load i64, ptr %957, align 4
  %959 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %958, ptr %959, align 4
  %960 = add i64 %0, 24
  %961 = getelementptr inbounds i8, ptr @global_memory, i64 %960
  %962 = load i64, ptr %961, align 4
  %963 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %962, ptr %963, align 4
  %964 = add i64 %0, 32
  %965 = getelementptr inbounds i8, ptr @global_memory, i64 %964
  %966 = load i64, ptr %965, align 4
  %967 = getelementptr inbounds i64, ptr %regs, i64 4
  store i64 %966, ptr %967, align 4
  %968 = getelementptr inbounds i64, ptr %regs, i64 5
  store i64 1, ptr %968, align 4
  %969 = getelementptr inbounds i64, ptr %regs, i64 4
  %970 = load i64, ptr %969, align 4
  %971 = getelementptr inbounds i64, ptr %regs, i64 5
  %972 = load i64, ptr %971, align 4
  %973 = sub i64 %970, %972
  %974 = getelementptr inbounds i64, ptr %regs, i64 4
  store i64 %973, ptr %974, align 4
  %975 = getelementptr inbounds i64, ptr %regs, i64 4
  %976 = load i64, ptr %975, align 4
  %977 = add i64 %0, 136
  %978 = getelementptr inbounds i8, ptr @global_memory, i64 %977
  store i64 %976, ptr %978, align 4
  %979 = getelementptr inbounds i64, ptr %regs, i64 3
  %980 = load i64, ptr %979, align 4
  %981 = add i64 %0, 128
  %982 = getelementptr inbounds i8, ptr @global_memory, i64 %981
  store i64 %980, ptr %982, align 4
  %983 = getelementptr inbounds i64, ptr %regs, i64 2
  %984 = load i64, ptr %983, align 4
  %985 = add i64 %0, 120
  %986 = getelementptr inbounds i8, ptr @global_memory, i64 %985
  store i64 %984, ptr %986, align 4
  %987 = getelementptr inbounds i64, ptr %regs, i64 1
  %988 = load i64, ptr %987, align 4
  %989 = add i64 %0, 112
  %990 = getelementptr inbounds i8, ptr @global_memory, i64 %989
  store i64 %988, ptr %990, align 4
  %991 = getelementptr inbounds i64, ptr %regs, i64 0
  %992 = load i64, ptr %991, align 4
  %993 = add i64 %0, 104
  %994 = getelementptr inbounds i8, ptr @global_memory, i64 %993
  store i64 %992, ptr %994, align 4
  %995 = add i64 %0, 104
  call void @"inner#151"(i64 %995)
  %996 = load i64, ptr @ret_reg, align 4
  %997 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %996, ptr %997, align 4
  br label %"next#152"

"next#152":                                       ; preds = %"else#207", %fallthrough1, %fallthrough
  %998 = getelementptr inbounds i64, ptr %regs, i64 0
  %999 = load i64, ptr %998, align 4
  store i64 %999, ptr @ret_reg, align 4
  ret void

fallthrough:                                      ; preds = %entry
  %1000 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 0, ptr %1000, align 4
  br label %"next#152"

fallthrough1:                                     ; preds = %"else#202"
  %1001 = add i64 %0, 32
  %1002 = getelementptr inbounds i8, ptr @global_memory, i64 %1001
  %1003 = load i64, ptr %1002, align 4
  %1004 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %1003, ptr %1004, align 4
  br label %"next#152"
}

define internal void @"outer#212"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 24
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = add i64 %0, 32
  %6 = getelementptr inbounds i8, ptr @global_memory, i64 %5
  %7 = load i64, ptr %6, align 4
  %8 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %7, ptr %8, align 4
  %9 = getelementptr inbounds i64, ptr %regs, i64 0
  %10 = load i64, ptr %9, align 4
  %11 = getelementptr inbounds i64, ptr %regs, i64 1
  %12 = load i64, ptr %11, align 4
  %13 = icmp uge i64 %10, %12
  %14 = zext i1 %13 to i64
  %15 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %14, ptr %15, align 4
  %16 = getelementptr inbounds i64, ptr %regs, i64 0
  %17 = load i64, ptr %16, align 4
  %18 = icmp eq i64 %17, 0
  br i1 %18, label %"else#215", label %fallthrough

"else#215":                                       ; preds = %entry
  %19 = add i64 %0, 16
  %20 = getelementptr inbounds i8, ptr @global_memory, i64 %19
  %21 = load i64, ptr %20, align 4
  %22 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %21, ptr %22, align 4
  %23 = add i64 %0, 8
  %24 = getelementptr inbounds i8, ptr @global_memory, i64 %23
  %25 = load i64, ptr %24, align 4
  %26 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %25, ptr %26, align 4
  %27 = add i64 %0, 0
  %28 = getelementptr inbounds i8, ptr @global_memory, i64 %27
  %29 = load i64, ptr %28, align 4
  %30 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %29, ptr %30, align 4
  %31 = add i64 %0, 24
  %32 = getelementptr inbounds i8, ptr @global_memory, i64 %31
  %33 = load i64, ptr %32, align 4
  %34 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %33, ptr %34, align 4
  %35 = add i64 %0, 32
  %36 = getelementptr inbounds i8, ptr @global_memory, i64 %35
  %37 = load i64, ptr %36, align 4
  %38 = getelementptr inbounds i64, ptr %regs, i64 4
  store i64 %37, ptr %38, align 4
  %39 = getelementptr inbounds i64, ptr %regs, i64 4
  %40 = load i64, ptr %39, align 4
  %41 = add i64 %0, 80
  %42 = getelementptr inbounds i8, ptr @global_memory, i64 %41
  store i64 %40, ptr %42, align 4
  %43 = getelementptr inbounds i64, ptr %regs, i64 3
  %44 = load i64, ptr %43, align 4
  %45 = add i64 %0, 72
  %46 = getelementptr inbounds i8, ptr @global_memory, i64 %45
  store i64 %44, ptr %46, align 4
  %47 = getelementptr inbounds i64, ptr %regs, i64 2
  %48 = load i64, ptr %47, align 4
  %49 = add i64 %0, 64
  %50 = getelementptr inbounds i8, ptr @global_memory, i64 %49
  store i64 %48, ptr %50, align 4
  %51 = getelementptr inbounds i64, ptr %regs, i64 1
  %52 = load i64, ptr %51, align 4
  %53 = add i64 %0, 56
  %54 = getelementptr inbounds i8, ptr @global_memory, i64 %53
  store i64 %52, ptr %54, align 4
  %55 = getelementptr inbounds i64, ptr %regs, i64 0
  %56 = load i64, ptr %55, align 4
  %57 = add i64 %0, 48
  %58 = getelementptr inbounds i8, ptr @global_memory, i64 %57
  store i64 %56, ptr %58, align 4
  %59 = add i64 %0, 48
  call void @"inner#151"(i64 %59)
  %60 = load i64, ptr @ret_reg, align 4
  %61 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %60, ptr %61, align 4
  %62 = getelementptr inbounds i64, ptr %regs, i64 0
  %63 = load i64, ptr %62, align 4
  %64 = add i64 %0, 40
  %65 = getelementptr inbounds i8, ptr @global_memory, i64 %64
  store i64 %63, ptr %65, align 4
  %66 = add i64 %0, 0
  %67 = getelementptr inbounds i8, ptr @global_memory, i64 %66
  %68 = load i64, ptr %67, align 4
  %69 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %68, ptr %69, align 4
  %70 = add i64 %0, 8
  %71 = getelementptr inbounds i8, ptr @global_memory, i64 %70
  %72 = load i64, ptr %71, align 4
  %73 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %72, ptr %73, align 4
  %74 = add i64 %0, 16
  %75 = getelementptr inbounds i8, ptr @global_memory, i64 %74
  %76 = load i64, ptr %75, align 4
  %77 = getelementptr inbounds i64, ptr %regs, i64 2
  store i64 %76, ptr %77, align 4
  %78 = add i64 %0, 24
  %79 = getelementptr inbounds i8, ptr @global_memory, i64 %78
  %80 = load i64, ptr %79, align 4
  %81 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %80, ptr %81, align 4
  %82 = getelementptr inbounds i64, ptr %regs, i64 4
  store i64 1, ptr %82, align 4
  %83 = getelementptr inbounds i64, ptr %regs, i64 3
  %84 = load i64, ptr %83, align 4
  %85 = getelementptr inbounds i64, ptr %regs, i64 4
  %86 = load i64, ptr %85, align 4
  %87 = add i64 %84, %86
  %88 = getelementptr inbounds i64, ptr %regs, i64 3
  store i64 %87, ptr %88, align 4
  %89 = add i64 %0, 40
  %90 = getelementptr inbounds i8, ptr @global_memory, i64 %89
  %91 = load i64, ptr %90, align 4
  %92 = getelementptr inbounds i64, ptr %regs, i64 4
  store i64 %91, ptr %92, align 4
  %93 = getelementptr inbounds i64, ptr %regs, i64 4
  %94 = load i64, ptr %93, align 4
  %95 = add i64 %0, 80
  %96 = getelementptr inbounds i8, ptr @global_memory, i64 %95
  store i64 %94, ptr %96, align 4
  %97 = getelementptr inbounds i64, ptr %regs, i64 3
  %98 = load i64, ptr %97, align 4
  %99 = add i64 %0, 72
  %100 = getelementptr inbounds i8, ptr @global_memory, i64 %99
  store i64 %98, ptr %100, align 4
  %101 = getelementptr inbounds i64, ptr %regs, i64 2
  %102 = load i64, ptr %101, align 4
  %103 = add i64 %0, 64
  %104 = getelementptr inbounds i8, ptr @global_memory, i64 %103
  store i64 %102, ptr %104, align 4
  %105 = getelementptr inbounds i64, ptr %regs, i64 1
  %106 = load i64, ptr %105, align 4
  %107 = add i64 %0, 56
  %108 = getelementptr inbounds i8, ptr @global_memory, i64 %107
  store i64 %106, ptr %108, align 4
  %109 = getelementptr inbounds i64, ptr %regs, i64 0
  %110 = load i64, ptr %109, align 4
  %111 = add i64 %0, 48
  %112 = getelementptr inbounds i8, ptr @global_memory, i64 %111
  store i64 %110, ptr %112, align 4
  %113 = add i64 %0, 48
  call void @"outer#212"(i64 %113)
  br label %"next#213"

"next#213":                                       ; preds = %"else#215", %fallthrough
  ret void

fallthrough:                                      ; preds = %entry
  br label %"next#213"
}

define internal void @"handleClick#6"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 8
  %2 = call i32 @simHasClick()
  %3 = zext i32 %2 to i64
  store i64 %3, ptr @ret_reg, align 4
  %4 = load i64, ptr @ret_reg, align 4
  %5 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %4, ptr %5, align 4
  %6 = getelementptr inbounds i64, ptr %regs, i64 0
  %7 = load i64, ptr %6, align 4
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %"next#225", label %fallthrough

"next#225":                                       ; preds = %fallthrough, %entry
  ret void

fallthrough:                                      ; preds = %entry
  %9 = add i64 %0, 8
  %10 = call i32 @simGetClick()
  %11 = zext i32 %10 to i64
  store i64 %11, ptr @ret_reg, align 4
  %12 = load i64, ptr @ret_reg, align 4
  %13 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %12, ptr %13, align 4
  %14 = add i64 %0, 0
  %15 = getelementptr inbounds i8, ptr @global_memory, i64 %14
  %16 = load i64, ptr %15, align 4
  %17 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %16, ptr %17, align 4
  %18 = getelementptr inbounds i64, ptr %regs, i64 1
  %19 = load i64, ptr %18, align 4
  %20 = add i64 %0, 16
  %21 = getelementptr inbounds i8, ptr @global_memory, i64 %20
  store i64 %19, ptr %21, align 4
  %22 = getelementptr inbounds i64, ptr %regs, i64 0
  %23 = load i64, ptr %22, align 4
  %24 = add i64 %0, 8
  %25 = getelementptr inbounds i8, ptr @global_memory, i64 %24
  store i64 %23, ptr %25, align 4
  %26 = add i64 %0, 8
  call void @"addObjectCircle#5"(i64 %26)
  %27 = add i64 %0, 0
  %28 = getelementptr inbounds i8, ptr @global_memory, i64 %27
  %29 = load i64, ptr %28, align 4
  %30 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %29, ptr %30, align 4
  %31 = getelementptr inbounds i64, ptr %regs, i64 0
  %32 = load i64, ptr %31, align 4
  %33 = add i64 %0, 8
  %34 = getelementptr inbounds i8, ptr @global_memory, i64 %33
  store i64 %32, ptr %34, align 4
  %35 = add i64 %0, 8
  call void @"handleClick#6"(i64 %35)
  br label %"next#225"
}

define internal void @"app#7"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = load i64, ptr @global_memory, align 4
  %2 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %1, ptr %2, align 4
  %3 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 8), align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %3, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %regs, i64 0
  %6 = load i64, ptr %5, align 4
  %7 = getelementptr inbounds i64, ptr %regs, i64 1
  %8 = load i64, ptr %7, align 4
  %9 = mul i64 %6, %8
  %10 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %9, ptr %10, align 4
  %11 = getelementptr inbounds i64, ptr %regs, i64 0
  %12 = load i64, ptr %11, align 4
  %13 = mul i64 %12, 8
  %14 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %13, ptr %14, align 4
  %15 = getelementptr inbounds i64, ptr %regs, i64 0
  %16 = load i64, ptr %15, align 4
  %17 = load i64, ptr @heap_ptr, align 4
  %18 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %17, ptr %18, align 4
  %19 = add i64 %17, %16
  store i64 %19, ptr @heap_ptr, align 4
  %20 = getelementptr inbounds i64, ptr %regs, i64 0
  %21 = load i64, ptr %20, align 4
  %22 = add i64 %0, 0
  %23 = getelementptr inbounds i8, ptr @global_memory, i64 %22
  store i64 %21, ptr %23, align 4
  %24 = load i64, ptr @global_memory, align 4
  %25 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %24, ptr %25, align 4
  %26 = load i64, ptr getelementptr inbounds (i8, ptr @global_memory, i64 8), align 4
  %27 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %26, ptr %27, align 4
  %28 = getelementptr inbounds i64, ptr %regs, i64 0
  %29 = load i64, ptr %28, align 4
  %30 = getelementptr inbounds i64, ptr %regs, i64 1
  %31 = load i64, ptr %30, align 4
  %32 = mul i64 %29, %31
  %33 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %32, ptr %33, align 4
  %34 = getelementptr inbounds i64, ptr %regs, i64 0
  %35 = load i64, ptr %34, align 4
  %36 = mul i64 %35, 8
  %37 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %36, ptr %37, align 4
  %38 = getelementptr inbounds i64, ptr %regs, i64 0
  %39 = load i64, ptr %38, align 4
  %40 = load i64, ptr @heap_ptr, align 4
  %41 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %40, ptr %41, align 4
  %42 = add i64 %40, %39
  store i64 %42, ptr @heap_ptr, align 4
  %43 = getelementptr inbounds i64, ptr %regs, i64 0
  %44 = load i64, ptr %43, align 4
  %45 = add i64 %0, 8
  %46 = getelementptr inbounds i8, ptr @global_memory, i64 %45
  store i64 %44, ptr %46, align 4
  %47 = add i64 %0, 0
  %48 = getelementptr inbounds i8, ptr @global_memory, i64 %47
  %49 = load i64, ptr %48, align 4
  %50 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %49, ptr %50, align 4
  %51 = add i64 %0, 8
  %52 = getelementptr inbounds i8, ptr @global_memory, i64 %51
  %53 = load i64, ptr %52, align 4
  %54 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %53, ptr %54, align 4
  %55 = getelementptr inbounds i64, ptr %regs, i64 1
  %56 = load i64, ptr %55, align 4
  %57 = add i64 %0, 24
  %58 = getelementptr inbounds i8, ptr @global_memory, i64 %57
  store i64 %56, ptr %58, align 4
  %59 = getelementptr inbounds i64, ptr %regs, i64 0
  %60 = load i64, ptr %59, align 4
  %61 = add i64 %0, 16
  %62 = getelementptr inbounds i8, ptr @global_memory, i64 %61
  store i64 %60, ptr %62, align 4
  %63 = add i64 %0, 16
  call void @"f#238"(i64 %63)
  ret void
}

define internal void @"f#238"(i64 %0) {
entry:
  %regs = alloca [16 x i64], align 8
  %1 = add i64 %0, 0
  %2 = getelementptr inbounds i8, ptr @global_memory, i64 %1
  %3 = load i64, ptr %2, align 4
  %4 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %3, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %regs, i64 0
  %6 = load i64, ptr %5, align 4
  %7 = add i64 %0, 16
  %8 = getelementptr inbounds i8, ptr @global_memory, i64 %7
  store i64 %6, ptr %8, align 4
  %9 = add i64 %0, 16
  call void @"handleClick#6"(i64 %9)
  %10 = add i64 %0, 8
  %11 = getelementptr inbounds i8, ptr @global_memory, i64 %10
  %12 = load i64, ptr %11, align 4
  %13 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %12, ptr %13, align 4
  %14 = getelementptr inbounds i64, ptr %regs, i64 0
  %15 = load i64, ptr %14, align 4
  %16 = add i64 %0, 16
  %17 = getelementptr inbounds i8, ptr @global_memory, i64 %16
  store i64 %15, ptr %17, align 4
  %18 = add i64 %0, 16
  call void @"drawField#4"(i64 %18)
  %19 = add i64 %0, 16
  call void @simFlush()
  %20 = add i64 %0, 0
  %21 = getelementptr inbounds i8, ptr @global_memory, i64 %20
  %22 = load i64, ptr %21, align 4
  %23 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %22, ptr %23, align 4
  %24 = add i64 %0, 8
  %25 = getelementptr inbounds i8, ptr @global_memory, i64 %24
  %26 = load i64, ptr %25, align 4
  %27 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %26, ptr %27, align 4
  %28 = getelementptr inbounds i64, ptr %regs, i64 1
  %29 = load i64, ptr %28, align 4
  %30 = add i64 %0, 24
  %31 = getelementptr inbounds i8, ptr @global_memory, i64 %30
  store i64 %29, ptr %31, align 4
  %32 = getelementptr inbounds i64, ptr %regs, i64 0
  %33 = load i64, ptr %32, align 4
  %34 = add i64 %0, 16
  %35 = getelementptr inbounds i8, ptr @global_memory, i64 %34
  store i64 %33, ptr %35, align 4
  %36 = add i64 %0, 16
  call void @"recalculateField#3"(i64 %36)
  %37 = add i64 %0, 8
  %38 = getelementptr inbounds i8, ptr @global_memory, i64 %37
  %39 = load i64, ptr %38, align 4
  %40 = getelementptr inbounds i64, ptr %regs, i64 0
  store i64 %39, ptr %40, align 4
  %41 = add i64 %0, 0
  %42 = getelementptr inbounds i8, ptr @global_memory, i64 %41
  %43 = load i64, ptr %42, align 4
  %44 = getelementptr inbounds i64, ptr %regs, i64 1
  store i64 %43, ptr %44, align 4
  %45 = getelementptr inbounds i64, ptr %regs, i64 1
  %46 = load i64, ptr %45, align 4
  %47 = add i64 %0, 24
  %48 = getelementptr inbounds i8, ptr @global_memory, i64 %47
  store i64 %46, ptr %48, align 4
  %49 = getelementptr inbounds i64, ptr %regs, i64 0
  %50 = load i64, ptr %49, align 4
  %51 = add i64 %0, 16
  %52 = getelementptr inbounds i8, ptr @global_memory, i64 %51
  store i64 %50, ptr %52, align 4
  %53 = add i64 %0, 16
  call void @"f#238"(i64 %53)
  ret void
}

declare void @simInit()

declare void @simExit()

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.pow.f64(double, double) #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.maxnum.f64(double, double) #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.minnum.f64(double, double) #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.round.f64(double) #0

declare void @simPutPixel(i32, i32, i32)

declare i32 @simHasClick()

declare i32 @simGetClick()

declare void @simFlush()

define void @app() {
entry:
  call void @skib_main(i64 48)
  ret void
}

define i32 @main() {
entry:
  call void @skib_main(i64 48)
  ret i32 0
}

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
