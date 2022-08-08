#include "DcePass.h"

void DcePass::Dce(BB *bb){
    for(auto it = bb->instrs.begin(); it != bb->instrs.end(); ){
        Instr *instr = *it;
        if(auto varWriteInstr = dynamic_cast<VarWriteInstr *>(instr)){
            if(auto call = dynamic_cast<Call *>(varWriteInstr)){
                if(!call->func->onlyCal()){//不是纯计算函数，不能删除
                    ++it;
                    continue;
                }
                if(call->left_value == nullptr){//纯计算函数且返回void，直接删除，一般不会有这类函数
                    it = instr->eraseFromParent();
                    continue;
                }
            }
            if(dynamic_cast<Var *>(varWriteInstr->left_value)->users.empty()){
                it = instr->eraseFromParent();
                continue;
            }
        }
        ++it;
    }
}

void DcePass::run(CompileUnit &ir){
    UserAnalysis(ir);
    AliasAnalasis(ir);
    FunctionAnalysis(ir);
    Dce(&ir.global_BB);
    for(auto func : ir.funcs){
        for(auto bb : func->bbs){
            Dce(bb);
        }
        numberVar(func);
    }
}