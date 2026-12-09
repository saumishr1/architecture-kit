#!/usr/bin/env bash
# PreToolUse guard: blocks any tool call that touches an eval answer file (expected.md),
# except while /arch:eval is in its scoring step (marker file present).
input=$(cat)
case "$input" in
  *expected.md*)
    [ -f "${CLAUDE_PROJECT_DIR:-.}/experiments/.arch-eval-scoring" ] && exit 0
    echo "Blocked: eval answers (expected.md) are hidden until the /arch:eval scoring step." >&2
    exit 2;;
esac
exit 0
