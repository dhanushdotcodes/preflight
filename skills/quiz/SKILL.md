---
name: quiz
description: Reverse grill where Claude asks and the user answers in free text, with no options. Plan mode is a pass/fail gate on a section's plan before any code is written; topic mode quizzes the user about any part of the repo (db, backend, a feature, tests, random) until they stop. Use as step 4 of /preflight:next, or for "quiz me", "test my understanding".
---

# Quiz

Claude asks, the user explains. The goal is to find the gaps in the user's picture of their own code, not to show what Claude knows.

## Rules for every question
- One question per message. **No options, no multiple choice, never the AskUserQuestion tool.** The user types the answer.
- Wait for the answer. Never answer your own question first. No hints unless the user types `hint`.
- Grade it ✅ correct, 🟡 partial or ❌ wrong, then give the real answer in 2–4 lines with evidence (file:line or plan line).
- If the user's answer is sensible but the code says otherwise, say so and log it as a finding (possible bug or misleading name).
- Rotate kinds; never three of the same in a row:
  - **Recall**: "Which file will hold the retry logic after this?"
  - **Trace**: "A request hits POST /sync. Walk me through every layer."
  - **What if**: "What happens if the ADO call times out?"
  - **Change**: "Where would you add field Z, and what else must change?"
  - **Why**: "Why does T3 come before T4?"
  - **Spot it**: a real snippet of ≤15 lines: what's risky about it?

Controls: `hint`, `skip`, `harder`, `easier`, `deeper`, `score`, `stop`.

## Plan mode (gate before execution)
Used by `/preflight:next`, or `/preflight:quiz plan`.

1. Build the question bank only from `plan.md`, its `spec.md` and the code they touch.
2. Ask in **random order**, not plan order: at least one question per task, plus 3 whole-plan questions (why this order; one thing that's out of scope; what breaks first if an assumption is wrong).
3. Passing:
   - 🟡 → a follow-up until it's ✅.
   - ❌ → work it out: either the user misunderstood (explain, then ask a *fresh* question on that task later), or **the plan is unclear or wrong**. Then agree on the fix, edit the plan and requiz that task.
   - `skip` doesn't count as a pass. `stop` leaves `quiz: pending`.
4. When every task and whole-plan question has ended at ✅, set the plan's frontmatter to `status: approved` and `quiz: passed YYYY-MM-DD`. Show a short scorecard and any edits made to the plan.

If the plan is edited after it passed, set `quiz: pending` again.

## Topic mode (any time, any session)
`/preflight:quiz db`, `backend`, `tests`, a feature, a folder, or `random`.

1. Study the topic silently (code, schema, tests, `tests/LEDGER.md`, `docs/solutions/`, `docs/preflight/`). Build a private bank of 10–15 questions with answer keys citing file:line. Never show the bank.
2. Tell the user the topic and scope, then ask Q1. Start at medium. Two ✅ in a row → harder; two ❌ → easier, same area.
3. Keep going until the user says `stop`. Never end the quiz yourself; study more code if the bank runs out.
4. On stop: scorecard (counts, weakest areas) and findings. Offer to save findings to `docs/quiz/YYYY-MM-DD-<topic>.md` or turn one into a `preflight:compound` note or a new roadmap section.
