#pragma once
#include "frontend/ir.h"

using namespace IR;

struct Loop {
    Loop *parent;
    BB *header;
    vector<Loop *> subLoops;
//    vector<BB *> blocks;
    unordered_set<BB *> blocks;

    unordered_set<BB *> exitingBlocks;
    unordered_set<BB *> exitBlocks;
    vector<BB *> latchBlocks;

    Loop(BB *header) : header(header), parent(nullptr){
//        blocks.push_back(header);
        blocks.insert(header);
    }

    BB *getLatchBlock();

    Instr *getLatchCmpInstr();

    int getLoopDepth();

    BB *getPreHeader();

    void addBlock(BB *bb);

    void removeBlock(BB *bb);

    void addSubLoop(Loop *loop);

    void removeSubLoop(Loop *loop);
};
