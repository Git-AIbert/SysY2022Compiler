#include "frontend/ast_visitor.hpp"

#include <variant>

#include "common/common.hpp"
#include "common/errors.hpp"
#include "frontend/value.hpp"
//#include "frontend/init_value.hpp"
#include "frontend/symbol_table.hpp"

using std::optional;
using std::pair;
using std::string;
using std::variant;
using std::vector;

//注册库函数，name函数名，return_non_void是否返回非void，参数列表
void ASTVisitor::register_lib_function(string name, bool return_non_void, bool return_is_int, vector<variant<Type, StringType>> params) {
    FunctionInterface interface;
    interface.return_value_non_void = return_non_void;
    interface.return_value_is_int = return_is_int;
    interface.args_type = params;
    assert(ir.lib_funcs.find(name) != ir.lib_funcs.end());
    IR::LibFunc *ir_func = ir.lib_funcs[name].get();
    functions.register_func(name, ir_func, interface);
}

//注册所有库函数，因为语言定义里没有引入，需要在中间代码生成阶段声明所有库函数
void ASTVisitor::register_lib_functions() {
    register_lib_function("getint", true, true, {});
    register_lib_function("getch", true, true, {});
    register_lib_function("getfloat", true, false, {});
    register_lib_function("getarray", true, true, {Type::UnknownLengthArray});
    register_lib_function("getfarray", true, false, {Type::UnknownLengthArray});
    register_lib_function("putint", false, true, {Type{true}});
    register_lib_function("putch", false, true, {Type{true}});
    register_lib_function("putfloat", false, true, {Type{false}});
    register_lib_function("putarray", false, true, {Type{true}, Type::UnknownLengthArray});
    register_lib_function("putfarray", false, true, {Type{true}, Type::UnknownLengthFloatArray});
    register_lib_function("putf", false, true, {StringType{}});
    functions.resolve("putf")->interface.variadic = true;
    register_lib_function("starttime", false, true, {});
    register_lib_function("stoptime", false, true, {});
}

