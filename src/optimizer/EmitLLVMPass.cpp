#include "EmitLLVMPass.h"

void EmitLLVMPass::run(CompileUnit &ir) {
    if(filename.empty()){
        cout << "=========================================================================\n";
        cout << ir << endl;
        cout << "=========================================================================\n";
    } else{
        ofstream outfile("/Users/ceshi/Desktop/" + filename);
        outfile << ir << std::endl;
        outfile.close();
    }
}