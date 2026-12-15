---
name: compound
description: Save what was just learned (a fixed bug, a gotcha, a decision) as a searchable doc in docs/solutions/, so future sessions find it when planning and debugging. Use as step 7 of /preflight:next, or after "it works", "fixed", "remember this for the repo".
---

# Compound

Every session starts with no memory of earlier ones. `docs/solutions/` is the repo's memory, and it only helps if it can be searched and actually gets searched.

## When
After something non-obvious: a bug that took real investigation, a library gotcha, a performance fix, a design decision and its reason, a convention you uncovered. Skip trivial fixes (typos, obvious errors). If a section taught nothing non-obvious, say so and skip.

## Steps
1. **Extract** from the session: the symptom (error text or behaviour), root cause, fix, why it works, and how to prevent it. If anything is unclear, ask the user at most 2 questions.
2. **Check for duplicates.** Grep `docs/solutions/` for the same tags, components or error text. If a close match exists, update it instead of creating a new file.
3. **Write** `docs/solutions/<category>/<slug>.md`. Categories: db, backend, frontend, infra, testing, tooling, performance, security, decisions (add one if none fits).

```markdown
---
title: <short and searchable>
date: YYYY-MM-DD
category: <category>
tags: [<5 to 8 keywords someone would grep for>]
components: [<paths or modules involved>]
symptoms: ["<exact error text or observed behaviour>"]
root_cause: <one line>
section: <docs/preflight/<problem>/sections/NN-slug, if any>
status: active
---
## Problem
## Root cause
## Fix
(the smallest code or config change, with file paths)
## Why it works
## Prevention
(a test, a lint rule, or a rule for future plans: "When touching X, always Y")
## Related
```

4. **Make it findable.** Make sure CLAUDE.md (or AGENTS.md) contains this line once:
   `Before planning, debugging or reviewing, search docs/solutions/ (grep tags, symptoms, components) and read the docs that match.`
5. **Report** the path, its tags, and one sentence on when a future session will come across it.

## Keeping it healthy
If a new fix makes an older doc wrong, set the old one to `status: superseded` and link it to the new one. Never leave two docs that contradict each other.
