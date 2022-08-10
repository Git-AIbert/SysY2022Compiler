#pragma once

#include <optional>
#include <string>
#include <utility>
#include <variant>
#include <vector>

#include "frontend/SysYBaseVisitor.h"
#include "frontend/symbol_table.h"
#include "frontend/ast_value.h"
#include "optimizer/FrontendPass.h"

class ASTVisitor : public SysYBaseVisitor {
    CompileUnit &ir;

    FunctionTable functions;
    VariableTable global_var;
    vector<VariableTable *> local_var;
    VariableTable *cur_local_table;

    string cur_func_name;
    NormalFunc *cur_func;
    BB *cur_bb, *return_bb;
    Var *return_addr;
    vector<IR::BB *> break_target, continue_target;

    Type::BasicType decl_type;

    map<Type::BasicType, int> typeLevel = {
            { Type::i1, 0 },
            { Type::i32, 1 },
            { Type::Float, 2 }
    };

    typedef IRValue *(ASTVisitor::*fp)(IR::IRValue *);
    fp typeCast[3] = {&ASTVisitor::to_i1, &ASTVisitor::to_i32, &ASTVisitor::to_float};

    int s2i(string str);
    void register_lib_function(string name, Func::ReturnType return_type, vector<Type> args_type);
    void register_lib_functions();
    VariableTable *new_variable_table(VariableTable *parent);
    vector<int> get_array_dims(vector<SysYParser::ConstExpContext *> dims);
    Var *resolve(const string &name);
    IRValue *to_right_value(IRValue *left_value);
    IRValue *to_i1(IRValue *irValue);
    IRValue *to_i32(IRValue *irValue);
    IRValue *to_float(IRValue *irValue);
    void toSameType(IRValue *&lhs, IRValue *&rhs);
    antlrcpp::Any to_CondJumpList(antlrcpp::Any value);

    void dfs_const_init(SysYParser::ListConstInitValContext *node, const vector<int> &shape, Var *var);
    void parse_const_init(Var* var, SysYParser::ConstInitValContext *root);

    void dfs_var_init(SysYParser::ListInitvalContext *node, const vector<int> &shape, Var *var);
    void parse_var_init(Var* var, SysYParser::InitValContext *root);
    void gen_var_init_ir(Var *var);


    public:
    ASTVisitor(IR::CompileUnit &_ir);

    using node = antlr4::tree::ParseTree;

    virtual antlrcpp::Any visitChildren(antlr4::tree::ParseTree *ctx) override;

    // node visitors:

    virtual antlrcpp::Any visitCompUnit(SysYParser::CompUnitContext *ctx) override;

    virtual antlrcpp::Any visitDecl(SysYParser::DeclContext *ctx) override;

    virtual antlrcpp::Any visitConstDecl(SysYParser::ConstDeclContext *ctx) override;

    virtual antlrcpp::Any visitBType(SysYParser::BTypeContext *ctx) override;

    virtual antlrcpp::Any visitConstDef(SysYParser::ConstDefContext *ctx) override;

    virtual antlrcpp::Any visitScalarConstInitVal(SysYParser::ScalarConstInitValContext *ctx) override;

    virtual antlrcpp::Any visitListConstInitVal(SysYParser::ListConstInitValContext *ctx) override;

    virtual antlrcpp::Any visitVarDecl(SysYParser::VarDeclContext *ctx) override;

    virtual antlrcpp::Any visitUninitVarDef(SysYParser::UninitVarDefContext *ctx) override;

    virtual antlrcpp::Any visitInitVarDef(SysYParser::InitVarDefContext *ctx) override;

    virtual antlrcpp::Any visitScalarInitVal(SysYParser::ScalarInitValContext *ctx) override;

    virtual antlrcpp::Any visitListInitval(SysYParser::ListInitvalContext *ctx) override;

    virtual antlrcpp::Any visitFuncDef(SysYParser::FuncDefContext *ctx) override;

    virtual antlrcpp::Any visitFuncType(SysYParser::FuncTypeContext *ctx) override;

    virtual antlrcpp::Any visitFuncFParams(SysYParser::FuncFParamsContext *ctx) override;

