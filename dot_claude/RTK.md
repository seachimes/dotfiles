# RTK (Rust Token Killer)

A PreToolUse hook (`~/.claude/hooks/rtk-pretooluse.sh`) rewrites Bash commands to their rtk equivalents to cut output tokens, e.g. `git status` → `rtk git status`. Write commands normally; the hook handles it.

- Commands sent with `dangerouslyDisableSandbox` are not rewritten. Auto mode reviews them before hooks run, so a rewritten one would arrive without a verdict.
- Need the raw, unfiltered output? Run `rtk proxy <cmd>`.
- `ls` is an alias for `eza` and `cat` for `bat`, so their output differs from GNU ls/cat.
- `rtk gain` shows token savings.
