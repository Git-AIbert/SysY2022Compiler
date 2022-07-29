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

void NumberReversePostorder(BB *bb, unordered_set<BB *> &visited, vector<BB *> &reversePostorder){
    visited.insert(bb);

    for(auto succ : bb->getSuccessor()){
        if(!visited.count(succ))
            NumberReversePostorder(succ, visited, reversePostorder);
    }

    reversePostorder.push_back(bb);//后序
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

void CalculateIDom(NormalFunc *func, unordered_map<BB *, BB *> &iDom){
    iDom.clear();

    unordered_set<BB *> visited;
    vector<BB *> reversePostorderToBlock;
    unordered_map<BB *, int> blockToReversePostorder;

    NumberReversePostorder(func->entry, visited, reversePostorderToBlock);

    for(int i = 0; i < reversePostorderToBlock.size(); i++){
        blockToReversePostorder[reversePostorderToBlock[i]] = i;
    }

    for(auto bb : func->bbs){
        iDom[bb] = nullptr;
    }
    iDom[func->entry] = func->entry;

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
}
//void Mem2RegPass::CalculateIDom(NormalFunc *func){
//    iDom.clear();
//
//    unordered_set<BB *> visited;
//    vector<BB *> reversePostorderToBlock;
//    unordered_map<BB *, int> blockToReversePostorder;
//
//    NumberReversePostorder(func->entry, visited, reversePostorderToBlock);
//
//    for(int i = 0; i < reversePostorderToBlock.size(); i++){
//        blockToReversePostorder[reversePostorderToBlock[i]] = i;
//    }
//
//    for(auto bb : func->bbs){
//        iDom[bb] = nullptr;
//    }
//    iDom[func->entry] = func->entry;
//
//    bool changed = true;
//    while(changed){
//        changed = false;
//        for(int i = reversePostorderToBlock.size() - 1; i >= 0; i--){
//            BB *bb = reversePostorderToBlock[i];
//            vector<BB *> &preds = bb->preds;
//
//            BB *new_idom = preds[0];
//            for(int j = 1; j < preds.size(); j++){
//                BB *p = preds[j];
//                if(iDom[p]){
//                    new_idom = intersect(p, new_idom, blockToReversePostorder);
//                }
//            }
//            if(iDom[bb] != new_idom){
//                iDom[bb] = new_idom;
//                changed = true;
//            }
//        }
//    }
//}

