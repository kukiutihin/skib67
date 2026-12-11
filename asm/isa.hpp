#pragma once

#include <bit>
#include <cstddef>
#include <cstdint>
#include <iomanip>
#include <ios>
#include <span>
#include <sstream>
#include <string>
#include <string_view>
#include <variant>

namespace isa {

using std::int64_t;
using std::size_t;
using std::string;
using std::string_view;
using std::uint64_t;

struct Register {
  uint8_t idx;  // r{idx}
};

struct Relative {
  uint64_t addr;  // ({addr})
};

struct MemoryAddr {
  uint64_t addr;  // [{addr}]
};

struct Immediate {
  uint64_t value;  // {value}
  bool isFloat = false;
};

using Value2 = std::variant<Register, Immediate>;
using Value3 = std::variant<Register, Relative, MemoryAddr>;
using Value4 = std::variant<Register, Relative, MemoryAddr, Immediate>;

struct Add {
  Register dst;
  Value2 lhs, rhs;
};

struct Mul {
  Register dst;
  Value2 lhs, rhs;
};

struct Sub {
  Register dst;
  Value2 lhs, rhs;
};

struct And {
  Register dst;
  Value2 lhs, rhs;
};

struct Xor {
  Register dst;
  Value2 lhs, rhs;
};

struct Or {
  Register dst;
  Value2 lhs, rhs;
};

struct Shl {
  Register dst;
  Value2 lhs, rhs;
};

struct SShr {
  Register dst;
  Value2 lhs, rhs;
};

struct UShr {
  Register dst;
  Value2 lhs, rhs;
};

struct SDiv {
  Register dst;
  Value2 lhs, rhs;
};

struct SMod {
  Register dst;
  Value2 lhs, rhs;
};

struct UDiv {
  Register dst;
  Value2 lhs, rhs;
};

struct UMod {
  Register dst;
  Value2 lhs, rhs;
};

struct FAdd {
  Register dst;
  Value2 lhs, rhs;
};

struct FSub {
  Register dst;
  Value2 lhs, rhs;
};

struct FMul {
  Register dst;
  Value2 lhs, rhs;
};

struct FDiv {
  Register dst;
  Value2 lhs, rhs;
};

struct Eq {
  Register dst;
  Value2 lhs, rhs;
};

struct Ne {
  Register dst;
  Value2 lhs, rhs;
};

struct SLt {
  Register dst;
  Value2 lhs, rhs;
};

struct SLe {
  Register dst;
  Value2 lhs, rhs;
};

struct SGt {
  Register dst;
  Value2 lhs, rhs;
};

struct SGe {
  Register dst;
  Value2 lhs, rhs;
};

struct ULt {
  Register dst;
  Value2 lhs, rhs;
};

struct ULe {
  Register dst;
  Value2 lhs, rhs;
};

struct UGt {
  Register dst;
  Value2 lhs, rhs;
};

struct UGe {
  Register dst;
  Value2 lhs, rhs;
};

struct FLt {
  Register dst;
  Value2 lhs, rhs;
};

struct FLe {
  Register dst;
  Value2 lhs, rhs;
};

struct FGt {
  Register dst;
  Value2 lhs, rhs;
};

struct FGe {
  Register dst;
  Value2 lhs, rhs;
};

struct FEq {
  Register dst;
  Value2 lhs, rhs;
};

struct FNe {
  Register dst;
  Value2 lhs, rhs;
};

struct UiToFp {
  Register reg;
};

struct IToFp {
  Register reg;
};

struct Not {
  Register reg;
};

struct BitNot {
  Register reg;
};

struct Neg {
  Register reg;
};

struct FNeg {
  Register reg;
};

struct Mov {
  Value3 dst;
  Value4 src;
};

struct Label {
  string name;
};

struct Jmp {
  string target;
};

struct CJmpNz {
  Register cond;
  string target;
};

struct CJmpZ {
  Register cond;
  string target;
};

struct Call {
  Relative start;
  string target;
};

struct Ret {};

struct Rgb2Lin {
  Register reg;
};

struct Lin2Rgb {
  Register reg;
};

struct Alloc {
  Register dst;
  Register size;
};

struct Load {
  Register dst;
  Register addr;
};

struct Store {
  Register addr;
  Register value;
};

struct Dummy {};

using Instruction =
    std::variant<Add, Mul, Sub, And, Xor, Or, Shl, SShr, SDiv, SMod, UShr, UDiv,
                 UMod, FAdd, FSub, FMul, FDiv, Eq, Ne, SLt, SLe, SGt, SGe, ULt,
                 ULe, UGt, UGe, FLt, FLe, FGt, FGe, FEq, FNe, BitNot, UiToFp,
                 IToFp, Neg, FNeg, Not, Label, Jmp, CJmpNz, CJmpZ, Call, Ret,
                 Mov, Rgb2Lin, Alloc, Load, Store, Lin2Rgb, Dummy>;

class Printer {
  static constexpr size_t kMnemonicWidth = 10;
  static constexpr size_t kOperandWidth = 8;

  std::stringstream ss;

  static string format(Register r) { return "r" + std::to_string(r.idx); }

  static string format(Relative rel) {
    return "(" + std::to_string(rel.addr) + ")";
  }

  static string format(MemoryAddr m) {
    return "[" + std::to_string(m.addr) + "]";
  }

  static string format(Immediate imm) {
    if (imm.isFloat) {
      std::ostringstream out;
      out << std::bit_cast<double>(imm.value);
      return out.str();
    }
    return std::to_string(imm.value);
  }

