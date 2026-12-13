#pragma once

#include <cassert>
#include <cstdint>
#include <format>
#include <limits>
#include <map>
#include <stdexcept>
#include <string_view>
#include <unordered_map>
#include <utility>
#include <variant>
#include <vector>

#include "isa.hpp"
#include "skibytecode.hpp"

using std::size_t;
using std::uint64_t;
using std::uint8_t;

namespace asmgen {

// Value located in register
struct InRegister {
  uint8_t idx;
};

// Value located in global memory
// [begin, end)
struct InMemory {
  uint64_t begin;
  uint64_t end;
};

// Value located in frame-relative memory
// [begin, end)
struct InRelative {
  uint64_t begin;
  uint64_t end;
};

using Operand = std::variant<InMemory, InRelative, InRegister>;

// Manage a contiguous address space of allocated blocks
class Memory {
  std::map<uint64_t, uint64_t> freeRegions;
  std::map<uint64_t, uint64_t> inverted;
  uint64_t maxEnd_ = 0;

  void erase(uint64_t begin, uint64_t end) {
    freeRegions.erase(begin);
    inverted.erase(end);
  }

  void insert(uint64_t begin, uint64_t end) {
    inverted.insert({end, begin});
    freeRegions.insert({begin, end});
  }

 public:
  Memory() {
    freeRegions.insert({0, std::numeric_limits<uint64_t>::max() - 1});
  }

  // returns given block of memory to available memory,
  // join adjacent blocks
  void free(InMemory block) {
    insert(block.begin, block.end);
    if (auto prev = inverted.find(block.begin); prev != inverted.end()) {
      erase(block.begin, block.end);
      erase(prev->second, prev->first);
      insert(prev->second, block.end);
      block.begin = prev->second;
    }

    if (auto next = freeRegions.find(block.end); next != freeRegions.end()) {
      erase(block.begin, block.end);
      erase(next->first, next->second);
      insert(block.begin, next->second);
    }
  }

  // allocates block of `requested` bytes size from available memory
  InMemory allocate(size_t requested) {
    for (const auto [begin, end] : freeRegions) {
      auto blockSize = end - begin + 1;
      if (blockSize >= requested) {
        erase(begin, end);
        auto mid = begin + requested;
        if (blockSize - requested > 0) insert(mid, end);
        if (maxEnd_ < mid) maxEnd_ = mid;
        return InMemory{begin, begin + requested};
      }
    }
    throw std::runtime_error(
        std::format("not enough memory, {} bytes requested", requested));
  }

  uint64_t maxEnd() { return maxEnd_; }
};

// virtual stack emulates operand stack
// with register allocation and frame-relative memory spilling.
class VirtualStack {
  const uint8_t registersCount;

  struct State {
    Memory memory;
    std::vector<Operand> operands;
  } state;

  std::unordered_map<std::string_view, State> snapshots;

 public:
  VirtualStack(uint8_t registersCount = 14) : registersCount(registersCount) {}

  void reset() {
    state = State{};
    snapshots.clear();
  }

  // pops and returns the top operand (InRegister or InRelative),
  // releasing its underlying register or relative slot for reuse.
  Operand pop() {
    auto res = peek();
    if (state.operands.size() > registersCount) {
      auto rel = std::get<InRelative>(res);
      state.memory.free(InMemory{rel.begin, rel.end});
    }
    state.operands.pop_back();
    return res;
  }

  Operand peek() const {
    assert(!state.operands.empty());
    return state.operands.back();
  }

  std::pair<Operand, Operand> pop2() {
    auto b = pop();
    auto a = pop();
    return {b, a};
  }

  // pushes a new operand slot onto the stack, allocating a register
  // (InRegister) if available or spilling to an 8-byte frame-relative region
  // (InRelative).
  Operand push() {
    if (state.operands.size() < registersCount) {
      auto allocated = InRegister{static_cast<uint8_t>(state.operands.size())};
      state.operands.push_back(allocated);
      return allocated;
    }
    auto mem = state.memory.allocate(8);
    auto allocated = InRelative{mem.begin, mem.end};
    state.operands.push_back(allocated);
    return allocated;
  }

  InRegister reserved(uint8_t idx) {
    return InRegister{static_cast<uint8_t>(registersCount + idx)};
  }

  // allocates frame-relative memory without affecting the operand stack.
  InRelative allocate(size_t size) {
    auto mem = state.memory.allocate(size);
    return InRelative{mem.begin, mem.end};
  }

  // frees frame-relative memory without affecting the operand stack.
  void free(InRelative rel) { state.memory.free(InMemory{rel.begin, rel.end}); }

