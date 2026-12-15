---
name: traits
description: Run the influence grid loop, asking the author about one blank cell of docs/influences.md at a time until told to stop. Use when the user invokes /traits.
argument-hint: (none)
---

# Traits: fill the influence grids one cell at a time

Ask the author about blank cells of the influence grids in `docs/influences.md`, one at a time, until told to stop.
Read `CONTEXT.md` for **Influence grid**, **Feature**, **Influence**, and **Neutral**, and the grids' intro in `docs/influences.md` for the marks.
The loop only ever fills a blank cell; changing a mark is the author's own edit.

## Start

Create one branch from `main` for the session, unless the session already runs on a branch of its own.
Every answered cell is one commit on it.

## Each iteration

1. Pick a cell: `.claude/skills/traits/blanks.sh "<last feature>" "<last subject>" | shuf -n1`, leaving both arguments empty on the first pick.
   It lists every blank cell in every table, as table, feature, and subject, without the last pick's feature or subject.
   If it lists nothing, run it without arguments: when that also lists nothing, every cell is filled, so say so and stop; otherwise pick from that list and say the only blanks left share the last pick's feature or subject.
2. If you are sure the subject lacks the feature, mark the cell ➖ yourself, commit it as in step 5, say so in one line, such as "➖ Exceptions in Go: Go has no exceptions.", and pick again without asking.
   When unsure, ask.
3. Ask in one short message: the table, the feature and its line from the table's Features list, the subject, and "✅, ❌, or 😐? Add a why if you have one."
4. Record the answer:
   - ✅ or ❌: run **Influence: write** in `.claude/skills/idea/SKILL.md` with the kind and the subject fixed, the feature as the subject has it for the thing, and the author's why if given; then mark the cell `[✅](#<topic>)` or `[❌](#<topic>)`, linking the heading the entry sits under.
   - 😐: mark the cell 😐, with no link and no entry.
   - Skip: change nothing.
5. Unless the author skipped, run `nix fmt` so the table stays aligned, then commit the cell, such as `Mark Exceptions in C# ❌`.

Any other reply, such as a question about the feature, gets a short answer and then the same cell asked again.

## Stop

When the author says stop, or the grids have no blank cell, push the branch and open one pull request for the session, unless no cell was answered.
Its description lists each answered cell with its mark and the author's words, then one `Related:` line linking each topic section an entry went under, or `Related: none`.
Reply with its link.
