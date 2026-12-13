#include <llvm/ExecutionEngine/ExecutionEngine.h>
#include <llvm/ExecutionEngine/GenericValue.h>
#include <llvm/ExecutionEngine/MCJIT.h>
#include <llvm/IR/Constants.h>
#include <llvm/IR/GlobalValue.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/Intrinsics.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Verifier.h>
#include <llvm/Support/FileSystem.h>
#include <llvm/Support/TargetSelect.h>
#include <llvm/Support/raw_ostream.h>

#include <filesystem>
#include <memory>
#include <string>
#include <string_view>
#include <system_error>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <variant>
#include <vector>

#include "isa.hpp"
#include "sim.h"
#include "skibasmgen.h"

namespace sll {

using std::size_t;
using std::string;
using std::string_view;

static constexpr size_t MEMORY_SIZE = 1024 * 1024 * 256;  // 256 MiB
static constexpr size_t HEAP_START  = 1024 * 1024 * 64;   // 64 MiB

using namespace llvm;
using llvm::ArrayType;
using llvm::Function;
using llvm::Type;

class IRGenerator {
  const std::filesystem::path& outPath;
  LLVMContext context;
  IRBuilder<> builder;
  std::unique_ptr<Module> module;

  GlobalVariable* memory = nullptr;
  GlobalVariable* retReg = nullptr;
  GlobalVariable* heapPtr = nullptr;

  Function* appFunc = nullptr;
  Function* currentFunc = nullptr;
  Value* currentBase = nullptr;
  AllocaInst* currentRegs = nullptr;
  std::unordered_map<string, Function*> functions;
  std::unordered_map<string, BasicBlock*> currentBlocks;

  GlobalVariable* globalArray(string_view name, Type* elemTy, size_t size) {
    ArrayType* arrTy = ArrayType::get(elemTy, size);
    return new GlobalVariable(*module, arrTy, false,
                              GlobalValue::InternalLinkage,
                              ConstantAggregateZero::get(arrTy), name);
  }

 public:
  explicit IRGenerator(const std::filesystem::path& outPath)
      : outPath(outPath),
        builder(context),
        module(std::make_unique<Module>(outPath.stem().string(), context)) {
    memory = globalArray("global_memory", builder.getInt8Ty(), MEMORY_SIZE);
    retReg = new GlobalVariable(*module, builder.getInt64Ty(), false,
                                GlobalValue::InternalLinkage,
                                builder.getInt64(0), "ret_reg");
    heapPtr = new GlobalVariable(*module, builder.getInt64Ty(), false,
                                 GlobalValue::InternalLinkage,
                                 builder.getInt64(HEAP_START), "heap_ptr");
  }

  void printIR(const asmgen::Asm& skibasm) {
    generate(skibasm);

    std::error_code ec;
    raw_fd_ostream out(outPath.string(), ec, sys::fs::OF_Text);
    if (!ec) module->print(out, nullptr);
  }

  void run(const asmgen::Asm& skibasm) {
    generate(skibasm);

    InitializeNativeTarget();
    InitializeNativeTargetAsmPrinter();

    std::string errStr;
    std::unique_ptr<ExecutionEngine> ee(
        EngineBuilder(std::move(module)).setErrorStr(&errStr).create());
    if (!ee) {
      errs() << "ExecutionEngine error: " << errStr << "\n";
      return;
    }

    ee->InstallLazyFunctionCreator([](const std::string& name) -> void* {
      string_view sym = (!name.empty() && name[0] == '_')
                            ? string_view(name).substr(1)
                            : string_view(name);

      if (sym == "simInit") return reinterpret_cast<void*>(simInit);
      if (sym == "simExit") return reinterpret_cast<void*>(simExit);
      if (sym == "simFlush") return reinterpret_cast<void*>(simFlush);
      if (sym == "simPutPixel") return reinterpret_cast<void*>(simPutPixel);
      if (sym == "simRand") return reinterpret_cast<void*>(simRand);
      if (sym == "simHasClick") return reinterpret_cast<void*>(simHasClick);
      if (sym == "simGetClick") return reinterpret_cast<void*>(simGetClick);

      outs() << "ERROR: Unknown symbol: " << name << "\n";
      return nullptr;
    });

    ee->finalizeObject();

    ArrayRef<GenericValue> noargs;
    ee->runFunction(appFunc, noargs);
  }