  // remembers current stack state, you can restore it later by given label.
  void snapshot(std::string_view label) { snapshots[label] = state; }

  // restores stack state which was saved for given label.
  void toSnapshot(std::string_view label) {
    if (auto snapshot = snapshots.find(label); snapshot != snapshots.end())
      state = snapshot->second;
  }
};

// Replaces redundant consecutive labels (`label1:\nlabel2:`)
// redirects all referencing instructions to the
// second label.
inline void eliminateEmptyLabels(std::vector<isa::Instruction>& insns) {
  std::unordered_map<std::string_view, std::vector<std::size_t>> users;

  for (std::size_t i = 0; i < insns.size(); ++i) {
    std::visit(
        [&](const auto& op) {
          using T = std::decay_t<decltype(op)>;
          if constexpr (std::is_same_v<T, isa::Jmp> ||
                        std::is_same_v<T, isa::CJmpZ> ||
                        std::is_same_v<T, isa::CJmpNz> ||
                        std::is_same_v<T, isa::Call>) {
            users[op.target].push_back(i);
          }
        },
        insns[i]);
  }

  std::unordered_map<std::string_view, std::string_view> redirect;

  for (std::size_t i = 0; i + 1 < insns.size(); ++i) {
    const auto* cur = std::get_if<isa::Label>(&insns[i]);
    const auto* next = std::get_if<isa::Label>(&insns[i + 1]);
    if (cur && next) {
      redirect[cur->name] = next->name;
    }
  }

  if (redirect.empty()) return;

  // resolves transitive chains (L1 -> L2 -> L3` -> `L3).
  auto resolve = [&](std::string_view target) -> std::string_view {
    for (auto it = redirect.find(target); it != redirect.end();
         it = redirect.find(target)) {
      target = it->second;
    }
    return target;
  };

  // rewrites all users of each redundant label to the second target label.
  for (const auto& [oldLabel, directNext] : redirect) {
    auto finalTarget = resolve(directNext);
    auto uIt = users.find(oldLabel);
    if (uIt == users.end()) continue;

    for (std::size_t userIdx : uIt->second) {
      std::visit(
          [&](auto& op) {
            using T = std::decay_t<decltype(op)>;
            if constexpr (std::is_same_v<T, isa::Jmp> ||
                          std::is_same_v<T, isa::CJmpZ> ||
                          std::is_same_v<T, isa::CJmpNz> ||
                          std::is_same_v<T, isa::Call>) {
              op.target = std::string(finalTarget);
            }
          },
          insns[userIdx]);
    }
  }

  for (std::size_t i = 0; i + 1 < insns.size(); ++i) {
    if (std::holds_alternative<isa::Label>(insns[i]) &&
        std::holds_alternative<isa::Label>(insns[i + 1])) {
      insns[i] = isa::Dummy{};
    }
  }
}

struct Frame {
  std::vector<Operand> locals;
};

struct Asm {
  uint64_t availableMemoryBegin;
  std::vector<isa::Instruction> code;
};

class SkibasmGenerator {
  std::vector<isa::Instruction> insns;
  VirtualStack vstack;

  Frame currentFrame;

  Memory globalMemory;
  std::unordered_map<uint64_t, InMemory> globals;
  uint64_t maxGlobalAddr = 0;

  template <typename Variant>
  decltype(auto) visitVariant(Variant&& v) {
    return std::visit(
        [this](auto&& node) -> decltype(auto) {
          return (*this)(std::forward<decltype(node)>(node));
        },
        std::forward<Variant>(v));
  }

 public:
  Asm generate(const bc::Bytecode& bytecode) {
    for (const auto& section : bytecode.code)
      for (const auto& insn : section) visitVariant(insn);
    eliminateEmptyLabels(insns);
    return Asm{globalMemory.maxEnd(), std::move(insns)};
  }

 private:
  template <typename Fn>
  void withTopReg(Fn&& fn) {
    auto top = vstack.peek();
    if (auto* reg = std::get_if<InRegister>(&top)) {
      fn(isa::Register{reg->idx});
      return;
    }

    auto scratch = vstack.reserved(0);
    emitMove(scratch, top);
    fn(isa::Register{scratch.idx});
    emitMove(top, scratch);
  }

  template <typename Fn>
  void withTopRegPush(Fn&& fn) {
    auto top = vstack.push();
    if (auto* reg = std::get_if<InRegister>(&top)) {
      fn(isa::Register{reg->idx});
      return;
    }

    fn(isa::Register{vstack.reserved(1).idx});
    emitMove(top, vstack.reserved(1));
  }

