#pragma once

#include "frontend/ir.h"
#include "optimizer/Pass.h"


class DcePass : Pass{

    void Dce(BB *bb);
public:
    DcePass(){}
    void run(CompileUnit &ir) override;
};
