#include "Loop.h"

BB *Loop::getLatchBlock(){
    if(latchBlocks.size() == 1){
        return latchBlocks[0];
    }
    return nullptr;
}

Instr *Loop::getLatchCmpInstr(){
    BB *latchBlock = getLatchBlock();
    if(!latchBlock)
        return nullptr;

    Instr *instr = latchBlock->instrs.back();
    if(auto jump = dynamic_cast<Jump *>(instr))
        return nullptr;

    auto branch = dynamic_cast<Branch *>(instr);
    IRValue *cond = branch->cond;
    if(dynamic_cast<Constant *>(cond))
        return nullptr;

    return dynamic_cast<Var *>(cond)->def;
}

int Loop::getLoopDepth(){
    int depth = 0;
    for(Loop *curLoop = this; curLoop != nullptr; curLoop = curLoop->parent){
        depth++;
    }
    return depth;
}

BB *Loop::getPreHeader(){
    BB *preHeader = nullptr;
    int cnt = 0;
    for(auto pred : header->preds){
        bool flag = true;
        for(auto latchBlock : latchBlocks)//header的前驱只有entering和latch两种可能
            if(pred == latchBlock){
                flag = false;
                break;
            }
        if(flag){
            preHeader = pred;
            cnt++;
        }
    }
    if(cnt > 1)
        return nullptr;
    return preHeader;
}

void Loop::addBlock(BB *bb){
    Loop *loop = this;
    while(loop){
//        blocks.push_back(bb);
        blocks.insert(bb);
        loop = loop->parent;
    }
}

void Loop::removeBlock(BB *bb){
//    std::remove(blocks.begin(), blocks.end(), bb);
    blocks.erase(bb);
}

void Loop::addSubLoop(Loop *loop){
    subLoops.push_back(loop);
    loop->parent = this;
}

void Loop::removeSubLoop(Loop *loop){
    std::remove(subLoops.begin(), subLoops.end(), loop);
    loop->parent = nullptr;
}