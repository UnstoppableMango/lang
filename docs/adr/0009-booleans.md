---
status: accepted
---

# Booleans

What the boolean type is called, how its values are written, and how the logical operators are spelled and evaluated.
This is a construct decision for milestones 3 and 4 and answers [Decide booleans](https://github.com/UnstoppableMango/lang/issues/142).
The requirements are in the spec's Booleans section; this record keeps the why.
ADR-0008 already places the logical operators in the precedence table, forbids mixing conjunction and disjunction without parentheses, and rules out implicit conversions; this record keeps all three.
How a `Bool` is printed is [Decide how non-string values are printed](https://github.com/UnstoppableMango/lang/issues/145)'s.

## `Bool`, with `true` and `false`

`Bool` matches the short names `Int`, `String`, and `Io`, and like them it is a name in scope rather than a keyword.
`true` and `false` can start an expression, so ADR-0003's rule reserves them, unlike Go, where `true := 0` compiles.

## `&&`, `||`, and `!`

I picked symbols over the words `and`, `or`, and `not`.
They are what most programmers already read, and `!` pairs with `!=`, which ADR-0008 chose, so negation is spelled one way everywhere.
No influence covers this.

Symbols also settle two things words would have opened.
They are tokens, so nothing about them is reserved or contextual.
And `!` stays where ADR-0008 put logical negation, binding as tightly as `-`, so `!a = b` is `(!a) = b`, the reading C, Rust, and Go share; with the word `not`, that reading would have invited the misread `not (a = b)`.
By ADR-0003, a line starting with `&&` or `||` continues the item above it, and one starting with `!` begins a new item.

## Both short-circuit

`a && b` evaluates `b` only when `a` is true, and `a || b` only when `a` is false, as in every mainstream language.
It already matters under the purity stand, because a skipped right side cannot crash: `d != 0 && n / d > 1` is safe.

## `Bool` only, with no ordering and no single-character forms

The operands are `Bool`s and nothing converts to one, as ADR-0008 says; `!0` is a compile error.
`Bool` has `=` and `!=` but no ordering, since `false < true` answers nothing a program asks.
There is no `xor`, since `!=` on two `Bool`s is one, and no non-short-circuit `&` or `|` as in Rust; `&`, `|`, and `^` stay free for a later decision, such as bitwise operators.

## The compiler follows in milestone 3

Today's compiler has no booleans; the Slice for milestone 3 adds the type, the literals, and the operators.
`CONTEXT.md` gains nothing: boolean and short-circuit carry their usual meanings.
