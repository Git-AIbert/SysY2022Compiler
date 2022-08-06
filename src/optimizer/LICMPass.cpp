#include "LICMPass.h"

bool LICMPass::isInvariantValue(IRValue *irValue, Loop *loop){
<<<<<<< HEAD
    if(auto var = dynamic_cast<Var *>(irValue)){
        if(var->type.star > 0){//内存变量，需要看循环内是否有对内存的写入
//            for(auto alia : var->alias){//检查所有变量的别名
//                for(auto user : alia->users){//对别名的使用者
//                    if(loop->blocks.count(user->parent)){//如果使用者在循环内
//                        if(auto store = dynamic_cast<StoreInstr *>(user)){//循环内有对别名的store
//                            return false;
//                        }
//                        if(auto call = dynamic_cast<Call *>(user)){//循环内是否调用了对该变量进行写入的函数
//                            if(auto normalFunc = dynamic_cast<NormalFunc *>(call->func)){//普通函数
//                                if(alia->name[0] == '@'){//全局变量
//                                    if(normalFunc->writedGlobalVars.count(alia)){
//                                        return false;
//                                    }
//                                } else{//局部变量
//                                    for(int i = 0; i < call->args.size(); i++){
//                                        if(call->args[i] == alia){//找到对应参数
//                                            if(normalFunc->writed_args[i]){//对该参数进行了写操作
//                                                return false;
//                                            }
//                                        }
//                                    }
//                                }
//                            } else{//库函数
//                                auto libFunc = dynamic_cast<LibFunc *>(call->func);
//                                if(libFunc->name == "@getarray" && libFunc->name == "@getfarray"){
//                                    return false;
//                                }
//                            }
//                        }
//                    }
//                }
//            }
            for(auto store : loop->storeInstrs){
                Var *addr = dynamic_cast<Var *>(store->address);
                if(addr->original == var->original){//对该变量的别名进行了写操作
                    return false;
                }
            }
            for(auto call : loop->calls){
                if(auto libFunc = dynamic_cast<LibFunc *>(call->func)){
                    if(libFunc->name == "@getarray" && libFunc->name == "@getfarray"){//两个对变量进行写操作的库函数
                        Var *arg = dynamic_cast<Var *>(call->args[0]);
                        if(arg->original == var->original)
                            return false;
                    }
                }
                if(auto normalFunc = dynamic_cast<NormalFunc *>(call->func)){
                    if(var->original->name[0] == '@'){//全局变量
                        if(normalFunc->writedGlobalVars.count(var->original)){//该函数对该全局变量进行了写操作
                            return false;
                        }
                    } else{//局部变量
                        for(int i = 0; i < call->args.size(); i++){
                            if(auto arg = dynamic_cast<Var *>(call->args[i])){
                                if(arg->original == var->original){//将局部变量的别名作为实参传递给了函数
                                    if(normalFunc->writed_args[i])//对该局部变量进行了写入操作
                                        return false;
                                }
                            }
                        }
                    }
                }
            }
        }
        if(var->def){//检查var的定义是否在循环内
            if(loop->blocks.count(var->def->parent))
                return false;
            return true;
        }
        return true;//函数形参
    }
    return true;//常数
}

