#pragma once

#include "frontend/ir.h"
#include "optimizer/Pass.h"

class GlobalVariableLocalizePass : Pass{
    unordered_map<Var *, unordered_set<NormalFunc *>> gvUserFunc;//直接使用到变量的函数集合

    void localizeOneFunc(Var *globalVar, NormalFunc *func);
    void GlobalVariableLocalize(CompileUnit &ir);

public:
    GlobalVariableLocalizePass(){}
    void run(CompileUnit &ir) override;
};
