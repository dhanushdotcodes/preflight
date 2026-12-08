---
name: example-skill
description: Example skill. Use when the user asks for a preflight checklist before committing or shipping a change.
---

# Preflight checklist

Before a change is committed or shipped, walk through:

1. **Diff review** — run `git diff` and confirm every change is intentional.
2. **Tests** — run the project's test command and confirm it passes.
3. **Lint / format** — run the project's linters and formatters.
4. **Secrets** — make sure no keys, tokens, or `.env` files are staged.
5. **Docs** — update README / CLAUDE.md if behaviour changed.

Report each step as pass / fail / skipped, with the evidence.
