#pragma once

#include <unordered_set>

#include "frontend/ir.h"
#include "optimizer/Pass.h"

using namespace IR;


class VarWriteInstrCmp {
public:
    bool operator()(VarWriteInstr *A, VarWriteInstr *B) const{ return A->same(B); }
};

class GVNPass : Pass{
    vector<BB *> reversePostorder;
    unordered_map<BB *, BB *> iDom;
    unordered_map<BB *, vector<BB *>> domTree;


    void runGVNOnBasicBlock(BB *bb, unordered_set<VarWriteInstr *, HashFunc, VarWriteInstrCmp> subExprs);
    void GVN(NormalFunc *func);

public:
    GVNPass(){}
    void run(CompileUnit &ir) override;
};
