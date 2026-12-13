#include "bytecodegen.h"

#include <algorithm>
#include <catch2/catch_test_macros.hpp>
#include <filesystem>
#include <fstream>
#include <optional>
#include <string>
#include <string_view>
#include <variant>
#include <vector>

#include "parser.h"
#include "skibytecode.hpp"
#include "typechecker.h"

namespace {

bc::Bytecode compileSource(std::string_view src) {
  static std::size_t counter = 0;
  auto path = std::filesystem::temp_directory_path() /
              ("skibc_test_" + std::to_string(counter++) + ".skib67");

  {
    std::ofstream out(path);
    REQUIRE(out.is_open());
    out << src;
  }

  Parser parser;
  TypeChecker checker;

  auto res =
      parser.parse(path.string().data()).and_then([&](Program&& program) {
        return checker.check(program).transform(
            [&] { return std::move(program); });
      });

  std::filesystem::remove(path);

  if (!res) {
    FAIL(errsToString("test", res.error()));
  }

  BytecodeCompiler bcgen;
  return bcgen.compile(*res);
}

const std::vector<bc::Instruction>* findSection(const bc::Bytecode& bc,
                                                std::string_view prefix) {
  for (const auto& sec : bc.code) {
    if (!sec.empty()) {
      if (const auto* lbl = std::get_if<bc::Label>(&sec[0])) {
        if (lbl->name == prefix ||
            lbl->name.starts_with(std::string(prefix) + "#")) {
          return &sec;
        }
      }
    }
  }
  return nullptr;
}

std::string sectionLabel(const std::vector<bc::Instruction>& sec) {
  REQUIRE(!sec.empty());
  const auto* lbl = std::get_if<bc::Label>(&sec[0]);
  REQUIRE(lbl != nullptr);
  return lbl->name;
}

std::uint64_t beginLocals(const std::vector<bc::Instruction>& sec) {
  for (const auto& insn : sec) {
    if (const auto* b = std::get_if<bc::Begin>(&insn)) {
      return b->localsCount;
    }
  }
  FAIL("BEGIN instruction not found");
  return 0;
}

template <typename T>
bool hasInsn(const std::vector<bc::Instruction>& sec) {
  return std::any_of(sec.begin(), sec.end(), [](const auto& i) {
    return std::holds_alternative<T>(i);
  });
}

template <typename T>
std::optional<std::size_t> findInsn(const std::vector<bc::Instruction>& sec,
                                    std::size_t from = 0) {
  for (std::size_t i = from; i < sec.size(); i++) {
    if (std::holds_alternative<T>(sec[i])) return i;
  }
  return std::nullopt;
}

std::optional<std::size_t> findLabel(const std::vector<bc::Instruction>& sec,
                                     std::string_view name,
                                     std::size_t from = 0) {
  for (std::size_t i = from; i < sec.size(); i++) {
    if (const auto* l = std::get_if<bc::Label>(&sec[i]); l && l->name == name) {
      return i;
    }
  }
  return std::nullopt;
}

std::optional<std::size_t> findCall(const std::vector<bc::Instruction>& sec,
                                    std::string_view prefix,
                                    std::size_t from = 0) {
  for (std::size_t i = from; i < sec.size(); i++) {
    if (const auto* c = std::get_if<bc::Call>(&sec[i])) {
      if (c->label == prefix ||
          c->label.starts_with(std::string(prefix) + "#")) {
        return i;
      }
    }
  }
  return std::nullopt;
}

}  // namespace

TEST_CASE("begin localsCount") {
  auto bc = compileSource(R"(
add (a: Int, b: Int) : Int =
  c = a + b
  c

main : () =
  x = 1
  y = 2
  closure (p: Int) : Int =
    z = x + p
    z
  printi (add (x, y));
  printi (closure (3))
)");

  const auto* mainSec = findSection(bc, "main");
  const auto* addSec = findSection(bc, "add");
  const auto* closSec = findSection(bc, "closure");
  REQUIRE(mainSec != nullptr);
  REQUIRE(addSec != nullptr);
  REQUIRE(closSec != nullptr);

  CHECK(beginLocals(*mainSec) == 2);  // x, y
  CHECK(beginLocals(*addSec) == 3);   // a, b, c
  CHECK(beginLocals(*closSec) == 3);  // captured x, param p, local z
}

