---
name: dislike
description: Record a Dislike, a trait of another language the author wants the language to steer away from, in docs/influences.md. Use when the user invokes /dislike.
argument-hint: <the language, the trait, and optionally why>
---

# Dislike: record an influence the command already names

Record each trait in the argument as a **Dislike** in `docs/influences.md`.
The command fixes the kind, so never read it from the author's words and never ask for it.
Read `CONTEXT.md` for **Influence** and **Dislike**.

## Steps

Follow **Influence: land** in `.claude/skills/idea/SKILL.md`, which runs **Influence: write** on its branch; the two own how an influence line is written and landed, with two differences:

- Skip sorting: every trait in the argument is an influence, and every one is a Dislike.
- Ask only for a missing language when the trait plainly comes from one, never for a why or for Dislike or Like.

If a trait already has an entry, say so and link it instead of adding a second one, unless the author gives a why the entry lacks, which extends it; any other change to an entry, or removing one, is not this skill's job.

The step is done when every trait in the argument has one pull request or an existing entry, and the reply links each.
