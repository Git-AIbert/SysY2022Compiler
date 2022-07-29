#pragma once

#include <unordered_set>
#include "frontend/ir.h"

using namespace std;
using namespace IR;


class Pass{
public:
    virtual void run() = 0;
};

void numberVar(NormalFunc *func);
void NumberReversePostorder(BB *bb, unordered_set<BB *> &visited, vector<BB *> &reversePostorder);
void CalculateIDom(NormalFunc *func, unordered_map<BB *, BB *> &iDom);
BB *intersect(BB *b1, BB *b2, unordered_map<BB *, int> blockToReversePostorder, unordered_map<BB *, BB *> &iDom);
