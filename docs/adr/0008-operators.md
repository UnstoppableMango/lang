---
status: accepted
---

# Operators

Which arithmetic and comparison operators exist, how tightly each binds, and what converts implicitly.
This is a construct decision for milestones 2 and 3 and answers [Decide operators and precedence](https://github.com/UnstoppableMango/lang/issues/141), and with it the implicit-conversions bullet of #104.
The requirements are in the spec's Operators section; this record keeps the why.
What `/` and `%` compute is ADR-0007's, and how the logical operators are spelled and whether they short-circuit is [Decide booleans](https://github.com/UnstoppableMango/lang/issues/142)'s; this record only places them in the precedence table.

## Where operators are headed

Long term, an operator should work on any operand with the right trait: Go's `comparable` for `=` and `!=`, C#'s `INumber<T>` for arithmetic, and something like an `ordered` trait for `<`.
Traits, or properties of a type, should also give what implicit conversion gives elsewhere, without converting anything behind the reader's back.
There are no traits yet, so tiers A and B fix the operand types to `Int` and `Bool`; a later ADR that brings traits supersedes those lines.
The direction is recorded as two Likes in `docs/influences.md` and as the idea [Operators dispatch on traits of their operands](https://github.com/UnstoppableMango/lang/issues/223).

## Arithmetic: `+ - * / %` and unary `-`

These are the operators the tier A and B programs use, on `Int` only.
There is no unary `+`, no exponent, and no bitwise operator until a program needs one.
`+` does not join strings: FizzBuzz prints `"FizzBuzz"` as one literal, and joining strings waits for the Strings milestone, where interpolation is a candidate.

## Equality is `=`

Nothing assigns: bindings are written `:=` and are immutable (ADR-0006), so `=` is free, and equality takes it, as in the ML family, F#, and SQL.
That is my pick over the recommended `==`.
The misread assignment that `=` invites elsewhere is closed off another way: an equality written as an item discards its value, so `x = 1` alone on a line is a compile error pointing at `:=`.
Whether any discarded value is an error is [Decide functions](https://github.com/UnstoppableMango/lang/issues/144)'s.
In `x: Bool = a = b`, the first `=` belongs to the binding and the second is equality; that reads well enough to stay legal.

## Inequality is `!=`, not `<>`

`<>` pairs with `=` in ML, F#, Pascal, and SQL, but `<` and `>` are the likeliest brackets for generics, as in TDL and C#, where `<>` is an empty argument list and `a<>b` reads badly beside `List<Int>`.
`!=` reads as "not equal" to nearly everyone, whatever the booleans decision spells negation, as in Python.

## Precedence reads the way people expect

Prefix operators, then `* / %`, then `+ -`, then comparisons, then conjunction, then disjunction: the order Rust, Go, Swift, and Python share, so `a + b * c < d and e` needs no parentheses.
The reading should always be intuitive, and where it is not, the grammar asks for parentheses instead of picking a winner.

## Comparisons do not chain, yet

`a < b < c` is a compile error, as in Rust and Swift; in C it compiles and means something else, and in Python it means `a < b and b < c`.
I'd like to explore chaining later, and allowing it then breaks no program, while taking it away would.
The idea [Comparison chaining](https://github.com/UnstoppableMango/lang/issues/224) holds it.

## Conjunction and disjunction do not mix without parentheses

`a or b and c` is a classic misread, so mixing the two without parentheses is a compile error, as in Carbon.
The README asks for a footgun removed rather than documented, and the rule can be relaxed later without breaking a program.

## No implicit conversions

None, as in Go and against C's many: a `Bool` is not a number and an `Int` is not a condition.
Traits are the intended way to get what conversions would give (see the first section).

## A fixed set of operators

A program cannot define operators or overload them yet.
Kotlin's named operator functions are a Like, and user-defined types in tier C are the place to explore it; `|>` stays outside this map, as the map records.

## The compiler follows in milestones 2 and 3

Today's compiler has `+ - * /` only; the Slice for milestone 2 adds `%` and unary `-`, and the Slice for milestone 3 adds comparisons and the two compile errors.
`CONTEXT.md` gains nothing: operator, precedence, and associativity are ordinary words.
