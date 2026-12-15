---
name: breakdown
description: Brainstorm a big problem with the user until it is understood, then break it into small sections (feature, fix, refactor, spike, chore) and write a ROADMAP.md. Use at the start of any problem too big for one session, or when the user says "breakdown", "new problem", "let's plan this out", or "where do I start".
argument-hint: "[problem description | problem-slug to resume]"
---

# Breakdown

Turn a big, fuzzy problem into a roadmap of small sections. Each section is then built in its own session with `/preflight:next`.

This skill writes **no code, no specs and no plans**. Its only outputs are `BRAINSTORM.md` and `ROADMAP.md`.

## Hard rules
- Ask **one question per message**, in plain text. **Never use the AskUserQuestion tool and never offer lettered or multiple-choice options.** The user answers in their own words.
- When the code can answer a question, read the code instead of asking.
- Push back on vague answers ("make it better", "clean it up", "it should be fast"). Ask what that means in practice: what they would see, measure or demo.
- Controls the user can type at any time: `skip`, `back`, `where are we`, `stop` (save the notes so far and exit).

## Phase 1: Brainstorm

0. If the argument is an existing `<problem-slug>` (or a path into `docs/preflight/<problem-slug>/`), resume: read its `BRAINSTORM.md`, summarise it in 3–5 lines, and continue from the first empty section.
1. Ask for the problem in the user's own words if they didn't give it.
2. Search `docs/solutions/` and `docs/preflight/` for related earlier work, and read the parts of the repo the problem touches. Tell the user in 3–6 lines what you found, so you both start from the same picture.
3. Have a conversation, one question at a time, following up on each answer. Cover:
   - **What's wrong or missing**, and how they noticed it
   - **Why now**, and what happens if it isn't done
   - **What already exists** (correct your summary from step 2 with their input)
   - **Constraints**: deadlines, things that can't change, code they don't want touched
   - **Done from the outside**: what they would demo, run or check to know it's solved
   - **Out of scope**: what this is explicitly *not*
4. Keep notes as you go in `docs/preflight/<problem-slug>/BRAINSTORM.md`:

```markdown
---
problem: <problem-slug>
date: YYYY-MM-DD
---
# <Problem title>
## Problem statement
(written at the checkpoint)
## What's wrong / missing
## Why now
## What exists today
(with file paths)
## Constraints
## Done looks like
## Out of scope
## Open questions
```

### Checkpoint: problem statement
Write a problem statement of 3–5 sentences and show it to the user. They must reply **confirmed**, or correct it. If they correct it or can't agree with it, keep brainstorming. Do not start Phase 2 until the statement is confirmed.

## Phase 2: Breakdown

Split the confirmed problem into sections. Every section has one type:

| Type | Meaning |
|---|---|
| feature | New behaviour you can see or run |
| fix | Something broken gets repaired |
| refactor | Structure changes, behaviour stays the same |
| spike | An unknown to investigate; ends in findings, not finished code |
| chore | Setup, config, migrations, cleanup |

Sizing rules:
- One section = one session = a plan of **at most 7 tasks**.
- Each section's goal must fit in 2–3 lines. If it doesn't, split it.
- Each section ends in something the user can run, see or read.
- Put spikes first when other sections depend on what they find. Don't plan features on guesses.

Present the list as a short table (number, title, type, depends on, one-line goal). The user can reorder, merge, cut, add or rename sections. Iterate until they type **approved**.

## Write the roadmap

Write `docs/preflight/<problem-slug>/ROADMAP.md` in exactly this format. The SessionStart hook and `/preflight:next` parse the table, so keep its columns and the status words `todo`, `in-progress`, `done`.

```markdown
---
problem: <problem-slug>
title: <Problem title>
created: YYYY-MM-DD
---
# Roadmap: <Problem title>

<problem statement>

Background: [BRAINSTORM.md](BRAINSTORM.md)

| # | Section | Type | Status | Depends on |
|---|---------|------|--------|------------|
| 1 | <title> | spike | todo | - |
| 2 | <title> | feature | todo | 1 |

## 1. <title>
- **Type:** spike
- **Goal:** <2–3 lines>
- **Depends on:** -
- **Done when:** <what the user can run, see or read>
- **Handoff:** _(filled in when the section is done)_

## 2. <title>
...
```

## Finish
End with this block, filled in, as the very last thing in your message:

````
Roadmap ready: N sections

Files
  Brainstorm: docs/preflight/<problem-slug>/BRAINSTORM.md
  Roadmap:    docs/preflight/<problem-slug>/ROADMAP.md

Next session, paste this:
```
/preflight:next <problem-slug>
```
````

If the user types `stop` before the roadmap is written, end with the same block, listing `BRAINSTORM.md` and giving `/preflight:breakdown <problem-slug>` as the command to paste, so the brainstorm can be resumed.

Then stop. Do not start the first section in this session, even if the user asks. Explain that each section gets a fresh session so its context stays clean.