TEST_CASE("ld and st") {
  auto bc = compileSource(R"(
g = 42

main : () =
  x = 10
  printi (x + g)
)");

  const auto* mainSec = findSection(bc, "main");
  REQUIRE(mainSec != nullptr);

  auto stGlo = findInsn<bc::StGlo>(*mainSec);
  auto stLoc = findInsn<bc::StLoc>(*mainSec);
  auto ldLoc = findInsn<bc::LdLoc>(*mainSec);
  auto ldGlo = findInsn<bc::LdGlo>(*mainSec);

  REQUIRE(stGlo.has_value());
  REQUIRE(stLoc.has_value());
  REQUIRE(ldLoc.has_value());
  REQUIRE(ldGlo.has_value());

  CHECK(std::get<bc::StGlo>((*mainSec)[*stGlo]).index ==
        std::get<bc::LdGlo>((*mainSec)[*ldGlo]).index);
  CHECK(std::get<bc::StLoc>((*mainSec)[*stLoc]).index ==
        std::get<bc::LdLoc>((*mainSec)[*ldLoc]).index);
  CHECK(*stLoc < *ldLoc);
  CHECK(*stGlo < *ldGlo);
}

TEST_CASE("closure captures used only") {
  auto bc = compileSource(R"(
main : () =
  used = 5
  unused = 99
  f (arg: Int) : Int = used + arg
  printi (f (7))
)");

  const auto* mainSec = findSection(bc, "main");
  const auto* fSec = findSection(bc, "f");
  REQUIRE(mainSec != nullptr);
  REQUIRE(fSec != nullptr);

  CHECK(beginLocals(*fSec) == 2);  // used, arg

  auto callIdx = findCall(*mainSec, "f");
  REQUIRE(callIdx.has_value());
  REQUIRE(*callIdx >= 2);

  const auto* ldCap = std::get_if<bc::LdLoc>(&(*mainSec)[*callIdx - 2]);
  const auto* argConst = std::get_if<bc::Const>(&(*mainSec)[*callIdx - 1]);
  REQUIRE(ldCap != nullptr);
  REQUIRE(argConst != nullptr);
  CHECK(ldCap->index == 0);
  CHECK(argConst->value == 7);
}

TEST_CASE("transitive closure capture") {
  auto bc = compileSource(R"(
main : () =
  outer = 3
  mid (a: Int) : Int =
    leaf (b: Int) : Int = outer * b
    leaf (a)
  printi (mid (4))
)");

  const auto* mainSec = findSection(bc, "main");
  const auto* midSec = findSection(bc, "mid");
  const auto* leafSec = findSection(bc, "leaf");
  REQUIRE(mainSec != nullptr);
  REQUIRE(midSec != nullptr);
  REQUIRE(leafSec != nullptr);

  CHECK(beginLocals(*midSec) == 2);   // outer, a
  CHECK(beginLocals(*leafSec) == 2);  // outer, b

  auto midCall = findCall(*mainSec, "mid");
  REQUIRE(midCall.has_value());
  REQUIRE(*midCall >= 2);
  CHECK(std::holds_alternative<bc::LdLoc>((*mainSec)[*midCall - 2]));
  CHECK(std::holds_alternative<bc::Const>((*mainSec)[*midCall - 1]));

  auto leafCall = findCall(*midSec, "leaf");
  REQUIRE(leafCall.has_value());
  REQUIRE(*leafCall >= 2);
  CHECK(std::holds_alternative<bc::LdLoc>((*midSec)[*leafCall - 2]));
  CHECK(std::holds_alternative<bc::LdLoc>((*midSec)[*leafCall - 1]));
}

TEST_CASE("call arguments local and global") {
  auto bc = compileSource(R"(
g = 4

take (a: Int, b: Int) : Int = a + b

main : () =
  x = 5
  printi (take (x, g))
)");

  const auto* mainSec = findSection(bc, "main");
  REQUIRE(mainSec != nullptr);

  auto callIdx = findCall(*mainSec, "take");
  REQUIRE(callIdx.has_value());
  REQUIRE(*callIdx >= 2);

  CHECK(std::holds_alternative<bc::LdLoc>((*mainSec)[*callIdx - 2]));
  CHECK(std::holds_alternative<bc::LdGlo>((*mainSec)[*callIdx - 1]));
}

