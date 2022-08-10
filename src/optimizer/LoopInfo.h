#pragma once
#include "frontend/ir.h"
#include "optimizer/Pass.h"
#include "optimizer/Loop.h"

struct LoopInfo {
    unordered_map<BB *, Loop *> bbLoopMap;
    vector<Loop *> topLevelLoops;
    vector<Loop *> allLoops;

    Loop *getLoopForBB(BB *bb);

    int getLoopDepthForBB(BB *bb);

    bool isHeader(BB *bb);

    void discoverAndMapSubloop(BB *header, unordered_map<BB *, unordered_set<BB *>> &domTree, unordered_map<BB *, unordered_set<BB *>> &domers);

    void insertIntoLoop(BB *bb, unordered_set<BB *> &visited);

    void computeAllLoops();

    void computeExitingAndExitBlocks();

    void computeLatchBlocks();

    void computeMemoryWriteInstrs();

    void computeLoopInfo(NormalFunc *func, unordered_map<BB *, unordered_set<BB *>> &domTree, unordered_map<BB *, unordered_set<BB *>> &domers);

};