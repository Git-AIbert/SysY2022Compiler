#include "BranchOptimizationPass.h"

void BranchOptimizationPass::mergeBBToPred(BB *bb, BB *pred){
    for(auto succ : bb->getSuccessor()){
        succ->preds.erase(bb);
        succ->preds.insert(pred);
        for(auto instr : succ->instrs){//将后继基本块的phi指令中的当前基本块改为前驱基本块
            if(auto phi = dynamic_cast<Phi *>(instr)){
                if(phi->incomings.count(bb)) {
                    phi->incomings[pred] = phi->incomings[bb];
                    phi->incomings.erase(bb);
                }
            } else
                break;
        }
    }

    pred->instrs.pop_back();//删除前驱基本块跳转指令
    //将当前基本块的指令移动到前驱基本块
    for(auto it = bb->instrs.begin(); it != bb->instrs.end(); ){
        Instr *instr = *it;
        if(auto phi = dynamic_cast<Phi *>(instr))//phi指令放到基本块首
            pred->push_f(phi);
        else//其他指令放到基本块尾
            pred->push(instr);
        it = bb->instrs.erase(it);
    }
}

void BranchOptimizationPass::removeBBFromPhiOfSucc(BB *bb, BB *succ){
    for(auto it = succ->instrs.begin(); it != succ->instrs.end(); ){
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
}

void BranchOptimizationPass::replacePhiOfSuccFromBBToPreds(BB *bb, BB *succ){
    for(auto instr : succ->instrs){
        if(auto phi = dynamic_cast<Phi *>(instr)){
            phi->replaceB1WithBs(bb, bb->preds);
        } else
            break;
    }
}

//控制流与数据是否相关，如果数据受控制流的影响，则不能删除该基本块
bool dataUnrelated(BB *succ, BB *bb){
    for(auto pred : bb->preds){//遍历当前节点所有的前驱
        if(succ->preds.count(pred)){//如果与后继有相同前驱
            for(auto instr : succ->instrs){
                if(auto phi = dynamic_cast<Phi *>(instr)){//查看后继所有的phi指令
                    if(phi->incomings[pred] != phi->incomings[bb])//如果后继的phi指令的incoming与 是否来自bb 相关
                        return false;
                } else
                    break;
            }
        }
    }
    return true;
}

void BranchOptimizationPass::branchOptimization(NormalFunc *func){//跳转指令优化，无用基本块删除
    unordered_set<BB *> visited;
    vector<BB *> Stack;
    bool changed = true;

//    int index = 1;
//    cout << "分支优化前：\n";
//    cout << *func << endl;
    while(changed){
        changed = false;
        visited.clear();
        Stack.clear();
        Stack.push_back(func->entry);

        while(!Stack.empty()){
            BB *bb = Stack.back();
            Stack.pop_back();

            if(visited.count(bb))
                continue;
            visited.insert(bb);
            if(auto branch = dynamic_cast<Branch *>(bb->instrs.back())){
                if(branch->target1 == branch->target0){//合并冗余分支指令
                    BB *succ = branch->target1;
                    branch->eraseFromParent();
                    bb->instrs.push_back(new Jump(succ));
                    //由于pred使用的是unordered_set，Phi指令使用的是unordered_map，所以不会出现冗余，不需要进行删除
                    //如果后继的phi节点只有一个incoming值，进行替换
                    for(auto it = succ->instrs.begin(); it != succ->instrs.end(); ){
                        Instr *instr = *it;
                        if(auto phi = dynamic_cast<Phi *>(instr)){
                            if(phi->incomings.size() == 1){
                                Var *var = dynamic_cast<Var *>(phi->left_value);
                                var->replaceAllUsesWith(phi->incomings.begin()->second);
                                it = phi->eraseFromParent();
                            } else{
                                ++it;
                            }
                        } else
                            break;
                    }
                    if(!visited.count(branch->target1))
                        Stack.push_back(branch->target1);
                    changed = true;
                    continue;
                }
                if(auto cond = dynamic_cast<BoolConstant *>(branch->cond)){//分支条件为常量
                    BB *retain_bb = nullptr, *remove_bb = nullptr;
                    if(cond->isTrue()){//跳转条件恒为真
                        retain_bb = branch->target1;
                        remove_bb = branch->target0;
                    } else{//跳转条件恒为假
                        retain_bb = branch->target0;
                        remove_bb = branch->target1;
                    }
                    remove_bb->preds.erase(bb);//被移除的边的基本块的前驱中删除本基本块，可能会产生不可达基本块，后面会进行处理
                    removeBBFromPhiOfSucc(bb, remove_bb);//被移除的基本块的phi指令删除来自该基本块的incoming
                    branch->eraseFromParent();
                    bb->instrs.push_back(new Jump(retain_bb));
                    if(!visited.count(retain_bb))
                        Stack.push_back(retain_bb);
                    changed = true;
                    continue;
                }
                if(!visited.count(branch->target1))
                    Stack.push_back(branch->target1);
                if(!visited.count(branch->target0))
                    Stack.push_back(branch->target0);
            } else if(auto jump = dynamic_cast<Jump *>(bb->instrs.back())){
                if(!visited.count(jump->target))
                    Stack.push_back(jump->target);
            }
        }

        vector<BB *> &bbs = func->bbs;
        for(int i = 0; i < bbs.size(); i++){
            BB *bb = bbs[i];
            if(!visited.count(bb)){//删除不可达基本块
                /*
                 *      口  对没有前驱的基本块进行删除
                 *      ⬇
                 *      口
                 */
                for(auto succ : bb->getSuccessor()){
                    if(visited.count(succ)){
                        removeBBFromPhiOfSucc(bb, succ);//将节点从后继的phi指令中删除
                        succ->preds.erase(bb);//将节点从后继的前驱中删除
                    }
                }
                delete bb;
                bbs.erase(bbs.begin() + i);
                i--;
                changed = true;
                continue;
            }
            if(bb->preds.size() == 1){//合并基本块
                /*
                 *      口
                 *      ⬇
                 *      口  将该基本块融合到前驱基本块
                 */
                BB *pred = *(bb->preds.begin());
                vector<BB *> pred_successors = pred->getSuccessor();
                if(pred_successors.size() == 1 && pred_successors[0] == bb){//前驱基本块的后继唯一且为当前基本块
                    mergeBBToPred(bb, pred);//将当前基本块融合到前驱基本块
                    delete bb;
                    bbs.erase(bbs.begin() + i);
                    i--;
                    changed = true;
                    continue;
                }
            }
            if(bb->instrs.size() == 1 && i){//删除只有跳转指令的空基本块，且不能是入口基本块//TODO:删除只有跳转指令和Phi指令的基本块
                if(auto jump = dynamic_cast<Jump *>(bb->instrs.back())){//当前基本块只有一条跳转jump指令
                    BB *succ = jump->target;
                    if(dataUnrelated(succ, bb)){
                        for(auto pred : bb->preds){//将前驱跳转指令中的基本块换成后继
                            dynamic_cast<ControlInstr *>(pred->instrs.back())->replaceB1WithB2(bb, succ);
                        }
                        succ->add_preds(bb->preds);//前驱添加到后继的前驱
                        replacePhiOfSuccFromBBToPreds(bb, succ);//将后继phi指令中的基本块换成前驱
                        succ->delete_pred(bb);//把该节点从后继的前驱中删除
                        delete bb;
                        bbs.erase(bbs.begin() + i);
                        i--;
                        changed = true;
                    }
                }
            }
        }
//        cout << "第" + to_string(index++) + "轮：\n";
//        cout << *func << endl;
    }
}

void BranchOptimizationPass::run(CompileUnit &ir) {
    for(auto func : ir.funcs){
        branchOptimization(func);
        numberVar(func);
    }
}