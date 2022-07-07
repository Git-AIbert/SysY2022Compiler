#pragma once

#include <optional>
#include <string>
#include <utility>
#include <variant>
#include <vector>

#include "frontend/SysYBaseVisitor.h"
#include "frontend/value.hpp"
#include "frontend/symbol_table.hpp"
#include "optimizer/ir.hpp"


class ASTVisitor : public SysYBaseVisitor {

    enum ValueMode { normal, compile_time, condition } mode;

    //初始化部分
    IR::NormalFunc *init_func;
    IR::BB *init_bb;

    //函数表
    FunctionTable functions;//只有一个
    //全局变量表
    VariableTable global_var;//只有一个
    int string_literal_n;
    //CompileUnit的引用
    IR::CompileUnit &ir;

    //当前函数名
    std::string cur_func_name;
    //当前函数指针
    IR::NormalFunc *cur_func;
    //基本块
    IR::BB *cur_bb, *return_bb;
    //基本块及其返回指令对的向量
    std::vector<std::pair<IR::Reg, IR::BB *>> return_value;
    //局部变量表向量
    std::vector<VariableTable *> local_var;  // local var table in current function, clear and destruct on
    // finishing processing the function
    //当前局部变量表
    VariableTable *cur_local_table;
    // when cur_func == nullptr, cur_bb is nullptr, local_var is empty,
    // cur_local_table is nullptr
    //在初始化函数内，是否找到主函数
    bool in_init, found_main;
    //？？？
    std::vector<IR::BB *> break_target, continue_target;

    bool cur_bType_is_int, cur_funcType_is_int;

    IR::Reg return_addr;


    void register_lib_function(std::string name, bool return_non_void,bool return_is_int, std::vector<std::variant<Type, StringType>> params);
    void register_lib_functions();
    std::vector<MemSize> get_array_dims(std::vector<SysYParser::ConstExpContext *> dims);
    IRValue to_IRValue(antlrcpp::Any value);  // check null, IRValue and CondJumpList
    CondJumpList to_CondJumpList(antlrcpp::Any value);  // check null, IRValue and CondJumpList, after this
    // call, cur_bb is nullptr
    IR::Reg get_value(const IRValue &value);  // check array
    IR::Reg new_reg();
    IR::BB *new_BB();
    VariableTable *new_variable_table(VariableTable *parent);
    VariableTableEntry *resolve(const std::string &name);

    antlrcpp::Any parse_const_init(SysYParser::ConstInitValContext *root,
                                          const std::vector<MemSize> &shape);
    //dfs常量初始化
    void dfs_const_init(SysYParser::ListConstInitValContext *node,
                        const std::vector<MemSize> &shape,
                        std::vector<int32_t> &result);
    void dfs_const_init(SysYParser::ListConstInitValContext *node,
                        const std::vector<MemSize> &shape,
                        std::vector<float> &result);
    std::vector<std::optional<IR::Reg>> parse_var_init(
            SysYParser::InitValContext *root, const std::vector<MemSize> &shape);
    //dfs变量初始化
    void dfs_var_init(SysYParser::ListInitvalContext *node,
                      const std::vector<MemSize> &shape,
                      std::vector<std::optional<IR::Reg>> &result);
    //生成变量初始化ir
    void gen_var_init_ir(const std::vector<std::optional<IR::Reg>> &init,
                         IR::MemObject *obj, bool ignore_zero);

 public:
    ASTVisitor(IR::CompileUnit &_ir);

  using node = antlr4::tree::ParseTree;

  virtual antlrcpp::Any visitChildren(antlr4::tree::ParseTree *ctx) override;

  // node visitors:

  virtual antlrcpp::Any visitCompUnit(
      SysYParser::CompUnitContext *ctx) override;

  virtual antlrcpp::Any visitDecl(SysYParser::DeclContext *ctx) override;

  virtual antlrcpp::Any visitConstDecl(
      SysYParser::ConstDeclContext *ctx) override;

  virtual antlrcpp::Any visitBType(SysYParser::BTypeContext *ctx) override;

  virtual antlrcpp::Any visitConstDef(
      SysYParser::ConstDefContext *ctx) override;

