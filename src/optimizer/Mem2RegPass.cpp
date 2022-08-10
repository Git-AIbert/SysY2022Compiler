#include "optimizer/Mem2RegPass.h"
#include "frontend/ir.h"

void AllocaInfo::clear() {
    DefiningBlocks.clear();
    UsingBlocks.clear();
    OnlyDef = true;
    OnlyUsedInOneBlock = true;
    OnlyStore = nullptr;
    OnlyBlock = nullptr;
}

void AllocaInfo::AnalyzeAlloca(Alloca *alloca){
    clear();

    Var *var = dynamic_cast<Var *>(alloca->left_value);
    for(Instr *instr : var->users){
        if(StoreInstr *storeInstr = dynamic_cast<StoreInstr *>(instr)){
            DefiningBlocks.insert(storeInstr->getParent());
            if(OnlyDef){
                if(!OnlyStore)
                    OnlyStore = storeInstr;
                else
                    OnlyDef = false;
            }
        } else{
            auto *load = dynamic_cast<Load *>(instr);
            UsingBlocks.insert(load->getParent());
        }

        if(OnlyUsedInOneBlock){
            if(!OnlyBlock){
                OnlyBlock = instr->getParent();
            } else if(OnlyBlock != instr->getParent()){
                OnlyUsedInOneBlock = false;
            }
        }
    }
}

bool Mem2RegPass::isAllocaPromotable(Alloca *alloca){
    Var *var = dynamic_cast<Var *>(alloca->left_value);
    for(Instr *instr: var->users){
        if(!dynamic_cast<StoreInstr *>(instr) && !dynamic_cast<Load *>(instr)){
            return false;
        }
    }
    return true;
}

void Mem2RegPass::RemoveFromAllocas(int &AllocaIdx) {
    allocas[AllocaIdx] = allocas.back();
    allocas.pop_back();
    --AllocaIdx;
}

//只有单个store，将所有的load的值替换为store的值，如果没有store，将所有的load替换为0
bool Mem2RegPass::rewriteSingleStoreAlloca(Alloca *alloca){
    StoreInstr *OnlyStore = info.OnlyStore;
    Var *var = dynamic_cast<Var *>(alloca->left_value);
    IRValue *storeValue = nullptr;
    if(OnlyStore){
        storeValue = OnlyStore->value;
    } else{
        if(var->isI32())
            storeValue = ConstPool.getIntConstant(0);
        else
            storeValue = ConstPool.getFloatConstant(0);
    }

    bool dominateAllLoad = true;
    for(auto it = var->users.begin(); it != var->users.end(); ){
        Instr *instr = *it;
        ++it;
        if(instr == OnlyStore) continue;
        Load *load = dynamic_cast<Load *>(instr);

        if(OnlyStore){
            BB *load_bb = load->parent, *store_bb = OnlyStore->parent;
            if(load_bb != store_bb && !domers[load_bb].count(store_bb)){//如果二者在不同基本块，需要保证 load 指令能被 store 支配
                dominateAllLoad = false;
                continue;
            }
        }

        Var *loadVar = dynamic_cast<Var *>(load->left_value);
        loadVar->replaceAllUsesWith(storeValue);
        load->eraseFromParent();
    }

    if(dominateAllLoad){
        if(OnlyStore)
            OnlyStore->eraseFromParent();
        alloca->eraseFromParent();
    }
    return dominateAllLoad;
}

