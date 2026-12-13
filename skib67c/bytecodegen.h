#pragma once

#include <cstddef>
#include <format>
#include <optional>
#include <ranges>
#include <string_view>
#include <type_traits>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <variant>
#include <vector>

#include "ast.h"
#include "skibytecode.hpp"
#include "typechecker.h"

using std::size_t;
using std::string;
using std::string_view;

struct FunctionInfo {
  const FuncDecl* func;
  string ident;
  std::optional<size_t> definedInFrame;
  std::vector<string_view> usedFromOutside;
  bool returnsValue = false;
};

struct Frame {
  std::unordered_map<string_view, size_t> locals;
  FunctionInfo funcInfo;
  size_t innerFunctions = 0;
};

class BytecodeCompiler {
  std::vector<std::vector<bc::Instruction>> code;
  size_t writePtr = 0;
  std::vector<size_t> savedWP;

  std::unordered_map<string_view, size_t> globals;
  std::vector<const ValDecl*> globalValues;

  size_t labelCounter = 0;
  size_t varCounter = 0;

  const FuncDecl* main = nullptr;
  std::vector<FunctionInfo> functions;
  std::vector<Frame> frames;

  template <typename Variant>
  decltype(auto) visitVariant(Variant&& v) {
    return std::visit(
        [this](auto&& node) -> decltype(auto) {
          return (*this)(std::forward<decltype(node)>(node));
        },
        std::forward<Variant>(v));
  }

 public:
  bc::Bytecode compile(const Program& program) {
    for (const auto& b : kBuiltins)
      functions.push_back(FunctionInfo{
          nullptr, string(b.name), {}, {}, b.ret != Derived::Skib});

    for (const auto& topDecl : program) visitVariant(topDecl);
    compileMain();
    for (const auto& func : functions | std::views::drop(kBuiltins.size()))
      compileFunc(func);
    return bc::Bytecode{std::move(code)};
  }

 private:
  void emitCode(bc::Instruction&& insn) {
    code[writePtr].push_back(std::move(insn));
  }

  void popFrame() {
    if (!frames.empty()) {
      for (size_t i = 0; i < frames.back().innerFunctions; i++)
        functions.pop_back();
      frames.pop_back();
    }
  }

  void newCodeSection() {
    code.push_back({});
    savedWP.push_back(writePtr);
    writePtr = code.size() - 1;
  }

  void restoreCodeSection() {
    writePtr = savedWP.back();
    savedWP.pop_back();
  }

  string allocateLabel(std::string_view name) {
    return std::format("{}#{}", name, labelCounter++);
  }

  void operator()(const FuncDecl& funcDecl) {
    if (funcDecl.ident.ident == "main") {
      main = &funcDecl;
      return;
    }
    functions.push_back(
        FunctionInfo{&funcDecl,
                     allocateLabel(funcDecl.ident.ident),
                     {},
                     {},
                     !std::holds_alternative<Skib>(funcDecl.type)});
  }

  void operator()(const ValDecl& valDecl) { globalValues.push_back(&valDecl); }

  void compileMain() {
    newCodeSection();
    emitCode(bc::Label{"main"});
    emitCode(bc::Begin{0});
    size_t beginIdx = code[writePtr].size() - 1;
    frames.push_back(Frame{{}, FunctionInfo{main, "main"}});

    size_t initLocalCounter = 0;
    for (const auto* val : globalValues)
      initLocalCounter += compileValDecl(*val);

    (*this)(*main->expr);
    emitCode(bc::Ret{});

    code[writePtr][beginIdx] =
        bc::Begin{frames.back().locals.size() + initLocalCounter};

    restoreCodeSection();
    popFrame();
  }

  void compileFunc(FunctionInfo info) {
    newCodeSection();
    emitCode(bc::Label{info.ident});
    emitCode(bc::Begin{0});
    size_t beginIdx = code[writePtr].size() - 1;
    auto frame = Frame{{}, info};

    for (const auto& x : info.usedFromOutside)
      frame.locals[x] = frame.locals.size();

    for (const auto& param : info.func->paramList)
      frame.locals[param.ident.ident] = frame.locals.size();

    frames.push_back(std::move(frame));
    (*this)(*info.func->expr);

    std::visit(
        [&](auto& x) {
          using T = decltype(x);
          if constexpr (std::is_same<std::decay_t<T>, Skib>::value) {
            emitCode(bc::Ret{});
          } else
            emitCode(bc::RetV{});
        },
        info.func->type);

    code[writePtr][beginIdx] = bc::Begin{frames.back().locals.size()};

    restoreCodeSection();
    popFrame();
  }

