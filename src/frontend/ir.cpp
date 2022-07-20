#include "frontend/ir.h"

#define reName(T, obj)                      \
if(auto obj_T = dynamic_cast<T *>(obj)){    \
    obj_T->name = mapping[obj_T->name];     \
}

#define const_binary_operation(op)                                          \
if(lhs->isI32()){                                                           \
    if(rhs->isI32()){                                                       \
        int lhs_int = dynamic_cast<IntConstant *>(lhs)->value,              \
            rhs_int = dynamic_cast<IntConstant *>(rhs)->value;              \
        return new IntConstant(lhs_int op rhs_int);                         \
    }                                                                       \
    if(rhs->isFloat()){                                                     \
        int lhs_int = dynamic_cast<IntConstant *>(lhs)->value;              \
        float rhs_float = dynamic_cast<FloatConstant *>(rhs)->value;        \
        return new FloatConstant(lhs_int op rhs_float);                     \
    }                                                                       \
    return nullptr;                                                         \
}                                                                           \
if(lhs->isFloat()){                                                         \
    if(rhs->isI32()){                                                       \
        float lhs_float = dynamic_cast<FloatConstant *>(lhs)->value;        \
        int rhs_int = dynamic_cast<IntConstant *>(rhs)->value;              \
        return new FloatConstant(lhs_float op rhs_int);                     \
    }                                                                       \
    if(rhs->isFloat()){                                                     \
        float lhs_float = dynamic_cast<FloatConstant *>(lhs)->value,        \
            rhs_float = dynamic_cast<FloatConstant *>(rhs)->value;          \
        return new FloatConstant(lhs_float op rhs_float);                   \
    }                                                                       \
    return nullptr;                                                         \
}                                                                           \
return nullptr;                                                             \

#define rhs_relation(op)                                                    \
if(rhs->isI32()){                                                           \
    int rhs_value = dynamic_cast<IntConstant *>(rhs)->value;                \
    return lhs_value op rhs_value ? True : False;                           \
}                                                                           \
if(rhs->isFloat()){                                                         \
    float rhs_value = dynamic_cast<FloatConstant *>(rhs)->value;            \
    return lhs_value op rhs_value ? True : False;                           \
}                                                                           \
if(rhs->isI1()){                                                          \
    int rhs_value = dynamic_cast<BoolConstant *>(rhs)->value;               \
    return lhs_value op rhs_value ? True : False;                           \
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
if(lhs->isI1()){                                                          \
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
        return new IntConstant(lhs_int->value % rhs_int->value);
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

    Constant *IntConstant::operator-() {
        value = -value;
        return this;
    }

    Constant *IntConstant::operator!() {
        return value ? False : True;
    }

    bool IntConstant::isTrue() {
        return value;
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

    Constant *FloatConstant::operator-() {
        value = -value;
        return this;
    }

    Constant *FloatConstant::operator!() {
        return value ? False : True;
    }

    bool FloatConstant::isTrue() {
        return value;
    }

    void FloatConstant::print(ostream &os) const {
        os << getBasicType() << " " << getValue();
    }

    Constant *BoolConstant::operator-() {
        return value ? new IntConstant(-1) : new IntConstant(0);
    }

    Constant *BoolConstant::operator!() {
        return value ? False : True;
    }

    bool BoolConstant::isTrue() {
        return value;
    }

    void BoolConstant::print(ostream &os) const {
        os << getBasicType() << " " << (value ? "true" : "false");
    }

    int Var::count_elements() const{
        int ret = 1;
        for (int i : type.array_dims) ret *= i;
        return ret;
    }

    void Var::print(ostream &os) const {
        if(isConst() && !isPtr()){
            os << getType() << " " << *init_value[0];
        } else{
            os << getType() << " " << name;
        }
    }

    void BB::print(ostream &os) const {
        os << name.substr(1) << ":";
        if(!preds.empty()){
            os << "                                               ; preds = ";
            for(int i = 0; i < preds.size(); i++){
                if(i) os << ", ";
                os << preds[i]->name;
            }
        }
        os << "\n";
        for (auto &x : instrs) {
            os << "\t" << *x << "\n";
        }
    }

    void LibFunc::print(ostream &os) const {
        os << getReturnType() << " " << name << "(";
        for(int i = 0; i < args_type.size(); i++){
            if(i) os << ", ";
            os << args_type[i].getType();
        }
        os << ")";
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
        for (auto &f : funcs) os << *f.second << "\n";
        os << "attributes #0 = { noinline nounwind optnone \"frame-pointer\"=\"all\" \"min-legal-vector-width\"=\"0\" \"no-trapping-math\"=\"true\" \"stack-protector-buffer-size\"=\"8\" \"target-cpu\"=\"arm1176jzf-s\" \"target-features\"=\"+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp\" }\n"
//              "attributes #1 = { argmemonly nofree nounwind willreturn writeonly }\n"
              "attributes #1 = { \"frame-pointer\"=\"all\" \"no-trapping-math\"=\"true\" \"stack-protector-buffer-size\"=\"8\" \"target-cpu\"=\"arm1176jzf-s\" \"target-features\"=\"+armv6kz,+dsp,+fp64,+strict-align,+vfp2,+vfp2sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp\" }";
    }
}

namespace IR{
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

    void Branch::print(ostream &os) const {
        os << "br " << *cond << ", label " << target1->name << ", label " << target0->name;
    }

    void Return::print(ostream &os) const {
        if(value){
            Var *var = dynamic_cast<Var *>(value);
            os << "ret " << var->getType() << " " << var->name;
            return;
        }
        os << "ret void";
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

    void FuncDeclInstr::print(ostream &os) const {
        os << "declare dso_local " << *func << " #1";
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

    void Alloca::print(ostream &os) const {
        Var *var = dynamic_cast<Var *>(left_value);
        os << var->name << " = alloca " << var->getType(1) << ", align 4";
    }

    void Load::print(ostream &os) const {
        os << left_value->getValue() << " = load " << left_value->getType() << ", "
        << right_value->getType() << " " << right_value->getValue() << ", align 4";
    }

    void UnaryOperator::print(ostream &os) const { os << get_name(); }

    void UnaryOperation::print(ostream &os) const {
        os << left_value->getValue() << " = " << op << " " << *right_value;
        if(op.type != UnaryOperator::FNEG) os << " to " << left_value->getType();
    }

    void BinaryOperator::print(ostream &os) const {os << get_name(); }

    void BinaryOperation::print(ostream &os) const {
        os << left_value->getValue() << " = " << op << " " << *lhs << ", " << rhs->getValue();
    }

    void GetElementPtr::print(ostream &os) const {
        os << left_value->getValue() << " = getelementptr inbounds " << start_addr->getType(1) << ", " << *start_addr;
        for(int i = 0; i < offset.size(); i++){
            os << ", " << *offset[i];
        }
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

    void Phi::print(ostream &os) const {
        os << left_value->getValue() << " = phi " << left_value->getType() << " ";
        for(int i = 0; i < uses.size(); i++){
            if(i) os << ", ";
            os << "[ " << uses[i].first->getValue() << ", " << uses[i].second->name << " ]";
        }
    }
}