  isa::Register toReg(Operand op, uint8_t scratchIdx = 0) {
    if (auto* r = std::get_if<InRegister>(&op)) return isa::Register{r->idx};
    auto scratch = vstack.reserved(scratchIdx);
    emitMove(scratch, op);
    return isa::Register{scratch.idx};
  }

  template <typename T>
  T op2val(Operand op) {
    if (auto* mem = std::get_if<InMemory>(&op))
      return isa::MemoryAddr{mem->begin};
    if (auto* rel = std::get_if<InRelative>(&op))
      return isa::Relative{rel->begin};
    return isa::Register{std::get<InRegister>(op).idx};
  }

  void emitMove(Operand dst, uint64_t src, bool isFloat = false) {
    insns.push_back(
        isa::Mov{op2val<isa::Value3>(dst), isa::Immediate{src, isFloat}});
  }

  void emitMove(Operand dst, Operand src) {
    insns.push_back(
        isa::Mov{op2val<isa::Value3>(dst), op2val<isa::Value4>(src)});
  }

  // pops two values from stack (b, a) and pushes `a Op b` back,
  // if virtual stack has no available registers
  // uses scratch register as dst and then stores in frame-relative memory
  template <typename Op>
  void emitBinop() {
    auto [b, a] = vstack.pop2();
    auto bR = toReg(b, 0);
    auto aR = toReg(a, 1);
    withTopRegPush([&](isa::Register r) { insns.push_back(Op{r, aR, bR}); });
  }

  template <typename U>
  void emitUnary() {
    withTopReg([&](isa::Register r) { insns.push_back(U{r}); });
  }

  template <typename J>
  void emitCjmp(std::string_view label) {
    withTopReg([&](isa::Register r) { insns.push_back(J{r, label.data()}); });
    vstack.pop();
    vstack.snapshot(label);
  }

  void operator()(const bc::Const& c) {
    emitMove(vstack.push(), c.value, c.isFloat);
  }

  void operator()(const bc::BinopAdd&) { emitBinop<isa::Add>(); }
  void operator()(const bc::BinopSub&) { emitBinop<isa::Sub>(); }
  void operator()(const bc::BinopMul&) { emitBinop<isa::Mul>(); }
  void operator()(const bc::BinopBand&) { emitBinop<isa::And>(); }
  void operator()(const bc::BinopBxor&) { emitBinop<isa::Xor>(); }
  void operator()(const bc::BinopBor&) { emitBinop<isa::Or>(); }
  void operator()(const bc::BinopShl&) { emitBinop<isa::Shl>(); }
  void operator()(const bc::BinopSshr&) { emitBinop<isa::SShr>(); }
  void operator()(const bc::BinopSdiv&) { emitBinop<isa::SDiv>(); }
  void operator()(const bc::BinopSmod&) { emitBinop<isa::SMod>(); }
  void operator()(const bc::BinopUshr&) { emitBinop<isa::UShr>(); }
  void operator()(const bc::BinopUdiv&) { emitBinop<isa::UDiv>(); }
  void operator()(const bc::BinopUmod&) { emitBinop<isa::UMod>(); }
  void operator()(const bc::BinopFAdd&) { emitBinop<isa::FAdd>(); }
  void operator()(const bc::BinopFSub&) { emitBinop<isa::FSub>(); }
  void operator()(const bc::BinopFMul&) { emitBinop<isa::FMul>(); }
  void operator()(const bc::BinopFDiv&) { emitBinop<isa::FDiv>(); }

  void operator()(const bc::BinopEq&) { emitBinop<isa::Eq>(); }
  void operator()(const bc::BinopNe&) { emitBinop<isa::Ne>(); }
  void operator()(const bc::BinopSlt&) { emitBinop<isa::SLt>(); }
  void operator()(const bc::BinopSle&) { emitBinop<isa::SLe>(); }
  void operator()(const bc::BinopSgt&) { emitBinop<isa::SGt>(); }
  void operator()(const bc::BinopSge&) { emitBinop<isa::SGe>(); }
  void operator()(const bc::BinopUlt&) { emitBinop<isa::ULt>(); }
  void operator()(const bc::BinopUle&) { emitBinop<isa::ULe>(); }
  void operator()(const bc::BinopUgt&) { emitBinop<isa::UGt>(); }
  void operator()(const bc::BinopUge&) { emitBinop<isa::UGe>(); }

  void operator()(const bc::BinopFlt&) { emitBinop<isa::FLt>(); }
  void operator()(const bc::BinopFle&) { emitBinop<isa::FLe>(); }
  void operator()(const bc::BinopFgt&) { emitBinop<isa::FGt>(); }
  void operator()(const bc::BinopFge&) { emitBinop<isa::FGe>(); }
  void operator()(const bc::BinopFEq&) { emitBinop<isa::FEq>(); }
  void operator()(const bc::BinopFNe&) { emitBinop<isa::FNe>(); }

