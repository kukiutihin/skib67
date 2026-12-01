#pragma once

#include <cstdint>
#include <iomanip>
#include <span>
#include <sstream>
#include <string>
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

// <..., b, a -> ..., (a op b)>
// a, b: Float
struct BinopFAdd {};
struct BinopFSub {};
struct BinopFMul {};
struct BinopFEq {};
struct BinopFNe {};
struct BinopFDiv {};
struct BinopFlt {};
struct BinopFle {};
struct BinopFgt {};
struct BinopFge {};

// <..., x_int -> ..., x_float>
struct I2F {};

// <..., x_uint -> ..., x_float>
struct Ui2F {};

// <..., x -> ..., x>
struct Not {};
struct BitNot {};

// x: Int, Uint
struct Neg {};

// x: Float
struct FNeg {};

// <... -> ..., x>
// 1 imm (index)
struct LdGlo {
  std::uint64_t index;
};

struct LdLoc {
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

// <... -> ...>
// 1 imm (label)
struct Jmp {
  std::string label;
};

// <..., value -> ...>
// 1 imm (label)
struct CjmpZ {
  std::string label;
};

struct CjmpNz {
  std::string label;
};

struct Label {
  std::string name;
};

// <..., arg_1, ..., arg_n -> ..., result>
// 2 imm (offset, argsCount)
// if offset < 0 then called external function
struct Call {
  std::string label;
};

struct Begin {
  std::uint64_t localsCount;
};

// <... -> ...>
struct Ret {};

// <..., returnValue -> ...>
struct RetV {};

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

// <..., arrayRef, index, value -> arrayRef, ...>
struct Sta {};

// <..., size -> ..., arrayRef>
struct Array {};

// <..., lin -> ..., rgb>
struct Linear2Rgb {};

// <..., rgb -> ..., lin>
struct Rgb2Linear {};

// set the Dummy is same as delete insn in code
struct Dummy {};

using Instruction =
    std::variant<BinopAdd, BinopSub, BinopMul, BinopShl, BinopBand, BinopBxor,
                 BinopBor, BinopEq, BinopNe, BinopSshr, BinopSdiv, BinopSmod,
                 BinopSlt, BinopSle, BinopSgt, BinopSge, BinopUshr, BinopUdiv,
                 BinopUmod, BinopUlt, BinopUle, BinopUgt, BinopUge, BinopFAdd,
                 BinopFSub, BinopFMul, BinopFEq, BinopFNe, BinopFDiv, BinopFlt,
                 BinopFle, BinopFgt, BinopFge, LdGlo, LdLoc, StGlo, StLoc, Jmp,
                 CjmpZ, CjmpNz, Label, Not, BitNot, Neg, FNeg, Call, Begin, Ret,
                 RetV, Drop, Dup, Swap, Const, Elem, Sta, Array, Linear2Rgb,
                 Rgb2Linear, I2F, Ui2F, Dummy>;
}  // namespace bc

class Printer {
  static constexpr std::size_t kMnemonicWidth = 12;
  static constexpr std::size_t kMaxAlignedOperand = 16;

  std::stringstream ss_;

  void emit(std::string_view name) { ss_ << "  " << name << '\n'; }

  template <typename T>
  void emit(std::string_view name, T imm) {
    ss_ << "  " << std::left << std::setw(kMnemonicWidth) << name << imm
        << '\n';
  }

  template <typename T1, typename T2>
  void emit(std::string_view name, T1 imm1, T2 imm2) {
    ss_ << "  " << std::left << std::setw(kMnemonicWidth) << name << imm1
        << ", " << imm2 << '\n';
  }

  void emitJump(std::string_view name, std::string_view target) {
    if (target.size() > kMaxAlignedOperand)
      ss_ << "  " << name << ' ' << target << '\n';
    else
      ss_ << "  " << std::left << std::setw(kMnemonicWidth) << name << target
          << '\n';
  }

 public:
  std::string print(std::span<const bc::Instruction> code) {
    ss_.str("");
    ss_.clear();
    for (const auto& instr : code) std::visit(*this, instr);
    return ss_.str();
  }