TEST_CASE("call ident matches func label") {
  auto bc = compileSource(R"(
helper (x: Int) : Int = x

main : () =
  nested (y: Int) : Int = helper (y)
  printi (nested (1))
)");

  const auto* mainSec = findSection(bc, "main");
  const auto* helperSec = findSection(bc, "helper");
  const auto* nestedSec = findSection(bc, "nested");
  REQUIRE(mainSec != nullptr);
  REQUIRE(helperSec != nullptr);
  REQUIRE(nestedSec != nullptr);

  auto nestedCall = findCall(*mainSec, "nested");
  REQUIRE(nestedCall.has_value());
  CHECK(std::get<bc::Call>((*mainSec)[*nestedCall]).label ==
        sectionLabel(*nestedSec));

  auto helperCall = findCall(*nestedSec, "helper");
  REQUIRE(helperCall.has_value());
  CHECK(std::get<bc::Call>((*nestedSec)[*helperCall]).label ==
        sectionLabel(*helperSec));
}

TEST_CASE("if then else") {
  auto bc = compileSource(R"(
main : () =
  x = 1
  y = if x == 1 then 10 else 20
  printi (y)
)");

  const auto* mainSec = findSection(bc, "main");
  REQUIRE(mainSec != nullptr);

  auto eqIdx = findInsn<bc::BinopEq>(*mainSec);
  auto cjmpIdx = findInsn<bc::CjmpZ>(*mainSec);
  REQUIRE(eqIdx.has_value());
  REQUIRE(cjmpIdx.has_value());
  CHECK(*eqIdx < *cjmpIdx);

  const auto& elseLabelName = std::get<bc::CjmpZ>((*mainSec)[*cjmpIdx]).label;
  auto jmpIdx = findInsn<bc::Jmp>(*mainSec, *cjmpIdx + 1);
  REQUIRE(jmpIdx.has_value());

  const auto& nextLabelName = std::get<bc::Jmp>((*mainSec)[*jmpIdx]).label;
  auto elseLblIdx = findLabel(*mainSec, elseLabelName, *jmpIdx + 1);
  auto nextLblIdx = findLabel(*mainSec, nextLabelName, *jmpIdx + 1);
  REQUIRE(elseLblIdx.has_value());
  REQUIRE(nextLblIdx.has_value());

  CHECK(*cjmpIdx < *jmpIdx);
  CHECK(*jmpIdx < *elseLblIdx);
  CHECK(*elseLblIdx < *nextLblIdx);
}

TEST_CASE("typed binops") {
  auto bc = compileSource(R"(
signedOps (a: Int, b: Int) : Bool =
  d = a / b
  m = a % b
  s = a >> b
  c1 = a < b
  c2 = a <= b
  c3 = a > b
  a >= b

unsignedOps (a: Uint, b: Uint) : Bool =
  d = a / b
  m = a % b
  s = a >> b
  c1 = a < b
  c2 = a <= b
  c3 = a > b
  a >= b

main : () = ()
)");

  const auto* sSec = findSection(bc, "signedOps");
  const auto* uSec = findSection(bc, "unsignedOps");
  REQUIRE(sSec != nullptr);
  REQUIRE(uSec != nullptr);

  CHECK(hasInsn<bc::BinopSdiv>(*sSec));
  CHECK(hasInsn<bc::BinopSmod>(*sSec));
  CHECK(hasInsn<bc::BinopSshr>(*sSec));
  CHECK(hasInsn<bc::BinopSlt>(*sSec));
  CHECK(hasInsn<bc::BinopSle>(*sSec));
  CHECK(hasInsn<bc::BinopSgt>(*sSec));
  CHECK(hasInsn<bc::BinopSge>(*sSec));

  CHECK(hasInsn<bc::BinopUdiv>(*uSec));
  CHECK(hasInsn<bc::BinopUmod>(*uSec));
  CHECK(hasInsn<bc::BinopUshr>(*uSec));
  CHECK(hasInsn<bc::BinopUlt>(*uSec));
  CHECK(hasInsn<bc::BinopUle>(*uSec));
  CHECK(hasInsn<bc::BinopUgt>(*uSec));
  CHECK(hasInsn<bc::BinopUge>(*uSec));
}