  virtual antlrcpp::Any visitScalarConstInitVal(
      SysYParser::ScalarConstInitValContext *ctx) override;

  virtual antlrcpp::Any visitListConstInitVal(
      SysYParser::ListConstInitValContext *ctx) override;

  virtual antlrcpp::Any visitVarDecl(SysYParser::VarDeclContext *ctx) override;

  virtual antlrcpp::Any visitUninitVarDef(
      SysYParser::UninitVarDefContext *ctx) override;

  virtual antlrcpp::Any visitInitVarDef(
      SysYParser::InitVarDefContext *ctx) override;

  virtual antlrcpp::Any visitScalarInitVal(
      SysYParser::ScalarInitValContext *ctx) override;

  virtual antlrcpp::Any visitListInitval(
      SysYParser::ListInitvalContext *ctx) override;

  virtual antlrcpp::Any visitFuncDef(SysYParser::FuncDefContext *ctx) override;

  virtual antlrcpp::Any visitFuncType(
      SysYParser::FuncTypeContext *ctx) override;

  virtual antlrcpp::Any visitFuncFParams(
      SysYParser::FuncFParamsContext *ctx) override;

  virtual antlrcpp::Any visitFuncFParam(
      SysYParser::FuncFParamContext *ctx) override;

  virtual antlrcpp::Any visitBlock(SysYParser::BlockContext *ctx) override;

  virtual antlrcpp::Any visitBlockItem(
      SysYParser::BlockItemContext *ctx) override;

  virtual antlrcpp::Any visitAssignment(
      SysYParser::AssignmentContext *ctx) override;

  virtual antlrcpp::Any visitExpStmt(SysYParser::ExpStmtContext *ctx) override;

  virtual antlrcpp::Any visitBlockStmt(
      SysYParser::BlockStmtContext *ctx) override;

  virtual antlrcpp::Any visitIfStmt1(SysYParser::IfStmt1Context *ctx) override;

  virtual antlrcpp::Any visitIfStmt2(SysYParser::IfStmt2Context *ctx) override;

  virtual antlrcpp::Any visitWhileStmt(
      SysYParser::WhileStmtContext *ctx) override;

  virtual antlrcpp::Any visitBreakStmt(
      SysYParser::BreakStmtContext *ctx) override;

  virtual antlrcpp::Any visitContinueStmt(
      SysYParser::ContinueStmtContext *ctx) override;

  virtual antlrcpp::Any visitReturnStmt(
      SysYParser::ReturnStmtContext *ctx) override;

  virtual antlrcpp::Any visitExp(SysYParser::ExpContext *ctx) override;

  virtual antlrcpp::Any visitCond(SysYParser::CondContext *ctx) override;

  virtual antlrcpp::Any visitLVal(SysYParser::LValContext *ctx) override;

  virtual antlrcpp::Any visitPrimaryExp1(
      SysYParser::PrimaryExp1Context *ctx) override;

  virtual antlrcpp::Any visitPrimaryExp2(
      SysYParser::PrimaryExp2Context *ctx) override;

  virtual antlrcpp::Any visitPrimaryExp3(
      SysYParser::PrimaryExp3Context *ctx) override;

  virtual antlrcpp::Any visitNumber(SysYParser::NumberContext *ctx) override;

  virtual antlrcpp::Any visitUnary1(SysYParser::Unary1Context *ctx) override;

  virtual antlrcpp::Any visitUnary2(SysYParser::Unary2Context *ctx) override;

  virtual antlrcpp::Any visitUnary3(SysYParser::Unary3Context *ctx) override;

  virtual antlrcpp::Any visitUnaryOp(SysYParser::UnaryOpContext *ctx) override;

  virtual antlrcpp::Any visitFuncRParams(
      SysYParser::FuncRParamsContext *ctx) override;

  virtual antlrcpp::Any visitExpAsRParam(
      SysYParser::ExpAsRParamContext *ctx) override;

  virtual antlrcpp::Any visitStringAsRParam(
      SysYParser::StringAsRParamContext *ctx) override;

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

  virtual antlrcpp::Any visitConstExp(
      SysYParser::ConstExpContext *ctx) override;
};
