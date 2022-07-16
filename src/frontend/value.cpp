#include <climits>

#include "common/common.hpp"
#include "common/errors.hpp"
#include "frontend/symbol_table.hpp"
#include "frontend/value.hpp"


#define check_and_return(x)                                            \
  if ((x) < INT32_MIN || (x) > INT32_MAX)                              \
    throw CompileTimeValueEvalFail("compile-time value out of bound"); \
  return CompileTimeValue{static_cast<int32_t>(x)};

#define binary_arithmetic_operation(opr)                                                    \
if(lhs.isInt && rhs.isInt){                                                                 \
    int64_t res = static_cast<int64_t>(lhs.intValue) opr static_cast<int64_t>(rhs.intValue);\
    check_and_return(res)                                                                   \
} else if(lhs.isInt && !rhs.isInt){                                                         \
    return CompileTimeValue{static_cast<float>(lhs.intValue) opr rhs.floatValue};           \
} else if(!lhs.isInt && rhs.isInt){                                                         \
    return CompileTimeValue{lhs.floatValue opr static_cast<float>(rhs.intValue)};           \
} else{                                                                                     \
    return CompileTimeValue{lhs.floatValue opr rhs.floatValue};                             \
}

#define binary_logic_operation(opr)                                                         \
if(lhs.isInt && rhs.isInt){                                                                 \
    return CompileTimeValue{lhs.intValue opr rhs.intValue};                                 \
} else if(lhs.isInt && !rhs.isInt){                                                         \
    return CompileTimeValue{lhs.intValue opr rhs.floatValue};                               \
} else if(!lhs.isInt && rhs.isInt){                                                         \
    return CompileTimeValue{lhs.floatValue opr rhs.intValue};                               \
} else{                                                                                     \
    return CompileTimeValue{lhs.floatValue opr rhs.floatValue};                             \
}


bool IRValue::assignable() const {
  return is_left_value && (!type.is_const) && (!type.is_array());
}

//======================================================================


CompileTimeValue CompileTimeValue::operator-() {
    if(isInt){
        if (intValue == INT_MIN) return CompileTimeValue{INT_MIN};
        int64_t res = -static_cast<int64_t>(intValue);
        check_and_return(res)
    } else{
        return CompileTimeValue{-static_cast<float>(floatValue)};
    }
}
CompileTimeValue CompileTimeValue::operator!() {
    if(isInt){
        return CompileTimeValue{!intValue};
    } else{
        return CompileTimeValue{!floatValue};
    }

}

CompileTimeValue operator+(CompileTimeValue lhs, CompileTimeValue rhs) {
    binary_arithmetic_operation(+)
}

CompileTimeValue operator-(CompileTimeValue lhs, CompileTimeValue rhs) {
    binary_arithmetic_operation(-)
}

CompileTimeValue operator*(CompileTimeValue lhs, CompileTimeValue rhs) {
    binary_arithmetic_operation(*)
}

CompileTimeValue operator/(CompileTimeValue lhs, CompileTimeValue rhs) {
    if((rhs.isInt && rhs.intValue == 0) || (!rhs.isInt && rhs.floatValue == 0))
        throw CompileTimeValueEvalFail("division by zero in compile-time constant evaluation");
    binary_arithmetic_operation(/)
}

CompileTimeValue operator%(CompileTimeValue lhs, CompileTimeValue rhs) {
    if(lhs.isInt && rhs.isInt){
        if (rhs.intValue == 0)
            throw CompileTimeValueEvalFail("division by zero in compile-time constant evaluation");
        int64_t res = static_cast<int64_t>(lhs.intValue) % static_cast<int64_t>(rhs.intValue);
        check_and_return(res)
    } else{
        throw CompileTimeValueEvalFail("float cannot perform modulo operations");
    }
}

CompileTimeValue operator<(CompileTimeValue lhs, CompileTimeValue rhs) {
    binary_logic_operation(<)
}

CompileTimeValue operator<=(CompileTimeValue lhs, CompileTimeValue rhs) {
    binary_logic_operation(<=)
}

CompileTimeValue operator==(CompileTimeValue lhs, CompileTimeValue rhs) {
    binary_logic_operation(==)
}

CompileTimeValue operator!=(CompileTimeValue lhs, CompileTimeValue rhs) {
    binary_logic_operation(!=)
}

CompileTimeValue operator&&(CompileTimeValue lhs, CompileTimeValue rhs) {
    binary_logic_operation(&&)
}

CompileTimeValue operator||(CompileTimeValue lhs, CompileTimeValue rhs) {
    binary_logic_operation(||)
}