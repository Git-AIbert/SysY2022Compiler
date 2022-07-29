#pragma once
#include <stack>
#include "frontend/ir.h"
#include "optimizer/Pass.h"

class BranchOptimizationPass : Pass{
    CompileUnit &ir;

    void branchOptimization(NormalFunc *func);

public:
    BranchOptimizationPass(CompileUnit &ir) : ir(ir){}
    void run() override;
};
