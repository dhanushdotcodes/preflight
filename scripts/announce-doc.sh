#!/usr/bin/env bash
# PostToolUse hook (Write|Edit): when a preflight doc is saved, show its path and
# the command to paste into a new session. Prints once per file per session. Never blocks.
set -uo pipefail

payload="$(cat || true)"
field() { printf '%s' "$payload" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -n1; }
file="$(field file_path)"
[[ -z "$file" ]] && exit 0
cwd="$(field cwd)"; root="${CLAUDE_PROJECT_DIR:-${cwd:-$PWD}}"
session="$(field session_id)"
rel="${file#"$root"/}"

label=""; cmd=""
if [[ "$rel" =~ docs/preflight/([^/]+)/(BRAINSTORM|ROADMAP)\.md$ ]]; then
  slug="${BASH_REMATCH[1]}"
  label="$( [[ ${BASH_REMATCH[2]} == ROADMAP ]] && echo Roadmap || echo Brainstorm )"
  if [[ -f "$root/docs/preflight/$slug/ROADMAP.md" ]]; then cmd="/preflight:next $slug"; else cmd="/preflight:breakdown $slug"; fi
elif [[ "$rel" =~ docs/preflight/([^/]+)/sections/0*([0-9]+)-[^/]*/(spec|plan|debrief)\.md$ ]]; then
  slug="${BASH_REMATCH[1]}"; n="${BASH_REMATCH[2]}"; kind="${BASH_REMATCH[3]}"
  label="$(printf '%s' "${kind:0:1}" | tr a-z A-Z)${kind:1}"
  cmd="/preflight:next $slug $n"
elif [[ "$rel" =~ docs/solutions/.+\.md$ ]]; then
  label="Learning"
else
  exit 0
fi

# Once per file per session.
seen="${TMPDIR:-/tmp}/preflight-seen-${session:-nosession}"
grep -qxF "$rel" "$seen" 2>/dev/null && exit 0
printf '%s\n' "$rel" >> "$seen" 2>/dev/null || true

msg="Preflight saved ${label}: ${rel}"
[[ -n "$cmd" ]] && msg="${msg}  |  new session: ${cmd}"
msg="$(printf '%s' "$msg" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g')"
printf '{"systemMessage":"%s"}\n' "$msg"
exit 0
