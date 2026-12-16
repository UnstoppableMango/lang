# Domain Docs

How the engineering skills should consume this repo's domain documentation when exploring the codebase.

## Before exploring, read these

- **`CONTEXT.md`** at the repo root, or
- **`CONTEXT-MAP.md`** at the repo root if it exists: it points at one `CONTEXT.md` per context.
  Read each one relevant to the topic.
- **`docs/adr/`**: read ADRs that touch the area you're about to work in.
  In multi-context repos, also check `src/<context>/docs/adr/` for context-scoped decisions.

If any of these files don't exist, **proceed silently**.
Don't flag their absence; don't suggest creating them upfront.
The `/domain-modeling` skill (reached via `/grill-with-docs` and `/improve-codebase-architecture`) creates them lazily when terms or decisions actually get resolved.

## New work

- A feature: a slice (`/to-spec`), broken into ticket issues with blocked-by links (`/to-tickets`); in this repo `/to-spec` writes a slice, and "spec" means `docs/spec.md`.
- A language behavior: a requirement in `docs/spec.md`, landed with the ADR that accepts it; code ahead of it is an experiment behind a feature flag (ADR-0002).
- A compiler behavior: a line in `docs/compiler.md`, in the same pull request as the code.
- A decision that is hard to reverse: an ADR in `docs/adr/` (`/domain-modeling`), numbered from ADR-0001.
- A term: `CONTEXT.md`.

Cite an ADR as `ADR-0007`, so it never reads as an issue number.
Write a plan as tickets, never as a plan file.

## Open decisions

The foundational decisions (paradigm, compilation model, memory strategy, concurrency, pattern matching) are open, each a `ready-for-human` issue holding its candidates and the author's answers so far.
Only an ADR closing its issue settles one.
A milestone may take a provisional stand on one: say so in the ADR that needs it, mark it at each place in the code it shapes, and link the foundational issue, so the stand is found again when that decision lands.
Never present a provisional stand as the decision.
An ADR that departs from an influence says so in a "Departs from <influence>: why" line, and one no influence covers says "No influence covers this" and lists the decisions guiding it.
A construct decision (how one construct is spelled or behaves) is an ADR like any other; a later ADR may supersede it.
Read the issue before asking one of its questions again.
Read `docs/influences.md` too, and cite the entries that bear on the decision.
An influence never rules a candidate in or out, and a trait missing from the list is not a Dislike.

## File structure

Single-context repo (most repos):

```text
/
├── CONTEXT.md
├── docs/adr/
│   ├── 0001-event-sourced-orders.md
│   └── 0002-postgres-for-write-model.md
└── src/
```

Multi-context repo (presence of `CONTEXT-MAP.md` at the root):

```text
/
├── CONTEXT-MAP.md
├── docs/adr/                          ← system-wide decisions
└── src/
    ├── ordering/
    │   ├── CONTEXT.md
    │   └── docs/adr/                  ← context-specific decisions
    └── billing/
        ├── CONTEXT.md
        └── docs/adr/
```

## Use the glossary's vocabulary

When your output names a domain concept (in an issue title, a refactor proposal, a hypothesis, a test name), use the term as defined in `CONTEXT.md`.
Don't drift to synonyms the glossary explicitly avoids.

If the concept you need isn't in the glossary yet, that's a signal: either you're inventing language the project doesn't use (reconsider) or there's a real gap (note it for `/domain-modeling`).

## Flag ADR conflicts

If your output contradicts an existing ADR, surface it explicitly rather than silently overriding:

> _Contradicts ADR-0007 (event-sourced orders), but worth reopening because…_