//获取数组的维度
vector<MemSize> ASTVisitor::get_array_dims(vector<SysYParser::ConstExpContext *> dims) {
    vector<MemSize> ret;//每个维度大小的列表
    ret.reserve(dims.size());
    bool prev_bType_isInt = cur_bType_is_int;//数组的下标只能是整型，保存要声明的类型
    cur_bType_is_int = true;
    for (auto i : dims) {
        CompileTimeValue cur = i->accept(this).as<CompileTimeValue>();//返回下标计算后的值
        if (cur.intValue < 0) throw NegativeArraySize();
        ret.push_back(static_cast<MemSize>(cur.intValue));
    }
    cur_bType_is_int = prev_bType_isInt;//恢复要声明的类型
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

    IRValue ret(true, false, res_reg);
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

//-----------------------------------------------------------------------------

antlrcpp::Any ASTVisitor::visitConstDecl(SysYParser::ConstDeclContext *ctx) {//如果需要添加float，可能需要一个全局变量cur_type
    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitBType(SysYParser::BTypeContext *ctx) {//并在此函数中对全局变量cur_type进行赋值
    //获取类型值返回
    if(ctx->getText() == "int") {
        cur_bType_is_int = true;
    } else{
        cur_bType_is_int = false;
    }
    return nullptr;
}

//数组递归初始化
void ASTVisitor::dfs_const_init(SysYParser::ListConstInitValContext *node, const vector<MemSize> &shape, vector<int32_t> &result) {
    if (shape.size() == 0) throw InvalidInitList();
    MemSize total_size = 1, child_size = 1;//计算总大小和元素的大小
    for (size_t i = 0; i < shape.size(); ++i) {
        total_size *= shape[i];
        if (i > 0) child_size *= shape[i];
    }
    if (total_size == 0) return;
    result.reserve(result.size() + total_size);
    vector<MemSize> child_shape = shape;
    child_shape.erase(child_shape.begin());//元素的维度等于当前的维度删除第一维
    MemSize cnt = 0;
    for (auto child : node->constInitVal()) {
        if (auto scalar_child = dynamic_cast<SysYParser::ScalarConstInitValContext *>(child)) {//已经是基本元素
            if (cnt + 1 > total_size) throw InvalidInitList();
            CompileTimeValue initVal = scalar_child->constExp()->accept(this);
            if(initVal.isInt)
                result.push_back(initVal.intValue);
            else
                result.push_back((int32_t)initVal.floatValue);
            ++cnt;
        } else {
            auto list_child = dynamic_cast<SysYParser::ListConstInitValContext *>(child);//仍然是一个数组
            assert(list_child);
            if (cnt % child_size != 0 || cnt + child_size > total_size)
                throw InvalidInitList();
            dfs_const_init(list_child, child_shape, result);//进行递归初始化
            cnt += child_size;
        }
    }
    while (cnt < total_size) {
        result.push_back(0);
        ++cnt;
    }
}
//
void ASTVisitor::dfs_const_init(SysYParser::ListConstInitValContext *node, const vector<MemSize> &shape, vector<float> &result) {
    if (shape.size() == 0) throw InvalidInitList();
    MemSize total_size = 1, child_size = 1;//计算总大小和元素的大小
    for (size_t i = 0; i < shape.size(); ++i) {
        total_size *= shape[i];
        if (i > 0) child_size *= shape[i];
    }
    if (total_size == 0) return;
    result.reserve(result.size() + total_size);
    vector<MemSize> child_shape = shape;
    child_shape.erase(child_shape.begin());//元素的维度等于当前的维度删除第一维
    MemSize cnt = 0;
    for (auto child : node->constInitVal()) {
        if (auto scalar_child = dynamic_cast<SysYParser::ScalarConstInitValContext *>(child)) {//已经是基本元素
            if (cnt + 1 > total_size) throw InvalidInitList();
            CompileTimeValue initVal = scalar_child->constExp()->accept(this);
            if(initVal.isInt)
                result.push_back((float)initVal.intValue);
            else
                result.push_back(initVal.floatValue);
            ++cnt;
        } else {
            auto list_child = dynamic_cast<SysYParser::ListConstInitValContext *>(child);//仍然是一个数组
            assert(list_child);
            if (cnt % child_size != 0 || cnt + child_size > total_size)
                throw InvalidInitList();
            dfs_const_init(list_child, child_shape, result);//进行递归初始化
            cnt += child_size;
        }
    }
    while (cnt < total_size) {
        result.push_back(0);
        ++cnt;
    }
}

//对常量进行初始化，如果是标量，直接返回，如果是数组，需要dfs_const_init函数进行递归初始化
antlrcpp::Any ASTVisitor::parse_const_init(SysYParser::ConstInitValContext *root, const vector<MemSize> &shape) {
    if(cur_bType_is_int){
        vector<int32_t> ret;//值列表
        if (auto scalar_root = dynamic_cast<SysYParser::ScalarConstInitValContext *>(root)) {//非数组
            if (shape.size()) throw InvalidInitList();
            CompileTimeValue initVal = scalar_root->constExp()->accept(this);
            if(initVal.isInt)
                ret.push_back(initVal.intValue);
            else
                ret.push_back((int32_t)initVal.floatValue);
            return ret;
        }
        auto list_root = dynamic_cast<SysYParser::ListConstInitValContext *>(root);//数组
        assert(list_root);
        dfs_const_init(list_root, shape, ret);
        return ret;
    } else{//对浮点类型进行初始化
        vector<float> ret;//值列表
        if (auto scalar_root = dynamic_cast<SysYParser::ScalarConstInitValContext *>(root)) {//非数组
            if (shape.size()) throw InvalidInitList();
            CompileTimeValue initVal = scalar_root->constExp()->accept(this);
            if(initVal.isInt)
                ret.push_back((float)initVal.intValue);
            else
                ret.push_back(initVal.floatValue);
            return ret;
        }
        auto list_root = dynamic_cast<SysYParser::ListConstInitValContext *>(root);//数组
        assert(list_root);
        dfs_const_init(list_root, shape, ret);
        return ret;
    }
}

//常量定义
antlrcpp::Any ASTVisitor::visitConstDef(SysYParser::ConstDefContext *ctx) {
    string name = ctx->Identifier()->getText();//常量名
    IR::MemObject *ir_obj;//内存对象
    //定义类型
    Type type;//由于只有整型，已经写死在Type里；如果添加float类型需要在此进行赋值
    type.is_int = cur_bType_is_int;
    type.is_const = true;
    type.array_dims = get_array_dims(ctx->constExp());
    if(cur_bType_is_int){
        vector<int32_t> init_value = parse_const_init(ctx->constInitVal(), type.array_dims);//获取初始化列表（可能为整数或浮点数），为什么变量不是返回值而是返回已经赋值的寄存器
        assert(init_value.size() == type.count_elements());
        if (cur_func) {//局部常量
            if (cur_local_table->resolve(name)) throw DuplicateLocalName(name);

            ir_obj = cur_func->scope.new_MemObject(name);//函数域内声明一个名为name的内存对象
            ir_obj->size = type.size();//ir对象的大小
            ir_obj->is_int = cur_bType_is_int;//类型是否为整数

//            cur_bb->push(new IR::LocalVarDef(ir_obj));//定义变量，如define main::a
            cur_bb->push(new IR::Alloca(new_reg()));
            IR::Reg start_addr = new_reg();//起始地址
            cur_bb->push(new IR::LoadAddr(start_addr, ir_obj));//start_addr=ir_obj  例如输出的指令R2(2) = &main::a (sp+0): size 32
            for (size_t i = 0; i < init_value.size(); ++i) {
                IR::Reg temp = new_reg();//临时变量
                cur_bb->push(new IR::LoadConst(temp, init_value[i]));//将init_value[i]存入temp临时变量  例如R3(3) = 1
                if (i == 0) {//第一个元素不需要计算下标偏移量
                    cur_bb->push(new IR::StoreInstr(start_addr, temp));//M[start_addr]=temp  例如M[R2(2)] = R3(3)
                    continue;
                }
                IR::Reg index = new_reg();
                cur_bb->push(new IR::LoadConst(index, i));//下标偏移  例如R5(5) = 1
                IR::Reg cur_addr = new_reg();
                cur_bb->push(new IR::ArrayIndex(cur_addr, start_addr, index, INT_SIZE, -1));//计算地址偏移  例如R6(6) = R2(2) + R5(5) * 4 : -1
                cur_bb->push(new IR::StoreInstr(cur_addr, temp));//将寄存器的值存入内存  例如M[R6(6)] = R4(4)，这里的R4(4)是LoadConst载入的常数
            }
            cur_local_table->register_const(name, ir_obj, type, std::move(init_value));//符号表注册该常量，常量名，常量地址，常量类型，常量的初始化值（只有常量才会保存）
        } else {//全局变量，没有初始化ir代码
            if (global_var.resolve(name) || functions.resolve(name))
                throw DuplicateGlobalName(name);
            ir_obj = ir.scope.new_MemObject(name);
            int32_t *buf = new int32_t[init_value.size()];//new一个和init_value列表同样大小的数组
            for (size_t i = 0; i < init_value.size(); ++i) buf[i] = init_value[i];//把初始化值复制过来
            ir_obj->init(buf, type.size());
            global_var.register_const(name, ir_obj, type, std::move(init_value));//全局符号表注册该常量
        }
        for (MemSize i : type.array_dims) ir_obj->dims.push_back(static_cast<int>(i));//ir_obj的维度
        return nullptr;
    } else{
        vector<float> init_value = parse_const_init(ctx->constInitVal(), type.array_dims);//获取初始化列表（可能为整数或浮点数），为什么变量不是返回值而是返回已经赋值的寄存器
        assert(init_value.size() == type.count_elements());//常量初始化，每个元素必须有初始值
        if (cur_func) {//局部常量
            if (cur_local_table->resolve(name)) throw DuplicateLocalName(name);

            ir_obj = cur_func->scope.new_MemObject(name);//函数域内声明一个名为name的内存对象
            ir_obj->size = type.size();//ir对象的大小
            ir_obj->is_int = false;//类型是否为整数

//            cur_bb->push(new IR::LocalVarDef(ir_obj));//定义变量，如define main::a
            cur_bb->push(new IR::Alloca(new_reg()));
            IR::Reg start_addr = new_reg();//起始地址
            cur_bb->push(new IR::LoadAddr(start_addr, ir_obj));//start_addr=ir_obj  例如输出的指令R2(2) = &main::a (sp+0): size 32
            for (size_t i = 0; i < init_value.size(); ++i) {
                IR::Reg temp = new_reg();//临时变量
                cur_bb->push(new IR::LoadFloatConst(temp, init_value[i]));//将init_value[i]存入temp临时变量  例如R3(3) = 1
                if (i == 0) {//第一个元素不需要计算下标偏移量
                    cur_bb->push(new IR::StoreInstr(start_addr, temp));//M[start_addr]=temp  例如M[R2(2)] = R3(3)
                    continue;
                }
                IR::Reg index = new_reg();
                cur_bb->push(new IR::LoadConst(index, i));//下标偏移  例如R5(5) = 1
                IR::Reg cur_addr = new_reg();
                cur_bb->push(new IR::ArrayIndex(cur_addr, start_addr, index, INT_SIZE, -1));//计算地址偏移  例如R6(6) = R2(2) + R5(5) * 4 : -1
                cur_bb->push(new IR::StoreInstr(cur_addr, temp));//将寄存器的值存入内存  例如M[R6(6)] = R4(4)，这里的R4(4)是LoadConst载入的常数
            }
            cur_local_table->register_const(name, ir_obj, type, std::move(init_value));//符号表注册该常量，常量名，常量地址，常量类型，常量的初始化值（只有常量才会保存）
        } else {//全局变量，没有初始化ir代码
            if (global_var.resolve(name) || functions.resolve(name))
                throw DuplicateGlobalName(name);
            ir_obj = ir.scope.new_MemObject(name);
            int32_t *buf = new int32_t[init_value.size()];//new一个和init_value列表同样大小的数组
            for (size_t i = 0; i < init_value.size(); ++i) buf[i] = init_value[i];//把初始化值复制过来
            ir_obj->init(buf, type.size());
            global_var.register_const(name, ir_obj, type, std::move(init_value));//全局符号表注册该常量
        }
        for (MemSize i : type.array_dims) ir_obj->dims.push_back(static_cast<int>(i));//ir_obj的维度
        return nullptr;
    }
}

antlrcpp::Any ASTVisitor::visitScalarConstInitVal(SysYParser::ScalarConstInitValContext *ctx) {
    throw RuntimeError("ASTVisitor::visitScalarConstInitVal should be unreachable");
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitListConstInitVal(SysYParser::ListConstInitValContext *ctx) {
    throw RuntimeError("ASTVisitor::visitListConstInitVal should be unreachable");
    return nullptr;
}

//-----------------------------------------------------------------------------

antlrcpp::Any ASTVisitor::visitVarDecl(SysYParser::VarDeclContext *ctx) {
    return visitChildren(ctx);
}

//未初始化的变量声明
antlrcpp::Any ASTVisitor::visitUninitVarDef(SysYParser::UninitVarDefContext *ctx) {
    Type type;//需要添加float类型
    type.is_int = cur_bType_is_int;
    type.array_dims = get_array_dims(ctx->constExp());//数组的各个维度
    string name = ctx->Identifier()->getText();//变量名
    IR::MemObject *ir_obj;//变量内存对象
    if (cur_func) {//在函数内部，声明局部变量
        if (cur_local_table->resolve(name)) throw DuplicateLocalName(name);//检查局部变量表是否已经声明
        ir_obj = cur_func->scope.new_MemObject(name);//在作用域内新建一个名字为name的内存对象，用来保存当前声明的变量
//        cur_bb->push(new IR::LocalVarDef(ir_obj));//基本块添加变量声明指令，为什么要这样声明
        cur_bb->push(new IR::Alloca(new_reg()));
        cur_local_table->register_var(name, ir_obj, type);//本地变量符号表中注册该变量
    } else {//声明全局变量
        if (global_var.resolve(name) || functions.resolve(name))
            throw DuplicateGlobalName(name);
        ir_obj = ir.scope.new_MemObject(name);//在全局作用域内添加变量声明指令
        ir_obj->initial_value = nullptr;
        global_var.register_var(name, ir_obj, type);//在全局符号表中注册该变量
    }
    ir_obj->is_int = cur_bType_is_int;//类型是否为整数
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
            IRValue irValue = to_IRValue(scalar_child->exp()->accept(this));
            IR::Reg rhs_value = get_value(irValue);
            if(irValue.type.is_int != cur_bType_is_int){
                IR::Reg  conv_value = new_reg();
                if(cur_bType_is_int){
                    cur_bb->push(new IR::ftoi(conv_value, rhs_value));//conv_value = ftoi rhs_value
                } else{
                    cur_bb->push(new IR::ftoi(conv_value, rhs_value));//conv_value = itof rhs_value
                }
                result.emplace_back(conv_value);
            } else{
                result.emplace_back(rhs_value);
            }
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
        result.emplace_back();//未指定的元素初始化为空
        ++cnt;
    }
}

vector<optional<IR::Reg>> ASTVisitor::parse_var_init(SysYParser::InitValContext *root, const vector<MemSize> &shape) {
    vector<optional<IR::Reg>> result;
    if (auto scalar_root = dynamic_cast<SysYParser::ScalarInitValContext *>(root)) {//单变量初始化
        if (shape.size()) throw InvalidInitList();
        IRValue irValue = to_IRValue(scalar_root->exp()->accept(this));
        IR::Reg rhs_value = get_value(irValue);
        if(irValue.type.is_int != cur_bType_is_int){
            IR::Reg  conv_value = new_reg();
            if(cur_bType_is_int){
                cur_bb->push(new IR::ftoi(conv_value, rhs_value));//conv_value = ftoi rhs_value
            } else{
                cur_bb->push(new IR::ftoi(conv_value, rhs_value));//conv_value = itof rhs_value
            }
            result.emplace_back(conv_value);
            return result;
        }
        result.emplace_back(rhs_value);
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
    if (ignore_zero) {//全局变量，本身就是0，可以不用初始化为0
        IR::Reg start_addr = new_reg();
        cur_bb->push(new IR::LoadAddr(start_addr, obj));
        for (size_t i = 0; i < init.size(); ++i)
            if (init[i]) {//如果需要初始化的值是0的话，直接跳过该元素初始化阶段
                if (i == 0) {//初始化第一个元素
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
        cur_bb->push(new IR::LoadAddr(start_addr, obj));//start_addr寄存器载入变量首地址
        cur_bb->push(new IR::LoadConst(zero, 0));//zero寄存器载入0
        for (size_t i = 0; i < init.size(); ++i) {//一共初始化init.size()个元素
            if (i == 0) {
                if (init[i]) {
                    cur_bb->push(new IR::StoreInstr(start_addr, init[i].value()));//将初始化值存入内存的首地址
                } else {
                    cur_bb->push(new IR::StoreInstr(start_addr, zero));//将0存入内存首地址
                }
                continue;
            }
            IR::Reg index = new_reg(), addr = new_reg();
            cur_bb->push(new IR::LoadConst(index, i));//将下标放入index寄存器
            cur_bb->push(new IR::ArrayIndex(addr, start_addr, index, INT_SIZE, -1));//计算出元素地址addr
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
    type.is_int = cur_bType_is_int;
    type.array_dims = get_array_dims(ctx->constExp());//返回数组维度
    string name = ctx->Identifier()->getText();
    IR::MemObject *ir_obj;
    if (cur_func) {//局部变量
        if (cur_local_table->resolve(name)) throw DuplicateLocalName(name);
        ir_obj = cur_func->scope.new_MemObject(name);
//        cur_bb->push(new IR::LocalVarDef(ir_obj));
        cur_bb->push(new IR::Alloca(new_reg()));
        cur_local_table->register_var(name, ir_obj, type);
        vector<optional<IR::Reg>> init = parse_var_init(ctx->initVal(), type.array_dims);//获取初始化的值列表，值放在寄存器中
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
    ir_obj->is_int = cur_bType_is_int;//类型是否为整数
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

//-----------------------------------------------------------------------------

antlrcpp::Any ASTVisitor::visitFuncDef(SysYParser::FuncDefContext *ctx) {
    bool return_value_non_void = ctx->funcType()->accept(this);//判断函数是否返回非void
    string name = ctx->Identifier()->getText();//函数名
    vector<pair<string, Type>> params;//参数向量，如（p，int）
    if (ctx->funcFParams())
        params = ctx->funcFParams()->accept(this).as<vector<pair<string, Type>>>();
    FunctionInterface interface;
    interface.return_value_non_void = return_value_non_void;
    interface.return_value_is_int = cur_funcType_is_int;
    for (auto &i : params) interface.args_type.emplace_back(i.second);//为函数设置参数类型
    cur_func = ir.new_NormalFunc(name);//ir新建一个一般函数
    functions.register_func(name, cur_func, interface);//函数表中注册当前函数
    cur_bb = cur_func->new_BB();//新建一个基本块
    cur_func->entry = cur_bb;//当前函数的入口为新建的基本块
    cur_local_table = new_variable_table(&global_var);//新建一个局部符号表
    if (name == "main") {
        found_main = true;//标记找到主函数了
        IR::Reg reg;
        cur_bb->push(new IR::CallInstr(reg, init_func, vector<IR::Reg>{}, true, true));//new_reg() = .init(vector<IR::Reg>{})
        if (!cur_funcType_is_int)
            throw InvalidMainFuncInterface("main function should return int");
        if (params.size() > 0)
            throw InvalidMainFuncInterface("main function should have no parameters");
    }

    Type type;
    IR::MemObject *ir_obj = cur_func->scope.new_MemObject("return");
//    cur_bb->push(new IR::LocalVarDef(ir_obj));
    cur_bb->push(new IR::Alloca(new_reg()));
    return_addr = new_reg();
    IR::Reg zero = new_reg();
    cur_bb->push(new IR::LoadAddr(return_addr, ir_obj));//start_addr寄存器载入变量首地址
    cur_bb->push(new IR::LoadConst(zero, 0));//zero寄存器载入0
    cur_bb->push(new IR::StoreInstr(return_addr, zero));//

    return_bb = cur_func->new_BB();//在当前的函数内创建返回基本块
    for (int i = 0; i < static_cast<int>(params.size()); ++i) {
        if (params[i].second.is_array()) {//如果参数是数组
            IR::MemObject *obj = cur_func->scope.new_MemObject("arg_" + params[i].first);
            obj->size = 0;
            obj->is_int = true;
            obj->arg = true;
            obj->dims.push_back(-1);
            for (MemSize dim : params[i].second.array_dims)
                obj->dims.push_back(static_cast<int>(dim));
            cur_func->scope.set_arg(i, obj);
            cur_local_table->register_var(params[i].first, nullptr, params[i].second);
            cur_local_table->resolve(params[i].first)->arg_id = i;
//            cur_bb->push(new IR::LocalVarDef(obj));
            cur_bb->push(new IR::Alloca(new_reg()));
        } else {//参数是普通变量
            IR::MemObject *obj = cur_func->scope.new_MemObject(params[i].first);//在当前函数的作用域内新建一个名为参数名的内存对象
            obj->size = params[i].second.size();//对象的大小为参数类型的大小
            obj->is_int = true;
            cur_local_table->register_var(params[i].first, obj, params[i].second);//当前的局部变量表中注册该参数
//            cur_bb->push(new IR::LocalVarDef(obj));
            cur_bb->push(new IR::Alloca(new_reg()));
            IR::Reg value = new_reg(), addr = new_reg();
            cur_bb->push(new IR::LoadArg(value, i));//value = arg + id;
            cur_bb->push(new IR::LoadAddr(addr, obj));//addr = obj
            cur_bb->push(new IR::StoreInstr(addr, value));//M[addr] = value
        }
    }
    cur_func_name = name;//当前函数名
    ctx->block()->accept(this);//访问者访问语句块
    assert(cur_bb != nullptr);//cur_bb是在block创建的一个块，只有return 0的时候才会走着块，否则这个块不可达
    if (return_value_non_void) {//返回值非void
//        IR::Reg zero = new_reg();//新寄存器空间
//        cur_bb->push(new IR::LoadConst(zero, 0));//将0写入寄存器
//        cur_bb->push(new IR::JumpInstr(return_bb));//跳转到返回基本块
//        return_value.emplace_back(zero, cur_bb);//为返回块的phi指令做准备，return_value为返回块phi指令的（基本块，值）对
        IR::Reg ret_value = cur_func->new_Reg();//当前函数内新建一个寄存器，作为phi指令的左值
//        IR::PhiInstr *inst = new IR::PhiInstr(ret_value);//phi指令的左值
//        inst->uses = return_value;//phi指令的（基本块，值）对
//        return_bb->push(inst);//将phi指令放入返回基本块
        return_bb->push(new IR::LoadInstr(ret_value, return_addr));
        return_bb->push(new IR::ReturnInstr(ret_value, false));//返回基本块内添加ret指令，设置为不忽略返回值
    } else {//返回值为void，return 0
//        cur_bb->push(new IR::JumpInstr(return_bb));//将返回基本块作为跳转指令的目标
        IR::Reg ret_value = cur_func->new_Reg();
        return_bb->push(new IR::LoadConst(ret_value, 0));//将0加载到为返回值准备的寄存器
        return_bb->push(new IR::ReturnInstr(ret_value, true));//返回基本块添加ret指令，设置为忽略返回值
    }
    //删除所有函数声明的内容
    cur_func = nullptr;
    cur_bb = nullptr;
    return_bb = nullptr;
    cur_local_table = nullptr;
    for (VariableTable *i : local_var) delete i;//释放所有局部变量表，该函数的ir已经生成完毕，符号表的任务已经完成
    local_var.clear();
    return_value.clear();//清空返回块的phi指令的（基本块，值）对
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitFuncType(SysYParser::FuncTypeContext *ctx) {
    if(ctx->getText() == "void"){
        return false;
    }
    if(ctx->getText() == "int") {
        cur_funcType_is_int = true;
    } else{
        cur_funcType_is_int = false;
    }
    return true;
}

antlrcpp::Any ASTVisitor::visitFuncFParams(SysYParser::FuncFParamsContext *ctx) {
    vector<pair<string, Type>> ret;//参数列表：（名称，类型）
    for (auto i : ctx->funcFParam()) ret.push_back(i->accept(this));
    return ret;
}

antlrcpp::Any ASTVisitor::visitFuncFParam(SysYParser::FuncFParamContext *ctx) {
    ctx->bType()->accept(this);
    Type type;
    type.is_int = cur_bType_is_int;
    if (ctx->getText().find("[") != string::npos) type.omit_first_dim = true;//find函数在找不到"["的情况下会返回string::npos
    type.array_dims = get_array_dims(ctx->constExp());
    return pair<string, Type>{ctx->Identifier()->getText(), type};
}

//-----------------------------------------------------------------------------

antlrcpp::Any ASTVisitor::visitBlock(SysYParser::BlockContext *ctx) {
    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitBlockItem(SysYParser::BlockItemContext *ctx) {
    CaseNot(IR::ControlInstr, cur_bb->back()) return visitChildren(ctx);
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitAssignment(SysYParser::AssignmentContext *ctx) {
    assert(mode == normal);
    IRValue lhs = ctx->lVal()->accept(this),//左值，寄存器保存的是个地址
    rhs = to_IRValue(ctx->exp()->accept(this));//表达式的值
    if (!lhs.assignable())
        throw AssignmentTypeError("left hand side '" + ctx->lVal()->getText() + "' is not assignable");
    if (!lhs.type.check_assign(rhs.type))
        throw AssignmentTypeError("type error on assignment '" + ctx->getText() + "'");
    IR::Reg rhs_value = get_value(rhs);
    if(lhs.isInt() != rhs.isInt()){
        IR::Reg  conv_value = new_reg();
        if(lhs.isInt()){//左值是整型
            cur_bb->push(new IR::ftoi(conv_value, rhs_value));//conv_value = ftoi rhs_value
            cur_bb->push(new IR::StoreInstr(lhs.reg, conv_value));//M[lhs.reg]=conv_value
            return nullptr;
        } else{//左值是浮点型
            cur_bb->push(new IR::itof(conv_value, rhs_value));//conv_value = itof rhs_value
            cur_bb->push(new IR::StoreInstr(lhs.reg, conv_value));//M[lhs.reg]=conv_value
            return nullptr;
        }
    }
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
    CaseNot(IR::ControlInstr, true_end->back()) true_end->push(new IR::JumpInstr(out));//在结束基本块最后添加跳转指令到新基本块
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
    CaseNot(IR::ControlInstr, true_end->back()) true_end->push(new IR::JumpInstr(out));
    CaseNot(IR::ControlInstr, false_end->back()) false_end->push(new IR::JumpInstr(out));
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
    CaseNot(IR::ControlInstr, body_end->back()) body_end->push(new IR::JumpInstr(jump_back));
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

antlrcpp::Any ASTVisitor::visitContinueStmt(SysYParser::ContinueStmtContext *ctx) {
    if (continue_target.size() == 0) throw InvalidContinue();
    cur_bb->push(new IR::JumpInstr(*std::prev(continue_target.end())));
    cur_bb = new_BB();  // unreachable block
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitReturnStmt(SysYParser::ReturnStmtContext *ctx) {
    assert(mode == normal);
    if (ctx->exp()) {//return exp;
        FunctionInterface functionInterface = functions.resolve(cur_func_name)->interface;
        if (functionInterface.return_value_non_void) {
            IRValue returnValue = to_IRValue(ctx->exp()->accept(this));
            IR::Reg ret_reg = get_value(returnValue);
            if(functionInterface.return_value_is_int != returnValue.isInt()){
                IR::Reg conv_reg = new_reg();
                if(functionInterface.return_value_is_int){
                    cur_bb->push( new IR::ftoi(conv_reg, ret_reg));
                } else{
                    cur_bb->push( new IR::itof(conv_reg, ret_reg));
                }
                ret_reg = conv_reg;
            }
            cur_bb->push(new IR::StoreInstr(return_addr, ret_reg));//
            cur_bb->push(new IR::JumpInstr(return_bb));
            return_value.emplace_back(ret_reg, cur_bb);
        } else
            throw InvalidReturn("return a value in void function");
    } else {//return;
        if (functions.resolve(cur_func_name)->interface.return_value_non_void) {
            throw InvalidReturn("return value not found in a non-void function");
        } else {
            cur_bb->push(new IR::JumpInstr(return_bb));
        }
    }
//    cur_bb = new_BB();  // unreachable block;
    return nullptr;
}

//-----------------------------------------------------------------------------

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
    if (mode == compile_time) {//对常量进行计算
        if (!entry->type.is_const)//不是const
            throw CompileTimeValueEvalFail("non-const variable used in compile-time constant expression");
        if (!entry->type.is_array()) {//非数组常量
            if (ctx->exp().size()) throw InvalidIndexOperator();
            if (entry->type.is_int)
                return CompileTimeValue{entry->const_init[0]};
            else
                return CompileTimeValue{entry->const_float_init[0]};
        }
        //数组常量
        vector<MemSize> index;
        for (auto i : ctx->exp()) {
            CompileTimeValue cur = i->accept(this);
            if (cur.intValue < 0)
                throw CompileTimeValueEvalFail("negative array index for compile-time constant");
            index.push_back(static_cast<MemSize>(cur.intValue));
        }
        if (!entry->type.check_index(index))
            throw CompileTimeValueEvalFail("invalid array index for compile-time constant");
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
            IRValue ret(entry->type, true,addr);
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

        IRValue ret(new_type, true, addr);
        return ret;
    }
}

antlrcpp::Any ASTVisitor::visitPrimaryExp1(SysYParser::PrimaryExp1Context *ctx) {
    return ctx->exp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitPrimaryExp2(SysYParser::PrimaryExp2Context *ctx) {
    return ctx->lVal()->accept(this);
}

antlrcpp::Any ASTVisitor::visitPrimaryExp3(SysYParser::PrimaryExp3Context *ctx) {
    antlrcpp::Any num = ctx->number()->accept(this);
    if(num.is<int>()) {
        int32_t literal_value = num.as<int32_t>();
        if (mode == compile_time) {
            return CompileTimeValue{literal_value};
        } else {
            IR::Reg value = new_reg();
            cur_bb->push(new IR::LoadConst(value, literal_value));
            IRValue ret(true, false, value);
            return ret;
        }
    } else{
        float literal_value = num.as<float>();
        if (mode == compile_time) {
            return CompileTimeValue{literal_value};
        } else {
            IR::Reg value = new_reg();
            cur_bb->push(new IR::LoadFloatConst(value, literal_value));
            IRValue ret(false, false, value);
            return ret;
        }
    }

}

antlrcpp::Any ASTVisitor::visitNumber(SysYParser::NumberContext *ctx) {
    if(ctx->IntConst())
        return parse_int32_literal(ctx->getText());
    else
        return stof(ctx->getText());
}

antlrcpp::Any ASTVisitor::visitUnary1(SysYParser::Unary1Context *ctx) {
    return ctx->primaryExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitUnary2(SysYParser::Unary2Context *ctx) {
    if (mode == compile_time)
        throw CompileTimeValueEvalFail("function call occurs in compile-time constant expression");

    string func_name = ctx->Identifier()->getText();
    FunctionTableEntry *entry = functions.resolve(func_name);
    if (!entry) throw UnrecognizedFuncName(func_name);
    vector<variant<IR::MemObject *, IRValue>> args;
    if (ctx->funcRParams())
        args = ctx->funcRParams()->accept(this).as<vector<variant<IR::MemObject *, IRValue>>>();
    if (args.size() < entry->interface.args_type.size())
        throw InvalidFuncCallArg("wrong number of function arguments");
    if (args.size() > entry->interface.args_type.size() && !entry->interface.variadic)
        throw InvalidFuncCallArg("wrong number of function arguments");
    vector<IR::Reg> arg_regs;
    for (size_t i = 0; i < args.size(); ++i) {
        if (IRValue *cur = std::get_if<IRValue>(&args[i])) {
            if (i < entry->interface.args_type.size()) {
                if (Type *interface_type = std::get_if<Type>(&entry->interface.args_type[i])) {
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
    FunctionInterface functionInterface = entry->interface;
    if (functionInterface.return_value_non_void) {
        IR::Reg return_reg = new_reg();
        cur_bb->push(new IR::CallInstr(return_reg, entry->ir_func, arg_regs, false, functionInterface.return_value_is_int));

        IRValue ret(functionInterface.return_value_is_int, false, return_reg);
        return ret;
    } else {
        IR::Reg reg;
        cur_bb->push(new IR::CallInstr(reg, entry->ir_func, arg_regs, true, true));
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
        IRValue rhs = to_IRValue(ctx->unaryExp()->accept(this));
        IR::Reg rhs_reg = get_value(rhs);
        IR::Reg res_reg = rhs_reg;
        if(rhs.isInt()){
            switch (op) {
                case '-':
                    res_reg = new_reg();
                    cur_bb->push(new IR::UnaryOpInstr(res_reg, rhs_reg,
                                                      IR::UnaryOp(IR::UnaryOp::NEG)));
                    break;
                case '!':
                    res_reg = new_reg();
                    cur_bb->push(new IR::UnaryOpInstr(res_reg, rhs_reg,
                                                      IR::UnaryOp(IR::UnaryOp::LNOT)));
                    break;
                default:;  //+, do nothing
            }
            IRValue ret(true, false, res_reg);
            return ret;
        } else{
            switch (op) {
                case '-':
                    res_reg = new_reg();
                    cur_bb->push(new IR::UnaryOpInstr(res_reg, rhs_reg,
                                                      IR::UnaryOp(IR::UnaryOp::FNEG)));
                    break;
                case '!':
                    res_reg = new_reg();
                    cur_bb->push(new IR::UnaryOpInstr(res_reg, rhs_reg,
                                                      IR::UnaryOp(IR::UnaryOp::FLNOT)));
                    break;
                default:;  //+, do nothing
            }
            IRValue ret(false, false, res_reg);
            return ret;
        }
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
                IRValue ret(true, false, res_value);
                mode = prev_mode;
                return ret;
            }
        }
    }
}

antlrcpp::Any ASTVisitor::visitUnaryOp(SysYParser::UnaryOpContext *ctx) {
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitFuncRParams(SysYParser::FuncRParamsContext *ctx) {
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

antlrcpp::Any ASTVisitor::visitExpAsRParam(SysYParser::ExpAsRParamContext *ctx) {
    assert(mode != compile_time);
    ValueMode prev_mode = mode;
    mode = normal;
    IRValue ret = to_IRValue(ctx->exp()->accept(this));
    mode = prev_mode;
    return ret;
}

antlrcpp::Any ASTVisitor::visitStringAsRParam(SysYParser::StringAsRParamContext *ctx) {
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
    if(lhs.isInt() && rhs.isInt()){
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
        mode = prev_mode;
        IRValue ret(true, false, res_reg);
        return ret;
    }
    if(lhs.isInt() != rhs.isInt()){//如果类型不同，需要进行类型转换
        IR::Reg conv_reg = new_reg();
        if(lhs.isInt()){
            cur_bb->push( new IR::itof(conv_reg, lhs_reg));
            lhs_reg = conv_reg;
        } else{
            cur_bb->push( new IR::itof(conv_reg, rhs_reg));
            rhs_reg = conv_reg;
        }
    }
    switch (op) {
        case '*':
            cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg,
                                               IR::BinaryOp(IR::BinaryOp::FMUL)));
            break;
        case '/':
            cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg,
                                               IR::BinaryOp(IR::BinaryOp::FDIV)));
            break;
        case '%':
            throw CompileTimeValueEvalFail("float cannot perform modulo operations");
    }
    mode = prev_mode;
    IRValue ret(false, false, res_reg);
    return ret;
}

antlrcpp::Any ASTVisitor::visitAdd1(SysYParser::Add1Context *ctx) {
    return ctx->mulExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitAdd2(SysYParser::Add2Context *ctx) {
    char op = ctx->children[1]->getText()[0];//操作符
    assert(op == '+' || op == '-');
    if (mode == compile_time) {
        CompileTimeValue lhs = ctx->addExp()->accept(this), rhs = ctx->mulExp()->accept(this), res;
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
    IRValue lhs = to_IRValue(ctx->addExp()->accept(this)),
            rhs = to_IRValue(ctx->mulExp()->accept(this));
    IR::Reg lhs_reg = get_value(lhs), rhs_reg = get_value(rhs), res_reg = new_reg();
    if(lhs.isInt() && rhs.isInt()){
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
        mode = prev_mode;
        IRValue ret(true, false, res_reg);
        return ret;
    }
    if(lhs.isInt() != rhs.isInt()){//如果类型不同
        IR::Reg conv_reg = new_reg();
        if(lhs.isInt()){
            cur_bb->push( new IR::itof(conv_reg, lhs_reg));
            lhs_reg = conv_reg;
        } else{
            cur_bb->push( new IR::itof(conv_reg, rhs_reg));
            rhs_reg = conv_reg;
        }
    }
    switch (op) {
        case '+':
            cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg,
                                               IR::BinaryOp(IR::BinaryOp::FADD)));
            break;
        case '-':
            cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg,
                                               IR::BinaryOp(IR::BinaryOp::FSUB)));
            break;
    }
    mode = prev_mode;
    IRValue ret(false, false, res_reg);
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
    if(lhs.isInt() && rhs.isInt()){
        IR::BinaryOp op{opt};
        cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg, op));
        mode = prev_mode;
        IRValue ret(true, false, res_reg);
        return ret;
    }
    if(lhs.isInt() != rhs.isInt()){
        IR::Reg conv_reg = new_reg();
        if((lhs.isInt() && !rev) || (rhs.isInt() && rev)){//如果lhs_reg是整型
            cur_bb->push( new IR::itof(conv_reg, lhs_reg));
            lhs_reg = conv_reg;
        } else{
            cur_bb->push( new IR::itof(conv_reg, rhs_reg));
            rhs_reg = conv_reg;
        }
    }
    if(opt == IR::BinaryOp::LESS) opt = IR::BinaryOp::FLESS;
    else opt = IR::BinaryOp::FLEQ;
    IR::BinaryOp op{opt};
    cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg, op));
    mode = prev_mode;
    IRValue ret(false, false, res_reg);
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
    if(lhs.isInt() && rhs.isInt()){
        IR::BinaryOp op{opt};
        cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg, op));
        mode = prev_mode;
        IRValue ret(true, false, res_reg);
        return ret;
    }
    if(lhs.isInt() != rhs.isInt()){
        IR::Reg conv_reg = new_reg();
        if(lhs.isInt()){
            cur_bb->push( new IR::itof(conv_reg, lhs_reg));
            lhs_reg = conv_reg;
        } else{
            cur_bb->push( new IR::itof(conv_reg, rhs_reg));
            rhs_reg = conv_reg;
        }
    }
    if(opt == IR::BinaryOp::EQ) opt = IR::BinaryOp::FEQ;
    else opt = IR::BinaryOp::FNEQ;
    IR::BinaryOp op{opt};
    cur_bb->push(new IR::BinaryOpInstr(res_reg, lhs_reg, rhs_reg, op));
    mode = prev_mode;
    IRValue ret(false, false, res_reg);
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
        IRValue ret(true, false, res_reg);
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
        IRValue ret(true, false, res_reg);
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
    antlrcpp::Any ret = ctx->addExp()->accept(this);
    mode = normal;
    return ret;
}
