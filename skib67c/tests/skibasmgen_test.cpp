#include "skibasmgen.h"

#include "catch2/catch_test_macros.hpp"

TEST_CASE("Memory::allocate") {
  Memory mem;

  auto allocated = mem.allocate(1);
  REQUIRE(allocated.begin == 0);
  REQUIRE(allocated.end == 1);

  allocated = mem.allocate(5);
  REQUIRE(allocated.begin == 1);
  REQUIRE(allocated.end == 6);

  allocated = mem.allocate(67);
  REQUIRE(allocated.begin == 6);
  REQUIRE(allocated.end == 73);
}

TEST_CASE("Memory::free") {
  Memory mem;

  // [_ _ _ _ _ _ _ _ _ _ 10) 11 ...
  auto allocated = mem.allocate(10);
  REQUIRE(allocated.begin == 0);
  REQUIRE(allocated.end == 10);

  // [_ _ _ 3) 4 5 6 7 [_ _ 10) 11 ...
  mem.free(InMemory(3, 7));

  // [_ _ _ [3) _ _ 6) 7 [_ _ 10) 11 ...
  allocated = mem.allocate(3);
  REQUIRE(allocated.begin == 3);
  REQUIRE(allocated.end == 6);

  // [_ _ _ [3) _ _ 6) 7 [8 9 10) 11 ...
  // must join to:
  // [_ _ _ [3) _ _ 6) 7 8 9 10 11 ...
  mem.free(InMemory(8, 10));

  // [_ _ _ [3) _ _ [6) _ _ _ _ 11) ...
  allocated = mem.allocate(5);
  REQUIRE(allocated.begin == 6);
  REQUIRE(allocated.end == 11);

  // [_ _ _ 3) [4 5 [6) _ _ _ _ 11) ...
  mem.free(InMemory(4, 6));

  // [_ _ _ [3) [4) 5 [6) _ _ _ _ 11) ...
  // must join to:
  // [_ _ _ [3) 4 5 [6) _ _ _ _ 11) ...
  mem.free(InMemory(3, 4));

  // [_ _ _ [3) _ _ [6) _ _ _ _ 11) ...
  allocated = mem.allocate(3);
  REQUIRE(allocated.begin == 3);
  REQUIRE(allocated.end == 6);
}

TEST_CASE("VirtualStack::registers_and_spill") {
  // 4 total registers, 1 reserved -> 3 usable registers
  VirtualStack stack(4, 1);

  auto op1 = stack.pop();
  auto op2 = stack.pop();
  auto op3 = stack.pop();

  auto* reg1 = std::get_if<InRegister>(&op1);
  auto* reg2 = std::get_if<InRegister>(&op2);
  auto* reg3 = std::get_if<InRegister>(&op3);

  REQUIRE(reg1 != nullptr);
  REQUIRE(reg2 != nullptr);
  REQUIRE(reg3 != nullptr);

  REQUIRE(reg1->idx != reg2->idx);
  REQUIRE(reg2->idx != reg3->idx);
  REQUIRE(reg1->idx != reg3->idx);

  // 4th pop has no registers left -> must spill 8 bytes to memory
  auto op4 = stack.pop();
  auto* mem4 = std::get_if<InMemory>(&op4);
  REQUIRE(mem4 != nullptr);
  REQUIRE(mem4->begin == 0);
  REQUIRE(mem4->end == 8);

  // 5th pop continues allocating next 8-byte slot
  auto op5 = stack.pop();
  auto* mem5 = std::get_if<InMemory>(&op5);
  REQUIRE(mem5 != nullptr);
  REQUIRE(mem5->begin == 8);
  REQUIRE(mem5->end == 16);
}

TEST_CASE("VirtualStack::push_reuses_registers_and_memory") {
  // 3 total registers, 1 reserved -> 2 usable registers
  VirtualStack stack(3, 1);

  auto op_r1 = stack.pop();
  auto op_r2 = stack.pop();
  auto op_m1 = stack.pop();
  auto op_m2 = stack.pop();

  auto* r1 = std::get_if<InRegister>(&op_r1);
  auto* m1 = std::get_if<InMemory>(&op_m1);
  REQUIRE(r1 != nullptr);
  REQUIRE(m1 != nullptr);

  uint8_t freed_reg_idx = r1->idx;

  // Return one register and one 8-byte memory slot
  stack.push(op_r1);
  stack.push(op_m1);

  // Next pop should prefer the freed register over memory
  auto op_reused_reg = stack.pop();
  auto* reused_reg = std::get_if<InRegister>(&op_reused_reg);
  REQUIRE(reused_reg != nullptr);
  REQUIRE(reused_reg->idx == freed_reg_idx);

  // Registers are full again -> next pop reuses the freed memory slot [0, 8)
  auto op_reused_mem = stack.pop();
  auto* reused_mem = std::get_if<InMemory>(&op_reused_mem);
  REQUIRE(reused_mem != nullptr);
  REQUIRE(reused_mem->begin == 0);
  REQUIRE(reused_mem->end == 8);
}

TEST_CASE("VirtualStack::zero_usable_registers") {
  // All registers reserved -> immediate spill to memory
  VirtualStack stack(2, 2);

  auto op_m1 = stack.pop();
  auto op_m2 = stack.pop();

  auto* m1 = std::get_if<InMemory>(&op_m1);
  auto* m2 = std::get_if<InMemory>(&op_m2);
  REQUIRE(m1 != nullptr);
  REQUIRE(m2 != nullptr);

  REQUIRE(m1->begin == 0);
  REQUIRE(m1->end == 8);
  REQUIRE(m2->begin == 8);
  REQUIRE(m2->end == 16);

  // Free both slots; underlying Memory should merge [0, 8) and [8, 16) into [0,
  // 16)
  stack.push(op_m1);
  stack.push(op_m2);

  auto op_m3 = stack.pop();
  auto* m3 = std::get_if<InMemory>(&op_m3);
  REQUIRE(m3 != nullptr);
  REQUIRE(m3->begin == 0);
  REQUIRE(m3->end == 8);
}
