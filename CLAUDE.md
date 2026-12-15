# CLAUDE.md

This repo is the **`preflight` Claude Code plugin** (see README for the workflow). It contains no
application code; everything here is plugin configuration and Markdown prompts.

## Structure

- `.claude-plugin/plugin.json` — manifest. Only this file and `marketplace.json`
  live in `.claude-plugin/`; all components go at the repo root.
- `.claude-plugin/marketplace.json` — local marketplace (`preflight-dev`) for test installs.
- `commands/*.md` — slash commands, invoked as `/preflight:<filename>`.
  Frontmatter: `description`, optional `argument-hint`, `allowed-tools`. Use `$ARGUMENTS` for input.
- `agents/*.md` — subagents. Frontmatter: `name`, `description`, optional `tools`, `model`.
- `skills/<name>/SKILL.md` — skills. Frontmatter `name` must match the directory;
  `description` decides when Claude loads it, so state *when to use* it.
- `hooks/hooks.json` — hook config. Reference scripts with `${CLAUDE_PLUGIN_ROOT}`,
  never relative or absolute paths.
- `scripts/` — hook scripts. Must be executable (`chmod +x`); they read the hook
  payload as JSON on stdin. Exit 2 blocks and feeds stderr back to Claude.

## Conventions

- Keep the plugin name in `plugin.json` and `marketplace.json` in sync.
- Bump `version` in `plugin.json` (semver) when behaviour changes.
- Keep JSON valid: check with `jq . <file>` after editing.
- Update `README.md` when adding or removing components.

## Testing

- Run `claude --plugin-dir .` from the repo root, then try the command, agent, and skill.
- Use `claude --debug` to see plugin loading and hook execution errors.
