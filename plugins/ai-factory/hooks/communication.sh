#!/bin/sh
# Injects communication rules once per session on UserPromptSubmit.
# Usage: communication.sh        -> inject on first prompt of the session
#        communication.sh reset  -> forget the session (re-inject after compaction)
set -eu
dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

input=$(cat)
session_id=$(printf '%s' "$input" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
state_dir="${TMPDIR:-/tmp}/ai-factory-communication"
marker="$state_dir/${session_id:-unknown}"

if [ "${1:-}" = "reset" ]; then
  rm -f "$marker"
  exit 0
fi

# Without a session id we can't dedupe; inject every time rather than never.
if [ -n "$session_id" ]; then
  [ -e "$marker" ] && exit 0
  mkdir -p "$state_dir"
  : > "$marker"
fi

cat "$dir/communication.md"
printf '\n'
exit 0
