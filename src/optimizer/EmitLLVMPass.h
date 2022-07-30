#pragma once

#include <fstream>
#include "frontend/ir.h"
#include "optimizer/Pass.h"


class EmitLLVMPass : Pass{
    string filename;

public:
    EmitLLVMPass() : filename(){}
    EmitLLVMPass(string filename) : filename(filename){}
    void run(CompileUnit &ir) override;
};
