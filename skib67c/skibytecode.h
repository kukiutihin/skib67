#pragma once

#include <cstdint>
#include <variant>

namespace bc {

// <> - operand stack

// <..., b, a -> ..., (a op b)>
// a, b: Int | Uint
struct BinopAdd {};
struct BinopSub {};
struct BinopMul {};
struct BinopShl {};
struct BinopBand {};
struct BinopBxor {};
struct BinopBor {};
struct BinopEq {};
struct BinopNe {};

// <..., b, a -> ..., (a op b)>
// a, b: Int
struct BinopSshr {};
struct BinopSdiv {};
struct BinopSmod {};
struct BinopSlt {};
struct BinopSle {};
struct BinopSgt {};
struct BinopSge {};

// <..., b, a -> ..., (a op b)>
// a, b: Uint
struct BinopUshr {};
struct BinopUdiv {};
struct BinopUmod {};
struct BinopUlt {};
struct BinopUle {};
struct BinopUgt {};
struct BinopUge {};

// <... -> ..., x>
// 1 imm (index)
struct LdGlo {
  std::uint64_t index;
};

struct LdLoc {
  std::uint64_t index;
};

struct LdArg {
  std::uint64_t index;
};

// <..., x -> ..., x>
// 1 imm (index)
struct StGlo {
  std::uint64_t index;
};

struct StLoc {
  std::uint64_t index;
};

struct StArg {
  std::uint64_t index;
};

// <... -> ...>
// 1 imm (bytecode offset)
struct Jmp {
  std::uint64_t offset;
};

// <..., value -> ...>
// 1 imm (bytecode offset)
struct CjmpZ {
  std::uint64_t offset;
};

struct CjmpNz {
  std::uint64_t offset;
};

// <..., arg_1, ..., arg_n -> ..., result>
// 2 imm (offset, argsCount)
// if offset < 0 then called external function
struct Call {
  std::int64_t offset;
  std::uint64_t argsCount;
};

struct Begin {
  std::uint64_t argsCount;
  std::uint64_t localsCount;
};

// <..., returnValue -> ...>
struct End {};

// <..., x -> ...>
struct Drop {};

// <..., x -> ..., x, x>
struct Dup {};

// <..., x, y -> ..., y, x>
struct Swap {};

// <... -> ..., value>
// 1 imm (value)
struct Const {
  std::uint64_t value;
};

// <..., arrayRef, index -> ..., value>
struct Elem {};

// <..., arrayRef, index, value -> ...>
struct Sta {};

// <... -> ..., arrayRef>
// 1 imm (size)
struct Array {
  std::uint64_t size;
};

using Instruction =
    std::variant<BinopAdd, BinopSub, BinopMul, BinopShl, BinopBand, BinopBxor,
                 BinopBor, BinopEq, BinopNe, BinopSshr, BinopSdiv, BinopSmod,
                 BinopSlt, BinopSle, BinopSgt, BinopSge, BinopUshr, BinopUdiv,
                 BinopUmod, BinopUlt, BinopUle, BinopUgt, BinopUge, LdGlo,
                 LdLoc, LdArg, StGlo, StLoc, StArg, Jmp, CjmpZ, CjmpNz, Call,
                 Begin, End, Drop, Dup, Swap, Const, Elem, Sta, Array>;

}  // namespace bc
