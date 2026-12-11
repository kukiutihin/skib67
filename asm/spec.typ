#set page(
  paper: "a4",
  margin: (top: 2.2cm, bottom: 2.2cm, left: 2.0cm, right: 2.0cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: luma(110), style: "italic")
      SkibASM Instruction Set Architecture — Formal Specification
      #h(1fr)
      #counter(page).display()
      #v(-6pt)
      #line(length: 100%, stroke: 0.4pt + luma(180))
    ]
  },
  footer: context {
    if counter(page).get().first() == 1 [
      #align(center, text(size: 8.5pt, fill: luma(110), counter(page).display()))
    ]
  },
)

#set text(font: "New Computer Modern", size: 10pt, lang: "en")
#set par(justify: true, leading: 0.62em)

#set heading(numbering: "1.1")
#show heading.where(level: 1): it => {
  v(1.2em, weak: true)
  block(below: 0.6em)[
    #set text(size: 12pt, weight: "bold")
    #it
  ]
}
#show heading.where(level: 2): it => {
  v(0.9em, weak: true)
  block(below: 0.45em)[
    #set text(size: 10.5pt, weight: "bold")
    #it
  ]
}

#let nt(name) = emph(name)
#let kw(tok) = text(font: "New Computer Modern Mono", weight: "bold", size: 9pt, tok)
#let mono(tok) = text(font: "New Computer Modern Mono", size: 8.5pt, tok)
#let meta(sym) = text(fill: luma(90), sym)
#let alt = [#h(0.25em) #meta("|") #h(0.25em)]
#let grp(body) = [#meta("(")#body#meta(")")]

#let spec-table(caption: none, cols: (15%, 37%, 48%), headers: (), ..rows) = {
  block(breakable: true, width: 100%, above: 0.6em, below: 0.8em)[
    #if caption != none [
      #text(size: 8.5pt, weight: "bold", fill: luma(70), upper(caption))
      #v(-4pt)
    ]
    #line(length: 100%, stroke: 0.75pt + black)
    #v(-4pt)
    #table(
      columns: cols,
      stroke: none,
      row-gutter: 4pt,
      inset: (x: 4pt, y: 2.8pt),
      align: (left, left, left),
      table.header(
        ..headers.map(h => text(size: 8.5pt, weight: "bold", fill: luma(60), h)),
        table.hline(stroke: 0.4pt + luma(170)),
      ),
      ..rows.pos().flatten()
    )
    #v(-6pt)
    #line(length: 100%, stroke: 0.75pt + black)
  ]
}

#let op(mnemonic, operands, semantics) = (kw(mnemonic), operands, semantics)

#align(center)[
  #text(size: 17pt, weight: "bold")[The SkibASM Instruction Set Architecture]
  #v(2pt)
]

#v(0.6em)
#line(length: 100%, stroke: 0.5pt + luma(160))
#v(0.3em)

#pad(x: 1.5em)[
  #text(size: 9pt)[
    *Abstract.* This document specifies *SkibASM*, a 64-bit, register-based virtual instruction set architecture.
  ]
]

#v(0.3em)
#line(length: 100%, stroke: 0.5pt + luma(160))

#v(0.6em)
= Machine Model and Operands
#v(0.3em)

The SkibASM abstract machine consists of a flat register file and a single byte-addressed global memory space:
#spec-table(
  cols: (18%, 24%, 58%),
  headers: ("Operand", "Syntax", "Description"),
  (nt("Reg"), mono("r0, r1, ..., r16"), [64-bit register.]),
  (nt("Rel"), mono("(addr)"), [64-bit word at `base + addr` in global memory, `base` is a frame begin address.]),
  (nt("Mem"), mono("[addr]"), [64-bit word at absolute byte address `addr` in global memory.]),
  (nt("Imm"), mono("val"), [64-bit integer or IEEE-754 float immediate.]),
)

#v(0.6em)
= Instruction Set
#v(0.3em)

== Data Movement and Memory

#spec-table(
  cols: (14%, 38%, 48%),
  headers: ("Mnemonic", "Operands", "Semantics"),
  op("mov", [#grp[#nt("Reg") #alt #nt("Rel") #alt #nt("Mem")],
  \ #grp[#nt("Reg") #alt #nt("Rel") #alt #nt("Mem") #alt #nt("Imm")] #v(4pt)], [Copies 64-bit word from `src` into `dst`.]),

  op("alc", [#nt("Reg"), #nt("Reg")], [Allocates `size` zero-initialized bytes in global memory; writes the absolute base address to `dst`.]),
  op("ld", [#nt("Reg"), #nt("Reg")], [Loads 64-bit word from absolute global memory address `addr` into `dst`.]),
  op("st", [#nt("Reg"), #nt("Reg")], [Stores 64-bit word `val` to absolute global memory address `addr`.]),
)

== Integer and Bitwise Arithmetic

Binary instructions take three operands (`dst`, `lhs`, `rhs`) and write the result to `dst`. Integer arithmetic wraps modulo $2^64$.

#spec-table(
  cols: (14%, 40%, 46%),
  headers: ("Mnemonic", "Operands", "Semantics"),
  op("add", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [`dst = lhs + rhs`]),
  op("sub", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [`dst = lhs - rhs`]),
  op("mul", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [`dst = lhs * rhs`]),
  op("sdiv", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Signed 64-bit quotient: `(i64)lhs / (i64)rhs`.]),
  op("smod", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Signed 64-bit remainder: `(i64)lhs % (i64)rhs`.]),
  op("udiv", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Unsigned 64-bit quotient: `(u64)lhs / (u64)rhs`.]),
  op("umod", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Unsigned 64-bit remainder: `(u64)lhs % (u64)rhs`.]),
  op("and", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Bitwise AND: `lhs & rhs`.]),
  op("or", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Bitwise OR: `lhs | rhs`.]),
  op("xor", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Bitwise XOR: `lhs ^ rhs`.]),
  op("shl", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Logical left shift: `lhs << rhs`.]),
  op("sshr", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Arithmetic right shift: `(i64)lhs >> rhs`.]),
  op("ushr", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Logical right shift: `(u64)lhs >> rhs`.]),
)