 private:
  Type* i32Ty() { return builder.getInt32Ty(); }
  Type* i64Ty() { return builder.getInt64Ty(); }
  Type* f64Ty() { return builder.getDoubleTy(); }

  Value* regPtr(isa::Register r) {
    if (r.idx == 14) return retReg;
    return builder.CreateInBoundsGEP(i64Ty(), currentRegs,
                                     builder.getInt64(r.idx));
  }

  Value* loadReg(isa::Register r) {
    return builder.CreateLoad(i64Ty(), regPtr(r));
  }

  void storeReg(isa::Register r, Value* val) {
    builder.CreateStore(val, regPtr(r));
  }

  Value* memPtr(Value* byteAddr) {
    return builder.CreateInBoundsGEP(builder.getInt8Ty(), memory, byteAddr);
  }

  Value* relPtr(isa::Relative rel) {
    Value* addr = builder.CreateAdd(currentBase, builder.getInt64(rel.addr));
    return memPtr(addr);
  }

  Value* absPtr(isa::MemoryAddr m) { return memPtr(builder.getInt64(m.addr)); }

  Value* evalI64(const isa::Value2& v) {
    return std::visit(
        [this](const auto& x) -> Value* {
          using T = std::decay_t<decltype(x)>;
          if constexpr (std::is_same_v<T, isa::Register>) {
            return loadReg(x);
          } else {
            return builder.getInt64(x.value);
          }
        },
        v);
  }

  Value* evalF64(const isa::Value2& v) {
    return builder.CreateBitCast(evalI64(v), f64Ty());
  }

  Value* evalValue4(const isa::Value4& v) {
    return std::visit(
        [this](const auto& x) -> Value* {
          using T = std::decay_t<decltype(x)>;
          if constexpr (std::is_same_v<T, isa::Register>)
            return loadReg(x);
          else if constexpr (std::is_same_v<T, isa::Relative>)
            return builder.CreateLoad(i64Ty(), relPtr(x));
          else if constexpr (std::is_same_v<T, isa::MemoryAddr>)
            return builder.CreateLoad(i64Ty(), absPtr(x));
          else
            return builder.getInt64(x.value);
        },
        v);
  }

  void storeValue3(const isa::Value3& dst, Value* val) {
    std::visit(
        [this, val](const auto& x) {
          using T = std::decay_t<decltype(x)>;
          if constexpr (std::is_same_v<T, isa::Register>)
            storeReg(x, val);
          else if constexpr (std::is_same_v<T, isa::Relative>)
            builder.CreateStore(val, relPtr(x));
          else if constexpr (std::is_same_v<T, isa::MemoryAddr>)
            builder.CreateStore(val, absPtr(x));
        },
        dst);
  }

  void storeBool(isa::Register dst, Value* condI1) {
    storeReg(dst, builder.CreateZExt(condI1, i64Ty()));
  }

  void ensureInsertBlock() {
    if (builder.GetInsertBlock()->getTerminator()) {
      BasicBlock* dead = BasicBlock::Create(context, "dead", currentFunc);
      builder.SetInsertPoint(dead);
    }
  }

