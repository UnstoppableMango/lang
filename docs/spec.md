# The language spec

The authority on what the language is (ADR-0002).
A requirement lands here with the construct decision ADR that accepts it; the ADR keeps the why.

The compiler builds `hack/hello.lang` ahead of this spec, which ADR-0002 allows until tier B.

Every sentence here is a requirement, except in a note marked **Gap** or **Conflict**.
A Gap names a question the accepted decisions leave open, and a Conflict names two rules that disagree; each names the decision or issue that settles it.
A note marked **Provisional stand** is a requirement for now, which a foundational decision confirms or replaces.

## Not yet specified

These parts of tiers A and B wait on open construct decisions, and the spec says nothing about them yet:

- functions other than `main`, calls, return values, and whether a discarded value is an error: [#144](https://github.com/UnstoppableMango/lang/issues/144);
- `if` and `else`: [#143](https://github.com/UnstoppableMango/lang/issues/143);
- printing an `Int` or a `Bool`: [#145](https://github.com/UnstoppableMango/lang/issues/145);
- repetition, by a loop or by recursion: [#146](https://github.com/UnstoppableMango/lang/issues/146).

The foundational decisions, paradigm (#99), compilation model (#98), memory strategy (#97), concurrency (#100), and pattern matching (#101), are open, and none is presumed here beyond the one provisional stand under Programs.

## Lexical structure

ADR-0003.

### Source text

A source file is UTF-8 and holds ASCII outside comments and string literals.
A byte order mark is an error.
A line ends at LF or at CRLF.

### Whitespace

Spaces and tabs separate tokens and mean nothing else; indentation is never significant.

### Comments

A comment starts with `//` and runs to the end of the line.
A first line starting with `#!` is a comment.
There are no block comments.

### Items and lines

A program is a sequence of items, and a newline ends the item on its line, except where the item continues onto the next line:

- the line ends unfinished: inside an open bracket, or after a binary operator or a comma;
- the next line starts with an operator that cannot begin an expression.

A line that starts with a token which can begin an expression, such as `-` or `(`, starts a new item.
Two items on one line are an error; there is no separator token.
Blank lines and lines holding only a comment end nothing and start nothing.

> **Conflict:** a function body is written in braces, and a newline inside an open bracket never ends an item, so every item in a multi-line body would run into the next.
> The rules also disagree on a line inside parentheses that starts with `-`: open-bracket says it continues, starts-an-expression says it starts a new item.
> ADR-0003 likely means `(` and `[` by brackets, with a brace block restarting the newline rule, but no decision says which brackets count.
> Settles with: an amendment to ADR-0003, or #144.

> **Gap:** "item" is not defined.
> Programs calls a program a sequence of declarations, and Bindings calls a binding an item, so an item seems to be a declaration at the top level and a binding or an expression in a body, and a `fn` item holds the items of its body.
> Whether a body may sit on the `fn` line, `fn main(io: Io) { print(io, "x") }`, or is two items on one line, is open.
> Nor do the rules say whether a line ending in `:=`, or in a binding's `=`, is unfinished, since neither is a binary operator.
> Settles with: #144, or an amendment to ADR-0003.

### Identifiers

An identifier starts with an ASCII letter or `_`, followed by any number of ASCII letters, digits, and `_`.
Identifiers are case-sensitive, and case carries no meaning.

> **Gap:** by this rule `_` alone is an identifier, so `_ := 1` binds it, while ADR-0006 says `_` waits for pattern matching (#101).
> Settles with: #101, or an amendment to ADR-0003 reserving `_`.

### Keywords

A reserved keyword is never an identifier.
A contextual keyword is a keyword only where an identifier cannot appear, and an identifier everywhere else.
A keyword is listed here by the construct decision that introduces it.

Reserved: `fn`, `true`, `false`.

Contextual: none yet.

### String literals

ADR-0005.

A string literal is written between double quotes, `"Hello, World!"`, and must close on the line it opens.
Between its quotes it holds escape sequences and any other UTF-8 text except `"`, `\`, and the control characters U+0000 to U+001F and U+007F.

| Escape | Means        |
| ------ | ------------ |
| `\n`   | line feed    |
| `\t`   | tab          |
| `\\`   | backslash    |
| `\"`   | double quote |

Any other escape is an error.

A string literal has type `String`, a name in scope in every program and not a keyword.

## Programs

ADR-0004.

### Entry point

A program is a sequence of declarations.
Running a program calls its function named `main`; a program with no `main`, or with more than one, is a compile error.

`main` is declared as `fn main(io: Io) { ... }`: the keyword `fn`, the name, one parameter written `name: Type` whose type is `Io`, and a body in braces.
`main` declares no return type, and a program whose `main` returns exits with status 0.

> **Provisional stand** on purity: a function can perform I/O only through an `Io` value it is handed, and `main` receives the only one.
> Effects are not part of a function's type.

### Printing

`print(io, s)` writes the string `s` followed by a newline to standard output, and returns no meaningful value.

> **Gap:** `print` returns "no meaningful value", but that value has no type or name, so `x := print(io, s)` is neither allowed nor forbidden.
> ADR-0004 leaves naming the empty value to #144.

### Names in every program

`Io`, `print`, `String` (String literals), `Int` (Integers), and `Bool` (Booleans) are in scope in every program, and none is a keyword.

> **Gap:** whether a binding may reuse one of these names, as in `print := 1` or `Int := 3`, is open: Bindings lets a binding reuse a name already bound, and these names are in scope without being bound.
> Settles with: a modules decision (#106), which ADR-0004 says decides where they live.

## Bindings

ADR-0006.

A binding gives a name a value inside a function body, and is written `name := expr`.
With a type annotation it is written `name: Type = expr`, and the value must have that type; without one, the name has the value's type.
`:=` is one token.

A binding is an item and yields no value.
Its left side is one identifier.
A binding may appear only in a function body.

A binding is in scope from the item after it to the end of the enclosing block.
Using a name before it is bound is a compile error.

A binding is immutable, and nothing assigns to a name; `name = expr` written as an item is an equality whose value is discarded, a compile error (see Operators).

A binding may reuse a name already bound, in the same block or an enclosing one; from the item after it, the name refers to the new binding.

## Integers

ADR-0007.

### The type `Int`

`Int` is a signed 64-bit integer on every platform, from -9223372036854775808 to 9223372036854775807.
It is the only integer type.
`Int` is a name in scope in every program and not a keyword.

### Integer literals

An integer literal is one or more decimal digits, with type `Int`.
A `_` may stand between two digits and means nothing; a literal does not start or end with `_` or hold two in a row.
A literal of more than one digit does not start with `0`.
A literal is never negative: `-` is an operator.
A literal greater than 9223372036854775807 is a compile error.

### Overflow and division by zero

An operation whose result does not fit in `Int` overflows; dividing the minimum value by -1 is one.
Dividing by zero, with `/` or `%`, is an error.
Neither is ever silent: each is a compile error in a constant expression and a crash anywhere else.

### Division and remainder

`/` and `%` are Euclidean: `a % b` is never negative, and `a = b * (a / b) + a % b`.
So `7 / 2 = 3`, `7 % 2 = 1`, `-7 / 2 = -4`, `-7 % 2 = 1`, `7 / -2 = -3`, and `7 % -2 = 1`.

### Constant expressions

A constant expression is built only from integer literals, operators, and bindings whose values are constant expressions.
The compiler evaluates every constant expression, including those in code that never runs, and an overflow or a division by zero in one is a compile error.
Nothing else is required to be caught at compile time.

> **Gap:** `true`, `false`, and a `Bool` binding are not in the list, so `false && x` is not a constant expression even when `x` is.
> And since a constant expression is evaluated even where it never runs, `false && 1 / 0 = 0` is a compile error, though Booleans says the right side of `&&` is never evaluated there; no decision says whether that is intended.
> Settles with: an amendment to ADR-0007 or ADR-0009.

### Crashes

A crash stops the program at once, with no unwinding and no way to recover.
It writes a message naming the error and its source line to standard error, and the program exits with a non-zero status.
The compiler spec gives the message and the status.

> **Gap:** a crash writes to standard error with no `Io` value, while the provisional stand on purity says I/O happens only through one.
> The spec reads best taking a crash's message as the runtime's, not I/O the program performs, but no decision says so.
> Settles with: the purity decision (#103), or an amendment to ADR-0007.

## Booleans

ADR-0009.

### The type `Bool`

`Bool` has two values, written `true` and `false`.
`Bool` is a name in scope in every program and not a keyword; `true` and `false` are reserved keywords.

### Logical operators

| Operator   | Means                                      |
| ---------- | ------------------------------------------ |
| `!a`       | not `a`                                    |
| `a && b`   | `a` and `b`, evaluating `b` only if `a`    |
| `a \|\| b` | `a` or `b`, evaluating `b` only if not `a` |

Each operand is a `Bool`, and so is the result.
`&&` and `||` evaluate their left operand first, and evaluate the right one only when the left does not settle the result, so `d != 0 && n / d > 1` never divides by zero.
Their precedence is in Operators.

`Bool` has `=` and `!=` (see Operators) and no ordering, so `false < true` is a compile error.

## Operators

ADR-0008.

### Arithmetic

| Operator | Means                    |
| -------- | ------------------------ |
| `-a`     | negation                 |
| `a * b`  | multiplication           |
| `a / b`  | division (see Integers)  |
| `a % b`  | remainder (see Integers) |
| `a + b`  | addition                 |
| `a - b`  | subtraction              |

Each operand is an `Int`, and so is the result.

### Comparison

| Operator | Means                 |
| -------- | --------------------- |
| `a = b`  | equal                 |
| `a != b` | not equal             |
| `a < b`  | less than             |
| `a <= b` | less than or equal    |
| `a > b`  | greater than          |
| `a >= b` | greater than or equal |

A comparison's result is a `Bool`.
`<`, `<=`, `>`, and `>=` take two `Int`s.
`=` and `!=` take two `Int`s or two `Bool`s.
The two operands of every comparison have the same type.

### Precedence and associativity

From tightest to loosest:

1. prefix operators: `-` and `!`;
1. `*`, `/`, `%`;
1. `+`, `-`;
1. comparisons;
1. `&&`;
1. `||`.

A call binds tighter than any operator, and parentheses group as written.
Arithmetic operators of one level group from the left, so `a - b - c` is `(a - b) - c`.
Comparisons do not chain: a comparison whose operand is an unparenthesised comparison, such as `a < b < c` or `a = b = c`, is a compile error.
`&&` and `||` do not mix: one whose operand is an unparenthesised use of the other is a compile error, so `a || b && c` must be written `a || (b && c)`.

> **Gap:** the only call so far is `print(io, s)`; how any other call is written waits for #144.

### Equality as an item

An equality written as an item, `name = expr`, is a compile error, since its value is discarded; a binding is written `name := expr`.
Inside a binding, `name: Type = a = b` binds `name` to the equality `a = b`.

### No implicit conversions

No value is ever converted to another type implicitly.
An operand of the wrong type is a compile error: a `Bool` is not a number, and an `Int` is not a condition.

### A fixed set

The operators are those listed here; a program cannot define an operator or give one a meaning for another type.
