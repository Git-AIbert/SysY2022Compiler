#pragma once

#include "frontend/ir.h"
#include "optimizer/Pass.h"


class PrintPass : Pass{
    CompileUnit &ir;

public:
    PrintPass(CompileUnit &ir) : ir(ir){}
    void run() override;
};
