---
name: gaps
description: Before executing a plan, list every assumption Claude is making with a confidence level, then ask the user open questions only about the low-confidence ones, each with Claude's default answer. Use as step 3 of /preflight:next, or when the user says "what are you unsure about" or "grill me on the gaps".
---

# Gaps

Find what the plan leaves unclear *before* code is written, without wasting the user's time on obvious choices.

## Step 1: List assumptions
Read the plan, spec and the code it touches. List every execution detail the plan doesn't pin down that you'd otherwise decide silently: names, file locations, error handling, data shapes, library choices, migration order, config, edge-case behaviour.

Give each one a confidence:
- **high**: the code or spec makes it clear (cite file:line)
- **low**: you'd be guessing, or a wrong guess would be costly to undo

Show the user the full list in one compact message: high-confidence items as one line each, low-confidence items numbered.

## Step 2: Ask about the low-confidence ones
One question per message, in plain text. **Never use the AskUserQuestion tool and never offer lettered or multiple-choice options.**

Format each question like this:

> **Gap 3 of 5:** How should a timed-out ADO call be handled, given `client.ts:42` has no retry today?
> **My default:** retry twice with backoff, then mark the sync as failed. Reply `ok`, or tell me what you want.

- `ok` accepts the default. Anything else, the user types themselves.
- If the user's answer raises a new gap, ask about it too.
- The user can also say "promote N" to turn a high-confidence item into a question.

## Step 3: Fold answers into the plan
Write the decisions into `plan.md` under **Open assumptions** (as resolved decisions), and edit any task they change. If the answers push the plan past 7 tasks, stop and split the section.
