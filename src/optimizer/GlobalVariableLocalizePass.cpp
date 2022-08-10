#include "GlobalVariableLocalizePass.h"

void GlobalVariableLocalizePass::GlobalVariableLocalize(CompileUnit &ir){
    for(auto func : ir.funcs){
        for(auto gv : func->directUsedGlobalVars){
            if(!gvUserFunc.count(gv)){
                gvUserFunc[gv] = {func};
            } else{
                gvUserFunc[gv].insert(func);
            }
        }
    }
    for(auto gv_userFunc : gvUserFunc){
        Var *globalVar = gv_userFunc.first;
        unordered_set<NormalFunc *> funcs = gv_userFunc.second;
        if(globalVar->type.array_dims.empty()){//标量全局变量
            if(funcs.size() == 1 && (*funcs.begin())->name == "@main"){//只有main函数直接使用到了该全局变量globalVar
                NormalFunc *func = *funcs.begin();
                BB *entry = func->entry;
                Var *localVar = func->new_Var(globalVar->type);
                Instr *alloca = new Alloca(localVar);
                auto it = entry->instrs.begin();
                while(it != entry->instrs.end()){
                    if(dynamic_cast<Alloca *>(*it))
                        ++it;
                    else
                        break;
                }
                it = entry->insert(it, alloca);//插入局部变量alloca
                for(++it; it != entry->instrs.end(); ){
                    if(dynamic_cast<StoreInstr *>(*it))
                        ++it;
                    else
                        break;
                }
                if(!globalVar->init_value.empty()){
                    Instr *store = new StoreInstr(globalVar->init_value[0], localVar);
                    entry->insert(it, store);//插入局部变量初始化指令
                }
                globalVar->replaceAllUsesWith(localVar);
            } else{
                for(auto func : funcs){//对所有直接使用到了该变量的函数
                    localizeOneFunc(globalVar, func);
                }
            }
        }
    }
}

void GlobalVariableLocalizePass::localizeOneFunc(Var *globalVar, NormalFunc *func){
    BB *entry = func->entry;
    Var *localVar = func->new_Var(globalVar->type);
    Var *globalVarValue = func->new_Var(globalVar->type.basic_type);//star = 0;
    for(auto it = globalVar->users.begin(); it != globalVar->users.end(); ){
        Instr *user = *it;
        ++it;
        if(user->parent->parent == func){
            user->replaceV1WithV2(globalVar, localVar);
        }
    }
    Instr *alloca = new Alloca(localVar);
    Instr *load = new Load(globalVarValue, globalVar);
    Instr *store = new StoreInstr(globalVarValue, localVar);
    localVar->users.pop_back();
    localVar->users.insert(localVar->users.begin(), store);//为了保持user的顺序，需要把此store指令放到localVar的user的最前面
    auto it = entry->instrs.begin();
    while(it != entry->instrs.end()){
        if(dynamic_cast<Alloca *>(*it))
            ++it;
        else
            break;
    }
    it = entry->insert(it, alloca);
    it = entry->insert(++it, load);
    it = entry->insert(++it, store);
    for(auto bb : func->bbs){
        for(it = bb->instrs.begin(); it != bb->instrs.end(); ++it){
            Instr *instr = *it;
            if(auto call = dynamic_cast<Call *>(instr)){
                if(auto normalFunc = dynamic_cast<NormalFunc *>(call->func)){
                    if(normalFunc->usedGlobalVars.count(globalVar)){//被调用的函数使用到了全局变量globalVar（包括非直接使用）
                        if(func->directWritedGlobalVars.count(globalVar)){//如果该函数对全局变量进行了写操作，需要将局部变量的值写入到全局变量
                            globalVarValue = func->new_Var(globalVar->type.basic_type);
                            load = new Load(globalVarValue, localVar);
                            store = new StoreInstr(globalVarValue, globalVar);
                            it = bb->insert(it, load);
                            ++it;//回到call的位置
                            it = bb->insert(it, store);
                            ++it;//回到call的位置
                        }
                        if(normalFunc->writedGlobalVars.count(globalVar)){//如果被调用的函数对全局变量进行了写操作，需要重新读取全局变量的值到局部变量
                            globalVarValue = func->new_Var(globalVar->type.basic_type);
                            load = new Load(globalVarValue, globalVar);
                            store = new StoreInstr(globalVarValue, localVar);
                            ++it;
                            it = bb->insert(it, load);
                            ++it;
                            it = bb->insert(it, store);
                        }
                    }
                }
            }
            if(auto ret = dynamic_cast<Return *>(instr)){
                if(func->directWritedGlobalVars.count(globalVar) && func->name != "@main"){//如果该函数对全局变量进行了写操作，需要将局部变量的值写入到全局变量
                    globalVarValue = func->new_Var(globalVar->type.basic_type);
                    load = new Load(globalVarValue, localVar);
                    store = new StoreInstr(globalVarValue, globalVar);
                    it = bb->insert(it, load);
                    ++it;
                    it = bb->insert(it, store);
                    ++it;
                }
            }
        }
    }
}

void GlobalVariableLocalizePass::run(CompileUnit &ir){
    AliasAnalasis(ir);
    FunctionAnalysis(ir);
    GlobalVariableLocalize(ir);
    for(auto func : ir.funcs){
        numberVar(func);
    }
}