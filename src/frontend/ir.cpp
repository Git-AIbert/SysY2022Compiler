#include "frontend/ir.h"

#define reName(T, obj)                      \
if(auto obj_T = dynamic_cast<T *>(obj)){    \
    obj_T->name = mapping[obj_T->name];     \
}

#define const_binary_operation(op)                                          \
if(lhs->isI32()){                                                           \
    int lhs_int = dynamic_cast<IntConstant *>(lhs)->value;                  \
    if(rhs->isI32()){                                                       \
        int rhs_int = dynamic_cast<IntConstant *>(rhs)->value;              \
        return ConstPool.getIntConstant(lhs_int op rhs_int);                \
    }                                                                       \
    if(rhs->isFloat()){                                                     \
        float rhs_float = dynamic_cast<FloatConstant *>(rhs)->value;        \
        return ConstPool.getFloatConstant(lhs_int op rhs_float);            \
    }                                                                       \
    return nullptr;                                                         \
}                                                                           \
if(lhs->isFloat()){                                                         \
    float lhs_float = dynamic_cast<FloatConstant *>(lhs)->value;            \
    if(rhs->isI32()){                                                       \
        int rhs_int = dynamic_cast<IntConstant *>(rhs)->value;              \
        return ConstPool.getFloatConstant(lhs_float op rhs_int);            \
    }                                                                       \
    if(rhs->isFloat()){                                                     \
        float rhs_float = dynamic_cast<FloatConstant *>(rhs)->value;        \
        return ConstPool.getFloatConstant(lhs_float op rhs_float);          \
    }                                                                       \
    return nullptr;                                                         \
}                                                                           \
return nullptr;                                                             \

#define rhs_relation(op)                                                    \
if(rhs->isI32()){                                                           \
    int rhs_value = dynamic_cast<IntConstant *>(rhs)->value;                \
    return lhs_value op rhs_value ? ConstPool.getTrue() : ConstPool.getFalse(); \
}                                                                           \
if(rhs->isFloat()){                                                         \
    float rhs_value = dynamic_cast<FloatConstant *>(rhs)->value;            \
    return lhs_value op rhs_value ? ConstPool.getTrue() : ConstPool.getFalse(); \
}                                                                           \
if(rhs->isI1()){                                                            \
    int rhs_value = dynamic_cast<BoolConstant *>(rhs)->value;               \
    return lhs_value op rhs_value ? ConstPool.getTrue() : ConstPool.getFalse(); \
}                                                                           \
return nullptr;

#define const_relation_operation(op)                                        \
if(lhs->isI32()){                                                           \
    int lhs_value = dynamic_cast<IntConstant *>(lhs)->value;                \
    rhs_relation(op)                                                        \
}                                                                           \
if(lhs->isFloat()){                                                         \
    float lhs_value = dynamic_cast<FloatConstant *>(lhs)->value;            \
    rhs_relation(op)                                                        \
}                                                                           \
if(lhs->isI1()){                                                            \
    int lhs_value = dynamic_cast<BoolConstant *>(lhs)->value;               \
    rhs_relation(op)                                                        \
}                                                                           \
return nullptr;

namespace IR{
    ostream &operator<<(ostream &os, const Printable &r) {
        r.print(os);
        return os;
    }

    string Type::getType(int minus_star) const{
        string t;
        if(isArray()){
            for(auto dim : array_dims){
                t += "[" + to_string(dim) + " x ";
            }
            t += getBasicType() + string(array_dims.size(), ']') + string(star - minus_star, '*');
            return t;
        }
        return getBasicType() + string(star - minus_star, '*');
    }

    void Type::print(ostream &os) const {}

    int IRValue::getTypeLevel() const {
        if(isI1()) return 0;
        return isI32() ? 1 : 2;
    }

    Constant *add(Constant *lhs, Constant *rhs) {
        const_binary_operation(+)
    }

    Constant *sub(Constant *lhs, Constant *rhs) {
        const_binary_operation(-)
    }

    Constant *mul(Constant *lhs, Constant *rhs) {
        const_binary_operation(*)
    }

    Constant *div(Constant *lhs, Constant *rhs) {
        const_binary_operation(/)
    }

    Constant *mod(Constant *lhs, Constant *rhs) {
        IntConstant *lhs_int = dynamic_cast<IntConstant *>(lhs), *rhs_int = dynamic_cast<IntConstant *>(rhs);
        return ConstPool.getIntConstant(lhs_int->value % rhs_int->value);
    }

    Constant *eq(Constant *lhs, Constant *rhs) {
        const_relation_operation(==)
    }

    Constant *ne(Constant *lhs, Constant *rhs) {
        const_relation_operation(!=)
    }

    Constant *lt(Constant *lhs, Constant *rhs) {
        const_relation_operation(<)
    }

    Constant *gt(Constant *lhs, Constant *rhs) {
        const_relation_operation(>)
    }

    Constant *le(Constant *lhs, Constant *rhs) {
        const_relation_operation(<=)
    }

    Constant *ge(Constant *lhs, Constant *rhs) {
        const_relation_operation(>=)
    }

    Constant *IntConstant::operator-() const {
        return ConstPool.getIntConstant(-value);
    }

    Constant *IntConstant::operator!() const {
        return value ? ConstPool.getFalse() : ConstPool.getTrue();
    }

    bool IntConstant::isTrue() const{
        return value;
    }

    bool IntConstant::is1() const{
        return value == 1;
    }

    bool IntConstant::is0() const{
        return value == 0;
    }

    void IntConstant::print(ostream &os) const {
        os << getBasicType() << " " << value;
    }

