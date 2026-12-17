---
status: accepted
---

# Bindings

How a name is bound to a value inside a function body: its spelling, its scope, and what it may not do yet.
This is a construct decision for milestone 2 and answers [Decide bindings](https://github.com/UnstoppableMango/lang/issues/139), and with it the local-inference bullet of #103 for bindings.
The requirements are in the spec's Bindings section; this record keeps the why.

## `x := e`, with no keyword

A binding is written `x := 6 * 7`, as in Go, and I'm keeping it until there's a good reason not to.
`let x = e` was the recommendation, since today's compiler and the ML family use it; `:=` was my pick over it.
No keyword is reserved, so the spec's reserved list stays `fn` alone.

## The annotation sits between the colon and the equals sign

An annotated binding is written `x: Int = 6 * 7`, as in Odin: `:=` is `: Type =` with the type left out.
That makes both forms one rule, and `name: Type` reads the same on a binding as on a parameter (ADR-0004).
The alternative, `x: Int := e`, kept `:=` in every binding but made the annotated form a second rule.
`:=` is one token, so `x : = e` is an error.

Without an annotation the type is inferred from the value.
That answers #103's local-inference bullet for bindings: signatures stay explicit and inference stays inside bodies.

## Only in a body, scoped to the end of its block

A binding may appear only inside a function body; a program's top level holds declarations, and the only declaration so far is `fn` (ADR-0004).
A top-level constant waits for a milestone that needs one.

A binding is in scope from the item after it to the end of the enclosing block.
Using a name before its binding is an error, so `x := x + 1` reads an outer `x`.

## Immutable, with no `mut` yet

Every binding is immutable, so `x = e` assigns, and assigning is an error.
Immutable by default is a Like (Rust, OCaml, F#, Nix, Elm).
No tier A or B program needs mutation unless [Decide whether FizzBuzz loops or recurses](https://github.com/UnstoppableMango/lang/issues/146) picks a loop, and that ticket brings mutation in if it does; `mut` is not reserved.

## Shadowing, even in the same block

A binding may reuse a name already bound, in the same block or an enclosing one, as in Rust.
With nothing mutable, shadowing is how a value is updated without inventing `x1` and `x2`.
This departs from Go on purpose: Go rejects a second `x :=` in the same scope.

## An item, binding one name

A binding is an item and yields no value; #104's "expressions where possible" still holds for `if` and blocks.
Its left side is one identifier: patterns and `_` wait for pattern matching (#101).

## The compiler follows in milestone 2

Today's compiler spells a binding `let x = e`; the Slice for milestone 2 brings it in line with the spec.
`CONTEXT.md` gains **Binding**.
