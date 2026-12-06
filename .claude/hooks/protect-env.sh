#!/usr/bin/env bash
# protect-env: Claude Code PreToolUse hook.
# Blocks tool calls that name a .env file (.env, .env.local, ...). .env.example stays allowed.
# Exit 2 = block. Only paths and commands are checked, not the content being written.

payload="$(cat)"

verdict="$(printf '%s' "$payload" | jq -r '
  (.tool_name // "") as $tool
  | (.tool_input // {}) as $in
  | [ $in.command, $in.file_path, $in.notebook_path, $in.path, $in.glob,
      (if $tool == "Glob" then $in.pattern else null end),
      ($in.files // [] | .[]? | if type == "object" then .path else . end) ]
  | map(strings | gsub("\\.env\\.example(?![A-Za-z0-9_.*?-])"; ""; "i"))
  | if any(test("(?<![A-Za-z0-9_])\\.env(?![A-Za-z0-9_])"; "i")) then "block" else "ok" end
')" || verdict="error"

if [ "$verdict" != "ok" ]; then
  echo "Blocked by .claude/hooks/protect-env.sh: .env files are off-limits for Claude; the user manages them. Do not work around this. Use .env.example or ask the user." >&2
  exit 2
fi
exit 0