== Floating-Point Arithmetic

Operands are interpreted as IEEE-754 `double` (`f64`) values.

#spec-table(
  cols: (14%, 40%, 46%),
  headers: ("Mnemonic", "Operands", "Semantics"),
  op("fadd", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [`dst = (f64)lhs + (f64)rhs`]),
  op("fsub", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [`dst = (f64)lhs - (f64)rhs`]),
  op("fmul", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [`dst = (f64)lhs * (f64)rhs`]),
  op("fdiv", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [`dst = (f64)lhs / (f64)rhs`]),
)

== Comparisons

All comparison instructions write `1` (`true`) or `0` (`false`) to `dst`.

#spec-table(
  cols: (16%, 40%, 44%),
  headers: ("Mnemonic", "Operands", "Semantics"),
  op("eq / ne", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Integer equality / inequality (`==`, `!=`).]),
  op("slt / sle", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Signed integer `<` / `<=`.]),
  op("sgt / sge", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Signed integer `>` / `>=`.]),
  op("ult / ule", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Unsigned integer `<` / `<=`.]),
  op("ugt / uge", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [Unsigned integer `>` / `>=`.]),
  op("feq / fne", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [IEEE-754 `f64` equality / inequality (`==`, `!=`).]),
  op("flt / fle", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [IEEE-754 `f64` `<` / `<=`.]),
  op("fgt / fge", [#nt("Reg"), #grp[#nt("Reg") #alt #nt("Imm")], #grp[#nt("Reg") #alt #nt("Imm")]], [IEEE-754 `f64` `>` / `>=`.]),
)

== Unary, Conversion, and Color Operations

Unary instructions modify their register operand in place.

#spec-table(
  cols: (16%, 20%, 64%),
  headers: ("Mnemonic", "Operands", "Semantics"),
  op("neg", [#nt("Reg")], [Two's-complement negation: `reg = -(i64)reg`.]),
  op("fneg", [#nt("Reg")], [IEEE-754 negation: `reg = -(f64)reg`.]),
  op("not", [#nt("Reg")], [Logical negation: `reg = (reg == 0) ? 1 : 0`.]),
  op("bnot", [#nt("Reg")], [Bitwise complement: `reg = ~reg`.]),
  op("i2fp", [#nt("Reg")], [Converts signed `i64` to `f64` in place.]),
  op("ui2fp", [#nt("Reg")], [Converts unsigned `u64` to `f64` in place.]),
  op("r2l", [#nt("Reg")], [Converts 8-bit sRGB channel (`u64`) to linear `f64`.]),
  op("l2r", [#nt("Reg")], [Converts linear `f64` to 8-bit sRGB channel (`u64`).]),
)

== Labels and Control Flow

A label has the form `name:` and marks a branch or function entry target.

#spec-table(
  cols: (16%, 26%, 58%),
  headers: ("Mnemonic", "Operands", "Semantics"),
  op("name:", [—], [Declares a target label `name`.]),
  op("jmp", [#nt("label")], [Unconditional jump to `label`.]),
  op("cjmpz", [#nt("Reg"), #nt("label")], [Jumps to `label` if `cond == 0`; otherwise falls through.]),
  op("cjmpnz", [#nt("Reg"), #nt("label")], [Jumps to `label` if `cond != 0`; otherwise falls through.]),
  op("call", [#nt("Rel"), #nt("label")], [Invokes `label` with callee base address set to caller's `base + start`.]),
  op("ret", [—], [Restores caller base address and returns to the instruction after `call`.]),
)

#v(0.6em)
= Arrays and Dynamic Allocation
#v(0.3em)

Arrays reside directly in global memory. Executing `alc dst size` allocates a contiguous `size`-byte zero-initialized block in global memory and writes its absolute starting address into `dst`. Array elements are accessed by computing the element's absolute address (`base + index * 8`) and dereferencing it via `ld` or `st`.

#v(0.6em)
= Calling Convention
#v(0.3em)

- *Entry Point.* Execution begins at the #mono("main") function. The initial frame base address of #mono("main") is always the first address immediately following the last global address.
- *Argument Passing.* Prior to `call (start) target`, the caller places all arguments sequentially in global memory starting at `(start)`. Argument `0` must be located at `(start)` (which becomes `(0)` in the callee), argument `1` at `(start + 8)` (`(8)` in the callee), and so on.
- *Base Address Transfer.* `call (start) target` shifts the dynamic base address to `caller_base + start`. `ret` restores the previous base address and resumes execution after `call`.
- *Return Values.* Functions returning a value place the result in #mono("r14") before executing #kw("ret").
