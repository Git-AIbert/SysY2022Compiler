#include "frontend/ast_visitor.hpp"
#include "frontend/ir.h"

#include <variant>

using std::optional;
using std::pair;
using std::string;
using std::variant;
using std::vector;

#define dfs_init(ScalarInitValContext, ListInitvalContext, exp, dfs_init, initVal)      \
int total_size = 1, child_size = 1;                                                     \
for (size_t i = 0; i < shape.size(); ++i) {                                             \
    total_size *= shape[i];                                                             \
    if (i > 0) child_size *= shape[i];                                                  \
}                                                                                       \
if (total_size == 0) return;                                                            \
vector<int> child_shape = shape;                                                        \
child_shape.erase(child_shape.begin());                                                 \
int cnt = 0;                                                                            \
for (auto child : node->initVal()) {                                                    \
    if (auto scalar_child = dynamic_cast<SysYParser::ScalarInitValContext *>(child)) {  \
        ExpValue expValue = scalar_child->exp()->accept(this);                          \
        IRValue *conv = dynamic_cast<IRValue *>(expValue.value);                        \
        if(expValue.is_left_value){                                                     \
            conv = to_right_value(conv);                                                \
        }                                                                               \
        conv = (this->*typeCast[decl_type])(conv);                                      \
        var->init_value.push_back(conv);                                                \
        ++cnt;                                                                          \
    } else{                                                                             \
        auto list_child = dynamic_cast<SysYParser::ListInitvalContext *>(child);        \
        dfs_init(list_child, child_shape, var);                                         \
        cnt += child_size;                                                              \
    }                                                                                   \
}                                                                                       \
while (cnt < total_size) {                                                              \
    var->init_value.emplace_back(var->isI32() ? (IRValue *)ConstPool.getIntConstant(0) : ConstPool.getFloatConstant(0));\
    ++cnt;                                                                              \
}                                                                                       \

#define parse_init(ScalarInitValContext, ListInitvalContext, exp, dfs_init)             \
if(auto scalar_root = dynamic_cast<SysYParser::ScalarInitValContext *>(root)){          \
    ExpValue expValue = scalar_root->exp()->accept(this);                               \
    IRValue *conv = dynamic_cast<IRValue *>(expValue.value);                            \
    if(expValue.is_left_value){                                                         \
        conv = to_right_value(conv);                                                    \
    }                                                                                   \
    conv = (this->*typeCast[decl_type])(conv);                                          \
    var->init_value.push_back(conv);                                                    \
    return;                                                                             \
}                                                                                       \
dfs_init(dynamic_cast<SysYParser::ListInitvalContext *>(root), var->type.array_dims, var);

int ASTVisitor::s2i(string str){
    if(str[0] == '0'){
        if(str.length() > 1 && str[1] == 'x') return stoi(str, 0, 16);
        return stoi(str, 0, 8);
    }
    return stoi(str);
}

void ASTVisitor::register_lib_function(string name, Func::ReturnType return_type, vector<Type> args_type){
    LibFunc *libFunc = ir.new_LibFunc(name, return_type, args_type);
    functions.register_func(name, libFunc);
}

void ASTVisitor::register_lib_functions(){
    //输入函数
    register_lib_function("getint", Func::Int, {});
    register_lib_function("getch", Func::Int, {});
    register_lib_function("getfloat", Func::Float, {});
    register_lib_function("getarray", Func::Int, {UnknownLengthIntArray});
    register_lib_function("getfarray", Func::Int, {UnknownLengthFloatArray});
    //输出函数
    register_lib_function("putint", Func::Void, {Type(Type::i32)});
    register_lib_function("putch", Func::Void, {Type(Type::i32)});
    register_lib_function("putfloat", Func::Void, {Type(Type::Float)});
    register_lib_function("putarray", Func::Void, {Type(Type::i32), UnknownLengthIntArray});
    register_lib_function("putfarray", Func::Void, {Type(Type::i32), UnknownLengthFloatArray});
    //TODO:putf
    //计时函数
    register_lib_function("_sysy_starttime", Func::Void, {Type(Type::i32)});
    register_lib_function("_sysy_stoptime", Func::Void, {Type(Type::i32)});
}

VariableTable *ASTVisitor::new_variable_table(VariableTable *parent) {
    VariableTable *ret = new VariableTable(parent);
    local_var.push_back(ret);
    return ret;
}

vector<int> ASTVisitor::get_array_dims(vector<SysYParser::ConstExpContext *> dims) {
    vector<int> ret;
    ret.reserve(dims.size());
    Type::BasicType pre_decl_type = decl_type;
    decl_type = Type::i32;
    for (auto dim : dims) {
        ExpValue expValue = dim->accept(this).as<ExpValue>();
        IRValue *irValue = expValue.value;
        if(expValue.is_left_value) irValue = to_right_value(irValue);
        ret.push_back(dynamic_cast<IntConstant *>(irValue)->value);
    }
    decl_type = pre_decl_type;
    return ret;
}

Var *ASTVisitor::resolve(const string &name) {
    if (cur_local_table)
        return cur_local_table->recursively_resolve(name);
    else
        return global_var.resolve(name);
}

IRValue *ASTVisitor::to_right_value(IRValue *left_value){//如果是常量地址，直接返回常量
    Var *var = dynamic_cast<Var *>(left_value);
    if(var->isConst()){
        if(var->isI32()){
            return ConstPool.getIntConstant(dynamic_cast<IntConstant *>(var->init_value[0])->value);
        } else{
            return ConstPool.getFloatConstant(dynamic_cast<FloatConstant *>(var->init_value[0])->value);
        }
    }
    Var *conv = cur_func->new_Var(var->type);
    conv->type.star--;
    cur_bb->push(new Load(conv, var));
    return conv;
}

