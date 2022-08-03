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