  static string format(const Value2& v) {
    return std::visit([](const auto& val) { return format(val); }, v);
  }

  static string format(const Value3& v) {
    return std::visit([](const auto& val) { return format(val); }, v);
  }

  static string format(const Value4& v) {
    return std::visit([](const auto& val) { return format(val); }, v);
  }

  static string reg(size_t idx) { return "r" + std::to_string(idx); }

  void emitOp(string_view name) {
    ss << "  " << std::left << std::setw(kMnemonicWidth) << name;
  }

  template <typename T1>
  void emit1(string_view name, const T1& a1) {
    emitOp(name);
    ss << a1 << '\n';
  }

  template <typename T1, typename T2>
  void emit2(string_view name, const T1& a1, const T2& a2) {
    emitOp(name);
    ss << std::left << std::setw(kOperandWidth) << a1 << a2 << '\n';
  }

  template <typename T1, typename T2, typename T3>
  void emit3(string_view name, const T1& a1, const T2& a2, const T3& a3) {
    emitOp(name);
    ss << std::left << std::setw(kOperandWidth) << a1 << std::left
       << std::setw(kOperandWidth) << a2 << a3 << '\n';
  }

  template <typename Binop>
  void emitBinop(string_view name, const Binop& op) {
    emit3(name, format(op.dst), format(op.lhs), format(op.rhs));
  }

  template <typename Unop>
  void emitUnop(string_view name, const Unop& op) {
    emit1(name, format(op.reg));
  }

 public:
  string print(std::span<const Instruction> code) {
    ss.str("");
    ss.clear();
    for (const auto& instr : code) {
      std::visit(*this, instr);
    }
    return ss.str();
  }

  void operator()(const Add& op) { emitBinop("add", op); }
  void operator()(const Mul& op) { emitBinop("mul", op); }
  void operator()(const Sub& op) { emitBinop("sub", op); }
  void operator()(const And& op) { emitBinop("and", op); }
  void operator()(const Xor& op) { emitBinop("xor", op); }
  void operator()(const Or& op) { emitBinop("or", op); }
  void operator()(const Shl& op) { emitBinop("shl", op); }
  void operator()(const SShr& op) { emitBinop("sshr", op); }
  void operator()(const SDiv& op) { emitBinop("sdiv", op); }
  void operator()(const SMod& op) { emitBinop("smod", op); }
  void operator()(const UShr& op) { emitBinop("ushr", op); }
  void operator()(const UDiv& op) { emitBinop("udiv", op); }
  void operator()(const UMod& op) { emitBinop("umod", op); }
  void operator()(const FAdd& op) { emitBinop("fadd", op); }
  void operator()(const FSub& op) { emitBinop("fsub", op); }
  void operator()(const FMul& op) { emitBinop("fmul", op); }
  void operator()(const FDiv& op) { emitBinop("fdiv", op); }
  void operator()(const Eq& op) { emitBinop("eq", op); }
  void operator()(const Ne& op) { emitBinop("ne", op); }
  void operator()(const SLt& op) { emitBinop("slt", op); }
  void operator()(const SLe& op) { emitBinop("sle", op); }
  void operator()(const SGt& op) { emitBinop("sgt", op); }
  void operator()(const SGe& op) { emitBinop("sge", op); }
  void operator()(const ULt& op) { emitBinop("ult", op); }
  void operator()(const ULe& op) { emitBinop("ule", op); }
  void operator()(const UGt& op) { emitBinop("ugt", op); }
  void operator()(const UGe& op) { emitBinop("uge", op); }
  void operator()(const FLt& op) { emitBinop("flt", op); }
  void operator()(const FLe& op) { emitBinop("fle", op); }
  void operator()(const FGt& op) { emitBinop("fgt", op); }
  void operator()(const FGe& op) { emitBinop("fge", op); }
  void operator()(const FEq& op) { emitBinop("feq", op); }
  void operator()(const FNe& op) { emitBinop("fne", op); }

  void operator()(const BitNot& op) { emitUnop("bnot", op); }
  void operator()(const UiToFp& op) { emitUnop("ui2fp", op); }
  void operator()(const IToFp& op) { emitUnop("i2fp", op); }
  void operator()(const Neg& op) { emitUnop("neg", op); }
  void operator()(const FNeg& op) { emitUnop("fneg", op); }
  void operator()(const Not& op) { emitUnop("not", op); }

  void operator()(const Mov& op) {
    emit2("mov", format(op.dst), format(op.src));
  }

  void operator()(const Label& op) { ss << "\n" << op.name << ":\n"; }
  void operator()(const Jmp& op) { emit1("jmp", op.target); }

  void operator()(const CJmpNz& op) {
    emit2("cjmpnz", format(op.cond), op.target);
  }

  void operator()(const CJmpZ& op) {
    emit2("cjmpz", format(op.cond), op.target);
  }

  void operator()(const Call& op) {
    emit2("call", format(op.start), op.target);
  }

  void operator()(const Ret&) {
    emitOp("ret");
    ss << "\n";
  }

  void operator()(const Rgb2Lin& op) { emit1("r2l", reg(op.reg.idx)); }
  void operator()(const Lin2Rgb& op) { emit1("l2r", reg(op.reg.idx)); }

  void operator()(const Alloc& op) {
    emit2("alc", format(op.dst), format(op.size));
  }

  void operator()(const Load& op) {
    emit2("ld", format(op.dst), format(op.addr));
  }

  void operator()(const Store& op) {
    emit2("st", format(op.addr), format(op.value));
  }

  void operator()(const Dummy&) {}
};

}  // namespace isa
