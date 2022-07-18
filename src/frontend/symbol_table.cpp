#include "frontend/symbol_table.h"

Func *FunctionTable::resolve(const string &name) {
    auto it = mapping.find(name);
    if (it != mapping.end())
        return it->second;
    else
        return nullptr;
}

void FunctionTable::register_func(const string &name, Func *func) {
    mapping[name] = func;
}

Var *VariableTable::resolve(const string &name) {
    auto it = mapping.find(name);
    if (it != mapping.end())
        return it->second;
    else
        return nullptr;
}

Var *VariableTable::recursively_resolve(const string &name) {
    auto it = mapping.find(name);
    if (it != mapping.end()) return it->second;
    if (parent) return parent->recursively_resolve(name);
    return nullptr;
}

void VariableTable::register_var(const string &name, Var *var) {
    mapping[name] = var;
}



