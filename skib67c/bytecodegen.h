#pragma once

#include "ast.h"
#include "skibytecode.h"

struct Bytecode {
  std::vector<bc::Instruction> instrs;
};

class BytecodeGenerator {
 public:
  Bytecode generate(const Program& program) {}
};
