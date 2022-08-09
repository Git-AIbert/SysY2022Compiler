#pragma once

#include <unordered_set>
#include "frontend/ir.h"

using namespace std;
using namespace IR;


class Pass{
public:
    virtual void run(CompileUnit &ir) = 0;
};

void numberVar(NormalFunc *func);
void recursiveRP(BB *bb, unordered_set<BB *> &visited, vector<BB *> &reversePostorder);
void NumberReversePostorder(NormalFunc *func, vector<BB *> &reversePostorder);
BB *intersect(BB *b1, BB *b2, unordered_map<BB *, int> blockToReversePostorder, unordered_map<BB *, BB *> &iDom);
void CalculateIDom(NormalFunc *func, vector<BB *> &reversePostorderToBlock, unordered_map<BB *, BB *> &iDom);
void CalculateDF(NormalFunc *func, unordered_map<BB *, BB *> &iDom, unordered_map<BB *,vector<BB *>> &df);
void CalculateDomTree(NormalFunc *func, unordered_map<BB *, BB *> &iDom, unordered_map<BB *, unordered_set<BB *>> &domTree);
void dfs_compute_domers(BB *bb, unordered_set<BB *> doms, unordered_map<BB *, unordered_set<BB *>> &domTree, unordered_map<BB *, unordered_set<BB *>> &domers);
void CalculateDomers(NormalFunc *func, unordered_map<BB *, unordered_set<BB *>> &domTree, unordered_map<BB *, unordered_set<BB *>> &domers);
void AliasAnalasis(CompileUnit &ir);
void FunctionAnalysis(CompileUnit &ir);
void UserAnalysis(CompileUnit &ir);

class HashFunc {
public:
    int operator()(const VarWriteInstr *A) const {
        return 0;
    }
};