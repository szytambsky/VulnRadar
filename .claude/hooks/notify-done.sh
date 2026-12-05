#!/usr/bin/env bash
# notify-done: Claude Code Stop hook.
# Sends a macOS system notification whenever Claude finishes a response.
#
# Input (stdin): hook JSON payload, e.g. {"session_id": "...", "cwd": "/path/to/project", ...}
# Never blocks Claude: always exits 0.

payload="$(cat 2>/dev/null)"

# Use the project folder name as context, if available.
project=""
if command -v jq >/dev/null 2>&1; then
  cwd="$(printf '%s' "$payload" | jq -r '.cwd // empty' 2>/dev/null)"
  [ -n "$cwd" ] && project="$(basename "$cwd")"
fi

title="Claude Code"
message="Claude has finished and is waiting for you."
[ -n "$project" ] && message="Finished working in ${project}."

# Pass strings as argv (not interpolated into the script) to avoid quoting/injection issues.
osascript - "$title" "$message" <<'APPLESCRIPT' >/dev/null 2>&1
on run argv
  display notification (item 2 of argv) with title (item 1 of argv) sound name "Glass"
end run
APPLESCRIPT

exit 0
