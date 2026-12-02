#pragma once

#include <cstdint>
#include <limits>
#include <map>
#include <stdexcept>
#include <type_traits>
#include <variant>
#include <vector>

#include "bytecodegen.h"
#include "isa.h"
#include "skibytecode.h"

using std::size_t;
using std::uint64_t;
using std::uint8_t;

struct InRegister {
  uint8_t idx;
};

// [begin, end)
struct InMemory {
  uint64_t begin;
  uint64_t end;
};

using Operand = std::variant<InMemory, InRegister>;

class Memory {
  std::map<uint64_t, uint64_t> freeRegions;
  std::map<uint64_t, uint64_t> inverted;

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

  void free(InMemory block) {
    insert(block.begin, block.end);
    if (auto prev = inverted.find(block.begin); prev != inverted.end()) {
      erase(block.begin, block.end);
      erase(prev->first, prev->second);
      insert(prev->first, block.end);
      block.begin = prev->first;
    }

    if (auto next = freeRegions.find(block.end); next != inverted.end()) {
      erase(block.begin, block.end);
      erase(next->first, next->second);
      insert(block.begin, next->second);
    }
  }

  InMemory allocate(size_t requested) {
    for (const auto [begin, end] : freeRegions) {
      auto blockSize = end - begin + 1;
      if (blockSize >= requested) {
        erase(begin, end);
        if (requested - blockSize > 0) insert(begin + requested, end);
        return InMemory{begin, begin + requested};
      }
    }
    throw std::runtime_error(
        std::format("not enough memory, {} bytes requested", requested));
  }
};

class VirtualStack {
  Memory memory;
  const uint8_t registersCount;
  std::vector<InRegister> registers;

  // for manual register usage bypassing virtual stack
  const uint8_t reserved;

  InRegister checkRegister(InRegister reg) {
    if (reg.idx >= registersCount)
      throw std::runtime_error(std::format("Incorrect register: {}", reg.idx));
    return reg;
  }

 public:
  VirtualStack(uint8_t registersCount = 16, uint8_t reserved = 2)
      : registersCount(registersCount), reserved(reserved) {
    for (uint8_t i = 0; i < registersCount - reserved; i++)
      registers.push_back(InRegister{i});
  }

  Operand pop() {
    if (registers.size() > 0) {
      auto res = InRegister{registers.back()};
      registers.pop_back();
      return res;
    } else
      return memory.allocate(sizeof(uint64_t));
  }

  void push(Operand op) {
    if (auto* reg = std::get_if<InRegister>(&op))
      registers.push_back(checkRegister(*reg));
    if (auto* mem = std::get_if<InMemory>(&op)) memory.free(*mem);
  }
};

// class SkibasmGenerator {
//   std::vector<isa::Instruction> insns;
//   VirtualStack vstack;
//
//   template <typename Variant>
//   decltype(auto) visitVariant(Variant&& v) {
//     return std::visit(
//         [this](auto&& node) -> decltype(auto) {
//           return (*this)(std::forward<decltype(node)>(node));
//         },
//         std::forward<Variant>(v));
//   }
//
//  public:
//   std::vector<isa::Instruction> generate(const Bytecode& bytecode) {
//     for (const auto& section : bytecode.code)
//       for (const auto& insn : section) visitVariant(insn);
//     return std::move(insns);
//   }
//
//  private:
//   void operator()(const bc::Const& c) { insns.push_back(isa::MovI{}) }
// };
