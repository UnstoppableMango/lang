# The language spec

The authority on what the language is (ADR-0002).
A requirement lands here with the construct decision ADR that accepts it; the ADR keeps the why.

The compiler builds `hack/hello.lang` ahead of this spec, which ADR-0002 allows until tier B.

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

### Identifiers

An identifier starts with an ASCII letter or `_`, followed by any number of ASCII letters, digits, and `_`.
Identifiers are case-sensitive, and case carries no meaning.

### Keywords

A reserved keyword is never an identifier.
A contextual keyword is a keyword only where an identifier cannot appear, and an identifier everywhere else.
A keyword is listed here by the construct decision that introduces it.

Reserved: `fn`.

Contextual: none yet.

### String literals

ADR-0005.

A string literal is written between double quotes, `"Hello, World!"`, and must close on the line it opens.
It holds any UTF-8 text except the control characters U+0000 to U+001F and U+007F, and escape sequences.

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

`Io` and `print` are names in scope in every program; neither is a keyword.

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

A binding is immutable: `name = expr` is a compile error.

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

`/` and `%` are Euclidean: `a % b` is never negative, and `a == b * (a / b) + a % b`.
So `7 / 2 == 3`, `7 % 2 == 1`, `-7 / 2 == -4`, `-7 % 2 == 1`, `7 / -2 == -3`, and `7 % -2 == 1`.

### Constant expressions

A constant expression is built only from integer literals, operators, and bindings whose values are constant expressions.
The compiler evaluates every constant expression, including those in code that never runs, and an overflow or a division by zero in one is a compile error.
Nothing else is required to be caught at compile time.

### Crashes

A crash stops the program at once, with no unwinding and no way to recover.
It writes a message naming the error and its source line to standard error, and the program exits with a non-zero status.
The compiler spec gives the message and the status.
