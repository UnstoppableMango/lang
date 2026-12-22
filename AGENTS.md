# AGENTS.md

This file provides guidance to coding agents when working with code in this repository.

## What this repository is

A programming language being designed from scratch, deliberately slowly.
The language spec, `docs/spec.md`, is the authority on what the language is (ADR-0002); the design happens in GitHub issues, `CONTEXT.md`, and ADRs in `docs/adr/`, and an accepted ADR lands with its edit to the spec.
No code for a language behavior sticks until the spec requires it: code ahead of the spec is an experiment, behind a feature flag that is off by default, until a champion's ADR brings it in.
The compiler spec, `docs/compiler.md`, lands in the same pull request as the compiler code it describes.
The compiler is implemented in Rust, using `inkwell` for LLVM IR generation and `nom` for parsing; this is a starting point, not a locked-in decision, and may change if a switch proves worthwhile.
Every other foundational decision (paradigm, compilation model, memory strategy, concurrency model, pattern matching semantics) is still open, each a `ready-for-human` issue, and only an ADR closing its issue settles one.
Until then, work toward a milestone may take a provisional stand on one: an assumption marked visibly in the ADR that needs it and in the code it shapes, which the foundational decision later confirms or replaces.
How each construct is spelled and behaves is a construct decision, recorded in an ADR that a later ADR may supersede; code may build on it once the author accepts it.
Decisions are made by the language author, never by an agent; agents may draft an ADR, but the author accepts it.

## Layout

- `src/` — the Rust compiler (`unmangc`): a library (`parse`, `codegen`, `diag`, `ast`) with a thin binary around it, plus `tests/` holding the golden suite.
- `hack/` — `hello.lang` plus a `Makefile` that builds and runs it through the compiler, the one working end-to-end example.
- `README.md` — what the language is for and the principles every design choice is held to.
- `CONTEXT.md` — the glossary: one canonical word per concept, and the words to avoid.
- `docs/spec.md` — the language spec; `docs/compiler.md` — the compiler spec.
- `docs/influences.md` — the author's Likes and Dislikes from other languages, which inform design choices but never bind them.
- `docs/agents/` — how the engineering skills use the issue tracker, triage labels, and domain docs.
- `model/` — the construct model: the TDL description of the syntax tree in `src/ast.rs` (see ADR-0001); `nix flake check` runs `tdl check` and `tdl fmt --check` over it, and drift from the Rust is caught in review until a Rust backend generates it.
- `nix/feature-flags.nix` — toggles which `src/features/<name>` directories are built into the compiler, so an experiment can land behind a flag.

## Commands

Nix drives everything (a direnv devshell provides `gnumake` and `nixfmt`):

- `command make check` (or `nix flake check`): lint/check, same as CI.
- `command make fmt` (or `nix fmt`): format via treefmt (nixfmt for .nix files).
- `command make build` (or `nix build .#`): build, same as CI.
- `hack/Makefile` (`make run` inside `hack/`) compiles and runs `hack/hello.lang` through the built compiler; `make check` there diffs its output against `hack/hello.expected`, the same thing the `e2e` flake check does.
- `command make test`: run the test suite (`cargo test` in the devshell), which is golden tests plus unit tests.
- `command make bless`: rewrite the golden files under `tests/cases/` after an intended change, then read the diff.

`nix build .#` runs `cargo test` as part of the build, so the golden suite gates CI without extra wiring.

## Writing conventions

- In markdown, each sentence goes on its own line; don't hard-wrap.

## Agent skills

### Issue tracker

Issues are tracked in this repository's GitHub Issues. See `docs/agents/issue-tracker.md`.

### Triage labels

The five default triage labels, each named for its role. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one root `CONTEXT.md` and `docs/adr/`, whose records start at ADR-0001. See `docs/agents/domain.md`.

### Ideas

`/idea` (`.claude/skills/idea/`) records an idea in the issue tracker, or an influence in `docs/influences.md`, without triaging it.
`/like` and `/dislike` (`.claude/skills/like/`, `.claude/skills/dislike/`) record an influence whose kind the command names, through `/idea`'s influence steps.
`/traits` (`.claude/skills/traits/`) asks about one blank cell of the influence grids at a time, until told to stop, then commits the whole session at once and opens one pull request.
`/traits discover` grows the grids instead, adding features, subjects, and tables blank for the loop to pick up.
