#include "optimizer/GVNPass.h"

bool VarWriteInstrCmp::operator()(VarWriteInstr *A, VarWriteInstr *B) const {
    return A->same(B);
}

void GVNPass::runGVNOnBasicBlock(BB *bb, unordered_set<VarWriteInstr *, HashFunc, VarWriteInstrCmp> subExprs){
    for(auto it = bb->instrs.begin(); it != bb->instrs.end();){
        Instr *instr = *it;
<<<<<<< HEAD
//        if(auto store = dynamic_cast<StoreInstr *>(instr)){// store 会修改 load 的值，将 load 从公共子表达式中移除，这里修改的是全部别名
//            Var *address = dynamic_cast<Var *>(store->address);
//            Var *original = address->original;
//            for(auto alia : original->alias){
//                Load *load = new Load(nullptr, alia);
//                subExprs.erase(load);
//                delete load;
//            }
//            ++it;
//            continue;
//        }

        if(auto varWriteInstr = dynamic_cast<VarWriteInstr *>(instr)){
            Var *var = dynamic_cast<Var *>(varWriteInstr->left_value);// 指令定义的变量
            //常量传播
            if(auto binaryOpration = dynamic_cast<BinaryOperation *>(varWriteInstr)){
                if(auto replace = binaryOpration->constantFold()){
                    var->replaceAllUsesWith(replace);
=======
        if(auto varWriteInstr = dynamic_cast<VarWriteInstr *>(instr)){
            Var *var = dynamic_cast<Var *>(varWriteInstr->left_value);// 指令定义的变量
            //常量折叠
            if(auto binaryOpration = dynamic_cast<BinaryOperation *>(varWriteInstr)){
                if(auto replace = binaryOpration->constantFold()){
                    var->replaceAllUsesWith(replace);//常量传播
>>>>>>> 3fc761bc45c82337c60b9e777a5bb6bccee36025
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
<<<<<<< HEAD
            //公共子表达式删除
            if(auto call = dynamic_cast<Call *>(varWriteInstr)){
                if(!call->func->onlyCal()){
                    ++it;
                    continue;
                }
//                if(auto libFunc = dynamic_cast<LibFunc *>(call->func)){
//                    if(libFunc->name == "@getarray" && libFunc->name == "@getfarray"){
//                        Var *arg = dynamic_cast<Var *>(call->args[0]);
//                        Var *original = arg->original;
//                        //对原名的所有别名的 load 公共子表达式进行删除
//                        for(auto alia : original->alias){
//                            Load *load = new Load(nullptr, alia);
//                            subExprs.erase(load);
//                            delete load;
//                        }
//                    }
//                    ++it;//调用库函数不会进行公共子表达式消除
//                    continue;
//                }
//                if(auto normalFunc = dynamic_cast<NormalFunc *>(call->func)){
//                    //判断是否对内存变量进行了写操作，如果进行了写操作，则对应的变量需要从 load 公共子表示中删除
//                    for(int i = 0; i < normalFunc->writed_args.size(); i++){
//                        if(normalFunc->writed_args[i]){//调用的函数对指定的参数进行了写操作，将 load 从公共子表达式中移除
//                            Var *arg = dynamic_cast<Var *>(call->args[i]);
//                            Var *original = arg->original;
//                            for(auto alia : original->alias){
//                                Load *load = new Load(nullptr, alia);
//                                subExprs.erase(load);
//                                delete load;
//                            }
//                        }
//                    }
//                    for(auto writedGlobalVar : normalFunc->writedGlobalVars){//调用的函数对全局变量进行了写操作，将 load 从公共子表达式中移除
//                        Var *original = writedGlobalVar->original;
//                        for(auto alia : original->alias){
//                            Load *load = new Load(nullptr, alia);
//                            subExprs.erase(load);
//                            delete load;
//                        }
//                    }
//                    if(!normalFunc->onlyCal()){//判断该函数是否是纯计算的（不含输入输出、对全局变量和参数的store）
//                        ++it;//非纯计算函数不会进行公共子表达式消除
//                        continue;
//                    }
//                }
            }

=======
>>>>>>> 3fc761bc45c82337c60b9e777a5bb6bccee36025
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
<<<<<<< HEAD
    AliasAnalasis(ir);
    FunctionAnalysis(ir);
=======
>>>>>>> 3fc761bc45c82337c60b9e777a5bb6bccee36025
    for(auto func : ir.funcs){
        GVN(func);
        numberVar(func);
    }
}

