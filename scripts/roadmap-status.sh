#!/usr/bin/env bash
# SessionStart hook: show the status of every preflight roadmap in the project.
# Reads the hook payload (JSON) on stdin; prints hook JSON on stdout. Never blocks.
set -uo pipefail

payload="$(cat || true)"
cwd="$(printf '%s' "$payload" | sed -n 's/.*"cwd"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1)"
root="${CLAUDE_PROJECT_DIR:-${cwd:-$PWD}}"

shopt -s nullglob
roadmaps=("$root"/docs/preflight/*/ROADMAP.md)
[[ ${#roadmaps[@]} -eq 0 ]] && exit 0

lines=()
for f in "${roadmaps[@]}"; do
  # Table rows look like: | 2 | Title | feature | in-progress | 1 |
  summary="$(awk -F'|' '
    /^\|[[:space:]]*[0-9]+[[:space:]]*\|/ {
      n=$2; t=$3; s=$5; d=$6
      gsub(/^[ \t]+|[ \t]+$/, "", n); gsub(/^[ \t]+|[ \t]+$/, "", t)
      gsub(/^[ \t]+|[ \t]+$/, "", s); gsub(/^[ \t]+|[ \t]+$/, "", d)
      total++; status[n]=s
      if (s=="done") done++
      else if (s=="in-progress" && cur=="") cur=n". "t
      else if (s=="todo") { todo_n[++k]=n; todo_t[k]=t; todo_d[k]=d }
    }
    END {
      if (total==0) exit
      for (i=1; i<=k && nxt==""; i++) {
        ok=1; m=split(todo_d[i], deps, /[ ,]+/)
        for (j=1; j<=m; j++) if (deps[j] ~ /^[0-9]+$/ && status[deps[j]]!="done") ok=0
        if (ok) nxt=todo_n[i]". "todo_t[i]
      }
      out=done+0 "/" total " done"
      if (cur!="") out=out ", in progress: " cur
      else if (nxt!="") out=out ", next: " nxt
      else if (done==total) out=out ", complete"
      else out=out ", blocked"
      print out
    }' "$f")"
  [[ -z "$summary" ]] && continue
  title="$(sed -n 's/^title:[[:space:]]*//p' "$f" | head -n1)"
  [[ -z "$title" ]] && title="$(basename "$(dirname "$f")")"
  slug="$(basename "$(dirname "$f")")"
  rel="docs/preflight/${slug}/ROADMAP.md"
  if [[ "$summary" == *", complete" ]]; then
    lines+=("Preflight: ${title}: ${summary} (${rel})")
  else
    lines+=("Preflight: ${title}: ${summary}" "  roadmap: ${rel}" "  paste:   /preflight:next ${slug}")
  fi
done
[[ ${#lines[@]} -eq 0 ]] && exit 0

msg="$(printf '%s\n' "${lines[@]}")"
msg="${msg%$'\n'}"
hint="Each roadmap section is built in its own session with /preflight:next. If the user starts unrelated work, remind them of the roadmap once. Pass the problem slug to /preflight:next so no file names need to be copied."

json_escape() { printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e 's/\t/\\t/g' | awk 'BEGIN{ORS=""} NR>1{print "\\n"} {print}'; }

printf '{"systemMessage":"%s","hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' \
  "$(json_escape "$msg")" "$(json_escape "$msg"$'\n'"$hint")"
exit 0
