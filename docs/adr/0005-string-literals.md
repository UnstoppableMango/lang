---
status: accepted
---

# String literals

How a string literal is written: its quotes, its escapes, and the text it may hold.
This is a construct decision for milestone 1 and answers [Decide string literals](https://github.com/UnstoppableMango/lang/issues/138).
Only literals are decided here; what a string can do at runtime waits for milestone 11.
The requirements are in the spec's String literals section; this record keeps the why.

## Double quotes, closed on the line they open

A string literal is written between double quotes, and `'` stays unused, free for a character type later.
A literal must close on the line it opens, and a line break inside one is written `\n`.
Today's compiler lets a literal run across lines, so a missing `"` swallows the rest of the file and the error lands at its end.
ADR-0003 made a newline end an item, and ending a literal at the end of its line fits that, and puts the error on the line that didn't close.

## Four escapes, and no more until a program needs one

`\n`, `\t`, `\\`, and `\"` are the only escapes, the four today's compiler accepts, and any other is an error.
`\r`, `\0`, and `\u{...}` were the candidates to add, and no tier A or B program needs any of them.
Since an unknown escape is an error, adding an escape later breaks no program, the same reasoning that left `;` out of ADR-0003.

The same holds for interpolation: Swift's `\( )` is a Like, and `\(` is an unknown escape today, so it stays free for interpolation in that spelling.

## Any text but control characters

ADR-0003 allowed non-ASCII source only in comments and, once decided, string literals; this is that decision.
A literal holds any UTF-8 text except the control characters U+0000 to U+001F and U+007F, so a tab inside one is written `\t`.
Keeping control characters out keeps invisible characters out of source.
It also makes rejecting NUL a language rule rather than today's guard against C's `puts` cutting the string short.

## Not yet

Raw strings, multi-line strings, and interpolation wait for tier C or a milestone program that asks for them.

## The type is `String`

A string literal's type is `String`, a name in scope in every program and not a keyword, as `Io` is (ADR-0004).
The name is needed now because milestone 5 writes types on parameters, and `print(io, s)` already takes a string.

## The compiler follows in milestone 1

Today's compiler accepts a line break or a raw tab inside a literal; the Slice for milestone 1 brings it in line with the spec.
`CONTEXT.md` gains nothing.
