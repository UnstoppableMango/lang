---
status: accepted
---

# Integers

Which integers exist, how a literal is written, and what overflow, division by zero, and `%` on negative operands do.
This is a construct decision for milestones 2 and 7 and answers [Decide integers](https://github.com/UnstoppableMango/lang/issues/140).
The requirements are in the spec's Integers section; this record keeps the why.
Operators, their precedence, unary minus, and conversions are [Decide operators and precedence](https://github.com/UnstoppableMango/lang/issues/141)'s.
The prior art is in [Research integer semantics in prior art](https://github.com/UnstoppableMango/lang/issues/135).

## One type, `Int`, 64 bits everywhere

Tiers A and B need one integer, so there is one: `Int`, signed and 64 bits on every platform, the width today's compiler already uses.
It is not word-sized as Swift's `Int` is, so a program means the same thing on every target.
Sized and unsigned types wait for a program that needs them.
`Int` is a name in scope and not a keyword, as `String` is (ADR-0005).

## Decimal literals, with `_` and no leading zero

A literal is decimal digits, which `_` may separate (`1_000_000`), as in Rust, Go, and Zig.
A leading zero is an error, so `017` never reads as C's octal; `0x`, `0b`, and `0o` wait for a program that needs them.
`-` is an operator, so a literal is never negative and a literal above the maximum is an error.
The minimum value cannot be written as one literal; Rust's special case for a negated literal is left out, since no tier A or B program needs that value.

## Overflow is never silent

The README says a real bug is a compile error, and documenting a footgun does not remove it.
Go and OCaml wrap silently, and Rust and Zig check only in builds that ask for it.
Swift checks in every build, and so does this: there are no build modes that turn the checks off.
Where the compiler can see an overflow it is a compile error; anywhere else the program crashes.
Division by zero, and the minimum value divided by -1, follow the same rule, and LLVM leaves both undefined, so the compiler emits a check before every division unless the divisor is a constant other than 0 and -1, since a runtime dividend divided by a constant -1 can still be the minimum value.
Wrapping or saturating arithmetic can join later as an opt-in function or operator, when a program needs one.

The Checked integer overflow feature has no like or dislike yet, so no influence covers this; the principle above guides it.

## Euclidean `/` and `%`

Rust, Go, OCaml, Swift, and LLVM's `srem` give `%` the dividend's sign, so `-7 % 2 == -1` and `x % 2 == 1` is false for odd negative `x`.
That is a footgun, and the README's principle asks for it removed rather than documented.
Euclidean division removes it: `a % b` is never negative, and `/` matches it, so `a == b * (a / b) + a % b` still holds.
It costs a compare and a select after `sdiv` and `srem`.
Zig instead refuses plain `/` and `%` on operands not known to be non-negative, which needs types that know a value's sign; there are none.
No influence covers this either.

## What the compiler must catch

A spec that says only "where the compiler can see it" lets two compilers accept different programs, so the spec names constant expressions: literals, operators, and bindings of constant expressions.
Every one is evaluated, even in code that never runs, as Rust's deny-by-default lints do, and nothing else must be caught at compile time.
Bindings are immutable (ADR-0006), so a binding of a constant expression is constant wherever it is read.

## A crash

At runtime the program crashes: it stops at once, writes a message naming the error and its line to standard error, and exits non-zero.
Nothing unwinds and nothing recovers, so "panic", which suggests both, is avoided; error handling waits for tier D.
The language spec fixes only that much, and the compiler spec gives the message and the status.

## The compiler follows in milestone 2

Today's compiler evaluates every operand at compile time, has no `%`, and lets a constant `+`, `-`, or `*` wrap silently; the Slice for milestone 2 adds compile errors for overflow in constant expressions, runtime checks, Euclidean division, and literal separators.
`CONTEXT.md` gains **Crash**.