    virtual antlrcpp::Any visitFuncFParam(SysYParser::FuncFParamContext *ctx) override;

    virtual antlrcpp::Any visitBlock(SysYParser::BlockContext *ctx) override;

    virtual antlrcpp::Any visitBlockItem(SysYParser::BlockItemContext *ctx) override;

    virtual antlrcpp::Any visitAssignment(SysYParser::AssignmentContext *ctx) override;

    virtual antlrcpp::Any visitExpStmt(SysYParser::ExpStmtContext *ctx) override;

    virtual antlrcpp::Any visitBlockStmt(SysYParser::BlockStmtContext *ctx) override;

    virtual antlrcpp::Any visitIfStmt1(SysYParser::IfStmt1Context *ctx) override;

    virtual antlrcpp::Any visitIfStmt2(SysYParser::IfStmt2Context *ctx) override;

    virtual antlrcpp::Any visitWhileStmt(SysYParser::WhileStmtContext *ctx) override;

    virtual antlrcpp::Any visitBreakStmt(SysYParser::BreakStmtContext *ctx) override;

    virtual antlrcpp::Any visitContinueStmt(SysYParser::ContinueStmtContext *ctx) override;

    virtual antlrcpp::Any visitReturnStmt(SysYParser::ReturnStmtContext *ctx) override;

    virtual antlrcpp::Any visitExp(SysYParser::ExpContext *ctx) override;

    virtual antlrcpp::Any visitCond(SysYParser::CondContext *ctx) override;

    virtual antlrcpp::Any visitLVal(SysYParser::LValContext *ctx) override;

    virtual antlrcpp::Any visitPrimaryExp1(SysYParser::PrimaryExp1Context *ctx) override;

    virtual antlrcpp::Any visitPrimaryExp2(SysYParser::PrimaryExp2Context *ctx) override;

    virtual antlrcpp::Any visitPrimaryExp3(SysYParser::PrimaryExp3Context *ctx) override;

    virtual antlrcpp::Any visitNumber(SysYParser::NumberContext *ctx) override;

    virtual antlrcpp::Any visitUnary1(SysYParser::Unary1Context *ctx) override;

    virtual antlrcpp::Any visitUnary2(SysYParser::Unary2Context *ctx) override;

    virtual antlrcpp::Any visitUnary3(SysYParser::Unary3Context *ctx) override;

    virtual antlrcpp::Any visitUnaryOp(SysYParser::UnaryOpContext *ctx) override;

    virtual antlrcpp::Any visitFuncRParams(SysYParser::FuncRParamsContext *ctx) override;

    virtual antlrcpp::Any visitExpAsRParam(SysYParser::ExpAsRParamContext *ctx) override;

    virtual antlrcpp::Any visitStringAsRParam(SysYParser::StringAsRParamContext *ctx) override;

    virtual antlrcpp::Any visitMul2(SysYParser::Mul2Context *ctx) override;

    virtual antlrcpp::Any visitMul1(SysYParser::Mul1Context *ctx) override;

    virtual antlrcpp::Any visitAdd2(SysYParser::Add2Context *ctx) override;

    virtual antlrcpp::Any visitAdd1(SysYParser::Add1Context *ctx) override;

    virtual antlrcpp::Any visitRel2(SysYParser::Rel2Context *ctx) override;

    virtual antlrcpp::Any visitRel1(SysYParser::Rel1Context *ctx) override;

    virtual antlrcpp::Any visitEq1(SysYParser::Eq1Context *ctx) override;

    virtual antlrcpp::Any visitEq2(SysYParser::Eq2Context *ctx) override;

    virtual antlrcpp::Any visitLAnd2(SysYParser::LAnd2Context *ctx) override;

    virtual antlrcpp::Any visitLAnd1(SysYParser::LAnd1Context *ctx) override;

    virtual antlrcpp::Any visitLOr1(SysYParser::LOr1Context *ctx) override;

    virtual antlrcpp::Any visitLOr2(SysYParser::LOr2Context *ctx) override;

    virtual antlrcpp::Any visitConstExp(SysYParser::ConstExpContext *ctx) override;
    };
