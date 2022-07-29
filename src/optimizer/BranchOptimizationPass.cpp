#include "BranchOptimizationPass.h"

void BranchOptimizationPass::branchOptimization(NormalFunc *func){//跳转指令优化，无用基本块删除
    unordered_set<BB *> visited;
    stack<BB *> Stack;

    Stack.push(func->entry);

    while(!Stack.empty()){
        BB *bb = Stack.top();
        Stack.pop();

        visited.insert(bb);
        if(auto branch = dynamic_cast<Branch *>(bb->instrs.back())){
            if(auto cond = dynamic_cast<BoolConstant *>(branch->cond)){
                BB *retain_bb = nullptr, *remove_bb = nullptr;
                if(cond->isTrue()){//跳转条件恒为真
                    retain_bb = branch->target1;
                    remove_bb = branch->target0;
                } else{//跳转条件恒为假
                    retain_bb = branch->target0;
                    remove_bb = branch->target1;
                }
                remove_bb->preds.erase(bb);
                for(auto it = remove_bb->instrs.begin(); it != remove_bb->instrs.end(); ){
                    Instr *instr = *it;
                    if(auto phi = dynamic_cast<Phi *>(instr)){
                        if(phi->incomings.count(bb)){
                            phi->incomings.erase(bb);
                        }
                        if(phi->incomings.size() == 1){
                            Var *var = dynamic_cast<Var *>(phi->left_value);
                            var->replaceAllUsesWith(phi->incomings.begin()->second);
                            it = phi->eraseFromParent();
                            continue;
                        }
                        ++it;
                    } else
                        break;
                }
                branch->eraseFromParent();
                bb->instrs.push_back(new Jump(retain_bb));

                if(!visited.count(retain_bb))
                    Stack.push(retain_bb);
            } else{
                if(!visited.count(branch->target1))
                    Stack.push(branch->target1);
                if(!visited.count(branch->target0))
                    Stack.push(branch->target0);
            }
        } else if(auto jump = dynamic_cast<Jump *>(bb->instrs.back())){
            if(!visited.count(jump->target))
                Stack.push(jump->target);
        }
    }

    vector<BB *> &bbs = func->bbs;
    for(int i = 0; i < bbs.size(); i++){
        BB *bb = bbs[i];
        if(!visited.count(bb)){//删除无用基本块
            delete bb;
            bbs.erase(bbs.begin() + i);
            i--;
            continue;
        }
        if(bb->preds.size() == 1){
            BB *pred = *(bb->preds.begin());
            vector<BB *> successors = pred->getSuccessor();
            if(successors.size() == 1 && successors[0] == bb){//前驱基本块的后继唯一且为当前基本块
                bb->merge_to(pred);//将当前基本块融合到前驱基本块
                delete bb;
                bbs.erase(bbs.begin() + i);
                i--;
            }
        }
    }
}

void BranchOptimizationPass::run() {
    for(auto func : ir.funcs){
        branchOptimization(func);
        numberVar(func);
    }
}