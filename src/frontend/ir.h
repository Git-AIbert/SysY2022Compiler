#pragma once

#include <iostream>
#include <string>
#include <vector>
#include <list>
#include <unordered_map>
#include <unordered_set>
#include <set>

#include "common/common.h"

using namespace std;

namespace IR{
    struct Printable {
        virtual void print(ostream &os) const = 0;
        virtual ~Printable() {}
    };

    ostream &operator<<(ostream &os, const Printable &r);

    struct Type : Printable{
        enum BasicType{i1, i32, Float} basic_type;
        vector<int> array_dims;
        int star = 0;
        bool is_const = false;

        const char* getBasicType() const{
            static const char *names[] = {"i1", "i32", "float"};
            return names[(int)basic_type];
        }
        bool isArray() const { return !array_dims.empty(); }
        bool isPtr() const { return star; }
        bool isI32() const{
            return basic_type == i32;
        }
        bool isFloat() const{
            return basic_type == Float;
        }
        bool isI1() const{
            return basic_type == i1;
        }
        Type(){}
        Type(BasicType basic_type) : basic_type(basic_type){}
        Type(BasicType basic_type, vector<int> array_dims, int star, bool is_const) :
        basic_type(basic_type), array_dims(array_dims), star(star), is_const(is_const){}
        Type(const Type &type){
            basic_type = type.basic_type;
            array_dims = type.array_dims;
            star = type.star;
            is_const = type.is_const;
        }
        string getType(int minus_star = 0) const;
        void print(ostream &os) const override;
    };

    static const Type UnknownLengthIntArray{Type::i32, {}, 1, false};
    static const Type UnknownLengthFloatArray{Type::Float, {}, 1, false};

    struct IRValue : Printable{
        bool is_var;

        IRValue(bool is_var) : is_var(is_var){}
        virtual string getType(int minus_star = 0) const = 0;
        virtual int getTypeLevel() const;
        virtual string getValue() const = 0;
        bool isVar(){ return is_var; }
        bool isConstant(){ return !is_var; }
        virtual bool isI32() const = 0;
        virtual bool isI1() const = 0;
        virtual bool isFloat() const = 0;
    };

    struct Constant : IRValue{
        Type::BasicType basic_type;

        Constant(Type::BasicType basicType = Type::i32) : IRValue(false), basic_type(basicType){}
        virtual string getType(int minus_star = 0) const override{ return getBasicType(); }
        string getValue() const override{ return "error"; }
        virtual Constant *operator-() const = 0;
        virtual Constant *operator!() const = 0;
        const char* getBasicType() const{
            static const char *names[] = {"i1", "i32", "float"};
            return names[(int)basic_type];
        }
        bool isI32() const override{ return basic_type == Type::i32; }
        bool isFloat() const override{ return basic_type == Type::Float; }
        bool isI1() const override{ return basic_type == Type::i1; }
        virtual bool isTrue() const = 0;
        virtual bool is1() const = 0;
        virtual bool is0() const = 0;
    };

    Constant *add(Constant *lhs, Constant *rhs);
    Constant *sub(Constant *lhs, Constant *rhs);
    Constant *mul(Constant *lhs, Constant *rhs);
    Constant *div(Constant *lhs, Constant *rhs);
    Constant *mod(Constant *lhs, Constant *rhs);
    Constant *eq(Constant *lhs, Constant *rhs);
    Constant *ne(Constant *lhs, Constant *rhs);
    Constant *lt(Constant *lhs, Constant *rhs);
    Constant *gt(Constant *lhs, Constant *rhs);
    Constant *le(Constant *lhs, Constant *rhs);
    Constant *ge(Constant *lhs, Constant *rhs);

    struct ConstantPool;

    struct IntConstant : Constant{
        const int value;

        string getValue() const override{ return to_string(value); }
        void print(ostream &os) const override;
        Constant *operator-() const override;
        Constant *operator!() const override;
        bool isTrue() const override;
        bool is1() const override;
        bool is0() const override;

        friend ConstantPool;
    private:
        IntConstant(int value) : value(value), Constant(Type::i32){}
    };

    struct FloatConstant : Constant{
        const float value;

        string getValue() const override;
        void print(ostream &os) const override;
        Constant *operator-() const override;
        Constant *operator!() const override;
        bool isTrue() const override;
        bool is1() const override;
        bool is0() const override;

        friend ConstantPool;
    private:
        FloatConstant(float value) : value(value), Constant(Type::Float){}
    };

    struct BoolConstant : Constant{
        const int value;

