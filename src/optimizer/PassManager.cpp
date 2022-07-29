#include "PassManager.h"

PassManager::PassManager(CompileUnit &ir){
    irPasses.push_back((Pass *)new FrontendPass(ir));

    irPasses.push_back((Pass *)new Mem2RegPass(ir));
    irPasses.push_back((Pass *)new BranchOptimizationPass(ir));
    irPasses.push_back((Pass *)new GVNPass(ir));
    irPasses.push_back((Pass *)new PrintPass(ir));

//    irPasses.push_back((Pass *)new BranchOptimizationPass(ir));
//    irPasses.push_back((Pass *)new GVNPass(ir));
//    irPasses.push_back((Pass *)new PrintPass(ir));
}

void PassManager::runIRPasses(){
    for(auto pass : irPasses){
        pass->run();
    }
}