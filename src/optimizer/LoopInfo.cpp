#include "LoopInfo.h"

Loop *LoopInfo::getLoopForBB(BB *bb){
    if(bbLoopMap.count(bb))
        return bbLoopMap[bb];
    else
        return nullptr;
}

int LoopInfo::getLoopDepthForBB(BB *bb){
    if(!bbLoopMap.count(bb))
        return 0;
    return bbLoopMap[bb]->getLoopDepth();
}

bool LoopInfo::isHeader(BB *bb){
    if(!bbLoopMap.count(bb))
        return false;
    return bb == bbLoopMap[bb]->header;
}

void LoopInfo::discoverAndMapSubloop(BB *header, unordered_map<BB *, unordered_set<BB *>> &domTree, unordered_map<BB *, unordered_set<BB *>> &domers){
    vector<BB *> backedges;
    for(auto child : domTree[header])
        discoverAndMapSubloop(child, domTree, domers);
    //按照支配树后序遍历
    for(auto pred : header->preds){//找到所有回边
        if(domers[pred].count(header)){
            backedges.emplace_back(pred);
        }
    }
    if(!backedges.empty()){//从回边开始沿着逆向控制流找到整个循环
        Loop *loop = new Loop(header);
        while(!backedges.empty()){
            BB *bb = backedges.back();
            backedges.pop_back();
            Loop *subLoop = getLoopForBB(bb);
            if(!subLoop){//bb不在循环内
                bbLoopMap[bb] = loop;//***该基本块在loop循环内***
                if(bb == loop->header)
                    continue;

                for(auto pred : bb->preds){//将当前节点的前驱加入backedges
                    backedges.push_back(pred);
                }
            } else{//bb已经在循环内
                while(subLoop->parent)//找到该基本块所在的最外层循环
                    subLoop = subLoop->parent;
                if(subLoop == loop)
                    continue;

                subLoop->parent = loop;//***最外层循环的父循环是loop***
                for(auto subHeaderPred : subLoop->header->preds){//因为子循环内的节点己经被遍历过了，直接将最外层子循环头的前驱加入backedges
                    if(!bbLoopMap.count(subHeaderPred) || bbLoopMap[subHeaderPred] != subLoop){
                        backedges.push_back(subHeaderPred);
                    }
                }
            }
        }
    }
}

void LoopInfo::insertIntoLoop(BB *bb, unordered_set<BB *> &visited){
    if(visited.count(bb))
        return;
    visited.insert(bb);

    for(auto succ : bb->getSuccessor()){
        insertIntoLoop(succ, visited);
    }

    Loop *loop = getLoopForBB(bb);
    if(loop && bb == loop->header){//该基本块是循环头
        if(loop->parent){
            loop->parent->subLoops.push_back(loop);
        } else{
            topLevelLoops.push_back(loop);
        }

//        std::reverse(++loop->blocks.begin(), loop->blocks.end());//反转除header外的基本块
        std::reverse(loop->subLoops.begin(), loop->subLoops.end());//反转子循环

        loop = loop->parent;
    }

    for(; loop; loop = loop->parent)
        loop->addBlock(bb);
}

void LoopInfo::computeAllLoops(){
    vector<Loop *> loopStack;
    allLoops.insert(allLoops.begin(), topLevelLoops.begin(), topLevelLoops.end());
    loopStack.insert(loopStack.begin(), topLevelLoops.begin(), topLevelLoops.end());

    while(!loopStack.empty()){
        Loop *loop = loopStack.back();
        loopStack.pop_back();

        if(!loop->subLoops.empty()){
            allLoops.insert(allLoops.end(), loop->subLoops.begin(), loop->subLoops.end());
            loopStack.insert(loopStack.end(), loop->subLoops.begin(), loop->subLoops.end());
        }
    }
}

void LoopInfo::computeExitingAndExitBlocks(){
    for(auto loop : allLoops){
        for(auto bb : loop->blocks){
            for(auto succ : bb->getSuccessor()){
                if(!loop->blocks.count(succ)){
                    loop->exitingBlocks.insert(bb);
                    loop->exitBlocks.insert(succ);
                }
            }
        }
    }
}

void LoopInfo::computeLatchBlocks(){
    for(auto loop : allLoops){
        for(auto pred : loop->header->preds){//header的循环内前驱
            if(loop->blocks.count(pred))//属于循环的前驱是latch
                loop->latchBlocks.push_back(pred);
        }
    }
}

void LoopInfo::computeMemoryWriteInstrs(){
    for(auto loop : allLoops){
        loop->storeInstrs.clear();
        loop->calls.clear();
        for(auto bb : loop->blocks){
            for(auto instr : bb->instrs){
                if(auto store = dynamic_cast<StoreInstr *>(instr)){
                    loop->storeInstrs.push_back(store);
                }
                if(auto call = dynamic_cast<Call *>(instr)){
                    loop->calls.push_back(call);
                }
            }
        }
    }
}

void LoopInfo::computeLoopInfo(NormalFunc *func, unordered_map<BB *, unordered_set<BB *>> &domTree, unordered_map<BB *, unordered_set<BB *>> &domers){
    discoverAndMapSubloop(func->entry, domTree, domers);
    unordered_set<BB *> visited;
    insertIntoLoop(func->entry, visited);
    computeAllLoops();
    computeExitingAndExitBlocks();
    computeLatchBlocks();
    computeMemoryWriteInstrs();
}