    string FloatConstant::getValue() const{
        union{
            double x;
            unsigned char s[8];
        } float2hex;
        float2hex.x=value;
        char str[17];
        str[16] = '\0';
        sprintf(str, "0x%02X%02X%02X%02X%02X%02X%02X%02X",float2hex.s[7],float2hex.s[6],float2hex.s[5],float2hex.s[4],float2hex.s[3],float2hex.s[2],float2hex.s[1],float2hex.s[0]);
        return str;
    }

    Constant *FloatConstant::operator-() const {
        return ConstPool.getFloatConstant(-value);
    }

    Constant *FloatConstant::operator!() const {
        return value ? ConstPool.getFalse() : ConstPool.getTrue();
    }

    bool FloatConstant::isTrue() const{
        return value;
    }

    bool FloatConstant::is1() const{
        return value == 1;
    }

    bool FloatConstant::is0() const{
        return value == 0;
    }

    void FloatConstant::print(ostream &os) const {
        os << getBasicType() << " " << getValue();
    }

    Constant *BoolConstant::operator-() const {
        return value ? ConstPool.getIntConstant(-1) : ConstPool.getIntConstant(0);
    }

    Constant *BoolConstant::operator!() const {
        return value ? ConstPool.getFalse() : ConstPool.getTrue();
    }

    bool BoolConstant::isTrue() const{
        return value;
    }

    bool BoolConstant::is1() const{
        return value == 1;
    }

    bool BoolConstant::is0() const{
        return value == 0;
    }

    void BoolConstant::print(ostream &os) const {
        os << getBasicType() << " " << (value ? "true" : "false");
    }

    IntConstant *ConstantPool::getIntConstant(int num){
        if(intPool.count(num))
            return intPool[num];
        IntConstant *intConstant = new IntConstant(num);
        intPool[num] = intConstant;
        return intConstant;
    }

    FloatConstant *ConstantPool::getFloatConstant(float num){
        if(floatPool.count(num))
            return floatPool[num];
        FloatConstant *floatConstant = new FloatConstant(num);
        floatPool[num] = floatConstant;
        return floatConstant;
    }

    BoolConstant *ConstantPool::getTrue(){
        return True;
    }

    BoolConstant *ConstantPool::getFalse(){
        return False;
    }

    ConstantPool ConstPool;

    int Var::count_elements() const{
        int ret = 1;
        for (int i : type.array_dims) ret *= i;
        return ret;
    }

    void Var::replaceAllUsesWith(IRValue *irValue) {
        for(list<Instr *>::const_iterator it = users.begin(); it != users.end() ;){
            Instr *user = *it;
            ++it;//提前找到下一个迭代器位置
            user->replaceV1WithV2(this, irValue);
            //修改为由replaceV1WithV2维护使用者列表
        }
    }

    void Var::print(ostream &os) const {
        if(isConst() && !isPtr()){
            os << getType() << " " << *init_value[0];
        } else{
            os << getType() << " " << name;
        }
    }

    std::__list_const_iterator<Instr *, void *> Instr::eraseFromParent(){
        return getParent()->remove(this);
    }

    void BB::print(ostream &os) const {
        os << name.substr(1) << ":";
        if(!preds.empty()){
            auto it = preds.begin();
            os << "                                               ; preds = " << (*it++)->name;
            for(; it != preds.end(); ++it){
                os << ", " << (*it)->name;
            }
        }
        os << "\n";
        for (auto &x : instrs) {
            os << "\t" << *x << "\n";
        }
    }

    vector<BB *> BB::getSuccessor(){
        vector<BB *> successors;
        if(dynamic_cast<ControlInstr *>(instrs.back())){
            if(auto jump = dynamic_cast<Jump *>(instrs.back())){
                successors.push_back(jump->target);
            }
            if(auto branch = dynamic_cast<Branch *>(instrs.back())){
                successors.push_back(branch->target1);
                successors.push_back(branch->target0);
            }
        }
        return successors;
    }

    void LibFunc::print(ostream &os) const {
        os << "declare dso_local " << getReturnType() << " " << name << "(";
        for(int i = 0; i < args_type.size(); i++){
            if(i) os << ", ";
            os << args_type[i].getType();
        }
        os << ") #1";
    }

    bool NormalFunc::onlyCal(){
        for(int i = 0; i < writed_args.size(); i++){
            if(writed_args[i])
                return false;
        }
        if(!writedGlobalVars.empty())
            return false;
        if(callLibFunc)
            return false;
        return true;
    }

    void NormalFunc::print(ostream &os) const {
        os << "define dso_local " << getReturnType() << " " << name << "(";
        for(int i = 0; i < args.size(); i++){
            if(i != 0){
                os << ", ";
            }
            os << *args[i];
        }
        os << ") #0 " << "{\n";
        for (auto &bb : bbs){
            if(bb == entry){
                for (auto &x : bb->instrs) {
                    os << "\t" << *x << "\n";
                }
                continue;
            }
            os << "\n" << *bb;
        }
        os << "}\n";
    }

    void CompileUnit::print(ostream &os) const {
        os << "target datalayout = \"e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64\"\n"
              "target triple = \"armv7-unknown-linux-gnueabihf\"\n\n";
        for (auto &instr : global_BB.instrs) os << *instr << "\n";
        os << "\n";
        for (auto &lib_f : lib_funcs){
            if(lib_f->used) os << *lib_f << "\n";
        }
        os << "\n";
        for (auto &f : funcs) os << *f << "\n";
        os << "attributes #0 = { noinline nounwind \"frame-pointer\"=\"all\" \"min-legal-vector-width\"=\"0\" \"no-trapping-math\"=\"true\" \"stack-protector-buffer-size\"=\"8\" \"target-cpu\"=\"arm1176jzf-s\" \"target-features\"=\"+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp\" }\n"
              "attributes #1 = { \"frame-pointer\"=\"all\" \"no-trapping-math\"=\"true\" \"stack-protector-buffer-size\"=\"8\" \"target-cpu\"=\"arm1176jzf-s\" \"target-features\"=\"+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp\" }";
    }
}

