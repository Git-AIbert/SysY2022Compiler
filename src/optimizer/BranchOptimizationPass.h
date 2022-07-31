#pragma once
#include <stack>
#include "frontend/ir.h"
#include "optimizer/Pass.h"

class BranchOptimizationPass : Pass{

    void branchOptimization(NormalFunc *func);
    void mergeBBToPred(BB *bb, BB *pred);
    void removeBBFromPhiOfSucc(BB *bb, BB *succ);
    void replacePhiOfSuccFromBBToPreds(BB *bb, BB *succ);

public:
    BranchOptimizationPass(){}
    void run(CompileUnit &ir) override;
};
