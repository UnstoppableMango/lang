---
status: accepted
---

# Lexical basics

How source text is laid out: what ends an item, what whitespace means, comments, identifiers, keywords, and the text itself.
This is a construct decision for milestone 1 and answers [Decide the lexical basics](https://github.com/UnstoppableMango/lang/issues/136), and with it the whitespace bullet of #102.
The requirements are in the spec's Lexical structure section; this record keeps the why.

## A newline ends an item

A newline ends an item when the line is complete, and the item continues onto the next line when the line ends unfinished or the next line starts with an operator that cannot begin an expression.
Draws on Python's Like: a newline ends a statement, and one spans lines inside brackets.
Go, Swift, and Kotlin work roughly the same way.

The alternatives were no separators at all, as today's parser and TDL do, and the offside rule.
No separators leaves `print(x)` followed by `-1` on the next line reading as one subtraction, the ambiguity #157 raised.
The offside rule clashes with the braces the sketches settled on, and would make indentation a grammar concern rather than the formatter's (#109).
Leading a continued line with an operator keeps a `|>` chain readable one call per line, and a trailing expression in a body stays unambiguous.

## No semicolons yet

Two items on one line is an error, and there is no `;`.
Semicolons are a Dislike as a required terminator, but Python and Kotlin allow `;` as an optional separator, and I may want that.
None of the tier A and B programs needs it, though, and adding `;` later breaks no program, while taking it out would.
A later construct decision adds it if a milestone program asks for it.

## Keywords are reserved or contextual

A word that can start an item or an expression is reserved, since a name could stand in the same place and the parser could not tell them apart.
A word that appears only where a name cannot is contextual and stays usable as a name, as TDL's modifiers are.
A word joins either list only when the construct decision introducing it lands, and that decision says which list.
Today's parser reserves `let` and `print` ad hoc; that list gives way to the spec's as later decisions land.

## The rest

- Indentation never means anything; the formatter owns layout.
- `//` line comments only, with `#!` allowed on the first line so a program can be a script. Block and doc comments wait for something that needs them.
- Identifiers are ASCII and case-sensitive, and case carries no meaning. A later decision, about types or modules, may give it some.
- Source is UTF-8, non-ASCII only inside comments and, once they are decided, string literals. LF and CRLF both end a line; a byte order mark is an error.
- The spec defines its own vocabulary (item, line, token); `CONTEXT.md` gains nothing.