namespace IR{
    StoreInstr::StoreInstr(IRValue *value, IRValue *address) : value(value), address(address){
        if(auto var = dynamic_cast<Var *>(value)) var->add_user(this);
        if(auto var = dynamic_cast<Var *>(address)) var->add_user(this);
    }

    void StoreInstr::reUser(){
        if(auto var = dynamic_cast<Var *>(value)) var->add_user(this);
        if(auto var = dynamic_cast<Var *>(address)) var->add_user(this);
    }

    void StoreInstr::replaceV1WithV2(IRValue *v1, IRValue *v2){
        value == v1 ? value = v2 : address = v2;
        if(auto var = dynamic_cast<Var *>(v1)) var->delete_user(this);
        if(auto var = dynamic_cast<Var *>(v2)) var->add_user(this);
    }

    bool StoreInstr::useVar(Var *var) const {
        if(value == var) return true;
        if(address == var) return true;
        return false;
    }

    void StoreInstr::print(ostream &os) const {
        os << "store ";
        if(value->isVar()){
            Var *val = dynamic_cast<Var *>(value);
            os << *val << ", ";
        } else{
            Constant *val = dynamic_cast<Constant *>(value);
            os << *val << ", ";
        }
        Var *addr = dynamic_cast<Var *>(address);
        os << *addr << ", align 4";
    }

    void Jump::print(ostream &os) const {
        os << "br label " << target->name;
    }

    Branch::Branch(IRValue *cond, BB *target1, BB *target0) : cond(cond), target1(target1), target0(target0){
        if(auto var = dynamic_cast<Var *>(cond)) var->add_user(this);
    }

    void Branch::reUser(){
        if(auto var = dynamic_cast<Var *>(cond)) var->add_user(this);
    }

    void Branch::replaceV1WithV2(IRValue *v1, IRValue *v2){
        cond = v2;
        if(auto var = dynamic_cast<Var *>(v1)) var->delete_user(this);
        if(auto var = dynamic_cast<Var *>(v2)) var->add_user(this);
    }

    void Branch::print(ostream &os) const {
        os << "br " << *cond << ", label " << target1->name << ", label " << target0->name;
    }

    Return::Return(IRValue *value) : value(value){
        if(auto var = dynamic_cast<Var *>(value)) var->add_user(this);
    }

    void Return::reUser(){
        if(auto var = dynamic_cast<Var *>(value)) var->add_user(this);
    }

    void Return::replaceV1WithV2(IRValue *v1, IRValue *v2){
        value = v2;
        if(auto var = dynamic_cast<Var *>(v1)) var->delete_user(this);
        if(auto var = dynamic_cast<Var *>(v2)) var->add_user(this);
    }

    void Return::print(ostream &os) const {
        if(value)
            os << "ret " << *value;
        else
            os << "ret void";
    }

    VarWriteInstr::VarWriteInstr(IRValue *left_value) : left_value(left_value){
        if(auto var = dynamic_cast<Var *>(left_value))
            var->set_def(this);
    }

    void recursively_print(ostream &os, Var *var, Type type, int &index){
        if(type.isArray()){
            os << "[";
            int dim = type.array_dims[0];
            type.array_dims.erase(type.array_dims.begin());
            for(int i = 0; i < dim; i++){
                if(i){
                    os << ", ";
                }
                Type t = type;
                os << t.getType(1) << " ";
                recursively_print(os, var, t, index);
            }
            os << "]";
        } else{
            os << var->init_value[index++]->getValue();
        }
    }

    bool GloablDecl::same(Instr *instr) const{
        return false;
    }

    void GloablDecl::print(ostream &os) const {
        Var *var = dynamic_cast<Var *>(left_value);
        os << var->getValue() << " = dso_local " << (var->isConst() ? "constant " : "global ");
        os << var->getType(1) << " ";
        if(var->isArray()){//数组
            if(var->hasInit()){
                Type type = var->type;
                int index = 0;
                recursively_print(os, var, type, index);
            }else{
                os << "zeroinitializer";
            }
        } else{
            if(var->hasInit()) os << var->init_value[0]->getValue();
            else os << (var->isI32() ? "0" : "0.000000e+00");
        }
        os << ", align 4";
    }

    bool Alloca::same(Instr *instr) const{
        return false;
    }

    void Alloca::print(ostream &os) const {
        Var *var = dynamic_cast<Var *>(left_value);
        os << var->name << " = alloca " << var->getType(1) << ", align 4";
    }

    Load::Load(IRValue *left_value, IRValue *right_value) : VarWriteInstr(left_value), right_value(right_value){
        if(left_value)
            if(auto var = dynamic_cast<Var *>(right_value)) var->add_user(this);
    }

    void Load::reUser(){
        if(auto var = dynamic_cast<Var *>(right_value)) var->add_user(this);
    }

    void Load::replaceV1WithV2(IRValue *v1, IRValue *v2){
        right_value = v2;
        if(auto var = dynamic_cast<Var *>(v1)) var->delete_user(this);
        if(auto var = dynamic_cast<Var *>(v2)) var->add_user(this);
    }

    bool Load::same(Instr *instr) const{
        //需要保证该变量在两次load之间没有对该变量的修改操作（store，call的参数中有该变量的地址）
//        if(auto load = dynamic_cast<Load *>(instr)){
//            if(right_value == load->right_value)
//                return true;
//        }
        return false;
    }