        string getValue() const override{ return (value ? "true" : "false"); }
        void print(ostream &os) const override;
        Constant *operator-() const override;
        Constant *operator!() const override;
        bool isTrue() const override;
        bool is1() const override;
        bool is0() const override;

        friend ConstantPool;
    private:
        BoolConstant(int value) : value(value), Constant(Type::i1){}
    };

    struct ConstantPool{
        unordered_map<int, IntConstant *> intPool;
        unordered_map<float, FloatConstant *> floatPool;
        BoolConstant *True = new BoolConstant(1);
        BoolConstant *False = new BoolConstant(0);

        IntConstant *getIntConstant(int num);
        FloatConstant *getFloatConstant(float num);
        BoolConstant *getTrue();
        BoolConstant *getFalse();
    };

    extern ConstantPool ConstPool;

    struct Instr;

    struct Var : IRValue{
        string name;//虚拟寄存器名
        Type type;
        Instr *def = nullptr;//变量的定义指令，函数参数没有定义指令
        QList<Instr *> users;
        vector<IRValue *> init_value;
        Var *original;
        unordered_set<Var *> alias;

        Var(string name) : name(name), IRValue(true){}
        Var(string name, const Type &type) : name(name), type(type), IRValue(true){}
        Var(string name, const Type::BasicType &basicType) : name(name), type(basicType), IRValue(true){}
        virtual string getType(int minus_star = 0) const override{ return type.getType(minus_star); }
        virtual string getValue() const override{ return name; }
        int count_elements() const;
        bool isArray() const{ return type.isArray(); }
        bool isI32() const override { return type.isI32(); }
        bool isFloat() const override{ return type.isFloat(); }
        bool isI1() const override{ return type.isI1(); }
        bool isConst() const{ return type.is_const; }
        bool isPtr() const{ return type.star; }
        bool hasInit() const{ return !init_value.empty(); }
        void print(ostream &os) const override;
        void set_def(Instr *instr){ def = instr; }
        void add_user(Instr *instr){ users.push_back(instr); }
        list<Instr *>::const_iterator delete_user(Instr *instr){ return users.remove(instr); }
        void replaceAllUsesWith(IRValue *irValue);
    };

    struct BB;

    struct Instr : Printable{
        BB *parent;//指令所在的基本块

        virtual void clearUser() = 0;
        virtual void reUser() = 0;
        virtual void replaceV1WithV2(IRValue *v1, IRValue *v2) = 0;
        void switchUsed(IRValue *v1, IRValue *v2);
        virtual bool useVar(Var *var) const = 0;
        void setParent(BB *pa){ parent = pa; }
        BB *getParent(){ return parent; }
        std::__list_const_iterator<Instr *, void *> eraseFromParent();
    };

    struct NormalFunc;

    struct BB : Printable{
        NormalFunc *parent;
        string name;
        QList<Instr *> instrs;
        unordered_set<BB *> preds;

        ~BB(){
            for(list<Instr *>::const_iterator it = instrs.begin(); it != instrs.end(); ++it)
                delete *it;
        }
        BB(NormalFunc *parent) : name(), parent(parent){}
        BB(string name, NormalFunc *parent) : name(name), parent(parent){}
        void push(Instr *instr) {//添加指令
            instrs.push_back(instr);
            instr->setParent(this);
        }
        void push_f(Instr *instr){
            instrs.push_front(instr);
            instr->setParent(this);
        }
        list<Instr *>::const_iterator insert(list<Instr *>::const_iterator pos,Instr * instr){//插入指令
            instr->setParent(this);
            return instrs.insert(pos, instr);
        }
        void pop(){//删除末尾指令
            instrs.pop_back();
        }
        list<Instr *>::const_iterator remove(Instr * instr){//按指令删除
            return instrs.remove(instr);
        }
        list<Instr *>::const_iterator erase(list<Instr *>::const_iterator instr){//按迭代器删除
            return instrs.erase(instr);
        }
        void add_pred(BB *bb) { preds.insert(bb); }
        void delete_pred(BB *bb) { preds.erase(bb); }
        void add_preds(unordered_set<BB *> bb) { preds.insert(bb.begin(), bb.end()); }
        vector<BB *> getSuccessor();
        int getLoopDepth();
        void print(ostream &os) const override;
    };

    struct Func : Printable{
        string name;
        enum ReturnType {Void, Int, Float} return_type;
        vector<Type> args_type;

        const char* getReturnType() const{
            static const char *names[] = {"void", "i32", "float"};
            return names[(int)return_type];
        }
        Func(){}
        Func(string name) : name(name){}
        Func(string name, ReturnType return_type, vector<Type> args_type) :
        name(name), return_type(return_type), args_type(args_type){}
        virtual bool onlyCal() = 0;
    };

