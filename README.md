# preflight

A Claude Code plugin that keeps **you** in the hot seat.

Claude writes code faster than you can understand it. That leads to 50-task plans, test suites nobody knows, and debugging code you never built in your head. Preflight closes that gap with three rules:

1. **Big problems become small sections.** Each section fits in one session, with a plan of at most 7 tasks.
2. **One section per session.** Every session starts with a clean context, and Claude makes you start a new one.
3. **You explain before Claude builds.** You answer open questions about gaps, pass a free-text quiz on the plan, and get a debrief afterwards (no multiple choice, no scoring reviewer).

## Flow

```
/preflight:breakdown         one session per big problem
  brainstorm → problem statement ✔ → sections → ROADMAP.md

/preflight:next              one new session per section
  spec → plan (≤7 tasks) → gaps → quiz → execute → debrief → compound → handoff
```

## Skills

| Skill | When | What it does |
|---|---|---|
| `breakdown` | Start of a big problem | Brainstorms with you until a problem statement is confirmed, then splits it into feature / fix / refactor / spike / chore sections in `ROADMAP.md` |
| `next` | Each new session | Picks the next ready section and runs it through every step below, then hands off and stops |
| `spec` | Step 1 | Open-question grilling, then a short spec with acceptance criteria |
| `plan` | Step 2 | 3-sentence check, approved test behaviours, at most 7 tasks |
| `gaps` | Step 3 | Lists Claude's assumptions with confidence and asks only about the low-confidence ones, each with a default you can `ok` |
| `quiz` | Step 4, or any time | You answer free-text questions. Plan mode is a pass/fail gate before code. Topic mode quizzes you on any part of the repo |
| `debrief` | Step 6 | Changed-files map, 3 things to read, one "you predict" question, an optional hands-on task. Replaces code review |
| `compound` | Step 7 | Saves non-obvious learnings to `docs/solutions/` |
| `runbook` | Any time | Turns the commands Claude ran this session (setup, curl requests, debugging) into a step-by-step Markdown doc you can run yourself; asks for the name and path, and replaces secrets with placeholders |
| `tests` | Plan, debrief, or any time | A test ledger (`tests/LEDGER.md`): agree on behaviours before tests are written; audit an existing suite one area at a time |

## Moving between sessions

You never copy file names by hand. Every session ends with a block listing the files it wrote (brainstorm, roadmap, spec, plan, debrief) and a command to paste into the next session:

```
/preflight:next ado-sync        # next ready section of that problem
/preflight:next ado-sync 3      # a specific section (resume or redo)
/preflight:breakdown ado-sync   # resume an unfinished brainstorm
```

A **PostToolUse hook** also prints the path the moment any preflight doc is saved, once per file per session:

```
Preflight saved Plan: docs/preflight/ado-sync/sections/02-retry-handling/plan.md  |  new session: /preflight:next ado-sync 2
```

`/preflight:next` also accepts a path to a roadmap, spec or plan. When you open a session, the **SessionStart hook** prints the same thing for every unfinished roadmap:

```
Preflight: ADO sync: 2/6 done, next: 3. Retry handling
  roadmap: docs/preflight/ado-sync/ROADMAP.md
  paste:   /preflight:next ado-sync
```

## Files it writes in your repo

```
docs/preflight/<problem>/
  BRAINSTORM.md
  ROADMAP.md
  sections/NN-<slug>/spec.md, plan.md, debrief.md
docs/solutions/<category>/<slug>.md
tests/LEDGER.md
docs/runbooks/<name>.md      (or wherever you choose)
```

## Install

```sh
claude --plugin-dir /path/to/preflight
```

Or through the bundled local marketplace:

```
/plugin marketplace add /path/to/preflight
/plugin install preflight@preflight-dev
```

## Layout

```
.claude-plugin/plugin.json, marketplace.json
skills/<name>/SKILL.md
hooks/hooks.json
scripts/roadmap-status.sh, announce-doc.sh
```