TEST_CASE("signed unsigned and float binops with casts") {
  auto bc = compileSource(R"(
signedOps (a: Int, b: Int) : Bool =
  d = a / b
  m = a % b
  s = a >> b
  c1 = a < b
  c2 = a <= b
  c3 = a > b
  a >= b

unsignedOps (a: Uint, b: Uint) : Bool =
  d = a / b
  m = a % b
  s = a >> b
  c1 = a < b
  c2 = a <= b
  c3 = a > b
  a >= b

mixedSignOps (a: Int, b: Uint) : Bool =
  d = a / b
  m = a % b
  s = a >> b
  c1 = a < b
  c2 = a <= b
  c3 = a > b
  a >= b

floatOps (a: Float, b: Float) : Bool =
  x1 = a + b
  x2 = a - b
  x3 = a * b
  x4 = a / b
  c1 = a < b
  c2 = a <= b
  c3 = a > b
  c4 = a >= b
  c5 = a == b
  a != b

castIntToFloat (a: Int, b: Float) : Float =
  x = a + b
  c = a < b
  x - a

castUintToFloat (a: Uint, b: Float) : Bool =
  x = a * b
  y = b / a
  a == y

main : () = ()
)");

  const auto* sSec = findSection(bc, "signedOps");
  const auto* uSec = findSection(bc, "unsignedOps");
  const auto* mSec = findSection(bc, "mixedSignOps");
  const auto* fSec = findSection(bc, "floatOps");
  const auto* i2fSec = findSection(bc, "castIntToFloat");
  const auto* ui2fSec = findSection(bc, "castUintToFloat");

  REQUIRE(sSec != nullptr);
  REQUIRE(uSec != nullptr);
  REQUIRE(mSec != nullptr);
  REQUIRE(fSec != nullptr);
  REQUIRE(i2fSec != nullptr);
  REQUIRE(ui2fSec != nullptr);

  // Int -> signed opcodes only
  CHECK(hasInsn<bc::BinopSdiv>(*sSec));
  CHECK(hasInsn<bc::BinopSmod>(*sSec));
  CHECK(hasInsn<bc::BinopSshr>(*sSec));
  CHECK(hasInsn<bc::BinopSlt>(*sSec));
  CHECK(hasInsn<bc::BinopSle>(*sSec));
  CHECK(hasInsn<bc::BinopSgt>(*sSec));
  CHECK(hasInsn<bc::BinopSge>(*sSec));
  CHECK_FALSE(hasInsn<bc::BinopUdiv>(*sSec));
  CHECK_FALSE(hasInsn<bc::BinopUlt>(*sSec));

  // Uint -> unsigned opcodes only
  CHECK(hasInsn<bc::BinopUdiv>(*uSec));
  CHECK(hasInsn<bc::BinopUmod>(*uSec));
  CHECK(hasInsn<bc::BinopUshr>(*uSec));
  CHECK(hasInsn<bc::BinopUlt>(*uSec));
  CHECK(hasInsn<bc::BinopUle>(*uSec));
  CHECK(hasInsn<bc::BinopUgt>(*uSec));
  CHECK(hasInsn<bc::BinopUge>(*uSec));
  CHECK_FALSE(hasInsn<bc::BinopSdiv>(*uSec));
  CHECK_FALSE(hasInsn<bc::BinopSlt>(*uSec));

  // Int + Uint -> promoted to signed opcodes, no float casts
  CHECK(hasInsn<bc::BinopSdiv>(*mSec));
  CHECK(hasInsn<bc::BinopSmod>(*mSec));
  CHECK(hasInsn<bc::BinopSshr>(*mSec));
  CHECK(hasInsn<bc::BinopSlt>(*mSec));
  CHECK(hasInsn<bc::BinopSle>(*mSec));
  CHECK(hasInsn<bc::BinopSgt>(*mSec));
  CHECK(hasInsn<bc::BinopSge>(*mSec));
  CHECK_FALSE(hasInsn<bc::I2F>(*mSec));
  CHECK_FALSE(hasInsn<bc::Ui2F>(*mSec));

  // Float -> float opcodes, no casts
  CHECK(hasInsn<bc::BinopFAdd>(*fSec));
  CHECK(hasInsn<bc::BinopFSub>(*fSec));
  CHECK(hasInsn<bc::BinopFMul>(*fSec));
  CHECK(hasInsn<bc::BinopFDiv>(*fSec));
  CHECK(hasInsn<bc::BinopFlt>(*fSec));
  CHECK(hasInsn<bc::BinopFle>(*fSec));
  CHECK(hasInsn<bc::BinopFgt>(*fSec));
  CHECK(hasInsn<bc::BinopFge>(*fSec));
  CHECK(hasInsn<bc::BinopFEq>(*fSec));
  CHECK(hasInsn<bc::BinopFNe>(*fSec));
  CHECK_FALSE(hasInsn<bc::BinopAdd>(*fSec));
  CHECK_FALSE(hasInsn<bc::I2F>(*fSec));
  CHECK_FALSE(hasInsn<bc::Ui2F>(*fSec));

  // Int mixed with Float -> I2F + float opcodes
  CHECK(hasInsn<bc::I2F>(*i2fSec));
  CHECK_FALSE(hasInsn<bc::Ui2F>(*i2fSec));
  CHECK(hasInsn<bc::BinopFAdd>(*i2fSec));
  CHECK(hasInsn<bc::BinopFSub>(*i2fSec));
  CHECK(hasInsn<bc::BinopFlt>(*i2fSec));

  // Uint mixed with Float -> Ui2F + float opcodes
  CHECK(hasInsn<bc::Ui2F>(*ui2fSec));
  CHECK_FALSE(hasInsn<bc::I2F>(*ui2fSec));
  CHECK(hasInsn<bc::BinopFMul>(*ui2fSec));
  CHECK(hasInsn<bc::BinopFDiv>(*ui2fSec));
  CHECK(hasInsn<bc::BinopFEq>(*ui2fSec));
}

