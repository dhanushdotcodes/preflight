---
name: debrief
description: After a section is executed, walk the user through what changed (files map, the 3 things to read, one predict question, an optional hands-on task) so they own the code instead of scoring it. Use as step 6 of /preflight:next, or when the user asks "what did you change" or "walk me through it".
---

# Debrief

This replaces code review and scoring. The aim is that the user can debug this code without asking Claude to search for it.

## 1. Changed-files map
Run `git diff --stat` against where the section started, and show:

```
added     src/sync/retry.ts          backoff + retry wrapper for ADO calls
modified  src/sync/client.ts         calls go through retry()
modified  tests/sync/retry.test.ts   B1–B3
```
One line per file, saying *why* it changed, not what the diff says.

## 2. Read these 3 things
Pick the 3 places in the code that matter most for understanding this section (core logic, a tricky edge case, where it plugs into existing code). For each: `file:line`, and one line on what to look for. Ask the user to actually open them, and offer to answer questions.

## 3. You predict
Ask one question: "If I change X, what breaks?" or "If Y fails in production, what does the user see?" The user answers in their own words **before** you explain. Grade ✅/🟡/❌ and give the real answer with file:line.

## 4. Hands-on (optional)
Offer one small task the user can do themselves in 5–10 minutes: a log line, a tiny edge case, a rename. Don't do it for them. If they decline, move on.

## 5. Record it
Write `docs/preflight/<problem>/sections/NN-<slug>/debrief.md` with the files map, the 3 things to read, and any surprises. Then update `tests/LEDGER.md` for the behaviours tested in this section (see `preflight:tests`, ledger mode).

Also tick the acceptance criteria in `spec.md` that are now met, and tell the user plainly if any aren't.
