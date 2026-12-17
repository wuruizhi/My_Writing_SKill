#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if ! git remote get-url origin >/dev/null 2>&1; then
  echo "No 'origin' remote configured yet. Run:"
  echo "  cd ~/.gemini/config/skills && git remote add origin <YOUR_PRIVATE_REPO_URL> && git push -u origin main"
  exit 1
fi

git add -A
if ! git diff --cached --quiet; then
  git commit -m "sync skills ($(hostname -s), $(date '+%Y-%m-%d %H:%M'))"
fi

git pull --rebase origin main
git push origin main
echo "Skills synced successfully."
