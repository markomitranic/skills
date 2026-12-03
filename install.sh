#!/bin/sh
# Links this repo into Claude Code: skills folder, global CLAUDE.md import, and auto-pull on session start.
# Safe to re-run; every step is idempotent.
set -eu

repo_root=$(cd "$(dirname "$0")" && pwd)
skills_link="$HOME/.claude/skills"
global_claude="$HOME/.claude/CLAUDE.md"
settings="$HOME/.claude/settings.json"
import_line="@~/.claude/skills/CLAUDE.md"
pull_command="GIT_TERMINAL_PROMPT=0 git -C ~/.claude/skills pull --ff-only --quiet"

mkdir -p "$HOME/.claude"

if [ "$repo_root" = "$skills_link" ]; then
  echo "🔗 Repo already lives at $skills_link, no symlink needed."
elif [ -L "$skills_link" ]; then
  ln -sfn "$repo_root" "$skills_link"
  echo "🔗 Symlink repointed: $skills_link -> $repo_root"
elif [ -e "$skills_link" ]; then
  echo "⚠️  $skills_link exists and is not a symlink. Move it aside and re-run." >&2
  exit 1
else
  ln -s "$repo_root" "$skills_link"
  echo "🔗 Symlinked $skills_link -> $repo_root"
fi

if grep -qxF "$import_line" "$global_claude" 2>/dev/null; then
  echo "📎 $global_claude already imports this repo."
else
  if [ -e "$global_claude" ]; then
    mv "$global_claude" "$global_claude.bak"
    echo "📦 Old $global_claude moved to $global_claude.bak"
  fi
  echo "$import_line" > "$global_claude"
  echo "📎 $global_claude now imports this repo."
fi

python3 -I - "$settings" "$pull_command" <<'PY'
import json, sys
from pathlib import Path

path, command = Path(sys.argv[1]), sys.argv[2]
settings = json.loads(path.read_text()) if path.exists() else {}
session_start = settings.setdefault("hooks", {}).setdefault("SessionStart", [])

if any(hook.get("command") == command for group in session_start for hook in group.get("hooks", [])):
    print(f"🔄 {path} already pulls this repo on session start.")
    sys.exit()

session_start.append({
    "matcher": "startup",
    "hooks": [{"type": "command", "command": command, "timeout": 10}],
})
path.write_text(json.dumps(settings, indent=2) + "\n")
print(f"🔄 {path} now pulls this repo on every new session.")
PY

echo "✅ Done. Changes load on the next session or after /clear."
