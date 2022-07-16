#include "frontend/symbol_table.hpp"

#include "common/common.hpp"
#include "common/errors.hpp"

using std::string;
using std::unique_ptr;
using std::vector;

Type::Type() : is_const(false), omit_first_dim(false), is_int(true) {}

Type::Type(bool is_int) :  is_const(false), omit_first_dim(false), is_int(is_int){}

bool Type::is_array() const { return array_dims.size() > 0 || omit_first_dim; }

Type Type::deref_one_dim() const {
  if (!is_array())
    throw RuntimeError("Type::deref_one_dim called on a non-array type");
  Type ret = *this;
  if (ret.omit_first_dim) {
    ret.omit_first_dim = false;
  } else {//删除第一维
    ret.array_dims.erase(ret.array_dims.begin());
  }
  return ret;
}

size_t Type::count_array_dims() const {
  return omit_first_dim ? array_dims.size() + 1 : array_dims.size();
}

MemSize Type::count_elements() const {
  if (omit_first_dim)
    throw RuntimeError("Type::count_elements() called on a not sized type");
  MemSize ret = 1;
  for (MemSize i : array_dims) ret *= i;
  return ret;
}

MemSize Type::size() const { return INT_SIZE * count_elements(); }

bool Type::check_assign(const Type &rhs) const {
  if (omit_first_dim) {//缺省
    if (rhs.omit_first_dim) return array_dims == rhs.array_dims;//同时缺省
    if (rhs.array_dims.size() != array_dims.size() + 1) return false;
    for (size_t i = 1; i < rhs.array_dims.size(); ++i)
      if (rhs.array_dims[i] != array_dims[i - 1]) return false;//有一个维度大小不同，则没办法赋值
    return true;
  } else {//没有缺省
    return (!rhs.omit_first_dim) && array_dims == rhs.array_dims;
  }
}

bool Type::check_index(const vector<MemSize> &index) {
  if (index.size() != count_array_dims()) return false;
  if (omit_first_dim) {
    for (size_t i = 1; i < index.size(); ++i)
      if (index[i] >= array_dims[i - 1]) return false;
  } else {
    for (size_t i = 0; i < index.size(); ++i)
      if (index[i] >= array_dims[i]) return false;
  }
  return true;
}

//将Type视为为一维数组，index转化为数组的下标
MemSize Type::get_index(const vector<MemSize> &index) {//index=1,2
  MemSize step = 1, ret = 0;//step步长，初始为1
  size_t next = array_dims.size() - 1;//设array_dims=2,3，则next=1
  for (size_t i = index.size() - 1; i < index.size(); --i) {//i=1   i=0
    ret += index[i] * step;//ret=2  ret=5，从基本类型开始往上加
    if (next < array_dims.size()) {//1<2    0<2
      step *= array_dims[next];//step*=3    step*=2
      --next;//next=0   next=18446744073709551615
    }
  }
  return ret;//ret=5，也就是说a[1][2]是a1[2][3]的下标为5的元素
}

const Type Type::UnknownLengthArray = []() {
  Type type;
  type.is_int = true;
  type.omit_first_dim = true;
  return type;
}();

const Type Type::UnknownLengthFloatArray = []() {
    Type type;
    type.is_int = false;
    type.omit_first_dim = true;
    return type;
}();

FunctionInterface::FunctionInterface() : variadic(false) {}

FunctionTableEntry *FunctionTable::resolve(const string &name) {
  auto it = mapping.find(name);
  if (it != mapping.end())
    return it->second.get();
  else
    return nullptr;
}

void FunctionTable::register_func(const string &name, IR::Func *ir_func,
                                  const FunctionInterface &interface) {
  FunctionTableEntry *entry = new FunctionTableEntry();
  entry->ir_func = ir_func;
  entry->interface = interface;
  mapping[name] = unique_ptr<FunctionTableEntry>{entry};
}

VariableTable::VariableTable(VariableTable *_parent) : parent(_parent) {}

//查找
VariableTableEntry *VariableTable::resolve(const string &name) {
  auto it = mapping.find(name);
  if (it != mapping.end())
    return it->second.get();
  else
    return nullptr;
}

//递归查找
VariableTableEntry *VariableTable::recursively_resolve(const string &name) {
  auto it = mapping.find(name);
  if (it != mapping.end()) return it->second.get();
  if (parent) return parent->recursively_resolve(name);
  return nullptr;
}

//注册变量
void VariableTable::register_var(const string &name, IR::MemObject *ir_obj, const Type &type) {
  VariableTableEntry *entry = new VariableTableEntry();
  entry->ir_obj = ir_obj;
  entry->type = type;
  entry->arg_id = -1;
  mapping[name] = unique_ptr<VariableTableEntry>{entry};
}

//注册常量
void VariableTable::register_const(const string &name, IR::MemObject *ir_obj, const Type &type, std::vector<int32_t> init) {
  VariableTableEntry *entry = new VariableTableEntry();
  entry->ir_obj = ir_obj;
  entry->type = type;
  entry->arg_id = -1;
  entry->const_init = std::move(init);//常量初始化值
  mapping[name] = unique_ptr<VariableTableEntry>{entry};
}

void VariableTable::register_const(const string &name, IR::MemObject *ir_obj, const Type &type, std::vector<float> init) {
  VariableTableEntry *entry = new VariableTableEntry();
  entry->ir_obj = ir_obj;
  entry->type = type;
  entry->arg_id = -1;
  entry->const_float_init = std::move(init);//常量初始化值
  mapping[name] = unique_ptr<VariableTableEntry>{entry};
}