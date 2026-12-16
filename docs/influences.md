# Influences

Traits of other languages that I like or dislike, kept as a soft guide for design.
The README's principles bind every design choice; an influence only informs one, and a principle wins any conflict.
Nothing here is a commitment to build anything, and nothing here is a decision.

A decision may cite an influence, and its candidates may say which influences they draw on, but no candidate has to honour one.
Likes may pull in different directions: I can draw on one in one place and another elsewhere, and two such Likes are not a tension.
A trait missing from this list is not a dislike.

Each entry is one line: Like or Dislike, the language, the thing, and, when I gave one, why.
A topic appears once it has an entry.

The grids below mark features against languages and against runtimes.
A cell is ✅ (Like), ❌ (Dislike), 😐 (Neutral), ➖ (it lacks the feature), or blank (not judged yet); a ✅ or ❌ links to the topic holding its entry.

## Tools

| Feature                                     | Git | Nix | cargo | npm |
| ------------------------------------------- | --- | --- | ----- | --- |
| [Reproducible builds](#reproducible-builds) | ➖  |     |       |     |
| [Sandboxed builds](#sandboxed-builds)       | ➖  |     | ➖    | ➖  |
| [Lockfiles](#lockfiles)                     | 😐  |     |       |     |
| [Binary cache](#binary-cache)               | ➖  |     | ➖    | ➖  |
| [Workspaces](#workspaces)                   | ➖  |     |       |     |

### Features

- <a name="reproducible-builds"></a>**Reproducible builds**: the same inputs build the same output on any machine.
- <a name="sandboxed-builds"></a>**Sandboxed builds**: a build cannot reach the network or files it did not declare, so an undeclared input fails the build.
- <a name="lockfiles"></a>**Lockfiles**: a committed file pins the exact version of every dependency, so a build is reproducible.
- <a name="binary-cache"></a>**Binary cache**: a build's output is fetched by the hash of its inputs instead of rebuilt.
- <a name="workspaces"></a>**Workspaces**: one repository holds several packages that resolve and build together.

## Languages

| Feature                                                               | Go                                     | Rust                                   | OCaml                        | Haskell                                | TypeScript                   | Zig                                    | Nix                          | C#                         | F#                                     | Kotlin | Ruby | Elixir | Ada | APL | ReScript | ReasonML | C   | C++ | Gossamer | Java | Python | Swift | Scala | Gleam | Elm | Erlang |
| --------------------------------------------------------------------- | -------------------------------------- | -------------------------------------- | ---------------------------- | -------------------------------------- | ---------------------------- | -------------------------------------- | ---------------------------- | -------------------------- | -------------------------------------- | ------ | ---- | ------ | --- | --- | -------- | -------- | --- | --- | -------- | ---- | ------ | ----- | ----- | ----- | --- | ------ |
| [Garbage collection](#garbage-collection)                             |                                        | ➖                                     |                              |                                        | 😐                           | ➖                                     |                              |                            | [❌](#memory)                          |        |      |        | ➖  |     |          |          | ➖  | ➖  |          |      |        |       |       |       |     |        |
| [Ownership and borrowing](#ownership-and-borrowing)                   | ➖                                     |                                        | ➖                           | ➖                                     | ➖                           | ➖                                     | ➖                           | ➖                         | ➖                                     | ➖     | ➖   | ➖     |     | ➖  | ➖       | ➖       | ➖  | ➖  | ➖       | ➖   | ➖     |       | ➖    | ➖    | ➖  | ➖     |
| [Scoped cleanup](#scoped-cleanup)                                     |                                        |                                        |                              |                                        |                              |                                        | ➖                           |                            |                                        |        |      |        |     |     |          |          |     |     |          |      |        |       |       |       | ➖  |        |
| [Explicit allocators](#explicit-allocators)                           | ➖                                     |                                        | ➖                           | ➖                                     | ➖                           |                                        | ➖                           | ➖                         | ➖                                     | ➖     | ➖   | ➖     |     | ➖  | ➖       | ➖       |     |     |          | ➖   | ➖     | ➖    | ➖    | ➖    | ➖  | ➖     |
| [Uncoloured blocking](#uncoloured-blocking)                           | [✅](#concurrency)[^goroutines]        | [❌](#concurrency)                     | 😐                           | [✅](#concurrency)                     | ➖                           | [✅](#concurrency)                     | ➖                           |                            |                                        |        |      |        |     |     | ➖       |          |     |     |          |      |        |       |       |       |     |        |
| [Structured concurrency](#structured-concurrency)                     |                                        |                                        |                              |                                        |                              |                                        | ➖                           |                            |                                        |        |      |        |     | ➖  |          |          | ➖  |     |          |      |        |       |       |       |     |        |
| [Optional type](#optional-type)                                       | ➖                                     | [✅](#types)                           |                              |                                        |                              | [✅](#types)                           | ➖                           | [✅](#types)               |                                        |        | ➖   | ➖     |     | ➖  |          |          | ➖  |     |          |      |        |       |       |       |     | ➖     |
| [Flow-sensitive typing](#flow-sensitive-typing)                       | ➖                                     | ➖                                     | ➖                           | ➖                                     |                              | ➖                                     | ➖                           |                            | ➖                                     |        | ➖   |        | ➖  | ➖  | ➖       | ➖       | ➖  | ➖  |          | ➖   |        |       |       |       | ➖  |        |
| [Gradual typing](#gradual-typing)                                     |                                        | ➖                                     | ➖                           | ➖                                     |                              | ➖                                     | ➖                           |                            | ➖                                     |        |      |        | ➖  | ➖  | ➖       | ➖       | ➖  | ➖  |          | ➖   |        | ➖    | ➖    | ➖    | ➖  |        |
| [Source-relative paths](#source-relative-paths)                       |                                        | [✅](#types)                           | ➖                           |                                        |                              | [✅](#types)                           | [✅](#types)                 | ➖                         | [❌](#types)                           |        |      |        |     |     |          |          |     |     |          | ➖   | ➖     |       |       |       |     |        |
| [Effects in types](#effects-in-types)                                 | ➖                                     | [✅](#types)                           | ➖                           | [✅](#types)                           |                              |                                        | ➖                           |                            | [✅](#types)                           |        | ➖   | ➖     |     | ➖  | ➖       | ➖       | ➖  |     |          |      | ➖     |       |       |       |     |        |
| [Effect handlers](#effect-handlers)                                   | ➖                                     | ➖                                     |                              |                                        | ➖                           | ➖                                     | ➖                           | ➖                         | ➖                                     | ➖     | ➖   | ➖     | ➖  | ➖  | ➖       |          | ➖  | ➖  |          | ➖   | ➖     | ➖    |       | ➖    | ➖  | ➖     |
| [I/O handed to main](#io-handed-to-main)                              | ➖                                     | ➖                                     | ➖                           | ➖                                     | ➖                           | [✅](#types)                           | ➖                           | ➖                         | ➖                                     | ➖     | ➖   | ➖     | ➖  | ➖  | ➖       | ➖       | ➖  | ➖  | ➖       | ➖   | ➖     | ➖    | ➖    | ➖    | ➖  | ➖     |
| [Generics](#generics)                                                 |                                        |                                        |                              |                                        |                              |                                        | ➖                           |                            |                                        |        | ➖   | ➖     |     | ➖  |          |          | ➖  |     |          |      |        |       |       |       |     |        |
| [Typeclasses](#typeclasses)                                           | ➖                                     | [✅](#types)                           | ➖                           |                                        | ➖                           | ➖                                     | ➖                           | ➖                         | ➖                                     | ➖     | ➖   |        | ➖  | ➖  | ➖       | ➖       | ➖  |     |          | ➖   | ➖     |       |       | ➖    | ➖  | ➖     |
| [Higher-kinded types](#higher-kinded-types)                           | ➖                                     | ➖                                     |                              |                                        | ➖                           |                                        | ➖                           | ➖                         | ➖                                     | ➖     | ➖   | ➖     | ➖  | ➖  | ➖       | ➖       | ➖  |     |          | ➖   | ➖     | ➖    |       | ➖    | ➖  | ➖     |
| [Structural interfaces](#structural-interfaces)                       | [✅](#types)                           | ➖                                     | [✅](#types)                 | ➖                                     | [✅](#types)                 |                                        | ➖                           | ➖                         |                                        | ➖     | ➖   | ➖     | ➖  | ➖  |          |          | ➖  |     | ➖       | ➖   |        |       |       | ➖    | ➖  | ➖     |
| [Inheritance](#inheritance)                                           | ➖                                     | ➖                                     |                              | ➖                                     |                              | ➖                                     | ➖                           |                            |                                        |        |      | ➖     |     | ➖  | ➖       |          | ➖  |     |          |      |        |       |       | ➖    | ➖  | ➖     |
| [Row polymorphism](#row-polymorphism)                                 | ➖                                     | ➖                                     |                              |                                        |                              | ➖                                     |                              | ➖                         |                                        | ➖     | ➖   | ➖     | ➖  | ➖  |          |          | ➖  | ➖  |          | ➖   | ➖     | ➖    |       | ➖    |     |        |
| [Inferred signatures](#inferred-signatures)                           | ➖                                     | ➖                                     | [✅](#types)                 | [✅](#types)                           |                              | ➖                                     | ➖                           | ➖                         | [✅](#types)                           | ➖     | ➖   | ➖     | ➖  | ➖  |          |          | ➖  |     |          | ➖   | ➖     |       |       |       |     |        |
| [Typed holes](#typed-holes)                                           | ➖                                     | ➖                                     |                              |                                        | ➖                           | ➖                                     | ➖                           | ➖                         |                                        | ➖     | ➖   | ➖     | ➖  | ➖  | ➖       | ➖       | ➖  | ➖  |          | ➖   | ➖     | ➖    | ➖    | ➖    |     | ➖     |
| [Sum types](#sum-types)                                               | ➖                                     | [✅](#types)                           |                              |                                        |                              |                                        | ➖                           | [❌](#types)               | 😐                                     |        | ➖   |        |     | ➖  |          |          | ➖  |     |          |      |        |       |       |       |     |        |
| [Polymorphic variants](#polymorphic-variants)                         | ➖                                     | ➖                                     |                              | ➖                                     |                              | ➖                                     | ➖                           | ➖                         | ➖                                     | ➖     | ➖   |        | ➖  | ➖  |          |          | ➖  | ➖  |          | ➖   | ➖     | ➖    | ➖    | ➖    | ➖  |        |
| [Units of measure](#units-of-measure)                                 | ➖                                     | ➖                                     | ➖                           |                                        | ➖                           | ➖                                     | ➖                           | ➖                         |                                        | ➖     | ➖   | ➖     |     | ➖  | ➖       | ➖       | ➖  |     |          | ➖   | ➖     | ➖    | ➖    | ➖    | ➖  | ➖     |
| [Zero-cost newtypes](#zero-cost-newtypes)                             |                                        |                                        |                              |                                        |                              |                                        | ➖                           |                            |                                        |        | ➖   | ➖     |     | ➖  |          |          |     |     |          | ➖   |        |       |       |       |     |        |
| [Checked integer overflow](#checked-integer-overflow)                 | ➖                                     |                                        | ➖                           |                                        | ➖                           |                                        |                              |                            |                                        | ➖     |      |        |     |     | ➖       | ➖       | ➖  | ➖  |          | ➖   |        |       | ➖    |       |     |        |
| [Refinement types](#refinement-types)                                 | ➖                                     | ➖                                     | ➖                           |                                        | ➖                           | ➖                                     | ➖                           | ➖                         | ➖                                     | ➖     | ➖   | ➖     |     | ➖  | ➖       | ➖       | ➖  | ➖  |          | ➖   | ➖     | ➖    |       | ➖    | ➖  | ➖     |
| [Dependent types](#dependent-types)                                   | ➖                                     |                                        | ➖                           |                                        | ➖                           |                                        | ➖                           | ➖                         | ➖                                     | ➖     | ➖   | ➖     | ➖  | ➖  | ➖       | ➖       | ➖  |     |          | ➖   | ➖     | ➖    |       | ➖    | ➖  | ➖     |
| [Contracts](#contracts)                                               | ➖                                     | ➖                                     | ➖                           | ➖                                     | ➖                           | ➖                                     | ➖                           |                            | ➖                                     |        | ➖   | ➖     |     | ➖  | ➖       | ➖       | ➖  |     |          | ➖   | ➖     |       |       | ➖    | ➖  |        |
| [Everyday monads](#everyday-monads)                                   | ➖                                     | [✅](#types)                           | [✅](#types)                 | [✅](#types)                           | [❌](#types)                 |                                        | ➖                           | [✅](#types)               |                                        |        |      |        | ➖  | ➖  |          |          | ➖  |     |          |      | ➖     |       |       |       |     |        |
| [List comprehensions](#list-comprehensions)                           | ➖                                     | ➖                                     |                              |                                        | ➖                           | ➖                                     | ➖                           | ➖                         |                                        | ➖     | ➖   |        | ➖  | ➖  | ➖       | ➖       | ➖  | ➖  |          | ➖   |        | ➖    |       | ➖    | ➖  |        |
| [Immutable by default](#immutable-by-default)                         | ➖                                     | [✅](#paradigm-and-syntax)             | [✅](#paradigm-and-syntax)   |                                        | ➖                           |                                        | [✅](#paradigm-and-syntax)   | ➖                         | [✅](#paradigm-and-syntax)             |        | ➖   |        | ➖  | ➖  |          |          | ➖  | ➖  |          | ➖   | ➖     |       |       |       |     |        |
| [Shadowing](#shadowing)                                               | ➖                                     |                                        |                              |                                        | ➖                           | ➖                                     |                              | ➖                         |                                        | ➖     | ➖   |        | ➖  | ➖  |          |          | ➖  | ➖  |          | ➖   | ➖     |       |       |       | ➖  | ➖     |
| [Lazy by default](#lazy-by-default)                                   | ➖                                     | ➖                                     | ➖                           |                                        | ➖                           | ➖                                     |                              | ➖                         | ➖                                     | ➖     | ➖   | ➖     | ➖  | ➖  | ➖       | ➖       | ➖  | ➖  | ➖       | ➖   | ➖     | ➖    | ➖    | ➖    | ➖  | ➖     |
| [Guaranteed tail calls](#guaranteed-tail-calls)                       | ➖                                     | ➖                                     |                              |                                        |                              |                                        |                              | ➖                         |                                        |        | ➖   |        | ➖  |     |          |          | ➖  | ➖  |          | ➖   | ➖     |       |       |       |     |        |
| [Method-call sugar](#method-call-sugar)                               | [✅](#paradigm-and-syntax)             | [✅](#paradigm-and-syntax)             | ➖                           | ➖                                     | ➖                           | [✅](#paradigm-and-syntax)             | ➖                           | 😐                         | 😐                                     |        | ➖   | ➖     |     | ➖  |          | ➖       | ➖  | ➖  |          | ➖   |        |       |       | ➖    | ➖  | ➖     |
| [Receiver syntax](#receiver-syntax)                                   | [✅](#paradigm-and-syntax)             |                                        | ➖                           | ➖                                     | ➖                           | [✅](#paradigm-and-syntax)             | ➖                           | ➖                         |                                        |        | ➖   | ➖     |     | ➖  | ➖       | ➖       | ➖  | ➖  |          | ➖   | ➖     |       |       | ➖    | ➖  | ➖     |
| [Expression-oriented control flow](#expression-oriented-control-flow) | ➖                                     |                                        |                              |                                        |                              |                                        |                              |                            |                                        |        |      |        | ➖  |     |          |          | ➖  | ➖  |          | ➖   | ➖     |       |       |       |     |        |
| [Implicit return](#implicit-return)                                   | ➖                                     | [✅](#paradigm-and-syntax)             | [✅](#paradigm-and-syntax)   | [✅](#paradigm-and-syntax)             | [✅](#paradigm-and-syntax)   | ➖                                     | [✅](#paradigm-and-syntax)   | [✅](#paradigm-and-syntax) |                                        |        |      |        | ➖  |     |          |          | ➖  | ➖  |          | ➖   | ➖     |       |       |       |     |        |
| [Pipeline operator](#pipeline-operator)                               | ➖                                     | ➖                                     | [✅](#paradigm-and-syntax)   |                                        | ➖                           | ➖                                     |                              | ➖                         |                                        | ➖     |      |        | ➖  | ➖  |          |          | ➖  |     |          | ➖   | ➖     |       |       |       |     | ➖     |
| [User-defined operators](#user-defined-operators)                     | ➖                                     |                                        |                              |                                        | ➖                           | ➖                                     | ➖                           |                            |                                        |        |      |        |     |     |          |          | ➖  |     |          | ➖   |        |       |       | ➖    | ➖  | ➖     |
| [Whitespace application](#whitespace-application)                     | ➖                                     | ➖                                     |                              |                                        | ➖                           | ➖                                     |                              | ➖                         |                                        | ➖     |      |        | ➖  |     | ➖       | ➖       | ➖  | ➖  |          | ➖   | ➖     | ➖    |       | ➖    |     | ➖     |
| [Partial application](#partial-application)                           | ➖                                     | ➖                                     |                              |                                        |                              | ➖                                     |                              | ➖                         |                                        | ➖     |      | ➖     | ➖  |     |          |          | ➖  | ➖  |          | ➖   | ➖     | ➖    |       |       |     | ➖     |
| [Name punning](#name-punning)                                         | ➖                                     |                                        | [✅](#paradigm-and-syntax)   | [✅](#paradigm-and-syntax)             |                              | ➖                                     | [✅](#paradigm-and-syntax)   |                            | ➖                                     |        |      | ➖     | ➖  | ➖  |          |          | ➖  | ➖  |          | ➖   | ➖     |       |       |       |     |        |
| [Default arguments](#default-arguments)                               | ➖                                     | ➖                                     |                              | ➖                                     |                              | ➖                                     |                              |                            |                                        |        |      |        |     | ➖  |          |          | ➖  |     |          | ➖   |        |       |       | ➖    | ➖  | ➖     |
| [Named arguments](#named-arguments)                                   | ➖                                     | ➖                                     |                              | ➖                                     |                              | ➖                                     |                              |                            |                                        |        |      |        |     | ➖  |          |          | ➖  | ➖  |          | ➖   |        |       |       |       | ➖  | ➖     |
| [Anonymous records](#anonymous-records)                               |                                        | ➖                                     |                              | ➖                                     |                              |                                        |                              |                            |                                        |        |      |        | ➖  | ➖  |          |          | ➖  |     |          | ➖   |        |       |       |       |     |        |
| [Tuples](#tuples)                                                     | ➖                                     |                                        |                              |                                        |                              |                                        | ➖                           |                            |                                        |        |      |        | ➖  |     |          |          | ➖  |     |          | ➖   |        |       |       |       |     |        |
| [Multiple return values](#multiple-return-values)                     |                                        |                                        |                              |                                        |                              |                                        |                              |                            |                                        |        |      |        |     |     |          |          | ➖  |     |          | ➖   |        |       |       |       |     |        |
| [Record update syntax](#record-update-syntax)                         | ➖                                     |                                        |                              |                                        |                              | ➖                                     |                              |                            |                                        |        |      |        |     | ➖  |          |          | ➖  | ➖  |          | ➖   |        |       |       |       |     |        |
| [Offside rule](#offside-rule)                                         | ➖                                     | ➖                                     | ➖                           |                                        | ➖                           | ➖                                     | ➖                           | ➖                         |                                        | ➖     | ➖   | ➖     | ➖  | ➖  | ➖       | ➖       | ➖  | ➖  |          | ➖   |        | ➖    |       | ➖    |     | ➖     |
| [Statement terminators](#statement-terminators)                       |                                        |                                        | [✅](#paradigm-and-syntax)   |                                        |                              |                                        |                              | 😐                         |                                        |        |      |        |     |     |          |          |     |     |          |      |        |       |       | ➖    | ➖  |        |
| [String interpolation](#string-interpolation)                         | ➖                                     |                                        |                              |                                        |                              | ➖                                     |                              |                            |                                        |        |      |        | ➖  | ➖  |          |          | ➖  | ➖  |          | ➖   |        |       |       | ➖    |     |        |
| [Exhaustiveness checking](#exhaustiveness-checking)                   | ➖                                     | [✅](#pattern-matching)                | [✅](#pattern-matching)      | [✅](#pattern-matching)                | [✅](#pattern-matching)      | [✅](#pattern-matching)                | ➖                           | [❌](#pattern-matching)    |                                        |        | ➖   | ➖     |     | ➖  |          |          | ➖  | ➖  |          |      |        |       |       |       |     |        |
| [Nested patterns](#nested-patterns)                                   | ➖                                     | [✅](#pattern-matching)                | [✅](#pattern-matching)      |                                        | [✅](#pattern-matching)      | ➖                                     | ➖                           |                            |                                        | ➖     |      |        | ➖  | ➖  |          |          | ➖  | ➖  |          |      |        |       |       |       |     |        |
| [Pattern guards](#pattern-guards)                                     | ➖                                     | [✅](#pattern-matching)                | [✅](#pattern-matching)      | [✅](#pattern-matching)                | ➖                           | ➖                                     | ➖                           |                            | [✅](#pattern-matching)                |        |      |        | ➖  | ➖  |          |          | ➖  | ➖  |          |      |        |       |       |       |     |        |
| [Or-patterns](#or-patterns)                                           | [✅](#pattern-matching)                | [✅](#pattern-matching)                | [✅](#pattern-matching)      | [✅](#pattern-matching)                | 😐                           | [✅](#pattern-matching)                | ➖                           |                            |                                        |        |      |        |     | ➖  |          |          | ➖  | ➖  |          |      |        |       |       |       |     |        |
| [Active patterns](#active-patterns)                                   | ➖                                     | ➖                                     | ➖                           |                                        | ➖                           | ➖                                     | ➖                           | ➖                         |                                        | ➖     |      | ➖     | ➖  | ➖  | ➖       | ➖       | ➖  | ➖  |          | ➖   |        |       |       | ➖    | ➖  | ➖     |
| [Errors as values](#errors-as-values)                                 | [✅](#errors)                          | [✅](#errors)                          |                              | [✅](#errors)                          | [❌](#errors)                |                                        | ➖                           | [❌](#errors)              | [✅](#errors)                          |        |      |        |     |     |          |          |     |     |          |      |        |       |       |       |     |        |
| [Exceptions](#exceptions)                                             |                                        |                                        | [❌](#errors)                | 😐                                     |                              | ➖                                     | [❌](#errors)                | [❌](#errors)              |                                        |        |      |        |     |     |          |          | ➖  |     |          |      |        |       |       | ➖    | ➖  |        |
| [Directory as package](#directory-as-package)                         | [✅](#modules-and-packaging)           | 😐                                     |                              | ➖                                     | [✅](#modules-and-packaging) | ➖                                     | [✅](#modules-and-packaging) | ➖                         | ➖                                     | ➖     | ➖   | ➖     | ➖  | ➖  | ➖       |          | ➖  | ➖  |          | ➖   |        |       |       |       |     |        |
| [Private by default](#private-by-default)                             |                                        |                                        |                              |                                        |                              |                                        | ➖                           |                            |                                        |        | ➖   |        |     |     |          |          |     |     |          |      | ➖     |       |       |       |     |        |
| [Opaque types](#opaque-types)                                         |                                        |                                        |                              |                                        |                              |                                        |                              |                            |                                        |        |      |        |     |     |          |          |     |     |          |      |        |       |       |       |     |        |
| [Acyclic imports](#acyclic-imports)                                   | [✅](#modules-and-packaging)           |                                        | [✅](#modules-and-packaging) | [✅](#modules-and-packaging)           | ➖                           | ➖                                     |                              | ➖                         |                                        | ➖     | ➖   | ➖     |     |     |          |          | ➖  | ➖  |          | ➖   | ➖     |       |       |       |     |        |
| [Parameterised modules](#parameterised-modules)                       | ➖                                     | ➖                                     | [✅](#modules-and-packaging) |                                        | ➖                           | [✅](#modules-and-packaging)           |                              | ➖                         | ➖                                     | ➖     | ➖   | ➖     |     | ➖  |          |          | ➖  | ➖  |          | ➖   | ➖     |       |       |       |     |        |
| [Canonical formatter](#canonical-formatter)                           | [✅](#tooling)                         |                                        | [❌](#tooling)               | ➖                                     | [❌](#tooling)               | [✅](#tooling)                         |                              |                            | [❌](#tooling)                         |        | ➖   |        | ➖  | ➖  |          |          | ➖  | ➖  |          | ➖   | ➖     |       |       |       |     |        |
| [One-command toolchain](#one-command-toolchain)                       | [✅](#tooling)                         | [✅](#tooling)                         |                              |                                        | ➖                           | [✅](#tooling)                         |                              |                            | [✅](#tooling)                         |        | ➖   |        |     | ➖  |          |          | ➖  | ➖  |          | ➖   | ➖     |       |       |       |     |        |
| [Built-in tests](#built-in-tests)                                     |                                        |                                        |                              |                                        |                              |                                        |                              |                            |                                        |        |      |        | ➖  | ➖  |          |          | ➖  | ➖  |          | ➖   |        |       |       |       |     |        |
| [Doc tests](#doc-tests)                                               |                                        |                                        |                              |                                        | ➖                           |                                        | ➖                           | ➖                         |                                        |        | ➖   |        | ➖  | ➖  | ➖       |          | ➖  | ➖  |          | ➖   |        |       |       |       |     |        |
| [Minimalism](#minimalism)                                             | [✅](#tooling)                         | 😐                                     | [✅](#tooling)               |                                        | [✅](#tooling)               |                                        |                              | [❌](#tooling)             | [❌](#tooling)                         |        |      |        |     |     |          |          |     |     |          |      |        |       |       |       |     |        |
| [Fast compilation](#fast-compilation)                                 | [✅](#tooling)                         |                                        | [✅](#tooling)               | [❌](#tooling)                         |                              | [✅](#tooling)                         | ➖                           | [✅](#tooling)             | 😐                                     |        | ➖   |        |     | ➖  |          |          |     |     |          |      | ➖     |       |       |       |     |        |
| [Run a file directly](#run-a-file-directly)                           | [✅](#tooling)                         | [✅](#tooling)                         | [✅](#tooling)               |                                        |                              |                                        | [✅](#tooling)               |                            |                                        |        |      |        | ➖  |     |          |          | ➖  | ➖  |          |      |        |       |       |       |     |        |
| [REPL](#repl)                                                         | ➖                                     | ➖                                     |                              |                                        |                              | ➖                                     |                              |                            |                                        |        |      |        | ➖  |     | ➖       |          | ➖  | ➖  |          |      |        |       |       | ➖    |     |        |
| [Syntax tree library](#syntax-tree-library)                           | [✅](#tooling)                         | [✅](#tooling)                         | [✅](#tooling)               | [✅](#tooling)                         |                              |                                        |                              | [✅](#tooling)             |                                        |        |      |        |     | ➖  |          |          | ➖  | ➖  |          |      |        |       |       |       |     |        |
| [Specification first](#specification-first)                           | [✅](#tooling)                         |                                        | ➖                           |                                        | ➖                           | [✅](#tooling)                         | ➖                           |                            |                                        |        |      | ➖     |     |     | ➖       | ➖       |     |     |          |      | ➖     |       |       |       |     |        |
| [Reflection](#reflection)                                             |                                        | ➖                                     |                              |                                        |                              | ➖                                     | ➖                           |                            |                                        |        |      |        |     |     | ➖       | ➖       | ➖  |     |          |      |        |       |       | ➖    | ➖  |        |
| [Macros](#macros)                                                     | ➖                                     |                                        |                              |                                        | ➖                           | ➖                                     | ➖                           |                            | [✅](#compilation-and-metaprogramming) |        | ➖   |        | ➖  | ➖  |          |          |     |     | ➖       | ➖   | ➖     |       |       | ➖    | ➖  |        |
| [Compile-time execution](#compile-time-execution)                     | ➖                                     | 😐                                     | ➖                           |                                        | ➖                           | [✅](#compilation-and-metaprogramming) | ➖                           |                            |                                        | ➖     | ➖   |        |     | ➖  | ➖       | ➖       |     |     |          | ➖   | ➖     |       |       | ➖    | ➖  |        |
| [Explicit FFI boundary](#explicit-ffi-boundary)                       | [✅](#compilation-and-metaprogramming) | [✅](#compilation-and-metaprogramming) |                              | [✅](#compilation-and-metaprogramming) |                              | [✅](#compilation-and-metaprogramming) | ➖                           | 😐                         |                                        |        |      |        |     |     |          |          |     |     |          |      |        |       |       |       |     |        |

### Features

- <a name="garbage-collection"></a>**Garbage collection**: unreachable memory is reclaimed by a runtime collector, with no frees in the code.
- <a name="ownership-and-borrowing"></a>**Ownership and borrowing**: each value has one owner that frees it, and the compiler checks every borrow of it.
- <a name="scoped-cleanup"></a>**Scoped cleanup**: a resource is released when the scope holding it ends, by `defer`, a destructor, or a `using` block.
- <a name="explicit-allocators"></a>**Explicit allocators**: code that allocates is handed an allocator, so no allocation is hidden.
- <a name="uncoloured-blocking"></a>**Uncoloured blocking**: any function can block without being marked, so no async type spreads to its callers.
- <a name="structured-concurrency"></a>**Structured concurrency**: a spawned task cannot outlive the scope that started it, so errors and cancellation flow back to the parent.
- <a name="optional-type"></a>**Optional type**: "nothing" is a value an optional type admits, not a bit pattern every type carries.
- <a name="flow-sensitive-typing"></a>**Flow-sensitive typing**: a check narrows a variable's type inside the branch it guards, with no new binding.
- <a name="gradual-typing"></a>**Gradual typing**: typed and untyped code mix, with an escape type such as `any` or `dynamic` at the seam.
- <a name="source-relative-paths"></a>**Source-relative paths**: a relative path literal resolves against the source file it appears in, not the working directory.
- <a name="effects-in-types"></a>**Effects in types**: what a function may do, such as I/O, is part of its type.
- <a name="effect-handlers"></a>**Effect handlers**: a function performs an effect, and a handler further up the stack decides what it means and can resume it.
- <a name="io-handed-to-main"></a>**I/O handed to main**: the entry point receives the program's I/O as a parameter and passes it down.
- <a name="generics"></a>**Generics**: a function or type takes type parameters, so one definition covers many types.
- <a name="typeclasses"></a>**Typeclasses**: behaviour is attached to a type by a separate, named instance, not by the type's own definition.
- <a name="higher-kinded-types"></a>**Higher-kinded types**: a type parameter can itself take type parameters, so one interface covers every container.
- <a name="structural-interfaces"></a>**Structural interfaces**: a type satisfies an interface by its shape, checked statically, with no declaration.
- <a name="inheritance"></a>**Inheritance**: a class extends another and takes on its fields and methods.
- <a name="row-polymorphism"></a>**Row polymorphism**: a function accepts any record with at least the fields it uses, keeping the rest of the record's type.
- <a name="inferred-signatures"></a>**Inferred signatures**: a function's parameter and return types are inferred, with no annotation.
- <a name="typed-holes"></a>**Typed holes**: a `_` left in an expression makes the compiler report the type that belongs there.
- <a name="sum-types"></a>**Sum types**: a type is one of several named variants, each carrying its own data.
- <a name="polymorphic-variants"></a>**Polymorphic variants**: a variant is used without declaring its type first, and a type is inferred from the variants used.
- <a name="units-of-measure"></a>**Units of measure**: a number's type carries its unit, and the compiler checks the arithmetic.
- <a name="zero-cost-newtypes"></a>**Zero-cost newtypes**: a distinct type wraps another with no runtime cost, so one cannot be passed where the other is wanted.
- <a name="checked-integer-overflow"></a>**Checked integer overflow**: an integer that overflows is an error rather than silently wrapping.
- <a name="refinement-types"></a>**Refinement types**: a type carries a predicate the compiler checks, so a value outside it is rejected.
- <a name="dependent-types"></a>**Dependent types**: a type can mention values, so a list's length or a number's range is part of its type.
- <a name="contracts"></a>**Contracts**: a function states preconditions and postconditions that are checked, at run time or by a prover.
- <a name="everyday-monads"></a>**Everyday monads**: monadic types such as optionals and results are ordinary tools, with syntax that makes them friendly.
- <a name="list-comprehensions"></a>**List comprehensions**: a list is built from generators and filters in one expression.
- <a name="immutable-by-default"></a>**Immutable by default**: a binding is immutable unless marked mutable where it is made.
- <a name="shadowing"></a>**Shadowing**: a new binding reuses a name already bound in the same scope.
- <a name="lazy-by-default"></a>**Lazy by default**: an expression is evaluated only when its value is needed, unless marked strict.
- <a name="guaranteed-tail-calls"></a>**Guaranteed tail calls**: a call in tail position reuses the caller's frame, so recursion can stand in for a loop without growing the stack.
- <a name="method-call-sugar"></a>**Method-call sugar**: `x.f()` is sugar for a function call taking the value first.
- <a name="receiver-syntax"></a>**Receiver syntax**: a method is declared on its own, naming the value it acts on, with no class around it.
- <a name="expression-oriented-control-flow"></a>**Expression-oriented control flow**: `if`, `match`, and blocks are expressions that yield values.
- <a name="implicit-return"></a>**Implicit return**: a body's trailing expression is its value, with no `return`.
- <a name="pipeline-operator"></a>**Pipeline operator**: an operator that chains calls in the order they run.
- <a name="user-defined-operators"></a>**User-defined operators**: code defines new operators, or gives existing ones meaning for its own types.
- <a name="whitespace-application"></a>**Whitespace application**: a call is juxtaposition, `f x y`, with no parentheses or commas.
- <a name="partial-application"></a>**Partial application**: a function given fewer arguments than it takes yields a function waiting for the rest.
- <a name="name-punning"></a>**Name punning**: a binding or field takes a name from scope without writing it twice.
- <a name="default-arguments"></a>**Default arguments**: a parameter carries a default, so a call may leave it out.
- <a name="named-arguments"></a>**Named arguments**: a call names its arguments, so the call site reads on its own and their order stops mattering.
- <a name="anonymous-records"></a>**Anonymous records**: a record value is written inline with named fields, with no type declared first.
- <a name="tuples"></a>**Tuples**: an unnamed product of values, written inline.
- <a name="multiple-return-values"></a>**Multiple return values**: a function returns several values without wrapping them in one.
- <a name="record-update-syntax"></a>**Record update syntax**: an expression copies a record with some of its fields changed.
- <a name="offside-rule"></a>**Offside rule**: indentation, not braces or keywords, decides where a block ends.
- <a name="statement-terminators"></a>**Statement terminators**: a token such as `;` ends each statement.
- <a name="string-interpolation"></a>**String interpolation**: an expression written inside a string literal is replaced by its value.
- <a name="exhaustiveness-checking"></a>**Exhaustiveness checking**: the compiler rejects a match that misses a case and names the case.
- <a name="nested-patterns"></a>**Nested patterns**: a pattern takes apart a value and the values inside it at once.
- <a name="pattern-guards"></a>**Pattern guards**: a match arm carries a condition beside its pattern.
- <a name="or-patterns"></a>**Or-patterns**: one arm matches any of several patterns.
- <a name="active-patterns"></a>**Active patterns**: code defines its own patterns, which then work in a match.
- <a name="errors-as-values"></a>**Errors as values**: a recoverable error is a returned value, so a fallible function says so in its signature.
- <a name="exceptions"></a>**Exceptions**: an error jumps across stack frames to a handler, unseen at the call.
- <a name="directory-as-package"></a>**Directory as package**: a directory is a package, with no header naming it.
- <a name="private-by-default"></a>**Private by default**: a definition is visible only inside its module unless marked exported.
- <a name="opaque-types"></a>**Opaque types**: a module exports a type but hides its representation, so only the module builds or inspects one.
- <a name="acyclic-imports"></a>**Acyclic imports**: import cycles are rejected, so dependencies form a graph a reader can follow.
- <a name="parameterised-modules"></a>**Parameterised modules**: a module can take another module as a parameter.
- <a name="canonical-formatter"></a>**Canonical formatter**: one formatter ships with the language, with no configuration.
- <a name="one-command-toolchain"></a>**One-command toolchain**: building, formatting, testing, docs, and dependencies sit under one command.
- <a name="built-in-tests"></a>**Built-in tests**: tests sit in the source and run from the toolchain, with no framework to add.
- <a name="doc-tests"></a>**Doc tests**: an example in a doc comment runs as a test, so documentation cannot drift from the code.
- <a name="minimalism"></a>**Minimalism**: a feature has to earn its place in the language.
- <a name="fast-compilation"></a>**Fast compilation**: compile speed is a goal, not left to chance.
- <a name="run-a-file-directly"></a>**Run a file directly**: one file runs with no visible build step.
- <a name="repl"></a>**REPL**: the language ships an interactive prompt that evaluates expressions as they are typed.
- <a name="syntax-tree-library"></a>**Syntax tree library**: the language's syntax tree is a public, importable library.
- <a name="specification-first"></a>**Specification first**: a written specification is the authority, and a compiler is one implementation of it.
- <a name="reflection"></a>**Reflection**: a program inspects types and values at run time.
- <a name="macros"></a>**Macros**: code that writes code, run by the compiler on the syntax tree.
- <a name="compile-time-execution"></a>**Compile-time execution**: ordinary code runs in the compiler while building.
- <a name="explicit-ffi-boundary"></a>**Explicit FFI boundary**: calling into another language, such as C, crosses a boundary visible where it happens.

## Runtimes

| Feature                                         | Deno                         | Node.js | BEAM |
| ----------------------------------------------- | ---------------------------- | ------- | ---- |
| [Granted permissions](#granted-permissions)     | [✅](#modules-and-packaging) |         | ➖   |
| [Single-binary compile](#single-binary-compile) |                              |         |      |
| [URL imports](#url-imports)                     |                              | ➖      | ➖   |
| [Hot code reload](#hot-code-reload)             | ➖                           | ➖      |      |
| [Supervision](#supervision)                     | ➖                           | ➖      |      |

### Features

- <a name="granted-permissions"></a>**Granted permissions**: a program gets only the network, filesystem, and other access it is granted.
- <a name="single-binary-compile"></a>**Single-binary compile**: a program and the runtime it needs are packed into one executable.
- <a name="url-imports"></a>**URL imports**: a module is imported straight from a URL, with no package manager in between.
- <a name="hot-code-reload"></a>**Hot code reload**: a running program swaps in new code for a module without restarting or losing its state.
- <a name="supervision"></a>**Supervision**: a crashed process is restarted by a supervisor watching it, so failure is handled by structure, not by every caller.

## Data formats

| Feature                                           | JSON | YAML | TOML |
| ------------------------------------------------- | ---- | ---- | ---- |
| [Comments](#comments)                             | ➖   |      |      |
| [Significant whitespace](#significant-whitespace) | ➖   |      | ➖   |
| [Implicit scalar typing](#implicit-scalar-typing) | ➖   |      | ➖   |
| [Standard schema](#standard-schema)               |      |      |      |
| [Trailing commas](#trailing-commas)               | ➖   |      |      |

### Features

- <a name="comments"></a>**Comments**: a file can carry comments that a reader ignores.
- <a name="significant-whitespace"></a>**Significant whitespace**: indentation decides structure.
- <a name="implicit-scalar-typing"></a>**Implicit scalar typing**: an unquoted value's type is guessed from its text, so `no` can become `false`.
- <a name="standard-schema"></a>**Standard schema**: one schema language validates a file's shape.
- <a name="trailing-commas"></a>**Trailing commas**: the last item of a list may end with a comma, so adding an item touches one line.

## Doc sites

| Feature                               | docs.rs | pkg.go.dev | Hackage |
| ------------------------------------- | ------- | ---------- | ------- |
| [Search by type](#search-by-type)     |         | ➖         |         |
| [Built on publish](#built-on-publish) |         |            |         |
| [Source links](#source-links)         |         |            |         |
| [Versioned docs](#versioned-docs)     |         |            |         |

### Features

- <a name="search-by-type"></a>**Search by type**: a function is found by writing its type.
- <a name="built-on-publish"></a>**Built on publish**: publishing a package builds and hosts its docs, with no step from the author.
- <a name="source-links"></a>**Source links**: each documented item links to the source that defines it.
- <a name="versioned-docs"></a>**Versioned docs**: every published version keeps its own docs.

## Memory

- Dislike, F#: .NET's runtime garbage collector, a heavy runtime with pauses shared with all of .NET.

## Concurrency

- Like, Go: goroutines and channels, where any function can block without being marked, so no async type spreads to its callers.
- Like, Haskell: GHC's green threads, where any `IO` action can block and the runtime schedules around it, so no async type spreads to its callers.
- Like, Zig: `std.Io` passed as an ordinary parameter, so the same function blocks or runs asynchronously depending on the `Io` it is handed, and no async keyword spreads to its callers.
- Dislike, Rust: `async fn` colours its callers, which must be `async` to `.await` it, and a blocking call inside one stalls the executor.

## Types

- Like, Rust and Kotlin: optionality as a real type (`Option<T>`, `T?`), so "nothing" is a value the type admits rather than a bit pattern every type carries.
- Like, C#: optionality written into the type (`T?`, `Nullable<T>`), with nullable reference types checked by the compiler.
- Like, Zig: `?T`, where only an optional admits `null`, unwrapped with `orelse` or `if (x) |v|`.
- Like, Nix: paths as their own type, where a relative path like `./data.json` is relative to the source file it appears in, not to the directory the program runs from, so it means the same thing wherever the program runs.
- Like, Zig: `@import` and `@embedFile` resolve a path against the source file (`@embedFile("data.json")`), so they mean the same thing wherever the build runs.
- Like, Rust: `include_str!` and `include_bytes!` resolve a path against the source file (`include_str!("schema.json")`).
- Dislike, F#: only `#load` and `#r` resolve against the script's directory, while a path string in code resolves against the working directory unless joined with `__SOURCE_DIRECTORY__`.
- Like, Haskell, Koka, and Unison: purity tracked in the type (`IO`, effect systems), so what a function may do is part of what it says.
- Like, Rust: the effects its signatures do carry, as keywords (`async fn` may suspend, `unsafe fn` has invariants for the caller, `const fn` can run at compile time).
- Like, F#: asynchronous work as an `Async<'T>` or `Task<'T>` value, so a signature shows that a function waits.
- Like, Zig: "juicy main", where `main` is handed the program's I/O (`std.process.Init`, with its allocator, arguments, and environment) as a parameter, so I/O is defined explicitly at the program's entry point and passed down from there.
- Like, Go and TypeScript: structural interfaces satisfied with no declaration and checked statically, so a type conforms by its shape, with no association to keep in sync.
- Like, OCaml: a module satisfies a signature, and an object an object type, by its shape alone, with no declaration.
- Like, Rust, Haskell, and Swift: everyday monadic types (`Option`, `Result`, comprehensions) as friendly tools rather than abstractions to fear.
- Like, OCaml: everyday monadic types (`option`, `result`) with `let*` binding operators that make them friendly.
- Like, C#: everyday syntax for monads without naming them: `?.` for nullables, `await` for `Task`, and LINQ's `from ... select`.
- Dislike, TypeScript: no `Result` or `Option` type, and a `Promise` that flattens nested values in ways that break the monad laws.
- Like, Rust: enums whose variants each carry their own data (`enum Shape { Circle(f64), Square { side: f64 } }`), matched exhaustively.
- Dislike, C#: sum types emulated with an abstract record hierarchy, so a `switch` over one is never known to be exhaustive.
- Like, F#: Hindley-Milner inference of a whole function's signature, generalising to generics where it can (`let swap (a, b) = (b, a)` is `'a * 'b -> 'b * 'a`).
- Like, Haskell: inference of a whole function's signature, typeclass constraints included (`total xs = sum (map price xs)`).
- Like, OCaml: Hindley-Milner inference of a whole function's signature, with types stated once in the `.mli` instead of on each function.
- Like, Rust: traits, giving behaviour to a type apart from its declaration (`impl Display for Point`), used as bounds (`T: Display`).

## Paradigm and syntax

- Like, Rust: immutable by default, with `mut` required to mutate a binding, so the common case of mutation is visible where the binding is made.
- Like, OCaml: every `let` binding is immutable, a record field only changes when declared `mutable`, and changing state goes in a `ref`.
- Like, Nix: nothing is ever mutable, so changing a value means building a new one (`base // { b = 3; }`, overlays).
- Like, F#: `let` bindings, records, and lists are immutable unless marked `mutable`, with `{ p with Y = 3 }` building a changed copy.
- Like, Rust and D: a method call is sugar for a function call taking the value first (Rust's `x.foo()` is `Type::foo(x)`, D's uniform function call syntax), so there is one mechanism with two spellings.
- Like, Zig: `x.f()` as sugar for calling a function declared in the value's own type with the value first (`list.append(x)` is `ArrayList.append(&list, x)`).
- Like, Go: `l.Len()` as sugar for the method expression `List.Len(l)`, a function taking the receiver first.
- Like, Zig: a method is a plain function naming the value it acts on as its first parameter (`pub fn len(self: List) usize`).
- Like, Go: receiver syntax (`func (s Stack) Push(x int)`), where a method is a function declared on its own with the value it acts on named before its name, so functionality is associated with state without a class to hold both.
- Like, OCaml and Rust: a function body's trailing expression is its return value, with no `return` needed for the common case.
- Like, TypeScript: an arrow function with an expression body returns it, with no `return` (`(x: number) => x * 2`).
- Like, C#: expression-bodied members and lambdas return their expression, with no `return` (`public int Area() => Width * Height;`).
- Like, Nix: no statements and no `return`, so a function's body is one expression, with `let ... in` putting bindings ahead of it.
- Like, Haskell: a function's body is one expression, so its value is the result, with no `return` keyword.
- Like, F#, Elixir, and OCaml: the `|>` pipeline operator, which reads a chain of calls in the order it runs.
- Like, Nix: `inherit`, which brings a name from an outer scope into an attribute set or `let` without writing it twice (`inherit x;` instead of `x = x;`), so passing a value along under its own name costs nothing.
- Like, Haskell: GHC's `NamedFieldPuns`, binding or building a record's fields from same-named variables (`Person{name, age}`).
- Like, OCaml: field and label punning, where `{ x; y }` is `{ x = x; y = y }` and `f ~x` is `f ~x:x`.
- Dislike: semicolons, a terminator the parser could do without.
- Like, OCaml: `;` separates expressions in a sequence rather than ending statements, and `;;` is optional in files.

## Pattern matching

- Like, OCaml and Rust: exhaustiveness checking, nested destructuring, guards, and or-patterns, so a match takes a value apart in one place and the compiler says which case is missing.
- Like, Zig: a `switch` prong listing several values or ranges (`.red, .green => go()`).
- Like, Go: a `case` listing several values or types (`case Red, Green: go()`).
- Like, Haskell: guards after `|` in `case` arms and function equations, with pattern guards that bind (`| Just age <- lookup name db, age >= 18`).
- Like, F#: a `when` guard on a match arm, adding a condition after the pattern (`| x when x < 0 -> "negative"`).
- Like, Haskell: GHC's `-Wincomplete-patterns`, which names the cases a match misses (an error under `-Werror`).
- Like, Haskell: GHC's `OrPatterns`, one arm matching several alternatives (`(Red; Green) -> go`).
- Like, TypeScript: exhaustiveness checking over a union, by assigning the unmatched value to `never` so a missed case fails to compile.
- Like, Zig: a `switch` over an enum or tagged union must handle every tag or say `else`, and a missing one is a compile error.
- Like, TypeScript: nested destructuring, taking a value apart in one binding (`const { user: { address: { city } } } = order;`).
- Dislike, C#: exhaustiveness as only a warning on a `switch` expression, never satisfied for an enum or an open hierarchy without a `_` arm.

## Errors

- Like, Rust and Go: recoverable errors as values, kept apart from panics, so a function that can fail says so in its signature.
- Like, F#: `Result<'T, 'E>` returned from a fallible function, composed with a `result { }` computation expression.
- Like, Haskell: `Maybe` and `Either e a` returned from a fallible function and chained in `do`-notation.
- Dislike, TypeScript: errors as values only by convention beside `throw`, where a thrown error is `unknown` and leaves no trace in the signature.
- Dislike, C#: errors as values only through the `TryParse` convention beside exceptions, with no `Result` type, so most failures still throw unseen.
- Dislike, Java, C#, and Python: exceptions, control flow that jumps across stack frames unseen.
- Dislike, OCaml: untracked exceptions beside `result`, so `Hashtbl.find` can raise `Not_found` with nothing in its type to say so.
- Dislike, Nix: `throw` from any lazy value, so an error surfaces wherever the value is first forced, far from where it was written.

## Modules and packaging

- Like, Go: a directory is a package, with no header line to keep in sync with the file's location.
- Like, Nix: `import ./dir` loads `dir/default.nix`, so a directory stands for the module it holds.
- Like, TypeScript: importing a directory through its `index.ts`, so `import { lex } from "./parse"` names the directory.
- Like, Go and ML: explicit dependencies, with import cycles rejected, so the dependency graph stays a graph a reader can follow.
- Like, Haskell: GHC rejects module import cycles, leaving `.hs-boot` files as a deliberate escape hatch.
- Like, OCaml: compilation units form a graph with no cycles, and a dependency cycle between modules is a build error.
- Like, OCaml: applicative functors and the ML module system, worth studying for how modules can be parameterised.
- Like, Zig: a file is a struct, and a `comptime` function can take one and return another, so modules are parameterised with no separate functor syntax.
- Like, Deno: a program gets only the network, filesystem, and other access it is granted, so what code can do is visible before it runs.

## Tooling

- Like, Go and Zig: one canonical formatter shipped with the language, with no configuration, so there is nothing to argue about.
- Dislike, F#: Fantomas, a formatter shipped apart from the compiler and configured through `.editorconfig`, so styles still vary.
- Dislike, OCaml: ocamlformat, shipped apart from the compiler, with a version pinned and a profile chosen in each project's `.ocamlformat`.
- Dislike, TypeScript: no formatter shipped with the language, so Prettier, Biome, and dprint compete, each with its own configuration.
- Like, Go: the whole toolchain under one command (build, format, test, vet, docs, dependencies).
- Like, Zig: one `zig` binary for building, running, testing, formatting, fetching dependencies, and docs, with a bundled C compiler and a build script written in Zig.
- Like, Rust: `cargo` for building, running, testing, formatting, docs, and adding dependencies, under one command.
- Like, F#: the `dotnet` CLI for building, running, testing, adding packages, and running scripts (`dotnet fsi`), under one command.
- Like, Go: its simplicity philosophy, where a feature has to earn its place.
- Like, OCaml: minimalism, where a feature has to earn its place.
- Like, TypeScript: adding types to JavaScript and declining runtime features of its own, leaving those to TC39.
- Dislike, C#: a new batch of syntax every year, so the language keeps growing and several spellings of one thing coexist.
- Dislike, F#: a small ML core carrying all of .NET's object model beside it, so two styles coexist.
- Like, Go: fast compilation, kept as a goal rather than left to chance.
- Like, C#: fast compilation.
- Like, Zig: fast compilation, with its own backends and incremental compilation so a debug rebuild skips LLVM.
- Like, OCaml: fast compilation, with separate compilation through `.mli` interfaces so a rebuild recompiles only what an interface change touches.
- Dislike, Haskell: GHC's slow compilation, where an optimised build of a medium project takes minutes.
- Like, Go and Rust: running one file with no visible build step (`go run`, `cargo script`), so the user never sees a build or its output.
- Like, Nix: evaluating a lone file with no project around it (`nix eval -f a.nix`).
- Like, OCaml: `ocaml script.ml` runs a lone file through the toplevel with no build step.
- Like, Go and Rust: the language's syntax tree as a public, importable library (`go/ast`, `syn`), so a tool needs no parser of its own.
- Like, OCaml: `compiler-libs` exposes the `Parsetree`, which ppx rewriters import and transform through `ppxlib`.
- Like, C#: Roslyn, the compiler itself as a library, with full-fidelity syntax trees that analyzers and source generators read.
- Like, Haskell: the `ghc` package exposing GHC's own syntax tree (`GHC.Hs`), and Template Haskell's tree for metaprogramming.
- Like, C and Scheme: a written specification is the authority, and the compiler is one implementation of it.
- Like, Go: *The Go Programming Language Specification*, a short spec that defines the language, with several compilers built from it (`gc`, `gccgo`, TinyGo).
- Like, Zig: a language specification as a stated goal before 1.0, so other compilers can be built from it.

## Compilation and metaprogramming

- Like, Zig: `comptime`, ordinary code the compiler runs while building, so build-time logic needs no second language.
- Like, Rust and Zig: C interop through an explicit boundary, so crossing into C is visible where it happens.
- Like, Go: cgo, where C is reached only through `import "C"` and every call is spelled `C.name`.
- Like, Haskell: C interop through `foreign import ccall` declarations, so crossing into C is visible where it happens.
- Like, F#: type providers generating types at compile time from a schema (`JsonProvider<"people.json">`), and quotations handing code to a library as a tree (`<@ fun x -> x + 1 @>`).

[^goroutines]: Go reaches it through goroutines and channels: any function may block, and the runtime schedules around it.