TEST_CASE("array literal") {
  auto bc = compileSource(R"(
main : () =
  a = [10, 20, 30]
  printi (a[0])
)");

  const auto* mainSec = findSection(bc, "main");
  REQUIRE(mainSec != nullptr);

  auto arrIdx = findInsn<bc::Array>(*mainSec);
  REQUIRE(arrIdx.has_value());
  REQUIRE(*arrIdx >= 1);
  REQUIRE(*arrIdx + 9 < mainSec->size());

  const auto* sizeConst = std::get_if<bc::Const>(&(*mainSec)[*arrIdx - 1]);
  REQUIRE(sizeConst != nullptr);
  CHECK(sizeConst->value == 3);

  // [10, 20, 30] -> CONST i, CONST val, STA (arrayRef stays on stack)
  const std::uint64_t expected[] = {10, 20, 30};
  for (std::size_t i = 0; i < 3; ++i) {
    std::size_t base = *arrIdx + 1 + i * 3;
    const auto* idx = std::get_if<bc::Const>(&(*mainSec)[base]);
    const auto* val = std::get_if<bc::Const>(&(*mainSec)[base + 1]);
    REQUIRE(idx != nullptr);
    REQUIRE(val != nullptr);
    CHECK(idx->value == i);
    CHECK(val->value == expected[i]);
    CHECK(std::holds_alternative<bc::Sta>((*mainSec)[base + 2]));
  }

  auto stLoc = findInsn<bc::StLoc>(*mainSec, *arrIdx + 10);
  REQUIRE(stLoc.has_value());
  CHECK(std::get<bc::StLoc>((*mainSec)[*stLoc]).index == 0);
}

TEST_CASE("array alloc and indexing") {
  auto bc = compileSource(R"(
main : () =
  a: Array[Int] = array (4u)
  a[1] *= 77;
  printi (a[1])
)");

  const auto* mainSec = findSection(bc, "main");
  REQUIRE(mainSec != nullptr);

  auto arrIdx = findInsn<bc::Array>(*mainSec);
  REQUIRE(arrIdx.has_value());
  REQUIRE(*arrIdx >= 1);

  const auto* sizeConst = std::get_if<bc::Const>(&(*mainSec)[*arrIdx - 1]);
  REQUIRE(sizeConst != nullptr);
  CHECK(sizeConst->value == 4);

  auto staIdx = findInsn<bc::Sta>(*mainSec, *arrIdx + 1);
  REQUIRE(staIdx.has_value());
  REQUIRE(*staIdx >= 3);
  REQUIRE(*staIdx + 1 < mainSec->size());

  CHECK(std::holds_alternative<bc::LdLoc>((*mainSec)[*staIdx - 3]));
  CHECK(std::holds_alternative<bc::Const>((*mainSec)[*staIdx - 2]));
  CHECK(std::holds_alternative<bc::Const>((*mainSec)[*staIdx - 1]));
  CHECK(std::holds_alternative<bc::Drop>((*mainSec)[*staIdx + 1]));

  auto elemIdx = findInsn<bc::Elem>(*mainSec, *staIdx + 1);
  REQUIRE(elemIdx.has_value());
  REQUIRE(*elemIdx >= 2);
  CHECK(std::holds_alternative<bc::LdLoc>((*mainSec)[*elemIdx - 2]));
  CHECK(std::holds_alternative<bc::Const>((*mainSec)[*elemIdx - 1]));
}