  size_t compileValDecl(const ValDecl& valDecl) {
    globals[valDecl.ident.ident] = globals.size();
    auto stLab = allocateLabel("store");
    frames.push_back(Frame{{}, FunctionInfo{}});
    if ((*this)(valDecl.expr, stLab)) emitCode(bc::Label{stLab});
    auto locals = frames.back().locals.size();
    popFrame();
    emitCode(bc::StGlo{globals.size() - 1});
    emitCode(bc::Drop{});
    return locals;
  }

  template <typename T>
  bool emitVarArg(const T& x, string_view lab) {
    return std::visit(
        [&](const auto& node) -> bool {
          if constexpr (requires { (*this)(node, lab); }) {
            return (*this)(node, lab);
          } else {
            (*this)(node);
            return false;
          }
        },
        x);
  }

  bool operator()(const ValueExpr& expr, string_view next = {}) {
    return emitVarArg(expr.expr, next);
  }

  bool operator()(const IfExpr& expr, string_view next = {}) {
    auto checkLabel = allocateLabel("if");
    if ((*this)(*expr.cond, checkLabel)) emitCode(bc::Label{checkLabel});

    auto elsLabel = allocateLabel("else");
    emitCode(bc::CjmpZ{elsLabel});

    if (!(*this)(*expr.then, next)) emitCode(bc::Jmp{next.data()});
    emitCode(bc::Label{elsLabel});
    (*this)(*expr.els);
    return true;
  }

  template <typename F, typename I, typename U>
  void emitByType(Derived type) {
    if (type == Derived::Float)
      emitCode(F{});
    else if (type == Derived::Int)
      emitCode(I{});
    else
      emitCode(U{});
  }

  template <typename I, typename U>
  void emitByType(Derived type) {
    if (type == Derived::Int)
      emitCode(I{});
    else
      emitCode(U{});
  }

  template <typename F, typename U>
  void emitByTypeF(Derived type) {
    if (type == Derived::Float)
      emitCode(F{});
    else
      emitCode(U{});
  }

  static Derived promoteType(Derived a, Derived b) {
    if (a == Derived::Float || b == Derived::Float) return Derived::Float;
    if (a == Derived::Int || b == Derived::Int) return Derived::Int;
    return a;
  }

  void emitCastIfNeeded(Derived type, Derived target) {
    if (target == Derived::Float) {
      if (type == Derived::Int)
        emitCode(bc::I2F{});
      else if (type == Derived::Uint)
        emitCode(bc::Ui2F{});
    }
  }

  void operator()(const BitOrExpr& expr) {
    (*this)(expr.left);
    for (const auto& r : expr.right) {
      (*this)(r);
      emitCode(bc::BinopBor{});
    }
  }

  void operator()(const BitXorExpr& expr) {
    (*this)(expr.left);
    for (const auto& r : expr.right) {
      (*this)(r);
      emitCode(bc::BinopBxor{});
    }
  }

  void operator()(const BitAndExpr& expr) {
    (*this)(expr.left);
    for (const auto& r : expr.right) {
      (*this)(r);
      emitCode(bc::BinopBand{});
    }
  }

  void operator()(const EqExpr& expr) {
    (*this)(expr.left);
    auto curTy = expr.left.resolvedType;

    for (const auto& r : expr.right) {
      auto rhsTy = r.rhs.resolvedType;
      auto opTy = promoteType(curTy, rhsTy);

      emitCastIfNeeded(curTy, opTy);
      (*this)(r.rhs);
      emitCastIfNeeded(rhsTy, opTy);

      if (r.op == EqOp::Eq)
        emitByTypeF<bc::BinopFEq, bc::BinopEq>(opTy);
      else
        emitByTypeF<bc::BinopFNe, bc::BinopNe>(opTy);

      curTy = Derived::Bool;
    }
  }

