---
name: idea
description: Record a language idea in the tracker, or an influence in docs/influences.md, without triaging it. Use when the user invokes /idea or explicitly asks to record, capture, or jot down an idea.
argument-hint: <the idea, in your own words>
---

# Idea: record it and get out of the way

Record each idea the author gives you, fast, in the author's own words.
Recording is the whole job: shaping, blocking, and deciding belong to `/triage` and the grillings.
Read `CONTEXT.md` for **Idea** and **Influence**, and `docs/agents/issue-tracker.md` for how to reach GitHub.

## Steps

1. Split the argument into ideas, one record each.
2. Sort each idea into one of three homes, in this order:
   - **Influence**: a trait of another language the author likes or dislikes, such as "I want Rust's `?`".
     It goes to `docs/influences.md` alone, with no idea issue beside it.
   - **Owned idea**: an open issue already owns the question it bears on, typically a decision (`ready-for-human`, #97-#101) or a milestone grilling (`wayfinder:grilling`).
     List open issues and read the likely owners before choosing one.
   - **New idea**: everything else, including an idea whose owner you are unsure of.
3. Write the record:
   - **Influence**: follow [Influence: land](#influence-land), which runs [Influence: write](#influence-write) on its branch.
   - **Owned idea**: comment on the owner.
   - **New idea**: open an issue labelled `needs-triage` and nothing else, with a short title you write.
     When a possible owner exists, add `May belong to #N.` to the body.
   - Every record's body (the issue, the comment, or the influence pull request's description) is the author's words verbatim as a quote, then one `Related:` line linking each decision, grilling, or influence section it touches, or `Related: none`.
4. Reply with one link per record and the home each went to, so a wrong guess is easy to move.

The step is done when every idea in the argument has exactly one record and its link.

## Influence: write

Add one line under its topic heading in `docs/influences.md`, in the file's own form: Like or Dislike, the language, the thing, and, when the author gave one, why.
Add the heading if the topic is new.
Read Like or Dislike and the language from the author's words, unless the caller fixes them.
When an entry already has the same trait, kind, and language, and the author gives a why it lacks, extend that line with the why instead of adding a second; a trait with an entry of the other kind gets its own line.

This part writes the file and nothing else; how the change reaches `main` is the caller's to decide.

## Influence: mark

Find the cell for the line in the influence grids at the top of `docs/influences.md`: a row whose line in its table's Features list means the trait, and a column of the same table naming the trait's subject.
Mark the cell only if exactly one row and one column match and the cell is blank: ✅ for a Like or ❌ for a Dislike, linked to the topic heading holding the line, as in `[✅](#errors)`.
Then run `nix fmt -- docs/influences.md` to realign the table.
Leave a marked cell alone, and say in the reply what it holds.
With no single match, leave the grid alone; never add a row, a column, a table, or a footnote.

## Influence: land

`/idea`, `/like`, and `/dislike` land each influence alone: create a branch from `main`, run **Influence: write**, and for `/like` and `/dislike` run [Influence: mark](#influence-mark), then open a pull request holding that one line, or that one extended line, and its cell, so each influence merges on its own.
The pull request's description is the author's words verbatim as a quote, then one `Related:` line linking each decision, grilling, or influence section it touches, or `Related: none`.

## Questions

Ask at most one question per run, and only for what the record cannot exist without:

- what the idea is, when the words leave it unclear;
- Like or Dislike, or the language, when neither can be read off.

Everything else, including an influence's missing why, record as given and let the reply's links carry any doubt.
