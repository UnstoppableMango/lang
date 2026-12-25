---
status: accepted
---

# TDL as the type system's boundary

The language declares its own types, in its own syntax, and owns what they mean; its data declarations are a lossless image of TDL's, so TDL is how its types reach other languages.
I like type files and gradual typing and dislike untyped by default ([gradual typing](../influences.md#gradual-typing), Ruby), and I weighed making TDL the whole type system before choosing this strong integration.
It bears on [type system ideas](https://github.com/UnstoppableMango/lang/issues/103), [a Haskell-strength type system](https://github.com/UnstoppableMango/lang/issues/111), [emitting protobuf](https://github.com/UnstoppableMango/lang/issues/114), and [the paradigm](https://github.com/UnstoppableMango/lang/issues/99), and builds on ADR-0001.

## Lossless, as a rule

Every TDL declaration can be used as a language type, and every language data type can be written as a TDL one.
A type that can't cross, such as one holding a function, is a compile error where it crosses, never a silent loss.
Syntax past ADR-0009 is a placeholder here, since functions (#144) and pattern matching (#101) are open:

```text
type Expr = Lit(Int) | Neg(Expr) | Add(Expr, Expr)
fn eval(e: Expr): Int { /* match on e */ }
```

`Expr` is a TDL `enum` with three variants, and `eval` stays on the language side.

## Why not TDL for every type

TDL describes data only and, by its first design commitment, has no behavior, so it has no function types.
Making it the only way to declare a type would split the type system across two languages, or bend TDL away from its design.
It would also bring rules that disagree with accepted ADRs: TDL exports a name by its case, where case carries no meaning here (ADR-0003), and part of the language would live in TDL's spec rather than `docs/spec.md` (ADR-0002).
TDL's classes are nominal and hold fields only, where the influences and #99 lean toward structural interfaces.
Its constraints are unevaluated, and entities, `owned`, and target blocks mean nothing to a running program.
If the mapping holds, dropping the language's own declaration syntax later stays possible; the reverse would not be.

## What this gives up

There are two ways to write a data type, in the language or in an imported `.tdl` file, which the principle of few ways to do one thing resists; an imported `.tdl` file is for a model shared across languages, not a second style for code.
Every data feature needs a TDL counterpart or a rule that it doesn't cross.
Type files are not the default.

## Gradual typing is separate

This decides nothing about leaving types out.
ADR-0006 already infers a binding's type and keeps signatures explicit; an escape type such as `any` would be its own construct decision.

## Not yet decided

Nothing in tiers A and B declares a type, so no spec requirement lands with this record; milestone 8, Records, is the first that needs one, and settles:

1. Whether code both imports `.tdl` models and emits TDL, or only one of them.
1. Whether the language's prelude is itself a TDL file.
1. Whether a type file in the language's own syntax is wanted.
