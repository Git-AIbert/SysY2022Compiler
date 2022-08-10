#pragma once

#include "optimizer/FrontendPass.h"
#include "optimizer/Mem2RegPass.h"
#include "optimizer/GVNPass.h"
#include "optimizer/LVNPass.h"
#include "optimizer/EmitLLVMPass.h"
#include "optimizer/BranchOptimizationPass.h"
#include "optimizer/LICMPass.h"
#include "optimizer/DcePass.h"
#include "optimizer/GlobalVariableLocalizePass.h"


class PassManager {
    CompileUnit &ir;
    vector<Pass *> irPasses;

public:
    PassManager(CompileUnit &ir);
    void runIRPasses();
};