IRValue *ASTVisitor::to_i1(IRValue *irValue){
    if(irValue->isVar()){
        Var *var = dynamic_cast<Var *>(irValue);
        if(var->isI1()) return var;
        else{
            Var *res= cur_func->new_Var();
            res->type.basic_type = Type::i1;
            if(var->isI32()){
                cur_bb->push(new BinaryOperation(res, var, ConstPool.getIntConstant(0), BinaryOperator::NE));
            } else{
                cur_bb->push(new BinaryOperation(res, var, ConstPool.getFloatConstant(0), BinaryOperator::UNE));
            }
            return res;
        }
    } else{
        Constant *constant = dynamic_cast<Constant *>(irValue);
        if(constant->isI1()) return constant;
        if(constant->isI32()){
            int value = dynamic_cast<IntConstant *>(constant)->value;
            return value ? ConstPool.getTrue() : ConstPool.getFalse();
        } else{
            float value = dynamic_cast<FloatConstant *>(constant)->value;
            return value ? ConstPool.getTrue() : ConstPool.getFalse();
        }
    }
}

IRValue *ASTVisitor::to_i32(IRValue *irValue){
    if(irValue->isVar()){
        Var *var = dynamic_cast<Var *>(irValue);
        if(var->isI32()) return var;
        else{
            Var *res= cur_func->new_Var();
            res->type.basic_type = Type::i32;
            if(var->isI1()){
                cur_bb->push(new UnaryOperation(res, var, UnaryOperator::ZEXT));
            } else{
                cur_bb->push(new UnaryOperation(res, var, UnaryOperator::FTOI));
            }
            return res;
        }
    } else{
        Constant *constant = dynamic_cast<Constant *>(irValue);
        if(constant->isI32()) return constant;
        if(constant->isI1()){
            return ConstPool.getIntConstant(dynamic_cast<BoolConstant *>(constant)->value);
        } else{
            return ConstPool.getIntConstant(dynamic_cast<FloatConstant *>(constant)->value);
        }
    }
}

IRValue *ASTVisitor::to_float(IRValue *irValue){
    if(irValue->isVar()){
        Var *var = dynamic_cast<Var *>(irValue);
        if(var->isFloat()) return var;
        else{
            Var *res = cur_func->new_Var();
            res->type.basic_type = Type::Float;
            if(var->isI1()){
                Var *temp = cur_func->new_Var();
                temp->type.basic_type = Type::i32;
                cur_bb->push(new UnaryOperation(temp, var, UnaryOperator::ZEXT));
            }
            cur_bb->push(new UnaryOperation(res, var, UnaryOperator::ITOF));
            return res;
        }
    } else{
        Constant *constant = dynamic_cast<Constant *>(irValue);
        if(constant->isFloat()) return constant;
        if(constant->isI1()){
            return ConstPool.getFloatConstant(dynamic_cast<BoolConstant *>(constant)->value);
        } else{
            return ConstPool.getFloatConstant(dynamic_cast<IntConstant *>(constant)->value);
        }
    }

}

void ASTVisitor::toSameType(IRValue *&lhs, IRValue *&rhs) {
    int typeL = max(lhs->getTypeLevel(), rhs->getTypeLevel());
    lhs = (this->*typeCast[typeL])(lhs);
    rhs = (this->*typeCast[typeL])(rhs);
}

antlrcpp::Any ASTVisitor::to_CondJumpList(antlrcpp::Any value){
    if(value.is<CondJumpList *>()) return value;

    assert(value.is<ExpValue>());
    ExpValue expValue = value.as<ExpValue>();
    IRValue *irValue = expValue.value;
    if(expValue.is_left_value) irValue = to_right_value(irValue);//左值需要先转换为右值
    if(irValue->isVar()) irValue = to_i1(dynamic_cast<Var *>(irValue));//变量转换为i1类型
    if(irValue->isConstant()){//直接返回布尔常数
        Constant *constant = dynamic_cast<Constant *>(irValue);
        return ExpValue{ constant->isTrue() ? ConstPool.getTrue() : ConstPool.getFalse(), false};
    }
    //i1类型变量
    IR::Branch *inst = new Branch(irValue, nullptr, nullptr);
    cur_bb->push(inst);
    cur_bb = nullptr;
    CondJumpList *jump_list = new CondJumpList();
    jump_list->true_list.push_back(&inst->target1);//跳转列表，保存该跳转待确定的跳转目标基本块
    jump_list->false_list.push_back(&inst->target0);
    return jump_list;
}

//============================================================================

ASTVisitor::ASTVisitor(IR::CompileUnit &_ir) : global_var(nullptr), ir(_ir) {}

