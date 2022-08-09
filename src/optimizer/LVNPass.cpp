#include "LVNPass.h"

void LVNPass::LVN(BB *bb){
    unordered_set<Load *, HashFunc, LoadCmp> subExprs;//只对load进行公共子表达式消除//TODO：store
    for(auto it = bb->instrs.begin(); it != bb->instrs.end();){
        Instr *instr = *it;
        if(auto load = dynamic_cast<Load *>(instr)){//load 指令，看看subExprs中是否存在对相同内存变量的 load，如果存在则替换
            if(!subExprs.insert(load).second){
                Var *var = dynamic_cast<Var *>(load->left_value);
                IRValue *replace = (*subExprs.find(load))->left_value;
                var->replaceAllUsesWith(replace);
                it = load->eraseFromParent();
                continue;
            }
        }
        else if(auto store = dynamic_cast<StoreInstr *>(instr)){// store 会修改 load 的值，将 load 从subExprs中删除，这里删除的是全部别名
            Var *address = dynamic_cast<Var *>(store->address);
            Var *original = address->original;
            for(auto alia : original->alias){
                load = new Load(nullptr, alia);
                subExprs.erase(load);
                delete load;
            }
        }
        else if(auto call = dynamic_cast<Call *>(instr)){//如果 call 调用的函数可能对该内存变量存在写入操作，将 load 从subExprs中删除，这里删除的是全部别名
            if(auto libFunc = dynamic_cast<LibFunc *>(call->func)){//调用的是库函数，只有这两个函数会对内存变量进行写入
                if(libFunc->name == "@getarray" && libFunc->name == "@getfarray"){
                    Var *arg = dynamic_cast<Var *>(call->args[0]);
                    Var *original = arg->original;
                    //对原名的所有别名的 load 公共子表达式进行删除
                    for(auto alia : original->alias){
                        load = new Load(nullptr, alia);
                        subExprs.erase(load);
                        delete load;
                    }
                }
            }
            else if(auto normalFunc = dynamic_cast<NormalFunc *>(call->func)){//调用的是普通函数
                for(int i = 0; i < normalFunc->writed_args.size(); i++){
                    if(normalFunc->writed_args[i]){//调用的函数对指定的参数进行了写操作，将 load 从公共子表达式中移除
                        Var *arg = dynamic_cast<Var *>(call->args[i]);
                        Var *original = arg->original;
                        for(auto alia : original->alias){
                            load = new Load(nullptr, alia);
                            subExprs.erase(load);
                            delete load;
                        }
                    }
                }
                for(auto writedGlobalVar : normalFunc->writedGlobalVars){//调用的函数对全局变量进行了写操作，将 load 从公共子表达式中移除
                    Var *original = writedGlobalVar->original;
                    for(auto alia : original->alias){
                        load = new Load(nullptr, alia);
                        subExprs.erase(load);
                        delete load;
                    }
                }
            }
        }
        ++it;
    }
}

void LVNPass::run(CompileUnit &ir) {
    AliasAnalasis(ir);
    FunctionAnalysis(ir);
    for(auto func : ir.funcs){
        for(auto bb : func->bbs)
            LVN(bb);
        numberVar(func);
    }
}