#pragma once

#include <unordered_map>
#include <unordered_set>

#include "optimizer/Pass.h"

using namespace std;
using namespace IR;

struct AllocaInfo{
    unordered_set<BB *> DefiningBlocks;
    unordered_set<BB *> UsingBlocks;

    bool OnlyDef;//变量只有一个定义
    StoreInstr *OnlyStore;//唯一的store指令
    bool OnlyUsedInOneBlock;//只在一个基本块内用到该变量
    BB *OnlyBlock;//唯一用到的基本块


    void clear();
    void AnalyzeAlloca(Alloca *alloca);
};

struct RenameData{
    BB *bb;
    BB *pred;
    unordered_map<Var *, IRValue *> values;

    RenameData(BB *bb, BB *pred, unordered_map<Var *, IRValue *> values) : bb(bb), pred(pred), values(values){}
};

class Mem2RegPass : Pass{
    CompileUnit &ir;

    //函数信息
    unordered_map<BB *, BB *> iDom;
    unordered_map<BB *,vector<BB *>> df;
    vector<Alloca *> allocas;
    unordered_map<Phi *, Var *> phiToVarMap;

    //变量信息
    AllocaInfo info;
    unordered_set<BB *> liveInBlocks;

    bool isAllocaPromotable(Alloca *alloca);
    void CalculateDF(NormalFunc *func);
    void RemoveFromAllocas(int &AllocaIdx);
    void rewriteSingleStoreAlloca(Alloca *alloca);
    void promoteSingleBlockAlloca(Alloca *alloca);
    void ComputeLiveInBlocks(Alloca *alloca);
    void insertPhi(NormalFunc *func, Alloca *alloca);
    void RenamePass(NormalFunc *func);
    void simplifyInstruction();
    void PromoteMem2Reg(NormalFunc *func);

public:
    Mem2RegPass(CompileUnit &ir) : ir(ir){}
    void run() override;
};


