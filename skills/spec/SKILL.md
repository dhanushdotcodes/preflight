---
name: spec
description: Write a short spec for one roadmap section by grilling the user with open questions (no multiple choice), ending in acceptance criteria. Use as step 1 of /preflight:next, or when the user asks to spec or define a section or small change.
---

# Spec

A spec for **one section**, short enough to read in two minutes. It says *what* and *why*, not *how*. The plan handles the how.

## Rules
- One question per message, in plain text. **Never use the AskUserQuestion tool or lettered options.**
- Each question may include your suggested answer ("My default: … — reply `ok` or tell me otherwise"). The user can type `ok` to accept it.
- Read the code, the roadmap and `BRAINSTORM.md` before asking anything they already answer. Don't re-ask what the brainstorm settled.
- Aim for 3–8 questions. Stop when you could write acceptance criteria that a stranger could check.

## What to grill on
- The exact behaviour at the edges: empty input, errors, timeouts, duplicates, permissions
- What the user will run, click or read to see that it works
- What must **not** change (existing APIs, data, behaviour)
- What's out of scope for this section, even if it's related

## Output
Write `docs/preflight/<problem>/sections/NN-<slug>/spec.md`:

```markdown
---
section: NN
title: <title>
type: feature | fix | refactor | spike | chore
status: approved
---
# <title>
## Goal
(2–3 lines, from the roadmap, sharpened)
## Behaviour
(short bullets: what happens, including edge cases)
## Acceptance criteria
- [ ] AC1: <checkable statement>
- [ ] AC2: ...
## Must not change
## Out of scope
```

For a **spike**, replace Behaviour/Acceptance criteria with **Questions to answer** and **Findings go to**: the spike ends in a findings doc, not finished code.

Show the spec and ask the user to type **approved**. Any other reply means edit it and show it again.

After it's approved, print its full path on its own line: `Spec: docs/preflight/<problem>/sections/NN-<slug>/spec.md`. If this skill was run on its own (not from `/preflight:next`), finish with the paste-ready command to continue in a new session: `/preflight:next <problem> <NN>`.