  void operator()(const CmpExpr& expr) {
    (*this)(expr.left);
    auto curTy = expr.left.resolvedType;

    for (const auto& r : expr.right) {
      auto rhsTy = r.rhs.resolvedType;
      auto opTy = promoteType(curTy, rhsTy);

      emitCastIfNeeded(curTy, opTy);
      (*this)(r.rhs);
      emitCastIfNeeded(rhsTy, opTy);

      switch (r.op) {
        case CmpOp::Lt:
          emitByType<bc::BinopFlt, bc::BinopSlt, bc::BinopUlt>(opTy);
          break;

        case CmpOp::Le:
          emitByType<bc::BinopFle, bc::BinopSle, bc::BinopUle>(opTy);
          break;

        case CmpOp::Gt:
          emitByType<bc::BinopFgt, bc::BinopSgt, bc::BinopUgt>(opTy);
          break;

        case CmpOp::Ge:
          emitByType<bc::BinopFge, bc::BinopSge, bc::BinopUge>(opTy);
          break;
      }

      curTy = Derived::Bool;
    }
  }

  void operator()(const ShiftExpr& expr) {
    (*this)(expr.left);
    auto curTy = expr.left.resolvedType;

    for (const auto& r : expr.right) {
      auto opTy = promoteType(curTy, r.rhs.resolvedType);
      (*this)(r.rhs);

      switch (r.op) {
        case ShiftOp::Shl:
          emitCode(bc::BinopShl{});
          break;

        case ShiftOp::Shr:
          emitByType<bc::BinopSshr, bc::BinopUshr>(opTy);
          break;
      }

      curTy = opTy;
    }
  }

  void operator()(const AddExpr& expr) {
    (*this)(expr.left);
    auto curTy = expr.left.resolvedType;

    for (const auto& r : expr.right) {
      auto rhsTy = r.rhs.resolvedType;
      auto opTy = promoteType(curTy, rhsTy);

      emitCastIfNeeded(curTy, opTy);
      (*this)(r.rhs);
      emitCastIfNeeded(rhsTy, opTy);

      switch (r.op) {
        case AddOp::Add:
          emitByTypeF<bc::BinopFAdd, bc::BinopAdd>(opTy);
          break;
        case AddOp::Sub:
          emitByTypeF<bc::BinopFSub, bc::BinopSub>(opTy);
          break;
      }

      curTy = opTy;
    }
  }

  void operator()(const MulExpr& expr) {
    (*this)(expr.left);
    auto curTy = expr.left.resolvedType;

    for (const auto& r : expr.right) {
      auto rhsTy = r.rhs.resolvedType;
      auto opTy = promoteType(curTy, rhsTy);

      emitCastIfNeeded(curTy, opTy);
      (*this)(r.rhs);
      emitCastIfNeeded(rhsTy, opTy);

      switch (r.op) {
        case MulOp::Mul:
          emitByTypeF<bc::BinopFMul, bc::BinopMul>(opTy);
          break;

        case MulOp::Div:
          emitByType<bc::BinopFDiv, bc::BinopSdiv, bc::BinopUdiv>(opTy);
          break;

        case MulOp::Mod:
          emitByType<bc::BinopSmod, bc::BinopUmod>(opTy);
          break;
      }

      curTy = opTy;
    }
  }

  void operator()(const UnaryExpr& expr) {
    (*this)(expr.primary);
    for (const auto& op : expr.ops) {
      switch (op) {
        case UnaryOp::BitNot:
          emitCode(bc::BitNot{});
          break;

        case UnaryOp::Not:
          emitCode(bc::Not{});
          break;

        case UnaryOp::Neg:
          emitByTypeF<bc::FNeg, bc::Neg>(expr.resolvedType);
          break;
      }
    }
  }

  void operator()(const PrimaryExpr& expr) { visitVariant(expr); }

  void operator()(const Call& call) {
    for (const auto& finfo : functions | std::views::reverse) {
      auto realIdent = finfo.ident.substr(0, finfo.ident.find("#"));

      if (realIdent == call.ident.ident) {
        for (const auto& x : finfo.usedFromOutside)
          emitCode(bc::LdLoc{frames.back().locals[x]});

        for (size_t i = 0; i < call.args.size(); i++) {
          auto lab = allocateLabel("next");
          if ((*this)(call.args[i], lab)) emitCode(bc::Label{lab});
        }

        emitCode(bc::Call{finfo.ident, finfo.returnsValue,
                          call.args.size() + finfo.usedFromOutside.size()});
        return;
      }
    }
  }

