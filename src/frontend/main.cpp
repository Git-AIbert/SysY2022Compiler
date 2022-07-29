#include <iostream>
#include <fstream>

#include "frontend/ir.h"
#include "frontend/SysYLexer.h"
#include "frontend/SysYParser.h"
#include "frontend/ast_visitor.hpp"
#include "optimizer/PassManager.h"

using namespace antlr4;
using namespace std;
using namespace IR;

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
    SysYParser::CompUnitContext *root = parser.compUnit();
    //生成中间代码
    CompileUnit ir;
    ASTVisitor visitor(ir);
    visitor.visitCompUnit(root);
    //中间代码优化
    PassManager passManager(ir);
    passManager.runIRPasses();

    //输出到文件
    ofstream outfile("/Users/ceshi/Desktop/array.ll");
    outfile << ir << std::endl;
    outfile.close();
    
    return 0;
}
