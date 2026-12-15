---
name: runbook
description: Turn the commands Claude ran in this session (shell commands, curl/API requests, setup steps, file edits) into a step-by-step Markdown runbook the user can run themselves. Use when the user says "runbook", "document the commands", "write down what you ran", "I want to do this myself", or wants to repeat a setup, debugging or API check by hand.
---

# Runbook

The user wants to be able to do it themselves: run the setup, reproduce the error, send the curl request. This skill turns what Claude did in this session into a document a person can follow, command by command.

## Rules
- Ask in plain text. **Never use the AskUserQuestion tool or multiple-choice options.**
- Only include commands that were actually run in this session. Never invent a step or "clean up" a command into one that wasn't run. If a step is needed but wasn't run (for example, an install that was already done), add it under **Prerequisites** and mark it _not run in this session_.
- **Never write secrets.** Replace tokens, passwords, API keys, cookies and `Authorization` headers with placeholders like `$API_TOKEN`, and list each placeholder under **Variables**.

## Step 1: Collect the commands
1. Go through this session's conversation in order and collect every shell command (Bash tool calls), including curl and other API requests, with:
   - the command, exactly as run (secrets replaced)
   - the directory it ran in, if it matters
   - whether it worked, and the key output (one line or a short excerpt, never a full dump)
2. If earlier parts of the session were summarised and commands are missing, read the session transcript: the newest `.jsonl` in `~/.claude/projects/<project-dir-with-slashes-as-dashes>/`. Take the `command` input of each `Bash` tool use, and its result.
3. Also note file changes Claude made with Edit/Write as manual steps ("In `config/app.yml`, set `retries: 3`"), because the user will have to make them too.
4. Sort each command into one of these:
   - **step**: changes state or checks the thing the user cares about (install, build, migrate, run, curl, test)
   - **lookup**: read-only exploration (`ls`, `cat`, `grep`, `git status`)
   - **failed/retried**: a command that failed and was then corrected. Keep the failure only if it teaches something (show the error and what fixed it). Otherwise keep only the corrected version.
5. If the user named a scope ("just the setup", "only the curl calls", "from when we started debugging"), keep only that part.

## Step 2: Write the draft
Show the draft in the chat first, in this format:

````markdown
# <Title>

<1–2 lines: what this runbook does and when to use it>

_Generated from a Claude Code session on YYYY-MM-DD._

## Prerequisites
- <tools, access, env, anything not run in this session>

## Variables
| Name | What it is | Where to get it |
|------|------------|-----------------|
| `$API_TOKEN` | ... | ... |

## Steps

### 1. <what this step does>
```sh
cd <dir>   # only if it matters
<command>
```
**Expect:** <key output, or how to tell it worked>
**If it fails:** <the error seen in this session and the fix, if any>

### 2. ...

## Lookups used
<read-only commands, one line each with what they're for: useful for finding things yourself>

## Files changed by hand
<edits Claude made that the user would need to make, if any>
````

Keep commands copy-pasteable: one command per block unless the commands must run together, and no shell prompts (`$`) in front of them.

## Step 3: Ask for the name and the path
After showing the draft, ask in one message:
- **Name** for the doc (suggest one, like `setup-local-db.md`), and
- **Path** to save it in (suggest `docs/runbooks/` in this repo).

If the user already gave a name or path when they asked for the runbook, use it and only ask for what's missing. `ok` accepts your suggestions. Add `.md` if the name doesn't end with it.

## Step 4: Save
1. Create the folder if it doesn't exist. If the file already exists, ask whether to overwrite it or pick a new name.
2. Before writing, check the file once more for secrets.
3. Write it, then report the full path and the number of steps.
