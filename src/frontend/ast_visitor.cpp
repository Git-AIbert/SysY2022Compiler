#include "frontend/ast_visitor.hpp"

#include <variant>

#include "common/common.hpp"
#include "common/errors.hpp"
#include "frontend/exp_value.hpp"
#include "frontend/init_value.hpp"
#include "frontend/symbol_table.hpp"

using std::optional;
using std::pair;
using std::string;
using std::variant;
using std::vector;

//注册库函数，name函数名，return_non_void是否返回非void，参数列表
void ASTVisitor::register_lib_function(string name, bool return_non_void, vector<variant<Type, StringType>> params) {
  FunctionInterface interface;
  interface.return_value_non_void = return_non_void;
  interface.args_type = params;
  assert(ir.lib_funcs.find(name) != ir.lib_funcs.end());
  IR::LibFunc *ir_func = ir.lib_funcs[name].get();
  functions.register_func(name, ir_func, interface);
}

//注册所有库函数，因为语言定义里没有引入，需要在中间代码生成阶段声明所有库函数
void ASTVisitor::register_lib_functions() {
  register_lib_function("getint", true, {});
  register_lib_function("getch", true, {});
  register_lib_function("getarray", true, {Type::UnknownLengthArray});
  register_lib_function("putint", false, {Type{}});
  register_lib_function("putch", false, {Type{}});
  register_lib_function("putarray", false, {Type{}, Type::UnknownLengthArray});
  register_lib_function("putf", false, {StringType{}});
  functions.resolve("putf")->interface.variadic = true;
  register_lib_function("starttime", false, {});
  register_lib_function("stoptime", false, {});
}

//获取数组的维度
vector<MemSize> ASTVisitor::get_array_dims(vector<SysYParser::ConstExpContext *> dims) {
  vector<MemSize> ret;//每个维度大小的列表
  ret.reserve(dims.size());
  for (auto i : dims) {
    CompileTimeValue cur = i->accept(this);
    if (cur.value < 0) throw NegativeArraySize();
    ret.push_back(static_cast<MemSize>(cur.value));
  }
  return ret;
}

//CondJumpList转换为IRValue，相当于将布尔值转换为整数值，如-!1
IRValue ASTVisitor::to_IRValue(antlrcpp::Any value) {
  if (value.isNull()) throw VoidFuncReturnValueUsed();
  if (value.is<IRValue>()) return value.as<IRValue>();
  assert(value.is<CondJumpList>());
  CondJumpList jump_list = value;
  IR::BB *true_bb = new_BB(), *false_bb = new_BB(), *res_bb = new_BB();//分配几个基本块
  for (IR::BB **i : jump_list.true_list) (*i) = true_bb;
  for (IR::BB **i : jump_list.false_list) (*i) = false_bb;
  IR::Reg true_reg = new_reg(), false_reg = new_reg(), res_reg = new_reg();//分配几个寄存器
  true_bb->push(new IR::LoadConst(true_reg, 1));//true_reg=1
  true_bb->push(new IR::JumpInstr(res_bb));//PC=res_bb
  false_bb->push(new IR::LoadConst(false_reg, 0));
  false_bb->push(new IR::JumpInstr(res_bb));
  IR::PhiInstr *phi_inst = new IR::PhiInstr(res_reg);//新建phi指令
  phi_inst->uses.emplace_back(true_reg, true_bb);//phi指令加入前置块
  phi_inst->uses.emplace_back(false_reg, false_bb);
  res_bb->push(phi_inst);//res_bb插入phi指令
  cur_bb = res_bb;

  IRValue ret;
  ret.is_left_value = false;
  ret.reg = res_reg;
  return ret;
}

//用值类型产生条件跳转列表，if(cond)，需要将寄存器内的IRValue值转换为CondJumpList
CondJumpList ASTVisitor::to_CondJumpList(antlrcpp::Any value) {
  if (value.isNull()) throw VoidFuncReturnValueUsed();
  if (value.is<CondJumpList>()) return value.as<CondJumpList>();
  assert(value.is<IRValue>());
  IRValue irv = value;
  IR::Reg reg = get_value(irv);//IRValue的值
  IR::BranchInstr *inst = new IR::BranchInstr(reg, nullptr, nullptr);
  cur_bb->push(inst);//当前基本块添加该跳转指令
  cur_bb = nullptr;
  CondJumpList jump_list;//还未填充的跳转列表，之后会进行填充
  jump_list.true_list.push_back(&inst->target1);//把跳转指令内部BB*的地址（即BB **类型）放入真跳转列表，待之后进行填充
  jump_list.false_list.push_back(&inst->target0);
  return jump_list;
}

//获取IRValue中的值
IR::Reg ASTVisitor::get_value(const IRValue &value) {
  if (value.type.is_array()) throw ArrayTypedValueUsed();
  IR::Reg ret = value.reg;
  if (value.is_left_value) {//如果该值是左值，需要一个临时变量保存 该变量的值

    IR::Reg temp = new_reg();//临时寄存器
    cur_bb->push(new IR::LoadInstr(temp, ret));//temp = M[ret]
    ret = temp;

  }
  return ret;
}

//新建一个寄存器
IR::Reg ASTVisitor::new_reg() {
  if (in_init && cur_func)
    throw RuntimeError("in global init state when visiting a function");
  if (in_init) return init_func->new_Reg();
  if (cur_func) return cur_func->new_Reg();//当前函数分配一个寄存器
  throw RuntimeError("fail to new Reg");
  return IR::Reg{};
}

//新建一个基本块
IR::BB *ASTVisitor::new_BB() {
  if (in_init && cur_func)
    throw RuntimeError("in global init state when visiting a function");
  if (in_init) return init_func->new_BB();
  if (cur_func) return cur_func->new_BB();//当前函数新建一个基本块
  throw RuntimeError("fail to new BB");
  return nullptr;
}

//新建一个变量表
VariableTable *ASTVisitor::new_variable_table(VariableTable *parent) {
  VariableTable *ret = new VariableTable(parent);
  local_var.push_back(ret);//将变量表添加到local_var
  return ret;
}

//从符号表（局部表或全局表）中获取符号表入口，在LVal时用到
VariableTableEntry *ASTVisitor::resolve(const string &name) {
  if (cur_local_table)
    return cur_local_table->recursively_resolve(name);
  else
    return global_var.resolve(name);
}

//============================================================================

ASTVisitor::ASTVisitor(IR::CompileUnit &_ir) : global_var(nullptr), ir(_ir) {}

