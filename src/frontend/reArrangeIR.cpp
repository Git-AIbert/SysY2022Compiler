#include <algorithm>
#include "reArrangeIR.h"
using namespace IR;

void reArrangeIR(CompileUnit &ir){
    for(auto& func : ir.funcs){
        map<string, string> mapping;
        int max_id = (int)func.second->args.size();
        vector<BB *> &bbs = func.second->bbs;

        BB *return_bb = bbs[1];//将返回基本块放到最后
        bbs.erase(bbs.begin() + 1);
        bbs.push_back(return_bb);

        BB *entry_bb = bbs[0];
        auto entry_iter = ++entry_bb->instrs.begin();
        //将入口基本块的alloca指令放到基本块的前面
        for(auto instr = ++entry_bb->instrs.begin(); instr != entry_bb->instrs.end(); ++instr){
            if(dynamic_cast<Alloca *>(*instr) && instr != entry_iter){
                entry_bb->instrs.insert(entry_iter, *instr);
                entry_bb->instrs.erase(instr);
            }
        }
        for(int i = 1; i < bbs.size(); i++){//将alloca指令全部放到入口基本块
            list<Instr *> &instrs = bbs[i]->instrs;
            for(auto instr = instrs.begin(); instr != instrs.end(); ++instr){
                if(dynamic_cast<Alloca *>(*instr)){
                    entry_bb->instrs.insert(entry_iter, *instr);
                    instrs.erase(instr);
                }
            }
        }

        for(int i = 0; i < bbs.size(); i++){
            if(bbs[i]->instrs.empty()){//删除空基本块
                delete bbs[i];
                bbs.erase(bbs.begin() + i);
                i--;
                continue;
            }
            bbs[i]->name = '%' + to_string(max_id++);//重新命名
            for(auto instr : bbs[i]->instrs){
                if(auto isVarWriteInstr = dynamic_cast<VarWriteInstr *>(instr)){
                    if(Var *var = dynamic_cast<Var *>(isVarWriteInstr->left_value)){
                        var->name = '%' + to_string(max_id++);
                    }
                }
            }
        }
    }
}
