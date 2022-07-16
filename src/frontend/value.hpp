#pragma once
#include <cstdint>
#include <utility>

#include "frontend/symbol_table.hpp"
#include "optimizer/ir.hpp"

// when visiting int expression, return IRValue
// when visiting bool expression, return CondJumpList

struct IRValue {
  Type type;
  bool is_left_value;
  IR::Reg reg;  // if is_left_value, it's the address instead of the value

  IRValue(){}
  IRValue(Type type, bool is_left_value, IR::Reg reg) : type(type), is_left_value(is_left_value), reg(std::move(reg)){}
  IRValue(bool is_int, bool is_left_value, IR::Reg reg) : type(is_int), is_left_value(is_left_value), reg(std::move(reg)){}

  bool isInt() const {return type.is_int;}
  bool assignable() const;  // left value, not array and not constant
};

struct CondJumpList {
  std::vector<IR::BB**> true_list, false_list;//（等待填充（目的基本块地址））的地址，由于这些跳转还不知道目的地址，需要后面再来填充，是否可以考虑做为一个栈
};

struct CompileTimeValue {
    union{
        int intValue;
        float floatValue;
    };
    bool isInt;

    CompileTimeValue(){}
    explicit CompileTimeValue(int v) : intValue(v),isInt(true){}
    explicit CompileTimeValue(float v) : floatValue(v),isInt(false){}

    CompileTimeValue operator-();
    CompileTimeValue operator!();
};

// operators with range checking
CompileTimeValue operator+(CompileTimeValue lhs, CompileTimeValue rhs);
CompileTimeValue operator-(CompileTimeValue lhs, CompileTimeValue rhs);
CompileTimeValue operator*(CompileTimeValue lhs, CompileTimeValue rhs);
CompileTimeValue operator/(CompileTimeValue lhs, CompileTimeValue rhs);
CompileTimeValue operator%(CompileTimeValue lhs, CompileTimeValue rhs);
CompileTimeValue operator<(CompileTimeValue lhs, CompileTimeValue rhs);
CompileTimeValue operator<=(CompileTimeValue lhs, CompileTimeValue rhs);
CompileTimeValue operator==(CompileTimeValue lhs, CompileTimeValue rhs);
CompileTimeValue operator!=(CompileTimeValue lhs, CompileTimeValue rhs);
CompileTimeValue operator&&(CompileTimeValue lhs, CompileTimeValue rhs);
CompileTimeValue operator||(CompileTimeValue lhs, CompileTimeValue rhs);