void Mem2RegPass::promoteSingleBlockAlloca(Alloca *alloca){
    Var *var = dynamic_cast<Var *>(alloca->left_value);
    IRValue *storeValue = nullptr;
    if(var->isI32())
        storeValue = ConstPool.getIntConstant(0);
    else
        storeValue = ConstPool.getFloatConstant(0);

//    for(Instr *instr : var->users){//这里要求user按照指令顺序
//        if(StoreInstr *storeInstr = dynamic_cast<StoreInstr *>(instr)){
//            storeValue = storeInstr->value;
//            storeInstr->eraseFromParent();
//        } else{
//            Load *load = dynamic_cast<Load *>(instr);
//            Var *loadVar = dynamic_cast<Var *>(load->left_value);
//            loadVar->replaceAllUsesWith(storeValue);
//            load->eraseFromParent();
//        }
//    }

    BB *bb = var->users.start()->parent;//唯一的使用基本块
    for(auto it = bb->instrs.begin(); it != bb->instrs.end(); ){
        Instr *instr = *it;
        ++it;
        if(auto storeInstr = dynamic_cast<StoreInstr *>(instr)){
            if(storeInstr->value == var || storeInstr->address == var){
                storeValue = storeInstr->value;
                storeInstr->eraseFromParent();
                continue;
            }
        }
        if(auto load = dynamic_cast<Load *>(instr)){
            if(load->right_value == var){
                Var *loadVar = dynamic_cast<Var *>(load->left_value);
                loadVar->replaceAllUsesWith(storeValue);
                load->eraseFromParent();
            }
        }
    }

    alloca->eraseFromParent();
}

void Mem2RegPass::ComputeLiveInBlocks(Alloca *alloca){
    liveInBlocks.clear();
    vector<BB *> liveInBlockWorklist(info.UsingBlocks.begin(), info.UsingBlocks.end());

    for(int i = 0; i != liveInBlockWorklist.size(); ++i){
        BB *bb = liveInBlockWorklist[i];

        if(!info.DefiningBlocks.count(bb))
            continue;

        for(list<Instr *>::const_iterator it = bb->instrs.begin();; ++it){
            if(auto storeInstr = dynamic_cast<StoreInstr *>(*it)){
                if(storeInstr->address != alloca->left_value)
                    continue;

                liveInBlockWorklist[i] = liveInBlockWorklist.back();
                liveInBlockWorklist.pop_back();
                --i;
                break;
            }

            if(auto load = dynamic_cast<Load *>(*it)){
                if(load->right_value == alloca->left_value)
                    break;
            }
        }
    }

    while(!liveInBlockWorklist.empty()){
        BB *bb = liveInBlockWorklist.back();
        liveInBlockWorklist.pop_back();

        if(!liveInBlocks.insert(bb).second)
            continue;

        for(auto pred : bb->preds){
            if(info.DefiningBlocks.count(pred))
                continue;

            liveInBlockWorklist.push_back(pred);
        }
    }
}

void Mem2RegPass::insertPhi(NormalFunc *func, Alloca *alloca){
    unordered_set<BB *> visited;

    while(!info.DefiningBlocks.empty()){
        BB *bb = *info.DefiningBlocks.begin();
        info.DefiningBlocks.erase(bb);
        for(auto df_bb : df[bb]){
            if(!visited.count(df_bb)){
                visited.insert(df_bb);
                if(liveInBlocks.count(df_bb)){
                    Type type = dynamic_cast<Var *>(alloca->left_value)->type;
                    Phi *phi = new Phi(func->new_Var(type.basic_type));
                    df_bb->push_f(phi);
                    phiToVarMap[phi] = dynamic_cast<Var *>(alloca->left_value);
                    if(!info.DefiningBlocks.count(df_bb))
                        info.DefiningBlocks.insert(df_bb);//迭代支配边界
                }
            }
        }
    }
}

