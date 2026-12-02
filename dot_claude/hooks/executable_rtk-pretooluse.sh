#!/usr/bin/env bash
# PreToolUse hook for Bash: let rtk rewrite commands to save tokens, except
# commands that run outside the sandbox. Auto mode reviews those before hooks
# run, so a rewritten one arrives without a verdict and has to be sent again.
#
# Needs jq: without it the check below fails and the command is rewritten.
command -v rtk >/dev/null 2>&1 || exit 0

input="$(cat)"
if jq -e '.tool_input.dangerouslyDisableSandbox == true' >/dev/null 2>&1 <<<"$input"; then
  exit 0
fi
printf '%s' "$input" | rtk hook claude
