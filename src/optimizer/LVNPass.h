#pragma once

#include <unordered_set>

#include "frontend/ir.h"
#include "optimizer/Pass.h"


class LoadCmp {
public:
    bool operator()(Load *A, Load *B) const{ return A->same_lvn(B); }
};

class LVNPass : Pass{

    void LVN(BB *bb);
public:
    LVNPass(){}
    void run(CompileUnit &ir) override;
};
