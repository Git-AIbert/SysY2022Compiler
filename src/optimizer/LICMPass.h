#pragma once
#include "frontend/ir.h"
#include "optimizer/Pass.h"
#include "optimizer/LoopInfo.h"

class LICMPass : Pass{
    vector<BB *> reversePostorder;
    unordered_map<BB *, BB *> iDom;
    unordered_map<BB *, unordered_set<BB *>> domTree;
    unordered_map<BB *, unordered_set<BB *>> domers;

    bool isInvariantValue(IRValue *irValue, Loop *loop);
    bool isInvariant(Instr *instr, Loop *loop);
    void LICM(NormalFunc *func);

public:
    LICMPass(){}
    void run(CompileUnit &ir) override;
};