antlrcpp::Any ASTVisitor::visitChildren(antlr4::tree::ParseTree *ctx) {
  size_t n = ctx->children.size();
  for (size_t i = 0; i < n; ++i) ctx->children[i]->accept(this);
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitCompUnit(SysYParser::CompUnitContext *ctx) {
  mode = normal;//正常运行模式
  init_func = ir.new_NormalFunc(".init");//创建一个一般函数命名为.init
  init_bb = init_func->new_BB();//新建一个基本块
  init_func->entry = init_bb;//将初始化块放入初始化函数
  string_literal_n = 0;
  cur_func_name = string{};
  cur_func = nullptr;
  cur_bb = nullptr;
  return_bb = nullptr;
  return_value.clear();
  local_var.clear();
  cur_local_table = nullptr;
  in_init = false;
  found_main = false;
  break_target.clear();
  continue_target.clear();
  register_lib_functions();
  visitChildren(ctx);
  return found_main;
}

antlrcpp::Any ASTVisitor::visitDecl(SysYParser::DeclContext *ctx) {
  return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitConstDecl(SysYParser::ConstDeclContext *ctx) {
  return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitBType(SysYParser::BTypeContext *ctx) {
  return visitChildren(ctx);
}

void ASTVisitor::dfs_const_init(SysYParser::ListConstInitValContext *node,
                                const vector<MemSize> &shape,
                                vector<int32_t> &result) {
  if (shape.size() == 0) throw InvalidInitList();
  MemSize total_size = 1, child_size = 1;
  for (size_t i = 0; i < shape.size(); ++i) {
    total_size *= shape[i];
    if (i > 0) child_size *= shape[i];
  }
  if (total_size == 0) return;
  result.reserve(result.size() + total_size);
  vector<MemSize> child_shape = shape;
  child_shape.erase(child_shape.begin());
  MemSize cnt = 0;
  for (auto child : node->constInitVal()) {
    if (auto scalar_child =
            dynamic_cast<SysYParser::ScalarConstInitValContext *>(child)) {
      if (cnt + 1 > total_size) throw InvalidInitList();
      result.push_back(
          scalar_child->constExp()->accept(this).as<CompileTimeValue>().value);
      ++cnt;
    } else {
      auto list_child =
          dynamic_cast<SysYParser::ListConstInitValContext *>(child);
      assert(list_child);
      if (cnt % child_size != 0 || cnt + child_size > total_size)
        throw InvalidInitList();
      dfs_const_init(list_child, child_shape, result);
      cnt += child_size;
    }
  }
  while (cnt < total_size) {
    result.push_back(0);
    ++cnt;
  }
}

vector<int32_t> ASTVisitor::parse_const_init(SysYParser::ConstInitValContext *root, const vector<MemSize> &shape) {
  vector<int32_t> ret;
  if (auto scalar_root = dynamic_cast<SysYParser::ScalarConstInitValContext *>(root)) {
    if (shape.size()) throw InvalidInitList();
    ret.push_back(scalar_root->constExp()->accept(this).as<CompileTimeValue>().value);
    return ret;
  }
  auto list_root = dynamic_cast<SysYParser::ListConstInitValContext *>(root);
  assert(list_root);
  dfs_const_init(list_root, shape, ret);
  return ret;
}

antlrcpp::Any ASTVisitor::visitConstDef(SysYParser::ConstDefContext *ctx) {
  string name = ctx->Identifier()->getText();
  IR::MemObject *ir_obj;
  Type type;
  type.is_const = true;
  type.array_dims = get_array_dims(ctx->constExp());
  vector<int32_t> init_value =
      parse_const_init(ctx->constInitVal(), type.array_dims);
  assert(init_value.size() == type.count_elements());
  if (cur_func) {
    if (cur_local_table->resolve(name)) throw DuplicateLocalName(name);
    ir_obj = cur_func->scope.new_MemObject(name);
    ir_obj->size = type.size();
    ir_obj->is_int = true;
    cur_bb->push(new IR::LocalVarDef(ir_obj));
    IR::Reg start_addr = new_reg();
    cur_bb->push(new IR::LoadAddr(start_addr, ir_obj));
    for (size_t i = 0; i < init_value.size(); ++i) {
      IR::Reg temp = new_reg();
      cur_bb->push(new IR::LoadConst(temp, init_value[i]));
      if (i == 0) {
        cur_bb->push(new IR::StoreInstr(start_addr, temp));
        continue;
      }
      IR::Reg index = new_reg();
      cur_bb->push(new IR::LoadConst(index, i));
      IR::Reg cur_addr = new_reg();
      cur_bb->push(
          new IR::ArrayIndex(cur_addr, start_addr, index, INT_SIZE, -1));
      cur_bb->push(new IR::StoreInstr(cur_addr, temp));
    }
    cur_local_table->register_const(name, ir_obj, type, std::move(init_value));
  } else {
    if (global_var.resolve(name) || functions.resolve(name))
      throw DuplicateGlobalName(name);
    ir_obj = ir.scope.new_MemObject(name);
    int32_t *buf = new int32_t[init_value.size()];
    for (size_t i = 0; i < init_value.size(); ++i) buf[i] = init_value[i];
    ir_obj->init(buf, type.size());
    global_var.register_const(name, ir_obj, type, std::move(init_value));
  }
  for (MemSize i : type.array_dims) ir_obj->dims.push_back(static_cast<int>(i));
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitScalarConstInitVal(SysYParser::ScalarConstInitValContext *ctx) {
  throw RuntimeError("ASTVisitor::visitScalarConstInitVal should be unreachable");
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitListConstInitVal(SysYParser::ListConstInitValContext *ctx) {
  throw RuntimeError("ASTVisitor::visitListConstInitVal should be unreachable");
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitVarDecl(SysYParser::VarDeclContext *ctx) {
  return visitChildren(ctx);
}

//未初始化的变量声明
antlrcpp::Any ASTVisitor::visitUninitVarDef(SysYParser::UninitVarDefContext *ctx) {
  Type type;//需要添加float类型
  type.array_dims = get_array_dims(ctx->constExp());//数组的各个维度
  string name = ctx->Identifier()->getText();//变量名
  IR::MemObject *ir_obj;//变量内存对象
  if (cur_func) {//在函数内部，声明局部变量
    if (cur_local_table->resolve(name)) throw DuplicateLocalName(name);//检查局部变量表是否已经声明
    ir_obj = cur_func->scope.new_MemObject(name);//在作用域内新建一个名字为name的内存对象，用来保存当前声明的变量
    cur_bb->push(new IR::LocalVarDef(ir_obj));//基本块添加变量声明指令，为什么要这样声明
    cur_local_table->register_var(name, ir_obj, type);//本地变量符号表中注册该变量
  } else {//声明全局变量
    if (global_var.resolve(name) || functions.resolve(name))
      throw DuplicateGlobalName(name);
    ir_obj = ir.scope.new_MemObject(name);//在全局作用域内添加变量声明指令
    ir_obj->initial_value = nullptr;
    global_var.register_var(name, ir_obj, type);//在全局符号表中注册该变量
  }
  ir_obj->is_int = true;//是否已初始化
  ir_obj->size = type.size();//内存对象的大小=单个变量类型*变量
  for (MemSize i : type.array_dims) ir_obj->dims.push_back(static_cast<int>(i));
  return nullptr;//返回空指针
}

//递归数组初始化，node是初始化列表的根结点，shape是数组的形状，如[2][3]，result用来保存每个单元的值
void ASTVisitor::dfs_var_init(SysYParser::ListInitvalContext *node, const vector<MemSize> &shape, vector<optional<IR::Reg>> &result) {
  if (shape.size() == 0) throw InvalidInitList();
  MemSize total_size = 1, child_size = 1;
  for (size_t i = 0; i < shape.size(); ++i) {//假设为a[2][3]
    total_size *= shape[i];           //1、total_size=2                2、total_size=6
    if (i > 0) child_size *= shape[i];//1、child_size=1                2、child_size=3
  }
  if (total_size == 0) return;
  result.reserve(result.size() + total_size);//result扩大total_size大小用来存放初始值
  vector<MemSize> child_shape = shape;
  child_shape.erase(child_shape.begin());//将第一维删除，即[3]
  MemSize cnt = 0;
  for (auto child : node->initVal()) {
    if (auto scalar_child = dynamic_cast<SysYParser::ScalarInitValContext *>(child)) {//如果可以转换为ScalarInitValContext *，说明当前这一维是最后一维
      if (cnt + 1 > total_size) throw InvalidInitList();
      result.emplace_back(get_value(to_IRValue(scalar_child->exp()->accept(this))));
      ++cnt;
    } else {//这一维仍然是数组
      auto list_child = dynamic_cast<SysYParser::ListInitvalContext *>(child);
      assert(list_child);
      if (cnt % child_size != 0 || cnt + child_size > total_size)
        throw InvalidInitList();
      dfs_var_init(list_child, child_shape, result);//用子类型初始化子数组
      cnt += child_size;
    }
  }
  while (cnt < total_size) {
    result.emplace_back(0);//未指定的元素初始化为0
    ++cnt;
  }
}

vector<optional<IR::Reg>> ASTVisitor::parse_var_init(SysYParser::InitValContext *root, const vector<MemSize> &shape) {
  vector<optional<IR::Reg>> result;
  if (auto scalar_root = dynamic_cast<SysYParser::ScalarInitValContext *>(root)) {//单变量初始化
    if (shape.size()) throw InvalidInitList();
    result.emplace_back(get_value(to_IRValue(scalar_root->exp()->accept(this))));
    return result;
  }
  //数组初始化
  auto list_root = dynamic_cast<SysYParser::ListInitvalContext *>(root);
  assert(list_root);
  dfs_var_init(list_root, shape, result);
  return result;
}

//init初始化的值，obj内存对象，ignore_zero是否忽略零值
void ASTVisitor::gen_var_init_ir(const vector<optional<IR::Reg>> &init,IR::MemObject *obj, bool ignore_zero) {
  if (ignore_zero) {//全局变量
    IR::Reg start_addr = new_reg();
    cur_bb->push(new IR::LoadAddr(start_addr, obj));
    for (size_t i = 0; i < init.size(); ++i)
      if (init[i]) {
        if (i == 0) {
          cur_bb->push(new IR::StoreInstr(start_addr, init[i].value()));
          continue;
        }
        IR::Reg index = new_reg(), addr = new_reg();
        cur_bb->push(new IR::LoadConst(index, i));
        cur_bb->push(new IR::ArrayIndex(addr, start_addr, index, INT_SIZE, -1));
        cur_bb->push(new IR::StoreInstr(addr, init[i].value()));
      }
  } else {//局部变量
    IR::Reg start_addr = new_reg(), zero = new_reg();
    cur_bb->push(new IR::LoadAddr(start_addr, obj));
    cur_bb->push(new IR::LoadConst(zero, 0));
    for (size_t i = 0; i < init.size(); ++i) {
      if (i == 0) {
        if (init[i]) {
          cur_bb->push(new IR::StoreInstr(start_addr, init[i].value()));
        } else {
          cur_bb->push(new IR::StoreInstr(start_addr, zero));
        }
        continue;
      }
      IR::Reg index = new_reg(), addr = new_reg();
      cur_bb->push(new IR::LoadConst(index, i));//下标
      cur_bb->push(new IR::ArrayIndex(addr, start_addr, index, INT_SIZE, -1));//元素地址
      if (init[i]) {
        cur_bb->push(new IR::StoreInstr(addr, init[i].value()));//初始化为初始值
      } else {
        cur_bb->push(new IR::StoreInstr(addr, zero));//初始化为0
      }
    }
  }
}

antlrcpp::Any ASTVisitor::visitInitVarDef(SysYParser::InitVarDefContext *ctx) {
  Type type;
  type.array_dims = get_array_dims(ctx->constExp());
  string name = ctx->Identifier()->getText();
  IR::MemObject *ir_obj;
  if (cur_func) {//局部变量
    if (cur_local_table->resolve(name)) throw DuplicateLocalName(name);
    ir_obj = cur_func->scope.new_MemObject(name);
    cur_bb->push(new IR::LocalVarDef(ir_obj));
    cur_local_table->register_var(name, ir_obj, type);
    vector<optional<IR::Reg>> init = parse_var_init(ctx->initVal(), type.array_dims);
    assert(init.size() == type.count_elements());
    gen_var_init_ir(init, ir_obj, false);//生成变量初始化代码
  } else {//全局变量
    if (global_var.resolve(name) || functions.resolve(name))
      throw DuplicateGlobalName(name);
    ir_obj = ir.scope.new_MemObject(name);
    ir_obj->initial_value = nullptr;
    global_var.register_var(name, ir_obj, type);
    cur_bb = init_bb;
    in_init = true;
    vector<optional<IR::Reg>> init = parse_var_init(ctx->initVal(), type.array_dims);
    assert(init.size() == type.count_elements());
    gen_var_init_ir(init, ir_obj, true);
    init_bb = cur_bb;
    cur_bb = nullptr;
    in_init = false;
  }
  ir_obj->is_int = true;
  ir_obj->size = type.size();
  for (MemSize i : type.array_dims) ir_obj->dims.push_back(static_cast<int>(i));
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitScalarInitVal(SysYParser::ScalarInitValContext *ctx) {
  throw RuntimeError("ASTVisitor::visitScalarInitVal should be unreachable");
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitListInitval(SysYParser::ListInitvalContext *ctx) {
  throw RuntimeError("ASTVisitor::visitListInitval should be unreachable");
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitFuncDef(SysYParser::FuncDefContext *ctx) {
  bool return_value_non_void = (ctx->funcType()->getText() == "int");//判断函数是否返回非void
  string name = ctx->Identifier()->getText();//函数名
  vector<pair<string, Type>> params;//参数向量
  if (ctx->funcFParams())
    params = ctx->funcFParams()->accept(this).as<vector<pair<string, Type>>>();
  FunctionInterface interface;
  interface.return_value_non_void = return_value_non_void;
  for (auto &i : params) interface.args_type.emplace_back(i.second);
  cur_func = ir.new_NormalFunc(name);//ir新建一个一般函数
  functions.register_func(name, cur_func, interface);//函数表中注册当前函数
  cur_bb = cur_func->new_BB();//新建一个基本块
  cur_func->entry = cur_bb;
  cur_local_table = new_variable_table(&global_var);
  if (name == "main") {
    found_main = true;//标记找到主函数了
    cur_bb->push(new IR::CallInstr(new_reg(), init_func, vector<IR::Reg>{}, true));
    if (!return_value_non_void)
      throw InvalidMainFuncInterface("main function should return int");
    if (params.size() > 0)
      throw InvalidMainFuncInterface("main function should have no parameters");
  }
  return_bb = cur_func->new_BB();//在当前的函数内创建返回基本块
  for (int i = 0; i < static_cast<int>(params.size()); ++i) {
    if (params[i].second.is_array()) {//如果参数是数组
      IR::MemObject *obj = cur_func->scope.new_MemObject("arg_" + params[i].first);
      obj->size = 0;
      obj->is_int = true;
      obj->arg = true;
      obj->dims.push_back(-1);
      for (MemSize i : params[i].second.array_dims)
        obj->dims.push_back(static_cast<int>(i));
      cur_func->scope.set_arg(i, obj);
      cur_local_table->register_var(params[i].first, nullptr, params[i].second);
      cur_local_table->resolve(params[i].first)->arg_id = i;
      cur_bb->push(new IR::LocalVarDef(obj));
    } else {//参数是普通变量
      IR::MemObject *obj = cur_func->scope.new_MemObject(params[i].first);
      obj->size = params[i].second.size();
      obj->is_int = true;
      cur_local_table->register_var(params[i].first, obj, params[i].second);
      cur_bb->push(new IR::LocalVarDef(obj));
      IR::Reg value = new_reg(), addr = new_reg();
      cur_bb->push(new IR::LoadArg(value, i));
      cur_bb->push(new IR::LoadAddr(addr, obj));
      cur_bb->push(new IR::StoreInstr(addr, value));
    }
  }
  cur_func_name = name;//当前函数名
  ctx->block()->accept(this);//访问者访问语句块
  assert(cur_bb != nullptr);
  if (return_value_non_void) {//返回值非void
    IR::Reg zero = new_reg();//新寄存器空间
    cur_bb->push(new IR::LoadConst(zero, 0));//将0写入寄存器
    cur_bb->push(new IR::JumpInstr(return_bb));//跳转到返回基本块
    return_value.emplace_back(zero, cur_bb);//为返回块的phi指令做准备
    IR::Reg ret_value = cur_func->new_Reg();//当前函数内新建一个寄存器
    IR::PhiInstr *inst = new IR::PhiInstr(ret_value);//phi指令的左值
    inst->uses = return_value;//phi指令的前置基本块对
    return_bb->push(inst);//将指令放入返回基本块
    return_bb->push(new IR::ReturnInstr(ret_value, false));//返回基本块内添加ret指令，设置为不忽略返回值
  } else {//返回值为void
    cur_bb->push(new IR::JumpInstr(return_bb));//将返回基本块作为跳转指令的目标
    IR::Reg ret_value = cur_func->new_Reg();
    return_bb->push(new IR::LoadConst(ret_value, 0));//将0加载到为返回值准备的寄存器
    return_bb->push(new IR::ReturnInstr(ret_value, true));//返回基本块添加ret指令，设置为忽略返回值
  }
  //删除所有函数声明的内容
  cur_func = nullptr;
  cur_bb = nullptr;
  return_bb = nullptr;
  cur_local_table = nullptr;
  for (VariableTable *i : local_var) delete i;//释放所有局部变量表
  local_var.clear();
  return_value.clear();
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitFuncType(SysYParser::FuncTypeContext *ctx) {
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitFuncFParams(
    SysYParser::FuncFParamsContext *ctx) {
  vector<pair<string, Type>> ret;
  for (auto i : ctx->funcFParam()) ret.push_back(i->accept(this));
  return ret;
}

antlrcpp::Any ASTVisitor::visitFuncFParam(SysYParser::FuncFParamContext *ctx) {
  Type type;
  if (ctx->getText().find("[") != string::npos) type.omit_first_dim = true;
  type.array_dims = get_array_dims(ctx->constExp());
  return pair<string, Type>{ctx->Identifier()->getText(), type};
}

antlrcpp::Any ASTVisitor::visitBlock(SysYParser::BlockContext *ctx) {
  return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitBlockItem(SysYParser::BlockItemContext *ctx) {
  return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitAssignment(SysYParser::AssignmentContext *ctx) {
  assert(mode == normal);
  IRValue lhs = ctx->lVal()->accept(this),//左值，寄存器保存的是个地址
          rhs = to_IRValue(ctx->exp()->accept(this));//表达式
  if (!lhs.assignable())
    throw AssignmentTypeError("left hand side '" + ctx->lVal()->getText() +
                              "' is not assignable");
  if (!lhs.type.check_assign(rhs.type))
    throw AssignmentTypeError("type error on assignment '" + ctx->getText() +
                              "'");
  IR::Reg rhs_value = get_value(rhs);
  cur_bb->push(new IR::StoreInstr(lhs.reg, rhs_value));//M[lhs.reg]=rhs_value
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitExpStmt(SysYParser::ExpStmtContext *ctx) {
  return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitBlockStmt(SysYParser::BlockStmtContext *ctx) {
  VariableTable *parent = cur_local_table;
  VariableTable *child = new_variable_table(parent);
  cur_local_table = child;
  ctx->block()->accept(this);
  cur_local_table = parent;
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitIfStmt1(SysYParser::IfStmt1Context *ctx) {
  CondJumpList cond = ctx->cond()->accept(this);//进入cond
  VariableTable *parent = cur_local_table;
  VariableTable *child = new_variable_table(parent);//将当前局部符号表作为新的符号表的父节点
  IR::BB *true_entry = new_BB();//创建真基本块，先创建后添加连接
  cur_bb = true_entry;//把新基本块作为当前基本块
  cur_local_table = child;//切换为新的符号表，即进入新的作用域
  ctx->stmt()->accept(this);//进入语句进行操作
  IR::BB *true_end = cur_bb;//当前基本块作为真结束基本块，由于已经进入了语句，当前基本块已经不一定是true_entry
  IR::BB *out = new_BB();//创建新基本块
  cur_local_table = parent;//恢复进入语句之前的符号表，即恢复原来的作用域
  cur_bb = out;//切换当前的基本块为新基本块
  true_end->push(new IR::JumpInstr(out));//在结束基本块最后添加跳转指令到新基本块
  for (IR::BB **i : cond.true_list) (*i) = true_entry;//将所有的真跳转待填充列表填充为true_entry
  for (IR::BB **i : cond.false_list) (*i) = out;//将所有的假跳转待填充列表填充为out
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitIfStmt2(SysYParser::IfStmt2Context *ctx) {
  CondJumpList cond = ctx->cond()->accept(this);
  VariableTable *parent = cur_local_table;
  VariableTable *child_true = new_variable_table(parent),
                *child_false = new_variable_table(parent);
  //处理真语句块
  IR::BB *true_entry = new_BB();
  cur_bb = true_entry;
  cur_local_table = child_true;
  ctx->stmt(0)->accept(this);//进入真语句
  IR::BB *true_end = cur_bb;//保存真语句出口块
  //处理假语句块
  IR::BB *false_entry = new_BB();
  cur_bb = false_entry;
  cur_local_table = child_false;
  ctx->stmt(1)->accept(this);//进入假语句
  IR::BB *false_end = cur_bb;//保存假语句出口块
  //处理出口块
  IR::BB *out = new_BB();
  cur_bb = out;
  cur_local_table = parent;//恢复符号表
  //添加控制流指令
  for (IR::BB **i : cond.true_list) (*i) = true_entry;
  for (IR::BB **i : cond.false_list) (*i) = false_entry;
  true_end->push(new IR::JumpInstr(out));
  false_end->push(new IR::JumpInstr(out));
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitWhileStmt(SysYParser::WhileStmtContext *ctx) {
  IR::BB *cond_entry = new_BB();
  cur_bb->push(new IR::JumpInstr(cond_entry));
  cur_bb = cond_entry;
  CondJumpList cond = ctx->cond()->accept(this);
  IR::BB *out = new_BB(), *body_entry = new_BB(), *jump_back = new_BB();//jump_back块可以去除？
  VariableTable *parent = cur_local_table;
  VariableTable *child = new_variable_table(parent);
  //进入循环体
  cur_bb = body_entry;
  cur_local_table = child;
  break_target.push_back(out);//压入break栈
  continue_target.push_back(jump_back);//压入continue栈
  ctx->stmt()->accept(this);
  break_target.pop_back();//弹出break栈
  continue_target.pop_back();//弹出continue栈
  //处理出口块
  IR::BB *body_end = cur_bb;
  body_end->push(new IR::JumpInstr(jump_back));
  jump_back->push(new IR::JumpInstr(cond_entry));
  cur_bb = out;
  cur_local_table = parent;
  for (IR::BB **i : cond.true_list) (*i) = body_entry;
  for (IR::BB **i : cond.false_list) (*i) = out;
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitBreakStmt(SysYParser::BreakStmtContext *ctx) {
  if (break_target.size() == 0) throw InvalidBreak();
  cur_bb->push(new IR::JumpInstr(*std::prev(break_target.end())));
  cur_bb = new_BB();  // unreachable block
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitContinueStmt(
    SysYParser::ContinueStmtContext *ctx) {
  if (continue_target.size() == 0) throw InvalidContinue();
  cur_bb->push(new IR::JumpInstr(*std::prev(continue_target.end())));
  cur_bb = new_BB();  // unreachable block
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitReturnStmt(SysYParser::ReturnStmtContext *ctx) {
  assert(mode == normal);
  if (ctx->exp()) {
    if (functions.resolve(cur_func_name)->interface.return_value_non_void) {
      IR::Reg ret_value = get_value(to_IRValue(ctx->exp()->accept(this)));
      cur_bb->push(new IR::JumpInstr(return_bb));
      return_value.emplace_back(ret_value, cur_bb);
    } else
      throw InvalidReturn("return a value in void function");
  } else {
    if (functions.resolve(cur_func_name)->interface.return_value_non_void) {
      throw InvalidReturn("return value not found in a non-void function");
    } else {
      cur_bb->push(new IR::JumpInstr(return_bb));
    }
  }
  cur_bb = new_BB();  // unreachable block;
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitExp(SysYParser::ExpContext *ctx) {
  return ctx->addExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitCond(SysYParser::CondContext *ctx) {
  mode = condition;//条件模式
  antlrcpp::Any value = ctx->lOrExp()->accept(this);
  mode = normal;
  return to_CondJumpList(value);
}

antlrcpp::Any ASTVisitor::visitLVal(SysYParser::LValContext *ctx) {
  VariableTableEntry *entry = resolve(ctx->Identifier()->getText());//获取符号表入口
  if (!entry) throw UnrecognizedVarName(ctx->Identifier()->getText());//未声明先使用
  if (mode == compile_time) {//中间代码优化
    if (!entry->type.is_const)//变量不是const
      throw CompileTimeValueEvalFail(
          "non-const variable used in compile-time constant expression");
    if (!entry->type.is_array()) {//非数组变量
      if (ctx->exp().size()) throw InvalidIndexOperator();
      return CompileTimeValue{entry->const_init[0]};
    }
    vector<MemSize> index;
    for (auto i : ctx->exp()) {
      CompileTimeValue cur = i->accept(this);
      if (cur.value < 0)
        throw CompileTimeValueEvalFail(
            "negative array index for compile-time constant");
      index.push_back(static_cast<MemSize>(cur.value));
    }
    if (!entry->type.check_index(index))
      throw CompileTimeValueEvalFail(
          "invalid array index for compile-time constant");
    return CompileTimeValue{entry->const_init[entry->type.get_index(index)]};
  } else {//生成中间代码
    IR::Reg addr = new_reg();
    if (entry->arg_id >= 0) {//参数
      cur_bb->push(new IR::LoadArg(addr, entry->arg_id));//将entry->arg_id加载到寄存器addr
    } else {//变量
      cur_bb->push(new IR::LoadAddr(addr, entry->ir_obj));//将entry->ir_obj加载到寄存器addr
    }
    if (!entry->type.is_array()) {
      if (ctx->exp().size()) throw InvalidIndexOperator();

      IRValue ret;
      ret.type = entry->type;//类型
      ret.is_left_value = true;//是否为左值
      ret.reg = addr;//地址

      return ret;
    }
    //标志符是数组，需要计算地址
    if (ctx->exp().size() > entry->type.count_array_dims())//数组越界
      throw InvalidIndexOperator();
    Type new_type = entry->type;//声明的标识符类型，设声明了int a[2]
    MemSize step_size = 4;
    size_t cur = ctx->exp().size() - 1;//设出现a[1]，cur=0，size_t为无符号数！！！
    if (entry->type.omit_first_dim) --cur;//如果声明的数组第一维缺省
    for (size_t i = cur + 1; i < entry->type.array_dims.size(); ++i)//i=1;i<1;++i
      step_size *= entry->type.array_dims[i];//每一步的步长
    for (size_t i = ctx->exp().size() - 1; i < ctx->exp().size(); --i) {//i=0;i<1;--i
      new_type = new_type.deref_one_dim();//int
      IR::Reg cur_index = get_value(to_IRValue(ctx->exp()[i]->accept(this)));//cur_index=1
      IR::Reg new_addr = new_reg();
      cur_bb->push(new IR::ArrayIndex(new_addr, addr, cur_index, step_size, -1));//new_addr=addr+cur_index*step_size
      if (cur < entry->type.array_dims.size()) {//0 < 1
        step_size *= entry->type.array_dims[cur];//step_size*=2
        --cur;//cur=-1无符号数
      }
      addr = new_addr;
    }

    IRValue ret;
    ret.type = new_type;
    ret.is_left_value = true;
    ret.reg = addr;

    return ret;
  }
}

antlrcpp::Any ASTVisitor::visitPrimaryExp1(
    SysYParser::PrimaryExp1Context *ctx) {
  return ctx->exp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitPrimaryExp2(
    SysYParser::PrimaryExp2Context *ctx) {
  return ctx->lVal()->accept(this);
}

antlrcpp::Any ASTVisitor::visitPrimaryExp3(
    SysYParser::PrimaryExp3Context *ctx) {
  int32_t literal_value = ctx->number()->accept(this);
  if (mode == compile_time) {
    return CompileTimeValue{literal_value};
  } else {
    IR::Reg value = new_reg();
    cur_bb->push(new IR::LoadConst(value, literal_value));
    IRValue ret;
    ret.is_left_value = false;
    ret.reg = value;
    return ret;
  }
}

antlrcpp::Any ASTVisitor::visitNumber(SysYParser::NumberContext *ctx) {
  return parse_int32_literal(ctx->getText());
}

antlrcpp::Any ASTVisitor::visitUnary1(SysYParser::Unary1Context *ctx) {
  return ctx->primaryExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitUnary2(SysYParser::Unary2Context *ctx) {
  if (mode == compile_time)
    throw CompileTimeValueEvalFail(
        "function call occurs in compile-time constant expression");
  string func_name = ctx->Identifier()->getText();
  FunctionTableEntry *entry = functions.resolve(func_name);
  if (!entry) throw UnrecognizedFuncName(func_name);
  vector<variant<IR::MemObject *, IRValue>> args;
  if (ctx->funcRParams())
    args = ctx->funcRParams()
               ->accept(this)
               .as<vector<variant<IR::MemObject *, IRValue>>>();
  if (args.size() < entry->interface.args_type.size())
    throw InvalidFuncCallArg("wrong number of function arguments");
  if (args.size() > entry->interface.args_type.size() &&
      !entry->interface.variadic)
    throw InvalidFuncCallArg("wrong number of function arguments");
  vector<IR::Reg> arg_regs;
  for (size_t i = 0; i < args.size(); ++i) {
    if (IRValue *cur = std::get_if<IRValue>(&args[i])) {
      if (i < entry->interface.args_type.size()) {
        if (Type *interface_type =
                std::get_if<Type>(&entry->interface.args_type[i])) {
          if (!interface_type->check_assign(cur->type))
            throw InvalidFuncCallArg("type error on function argument");
          if (interface_type->is_array())
            arg_regs.push_back(cur->reg);
          else
            arg_regs.push_back(get_value(*cur));
        } else
          throw InvalidFuncCallArg("type error on function argument");
      } else {
        arg_regs.push_back(get_value(*cur));
      }
    } else {
      IR::MemObject *&cur_str = std::get<IR::MemObject *>(args[i]);
      if (i < entry->interface.args_type.size()) {
        if (std::get_if<StringType>(&entry->interface.args_type[i])) {
          IR::Reg addr = new_reg();
          cur_bb->push(new IR::LoadAddr(addr, cur_str));
          arg_regs.push_back(addr);
        } else
          throw InvalidFuncCallArg("type error on function argument");
      } else {
        IR::Reg addr = new_reg();
        cur_bb->push(new IR::LoadAddr(addr, cur_str));
        arg_regs.push_back(addr);
      }
    }
  }
  if (func_name == "starttime" || func_name == "stoptime") {
    int line_no = static_cast<int>(ctx->start->getLine());
    IR::Reg line_no_reg = new_reg();
    cur_bb->push(new IR::LoadConst(line_no_reg, line_no));
    arg_regs.push_back(line_no_reg);
  }
  if (entry->interface.return_value_non_void) {
    IR::Reg return_value = new_reg();
    cur_bb->push(
        new IR::CallInstr(return_value, entry->ir_func, arg_regs, false));

    IRValue ret;
    ret.is_left_value = false;
    ret.reg = return_value;

    return ret;
  } else {
    cur_bb->push(new IR::CallInstr(new_reg(), entry->ir_func, arg_regs, true));
    return nullptr;
  }
}

antlrcpp::Any ASTVisitor::visitUnary3(SysYParser::Unary3Context *ctx) {
  char op = ctx->unaryOp()->getText()[0];
  assert(op == '+' || op == '-' || op == '!');
  if (mode == compile_time) {
    CompileTimeValue rhs = ctx->unaryExp()->accept(this);
    switch (op) {
      case '-':
        rhs = -rhs;
        break;
      case '!':
        rhs = !rhs;
        break;
      default:;  //+, do nothing
    }
    return rhs;
  } else if (mode == normal) {
    IRValue ret;
    ret.is_left_value = false;
    IRValue rhs = to_IRValue(ctx->unaryExp()->accept(this));
    IR::Reg rhs_value = get_value(rhs);
    IR::Reg res_value = rhs_value;
    switch (op) {
      case '-':
        res_value = new_reg();
        cur_bb->push(new IR::UnaryOpInstr(res_value, rhs_value,
                                          IR::UnaryOp(IR::UnaryOp::NEG)));
        break;
      case '!':
        res_value = new_reg();
        cur_bb->push(new IR::UnaryOpInstr(res_value, rhs_value,
                                          IR::UnaryOp(IR::UnaryOp::LNOT)));
        break;
      default:;  //+, do nothing
    }
    ret.reg = res_value;
    return ret;
  } else {//mode == condition
    if (op == '!') {
      CondJumpList rhs = to_CondJumpList(ctx->unaryExp()->accept(this));
      std::swap(rhs.true_list, rhs.false_list);//交换真假列表内的值
      return rhs;
    } else {//op == '+' || op == '-'
      ValueMode prev_mode = mode;
      mode = normal;
      IRValue rhs = to_IRValue(ctx->unaryExp()->accept(this));
      if (op == '+') {
        rhs.reg = get_value(rhs);
        rhs.is_left_value = false;
        mode = prev_mode;
        return rhs;
      } else {
        IR::Reg rhs_value = get_value(rhs);
        IR::Reg res_value = new_reg();
        cur_bb->push(new IR::UnaryOpInstr(res_value, rhs_value,
                                          IR::UnaryOp(IR::UnaryOp::NEG)));
        IRValue ret;
        ret.is_left_value = false;
        ret.reg = res_value;
        mode = prev_mode;
        return ret;
      }
    }
  }
}

antlrcpp::Any ASTVisitor::visitUnaryOp(SysYParser::UnaryOpContext *ctx) {
  return nullptr;
}

antlrcpp::Any ASTVisitor::visitFuncRParams(
    SysYParser::FuncRParamsContext *ctx) {
  vector<variant<IR::MemObject *, IRValue>> ret;
  for (auto i : ctx->funcRParam()) {
    antlrcpp::Any cur = i->accept(this);
    if (cur.is<IRValue>())
      ret.emplace_back(cur.as<IRValue>());
    else
      ret.emplace_back(cur.as<IR::MemObject *>());
  }
  return ret;
}

antlrcpp::Any ASTVisitor::visitExpAsRParam(
    SysYParser::ExpAsRParamContext *ctx) {
  assert(mode != compile_time);
  ValueMode prev_mode = mode;
  mode = normal;
  IRValue ret = to_IRValue(ctx->exp()->accept(this));
  mode = prev_mode;
  return ret;
}

antlrcpp::Any ASTVisitor::visitStringAsRParam(
    SysYParser::StringAsRParamContext *ctx) {
  string string_literal = ctx->getText();
  char *buffer = new char[string_literal.length() + 1];
  char *i = buffer;
  for (char ch : string_literal) *(i++) = ch;
  *i = 0;
  //内存保存一个字符串
  IR::MemObject *ir_obj = ir.scope.new_MemObject(".string_literal" + std::to_string(string_literal_n++));
  ir_obj->init(buffer, -1);  // size unknown
  return ir_obj;
}

antlrcpp::Any ASTVisitor::visitMul1(SysYParser::Mul1Context *ctx) {
  return ctx->unaryExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitMul2(SysYParser::Mul2Context *ctx) {
  char op = ctx->children[1]->getText()[0];
  assert(op == '*' || op == '/' || op == '%');
  if (mode == compile_time) {
    CompileTimeValue lhs = ctx->mulExp()->accept(this),
                     rhs = ctx->unaryExp()->accept(this), res;
    switch (op) {
      case '*':
        res = lhs * rhs;
        break;
      case '/':
        res = lhs / rhs;
        break;
      case '%':
        res = lhs % rhs;
        break;
    }
    return res;
  }
  ValueMode prev_mode = mode;
  mode = normal;
  IRValue lhs = to_IRValue(ctx->mulExp()->accept(this)),
          rhs = to_IRValue(ctx->unaryExp()->accept(this));
  IR::Reg lhs_reg = get_value(lhs), rhs_reg = get_value(rhs),
          res_reg = new_reg();
  switch (op) {
    case '*':
      cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg,
                                         IR::BinaryOp(IR::BinaryOp::MUL)));
      break;
    case '/':
      cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg,
                                         IR::BinaryOp(IR::BinaryOp::DIV)));
      break;
    case '%':
      cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg,
                                         IR::BinaryOp(IR::BinaryOp::MOD)));
      break;
  }
  IRValue ret;
  ret.is_left_value = false;
  ret.reg = res_reg;
  mode = prev_mode;
  return ret;
}

antlrcpp::Any ASTVisitor::visitAdd1(SysYParser::Add1Context *ctx) {
  return ctx->mulExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitAdd2(SysYParser::Add2Context *ctx) {
  char op = ctx->children[1]->getText()[0];//操作符
  assert(op == '+' || op == '-');
  if (mode == compile_time) {
    CompileTimeValue lhs = ctx->addExp()->accept(this),
                     rhs = ctx->mulExp()->accept(this), res;
    switch (op) {
      case '+':
        res = lhs + rhs;
        break;
      case '-':
        res = lhs - rhs;
        break;
    }
    return res;
  }
  ValueMode prev_mode = mode;
  mode = normal;
  IRValue lhs = to_IRValue(ctx->addExp()->accept(this)),//把值转换为IRValue
          rhs = to_IRValue(ctx->mulExp()->accept(this));
  IR::Reg lhs_reg = get_value(lhs), rhs_reg = get_value(rhs),
          res_reg = new_reg();
  switch (op) {
    case '+':
      cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg,
                                         IR::BinaryOp(IR::BinaryOp::ADD)));
      break;
    case '-':
      cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg,
                                         IR::BinaryOp(IR::BinaryOp::SUB)));
      break;
  }
  IRValue ret;
  ret.is_left_value = false;
  ret.reg = res_reg;
  mode = prev_mode;
  return ret;
}

antlrcpp::Any ASTVisitor::visitRel1(SysYParser::Rel1Context *ctx) {
  return ctx->addExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitRel2(SysYParser::Rel2Context *ctx) {
  string ops = ctx->children[1]->getText();
  assert(ops == "<" || ops == ">" || ops == "<=" || ops == ">=");
  IR::BinaryOp::Type opt;
  bool rev;
  if (ops == "<") {
    opt = IR::BinaryOp::LESS;
    rev = false;
  } else if (ops == ">") {
    opt = IR::BinaryOp::LESS;
    rev = true;
  } else if (ops == "<=") {
    opt = IR::BinaryOp::LEQ;
    rev = false;
  } else {
    opt = IR::BinaryOp::LEQ;
    rev = true;
  }
  IR::BinaryOp op{opt};
  if (mode == compile_time) {
    CompileTimeValue lhs = ctx->relExp()->accept(this),
                     rhs = ctx->addExp()->accept(this), res;
    if (rev) std::swap(lhs, rhs);
    if (opt == IR::BinaryOp::LESS)
      res = (lhs < rhs);
    else
      res = (lhs <= rhs);
    return res;
  }
  ValueMode prev_mode = mode;
  mode = normal;
  IRValue lhs = to_IRValue(ctx->relExp()->accept(this)),
          rhs = to_IRValue(ctx->addExp()->accept(this));
  IR::Reg lhs_reg = get_value(lhs), rhs_reg = get_value(rhs),
          res_reg = new_reg();
  if (rev) std::swap(lhs_reg, rhs_reg);
  cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg, op));

  IRValue ret;
  ret.is_left_value = false;
  ret.reg = res_reg;

  mode = prev_mode;
  return ret;
}

antlrcpp::Any ASTVisitor::visitEq1(SysYParser::Eq1Context *ctx) {
  return ctx->relExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitEq2(SysYParser::Eq2Context *ctx) {
  string ops = ctx->children[1]->getText();
  assert(ops == "==" || ops == "!=");
  IR::BinaryOp::Type opt;
  if (ops == "==")
    opt = IR::BinaryOp::EQ;
  else
    opt = IR::BinaryOp::NEQ;
  IR::BinaryOp op{opt};
  if (mode == compile_time) {
    CompileTimeValue lhs = ctx->eqExp()->accept(this),
                     rhs = ctx->relExp()->accept(this), res;
    if (opt == IR::BinaryOp::EQ)
      res = (lhs == rhs);
    else
      res = (lhs != rhs);
    return res;
  }
  ValueMode prev_mode = mode;//记录当前的模式
  mode = normal;//切换模式为normal
  IRValue lhs = to_IRValue(ctx->eqExp()->accept(this)),
          rhs = to_IRValue(ctx->relExp()->accept(this));
  IR::Reg lhs_reg = get_value(lhs), rhs_reg = get_value(rhs),
          res_reg = new_reg();
  cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg, op));

  IRValue ret;
  ret.is_left_value = false;
  ret.reg = res_reg;

  mode = prev_mode;//恢复原来的模式
  return ret;
}

antlrcpp::Any ASTVisitor::visitLAnd1(SysYParser::LAnd1Context *ctx) {
  return ctx->eqExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitLAnd2(SysYParser::LAnd2Context *ctx) {
  if (mode == compile_time) {
    CompileTimeValue lhs = ctx->lAndExp()->accept(this),
                     rhs = ctx->eqExp()->accept(this);
    return lhs && rhs;
  } else if (mode == normal) {
    IRValue lhs = to_IRValue(ctx->lAndExp()->accept(this));
    IR::Reg lhs_value = get_value(lhs);
    IR::BB *lhs_end = cur_bb, *rhs_entry = new_BB(), *res_entry = new_BB();
    lhs_end->push(new IR::BranchInstr(lhs_value, rhs_entry, res_entry));
    cur_bb = rhs_entry;
    IRValue rhs = to_IRValue(ctx->eqExp()->accept(this));
    IR::Reg rhs_value = get_value(rhs);
    cur_bb->push(new IR::JumpInstr(res_entry));
    IR::BB *rhs_end = cur_bb;
    cur_bb = res_entry;
    IR::Reg res_reg = new_reg();
    IR::PhiInstr *phi_inst = new IR::PhiInstr(res_reg);
    phi_inst->uses.emplace_back(lhs_value, lhs_end);
    phi_inst->uses.emplace_back(rhs_value, rhs_end);
    cur_bb->push(phi_inst);
    IRValue ret;
    ret.is_left_value = false;
    ret.reg = res_reg;
    return ret;
  } else {//mode == condition
    CondJumpList lhs = to_CondJumpList(ctx->lAndExp()->accept(this));
    cur_bb = new_BB();
    for (IR::BB **i : lhs.true_list) (*i) = cur_bb;//如果是真，跳转到当前基本块
    CondJumpList rhs = to_CondJumpList(ctx->eqExp()->accept(this));
    CondJumpList ret = std::move(rhs);
    for (IR::BB **i : lhs.false_list) ret.false_list.push_back(i);//将左边表达式的等待填充的假跳转列表添加到当前基本块
    return ret;
  }
}

antlrcpp::Any ASTVisitor::visitLOr1(SysYParser::LOr1Context *ctx) {
  return ctx->lAndExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitLOr2(SysYParser::LOr2Context *ctx) {
  if (mode == compile_time) {
    CompileTimeValue lhs = ctx->lOrExp()->accept(this),
                     rhs = ctx->lAndExp()->accept(this);
    return lhs || rhs;
  } else if (mode == normal) {//根据语言定义，如果是在Cond内，则模式不可能为normal，不存在将CondJumpList转换为IRValue的情况
    IRValue lhs = to_IRValue(ctx->lOrExp()->accept(this));
    IR::Reg lhs_value = get_value(lhs);
    IR::BB *lhs_end = cur_bb, *rhs_entry = new_BB(), *res_entry = new_BB();
    lhs_end->push(new IR::BranchInstr(lhs_value, res_entry, rhs_entry));
    cur_bb = rhs_entry;
    IRValue rhs = to_IRValue(ctx->lAndExp()->accept(this));
    IR::Reg rhs_value = get_value(rhs);
    cur_bb->push(new IR::JumpInstr(res_entry));
    IR::BB *rhs_end = cur_bb;
    cur_bb = res_entry;
    IR::Reg res_reg = new_reg();
    IR::PhiInstr *phi_inst = new IR::PhiInstr(res_reg);
    phi_inst->uses.emplace_back(lhs_value, lhs_end);
    phi_inst->uses.emplace_back(rhs_value, rhs_end);
    cur_bb->push(phi_inst);

    IRValue ret;
    ret.is_left_value = false;
    ret.reg = res_reg;

    return ret;
  } else {//mode == condition
    CondJumpList lhs = to_CondJumpList(ctx->lOrExp()->accept(this));//左边表达式的跳转列表
    cur_bb = new_BB();
    for (IR::BB **i : lhs.false_list) (*i) = cur_bb;//如果是假，则跳转到当前基本块
    CondJumpList rhs = to_CondJumpList(ctx->lAndExp()->accept(this));//右边表达式的跳转列表
    CondJumpList ret = std::move(rhs);//右值引用
    for (IR::BB **i : lhs.true_list) ret.true_list.push_back(i);//将左边表达式需要填充的跳转列表添加到当前基本块
    return ret;
  }
}

antlrcpp::Any ASTVisitor::visitConstExp(SysYParser::ConstExpContext *ctx) {
  assert(mode == normal);
  mode = compile_time;//常量模式，对常数进行计算
  CompileTimeValue ret = ctx->addExp()->accept(this);
  mode = normal;
  return ret;
}
