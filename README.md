# Personal Antigravity Skills (`~/.gemini/config/skills`)

Reusable personal skills for Antigravity, synced across machines via Git.

## Included Skills
- `academic-paper-writing/SKILL.md`: Academic LaTeX writing, revision, plotting, typesetting, and visual PDF verification standards across IEEE / ACM / USENIX / ML venues.

## First-Time Remote Setup (on this machine)
Create an empty **private** repository (e.g., `agy-skills`) on GitHub / Gitee / GitLab, then run:

```bash
cd ~/.gemini/config/skills
git remote add origin <YOUR_PRIVATE_REPO_URL>
git push -u origin main
```

## Setup on Any New Machine
- **Linux / macOS**:
  ```bash
  git clone <YOUR_PRIVATE_REPO_URL> ~/.gemini/config/skills
  ```
- **Windows (PowerShell)**:
  ```powershell
  git clone <YOUR_PRIVATE_REPO_URL> "$env:USERPROFILE\.gemini\config\skills"
  ```

## Daily Two-Way Sync
```bash
~/.gemini/config/skills/sync.sh
```
(Optional: add a cron job or `/schedule` automation to run `sync.sh` periodically.)