  void generate(const asmgen::Asm& skibasm) {
    const auto& code = skibasm.code;

    std::unordered_set<string> definedLabels;
    std::unordered_set<string> funcNames{"main"};
    uint64_t mainBase = 0;

    for (const auto& insn : code) {
      if (const auto* lbl = std::get_if<isa::Label>(&insn))
        definedLabels.insert(lbl->name);

      else if (const auto* call = std::get_if<isa::Call>(&insn))
        funcNames.insert(call->target);

      else if (const auto* mov = std::get_if<isa::Mov>(&insn)) {
        if (const auto* m = std::get_if<isa::MemoryAddr>(&mov->dst))
          if (m->addr + 8 > mainBase) mainBase = m->addr + 8;

        if (const auto* m = std::get_if<isa::MemoryAddr>(&mov->src))
          if (m->addr + 8 > mainBase) mainBase = m->addr + 8;
      }
    }

    FunctionType* skibFnTy =
        FunctionType::get(builder.getVoidTy(), {i64Ty()}, false);

    struct FuncSlice {
      string name;
      size_t start;
      size_t end;
    };
    std::vector<FuncSlice> slices;

    for (size_t i = 0; i < code.size(); ++i) {
      if (const auto* lbl = std::get_if<isa::Label>(&code[i]);
          lbl &&
          (funcNames.contains(lbl->name) || lbl->name.ends_with("main"))) {
        if (!slices.empty()) slices.back().end = i;
        slices.push_back({lbl->name, i + 1, code.size()});

        string irName = (lbl->name == "main" || lbl->name == "app")
                            ? "skib_" + lbl->name
                            : lbl->name;
        functions[lbl->name] = Function::Create(
            skibFnTy, Function::InternalLinkage, irName, module.get());
      }
    }

    for (const auto& slice : slices) {
      currentFunc = functions.at(slice.name);
      currentBase = currentFunc->getArg(0);
      currentBlocks.clear();

      BasicBlock* entry = BasicBlock::Create(context, "entry", currentFunc);
      for (size_t i = slice.start; i < slice.end; ++i)
        if (const auto* lbl = std::get_if<isa::Label>(&code[i]))
          currentBlocks[lbl->name] =
              BasicBlock::Create(context, lbl->name, currentFunc);

      builder.SetInsertPoint(entry);
      currentRegs =
          builder.CreateAlloca(ArrayType::get(i64Ty(), 16), nullptr, "regs");

      for (size_t i = slice.start; i < slice.end; ++i) visitVariant(code[i]);
      if (!builder.GetInsertBlock()->getTerminator()) builder.CreateRetVoid();
    }

    Function* mainEntry = nullptr;
    if (auto it = functions.find("main"); it != functions.end()) {
      mainEntry = it->second;
    } else {
      for (const auto& [name, fn] : functions) {
        if (name.ends_with("main")) {
          mainEntry = fn;
          break;
        }
      }
    }

    if (mainEntry) {
      FunctionType* appTy = FunctionType::get(builder.getVoidTy(), false);
      appFunc = Function::Create(appTy, Function::ExternalLinkage, "app",
                                 module.get());
      BasicBlock* appBB = BasicBlock::Create(context, "entry", appFunc);
      builder.SetInsertPoint(appBB);
      builder.CreateCall(mainEntry, {builder.getInt64(mainBase)});
      builder.CreateRetVoid();

      FunctionType* mainTy = FunctionType::get(builder.getInt32Ty(), false);
      Function* mainFn = Function::Create(mainTy, Function::ExternalLinkage,
                                          "main", module.get());
      BasicBlock* mainBB = BasicBlock::Create(context, "entry", mainFn);
      builder.SetInsertPoint(mainBB);
      builder.CreateCall(mainEntry, {builder.getInt64(mainBase)});
      builder.CreateRet(builder.getInt32(0));
    }
  }

  template <typename Variant>
  void visitVariant(Variant&& v) {
    std::visit(
        [this](auto&& node) { (*this)(std::forward<decltype(node)>(node)); },
        std::forward<Variant>(v));
  }

