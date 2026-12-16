---
name: traits
description: Run the influence grid loop, asking the author about one blank cell of docs/influences.md at a time until told to stop, or grow the grids with new features, subjects, and tables. Use when the user invokes /traits or /traits discover.
model: claude-sonnet-5-5
---

# Traits: fill and grow the influence grids

Ask the author about blank cells of the influence grids in `docs/influences.md`, one at a time, until told to stop.
Read `CONTEXT.md` for **Influence grid**, **Feature**, **Influence**, and **Neutral**, and the grids' intro in `docs/influences.md` for the marks.
The loop only ever fills a blank cell; changing a mark is the author's own edit.
`/traits discover` runs [Start](#start), then [Discover](#discover) instead of the loop.

## Start

Create one branch from `main` for the session, unless the session already runs on a branch of its own.
Commit nothing until [Stop](#stop), which formats the file and commits the whole session at once; keep a running record of each answer, the author's words with it, and each ➖ reason, for the pull request.

## Each iteration

1. Pick a cell: `.claude/skills/traits/blanks.sh "<last feature>" "<last subject>" | shuf -n1`, leaving both arguments empty on the first pick.
   If it lists nothing, run it without arguments: when that also lists nothing, every cell is filled, so say so and stop; otherwise pick from that list and say the only blanks left share the last pick's feature or subject.
2. If you are sure the subject lacks the feature, mark the cell ➖ yourself with `mark.sh`, as in step 4, say so in one line, such as "➖ Exceptions in Go: Go has no exceptions.", and pick again without asking.
   When unsure, ask.
3. Ask about the table, the feature and its line from the table's Features list, and the subject, with a short example of the feature in the subject's own syntax, offering ✅ Like, ❌ Dislike, and 😐 Neutral.
   Ask through the harness's structured choice tool, such as `AskUserQuestion` or a decision card, with those three options and free text for anything else; without one, ask in one short message, inviting a why.
   Use each option's description to say what that mark means for this feature as the subject has it, such as "Draw on Rust's exhaustive `match`: every variant handled or it won't compile."
   Put whatever the tool has no room for, such as the example, in a message beside it.
   The author may add a why to a mark, or instead drill in, split the row, or skip.
   A reply holding a mark and a word to stop, such as "Like, stop" or "Neutral /pr", records the mark and then runs [Stop](#stop); say so once, beside the session's first question.
4. Record the answer:
   - ✅ or ❌: run **Influence: write** in `.claude/skills/idea/SKILL.md` with the kind and the subject fixed, the feature in the subject's own terms as the thing, and the author's why if given; then mark the cell `[✅](#<topic>)` or `[❌](#<topic>)`, linking the heading the entry sits under.
   - 😐: mark the cell 😐, with no link and no entry.
   - Mark a cell with `.claude/skills/traits/mark.sh "<table>" "<feature>" "<subject>" "<mark>"`, naming the cell as `blanks.sh` printed it; it refuses a cell that is not blank.
   - Skip: change nothing.
   - Drill in: describe the feature as the subject has it in a few sentences, with one or more short examples in the subject's own syntax, more for a feature with more to it, then ask about the same cell again.
     Write nothing, unless the author asks to save it: then, once the author answers, write it as a GitHub footnote after the cell's mark, such as `[✅](#pattern-matching)[^haskell-pattern-guards]` or `😐[^haskell-pattern-guards]`, defined with the others at the end of the file.
     If the author skips instead, the cell stays blank and the explanation stays in chat; say so in one line.
   - Split: propose two or more rows that each hold one honest judgement, with a name and a Features-list line each, and adjust them until the author agrees.
     Replace the row and its Features-list line with them, in the same place and in the same form: a name linking to its `<a name>` anchor, and the anchor on its line.
     A new row keeps an old cell's ✅ or ❌, with its link and footnote, only where that cell's entry still describes it; every other cell starts blank, including any 😐 or ➖, since the loop re-asks it.
     Once the split is written, pick again rather than re-asking the old cell.
   - "discover": switch to [Discover](#discover), leaving the cell blank.

## Discover

Grow the grids instead of filling them.

First sweep the blanks `blanks.sh` lists for subjects certainly lacking their feature, and mark each ➖ with `mark.sh`, recording a one-line reason; leave an arguable absence blank for the loop to ask.
Say how many cells the sweep marked in one line, then go on.

1. Gather a batch of additions, about five to ten, plus any the author describes:
   - a feature: a name that fits every column of its table, one line in the style of the table's Features list, and which of its subjects have it, to help the author judge it, though its cells still land blank;
   - a subject: a new column of the domain's kind, such as a language or a tool, which the author confirms they have used;
   - a table: a new domain, such as Tools, with its first subjects and features.

   Read the grids first, and never propose a feature, subject, or table already there under any name.
2. Present the whole batch in one message as a numbered list, each item giving its kind, its name, its one line, and a short example: for a feature, a snippet in a subject that has it; for a subject, how it would answer a row or two; for a table, its first subjects and features.
   Then ask once through the harness's structured choice tool, such as `AskUserQuestion` or a decision card, offering Approve all, Review one by one, and Stop, with free text for edits such as "drop 3, rename 5 to Effect handlers"; without one, ask in the same message.
   Approve all accepts every item; free text accepts every item but those it drops, and takes the author's name for each rename; Review one by one asks about each item in turn, accept, rename, or reject; Stop lands nothing from the batch and runs [Stop](#stop), while free text holding edits and a word to stop, such as "drop 2, stop", lands the rest first.
   A subject is accepted only once the author confirms they have used it, which approving the batch does.
3. Land each accepted one blank:
   - feature: a row beside the rows nearest its topic, its name linking `#<anchor>`, and a matching `<a name="<anchor>"></a>**<Name>**: <line>` at the same place in the table's Features list, where the anchor is the name in kebab case and must not match any heading's anchor;
   - subject: a column at the end of the header, with a blank cell in every row;
   - table: a `## <Domain>` section before the first topic section, holding its table, with its header and `| -` separator rows, and a `### Features` list.

   Then mark ➖ each cell of a new feature or subject whose subject certainly lacks the feature, as the sweep does.

Then gather the next batch, until the author says stop or runs out of additions, which ends the session as below, or asks to fill cells, which returns to [Each iteration](#each-iteration).

## Stop

When the author says stop, or the loop finds no blank cell, end the session, unless it changed nothing:

1. Run `nix fmt docs/influences.md` to align the tables; where `nix fmt` cannot fetch its inputs, `pip install mdformat mdformat-gfm mdformat-footnote` and run `mdformat docs/influences.md`, which formats the file the same way.
2. Commit everything in one commit, such as `Fill influence grid cells from a /traits session`, then push the branch and open one pull request for the session.

The pull request's description lists each split, with the rows it made, each answered cell with its mark and the author's words, or the one-line reason for a ➖, and each feature, subject, or table Discover added, then one `Related:` line linking each topic section an entry went under, or `Related: none`.
A ➖ the loop or the sweep marked counts as an answered cell.
Check the list against `git diff main -- docs/influences.md`, so every changed cell is listed and every listed cell changed.
Reply with the pull request's link.
