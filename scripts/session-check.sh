#!/usr/bin/env bash
# SessionStart hook: remind about the arch workflow and warn if experiments/ could be committed.
dir="${CLAUDE_PROJECT_DIR:-.}"
msg="arch plugin loaded. Start with /arch:new <name> <problem>, then /arch:run <slug>."
if [ -d "$dir/experiments" ] && [ -d "$dir/.git" ]; then
  git -C "$dir" check-ignore -q experiments/ 2>/dev/null || msg="$msg WARNING: experiments/ is not git-ignored in this repo; add it to .gitignore before committing."
fi
echo "$msg"
exit 0
