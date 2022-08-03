#include "LICMPass.h"

bool LICMPass::isInvariantValue(IRValue *irValue, Loop *loop){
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
                if(invariant)//放到前面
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
    for(auto func : ir.funcs){
        LICM(func);
        numberVar(func);
    }
}