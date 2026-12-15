---
name: next
description: Pick the next section from a preflight ROADMAP.md and take it all the way through spec, plan, gaps, quiz, execute, debrief, compound and handoff, in this one session. Use when the user runs /preflight:next, says "next section", "continue the roadmap", or opens a session in a repo with a docs/preflight roadmap and wants to build.
argument-hint: "[problem-slug | path to roadmap, spec or plan | problem-slug N]"
---

# Next

Build **one** section of a roadmap per session, with the user in the hot seat the whole way. The user should finish the session understanding every file that changed.

## Hard rules (Claude enforces these, even if the user pushes back)
1. **One section per session.** After the handoff, stop. Do not start the next section, even if asked. End with the handoff block (see below).
2. **Plans stay small.** If the plan needs more than 7 tasks, do not execute it. Split the section into two in the roadmap (update the table and details) and continue with the first half only.
3. **Scope check.** If the user asks mid-session for something that belongs to another section, or to no section, add it to the roadmap (to the right section, or as a new `todo` section) and say so. Don't build it now. Tiny fixes needed to finish *this* section are fine.
4. **No code before the quiz passes.** The plan's frontmatter must say `quiz: passed` before execution starts.
5. Ask in plain text. **Never use the AskUserQuestion tool or multiple-choice options.**

## Step 1: Pick the section
0. **If an argument was given, use it and don't ask.** It can be:
   - a problem slug (`ado-sync`) → that problem's roadmap
   - a path to a `ROADMAP.md`, a problem folder, or a section folder / its `spec.md` or `plan.md` → that roadmap, and that section if a section was named
   - a section reference like `ado-sync 3` → section 3 of that roadmap
   If it doesn't match anything, list the roadmaps that exist with their paste-ready commands and stop.
1. Otherwise find roadmaps: `docs/preflight/*/ROADMAP.md`. If there are none, tell the user to run `/preflight:breakdown` first and stop. If several have unfinished sections, list each with its paste-ready command (`/preflight:next <slug>`) and ask which one.
2. If a section is `in-progress`, don't silently start another. Show which step it reached (look at what exists in its section folder and the plan's frontmatter) and ask: **resume** or **reset** (reset = delete that section's spec/plan, set it back to `todo`).
3. Otherwise pick the first `todo` section whose dependencies are all `done`. If none is ready, say what's blocking and stop.
4. Set its status to `in-progress` in the table. Create `docs/preflight/<problem>/sections/NN-<section-slug>/`.
5. Tell the user in 3 lines: which section, its goal, and its "done when".

## Step 2: Load context
Read, and keep it short when you summarise it to the user:
- `BRAINSTORM.md` and the roadmap, especially the **Handoff** notes of finished sections this one depends on
- `docs/solutions/`: grep tags, components and symptoms related to this section, and read the matches
- `tests/LEDGER.md` if it exists, for the features this section touches
- The code this section will change

## Step 3: Run the section
Run each step by following its skill. Announce each step in one line ("Step 3/8: gaps") so the user knows where they are.

1. **spec**: follow `preflight:spec` → `spec.md`
2. **plan**: follow `preflight:plan` → `plan.md` (≤7 tasks, with the test behaviours approved via `preflight:tests`)
3. **gaps**: follow `preflight:gaps` → answers folded into `plan.md`
4. **quiz**: follow `preflight:quiz` in plan mode → `quiz: passed`
5. **execute**: see below
6. **debrief**: follow `preflight:debrief` → `debrief.md`
7. **compound**: follow `preflight:compound` for anything non-obvious learned. If nothing was, say so and skip.
8. **handoff**: see below

## Execute
- Work through the plan's tasks in order. For each task: write the approved tests for it first, then the code, then run the tests.
- After each task, tell the user in 2–3 lines: what changed, in which files, and the test result. Don't dump code they didn't ask to see.
- Only write tests for behaviours approved in the plan. Never add extra tests on your own.
- If the plan turns out to be wrong (a hidden dependency, a wrong assumption), **stop**, explain it, agree on the change with the user, and update `plan.md` before continuing. If the fix would push the plan past 7 tasks, apply hard rule 2.
- There is no separate code-review or scoring step. The debrief replaces it.

## Handoff
1. In `ROADMAP.md`, set the section's status to `done` and fill in its **Handoff** with 3 lines:
   - **Built:** what exists now
   - **Changed from plan:** what differed, or "nothing"
   - **Next should know:** what the following sections need to know
2. If the section revealed new work, add it as new `todo` sections and tell the user.
3. End with the handoff block below, then stop.

## Handoff block
The user moves between sessions by copying from this block, so it must be the **last thing in the message**, with real paths (never placeholders) and the command in its own code block so it copies in one go:

````
Section N of M done: <section title>

Files
  Roadmap:  docs/preflight/<problem>/ROADMAP.md
  Spec:     docs/preflight/<problem>/sections/NN-<slug>/spec.md
  Plan:     docs/preflight/<problem>/sections/NN-<slug>/plan.md
  Debrief:  docs/preflight/<problem>/sections/NN-<slug>/debrief.md
  Learned:  docs/solutions/<category>/<slug>.md   (only if compound wrote one)

Next section: <N+1>. <title>
Next session, paste this:
```
/preflight:next <problem>
```
````

If every section is done, replace the last part with "Roadmap complete" and suggest `/preflight:breakdown` for the next problem.

**Stopping early.** If the session ends before the handoff (the user says `stop`, the context is running out, or they need a break), still end with this block: list the files written so far, say which step was reached (for example "stopped at quiz, 4 of 6 tasks ✅"), and give `/preflight:next <problem> <N>` to resume this section.
