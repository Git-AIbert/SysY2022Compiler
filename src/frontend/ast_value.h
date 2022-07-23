#pragma once
#include <vector>

#include "frontend/ir.h"


using namespace IR;

struct ExpValue{
    IRValue *value;
    bool is_left_value;
};

struct CondJumpList{
    vector<BB **> true_list, false_list;
};