  void operator()(const bc::Ui2F&) { emitUnary<isa::UiToFp>(); }
  void operator()(const bc::I2F&) { emitUnary<isa::IToFp>(); }
  void operator()(const bc::Neg&) { emitUnary<isa::Neg>(); }
  void operator()(const bc::FNeg&) { emitUnary<isa::FNeg>(); }
  void operator()(const bc::BitNot&) { emitUnary<isa::BitNot>(); }
  void operator()(const bc::Not&) { emitUnary<isa::Not>(); }

  void operator()(const bc::CjmpZ& jmp) { emitCjmp<isa::CJmpZ>(jmp.label); }
  void operator()(const bc::CjmpNz& jmp) { emitCjmp<isa::CJmpNz>(jmp.label); }

  void operator()(const bc::Jmp& jmp) {
    insns.push_back(isa::Jmp{jmp.label});
    vstack.snapshot(jmp.label);
  }

  void operator()(const bc::Label& lab) {
    vstack.toSnapshot(lab.name);
    insns.push_back(isa::Label{lab.name});
  }

  void operator()(const bc::Drop&) { vstack.pop(); }

  void operator()(const bc::StGlo& st) {
    auto mem = globalMemory.allocate(8);
    emitMove(mem, vstack.peek());
    globals[st.index] = mem;
  }

  void operator()(const bc::LdGlo& ld) {
    auto mem = globals[ld.index];
    auto dst = vstack.push();
    emitMove(dst, mem);
  }

  void operator()(const bc::LdLoc& ld) {
    auto place = vstack.push();
    emitMove(place, currentFrame.locals[ld.index]);
  }

  void operator()(const bc::StLoc& st) {
    auto value = vstack.peek();
    emitMove(currentFrame.locals[st.index], value);
  }

  void operator()(const bc::Call& call) {
    uint64_t calleeBeginAddr = currentFrame.locals.size() * 8;

    for (size_t i = call.arguments; i > 0; i--)
      emitMove(InRelative{calleeBeginAddr + ((i - 1) * 8), 0}, vstack.pop());

    insns.push_back(isa::Call{calleeBeginAddr, call.label});
    if (call.returnsValue)
      emitMove(vstack.push(), InRegister{vstack.reserved(0)});
  }

  void operator()(const bc::Begin& begin) {
    vstack.reset();
    currentFrame.locals = std::vector<Operand>(begin.localsCount);
    for (auto& x : currentFrame.locals) x = vstack.allocate(8);
  }

  void operator()(const bc::Ret&) {
    for (const auto& x : currentFrame.locals)
      vstack.free(std::get<InRelative>(x));
    insns.push_back(isa::Ret{});
  }

  void operator()(const bc::RetV&) {
    emitMove(InRegister{vstack.reserved(0)}, vstack.pop());

    for (const auto& x : currentFrame.locals)
      vstack.free(std::get<InRelative>(x));

    insns.push_back(isa::Ret{});
  }

  void operator()(const bc::Elem&) {
    auto [index, ptr] = vstack.pop2();
    auto indexR = toReg(index, 0);
    auto ptrR = toReg(ptr, 1);

    withTopRegPush([&](isa::Register r) {
      insns.push_back(isa::Mul{indexR, indexR, isa::Immediate{8}});
      insns.push_back(isa::Add{r, ptrR, indexR});
      insns.push_back(isa::Load{r, r});
    });
  }

  void operator()(const bc::Sta&) {
    auto [value, index] = vstack.pop2();
    auto indexR = toReg(index, 0);
    auto valueR = toReg(value, 1);
    withTopReg([&](isa::Register ref) {
      insns.push_back(isa::Mul{indexR, indexR, isa::Immediate{8}});
      insns.push_back(isa::Add{indexR, ref, indexR});
      insns.push_back(isa::Store{indexR, valueR});
    });
  }

  void operator()(const bc::Array& arr) {
    withTopReg([&](isa::Register size) {
      insns.push_back(isa::Mul{size, size, isa::Immediate{8}});
      insns.push_back(isa::Alloc{size, size});
    });
  }

  void operator()(const bc::Linear2Rgb&) {
    withTopReg([&](isa::Register r) { insns.push_back(isa::Lin2Rgb{r}); });
  }

  void operator()(const bc::Rgb2Linear&) {
    withTopReg([&](isa::Register r) { insns.push_back(isa::Rgb2Lin{r}); });
  }

  void operator()(const bc::Dummy&) {}
};

}  // namespace asmgen