  void operator()(const Subscript& sub) {
    (*this)(sub.expr);
    (*this)(*sub.index);
    emitCode(bc::Elem{});
  }

  void operator()(const InParens& expr) { (*this)(*expr.expr); }

  void operator()(const ArrayLit& lit) {
    emitCode(bc::Const{lit.elements.size()});
    emitCode(bc::Array{});
    for (size_t i = 0; i < lit.elements.size(); i++) {
      emitCode(bc::Const{i});
      (*this)(lit.elements[i]);
      emitCode(bc::Sta{});
    }
  }

  void operator()(const ArrayAlloc& alloc) {
    (*this)(*alloc.size);
    emitCode(bc::Array{});
  }

  void operator()(const Literal& lit) {
    std::visit(
        [&](const auto& inner) {
          using T = std::decay_t<decltype(inner)>;
          if constexpr (std::is_same_v<T, Skib>) {
          } else if constexpr (std::is_same_v<T, True>)
            emitCode(bc::Const{1});
          else if constexpr (std::is_same_v<T, False>)
            emitCode(bc::Const{0});
          else if constexpr (std::is_same_v<T, FloatLit>)
            emitCode(
                bc::Const{std::bit_cast<std::uint64_t>(inner.value), true});
          else
            emitCode(bc::Const{static_cast<std::uint64_t>(inner.value)});
        },
        lit);
  }

  void operator()(const Ident& ident) {
    if (!frames.empty()) {
      if (auto index = frames.back().locals.find(ident.ident);
          index != frames.back().locals.end()) {
        emitCode(bc::LdLoc{index->second});
        return;
      }
    }
    emitCode(bc::LdGlo{globals.at(ident.ident)});
  }

  void operator()(const Linear2Rgb& l2r) {
    auto lab = allocateLabel("label");
    if ((*this)(*l2r.expr, lab)) emitCode(bc::Label{lab});
    emitCode(bc::Linear2Rgb{});
  }

  void operator()(const Rgb2Linear& r2l) {
    auto lab = allocateLabel("label");
    if ((*this)(*r2l.expr, lab)) emitCode(bc::Label{lab});
    emitCode(bc::Rgb2Linear{});
  }

  bool operator()(const Expr& expr, string_view next = {}) {
    if (expr.binds.empty()) return false;

    for (size_t i = 0; i < expr.binds.size() - 1; i++) {
      auto lab = allocateLabel("next");
      if (emitVarArg(expr.binds[i], lab)) {
        emitCode(bc::Label{std::move(lab)});
      }
    }

    if (!next.empty()) return emitVarArg(expr.binds.back(), next);

    auto lastLab = allocateLabel("next");
    if (emitVarArg(expr.binds.back(), lastLab)) {
      emitCode(bc::Label{std::move(lastLab)});
    }

    return false;
  }

  void operator()(const MutExpr& mut) {
    (*this)(mut.subscript.expr);
    (*this)(*mut.subscript.index);
    (*this)(mut.value);
    emitCode(bc::Sta{});
    emitCode(bc::Drop{});
  }

  bool operator()(const Assignment& as, string_view next = {}) {
    auto stLab = allocateLabel("store");
    if ((*this)(as.expr, stLab)) emitCode(bc::Label{stLab});

    if (!frames.empty()) {
      auto& current = frames.back();
      current.locals[as.ident.ident] = current.locals.size();
      emitCode(bc::StLoc{current.locals.size() - 1});
      emitCode(bc::Drop{});
    } else {
      globals[as.ident.ident] = globals.size();
      emitCode(bc::StGlo{globals.size() - 1});
      emitCode(bc::Drop{});
    }
    if (as.next)
      return (*this)(*as.next, next);
    else
      return false;
  }