    bool Load::same_lvn(Instr *instr) const{
        //需要保证该变量在两次load之间没有对该变量的修改操作（store，call的参数中有该变量的地址）
        if(auto load = dynamic_cast<Load *>(instr)){
            if(right_value == load->right_value)
                return true;
        }
        return false;
    }

    void Load::print(ostream &os) const {
        os << left_value->getValue() << " = load " << left_value->getType() << ", "
        << right_value->getType() << " " << right_value->getValue() << ", align 4";
    }

    void UnaryOperator::print(ostream &os) const { os << get_name(); }

    UnaryOperation::UnaryOperation(IRValue *left_value, IRValue *right_value, UnaryOperator op):
    VarWriteInstr(left_value), right_value(right_value), op(op){
        if(auto var = dynamic_cast<Var *>(right_value)) var->add_user(this);
    }

    void UnaryOperation::reUser(){
        if(auto var = dynamic_cast<Var *>(right_value)) var->add_user(this);
    }

    IRValue * UnaryOperation::constantFold(){
        if(right_value->isConstant()){
            switch (op.type) {
                case UnaryOperator::ZEXT:
                    return ConstPool.getIntConstant(dynamic_cast<BoolConstant *>(right_value)->value);
                case UnaryOperator::FTOI:
                    return ConstPool.getIntConstant(dynamic_cast<FloatConstant *>(right_value)->value);
                case UnaryOperator::ITOF:
                    return ConstPool.getFloatConstant(dynamic_cast<IntConstant *>(right_value)->value);
                case UnaryOperator::FNEG:
                    return ConstPool.getFloatConstant(-dynamic_cast<FloatConstant *>(right_value)->value);
            }
        }
        return nullptr;
    }

    void UnaryOperation::replaceV1WithV2(IRValue *v1, IRValue *v2){
        right_value = v2;
        if(auto var = dynamic_cast<Var *>(v1)) var->delete_user(this);
        if(auto var = dynamic_cast<Var *>(v2)) var->add_user(this);
    }

    bool UnaryOperation::same(Instr *instr) const{
        if(auto unaryOperation = dynamic_cast<UnaryOperation *>(instr))
            if(op.type == unaryOperation->op.type && right_value == unaryOperation->right_value)
                return true;
        return false;
    }

    void UnaryOperation::print(ostream &os) const {
        os << left_value->getValue() << " = " << op << " " << *right_value;
        if(op.type != UnaryOperator::FNEG) os << " to " << left_value->getType();
    }

    void BinaryOperator::print(ostream &os) const {os << get_name(); }

    BinaryOperation::BinaryOperation(IRValue *left_value, IRValue *lhs,  IRValue *rhs, BinaryOperator op):
    VarWriteInstr(left_value), lhs(lhs), rhs(rhs), op(op){
        if(auto var = dynamic_cast<Var *>(lhs)) var->add_user(this);
        if(auto var = dynamic_cast<Var *>(rhs)) var->add_user(this);
    }

    void BinaryOperation::reUser(){
        if(auto var = dynamic_cast<Var *>(lhs)) var->add_user(this);
        if(auto var = dynamic_cast<Var *>(rhs)) var->add_user(this);
    }

    IRValue *BinaryOperation::constantFold(){
        if(lhs->isConstant() && rhs->isConstant()){//两个都是常数，直接返回常数值
            Constant *lhs_const = dynamic_cast<Constant *>(lhs), *rhs_const = dynamic_cast<Constant *>(rhs);
            switch (op.type) {
                case BinaryOperator::ADD: case BinaryOperator::FADD:
                    return add(lhs_const, rhs_const);
                case BinaryOperator::SUB: case BinaryOperator::FSUB:
                    return sub(lhs_const, rhs_const);
                case BinaryOperator::MUL: case BinaryOperator::FMUL:
                    return mul(lhs_const, rhs_const);
                case BinaryOperator::DIV: case BinaryOperator::FDIV:
                    return div(lhs_const, rhs_const);
                case BinaryOperator::MOD:
                    return mod(lhs_const, rhs_const);
                case BinaryOperator::EQ: case BinaryOperator::UEQ:
                    return eq(lhs_const, rhs_const);
                case BinaryOperator::NE: case BinaryOperator::UNE:
                    return ne(lhs_const, rhs_const);
                case BinaryOperator::GT: case BinaryOperator::UGT:
                    return gt(lhs_const, rhs_const);
                case BinaryOperator::GE: case BinaryOperator::UGE:
                    return ge(lhs_const, rhs_const);
                case BinaryOperator::LT: case BinaryOperator::ULT:
                    return lt(lhs_const, rhs_const);
                case BinaryOperator::LE: case BinaryOperator::ULE:
                    return le(lhs_const, rhs_const);
                case BinaryOperator::XOR:
                    return lhs_const != rhs_const ? ConstPool.getTrue() : ConstPool.getFalse();
            }
        }
        if(lhs->isConstant() || rhs->isConstant()){//其中一个是常数，可能是不变运算
            if(auto lhs_const = dynamic_cast<Constant *>(lhs)){//左侧是常数
                if(lhs_const->is0())//  0+
                    if(op.type == BinaryOperator::ADD || op.type == BinaryOperator::FADD)
                        return rhs;
                if(lhs_const->is1())//  1*
                    if(op.type == BinaryOperator::MUL || op.type == BinaryOperator::FMUL)
                        return rhs;
                if(op.type == BinaryOperator::XOR)//  异或假
                    if(!lhs_const->isTrue())
                        return rhs;
            } else{
                auto rhs_const = dynamic_cast<Constant *>(rhs);//右侧是常数
                if(rhs_const->is0())//  +-0
                    if(op.type == BinaryOperator::ADD || op.type == BinaryOperator::FADD
                    || op.type == BinaryOperator::SUB || op.type == BinaryOperator::FSUB)
                        return lhs;
                if(rhs_const->is1())//  */1
                    if(op.type == BinaryOperator::MUL || op.type == BinaryOperator::FMUL
                    || op.type == BinaryOperator::DIV || op.type == BinaryOperator::FDIV)
                        return lhs;
                if(op.type == BinaryOperator::XOR)//  异或假
                    if(!rhs_const->isTrue())
                        return lhs;
                if(op.type == BinaryOperator::MOD)
                    if(rhs_const->is1())
                        return ConstPool.getIntConstant(0);
            }
        }
        return nullptr;
    }

