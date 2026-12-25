---
status: proposed
---

# TDL as the type system

How far TDL goes in the language's types: all the way, as the only way to declare a type, or as a strongly integrated partner that the language's own types map onto one to one.
I'm contemplating TDL as the type system, fully or by strong integration, since I like type files and gradual typing and dislike untyped by default ([gradual typing](../influences.md#gradual-typing), Ruby).
This is a proposal: it compares the two, recommends one, and decides nothing until I accept it.
It bears on [type system ideas](https://github.com/UnstoppableMango/lang/issues/103), [a Haskell-strength type system](https://github.com/UnstoppableMango/lang/issues/111), [emitting protobuf](https://github.com/UnstoppableMango/lang/issues/114), and [the paradigm](https://github.com/UnstoppableMango/lang/issues/99), and builds on ADR-0001.

## When it's needed

Nothing in tiers A and B declares a type: `Int`, `Bool`, `String`, and `Io` are prelude names (ADR-0004, ADR-0007, ADR-0009).
The first program that declares one is milestone 8, Records, so this can wait until tier C, though the paradigm grilling (#99) will want to know which way it leans.

## What TDL can and can't say

TDL describes data: newtypes, aliases, records, sum types (`enum`), generics with kinds, nominal classes with required fields and associated types, conditional instances, optionality, collections, units of measure, unevaluated constraints, and defaults.
No type is built in; a replaceable prelude declares them all.
It has no function types, no methods, no expressions, and by its first design commitment never will: "It has no behavior, expressions, control flow, or runtime."

So TDL can be every type declaration the language has for data, but never the whole type system: function signatures, closures (milestone 13), and anything an effect needs stay with the language.

## The running example

Milestone 10, the evaluator, is the first program where the choice shows.
Syntax past ADR-0009 is a placeholder here, since functions (#144) and pattern matching (#101) are open.

## Option 1: full, TDL declares every type

The language has no syntax for declaring a type.
Every named type lives in a `.tdl` type file beside the code, as RBS files sit beside Ruby; code only names them in annotations.

```tdl
// calc.tdl
package calc

enum Expr {
  Lit { value: Int }
  Neg { value: Expr }
  Add { lhs: Expr rhs: Expr }
}
```

```text
// calc.lang
fn eval(e: Expr): Int { /* match on e */ }
```

The prelude becomes a TDL prelude, `primitive Int`, `primitive Bool`, `primitive String`, `primitive Io`, which TDL's replaceable prelude already allows.
`unmangc` reads TDL's resolved model, either by running `tdl` or by reading the IR protobuf through tdl's Rust SDK, `tdl-plugin`, and checks code against it.

For:

- One way to declare a type, the principle of few ways to do one thing at its strongest.
- Every type the language declares is already a TDL model, so protobuf, SQL, TypeScript, and every other TDL backend read it with no extra step; #114's "proto as a build target" comes for free.
- Type files are the Ruby Like taken literally, and the construct model (ADR-0001) and users' types share one language.
- Sum types are sealed per package, which fits exhaustive matching (#101).

Against:

- TDL's rules become the language's, and some already disagree with accepted ADRs: an upper-case name is exported in TDL, but case carries no meaning here (ADR-0003); TDL ignores newlines, here a newline ends an item.
- TDL classes are nominal and hold fields only, where the influences (Go, OCaml, TypeScript) and #99 lean toward structural interfaces.
- Half the type system still lives in the language, function types and signatures, so "full" is really a split across two languages, unless TDL grows function types, which breaks its first commitment and which no other TDL backend can use.
- Constraints are unevaluated by design, so the language would have to give `where { min(1) }` a meaning, most likely a check that crashes, and entities, `owned`, and target blocks mean nothing to a running program.
- A small program needs two files and two syntaxes, and a type used once inside one function still needs a type file.
- The compiler depends on a Go binary, or on a TDL front end ported to Rust, and tier E's self-hosted compiler needs TDL rewritten in the language or kept as a dependency.
- `docs/spec.md` stops being the whole authority (ADR-0002): part of the language is TDL's spec at a pinned version, and a type feature waits on a TDL release.

## Option 2: strong integration, TDL as the boundary

The language declares its own types in its own syntax and owns their meaning, and its data declarations are designed as a lossless image of TDL's: every TDL declaration imports as a language type, and every language data type exports as a TDL one.

```text
// calc.lang
type Expr = Lit(Int) | Neg(Expr) | Add(Expr, Expr)
fn eval(e: Expr): Int { /* match on e */ }
```

```text
// another file, using a model that already exists
import "billing.tdl"
fn total(o: billing.Order): billing.Money { ... }
```

`unmangc --emit tdl` writes the TDL model of a package's data types, and from there every TDL backend reaches them; a type that can't cross, such as one holding a function, is a compile error at the boundary, not a silent loss, as tdl's own lossy reports work.

For:

- The language keeps its own rules: ADR-0003 stands, interfaces can be structural, and function types, closures, and effects sit beside data types in one checker.
- `docs/spec.md` stays the authority, and TDL is an interop surface the spec names, not a second spec.
- The construct model (ADR-0001) carries on unchanged.
- #114 is answered as a build target through TDL, and any domain model written in TDL is usable from code on day one.
- It can still become option 1: if the mapping is lossless, dropping the language's own declaration syntax later is a removal, while backing out of option 1 means designing that syntax after programs depend on its absence.

Against:

- Two ways to declare a data type, in the language or in an imported `.tdl` file, which the few-ways principle resists; the mitigation is that a `.tdl` import is for models shared across languages, not a second style for code.
- Every data feature has to have a TDL counterpart or be marked as not crossing, a mapping to keep in step as either language grows.
- Type files, the Ruby Like, aren't the default; they'd be a separate decision about signature files in the language's own syntax.
- It's less of "something new" than a general-purpose language whose types are a cross-language model by construction.

## Gradual typing is a separate question

Neither option decides whether code may leave types out.
ADR-0006 already infers a binding's type and keeps signatures explicit, so "typed by default, inferred inside bodies" holds under both, which keeps clear of the untyped-by-default Dislike.
An escape type at a seam, the `any` half of gradual typing, would be its own construct decision.

## Recommendation

Strong integration, option 2, with the lossless mapping as a hard rule rather than a goal.
TDL is built to be behavior-free, so making it the whole type system either splits the types across two languages or bends TDL away from its design; option 2 gets most of option 1's reach, every TDL backend and every TDL model, without either.

## Questions to settle

1. Full or strong integration.
1. If strong, both directions (import `.tdl` and emit TDL) or one; the recommendation is both.
1. Whether the language's prelude is itself a TDL file, which works under either option.
1. Whether a type file in the language's own syntax is wanted, to keep the Ruby Like under option 2.