  void operator()(const isa::Add& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateAdd(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::Sub& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateSub(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::Mul& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateMul(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::SDiv& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateSDiv(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::SMod& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateSRem(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::UDiv& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateUDiv(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::UMod& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateURem(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::And& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateAnd(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::Or& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateOr(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::Xor& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateXor(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::Shl& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateShl(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::SShr& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateAShr(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::UShr& op) {
    ensureInsertBlock();
    storeReg(op.dst, builder.CreateLShr(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::FAdd& op) {
    ensureInsertBlock();
    Value* res = builder.CreateFAdd(evalF64(op.lhs), evalF64(op.rhs));
    storeReg(op.dst, builder.CreateBitCast(res, i64Ty()));
  }

  void operator()(const isa::FSub& op) {
    ensureInsertBlock();
    Value* res = builder.CreateFSub(evalF64(op.lhs), evalF64(op.rhs));
    storeReg(op.dst, builder.CreateBitCast(res, i64Ty()));
  }

  void operator()(const isa::FMul& op) {
    ensureInsertBlock();
    Value* res = builder.CreateFMul(evalF64(op.lhs), evalF64(op.rhs));
    storeReg(op.dst, builder.CreateBitCast(res, i64Ty()));
  }

  void operator()(const isa::FDiv& op) {
    ensureInsertBlock();
    Value* res = builder.CreateFDiv(evalF64(op.lhs), evalF64(op.rhs));
    storeReg(op.dst, builder.CreateBitCast(res, i64Ty()));
  }

  void operator()(const isa::Eq& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateICmpEQ(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::Ne& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateICmpNE(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::SLt& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateICmpSLT(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::SLe& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateICmpSLE(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::SGt& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateICmpSGT(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::SGe& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateICmpSGE(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::ULt& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateICmpULT(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::ULe& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateICmpULE(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::UGt& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateICmpUGT(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::UGe& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateICmpUGE(evalI64(op.lhs), evalI64(op.rhs)));
  }

  void operator()(const isa::FEq& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateFCmpOEQ(evalF64(op.lhs), evalF64(op.rhs)));
  }

  void operator()(const isa::FNe& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateFCmpONE(evalF64(op.lhs), evalF64(op.rhs)));
  }

  void operator()(const isa::FLt& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateFCmpOLT(evalF64(op.lhs), evalF64(op.rhs)));
  }

  void operator()(const isa::FLe& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateFCmpOLE(evalF64(op.lhs), evalF64(op.rhs)));
  }

  void operator()(const isa::FGt& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateFCmpOGT(evalF64(op.lhs), evalF64(op.rhs)));
  }

  void operator()(const isa::FGe& op) {
    ensureInsertBlock();
    storeBool(op.dst, builder.CreateFCmpOGE(evalF64(op.lhs), evalF64(op.rhs)));
  }

  void operator()(const isa::Neg& op) {
    ensureInsertBlock();
    storeReg(op.reg, builder.CreateNeg(loadReg(op.reg)));
  }

  void operator()(const isa::FNeg& op) {
    ensureInsertBlock();
    Value* f = builder.CreateBitCast(loadReg(op.reg), f64Ty());
    storeReg(op.reg, builder.CreateBitCast(builder.CreateFNeg(f), i64Ty()));
  }

  void operator()(const isa::Not& op) {
    ensureInsertBlock();
    storeBool(op.reg,
              builder.CreateICmpEQ(loadReg(op.reg), builder.getInt64(0)));
  }

  void operator()(const isa::BitNot& op) {
    ensureInsertBlock();
    storeReg(op.reg, builder.CreateNot(loadReg(op.reg)));
  }

  void operator()(const isa::IToFp& op) {
    ensureInsertBlock();
    Value* f = builder.CreateSIToFP(loadReg(op.reg), f64Ty());
    storeReg(op.reg, builder.CreateBitCast(f, i64Ty()));
  }

  void operator()(const isa::UiToFp& op) {
    ensureInsertBlock();
    Value* f = builder.CreateUIToFP(loadReg(op.reg), f64Ty());
    storeReg(op.reg, builder.CreateBitCast(f, i64Ty()));
  }

  void operator()(const isa::Rgb2Lin& op) {
    ensureInsertBlock();
    Value* s =
        builder.CreateFDiv(builder.CreateUIToFP(loadReg(op.reg), f64Ty()),
                           ConstantFP::get(f64Ty(), 255.0));

    Value* isLow = builder.CreateFCmpOLE(s, ConstantFP::get(f64Ty(), 0.04045));
    Value* lowVal = builder.CreateFDiv(s, ConstantFP::get(f64Ty(), 12.92));

    Value* base = builder.CreateFDiv(
        builder.CreateFAdd(s, ConstantFP::get(f64Ty(), 0.055)),
        ConstantFP::get(f64Ty(), 1.055));
    Function* powFn = Intrinsic::getOrInsertDeclaration(
        module.get(), Intrinsic::pow, {f64Ty()});
    Value* highVal =
        builder.CreateCall(powFn, {base, ConstantFP::get(f64Ty(), 2.4)});

    Value* lin = builder.CreateSelect(isLow, lowVal, highVal);
    storeReg(op.reg, builder.CreateBitCast(lin, i64Ty()));
  }

  void operator()(const isa::Lin2Rgb& op) {
    ensureInsertBlock();
    Value* lin = builder.CreateBitCast(loadReg(op.reg), f64Ty());

    Function* maxFn = Intrinsic::getOrInsertDeclaration(
        module.get(), Intrinsic::maxnum, {f64Ty()});
    Function* minFn = Intrinsic::getOrInsertDeclaration(
        module.get(), Intrinsic::minnum, {f64Ty()});
    lin = builder.CreateCall(maxFn, {lin, ConstantFP::get(f64Ty(), 0.0)});
    lin = builder.CreateCall(minFn, {lin, ConstantFP::get(f64Ty(), 1.0)});

    Value* isLow =
        builder.CreateFCmpOLE(lin, ConstantFP::get(f64Ty(), 0.0031308));
    Value* lowVal = builder.CreateFMul(lin, ConstantFP::get(f64Ty(), 12.92));

    Function* powFn = Intrinsic::getOrInsertDeclaration(
        module.get(), Intrinsic::pow, {f64Ty()});
    Value* highVal = builder.CreateFSub(
        builder.CreateFMul(
            ConstantFP::get(f64Ty(), 1.055),
            builder.CreateCall(powFn,
                               {lin, ConstantFP::get(f64Ty(), 1.0 / 2.4)})),
        ConstantFP::get(f64Ty(), 0.055));

    Value* s = builder.CreateSelect(isLow, lowVal, highVal);
    Function* roundFn = Intrinsic::getOrInsertDeclaration(
        module.get(), Intrinsic::round, {f64Ty()});
    Value* rounded = builder.CreateCall(
        roundFn, {builder.CreateFMul(s, ConstantFP::get(f64Ty(), 255.0))});
    storeReg(op.reg, builder.CreateFPToUI(rounded, i64Ty()));
  }

  void operator()(const isa::Mov& op) {
    ensureInsertBlock();
    storeValue3(op.dst, evalValue4(op.src));
  }

  void operator()(const isa::Alloc& op) {
    ensureInsertBlock();
    Value* size = loadReg(op.size);
    Value* cur = builder.CreateLoad(i64Ty(), heapPtr);
    storeReg(op.dst, cur);
    builder.CreateStore(builder.CreateAdd(cur, size), heapPtr);
  }

  void operator()(const isa::Load& op) {
    ensureInsertBlock();
    Value* addr = loadReg(op.addr);
    storeReg(op.dst, builder.CreateLoad(i64Ty(), memPtr(addr)));
  }

  void operator()(const isa::Store& op) {
    ensureInsertBlock();
    Value* addr = loadReg(op.addr);
    builder.CreateStore(loadReg(op.value), memPtr(addr));
  }

  void operator()(const isa::Label& op) {
    BasicBlock* target = currentBlocks.at(op.name);
    if (!builder.GetInsertBlock()->getTerminator()) {
      builder.CreateBr(target);
    }
    builder.SetInsertPoint(target);
  }

  void operator()(const isa::Jmp& op) {
    ensureInsertBlock();
    builder.CreateBr(currentBlocks.at(op.target));
  }

  void operator()(const isa::CJmpNz& op) {
    ensureInsertBlock();
    Value* cond = builder.CreateICmpNE(loadReg(op.cond), builder.getInt64(0));
    BasicBlock* fallthrough =
        BasicBlock::Create(context, "fallthrough", currentFunc);
    builder.CreateCondBr(cond, currentBlocks.at(op.target), fallthrough);
    builder.SetInsertPoint(fallthrough);
  }

  void operator()(const isa::CJmpZ& op) {
    ensureInsertBlock();
    Value* cond = builder.CreateICmpEQ(loadReg(op.cond), builder.getInt64(0));
    BasicBlock* fallthrough =
        BasicBlock::Create(context, "fallthrough", currentFunc);
    builder.CreateCondBr(cond, currentBlocks.at(op.target), fallthrough);
    builder.SetInsertPoint(fallthrough);
  }

  void operator()(const isa::Call& op) {
    ensureInsertBlock();
    Value* calleeBase =
        builder.CreateAdd(currentBase, builder.getInt64(op.start.addr));

    if (auto it = functions.find(op.target); it != functions.end())
      builder.CreateCall(it->second, {calleeBase});
    else
      emitBuiltinCall(op.target, calleeBase);
  }

  void operator()(const isa::Ret&) {
    ensureInsertBlock();
    builder.CreateRetVoid();
  }

  void operator()(const isa::Dummy&) {}

  Value* loadArgI64(Value* calleeBase, uint64_t idx) {
    Value* addr = builder.CreateAdd(calleeBase, builder.getInt64(idx * 8));
    return builder.CreateLoad(i64Ty(), memPtr(addr));
  }

  Value* loadArgF64(Value* calleeBase, uint64_t idx) {
    return builder.CreateBitCast(loadArgI64(calleeBase, idx), f64Ty());
  }

  void emitBuiltinCall(const string& name, Value* calleeBase) {
    constexpr isa::Register kRetReg{14};

    if (name == "sqrt") {
      Function* fn = Intrinsic::getOrInsertDeclaration(
          module.get(), Intrinsic::sqrt, {f64Ty()});
      Value* res = builder.CreateCall(fn, {loadArgF64(calleeBase, 0)});
      storeReg(kRetReg, builder.CreateBitCast(res, i64Ty()));

    } else if (name == "fabs") {
      Function* fn = Intrinsic::getOrInsertDeclaration(
          module.get(), Intrinsic::fabs, {f64Ty()});
      Value* res = builder.CreateCall(fn, {loadArgF64(calleeBase, 0)});
      storeReg(kRetReg, builder.CreateBitCast(res, i64Ty()));

    } else if (name == "fmax") {
      Function* fn = Intrinsic::getOrInsertDeclaration(
          module.get(), Intrinsic::maxnum, {f64Ty()});
      Value* res = builder.CreateCall(
          fn, {loadArgF64(calleeBase, 0), loadArgF64(calleeBase, 1)});
      storeReg(kRetReg, builder.CreateBitCast(res, i64Ty()));

    } else if (name == "fmin") {
      Function* fn = Intrinsic::getOrInsertDeclaration(
          module.get(), Intrinsic::minnum, {f64Ty()});
      Value* res = builder.CreateCall(
          fn, {loadArgF64(calleeBase, 0), loadArgF64(calleeBase, 1)});
      storeReg(kRetReg, builder.CreateBitCast(res, i64Ty()));

    } else if (name == "f2ui") {
      Value* res = builder.CreateFPToUI(loadArgF64(calleeBase, 0), i64Ty());
      storeReg(kRetReg, res);

    } else if (name == "simInit" || name == "simExit" || name == "simFlush") {
      FunctionCallee fn =
          module->getOrInsertFunction(name, builder.getVoidTy());
      builder.CreateCall(fn);

    } else if (name == "simHasClick" || name == "simGetClick" ||
               name == "simRand") {
      FunctionCallee fn = module->getOrInsertFunction(name, i32Ty());
      Value* res32 = builder.CreateCall(fn);
      storeReg(kRetReg, builder.CreateZExt(res32, i64Ty()));

    } else if (name == "simPutPixel") {
      FunctionCallee fn = module->getOrInsertFunction(
          name, builder.getVoidTy(), i32Ty(), i32Ty(), i32Ty());
      Value* x = builder.CreateTrunc(loadArgI64(calleeBase, 0), i32Ty());
      Value* y = builder.CreateTrunc(loadArgI64(calleeBase, 1), i32Ty());
      Value* argb = builder.CreateTrunc(loadArgI64(calleeBase, 2), i32Ty());
      builder.CreateCall(fn, {x, y, argb});

    } else if (name == "printi" || name == "printui") {
      FunctionCallee fn =
          module->getOrInsertFunction(name, builder.getVoidTy(), i64Ty());
      builder.CreateCall(fn, {loadArgI64(calleeBase, 0)});

    } else if (name == "printf") {
      FunctionCallee fn =
          module->getOrInsertFunction(name, builder.getVoidTy(), f64Ty());
      builder.CreateCall(fn, {loadArgF64(calleeBase, 0)});

    } else {
      FunctionCallee fn =
          module->getOrInsertFunction(name, builder.getVoidTy(), i64Ty());
      builder.CreateCall(fn, {calleeBase});
    }
  }
};

}  // namespace sll