    void BinaryOperation::constantPropagation() {
        if(lhs->isVar() && rhs->isConstant()){
            Var *var = dynamic_cast<Var *>(lhs);
            Constant *constant = dynamic_cast<Constant *>(rhs);

            if(auto var_def = dynamic_cast<BinaryOperation *>(var->def)){
                if(var_def->lhs->isVar() && var_def->rhs->isConstant()){
                    Var *var_def_var = dynamic_cast<Var *>(var_def->lhs);
                    Constant *var_def_constant = dynamic_cast<Constant *>(var_def->rhs);
                    
                    bool canProp = false;
                    switch (op.type) {
                        case BinaryOperator::ADD:
                            if(var_def->op.type == BinaryOperator::ADD){
                                canProp = true;
                                rhs = add(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::SUB){
                                canProp = true;
                                rhs = sub(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::SUB:
                            if(var_def->op.type == BinaryOperator::ADD){
                                canProp = true;
                                rhs = sub(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::SUB){
                                canProp = true;
                                rhs = add(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::MUL:
                            if(var_def->op.type == BinaryOperator::MUL){
                                canProp = true;
                                rhs = mul(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::DIV){
                                canProp = true;
                                Constant *temp = div(constant, var_def_constant);
                                if(!temp->is0()){
                                    rhs = temp;
                                } else{// a*(5/10) ==> a/(10/5)
                                    var->delete_user(this);
                                    var_def_var->add_user(this);
                                    lhs = var_def_var;
                                    rhs = div(var_def_constant, constant);
                                    op.type = BinaryOperator::DIV;
                                    return;
                                }
                            }
                            break;
                        case BinaryOperator::DIV:
                            if(var_def->op.type == BinaryOperator::MUL){
                                canProp = true;
                                Constant *temp = div(constant, var_def_constant);
                                if(!temp->is0()){
                                    rhs = temp;
                                } else{// a/(5/10) ==> a*(10/5)
                                    var->delete_user(this);
                                    var_def_var->add_user(this);
                                    lhs = var_def_var;
                                    rhs = div(var_def_constant, constant);
                                    op.type = BinaryOperator::MUL;
                                    return;
                                }
                            }
                            if(var_def->op.type == BinaryOperator::DIV){
                                canProp = true;
                                rhs = mul(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::FADD:
                            if(var_def->op.type == BinaryOperator::FADD){
                                canProp = true;
                                rhs = add(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::FSUB){
                                canProp = true;
                                rhs = sub(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::FSUB:
                            if(var_def->op.type == BinaryOperator::FADD){
                                canProp = true;
                                rhs = sub(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::FSUB){
                                canProp = true;
                                rhs = add(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::FMUL:
                            if(var_def->op.type == BinaryOperator::FMUL){
                                canProp = true;
                                rhs = mul(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::FDIV){
                                canProp = true;
                                rhs = div(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::FDIV:
                            if(var_def->op.type == BinaryOperator::FMUL){
                                canProp = true;
                                rhs = div(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::FDIV){
                                canProp = true;
                                rhs = mul(constant, var_def_constant);
                            }
                            break;
                        default:
                            break;
                    }
                    if(canProp){
                        var->delete_user(this);
                        var_def_var->add_user(this);
                        lhs = var_def_var;
                    }
                    return;
                }
                if(var_def->lhs->isConstant() && var_def->rhs->isVar()){
                    Constant *var_def_constant = dynamic_cast<Constant *>(var_def->lhs);
                    Var *var_def_var = dynamic_cast<Var *>(var_def->rhs);

                    bool canProp = false;
                    switch (op.type) {
                        case BinaryOperator::ADD:
                            if(var_def->op.type == BinaryOperator::ADD){
                                canProp = true;
                                lhs = add(var_def_constant, constant);
                                op.type = BinaryOperator::ADD;
                            }
                            if(var_def->op.type == BinaryOperator::SUB){
                                canProp = true;
                                lhs = add(var_def_constant, constant);
                                op.type = BinaryOperator::SUB;
                            }
                            break;
                        case BinaryOperator::SUB:
                            if(var_def->op.type == BinaryOperator::ADD){
                                canProp = true;
                                lhs = sub(var_def_constant, constant);
                                op.type = BinaryOperator::ADD;
                            }
                            if(var_def->op.type == BinaryOperator::SUB){
                                canProp = true;
                                lhs = sub(var_def_constant, constant);
                                op.type = BinaryOperator::SUB;
                            }
                            break;
                        case BinaryOperator::MUL:
                            if(var_def->op.type == BinaryOperator::MUL){
                                canProp = true;
                                lhs = mul(var_def_constant, constant);
                                op.type = BinaryOperator::MUL;
                            }
                            if(var_def->op.type == BinaryOperator::DIV){
                                canProp = true;
                                lhs = mul(var_def_constant, constant);
                                op.type = BinaryOperator::DIV;
                            }
                            break;
                        case BinaryOperator::DIV:
                            if(var_def->op.type == BinaryOperator::MUL){
                                canProp = true;
                                Constant *temp = div(var_def_constant, constant);
                                if(!temp->is0()){
                                    lhs = temp;
                                    op.type = BinaryOperator::MUL;
                                } else{// (5/10)*a ==> a/(10/5)
                                    var->delete_user(this);
                                    var_def_var->add_user(this);
                                    lhs = var_def_var;
                                    rhs = div(constant, var_def_constant);
                                    return;
                                }
                            }
                            if(var_def->op.type == BinaryOperator::DIV){
                                canProp = true;
                                Constant *temp = div(var_def_constant, constant);
                                if(!temp->is0()){
                                    lhs = temp;
                                    op.type = BinaryOperator::DIV;
                                } else{// (5/10)/a 无法进行常量传播
                                    return;
                                }
                            }
                            break;
                        case BinaryOperator::FADD:
                            if(var_def->op.type == BinaryOperator::FADD){
                                canProp = true;
                                lhs = add(var_def_constant, constant);
                                op.type = BinaryOperator::FADD;
                            }
                            if(var_def->op.type == BinaryOperator::FSUB){
                                canProp = true;
                                lhs = add(var_def_constant, constant);
                                op.type = BinaryOperator::FSUB;
                            }
                            break;
                        case BinaryOperator::FSUB:
                            if(var_def->op.type == BinaryOperator::FADD){
                                canProp = true;
                                lhs = sub(var_def_constant, constant);
                                op.type = BinaryOperator::FADD;
                            }
                            if(var_def->op.type == BinaryOperator::FSUB){
                                canProp = true;
                                lhs = sub(var_def_constant, constant);
                                op.type = BinaryOperator::FSUB;
                            }
                            break;
                        case BinaryOperator::FMUL:
                            if(var_def->op.type == BinaryOperator::FMUL){
                                canProp = true;
                                lhs = mul(var_def_constant, constant);
                                op.type = BinaryOperator::FMUL;
                            }
                            if(var_def->op.type == BinaryOperator::FDIV){
                                canProp = true;
                                lhs = mul(var_def_constant, constant);
                                op.type = BinaryOperator::FDIV;
                            }
                            break;
                        case BinaryOperator::FDIV:
                            if(var_def->op.type == BinaryOperator::FMUL){
                                canProp = true;
                                lhs = div(var_def_constant, constant);
                                op.type = BinaryOperator::FMUL;
                            }
                            if(var_def->op.type == BinaryOperator::FDIV){
                                canProp = true;
                                lhs = div(var_def_constant, constant);
                                op.type = BinaryOperator::FDIV;
                            }
                            break;
                        default:
                            break;
                    }
                    if(canProp){
                        var->delete_user(this);
                        var_def_var->add_user(this);
                        rhs = var_def_var;
                    }
                    return;
                }
            }
        }
        
        if(lhs->isConstant() && rhs->isVar()){
            Constant *constant = dynamic_cast<Constant *>(lhs);
            Var *var = dynamic_cast<Var *>(rhs);

            if(auto var_def = dynamic_cast<BinaryOperation *>(var->def)){
                if(var_def->lhs->isVar() && var_def->rhs->isConstant()){
                    Var *var_def_var = dynamic_cast<Var *>(var_def->lhs);
                    Constant *var_def_constant = dynamic_cast<Constant *>(var_def->rhs);

                    bool canProp = false;
                    switch (op.type) {
                        case BinaryOperator::ADD:
                            if(var_def->op.type == BinaryOperator::ADD){
                                canProp = true;
                                lhs = add(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::SUB){
                                canProp = true;
                                lhs = sub(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::SUB:
                            if(var_def->op.type == BinaryOperator::ADD){
                                canProp = true;
                                lhs = sub(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::SUB){
                                canProp = true;
                                lhs = add(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::MUL:
                            if(var_def->op.type == BinaryOperator::MUL){
                                canProp = true;
                                lhs = mul(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::DIV){
                                canProp = true;
                                Constant *temp = div(constant, var_def_constant);
                                if(!temp->is0()){
                                    lhs = temp;
                                } else{// (5/10)*a ==> a/(10/5)
                                    var->delete_user(this);
                                    var_def_var->add_user(this);
                                    lhs = var_def_var;
                                    rhs = div(var_def_constant, constant);
                                    op.type = BinaryOperator::DIV;
                                    return;
                                }
                            }
                            break;
                        case BinaryOperator::DIV:
                            if(var_def->op.type == BinaryOperator::MUL){
                                canProp = true;
                                Constant *temp = div(constant, var_def_constant);
                                if(!temp->is0()){
                                    lhs = temp;
                                } else{// 5/10/a
                                    return;
                                }
                            }
                            if(var_def->op.type == BinaryOperator::DIV){
                                canProp = true;
                                lhs = mul(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::FADD:
                            if(var_def->op.type == BinaryOperator::FADD){
                                canProp = true;
                                lhs = add(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::FSUB){
                                canProp = true;
                                lhs = sub(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::FSUB:
                            if(var_def->op.type == BinaryOperator::FADD){
                                canProp = true;
                                lhs = sub(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::FSUB){
                                canProp = true;
                                lhs = add(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::FMUL:
                            if(var_def->op.type == BinaryOperator::FMUL){
                                canProp = true;
                                lhs = mul(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::FDIV){
                                canProp = true;
                                lhs = div(constant, var_def_constant);
                            }
                            break;
                        case BinaryOperator::FDIV:
                            if(var_def->op.type == BinaryOperator::FMUL){
                                canProp = true;
                                lhs = div(constant, var_def_constant);
                            }
                            if(var_def->op.type == BinaryOperator::FDIV){
                                canProp = true;
                                lhs = mul(constant, var_def_constant);
                            }
                            break;
                        default:
                            break;
                    }
                    if(canProp){
                        var->delete_user(this);
                        var_def_var->add_user(this);
                        rhs = var_def_var;
                    }
                    return;
                }
                if(var_def->lhs->isConstant() && var_def->rhs->isVar()){
                    Constant *var_def_constant = dynamic_cast<Constant *>(var_def->lhs);
                    Var *var_def_var = dynamic_cast<Var *>(var_def->rhs);

                    bool canProp = false;
                    switch (op.type) {
                        case BinaryOperator::ADD:
                            if(var_def->op.type == BinaryOperator::ADD){
                                canProp = true;
                                lhs = add(constant, var_def_constant);
                                op.type = BinaryOperator::ADD;
                            }
                            if(var_def->op.type == BinaryOperator::SUB){
                                canProp = true;
                                lhs = add(constant, var_def_constant);
                                op.type = BinaryOperator::SUB;
                            }
                            break;
                        case BinaryOperator::SUB:
                            if(var_def->op.type == BinaryOperator::ADD){
                                canProp = true;
                                lhs = sub(constant, var_def_constant);
                                op.type = BinaryOperator::SUB;
                            }
                            if(var_def->op.type == BinaryOperator::SUB){
                                canProp = true;
                                lhs = sub(constant, var_def_constant);
                                op.type = BinaryOperator::ADD;
                            }
                            break;
                        case BinaryOperator::MUL:
                            if(var_def->op.type == BinaryOperator::MUL){
                                canProp = true;
                                lhs = mul(constant, var_def_constant);
                                op.type = BinaryOperator::MUL;
                            }
                            if(var_def->op.type == BinaryOperator::DIV){
                                canProp = true;
                                lhs = mul(constant, var_def_constant);
                                op.type = BinaryOperator::DIV;
                            }
                            break;
                        case BinaryOperator::DIV:
                            if(var_def->op.type == BinaryOperator::MUL){
                                canProp = true;
                                Constant *temp = div(constant, var_def_constant);
                                if(!temp->is0()){
                                    lhs = temp;
                                    op.type = BinaryOperator::DIV;
                                } else{// 5/10/a
                                    return;
                                }
                            }
                            if(var_def->op.type == BinaryOperator::DIV){
                                canProp = true;
                                Constant *temp = div(constant, var_def_constant);
                                if(!temp->is0()){
                                    lhs = temp;
                                    op.type = BinaryOperator::MUL;
                                } else{// (5/10)*a ==> a/(10/5)
                                    var->delete_user(this);
                                    var_def_var->add_user(this);
                                    lhs = var_def_var;
                                    rhs = div(var_def_constant, constant);
                                    return;
                                }
                            }
                            break;
                        default:
                            break;
                    }
                    if(canProp){
                        var->delete_user(this);
                        var_def_var->add_user(this);
                        rhs = var_def_var;
                    }
                    return;
                }
            }
        }
    }

    void BinaryOperation::replaceV1WithV2(IRValue *v1, IRValue *v2){
        lhs == v1 ? lhs = v2 : rhs = v2;
        if(auto var = dynamic_cast<Var *>(v1)) var->delete_user(this);
        if(auto var = dynamic_cast<Var *>(v2)) var->add_user(this);
    }

    bool BinaryOperation::same(Instr *instr) const{
        if(auto unaryOperation = dynamic_cast<BinaryOperation *>(instr)){
            if(op.type == unaryOperation->op.type){
                if(lhs == unaryOperation->lhs && rhs == unaryOperation->rhs)
                    return true;
            }
            if(lhs == unaryOperation->rhs && rhs == unaryOperation->lhs){
                switch (op.type) {
                    case BinaryOperator::ADD:
                    case BinaryOperator::MUL:
                    case BinaryOperator::FADD:
                    case BinaryOperator::FMUL:
                    case BinaryOperator::EQ:
                    case BinaryOperator::NE:
                    case BinaryOperator::UEQ:
                    case BinaryOperator::UNE:
                    case BinaryOperator::XOR:
                        if(op.type == unaryOperation->op.type)
                            return true;
                        break;
                    case BinaryOperator::GT:
                        if(unaryOperation->op.type == BinaryOperator::LT)
                            return true;
                        break;
                    case BinaryOperator::GE:
                        if(unaryOperation->op.type == BinaryOperator::LE)
                            return true;
                        break;
                    case BinaryOperator::LT:
                        if(unaryOperation->op.type == BinaryOperator::GT)
                            return true;
                        break;
                    case BinaryOperator::LE:
                        if(unaryOperation->op.type == BinaryOperator::GE)
                            return true;
                        break;
                    case BinaryOperator::UGT:
                        if(unaryOperation->op.type == BinaryOperator::ULT)
                            return true;
                        break;
                    case BinaryOperator::UGE:
                        if(unaryOperation->op.type == BinaryOperator::ULE)
                            return true;
                        break;
                    case BinaryOperator::ULT:
                        if(unaryOperation->op.type == BinaryOperator::UGT)
                            return true;
                        break;
                    case BinaryOperator::ULE:
                        if(unaryOperation->op.type == BinaryOperator::UGE)
                            return true;
                        break;
                    default:
                        break;
                }
            }
        }
        return false;
    }

    bool BinaryOperation::useVar(Var *var) const {
        if(lhs == var) return true;
        if(rhs == var) return true;
        return false;
    }

    void BinaryOperation::print(ostream &os) const {
        os << left_value->getValue() << " = " << op << " " << *lhs << ", " << rhs->getValue();
    }

    GetElementPtr::GetElementPtr(IRValue *left_value, IRValue *start_addr, vector<IRValue *> offset):
    VarWriteInstr(left_value), start_addr(start_addr), offset(offset){
        if(auto var = dynamic_cast<Var *>(start_addr)) var->add_user(this);
        for(auto irValue : offset)
            if(auto var = dynamic_cast<Var *>(irValue))
                var->add_user(this);
    }

    void GetElementPtr::reUser(){
        if(auto var = dynamic_cast<Var *>(start_addr)) var->add_user(this);
        for(auto irValue : offset)
            if(auto var = dynamic_cast<Var *>(irValue))
                var->add_user(this);
    }

    void GetElementPtr::replaceV1WithV2(IRValue *v1, IRValue *v2){
        if(start_addr == v1){
            start_addr = v2;
            return;
        }
        for(auto &irValue : offset){
            if(irValue == v1) {
                irValue = v2;
                if(auto var = dynamic_cast<Var *>(v1)) var->delete_user(this);
                if(auto var = dynamic_cast<Var *>(v2)) var->add_user(this);
                return;
            }
        }
    }

    bool GetElementPtr::useVar(Var *var) const {
        if(start_addr == var) return true;
        for(auto off : offset){
            if(off == var)
                return true;
        }
        return false;
    }

    bool GetElementPtr::same(Instr *instr) const{
        if(!dynamic_cast<GetElementPtr *>(instr))
            return false;
        GetElementPtr *getElementPtr = dynamic_cast<GetElementPtr *>(instr);
        if(start_addr != getElementPtr->start_addr)
            return false;
        if(offset.size() != getElementPtr->offset.size())
            return false;
        for(int i = 0; i < offset.size(); i++){
            if(offset[i] != getElementPtr->offset[i])
                return false;
        }

        return true;
    }

    void GetElementPtr::print(ostream &os) const {
        os << left_value->getValue() << " = getelementptr inbounds " << start_addr->getType(1) << ", " << *start_addr;
        for(int i = 0; i < offset.size(); i++){
            os << ", " << *offset[i];
        }
    }

    Call::Call(IRValue *left_value, Func *func, vector<IRValue *> args) : VarWriteInstr(left_value), func(func), args(args){
        for(auto irValue : args)
            if(auto var = dynamic_cast<Var *>(irValue))
                var->add_user(this);
    }

    void Call::reUser(){
        for(auto irValue : args)
            if(auto var = dynamic_cast<Var *>(irValue))
                var->add_user(this);
    }

    void Call::replaceV1WithV2(IRValue *v1, IRValue *v2){
        for(auto &irValue : args){
            if(irValue == v1) {
                irValue = v2;
                if(auto var = dynamic_cast<Var *>(v1)) var->delete_user(this);
                if(auto var = dynamic_cast<Var *>(v2)) var->add_user(this);
                return;
            }
        }
    }

    bool Call::useVar(Var *var) const {
        for(auto arg : args){
            if(arg == var)
                return true;
        }
        return false;
    }

    bool Call::same(Instr *instr) const{
        if(!dynamic_cast<Call *>(instr))
            return false;
        Call *call = dynamic_cast<Call *>(instr);
        if(func != call->func)
            return false;
        for(int i = 0; i < args.size(); i++){
            if(args[i] != call->args[i])
                return false;
        }
        return true;
    }

    void Call::print(ostream &os) const {
        if(left_value){
            os << left_value->getValue() << " = ";
        }
        os << "call " << func->getReturnType() << " " << func->name << "(";
        for(int i = 0; i < args.size(); i++){
            if(i) os << ", ";
            os << *args[i];
        }
        os << ")";
    }

    void Phi::reUser(){
        for(auto incoming : incomings){
            if(auto var = dynamic_cast<Var *>(incoming.second))
                var->add_user(this);
        }
    }

    void Phi::add_incomingValue(BB *bb, IRValue *irValue){
        incomings[bb] = irValue;
        if(auto var = dynamic_cast<Var *>(irValue)) var->add_user(this);
    }

    void Phi::replaceV1WithV2(IRValue *v1, IRValue *v2) {
        for(auto &incoming : incomings){
            if(incoming.second == v1) {
                incoming.second = v2;
                if(auto var = dynamic_cast<Var *>(v1)) var->delete_user(this);
                if(auto var = dynamic_cast<Var *>(v2)) var->add_user(this);
                return;
            }
        }
    }

    void Phi::replaceB1WithBs(BB *b1, unordered_set<BB *> bbs){
        if(incomings.count(b1)){
            for(auto bb : bbs)
                incomings[bb] = incomings[b1];//将b1替换为b2
            incomings.erase(b1);
        }
    }

    bool Phi::same(Instr *instr) const{
        if(auto phi = dynamic_cast<Phi *>(instr)){
            if(incomings.size() != phi->incomings.size())
                return false;
            for(auto incoming : incomings){
                if(!phi->incomings.count(incoming.first))
                    return false;
                if(phi->incomings[incoming.first] != incoming.second)
                    return false;
            }
        }
        return false;
    }

    bool Phi::useVar(Var *var) const {
        for(auto incoming : incomings){
            if(incoming.second == var)
                return true;
        }
        return false;
    }

    void Phi::print(ostream &os) const {
        os << left_value->getValue() << " = phi " << left_value->getType() << " ";
        unordered_map<BB *, IRValue *>::const_iterator it = incomings.begin();
        os << "[ " << it->second->getValue() << ", " << it->first->name << " ]";
        ++it;
        for(; it != incomings.end(); ++it){
            os << ", [ " << it->second->getValue() << ", " << it->first->name << " ]";
        }
    }
}