    struct LibFunc : Func{
        bool used = false;

        LibFunc(string name, ReturnType return_type, vector<Type> args_type):
                Func(name, return_type, args_type){}
        bool onlyCal() override { return false; }
        void print(ostream &os) const override;
    };

    struct NormalFunc : Func{
        vector<BB *> bbs;
        BB *entry;
        int max_id;
        vector<Var *> args;//形参
        vector<bool> writed_args;// 是否对参数进行了写入操作
        unordered_set<Var *> writedGlobalVars;// 对哪些全局变量进行了写入操作
        unordered_set<Var *> usedGlobalVars;
        unordered_set<Var *> directWritedGlobalVars;
        unordered_set<Var *> directUsedGlobalVars;
        bool callLibFunc = false;// 是否调用了库函数

        NormalFunc(string name) : Func(name), max_id(0){}
        BB *getEntryBlock(){
            return entry;
        }
        BB *new_BB() {
            BB *bb = new BB('%' + to_string(max_id++), this);
            bbs.emplace_back(bb);
            return bb;
        }
        Var *new_Var(){
            Var *var = new Var('%' + to_string(max_id++));
            return var;
        }
        Var *new_Var(const Type &type){
            Var *var = new Var('%' + to_string(max_id++), type);
            return var;
        }
        Var *new_Var(const Type::BasicType &basicType){
            Var *var = new Var('%' + to_string(max_id++), basicType);
            return var;
        }
        Var *new_Arg(){
            Var *var = new Var('%' + to_string(max_id++));
            args.push_back(var);
            return var;
        }
        Var *new_Arg(const Type &type){
            Var *var = new Var('%' + to_string(max_id++), type);
            args.push_back(var);
            return var;
        }
        bool onlyCal() override;
        void print(ostream &os) const override;
    };

    struct CompileUnit : Printable{
        BB global_BB;
        vector<LibFunc *> lib_funcs;//修改为vector
        vector<NormalFunc *> funcs;

        CompileUnit() : global_BB(nullptr){}
        LibFunc *new_LibFunc(string name, Func::ReturnType return_type, vector<Type> args_type){
            LibFunc *libFunc = new LibFunc("@" + name, return_type, args_type);
            lib_funcs.push_back(libFunc);
            return libFunc;
        }
        NormalFunc *new_NormalFunc(string name) {
            NormalFunc *f = new NormalFunc("@" + name);
            funcs.push_back(f);
            return f;
        }
        void print(ostream &os) const override;
    };
}

//指令
namespace IR{
    struct StoreInstr : Instr{
        IRValue *value;
        IRValue *address;

        StoreInstr(IRValue *value, IRValue *address);
        void clearUser() override{}
        void reUser() override;
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override;
        bool useVar(Var *var) const override;
        void print(ostream &os) const override;
    };

    struct ControlInstr : Instr{
        virtual void replaceB1WithB2(BB *b1, BB *b2) = 0;
        void clearUser() override{}
    };

    struct Jump : ControlInstr{
        BB *target;

        Jump(BB *target) : target(target){}
        void reUser() override{}
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override{}
        void replaceB1WithB2(BB *b1, BB *b2) override{ target = b2; }
        bool useVar(Var *var) const override{ return false; }
        void print(ostream &os) const override;
    };

    struct Branch : ControlInstr{
        IRValue *cond;
        BB *target1, *target0;

        Branch(IRValue *cond, BB *target1, BB *target0);
        void reUser() override;
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override;
        void replaceB1WithB2(BB *b1, BB *b2) override{ target1 == b1 ? target1 = b2 : target0 = b2; }
        bool useVar(Var *var) const override{ return cond == var; }
        void print(ostream &os) const override;
    };

    struct Return : ControlInstr{
        IRValue *value;

        Return(IRValue *value);
        void reUser() override;
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override;
        void replaceB1WithB2(BB *b1, BB *b2) override{}
        bool useVar(Var *var) const override{ return value == var; }
        void print(ostream &os) const override;
    };

    struct VarWriteInstr : Instr{
        IRValue *left_value;

        VarWriteInstr(IRValue *left_value);
        ~VarWriteInstr(){ if(left_value) delete left_value; }
        void clearUser(){ if(left_value) dynamic_cast<Var *>(left_value)->users.clear();}
        virtual bool same(Instr *instr) const = 0;
    };

    struct GloablDecl : VarWriteInstr{
        GloablDecl(IRValue *left_value) : VarWriteInstr(left_value){}
        void reUser() override{}
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override{}
        bool same(Instr *instr) const override;
        bool useVar(Var *var) const override{ return false; }
        void print(ostream &os) const override;
    };

