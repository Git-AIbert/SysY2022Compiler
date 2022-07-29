#pragma once

#include "optimizer/FrontendPass.h"
#include "optimizer/Mem2RegPass.h"
#include "optimizer/GVNPass.h"
#include "optimizer/PrintPass.h"
#include "optimizer/BranchOptimizationPass.h"


class PassManager {
    vector<Pass *> irPasses;

public:
    PassManager(CompileUnit &ir);
    void runIRPasses();
};
