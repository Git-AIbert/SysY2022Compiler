#include "PassManager.h"

PassManager::PassManager(CompileUnit &ir) : ir(ir){
    irPasses.push_back((Pass *)new FrontendPass());
    irPasses.push_back((Pass *)new GlobalVariableLocalizePass());
    irPasses.push_back((Pass *)new Mem2RegPass());
    irPasses.push_back((Pass *)new GVNPass());
    irPasses.push_back((Pass *)new DcePass());
    irPasses.push_back((Pass *)new LICMPass());
    irPasses.push_back((Pass *)new BranchOptimizationPass());
    irPasses.push_back((Pass *)new DcePass());
    irPasses.push_back((Pass *)new EmitLLVMPass());
//    irPasses.push_back((Pass *)new EmitLLVMPass("/Users/ceshi/Desktop/" + "array.ll"));
//    irPasses.push_back((Pass *)new EmitLLVMPass("/Users/ceshi/Desktop/" + "test.ll"));
}

void PassManager::runIRPasses(){
    for(int i = 0; i < irPasses.size(); i++){
        irPasses[i]->run(ir);
    }
}