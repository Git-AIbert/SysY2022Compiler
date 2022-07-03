//#include <iostream>
//
//#include "SysYLexer.h"
//#include "SysYParser.h"
//#include "ast_visitor.hpp"

#include <sys/resource.h>

#include <cstdlib>
#include <iostream>

#include "backend/armv7/backend_passes.hpp"
#include "backend/armv7/program.hpp"
#include "backend/rv32/backend_passes.hpp"
#include "backend/rv32/inst.hpp"
#include "backend/rv32/program.hpp"
#include "common/common.hpp"
#include "common/errors.hpp"
#include "frontend/SysYLexer.h"
#include "frontend/SysYParser.h"
#include "frontend/ast_visitor.hpp"
#include "optimizer/ir.hpp"
#include "optimizer/pass.hpp"

using namespace antlr4;
using namespace std;

int main(int argc, const char * argv[]) {
    ifstream *source = nullptr;

    if (argc == 2){
        source = new ifstream(argv[1]);
    }else if(argc < 2){
        std::cout << "missing input file" << std::endl;
        return 1;
    }else{
        std::cout << "duplicate input file" << std::endl;
        return 2;
    }
    
    if (!source->is_open()){
        cerr << "cannot open input file\n";
        return 3;
    }
    
    //词法分析
    ANTLRInputStream input(*source);
    SysYLexer lexer(&input);
    CommonTokenStream tokens(&lexer);
    
    //语法分析
    SysYParser parser(&tokens);
    // parser.setErrorHandler(make_shared<BailErrorStrategy>());
    SysYParser::CompUnitContext *root = parser.compUnit();

    try{
        IR::CompileUnit ir;
        ASTVisitor visitor(ir);
        visitor.visitCompUnit(root);
        std::cout << ir << std::endl;

    } catch (SyntaxError &e) {
    cout << "error: " << e.what() << '\n';
    return EXIT_FAILURE;
}

    
    return 0;
}