bool LICMPass::isInvariant(Instr *instr, Loop *loop){
    //load指令需要确定在循环内没有对该变量进行写入（store和有写入的函数）
    if(auto load = dynamic_cast<Load *>(instr)){
        if(!isInvariantValue(load->right_value, loop))
            return false;
        return true;
    }
    if(auto unaryOperation = dynamic_cast<UnaryOperation *>(instr)){
        if(!isInvariantValue(unaryOperation->right_value, loop))
            return false;
        return true;
=======
    if(auto var = dynamic_cast<Var *>(irValue))
        if(var->def)
            if(loop->blocks.count(var->def->parent))
                return false;
    return true;
}

bool LICMPass::isInvariant(Instr *instr, Loop *loop){
    if(auto unaryOperation = dynamic_cast<UnaryOperation *>(instr)){
        if(!isInvariantValue(unaryOperation->right_value, loop))
            return false;
>>>>>>> 3fc761bc45c82337c60b9e777a5bb6bccee36025
    }
    if(auto binaryOpration = dynamic_cast<BinaryOperation *>(instr)){
        if(!isInvariantValue(binaryOpration->lhs, loop))
            return false;
        if(!isInvariantValue(binaryOpration->rhs, loop))
            return false;
        return true;
    }
    if(auto getElementPtr = dynamic_cast<GetElementPtr *>(instr)){
        if(!isInvariantValue(getElementPtr->start_addr, loop))
            return false;
        for(auto off : getElementPtr->offset)
            if(!isInvariantValue(off, loop))
                return false;
        return true;
    }
<<<<<<< HEAD
    if(auto call = dynamic_cast<Call *>(instr)){
        //需要保证该函数是纯计算的（不包含输入输出、对全局变量和参数的store）
        if(!call->func->onlyCal())
            return false;
        for(auto para : call->args)
            if(!isInvariantValue(para, loop))
                return false;
        return true;
    }
=======
>>>>>>> 3fc761bc45c82337c60b9e777a5bb6bccee36025

    return false;
}

void LICMPass::LICM(NormalFunc *func){
    NumberReversePostorder(func, reversePostorder);
    CalculateIDom(func, reversePostorder, iDom);
    CalculateDomTree(func, iDom, domTree);
    CalculateDomers(func, domTree, domers);
    LoopInfo loopInfo;
    loopInfo.computeLoopInfo(func, domTree, domers);

    bool changed = true;
    while(changed){
        changed = false;
        //查找循环不变运算
        Instr *invariant = nullptr;
        Loop *loopForInvariant = nullptr;
        for(auto loop : loopInfo.allLoops){
            for(auto bb : loop->blocks){
<<<<<<< HEAD
                if(invariant)
=======
                if(invariant)//放到前面
>>>>>>> 3fc761bc45c82337c60b9e777a5bb6bccee36025
                    break;
                for(auto instr : bb->instrs){
                    if(isInvariant(instr, loop)){
                        invariant = instr;
                        loopForInvariant = loop;
                        break;
                    }
                }
            }
        }
        //检查是否满足条件
        if(invariant){
            bool canMove = true;
            for(auto exitBlock : loopForInvariant->exitBlocks){//条件一：invariant所在的节点是loop所有出口节点的必经节点
                if(!domers[exitBlock].count(invariant->parent)){//如果不变式所在基本块不是一个ExitBlock的必经节点，则不能移动
                    canMove = false;
                    break;
                }
            }
            if(!canMove){//如果不满足条件一，检查是否满足条件二：left_value在离开loop不再是活跃的
                VarWriteInstr *varWriteInstr = dynamic_cast<VarWriteInstr *>(invariant);
                Var *var = dynamic_cast<Var *>(varWriteInstr->left_value);
                canMove = true;
                for(auto user : var->users){
                    if(!loopForInvariant->blocks.count(user->parent)){//如果使用者所在基本块不在循环内
                        canMove = false;
                        break;
                    }
                }
            }

            if(canMove){
                BB *preHeader = loopForInvariant->getPreHeader();
                if(preHeader){
                    changed = true;
                    invariant->eraseFromParent();
                    preHeader->insert(--preHeader->instrs.end(), invariant);
                }
            }
        }
        //按照次序进行外提
    }
}

void LICMPass::run(CompileUnit &ir){
<<<<<<< HEAD
    AliasAnalasis(ir);
    FunctionAnalysis(ir);
    UserAnalysis(ir);
=======
>>>>>>> 3fc761bc45c82337c60b9e777a5bb6bccee36025
    for(auto func : ir.funcs){
        LICM(func);
        numberVar(func);
    }
}