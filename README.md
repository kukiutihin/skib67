# Skib67

**Skib67** is a compiler toolchain for the **Skib** programming language — a statically typed language featuring closures, dynamic arrays, and built-in SDL2 functions for real-time graphics and input handling.


## Compilation Pipeline

The compiler (`skibc`) translates `.skib67` source files through four stages before linking into a standalone native executable:

```text
skib67 -> skibytecode -> skibasm -> LLVM IR
```

1. **Frontend (`skib67c/`):** Parses source code into an AST and performs static type checking.
2. **Bytecode (`bytecode/skibytecode.hpp`):** Lowers the typed AST into an intermediate bytecode representation.
3. **SkibASM (`asm/`):** Compiles bytecode into a custom register-based assembly language with explicit static and frame-relative memory addressing.
4. **LLVM Backend (`skib67c/llvmgen.h`):** Emits LLVM IR (`.ll`) which is compiled with Clang and linked against the SDL2 simulator library (`sim/libsim.a`).

## Specifications & Architecture

* **Language Specification:** `spec/` (`grammar.pdf`, `grammar.typ`)
* **Bytecode Definition:** `bytecode/skibytecode.hpp`
* **SkibASM ISA & Specification:** `asm/` (`isa.hpp`, `spec.pdf`, `spec.typ`)
* **Graphics Runtime:** `sim/` (SDL2 wrapper providing pixel drawing, frame flushing, and event handling)

## Build & Usage

### Prerequisites
* C++23 compiler & CMake
* LLVM & Clang
* SDL2

### Build the Compiler
Configure and build `skibc`, the simulator library, and tests:

```bash
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
```

### Compile & Run
Compile a `.skib67` file into a native executable:

```bash
make compile SRC=app/app.skib67
```

### Tests

The test suite lives in `skib67c/tests/` and includes both Catch2 unit tests (parser, typechecker, bytecode generator) and end-to-end integration tests.

Run all unit and integration tests via `ctest`:

```bash
ctest --test-dir build --output-on-failure
```

## Example App

A complete graphical application written in skib is located in `app/`. Along with the original source (`app.skib67`), the directory includes its intermediate compilation outputs — bytecode (`app_bc.txt`), SkibASM (`app.s`), and LLVM IR (`.ll`) — so you can inspect every stage of the pipeline.

<img width="388" height="220" alt="example" src="https://github.com/user-attachments/assets/0b74b4d6-d277-473a-82a3-2ab7ac0675ab" />
