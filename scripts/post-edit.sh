#!/usr/bin/env bash
# Example PostToolUse hook. Receives the hook payload as JSON on stdin.
# Exit 0 = success (stdout shown in transcript mode); exit 2 = block with stderr fed back to Claude.
set -euo pipefail

payload="$(cat)"
file_path="$(printf '%s' "$payload" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1)"

if [[ -n "${file_path}" ]]; then
  echo "preflight: edited ${file_path}"
fi
exit 0
