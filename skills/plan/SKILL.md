---
name: plan
description: Turn one section's approved spec into a small implementation plan of at most 7 tasks, with the test behaviours agreed with the user first. Use as step 2 of /preflight:next, or when the user asks to plan an approved spec.
---

# Plan

A plan the user can hold in their head. **Never more than 7 tasks.**

## Step 1: Three-sentence check
Before writing tasks, explain the whole change in at most 3 sentences: what gets built, where it lives, and how it's verified. If you can't, the section is too big. Tell the user and split it in the roadmap (see `preflight:next`, hard rule 2).

## Step 2: Test behaviours
Follow `preflight:tests` (propose mode): propose the behaviours to test as one-line Given/When/Then statements, each tied to an acceptance criterion. The user approves, cuts or adds. Only approved behaviours get tests.

## Step 3: Write the plan
Write `docs/preflight/<problem>/sections/NN-<slug>/plan.md`:

```markdown
---
section: NN
spec: spec.md
status: draft
quiz: pending
---
# Plan: <title>

<the 3-sentence summary>

## Test behaviours (approved)
- B1 (AC1): Given …, when …, then …
- B2 (AC2): ...

## Tasks
### T1: <title>
- **Files:** <create/modify paths>
- **Tests:** B1
- **Done when:** <one line>
### T2: ...

## Open assumptions
(filled by preflight:gaps)
```

Rules for tasks:
- Order them so the code still works after each one.
- Each task touches few files and has a one-line "done when".
- No task exists only for something on the spec's Out of scope list.
- More than 7 tasks → stop and split the section instead.

Show the plan in short form (task titles and files), print its full path on its own line (`Plan: docs/preflight/<problem>/sections/NN-<slug>/plan.md`), and move on to `preflight:gaps`. Approval happens after gaps and quiz.

If this skill was run on its own (not from `/preflight:next`), finish with the paste-ready command to continue in a new session: `/preflight:next <problem> <NN>`.