void Mem2RegPass::RenamePass(NormalFunc *func){
    unordered_map<Var *, IRValue *> values;
    for(int allocaNum = 0; allocaNum != allocas.size(); allocaNum++){
        Var *var = dynamic_cast<Var *>(allocas[allocaNum]->left_value);
        if(var->isI32())
            values[var] = ConstPool.getIntConstant(0);
        else
            values[var] = ConstPool.getFloatConstant(0);
    }

    unordered_set<BB *> visited;
    vector<RenameData> renameStack;
    renameStack.emplace_back(RenameData(func->entry, nullptr, values));
    while(!renameStack.empty()){
        RenameData renameData = renameStack.back();
        renameStack.pop_back();

        BB *bb = renameData.bb;
        BB *pred = renameData.pred;
        unordered_map<Var *, IRValue *> currValues = renameData.values;

        //对插入的phi指令更新phi值
        for(auto instr : bb->instrs){
            if(auto phi = dynamic_cast<Phi *>(instr)){
                if(!phiToVarMap.count(phi)) continue;
                phi->add_incomingValue(pred, currValues[phiToVarMap[phi]]);
            } else
                break;
        }

        if(visited.count(bb))
            continue;
        visited.insert(bb);

        for(list<Instr *>::const_iterator it = bb->instrs.begin(); it != bb->instrs.end(); ){
            Instr *instr = *it;

            if(auto alloca = dynamic_cast<Alloca *>(instr)){
                Var *var = dynamic_cast<Var *>(alloca->left_value);
                if(currValues.count(var)){
                    it = alloca->eraseFromParent();
                } else
                    ++it;
            } else if(auto store = dynamic_cast<StoreInstr *>(instr)){
                Var *storeAddr = dynamic_cast<Var *>(store->address);
                if(currValues.count(storeAddr)){
                    currValues[storeAddr] = store->value;
                    it = store->eraseFromParent();
                } else
                    ++it;
            } else if(auto load = dynamic_cast<Load *>(instr)){
                Var *loadAddr = dynamic_cast<Var *>(load->right_value);
                if(currValues.count(loadAddr)){
                    Var *loadValue = dynamic_cast<Var *>(load->left_value);
                    loadValue->replaceAllUsesWith(currValues[loadAddr]);
                    it = load->eraseFromParent();
                } else
                    ++it;
            } else if(auto phi = dynamic_cast<Phi *>(instr)){
                Var *var = phiToVarMap[phi];
                currValues[var] = phi->left_value;
                ++it;
            } else{
                ++it;
            }
        }

        for(auto succ : bb->getSuccessor()){
            renameStack.emplace_back(RenameData(succ, bb, currValues));
        }
    }

    numberVar(func);
}

void Mem2RegPass::simplifyInstruction(){
    for(auto phi_var : phiToVarMap){
        Phi *phi = phi_var.first;
        unordered_map<BB *, IRValue *> incomings = phi->incomings;
        unordered_map<BB *, IRValue *>::const_iterator it = incomings.begin();
        IRValue *irValue = it->second;
        bool sameIncoming = true;
        for(; it != incomings.end(); ++it){
            if(irValue != it->second){
                sameIncoming = false;
                break;
            }
        }

        if(sameIncoming){
            Var *var = dynamic_cast<Var *>(phi->left_value);
            var->replaceAllUsesWith(irValue);
            phi->eraseFromParent();
        }
    }
}

void Mem2RegPass::PromoteMem2Reg(NormalFunc *func){
    BB *entry_bb = func->entry;

    allocas.clear();
    for(auto it = entry_bb->instrs.begin(); it != entry_bb->instrs.end(); ++it){
        if(Alloca *alloca = dynamic_cast<Alloca *>(*it)){
            if(isAllocaPromotable(alloca))
                allocas.push_back(alloca);
        }
    }
    if (allocas.empty())
        return;

    NumberReversePostorder(func, reversePostorder);
    CalculateIDom(func, reversePostorder, iDom);
    CalculateDomTree(func, iDom, domTree);
    CalculateDomers(func, domTree, domers);
    CalculateDF(func, iDom, df);

    phiToVarMap.clear();
    for(int allocaNum = 0; allocaNum != allocas.size(); allocaNum++){
        Alloca *alloca = allocas[allocaNum];
        Var *var = dynamic_cast<Var *>(alloca->left_value);

        if(var->users.empty()){
            alloca->eraseFromParent();
            continue;
        }

        info.AnalyzeAlloca(alloca);

        if(info.OnlyDef){
            if(rewriteSingleStoreAlloca(alloca)){//如果store不能支配load
                RemoveFromAllocas(allocaNum);
                continue;
            }
        }

        if(info.OnlyUsedInOneBlock){
            promoteSingleBlockAlloca(alloca);
            RemoveFromAllocas(allocaNum);
            continue;
        }

        ComputeLiveInBlocks(alloca);
        insertPhi(func, alloca);
    }

    RenamePass(func);

    simplifyInstruction();
}

void Mem2RegPass::run(CompileUnit &ir) {
    UserAnalysis(ir);
    for(auto func : ir.funcs){
        PromoteMem2Reg(func);
    }
}