  void fetchUsedFromScope(const Expr& expr,
                          std::unordered_set<string_view>& bound,
                          std::unordered_set<string_view>& used) {
    auto addVar = [&](string_view name) {
      if (!bound.contains(name) && !globals.contains(name)) {
        used.insert(name);
      }
    };

    auto walk = [&](auto& self, const auto& node) -> void {
      using T = std::decay_t<decltype(node)>;

      if constexpr (std::is_same_v<T, Ident>) {
        addVar(node.ident);

      } else if constexpr (std::is_same_v<T, Subscript>) {
        addVar(node.expr.ident);
        if (node.index) fetchUsedFromScope(*node.index, bound, used);

      } else if constexpr (std::is_same_v<T, Call>) {
        for (const auto& arg : node.args) {
          fetchUsedFromScope(arg, bound, used);
        }
        for (const auto& finfo : functions | std::views::reverse) {
          auto realIdent =
              string_view(finfo.ident).substr(0, finfo.ident.find('#'));
          if (realIdent == node.ident.ident) {
            for (string_view cap : finfo.usedFromOutside) {
              addVar(cap);
            }
            break;
          }
        }

      } else if constexpr (std::is_same_v<T, InParens> ||
                           std::is_same_v<T, Linear2Rgb> ||
                           std::is_same_v<T, Rgb2Linear>) {
        if (node.expr) fetchUsedFromScope(*node.expr, bound, used);

      } else if constexpr (std::is_same_v<T, ArrayLit>) {
        for (const auto& elem : node.elements) {
          fetchUsedFromScope(elem, bound, used);
        }

      } else if constexpr (std::is_same_v<T, ArrayAlloc>) {
        if (node.size) fetchUsedFromScope(*node.size, bound, used);

      } else if constexpr (std::is_same_v<T, IfExpr>) {
        if (node.cond) fetchUsedFromScope(*node.cond, bound, used);
        if (node.then) fetchUsedFromScope(*node.then, bound, used);
        if (node.els) fetchUsedFromScope(*node.els, bound, used);

      } else if constexpr (std::is_same_v<T, UnaryExpr>) {
        std::visit([&](const auto& p) { self(self, p); }, node.primary);

      } else if constexpr (std::is_same_v<T, ValueExpr>) {
        std::visit([&](const auto& v) { self(self, v); }, node.expr);

      } else if constexpr (requires {
                             node.left;
                             node.right;
                           }) {
        self(self, node.left);
        for (const auto& r : node.right) {
          if constexpr (requires { r.rhs; }) {
            self(self, r.rhs);
          } else {
            self(self, r);
          }
        }
      }
    };

    std::vector<string_view> addedInThisBlock;

    for (const auto& bind : expr.binds) {
      std::visit(
          [&](const auto& x) {
            using T = std::decay_t<decltype(x)>;

            if constexpr (std::is_same_v<T, ValueExpr>) {
              walk(walk, x);

            } else if constexpr (std::is_same_v<T, MutExpr>) {
              walk(walk, x.subscript);
              walk(walk, x.value);

            } else if constexpr (std::is_same_v<T, Assignment>) {
              walk(walk, x.expr);
              if (bound.insert(x.ident.ident).second) {
                addedInThisBlock.push_back(x.ident.ident);
              }
              if (x.next) fetchUsedFromScope(*x.next, bound, used);

            } else if constexpr (std::is_same_v<T, FuncDeclExpr>) {
              for (string_view cap : fetchUsedFromScope(x.decl)) {
                addVar(cap);
              }
              if (bound.insert(x.decl.ident.ident).second) {
                addedInThisBlock.push_back(x.decl.ident.ident);
              }
              if (x.next) fetchUsedFromScope(*x.next, bound, used);
            }
          },
          bind);
    }

    for (string_view name : addedInThisBlock) {
      bound.erase(name);
    }
  }

  std::vector<string_view> fetchUsedFromScope(const FuncDecl& func) {
    std::unordered_set<string_view> bound;
    for (const auto& param : func.paramList) {
      bound.insert(param.ident.ident);
    }
    std::unordered_set<string_view> used;
    if (func.expr) {
      fetchUsedFromScope(*func.expr, bound, used);
    }
    return std::vector<string_view>(used.begin(), used.end());
  }

  void operator()(const FuncDeclExpr& funcDecl) {
    auto func =
        FunctionInfo{&funcDecl.decl, allocateLabel(funcDecl.decl.ident.ident),
                     frames.size() - 1, fetchUsedFromScope(funcDecl.decl),
                     !std::holds_alternative<Skib>(funcDecl.decl.type)};

    functions.push_back(func);
    frames.back().innerFunctions++;
    compileFunc(func);
    if (funcDecl.next) (*this)(*funcDecl.next);
  }
};
