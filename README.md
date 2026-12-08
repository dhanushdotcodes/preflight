# preflight

A starter template for a [Claude Code](https://code.claude.com) plugin.

## Layout

```
.claude-plugin/
  plugin.json        # plugin manifest (name, version, description, author)
  marketplace.json   # local marketplace so the plugin can be installed for testing
commands/            # slash commands, one Markdown file each -> /preflight:<name>
agents/              # subagents, one Markdown file each
skills/<name>/SKILL.md  # skills Claude loads when their description matches
hooks/hooks.json     # hook config; scripts referenced via ${CLAUDE_PLUGIN_ROOT}
scripts/             # hook scripts and helpers
```

## Try it locally

```sh
claude --plugin-dir .
```

Or install it through the bundled local marketplace:

```
/plugin marketplace add /path/to/preflight
/plugin install preflight@preflight-dev
```

Then run `/preflight:hello`.

## Make it yours

1. Rename the plugin in `.claude-plugin/plugin.json` and `marketplace.json`.
2. Replace or delete the example command, agent, skill, and hook.
3. Bump `version` on each release.
