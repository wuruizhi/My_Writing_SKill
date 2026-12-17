#!/usr/bin/env bash
set -euo pipefail

export GIT_TERMINAL_PROMPT=0
cd "$(dirname "$0")"

if ! git remote get-url origin >/dev/null 2>&1; then
  echo "No 'origin' remote configured."
  exit 1
fi

git add -A
if ! git diff --cached --quiet; then
  git commit -m "sync skills ($(hostname -s), $(date '+%Y-%m-%d %H:%M'))"
fi

git pull --rebase origin main
git push origin main
echo "Skills synced successfully."
