---
status: accepted
---

# The language spec is the authority

The language spec, `docs/spec.md`, is the authority on what the language is, and `unmangc` is one implementation of it.
No code for a language behavior (its syntax, its semantics, what a program prints) sticks until a requirement for it exists in the spec.
When the compiler and the spec disagree, the spec wins, and the compiler is wrong or running an experiment.
The spec is prose and starts now; a conformance corpus may become normative beside it later.
This closes #156.

## The spec and the ADRs

The spec says what the language is; an ADR says why.
A construct decision lands as an ADR and its edit to the spec in one pull request.

## Experiments

Anyone, an agent included, may write and merge code ahead of the spec as an experiment: code behind a feature flag in `nix/feature-flags.nix`, off by default, under `src/features/<name>`.
An experiment joins the spec when its champion opens one pull request holding a construct decision ADR, the spec edit, and the flag turned on.
The ADR is the champion documentation: what the experiment does, what it showed, and which influences it draws on or departs from.
My review and merge of that pull request is the gate.

## Influences

Influences guide the spec, and the spec may depart from one.
Whether an influence is wrong and whether the spec departs from it are separate questions; `docs/influences.md` says what each of the four cases asks for.
A departure is a short "Departs from <influence>: why" line in the ADR that departs, and the why need not be exhaustive.
Where no influence covers a direction, the spec goes ahead anyway, and the ADR says "No influence covers this" and lists the decisions guiding it.
An influence found later that bears on an accepted ADR is added the usual way and linked to that ADR.

## The compiler spec

The compiler spec, `docs/compiler.md`, describes what `unmangc` does beyond the language: its command line, its diagnostics' form, its stages.
It follows a looser lifecycle: its text lands in the same pull request as the code it describes, needs no ADR and no champion, and an agent may merge its own edits to it.
It never hardens, and it can never contradict the language spec.
A compiler choice that is hard to reverse, such as leaving LLVM, is still an ADR.

## Hardening

The rule starts loose: the code that builds `hack/hello.lang` predates the spec and stays as it is, unspecified, until the slice that needs its constructs specifies them or flags them.
Once tier B (FizzBuzz) is reached, the rule is strict: CI fails on language behavior outside the spec that is not behind a flag.
