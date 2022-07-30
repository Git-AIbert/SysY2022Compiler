#include "optimizer/GVNPass.h"

bool VarWriteInstrCmp::operator()(VarWriteInstr *A, VarWriteInstr *B) const {
    return A->same(B);
}

void GVNPass::runGVNOnBasicBlock(BB *bb, unordered_set<VarWriteInstr *, HashFunc, VarWriteInstrCmp> subExprs){
    for(auto it = bb->instrs.begin(); it != bb->instrs.end();){
        Instr *instr = *it;
        if(auto varWriteInstr = dynamic_cast<VarWriteInstr *>(instr)){
            Var *var = dynamic_cast<Var *>(varWriteInstr->left_value);// 指令定义的变量
            //常量折叠
            if(auto binaryOpration = dynamic_cast<BinaryOperation *>(varWriteInstr)){
                if(auto replace = binaryOpration->constantFold()){
                    var->replaceAllUsesWith(replace);//常量传播
                    it = varWriteInstr->eraseFromParent();
                    continue;
                }
            }
            if(auto unaryOperation = dynamic_cast<UnaryOperation *>(varWriteInstr)){
                if(auto replace = unaryOperation->constantFold()){
                    var->replaceAllUsesWith(replace);
                    it = varWriteInstr->eraseFromParent();
                    continue;
                }
            }
            if(!subExprs.insert(varWriteInstr).second){
                IRValue *replace = (*subExprs.find(varWriteInstr))->left_value;
                var->replaceAllUsesWith(replace);
                it = varWriteInstr->eraseFromParent();
                continue;
            }
        }
        ++it;
    }

    for(auto child : domTree[bb]){//对支配树上进行深搜
        runGVNOnBasicBlock(child, subExprs);
    }
}

void GVNPass::GVN(NormalFunc *func){
    unordered_set<VarWriteInstr *, HashFunc, VarWriteInstrCmp> subExprs;
    NumberReversePostorder(func, reversePostorder);
    CalculateIDom(func, reversePostorder, iDom);
    iDom[func->entry] = nullptr;
    for(auto bb : func->bbs){
        domTree[bb] = {};
    }
    for(auto idom : iDom){
        if(idom.second != nullptr)
            domTree[idom.second].push_back(idom.first);
    }
    runGVNOnBasicBlock(func->entry, subExprs);
}

void GVNPass::run(CompileUnit &ir) {
    for(auto func : ir.funcs){
        GVN(func);
        numberVar(func);
    }
}

