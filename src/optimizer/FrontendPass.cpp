#include "FrontendPass.h"

void FrontendPass::dfs_visit_bb(BB *bb, BB *pre){
    bb->add_pred(pre);
    if(visited.count(bb) == 0){//第一次访问
        visited.insert(bb);
        if(!bb->instrs.empty() && dynamic_cast<ControlInstr *>(bb->instrs.back())){
            if(auto jump = dynamic_cast<Jump *>(bb->instrs.back())){
                dfs_visit_bb(jump->target, bb);
            }
            if(auto branch = dynamic_cast<Branch *>(bb->instrs.back())){
                dfs_visit_bb(branch->target1, bb);
                dfs_visit_bb(branch->target0, bb);
            }
        }
    }
}

void FrontendPass::standardIR(NormalFunc *func){
    vector<BB *> &bbs = func->bbs;

    BB *return_bb = bbs[1];//将返回基本块放到最后
    bbs.erase(bbs.begin() + 1);
    bbs.push_back(return_bb);

    BB *entry_bb = bbs[0];
    auto entry_iter = ++entry_bb->instrs.begin();
    //将入口基本块的alloca指令放到基本块的前面
    for(auto it = ++entry_bb->instrs.begin(); it != entry_bb->instrs.end();){
        Instr *instr = *it;
        if(it != entry_iter && dynamic_cast<Alloca *>(instr)){
            it = entry_bb->erase(it);//必须先删除再插入，先插入会覆盖map
            entry_bb->insert(entry_iter, instr);
        } else
            ++it;
    }
    for(int i = 1; i < bbs.size(); i++){//将alloca指令全部放到入口基本块
        QList<Instr *> &instrs = bbs[i]->instrs;
        for(auto it = instrs.begin(); it != instrs.end(); ){
            Instr *instr = *it;
            if(dynamic_cast<Alloca *>(instr)){
                it = bbs[i]->erase(it);
                entry_bb->insert(entry_iter, instr);
            } else
                ++it;
        }
    }

    visited.clear();
    dfs_visit_bb(entry_bb, entry_bb);
    for(int i = 0; i < bbs.size(); i++){
        BB *bb = bbs[i];
        if(!visited.count(bb)){//删除无用基本块
            delete bb;
            bbs.erase(bbs.begin() + i);
            i--;
            continue;
        }
        if(bb->preds.size() == 1){//融合基本块
            BB *pred = *(bb->preds.begin());
            vector<BB *> successors = pred->getSuccessor();
            if(successors.size() == 1 && successors[0] == bb){
                pred->instrs.pop_back();//前驱节点删除跳转指令
                for(auto it = bb->instrs.begin(); it != bb->instrs.end(); ){
                    pred->push(*it);
                    it = bb->instrs.erase(it);
                }
                delete bb;
                bbs.erase(bbs.begin() + i);
                i--;
            }
        }
    }


}

void FrontendPass::run() {
    for(auto func : ir.funcs){
        standardIR(func);
        numberVar(func);
    }
}