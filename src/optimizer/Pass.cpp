#include "optimizer/Pass.h"

void numberVar(NormalFunc *func){
    int max_id = (int)func->args.size();
    vector<BB *> bbs = func->bbs;

    for(auto & bb : bbs){
        bb->name = '%' + to_string(max_id++);//重新命名
        for(auto instr : bb->instrs){
            if(auto isVarWriteInstr = dynamic_cast<VarWriteInstr *>(instr)){
                if(Var *var = dynamic_cast<Var *>(isVarWriteInstr->left_value)){
                    var->name = '%' + to_string(max_id++);
                }
            }
        }
    }
}

void recursiveRP(BB *bb, unordered_set<BB *> &visited, vector<BB *> &reversePostorder){
    visited.insert(bb);

    for(auto succ : bb->getSuccessor()){
        if(!visited.count(succ))
            recursiveRP(succ, visited, reversePostorder);
    }

    reversePostorder.push_back(bb);//后序
}

void NumberReversePostorder(NormalFunc *func, vector<BB *> &reversePostorder){
    reversePostorder.clear();

    unordered_set<BB *> visited;
    recursiveRP(func->entry, visited, reversePostorder);
}

BB *intersect(BB *b1, BB *b2, unordered_map<BB *, int> blockToReversePostorder, unordered_map<BB *, BB *> &iDom){
    while(blockToReversePostorder[b1] != blockToReversePostorder[b2]){
        while(blockToReversePostorder[b1] < blockToReversePostorder[b2]){
            b1 = iDom[b1];
        }
        while(blockToReversePostorder[b2] < blockToReversePostorder[b1]){
            b2 = iDom[b2];
        }
    }
    return b1;
}

void CalculateIDom(NormalFunc *func, vector<BB *> &reversePostorderToBlock, unordered_map<BB *, BB *> &iDom){
    iDom.clear();

    unordered_map<BB *, int> blockToReversePostorder;

    for(int i = 0; i < reversePostorderToBlock.size(); i++){
        blockToReversePostorder[reversePostorderToBlock[i]] = i;
    }

    for(auto bb : func->bbs){
        iDom[bb] = nullptr;
    }
    iDom[func->entry] = func->entry;
    func->entry->preds.insert(func->entry);

    bool changed = true;
    while(changed){
        changed = false;
        for(int i = reversePostorderToBlock.size() - 1; i >= 0; i--){
            BB *bb = reversePostorderToBlock[i];
            unordered_set<BB *> &preds = bb->preds;

            auto it = preds.begin();
            BB *new_idom;
            for(; it != preds.end(); ++it){//找到第一个已经有值的前驱基本块
                if(iDom[*it]){
                    new_idom = *it;
                    break;
                }
            }
            if(it != preds.end())
                for(++it; it != preds.end(); ++it){//与其他有值的前驱基本块找相交节点
                    BB *pred = *it;
                    if(iDom[pred]){
                        new_idom = intersect(pred, new_idom, blockToReversePostorder, iDom);
                    }
                }
            if(iDom[bb] != new_idom){
                iDom[bb] = new_idom;
                changed = true;
            }
        }
    }

    iDom.erase(func->entry);
    func->entry->preds.erase(func->entry);
}

void CalculateDF(NormalFunc *func, unordered_map<BB *, BB *> &iDom, unordered_map<BB *,vector<BB *>> &df){
    df.clear();

    for(auto bb : func->bbs){
        df.insert(make_pair(bb, vector<BB *>()));
    }

    iDom[func->entry] = func->entry;
    for(auto bb : func->bbs){
        if(bb->preds.size() > 1){
            for(auto pred : bb->preds){
                BB *runner = pred;
                while(runner != iDom[bb]){
                    df[runner].push_back(bb);
                    runner = iDom[runner];
                }
            }
        }
    }
}

void CalculateDomTree(NormalFunc *func, unordered_map<BB *, BB *> &iDom, unordered_map<BB *, unordered_set<BB *>> &domTree){
    for(auto bb : func->bbs){
        domTree[bb] = {};
    }
    for(auto idom : iDom){
        if(idom.second != nullptr){
            domTree[idom.second].insert(idom.first);
        }
    }
}

void dfs_compute_domers(BB *bb, unordered_set<BB *> doms, unordered_map<BB *, unordered_set<BB *>> &domTree, unordered_map<BB *, unordered_set<BB *>> &domers){
    doms.insert(bb);
    domers[bb].insert(doms.begin(), doms.end());
    for(auto child : domTree[bb]){
        dfs_compute_domers(child, doms, domTree, domers);
    }
}

void CalculateDomers(NormalFunc *func, unordered_map<BB *, unordered_set<BB *>> &domTree, unordered_map<BB *, unordered_set<BB *>> &domers){
    dfs_compute_domers(func->entry, {}, domTree, domers);
}

