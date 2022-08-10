#pragma once

#include <map>

#include "frontend/ir.h"
using namespace std;
using namespace IR;


struct FunctionTable{
    map<string, Func *> mapping;

    Func *resolve(const std::string &name);
    void register_func(const string &name, Func *func);
};

struct VariableTable{
    VariableTable *parent;
    map<string, Var *> mapping;

    VariableTable(VariableTable *_parent) : parent(_parent){}
    Var *resolve(const std::string &name);
    Var *recursively_resolve(const std::string &name);
    void register_var(const string &name, Var *var);
};