  void operator()(const bc::BinopAdd&) { emit("ADD"); }
  void operator()(const bc::BinopSub&) { emit("SUB"); }
  void operator()(const bc::BinopMul&) { emit("MUL"); }
  void operator()(const bc::BinopShl&) { emit("SHL"); }
  void operator()(const bc::BinopBand&) { emit("BAND"); }
  void operator()(const bc::BinopBxor&) { emit("BXOR"); }
  void operator()(const bc::BinopBor&) { emit("BOR"); }
  void operator()(const bc::BinopEq&) { emit("EQ"); }
  void operator()(const bc::BinopNe&) { emit("NE"); }

  void operator()(const bc::BinopSshr&) { emit("SSHR"); }
  void operator()(const bc::BinopSdiv&) { emit("SDIV"); }
  void operator()(const bc::BinopSmod&) { emit("SMOD"); }
  void operator()(const bc::BinopSlt&) { emit("SLT"); }
  void operator()(const bc::BinopSle&) { emit("SLE"); }
  void operator()(const bc::BinopSgt&) { emit("SGT"); }
  void operator()(const bc::BinopSge&) { emit("SGE"); }

  void operator()(const bc::BinopUshr&) { emit("USHR"); }
  void operator()(const bc::BinopUdiv&) { emit("UDIV"); }
  void operator()(const bc::BinopUmod&) { emit("UMOD"); }
  void operator()(const bc::BinopUlt&) { emit("ULT"); }
  void operator()(const bc::BinopUle&) { emit("ULE"); }
  void operator()(const bc::BinopUgt&) { emit("UGT"); }
  void operator()(const bc::BinopUge&) { emit("UGE"); }
  void operator()(const bc::BinopFAdd&) { emit("FADD"); }
  void operator()(const bc::BinopFSub&) { emit("FSUB"); }
  void operator()(const bc::BinopFMul&) { emit("FMUL"); }
  void operator()(const bc::BinopFEq&) { emit("FEQ"); }
  void operator()(const bc::BinopFNe&) { emit("FNE"); }
  void operator()(const bc::BinopFDiv&) { emit("FDIV"); }
  void operator()(const bc::BinopFlt&) { emit("FLT"); }
  void operator()(const bc::BinopFle&) { emit("FLE"); }
  void operator()(const bc::BinopFgt&) { emit("FGT"); }
  void operator()(const bc::BinopFge&) { emit("FGE"); }
  void operator()(const bc::I2F&) { emit("I2F"); }
  void operator()(const bc::Ui2F&) { emit("UI2F"); }

  void operator()(const bc::Not&) { emit("NOT"); }
  void operator()(const bc::BitNot&) { emit("BITNOT"); }
  void operator()(const bc::Neg&) { emit("NEG"); }
  void operator()(const bc::FNeg&) { emit("FNEG"); }

  void operator()(const bc::LdGlo& i) { emit("LDGLO", i.index); }
  void operator()(const bc::LdLoc& i) { emit("LDLOC", i.index); }
  void operator()(const bc::StGlo& i) { emit("STGLO", i.index); }
  void operator()(const bc::StLoc& i) { emit("STLOC", i.index); }

  void operator()(const bc::Jmp& i) { emitJump("JMP", i.label); }
  void operator()(const bc::CjmpZ& i) { emitJump("CJMPZ", i.label); }
  void operator()(const bc::CjmpNz& i) { emitJump("CJMPNZ", i.label); }
  void operator()(const bc::Label& i) { ss_ << i.name << ":\n"; }

  void operator()(const bc::Call& i) { emit("CALL", i.label); }
  void operator()(const bc::Begin& i) { emit("BEGIN", i.localsCount); }
  void operator()(const bc::Ret&) { emit("RET"); }
  void operator()(const bc::RetV&) { emit("RETV"); }
  void operator()(const bc::Drop&) { emit("DROP"); }
  void operator()(const bc::Dup&) { emit("DUP"); }
  void operator()(const bc::Swap&) { emit("SWAP"); }
  void operator()(const bc::Const& i) { emit("CONST", i.value); }
  void operator()(const bc::Elem&) { emit("ELEM"); }
  void operator()(const bc::Sta&) { emit("STA"); }
  void operator()(const bc::Array&) { emit("ARRAY"); }
  void operator()(const bc::Linear2Rgb&) { emit("LINEAR2RGB"); }
  void operator()(const bc::Rgb2Linear&) { emit("RGB2LINEAR"); }
  void operator()(const bc::Dummy&) {}
};
