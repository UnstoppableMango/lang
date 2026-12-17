# lang

A general-purpose programming language being designed from scratch, and its reference compiler, `unmangc`.
This glossary fixes the words the design uses; it records no decision, and a term defined here may name something still undecided.

## Process

**Language spec**:
The prose in `docs/spec.md` that is the authority on what the language is; code for a language behavior sticks only once the spec requires it.
_Avoid_: Bare "spec" for anything else, reference, definition

**Compiler spec**:
The prose in `docs/compiler.md` describing what `unmangc` does beyond the language; it lands with the code it describes and never contradicts the language spec.
_Avoid_: Implementation notes, design doc

**Experiment**:
Code for a language behavior the language spec does not require yet, kept behind a feature flag that is off by default; it sticks only once it joins the spec.
_Avoid_: Prototype, spike, draft

**Champion**:
Whoever, person or agent, argues an experiment into the language spec, through a construct decision ADR that I review.
_Avoid_: Owner, sponsor

**Slice**:
A small, lightweight issue that guides one scoped implementation run toward the language spec, broken into tickets; what `/to-spec` writes.
_Avoid_: Spec issue, milestone issue, PRD

**Decision**:
A foundational choice about the language, tracked as an issue until an ADR records its outcome.
_Avoid_: Decision record, stage

**Construct decision**:
A choice about how one construct is spelled or behaves, made when a milestone needs it and recorded in an ADR that a later one may supersede, which lands with its edit to the language spec; it settles no decision.
_Avoid_: Syntax decision, minor decision

**Provisional stand**:
An assumption about an open decision that a milestone takes so its work can proceed, marked visibly in the ADR that needs it and in the code it shapes; the decision later confirms or replaces it.
_Avoid_: Placeholder, temporary decision, default

**Candidate**:
One of the alternatives a decision weighs.
_Avoid_: Option, proposal

**Tension**:
A conflict between two answers the author has given, which a decision must resolve before it can close.

**Influence**:
A trait of another language that the author has recorded as a like or a dislike, as a soft guide for design; a principle binds and an influence only informs.
_Avoid_: Wishlist, inspiration, feature request, prior art

**Like**:
An influence the author wants the language to draw on.

**Dislike**:
An influence the author wants the language to steer away from.
_Avoid_: Anti-pattern, pitfall, wart

**Feature**:
A capability many subjects of one domain may have, named without reference to any one of them, such as or-patterns; a row of an influence grid, as small as one honest like or dislike.
_Avoid_: Trait, construct (both mean something else here)

**Influence grid**:
A table of features against the subjects of one domain, such as languages, runtimes, or tools, in which each cell records the author's view of that feature in that subject: blank, like, dislike, neutral, or not applicable; a cell marked like or dislike is an influence and links to its entry.
_Avoid_: Feature matrix, scorecard

**Neutral**:
A grid cell the author has judged and has no view on; it is not an influence.

**Idea**:
A thought about the language that the author has recorded without triage; it has no standing until triage gives it one, and a trait of another language is an influence instead.
_Avoid_: Wishlist entry, note

**Milestone**:
A program the language must compile and run with a fixed expected output; it is reached when that program passes in CI.
_Avoid_: Goal, phase, stage

**Tier**:
A named group of consecutive milestones, such as everything needed for Turing completeness.
_Avoid_: Stage, phase, level

**Construct model**:
The TDL description of the shapes of the language's constructs, sitting between the decisions and the compiler; it holds only what is built or accepted by an ADR, and says nothing about what a construct means.
_Avoid_: Language model, schema, AST spec

## Compilation

**Compiled program**:
What the compiler produces from a user's source.
_Avoid_: Artifact, executable

**Runtime**:
Machinery that executes alongside the compiled program and ships as part of it, such as a scheduler or a reference-count check.
_Avoid_: VM

**Separate runtime**:
A binary or environment that must be installed on a host apart from the compiled program; "no runtime" in the author's answers means no separate runtime.
_Avoid_: Bare "runtime" for this meaning

**Crash**:
A compiled program stopping at once on an error it cannot recover from, such as an integer overflow, with a message on standard error and a non-zero exit status.
_Avoid_: Panic, trap, abort

**Comptime**:
Code the compiler executes while building, whose results are fixed into the compiled program.
_Avoid_: Const eval, macros

**Comptime interpreter**:
The engine inside the compiler that executes comptime code; it is never part of the compiled program.
_Avoid_: Runtime, VM

## Memory

**Regime**:
A strategy by which the language reclaims a value's memory, such as ownership checked statically or compiler-inserted reference counting.
_Avoid_: Memory model, mode

**Release action**:
What a type declares to run to free a non-memory resource.
_Avoid_: Destructor, finalizer, drop

**Pinning**:
Giving a value a stable address, which only a boundary that requires one, such as the C FFI, does.

## Concurrency

**Task**:
A unit of concurrent execution started with `spawn`.
_Avoid_: Thread, goroutine, coroutine, fiber

**Scope**:
The region a task cannot outlive; when it ends, every task spawned in it has finished.
_Avoid_: Nursery, task group

## Names

**Binding**:
A name given a value, by `:=` in a body or as a parameter.
_Avoid_: Variable, assignment

## Types and matching

**Closed sum type**:
A sum type whose variants are all known where it is defined, so a match over it can be checked for exhaustiveness.
_Avoid_: Sealed, final

**Open sum type**:
A sum type marked `open` at its definition, which consumers must match with a wildcard arm.
_Avoid_: Non-exhaustive, extensible

**Method set**:
The functions defined in a type's module that take the type as their first parameter.
_Avoid_: Methods, impl block