void AliasAnalasis(CompileUnit &ir){
    for(auto instr : ir.global_BB.instrs){
        if(auto gloablDecl = dynamic_cast<GloablDecl *>(instr)){
            Var *globalVar = dynamic_cast<Var *>(gloablDecl->left_value);
            globalVar->alias.clear();
            globalVar->original = globalVar;
            globalVar->alias.insert(globalVar);
        }
    }

    for(auto func : ir.funcs){
        for(auto arg : func->args){
            arg->alias.clear();
            arg->original = arg;
            arg->alias.insert(arg);
        }
        for(auto bb : func->bbs){
            for(auto instr : bb->instrs){
                if(auto alloca = dynamic_cast<Alloca *>(instr)){
                    Var *var = dynamic_cast<Var *>(alloca->left_value);
                    var->alias.clear();
                    var->original = var;
                    var->alias.insert(var);
                }
                if(auto load = dynamic_cast<Load *>(instr)){
                    Var *var = dynamic_cast<Var *>(load->left_value);
                    if(var->type.star){
                        var->alias.clear();
                        var->original = var;
                        var->alias.insert(var);
                    }
                }
                if(auto getElementPtr = dynamic_cast<GetElementPtr *>(instr)){
                    Var *var = dynamic_cast<Var *>(getElementPtr->left_value);
                    Var *addr = dynamic_cast<Var *>(getElementPtr->start_addr);
                    var->alias.clear();
                    var->original = addr->original;
                    var->original->alias.insert(var);
                }
            }
        }
    }
}

void visitFunc(NormalFunc *func, unordered_set<Func *> &visited){
    if(!visited.count(func)){
        visited.insert(func);
        for(int i = 0; i < func->args.size(); i++){//初始化所有的参数都未被写入
            func->writed_args.push_back(false);
        }
        for(auto bb : func->bbs){
            for(auto instr : bb->instrs){
                if(auto load = dynamic_cast<Load *>(instr)){
                    Var *addr = dynamic_cast<Var *>(load->right_value);
                    Var *original = addr->original;
                    if(original->name[0] == '@'){//全局变量
                        func->directUsedGlobalVars.insert(original);
                        func->usedGlobalVars.insert(original);
                    }
                }
                if(auto store = dynamic_cast<StoreInstr *>(instr)){
                    Var *var = dynamic_cast<Var *>(store->address);
                    Var *original = var->original;//变量原名
                    if(original->name[0] == '@'){//全局变量
                        func->directWritedGlobalVars.insert(original);
                        func->directUsedGlobalVars.insert(original);
                        func->usedGlobalVars.insert(original);
                        func->writedGlobalVars.insert(original);
                    }
                    if(original->def == nullptr){//参数
                        for(int i = 0; i < func->args.size(); i++){
                            if(func->args[i] == original){
                                func->writed_args[i] = true;
                            }
                        }
                    }
                    continue;
                }
                if(auto call = dynamic_cast<Call *>(instr)){
                    if(auto libFunc = dynamic_cast<LibFunc *>(call->func))
                        func->callLibFunc = true;
                    if(auto normalFunc = dynamic_cast<NormalFunc *>(call->func)){//调用普通函数
                        if(!visited.count(normalFunc))
                            visitFunc(normalFunc, visited);//递归访问
                        func->usedGlobalVars.insert(normalFunc->usedGlobalVars.begin(), normalFunc->usedGlobalVars.end());
                        func->writedGlobalVars.insert(normalFunc->writedGlobalVars.begin(), normalFunc->writedGlobalVars.end());//将调用的函数对写入的全局变量加到当前函数中
                        for(int i = 0; i < normalFunc->args.size(); i++){
                            if(normalFunc->writed_args[i]){
                                Var *actualArg = dynamic_cast<Var *>(call->args[i]);
                                Var *original = actualArg->original;//变量原名
                                if(original->def == nullptr){//参数
                                    for(int j = 0; j < func->args.size(); j++){
                                        if(func->args[j] == original){
                                            func->writed_args[j] = true;
                                        }
                                    }
                                }
                            }
                        }
                        if(normalFunc->callLibFunc)
                            func->callLibFunc = true;
                    }
                }
            }
        }
    }
}

void FunctionAnalysis(CompileUnit &ir){
    unordered_set<Func *> visited;
    for(auto func : ir.funcs){
        if(!visited.count(func)){
            visitFunc(func, visited);
        }
    }
}

void UserAnalysis(CompileUnit &ir){
    for(auto instr : ir.global_BB.instrs){
        instr->clearUser();
    }
    for(auto func : ir.funcs){
        for(auto bb : func->bbs){
            for(auto instr : bb->instrs){
                instr->clearUser();
            }
        }
    }
    for(auto instr : ir.global_BB.instrs){
        instr->reUser();
    }
    for(auto func : ir.funcs){
        for(auto bb : func->bbs){
            for(auto instr : bb->instrs){
                instr->reUser();
            }
        }
    }
}