antlrcpp::Any ASTVisitor::visitChildren(antlr4::tree::ParseTree *ctx) {
    size_t n = ctx->children.size();
    for (size_t i = 0; i < n; ++i) ctx->children[i]->accept(this);
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitCompUnit(SysYParser::CompUnitContext *ctx) {
    local_var.clear();
    cur_local_table = nullptr;

    cur_func_name = string{};
    cur_func = nullptr;
    cur_bb = nullptr;
    return_bb = nullptr;
    return_addr = nullptr;
    break_target.clear();
    continue_target.clear();

    register_lib_functions();
    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitDecl(SysYParser::DeclContext *ctx) {
    return visitChildren(ctx);
}

//-----------------------------------------------------------------------------

void ASTVisitor::dfs_const_init(SysYParser::ListConstInitValContext *node, const vector<int> &shape, Var *var){
    dfs_init(ScalarConstInitValContext, ListConstInitValContext, constExp, dfs_const_init, constInitVal)
}

void ASTVisitor::parse_const_init(Var* var, SysYParser::ConstInitValContext *root){
    parse_init(ScalarConstInitValContext, ListConstInitValContext, constExp, dfs_const_init)
}

antlrcpp::Any ASTVisitor::visitConstDecl(SysYParser::ConstDeclContext *ctx) {
    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitBType(SysYParser::BTypeContext *ctx) {
    if(ctx->getText() == "int"){
        decl_type = Type::i32;
    } else{
        decl_type = Type::Float;
    }
    return nullptr;
}
//常量定义
antlrcpp::Any ASTVisitor::visitConstDef(SysYParser::ConstDefContext *ctx) {
    string name = ctx->Identifier()->getText();//变量名
    Type type;
    type.basic_type = decl_type;//变量基本类型
    type.array_dims = get_array_dims(ctx->constExp());//变量维度
    type.star = 1;//是指针变量
    type.is_const = true;//是常量

    if(cur_func){
        Var *var = cur_func->new_Var(type);
        cur_bb->push(new Alloca(var));
        cur_local_table->register_var(name, var);

        parse_const_init(var, ctx->constInitVal());
        gen_var_init_ir(var);
    } else{
        Var *var = new Var("@" + name, type);
        parse_const_init(var, ctx->constInitVal());
        ir.global_BB.push(new GloablDecl(var));

        global_var.register_var(name, var);
    }

    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitScalarConstInitVal(SysYParser::ScalarConstInitValContext *ctx) {
    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitListConstInitVal(SysYParser::ListConstInitValContext *ctx) {
    return visitChildren(ctx);
}

//-----------------------------------------------------------------------------
void ASTVisitor::dfs_var_init(SysYParser::ListInitvalContext *node, const vector<int> &shape, Var *var){
//    dfs_init(ScalarInitValContext, ListInitvalContext, exp, dfs_var_init, initVal)
    int total_size = 1, child_size = 1;
    for (size_t i = 0; i < shape.size(); ++i) {
        total_size *= shape[i];
        if (i > 0)child_size *= shape[i];
    }
    if (total_size == 0)return;
    vector<int> child_shape = shape;
    child_shape.erase(child_shape.begin());
    int cnt = 0;
    for (auto child: node->initVal()) {
        if (auto scalar_child = dynamic_cast<SysYParser::ScalarInitValContext *>(child)) {
            ExpValue expValue = scalar_child->exp()->accept(this);
            IRValue *conv = dynamic_cast<IRValue *>(expValue.value);
            if (expValue.is_left_value) { conv = to_right_value(conv); }
            conv = (this->*typeCast[decl_type])(conv);
            var->init_value.push_back(conv);
            ++cnt;
        }
        else {
            auto list_child = dynamic_cast<SysYParser::ListInitvalContext *>(child);
            dfs_var_init(list_child, child_shape, var);
            cnt += child_size;
        }
    }
    while (cnt < total_size) {
        var->init_value.emplace_back(
                var->isI32() ? (IRValue *) ConstPool.getIntConstant(0) : ConstPool.getFloatConstant(0));
        ++cnt;
    }
}

void ASTVisitor::parse_var_init(Var* var, SysYParser::InitValContext *root){
    parse_init(ScalarInitValContext, ListInitvalContext, exp, dfs_var_init)
}

void ASTVisitor::gen_var_init_ir(Var *start_addr){
    if(!start_addr->isArray())
        cur_bb->push(new StoreInstr(start_addr->init_value[0], start_addr));
    else{
        Type type;
        type.basic_type = start_addr->type.basic_type;
        type.star = 1;
        type.is_const = false;
        Var *start = cur_func->new_Var(type);
        vector<IRValue *> offset;
        for(int i = 0; i <= start_addr->type.array_dims.size(); i++){
            offset.push_back(ConstPool.getIntConstant(0));
        }
        cur_bb->push(new GetElementPtr(start, start_addr, offset));
        cur_bb->push(new StoreInstr(start_addr->init_value[0], start));

        Var *var;
        for(int i = 1; i < start_addr->init_value.size(); i++){
            var = cur_func->new_Var(type);
            cur_bb->push(new GetElementPtr(var, start, {ConstPool.getIntConstant(i)}));
            cur_bb->push(new StoreInstr(start_addr->init_value[i], var));
        }
    }
}

antlrcpp::Any ASTVisitor::visitVarDecl(SysYParser::VarDeclContext *ctx) {
    return visitChildren(ctx);
}
//未初始化的变量声明
antlrcpp::Any ASTVisitor::visitUninitVarDef(SysYParser::UninitVarDefContext *ctx) {
    string name = ctx->Identifier()->getText();//变量名
    Type type;
    type.basic_type = decl_type;//变量基本类型
    type.array_dims = get_array_dims(ctx->constExp());//变量维度
    type.star = 1;//是指针变量

    if(cur_func){//局部变量
        Var *var = cur_func->new_Var(type);
        cur_bb->push(new Alloca(var));
        cur_local_table->register_var(name, var);
        if(!type.isArray()){//TODO:如果不使用优化，应该将该store指令删除
            if(type.isI32()){
                cur_bb->push(new StoreInstr(ConstPool.getIntConstant(0), var));
            }
            if(type.isFloat()){
                cur_bb->push(new StoreInstr(ConstPool.getFloatConstant(0), var));
            }
        }
    } else{//全局变量
        Var *var = new Var("@" + name, type);
        ir.global_BB.push(new GloablDecl(var));
        global_var.register_var(name, var);
    }

    return nullptr;
}

antlrcpp::Any ASTVisitor::visitInitVarDef(SysYParser::InitVarDefContext *ctx) {
    string name = ctx->Identifier()->getText();//变量名
    Type type;
    type.basic_type = decl_type;//变量基本类型
    type.array_dims = get_array_dims(ctx->constExp());//变量维度
    type.star = 1;//是指针变量
    type.is_const = false;//是变量

    if(cur_func){//局部变量
        Var *var = cur_func->new_Var(type);
        cur_bb->push(new Alloca(var));
        cur_local_table->register_var(name, var);

        parse_var_init(var, ctx->initVal());
        gen_var_init_ir(var);
        var->init_value.clear();
    } else{//全局变量
        Var *var = new Var("@" + name, type);
        parse_var_init(var, ctx->initVal());
        ir.global_BB.push(new GloablDecl(var));
        global_var.register_var(name, var);
//        var->init_value.clear();
    }
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitScalarInitVal(SysYParser::ScalarInitValContext *ctx) {
    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitListInitval(SysYParser::ListInitvalContext *ctx) {
    return visitChildren(ctx);
}

//-----------------------------------------------------------------------------

antlrcpp::Any ASTVisitor::visitFuncDef(SysYParser::FuncDefContext *ctx) {
    //函数名
    cur_func_name = ctx->Identifier()->getText();
    cur_func = ir.new_NormalFunc(cur_func_name);
    functions.register_func(cur_func_name, cur_func);

    //返回值
    Func::ReturnType return_type = ctx->funcType()->accept(this);
    cur_func->return_type = return_type;

    //函数参数
    vector<pair<string, Var *>> args;
    if (ctx->funcFParams()){
        args = ctx->funcFParams()->accept(this).as<vector<pair<string, Var *>>>();
        for(auto arg : args){
            cur_func->args_type.emplace_back(arg.second->type);
            cur_func->args.push_back(arg.second);
        }
    }

    //在函数内创建入口基本块
    cur_bb = cur_func->new_BB();
    cur_func->entry = cur_bb;
    cur_local_table = new_variable_table(&global_var);

    //在基本块内创建返回值变量
    if(return_type != Func::Void){
        return_addr = cur_func->new_Var();
        return_addr->type.star = 1;
        cur_bb->push(new Alloca(return_addr));
        if(return_type == Func::Int){
            return_addr->type.basic_type = Type::i32;
            cur_bb->push(new StoreInstr(ConstPool.getIntConstant(0), return_addr));
        }
        else if(return_type == Func::Float){
            return_addr->type.basic_type = Type::Float;
            cur_bb->push(new StoreInstr(ConstPool.getFloatConstant(0), return_addr));
        }
    }

    //处理函数参数
    for(auto arg : args){
        Var *var = cur_func->new_Var(arg.second->type);
        var->type.star++;//保存参数的值的变量，在函数中该变量代表该参数，参数没有const
        cur_bb->push(new Alloca(var));
        cur_bb->push(new StoreInstr(arg.second, var));
        cur_local_table->register_var(arg.first, var);
    }

    //在函数内创建返回基本块
    return_bb = cur_func->new_BB();

    //处理语句块
    ctx->block()->accept(this);

    if(return_type == Func::Void && (cur_bb->instrs.size() == 0 || !dynamic_cast<ControlInstr *>(cur_bb->instrs.back()))){
        cur_bb->push(new Jump(return_bb));
    }

    if(return_type != Func::Void){
        Var *return_val = cur_func->new_Var(return_addr->type);
        return_val->type.star--;
        return_bb->push(new Load(return_val, return_addr));
        return_bb->push(new Return(return_val));
    } else{
        return_bb->push(new Return(nullptr));
    }

    //清除函数内容
    for (VariableTable *i : local_var) delete i;
    local_var.clear();
    cur_local_table = nullptr;
    cur_func = nullptr;
    cur_bb = nullptr;
    return_bb = nullptr;
    return_addr = nullptr;

    return nullptr;
}

antlrcpp::Any ASTVisitor::visitFuncType(SysYParser::FuncTypeContext *ctx) {
    if(ctx->getText() == "int"){
        return Func::Int;
    } else if(ctx->getText() == "float"){
        return Func::Float;
    } else{
        return Func::Void;
    }
}

antlrcpp::Any ASTVisitor::visitFuncFParams(SysYParser::FuncFParamsContext *ctx) {
    vector<pair<string, Var *>> ret;
    for (auto i : ctx->funcFParam()){
        ret.push_back(i->accept(this));
    }
    return ret;
}

antlrcpp::Any ASTVisitor::visitFuncFParam(SysYParser::FuncFParamContext *ctx) {
    ctx->bType()->accept(this);//参数类型
    string name = ctx->Identifier()->getText();//参数名

    Type type;
    type.basic_type = decl_type;
    type.array_dims = get_array_dims(ctx->constExp());
    if(ctx->getText().find("[") != string::npos) type.star++;//如果是数组，则该变量是指针

    Var *var = cur_func->new_Var(type);

    return pair<string, Var*>{name, var};
}

//-----------------------------------------------------------------------------

antlrcpp::Any ASTVisitor::visitBlock(SysYParser::BlockContext *ctx) {
    VariableTable *parent = cur_local_table;
    VariableTable *child = new_variable_table(parent);
    cur_local_table = child;
    visitChildren(ctx);
    cur_local_table = parent;
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitBlockItem(SysYParser::BlockItemContext *ctx) {
    if(!dynamic_cast<ControlInstr *>(cur_bb->instrs.back())) return visitChildren(ctx);
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitAssignment(SysYParser::AssignmentContext *ctx) {
    ExpValue lhs_exp = ctx->lVal()->accept(this), rhs_exp = ctx->exp()->accept(this);
    IRValue *lhs = lhs_exp.value, *rhs = rhs_exp.value;

    if(rhs_exp.is_left_value) rhs = to_right_value(rhs);
    rhs = (this->*typeCast[lhs->getTypeLevel()])(rhs);
    cur_bb->push(new StoreInstr(rhs, lhs));

    return nullptr;
}

antlrcpp::Any ASTVisitor::visitExpStmt(SysYParser::ExpStmtContext *ctx) {
    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitBlockStmt(SysYParser::BlockStmtContext *ctx) {
    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitIfStmt1(SysYParser::IfStmt1Context *ctx) {
    antlrcpp::Any any = ctx->cond()->accept(this);
    //编译时可以确定的条件
    if(any.is<ExpValue>()){
        BoolConstant *boolConstant = dynamic_cast<BoolConstant *>(any.as<ExpValue>().value);
        if(boolConstant->isTrue()){
            ctx->stmt()->accept(this);
        }
        return nullptr;
    }
    //编译时不能确定的条件
    CondJumpList *cond = any.as<CondJumpList *>();
    //处理真语句块
    IR::BB *true_entry = cur_func->new_BB();
    cur_bb = true_entry;
    ctx->stmt()->accept(this);
    IR::BB *true_end = cur_bb;
    //处理出口块
    IR::BB *out = cur_func->new_BB();
    cur_bb = out;
    //添加控制流
    if(!dynamic_cast<ControlInstr *>(true_end->instrs.back())) true_end->push(new Jump(out));
    for (IR::BB **i : cond->true_list) (*i) = true_entry;
    for (IR::BB **i : cond->false_list) (*i) = out;
    delete cond;

    return nullptr;
}

antlrcpp::Any ASTVisitor::visitIfStmt2(SysYParser::IfStmt2Context *ctx) {
    antlrcpp::Any any = ctx->cond()->accept(this);
    //编译时可以确定的条件
    if(any.is<ExpValue>()){
        BoolConstant *boolConstant = dynamic_cast<BoolConstant *>(any.as<ExpValue>().value);
        boolConstant->isTrue() ? ctx->stmt(0)->accept(this) : ctx->stmt(1)->accept(this);
        return nullptr;
    }
    //编译时不能确定的条件
    CondJumpList *cond = any.as<CondJumpList *>();
    //处理真语句块
    IR::BB *true_entry = cur_func->new_BB();
    cur_bb = true_entry;
    ctx->stmt(0)->accept(this);
    IR::BB *true_end = cur_bb;
    //处理假语句块
    IR::BB *false_entry = cur_func->new_BB();
    cur_bb = false_entry;
    ctx->stmt(1)->accept(this);
    IR::BB *false_end = cur_bb;
    //处理出口块
    IR::BB *out = cur_func->new_BB();
    cur_bb = out;
    //添加控制流
    for (IR::BB **i : cond->true_list) (*i) = true_entry;
    for (IR::BB **i : cond->false_list) (*i) = false_entry;
    if(!dynamic_cast<ControlInstr *>(true_end->instrs.back())) true_end->push(new IR::Jump(out));
    if(!dynamic_cast<ControlInstr *>(false_end->instrs.back())) false_end->push(new IR::Jump(out));
    delete cond;

    return nullptr;
}

antlrcpp::Any ASTVisitor::visitWhileStmt(SysYParser::WhileStmtContext *ctx) {
    BB *prev_bb = cur_bb;
    //判断块
    IR::BB *cond_entry = cur_func->new_BB();
    cur_bb->push(new IR::Jump(cond_entry));
    cur_bb = cond_entry;
    //条件语句
    antlrcpp::Any any = ctx->cond()->accept(this);
    CondJumpList *cond = nullptr;
    if(any.is<ExpValue>()){
        BoolConstant *boolConstant = dynamic_cast<BoolConstant *>(any.as<ExpValue>().value);
        cur_bb = prev_bb;
        delete cur_bb->instrs.back();
        cur_bb->pop();
        if(!boolConstant->isTrue()){
            return nullptr;
        }
    } else{
        cond = any.as<CondJumpList *>();
    }
    //while程序体
    IR::BB *body_entry = cur_func->new_BB(), *out = cur_func->new_BB();
    if(!cond)//常数需要在cur_bb前添加跳转指令
        cur_bb->push(new IR::Jump(body_entry));
    cur_bb = body_entry;
    break_target.push_back(out);//break跳转到out块
    continue_target.push_back(cond ? cond_entry : body_entry);//continue跳转到cond_entry块/body_entry块
    ctx->stmt()->accept(this);
    break_target.pop_back();
    continue_target.pop_back();
    IR::BB *body_end = cur_bb;
    //处理出口块
    cur_bb = out;
    //处理控制流
    if(!dynamic_cast<ControlInstr *>(body_end->instrs.back())) body_end->push(new IR::Jump(cond ? cond_entry : body_entry));

    if(cond){
        for (IR::BB **i : cond->true_list) (*i) = body_entry;
        for (IR::BB **i : cond->false_list) (*i) = out;
        delete cond;
    }

    return nullptr;
}

antlrcpp::Any ASTVisitor::visitBreakStmt(SysYParser::BreakStmtContext *ctx) {
    cur_bb->push(new IR::Jump(*std::prev(break_target.end())));
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitContinueStmt(SysYParser::ContinueStmtContext *ctx) {
    cur_bb->push(new IR::Jump(*std::prev(continue_target.end())));
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitReturnStmt(SysYParser::ReturnStmtContext *ctx) {
    if (ctx->exp()) {//return exp;
        ExpValue expValue = ctx->exp()->accept(this).as<ExpValue>();
        IRValue *return_value = expValue.value;

        if(expValue.is_left_value) return_value = to_right_value(return_value);
        return_value = (this->*typeCast[cur_func->return_type])(return_value);

        if(return_value->getValue() != "0" && return_value->getValue() !="0x3FF0000000000000")
            cur_bb->push(new StoreInstr(return_value, return_addr));

    }
    cur_bb->push(new Jump(return_bb));
    return nullptr;
}

//-----------------------------------------------------------------------------

antlrcpp::Any ASTVisitor::visitExp(SysYParser::ExpContext *ctx) {
    return ctx->addExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitCond(SysYParser::CondContext *ctx) {
    return to_CondJumpList(ctx->lOrExp()->accept(this));
}

antlrcpp::Any ASTVisitor::visitLVal(SysYParser::LValContext *ctx) {
    Var *start_addr = resolve(ctx->Identifier()->getText());
    int start_star = start_addr->type.star;
    bool isPara = false;
    /*
     * start_star == start_addr->type.star 表示start_star只有一个*
     * 一个*的时候是正常的对a[10]取地址，此时a的类型是[10 x i32]*
     * %n = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 1
     * 两个*的时候是对参数数组a[]取地址，此时a的类型是i32**
     * 需要先进行一次load得到i32*
     * 然后再进行getelementptr，此时的getelementptr不需要填充第一个0
     */
    if(start_star > 1){
        isPara = true;
        Var *var = cur_func->new_Var(start_addr->type);
        var->type.is_const = false;//load后得到的变量一定不是常量
        var->type.star = start_star - 1;
        cur_bb->push(new Load(var, start_addr));
        start_addr = var;
    }
    if(ctx->exp().size()){
        //方式一：分多次求得地址
        vector<IRValue *> offset;
        Var *var = cur_func->new_Var(start_addr->type);
        var->type.is_const = false;//getelementptr后得到的变量一定不是常量
        if(!isPara){//不是参数，需要填充0并删除第一个维度
            offset.push_back(ConstPool.getIntConstant(0));
            var->type.array_dims.erase(var->type.array_dims.begin(), var->type.array_dims.begin() + 1);
        }

        ExpValue expValue = ctx->exp()[0]->accept(this);
        IRValue *irValue = expValue.value;
        if(expValue.is_left_value)
            irValue = to_right_value(irValue);
        offset.push_back(irValue);
        cur_bb->push(new GetElementPtr(var, start_addr, offset));
        start_addr = var;
        //之后的GetElementPtr指令
        for(int i = 1; i < ctx->exp().size(); i++){
            var = cur_func->new_Var(start_addr->type);
            var->type.is_const = false;//getelementptr后得到的变量一定不是常量
            var->type.array_dims.erase(var->type.array_dims.begin(), var->type.array_dims.begin() + 1);
            expValue = ctx->exp()[i]->accept(this);
            irValue = expValue.value;
            if(expValue.is_left_value)
                irValue = to_right_value(irValue);
            offset.clear();
            offset.push_back(ConstPool.getIntConstant(0));
            offset.push_back(irValue);
            cur_bb->push(new GetElementPtr(var, start_addr, offset));
            start_addr = var;
        }
        return ExpValue{var, true};//返回数组

//        //方式二：一次GetElementPtr指令求得地址
//        Var *var = cur_func->new_Var(start_addr->type);
//        var->type.is_const = false;
//        int minux_dims = ctx->exp().size() - (start_star - start_addr->type.star);
//        var->type.array_dims.erase(var->type.array_dims.begin(), var->type.array_dims.begin() + minux_dims);
//        vector<IRValue *> offset;
//        if(start_star == start_addr->type.star)
//            offset.push_back(ConstPool.getIntConstant(0));
//        for(int i = 0; i < ctx->exp().size(); i++){
//            ExpValue expValue = ctx->exp()[i]->accept(this);
//            IRValue *irValue = expValue.value;
//            if(expValue.is_left_value)
//                irValue = to_right_value(irValue);
//            offset.push_back(irValue);
//        }
//        cur_bb->push(new GetElementPtr(var, start_addr, offset));
//        return ExpValue{var, true};//返回数组
    }
    else {
        return ExpValue{start_addr, true};//返回变量
    }
}

antlrcpp::Any ASTVisitor::visitPrimaryExp1(SysYParser::PrimaryExp1Context *ctx) {
    return ctx->exp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitPrimaryExp2(SysYParser::PrimaryExp2Context *ctx) {
    return ctx->lVal()->accept(this);
}

antlrcpp::Any ASTVisitor::visitPrimaryExp3(SysYParser::PrimaryExp3Context *ctx) {
    return ctx->number()->accept(this);
}

antlrcpp::Any ASTVisitor::visitNumber(SysYParser::NumberContext *ctx) {
    if(ctx->IntConst())
        return ExpValue{ConstPool.getIntConstant(s2i(ctx->getText())), false};
    else
        return ExpValue{ConstPool.getFloatConstant(stof(ctx->getText())), false};
}

antlrcpp::Any ASTVisitor::visitUnary1(SysYParser::Unary1Context *ctx) {
    return ctx->primaryExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitUnary2(SysYParser::Unary2Context *ctx) {
    string func_name = ctx->Identifier()->getText();
    if(func_name == "starttime") func_name = "_sysy_starttime";
    if(func_name == "stoptime") func_name = "_sysy_stoptime";

    Func *func = functions.resolve(func_name);
    if(LibFunc *libFunc = dynamic_cast<LibFunc *>(func)) libFunc->used = true;

    if(func_name == "_sysy_starttime" || func_name == "_sysy_stoptime"){
        vector<IRValue *> args = {ConstPool.getIntConstant(ctx->start->getLine())};
        cur_bb->push(new Call(nullptr, func, args));
        return nullptr;
    }

    vector<IRValue *> args;
    if (ctx->funcRParams()){
        args = ctx->funcRParams()->accept(this).as<vector<IRValue *>>();
    }

    assert(func->args_type.size() == args.size());
    for(int i = 0; i < args.size(); i++){
        if(args[i]->isVar()){
            Var *arg = dynamic_cast<Var *>(args[i]);//实参
            Type para_type = func->args_type[i];//形参类型
            if(arg->type.array_dims.size() != para_type.array_dims.size()){//形参与实参维度不同
                Var *var = cur_func->new_Var(arg->type);//新建变量类型与实参相同
                var->type.array_dims = para_type.array_dims;//转换为形参的维度
                vector<IRValue *> offset;
                for(int j = 0; j < arg->type.array_dims.size() - para_type.array_dims.size() + 1; j++)
                    offset.push_back(ConstPool.getIntConstant(0));
                cur_bb->push(new GetElementPtr(var, arg, offset));
                args[i] = var;
            }
            if(para_type.star == 0 && arg->type.star == 1){//形参与实参*不同
                args[i] = to_right_value(arg);
            }
            args[i] = (this->*typeCast[func->args_type[i].basic_type])(args[i]);
        }
    }

    if(func->return_type != Func::Void){
        Var *var = cur_func->new_Var();
        if(func->return_type == Func::Int){
            var->type.basic_type = Type::i32;
        } else{
            var->type.basic_type = Type::Float;
        }
        cur_bb->push(new Call(var, func, args));
        return ExpValue{var, false};
    }

    cur_bb->push(new Call(nullptr, func, args));
    return nullptr;
}//调用函数

antlrcpp::Any ASTVisitor::visitUnary3(SysYParser::Unary3Context *ctx) {
    char op = ctx->unaryOp()->getText()[0];//操作符

    ExpValue lhs_exp = ctx->unaryExp()->accept(this).as<ExpValue>();
    IRValue *lhs = lhs_exp.value;

    if(lhs_exp.is_left_value) lhs = to_right_value(lhs);//可能返回常量

    if(lhs->isConstant()){
        switch (op) {
            case '+':
                break;
            case '-':
                lhs_exp.value = -(*dynamic_cast<Constant *>(lhs));
                break;
            case '!':
                lhs_exp.value = !(*dynamic_cast<Constant *>(lhs));
                break;
        }
        return lhs_exp;
    }

    Var *res;
    switch (op) {
        case '+':
            return ExpValue{lhs, false};
            break;
        case '-':
            if(lhs->isI1()) lhs = to_i32(dynamic_cast<Var *>(lhs));//i1转换为i32类型
            res = cur_func->new_Var(dynamic_cast<Var *>(lhs)->type);
            if(lhs->isI32()){
                cur_bb->push(new BinaryOperation(res, ConstPool.getIntConstant(0), lhs, BinaryOperator::SUB));
            } else{
                cur_bb->push(new UnaryOperation(res, lhs, UnaryOperator::FNEG));
            }
            return ExpValue{res, false};
            break;
        case '!':
            lhs = to_i1(dynamic_cast<Var *>(lhs));//转换为i1类型
            res = cur_func->new_Var();
            res->type.basic_type = Type::i1;
            cur_bb->push(new BinaryOperation(res, lhs, ConstPool.getTrue(), BinaryOperator::XOR));
            return ExpValue{res, false};
            break;
    }

    return nullptr;
}//一元运算

antlrcpp::Any ASTVisitor::visitUnaryOp(SysYParser::UnaryOpContext *ctx) {
    return nullptr;
}

antlrcpp::Any ASTVisitor::visitFuncRParams(SysYParser::FuncRParamsContext *ctx) {
    vector<IRValue *> args;
    for(auto i : ctx->funcRParam()){
        ExpValue expValue = i->accept(this);
        IRValue *irValue = expValue.value;
        args.emplace_back(irValue);
    }

    return args;
}

antlrcpp::Any ASTVisitor::visitExpAsRParam(SysYParser::ExpAsRParamContext *ctx) {
    return ctx->exp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitStringAsRParam(SysYParser::StringAsRParamContext *ctx) {
    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitMul1(SysYParser::Mul1Context *ctx) {
    return ctx->unaryExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitMul2(SysYParser::Mul2Context *ctx) {
    char op = ctx->children[1]->getText()[0];//操作符
    unordered_map<char, int> mulMap = {
            { '*', 0 },
            { '/', 1 },
            { '%', 2 }
    };
    int mulValue = mulMap[op];

    ExpValue lhs_exp = ctx->mulExp()->accept(this).as<ExpValue>(), rhs_exp = ctx->unaryExp()->accept(this).as<ExpValue>();
    IRValue *lhs = lhs_exp.value, *rhs = rhs_exp.value;

    if(lhs_exp.is_left_value) lhs = to_right_value(lhs);
    if(rhs_exp.is_left_value) rhs = to_right_value(rhs);

    if(lhs->isConstant() && rhs->isConstant()){//都为常量，直接进行运算返回常量
        IRValue *res;
        switch (op) {
            case '*':{
                res = mul(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
            case '/':{
                res = div(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
            case '%':{
                res = mod(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
        }
        if(!dynamic_cast<Constant *>(lhs)) delete lhs;
        if(!dynamic_cast<Constant *>(rhs)) delete rhs;
        return ExpValue{res, false};
    }
    //至少有一个是变量，需要生成中间代码
    toSameType(lhs, rhs);//转换为相同的类型
    Var *res;//新生成的变量
    if(lhs->isVar()) res= cur_func->new_Var(dynamic_cast<Var *>(lhs)->type);
    else res= cur_func->new_Var(dynamic_cast<Var *>(rhs)->type);

    if(res->isFloat()) mulValue += mulMap.size();
    switch (mulValue) {
        case 0:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::MUL));
            break;
        case 1:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::DIV));
            break;
        case 2:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::MOD));
            break;
        case 3:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::FMUL));
            break;
        case 4:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::FDIV));
            break;
    }

    return ExpValue{res, false};
}

antlrcpp::Any ASTVisitor::visitAdd1(SysYParser::Add1Context *ctx) {
    return ctx->mulExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitAdd2(SysYParser::Add2Context *ctx) {
    char op = ctx->children[1]->getText()[0];//操作符
    unordered_map<char, int> addMap = {
            { '+', 0 },
            { '-', 1 },
    };
    int addValue = addMap[op];

    ExpValue lhs_exp = ctx->addExp()->accept(this).as<ExpValue>(), rhs_exp = ctx->mulExp()->accept(this).as<ExpValue>();
    IRValue *lhs = lhs_exp.value, *rhs = rhs_exp.value;

    if(lhs_exp.is_left_value) lhs = to_right_value(lhs);
    if(rhs_exp.is_left_value) rhs = to_right_value(rhs);

    if(lhs->isConstant() && rhs->isConstant()){//都为常量，直接进行运算返回
        IRValue *res;
        switch (op) {
            case '+':{
                res = add(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
            case '-':{
                res = sub(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
        }
        if(!dynamic_cast<Constant *>(lhs)) delete lhs;
        if(!dynamic_cast<Constant *>(rhs)) delete rhs;
        return ExpValue{res, false};
    }

    toSameType(lhs, rhs);//转换为相同的类型
    Var *res;
    if(lhs->isVar()) res= cur_func->new_Var(dynamic_cast<Var *>(lhs)->type);
    else res= cur_func->new_Var(dynamic_cast<Var *>(rhs)->type);

    if(res->isFloat()) addValue += addMap.size();
    switch (addValue) {
        case 0:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::ADD));
            break;
        case 1:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::SUB));
            break;
        case 2:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::FADD));
            break;
        case 3:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::FSUB));
            break;
    }

    return ExpValue{res, false};
}

antlrcpp::Any ASTVisitor::visitRel1(SysYParser::Rel1Context *ctx) {
    return ctx->addExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitRel2(SysYParser::Rel2Context *ctx) {
    string ops = ctx->children[1]->getText();
    unordered_map<string, int> relMap = {
            { "<", 0 },
            { ">", 1 },
            {"<=", 2 },
            {">=", 3 }
    };
    int relValue = relMap[ops];

    ExpValue lhs_exp = ctx->relExp()->accept(this).as<ExpValue>(), rhs_exp = ctx->addExp()->accept(this).as<ExpValue>();
    IRValue *lhs = lhs_exp.value, *rhs = rhs_exp.value;

    if(lhs_exp.is_left_value) lhs = to_right_value(lhs);
    if(rhs_exp.is_left_value) rhs = to_right_value(rhs);

    if(lhs->isConstant() && rhs->isConstant()){//都为常量，直接进行运算返回
        IRValue *res;
        switch (relValue) {
            case 0:{
                res = lt(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
            case 1:{
                res = gt(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
            case 2:{
                res = le(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
            case 3:{
                res = ge(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
        }
        if(!dynamic_cast<Constant *>(lhs)) delete lhs;
        if(!dynamic_cast<Constant *>(rhs)) delete rhs;
        return ExpValue{res, false};
    }

    toSameType(lhs, rhs);
    if(lhs->isI1()){
        lhs = to_i32(lhs);
        rhs = to_i32(rhs);
    }
    Var *res= cur_func->new_Var();
    res->type.basic_type = Type::i1;

    if(lhs->isFloat()) relValue += relMap.size();
    switch (relValue) {
        case 0:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::LT));
            break;
        case 1:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::GT));
            break;
        case 2:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::LE));
            break;
        case 3:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::GE));
            break;
        case 4:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::ULT));
            break;
        case 5:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::UGT));
            break;
        case 6:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::ULE));
            break;
        case 7:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::UGE));
            break;
    }

    return ExpValue{res, false};

    return visitChildren(ctx);
}

antlrcpp::Any ASTVisitor::visitEq1(SysYParser::Eq1Context *ctx) {
    return ctx->relExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitEq2(SysYParser::Eq2Context *ctx) {
    string ops = ctx->children[1]->getText();
    unordered_map<string, int> eqMap = {
            { "==", 0 },
            { "!=", 1 }
    };
    int eqValue = eqMap[ops];

    ExpValue lhs_exp = ctx->eqExp()->accept(this).as<ExpValue>(),
            rhs_exp = ctx->relExp()->accept(this).as<ExpValue>();
    IRValue *lhs = lhs_exp.value, *rhs = rhs_exp.value;

    if(lhs_exp.is_left_value) lhs = to_right_value(lhs);
    if(rhs_exp.is_left_value) rhs = to_right_value(rhs);

    if(lhs->isConstant() && rhs->isConstant()){//都为常量，直接进行运算返回
        IRValue *res;
        switch (eqValue) {
            case 0:{
                res = eq(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
            case 1:{
                res = ne(dynamic_cast<Constant *>(lhs), dynamic_cast<Constant *>(rhs));
                break;
            }
        }
        if(!dynamic_cast<Constant *>(lhs)) delete lhs;
        if(!dynamic_cast<Constant *>(rhs)) delete rhs;
        return ExpValue{res, false};
    }

    toSameType(lhs, rhs);
    if(lhs->isI1()){
        lhs = to_i32(lhs);
        rhs = to_i32(rhs);
    }
    Var *res= cur_func->new_Var();
    res->type.basic_type = Type::i1;
    if(lhs->isFloat()) eqValue += eqMap.size();
    switch (eqValue) {
        case 0:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::EQ));
            break;
        case 1:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::NE));
            break;
        case 2:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::UEQ));
            break;
        case 3:
            cur_bb->push(new BinaryOperation(res, lhs, rhs, BinaryOperator::UNE));
            break;
    }

    return ExpValue{res, false};
}

antlrcpp::Any ASTVisitor::visitLAnd1(SysYParser::LAnd1Context *ctx) {
    return ctx->eqExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitLAnd2(SysYParser::LAnd2Context *ctx) {
    antlrcpp::Any lhs_any = to_CondJumpList(ctx->lAndExp()->accept(this));
    if(lhs_any.is<ExpValue>()){
        BoolConstant *lhs = dynamic_cast<BoolConstant *>(lhs_any.as<ExpValue>().value);
        if(lhs->isTrue()){
            return to_CondJumpList(ctx->eqExp()->accept(this));
        } else{
            return ExpValue{ConstPool.getFalse(), false};
        }
    }
    assert(lhs_any.is<CondJumpList *>());
    CondJumpList *lhs = lhs_any.as<CondJumpList *>();

    cur_bb = cur_func->new_BB();
    for (IR::BB **i : lhs->true_list) (*i) = cur_bb;
    antlrcpp::Any rhs_any = to_CondJumpList(ctx->eqExp()->accept(this));
    if(rhs_any.is<ExpValue>()){
        BoolConstant *rhs = dynamic_cast<BoolConstant *>(rhs_any.as<ExpValue>().value);
        if(rhs->isTrue()){
            return lhs;
        } else{
            IR::Branch *inst = new Branch(ConstPool.getFalse(), nullptr, nullptr);
            cur_bb->push(inst);
            cur_bb = nullptr;
            CondJumpList *rhs_jump_list = new CondJumpList();
            rhs_jump_list->true_list.push_back(&inst->target1);
            rhs_jump_list->false_list.push_back(&inst->target0);
            for (IR::BB **i : lhs->false_list)  rhs_jump_list->false_list.push_back(i);
            delete(lhs);
            return rhs_jump_list;
        }
    }
    assert(rhs_any.is<CondJumpList *>());
    CondJumpList *rhs = rhs_any.as<CondJumpList *>();
    for (IR::BB **i : lhs->false_list)  rhs->false_list.push_back(i);
    delete(lhs);

    return rhs;
}

antlrcpp::Any ASTVisitor::visitLOr1(SysYParser::LOr1Context *ctx) {
    return ctx->lAndExp()->accept(this);
}

antlrcpp::Any ASTVisitor::visitLOr2(SysYParser::LOr2Context *ctx) {
    antlrcpp::Any lhs_any = to_CondJumpList(ctx->lOrExp()->accept(this));
    if(lhs_any.is<ExpValue>()){
        BoolConstant *lhs = dynamic_cast<BoolConstant *>(lhs_any.as<ExpValue>().value);
        if(lhs->isTrue()){
            return ExpValue{ConstPool.getTrue(), false};
        } else{
            return to_CondJumpList(ctx->lAndExp()->accept(this));
        }
    }
    assert(lhs_any.is<CondJumpList *>());
    CondJumpList *lhs = lhs_any.as<CondJumpList *>();

    cur_bb = cur_func->new_BB();
    for (IR::BB **i : lhs->false_list) (*i) = cur_bb;
    antlrcpp::Any rhs_any = to_CondJumpList(ctx->lAndExp()->accept(this));
    if(rhs_any.is<ExpValue>()){
        BoolConstant *rhs = dynamic_cast<BoolConstant *>(rhs_any.as<ExpValue>().value);
        if(rhs->isTrue()){
            IR::Branch *inst = new Branch(ConstPool.getTrue(), nullptr, nullptr);
            cur_bb->push(inst);
            cur_bb = nullptr;
            CondJumpList *rhs_jump_list = new CondJumpList();
            rhs_jump_list->true_list.push_back(&inst->target1);
            rhs_jump_list->false_list.push_back(&inst->target0);
            for (IR::BB **i : lhs->true_list)  rhs_jump_list->true_list.push_back(i);
            delete(lhs);
            return rhs_jump_list;
        } else{
            return lhs;
        }
    }
    assert(rhs_any.is<CondJumpList *>());
    CondJumpList *rhs = rhs_any.as<CondJumpList *>();
    for (IR::BB **i : lhs->true_list)  rhs->true_list.push_back(i);
    delete(lhs);

    return rhs;
}

antlrcpp::Any ASTVisitor::visitConstExp(SysYParser::ConstExpContext *ctx) {
    return ctx->addExp()->accept(this);
}