    struct Alloca : VarWriteInstr{
        Alloca(IRValue *left_value) : VarWriteInstr(left_value){}
        void reUser() override{}
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override{}
        bool same(Instr *instr) const override;
        bool useVar(Var *var) const override{ return false; }
        void print(ostream &os) const override;
    };

    struct Load : VarWriteInstr{
        IRValue *right_value;
        Load(IRValue *left_value, IRValue *right_value);
        void reUser() override;
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override;
        bool same(Instr *instr) const override;
        bool same_lvn(Instr *instr) const;//只在局部值编号时使用
        bool useVar(Var *var) const override{ return right_value == var; }
        void print(ostream &os) const override;
    };

    struct UnaryOperator : Printable{
        enum UType{
            ZEXT = 0,
            FTOI = 1,
            ITOF = 2,
            FNEG = 3
        } type;

        UnaryOperator(UType x) : type(x){}
        const string get_name() const {
            static const string names[] = {"zext",  "fptosi",  "sitofp", "fneg" };
            return names[(int)type];
        }
        void print(ostream &os) const override;
    };

    struct UnaryOperation : VarWriteInstr{
        IRValue *right_value;
        UnaryOperator op;

        UnaryOperation(IRValue *left_value, IRValue *right_value, UnaryOperator op);
        void reUser() override;
        IRValue * constantFold();
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override;
        bool same(Instr *instr) const override;
        bool useVar(Var *var) const override{ return right_value == var; }
        void print(ostream &os) const override;
    };

    struct BinaryOperator : Printable{
        enum BType{
            ADD = 0,
            SUB = 1,
            MUL = 2,
            DIV = 3,
            MOD = 4,
            FADD = 5,
            FSUB = 6,
            FMUL = 7,
            FDIV = 8,
            EQ = 9,
            NE = 10,
            GT = 11,
            GE = 12,
            LT = 13,
            LE = 14,
            UEQ = 15,
            UNE = 16,
            UGT = 17,
            UGE = 18,
            ULT = 19,
            ULE = 20,
            XOR = 21,
        } type;

        BinaryOperator(BType x) : type(x) {}
        const string get_name() const {
            static const string names[] = {"add nsw",  "sub nsw",  "mul nsw",  "sdiv", "srem",//整数算术运算
                                          "fadd", "fsub",  "fmul", "fdiv",//浮点数算数运算
                                          "icmp eq", "icmp ne", "icmp sgt", "icmp sge", "icmp slt", "icmp sle",//整数关系运算
                                          "fcmp ueq", "fcmp une", "fcmp ugt", "fcmp uge", "fcmp ult", "fcmp ule",//浮点数关系运算
                                          "xor"};//逻辑运算
            return names[(int)type];
        }
        void print(ostream &os) const override;
    };

    struct BinaryOperation : VarWriteInstr{
        IRValue *lhs, *rhs;
        BinaryOperator op;

        BinaryOperation(IRValue *left_value, IRValue *lhs,  IRValue *rhs, BinaryOperator op);
        void reUser() override;
        IRValue *constantFold();
        void constantPropagation();
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override;
        bool same(Instr *instr) const override;
        bool useVar(Var *var) const override;
        void print(ostream &os) const override;
    };

    struct GetElementPtr : VarWriteInstr{
        IRValue *start_addr;
        vector<IRValue *> offset;

        GetElementPtr(IRValue *left_value, IRValue *start_addr, vector<IRValue *> offset);
        void reUser() override;
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override;
        bool same(Instr *instr) const override;
        bool useVar(Var *var) const override;
        void print(ostream &os) const override;
    };

    struct Call : VarWriteInstr{
        Func *func;
        vector<IRValue *> args;

        Call(IRValue *left_value, Func *func, vector<IRValue *> args);
        void reUser() override;
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override;
        bool same(Instr *instr) const override;
        bool useVar(Var *var) const override;
        void print(ostream &os) const override;
    };

    struct Phi : VarWriteInstr{
        unordered_map<BB *, IRValue *> incomings;

        Phi(IRValue *left_value) : VarWriteInstr(left_value){}
        void reUser() override;
        void add_incomingValue(BB *bb, IRValue *irValue);
        void replaceV1WithV2(IRValue *v1, IRValue *v2) override;
        void replaceB1WithBs(BB *b1, unordered_set<BB *> bbs);
        bool same(Instr *instr) const override;
        bool useVar(Var *var) const override;
        void print(ostream &os) const override;
    };
}





