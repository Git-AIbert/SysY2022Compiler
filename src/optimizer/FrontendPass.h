#pragma once

#include <unordered_set>

#include "frontend/ir.h"
#include "optimizer/Pass.h"


class FrontendPass : Pass{
    CompileUnit &ir;
    unordered_set<BB *> visited;

    void dfs_visit_bb(BB *bb, BB *pre);
    void standardIR(NormalFunc *func);

public:
    FrontendPass(CompileUnit &ir) : ir(ir){}
    void run() override;
};
