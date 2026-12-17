---
status: accepted
---

# Program shape and printing

Where a program starts and how it prints a line.
This is a construct decision for milestone 1 and answers [Decide the program shape and how output is printed](https://github.com/UnstoppableMango/lang/issues/137).
The requirements are in the spec's Programs section; this record keeps the why.

## A program is declarations, and `main` runs it

A source file holds only declarations, and running the program calls the function named `main`.
No `main`, or more than one, is a compile error.
Draws on Zig's Like, "juicy main", which the sketches' starting mix (#134) chose over top-level statements.

Today's `hack/hello.lang` runs top-level statements, as scripts do; that gives way to this when milestone 1 retires `hack/`.
A script with a `#!` line still works: it holds a `main` like any other program.

## The minimal function declaration

Milestone 1 needs one function before the functions decision lands, so this record settles the smallest form: `fn main(io: Io) { ... }`, a parameter written `name: Type` and a body in braces.
The functions decision extends it with return types, other parameters, and the `= expr` short form, and may supersede it.
`fn` starts an item, so it is the first reserved keyword (ADR-0003).

## `main` is handed one `Io`

`main` takes one parameter of type `Io`, which holds the program's I/O.
Zig hands `main` one value holding its allocator, arguments, and environment, and one value keeps `main`'s signature stable as capabilities join it.
At milestone 1 `Io` reaches standard output only; arguments, the environment, and standard input join when a milestone needs them.

## `print(io, text)`

`print(io, "Hello, World!")` writes the string and a newline to standard output.
`print` is an ordinary function taking the `Io` first, not a keyword, since the starting mix made it one.
Method call syntax is out of scope until tier C; if it arrives, `io.print(...)` falls out of it, and a later `|>` pipes into the first argument as in Elixir.
Every milestone prints whole lines, so `print` ends one; a variant without the newline waits for a program that needs it.
Printing values other than strings is left to [Decide how non-string values are printed](https://github.com/UnstoppableMango/lang/issues/145).

`print` and `Io` are always in scope as ordinary names, neither a keyword, until a modules decision says where they live.

## `main` returns nothing

`print` returns no meaningful value, and `main` declares no return type; a program that reaches the end of `main` exits with status 0.
Exit codes wait for errors as values (tier D), and the functions decision names the empty value.

## Provisional stand: purity

> **Provisional stand** on purity (#103's purity-in-types bullet): a function can perform I/O only when it is handed the `Io` value, and nothing else reaches it; effects are not part of a function's type.
> The decision on purity in types confirms or replaces this.

Capability passing falls out of juicy main with no extra machinery: there is no global standard output, so a function that never receives `Io` cannot print.
It draws on the Likes for purity tracked in the type (Haskell, Koka, Unison) only as far as the signature shows an `Io` parameter; whether the type system tracks it further is left open.

One direction I want to explore later, not now: whether a function that accepts `Io` must also return one, threading it through as Clean's uniqueness types and Haskell's world-passing do.
Until then, `print` returns nothing and `Io` is not threaded.

## The rest

- `CONTEXT.md` gains nothing; the spec defines `main` and `Io`.