TEST_CASE("array in closures") {
  auto bc = compileSource(R"(
main : () =
  arr = [1, 2, 3]
  idx = 1
  setVal (v: Int) : () = arr[idx] *= v
  getVal (offset: Int) : Int = arr[idx + offset]
  setVal (87);
  printi (getVal (0))
)");

  const auto* mainSec = findSection(bc, "main");
  const auto* setSec = findSection(bc, "setVal");
  const auto* getSec = findSection(bc, "getVal");
  REQUIRE(mainSec != nullptr);
  REQUIRE(setSec != nullptr);
  REQUIRE(getSec != nullptr);

  // arr, idx captured + 1 param
  CHECK(beginLocals(*setSec) == 3);
  CHECK(beginLocals(*getSec) == 3);

  // setVal mutates captured array and drops arrayRef before RET
  auto staIdx = findInsn<bc::Sta>(*setSec);
  REQUIRE(staIdx.has_value());
  REQUIRE(*staIdx + 1 < setSec->size());
  CHECK(std::holds_alternative<bc::Drop>((*setSec)[*staIdx + 1]));
  CHECK(hasInsn<bc::Ret>(*setSec));

  // getVal reads captured array and returns value
  CHECK(hasInsn<bc::Elem>(*getSec));
  CHECK(hasInsn<bc::RetV>(*getSec));

  // main passes both captured locals (arr, idx) before explicit arg
  auto setCall = findCall(*mainSec, "setVal");
  REQUIRE(setCall.has_value());
  REQUIRE(*setCall >= 3);
  CHECK(std::holds_alternative<bc::LdLoc>((*mainSec)[*setCall - 3]));
  CHECK(std::holds_alternative<bc::LdLoc>((*mainSec)[*setCall - 2]));
  const auto* setArg = std::get_if<bc::Const>(&(*mainSec)[*setCall - 1]);
  REQUIRE(setArg != nullptr);
  CHECK(setArg->value == 87);

  auto getCall = findCall(*mainSec, "getVal");
  REQUIRE(getCall.has_value());
  REQUIRE(*getCall >= 3);
  CHECK(std::holds_alternative<bc::LdLoc>((*mainSec)[*getCall - 3]));
  CHECK(std::holds_alternative<bc::LdLoc>((*mainSec)[*getCall - 2]));
  const auto* getArg = std::get_if<bc::Const>(&(*mainSec)[*getCall - 1]);
  REQUIRE(getArg != nullptr);
  CHECK(getArg->value == 0);
}

TEST_CASE("float rhs uint cast") {
  auto bc = compileSource(R"(
clickTemp = 90u

subUintFromFloat (t: Float, k: Uint) : Float =
  t - k

addGlobalUintToFloat (field: Array[Float], i: Uint) : () =
  field[i] *= field[i] + clickTemp

main : () = ()
)");

  const auto* subSec = findSection(bc, "subUintFromFloat");
  const auto* addSec = findSection(bc, "addGlobalUintToFloat");
  REQUIRE(subSec != nullptr);
  REQUIRE(addSec != nullptr);

  // t - k: LDLOC t, LDLOC k, UI2F, FSUB
  auto fsub = findInsn<bc::BinopFSub>(*subSec);
  REQUIRE(fsub.has_value());
  REQUIRE(*fsub >= 1);
  CHECK(std::holds_alternative<bc::Ui2F>((*subSec)[*fsub - 1]));

  // field[i] + clickTemp: ..., ELEM, LDGLO clickTemp, UI2F, FADD
  auto fadd = findInsn<bc::BinopFAdd>(*addSec);
  REQUIRE(fadd.has_value());
  REQUIRE(*fadd >= 1);
  CHECK(std::holds_alternative<bc::Ui2F>((*addSec)[*fadd - 1]));
}

