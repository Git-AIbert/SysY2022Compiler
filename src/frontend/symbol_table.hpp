#pragma once

#include <cstdint>
#include <map>
#include <string>
#include <variant>
#include <vector>

#include "common/common.hpp"
//#include "frontend/init_value.hpp"
//#include "frontend/exp_value.hpp"
#include "optimizer/ir.hpp"

//类型
struct Type {
  std::vector<MemSize> array_dims;//每个维度的大小
  bool is_const, omit_first_dim, is_int;//是否为常量，是否省略第一维


  Type();
  Type(bool is_int);
  bool is_array() const;       // array_dims not empty || omit_first_dim
  Type deref_one_dim() const;  // throw when not array. return the type where
                               // the first dimension is removed
  size_t count_array_dims() const;
  MemSize count_elements() const;
  MemSize size() const;
  bool check_assign(const Type &rhs) const;  // don't check is_const
  bool check_index(const std::vector<MemSize> &index);
  MemSize get_index(const std::vector<MemSize> &index);  // call when check_index is true

  static const Type UnknownLengthArray;
  static const Type UnknownLengthFloatArray;
};

struct StringType {};

//函数接口，包括函数返回值类型，函数参数向量，variadic？？？
struct FunctionInterface {
  bool return_value_non_void, variadic, return_value_is_int;
  std::vector<std::variant<Type, StringType>> args_type;

  FunctionInterface();
};

//函数表入口
struct FunctionTableEntry {
  IR::Func *ir_func;
  FunctionInterface interface;
};

//函数表
struct FunctionTable {
  std::map<std::string, std::unique_ptr<FunctionTableEntry>> mapping;

  FunctionTableEntry *resolve(const std::string &name);
  void register_func(const std::string &name, IR::Func *ir_func,
                     const FunctionInterface &interface);
};

//变量表入口
struct VariableTableEntry {
  IR::MemObject *ir_obj;//内存位置
  Type type;//类型
  int arg_id;                       // -1 if not array parameter
  std::vector<int32_t> const_init;  // empty when !type.is_const
  std::vector<float> const_float_init;
};

//变量表
struct VariableTable {
  //mapping保存变量表入口
  std::map<std::string, std::unique_ptr<VariableTableEntry>> mapping;
  //父变量表指针
  VariableTable *parent;

  VariableTable(VariableTable *_parent);

  VariableTableEntry *resolve(const std::string &name);
  //递归查找
  VariableTableEntry *recursively_resolve(const std::string &name);
  //注册变量
  void register_var(const std::string &name, IR::MemObject *ir_obj,
                    const Type &type);
  //注册常量
  void register_const(const std::string &name, IR::MemObject *ir_obj,
                      const Type &type, std::vector<int32_t> init);
  void register_const(const std::string &name, IR::MemObject *ir_obj,
                      const Type &type, std::vector<float> init);
};