TEST_CASE("no float cast on uint and int addition") {
  auto bc = compileSource(R"(
xSize = 512u

calcIdx (xy: Uint, x: Uint, y: Uint) : Int =
  cx = xy >> 16
  cy = xy & 0xffff
  (cy + y) * xSize + (cx + x)

main : () = ()
)");

  const auto* sec = findSection(bc, "calcIdx");
  REQUIRE(sec != nullptr);

  // (cy + y) * xSize is Uint, (cx + x) is Int -> Int addition, never UI2F/I2F
  CHECK_FALSE(hasInsn<bc::Ui2F>(*sec));
  CHECK_FALSE(hasInsn<bc::I2F>(*sec));
  CHECK_FALSE(hasInsn<bc::BinopFAdd>(*sec));
  CHECK(hasInsn<bc::BinopAdd>(*sec));
}

TEST_CASE("nested closures forward captures in matching order") {
  auto bc = compileSource(R"(
addCircle (xy: Uint, field: Array[Float]) : () =
  cx = xy >> 16u
  cy = xy & 0xffff

  inner (x: Uint, y: Uint) : Uint =
    idx = (cy + y) * 512u + (cx + x)
    field[idx] *= 1.0;
    if y == 0u then 0u
    else inner (x, y - 1u)

  outer (x: Uint, y: Uint) : () =
    if x >= y then ()
    else
      nextY = inner (x, y)
      outer (x + 1u, nextY)

  outer (0u, 30u)

main : () = ()
)");

  const auto* innerSec = findSection(bc, "inner");
  const auto* outerSec = findSection(bc, "outer");
  REQUIRE(innerSec != nullptr);
  REQUIRE(outerSec != nullptr);

  // Both outer and inner capture (field, cx, cy) + 2 params (x, y)
  // outer also has 1 local (nextY) -> 6; inner has 1 local (idx) -> 6
  CHECK(beginLocals(*innerSec) == 6);
  CHECK(beginLocals(*outerSec) == 6);

  // outer's recursive call must forward its 3 captured slots (0, 1, 2)
  // without dropping slot 0 or duplicating slot 3 (param x)
  auto outerRec = findCall(*outerSec, "outer");
  REQUIRE(outerRec.has_value());
  // Walk back to the first 3 pushed args before (x + 1u) and nextY:
  // outer's call to inner(x, y) is simpler: 5 args total (3 captures + x + y)
  auto innerCall = findCall(*outerSec, "inner");
  REQUIRE(innerCall.has_value());
  REQUIRE(*innerCall >= 5);

  const auto* cap0 = std::get_if<bc::LdLoc>(&(*outerSec)[*innerCall - 5]);
  const auto* cap1 = std::get_if<bc::LdLoc>(&(*outerSec)[*innerCall - 4]);
  const auto* cap2 = std::get_if<bc::LdLoc>(&(*outerSec)[*innerCall - 3]);
  const auto* argX = std::get_if<bc::LdLoc>(&(*outerSec)[*innerCall - 2]);
  const auto* argY = std::get_if<bc::LdLoc>(&(*outerSec)[*innerCall - 1]);
  REQUIRE(cap0 != nullptr);
  REQUIRE(cap1 != nullptr);
  REQUIRE(cap2 != nullptr);
  REQUIRE(argX != nullptr);
  REQUIRE(argY != nullptr);

  // Captures must come from slots {0, 1, 2} (all distinct), and args from {3,
  // 4}
  CHECK(cap0->index < 3);
  CHECK(cap1->index < 3);
  CHECK(cap2->index < 3);
  CHECK(cap0->index != cap1->index);
  CHECK(cap1->index != cap2->index);
  CHECK(cap0->index != cap2->index);
  CHECK(argX->index == 3);
  CHECK(argY->index == 4);

  // inner's recursive call must also forward all 3 captures from slots {0, 1,
  // 2}
  auto innerRec = findCall(*innerSec, "inner");
  REQUIRE(innerRec.has_value());
  REQUIRE(*innerRec >= 7);  // 3 captures + x + (y, 1, SUB)
  const auto* rCap0 = std::get_if<bc::LdLoc>(&(*innerSec)[*innerRec - 7]);
  const auto* rCap1 = std::get_if<bc::LdLoc>(&(*innerSec)[*innerRec - 6]);
  const auto* rCap2 = std::get_if<bc::LdLoc>(&(*innerSec)[*innerRec - 5]);
  REQUIRE(rCap0 != nullptr);
  REQUIRE(rCap1 != nullptr);
  REQUIRE(rCap2 != nullptr);
  CHECK(rCap0->index == 0);
  CHECK(rCap1->index == 1);
  CHECK(rCap2->index == 2);
}
