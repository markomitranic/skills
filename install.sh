#!/bin/sh
# Links this repo into Claude Code and Antigravity: skills folder, global instructions, and auto-pull on session start.
# Safe to re-run; every step is idempotent.
set -eu

repo_root=$(cd "$(dirname "$0")" && pwd)
skills_link="$HOME/.claude/skills"
global_claude="$HOME/.claude/CLAUDE.md"
settings="$HOME/.claude/settings.json"
import_line="@~/.claude/skills/CLAUDE.md"
pull_command="GIT_TERMINAL_PROMPT=0 git -C ~/.claude/skills pull --ff-only --quiet"

agy_skills_link="$HOME/.gemini/config/skills"
agy_agents_link="$HOME/.gemini/AGENTS.md"
agy_hooks="$HOME/.gemini/config/hooks.json"
agy_pull_command="GIT_TERMINAL_PROMPT=0 git -C ~/.gemini/config/skills pull --ff-only --quiet >/dev/null 2>&1; printf '{}'"

mkdir -p "$HOME/.claude" "$HOME/.gemini/config"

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

if [ "$repo_root" = "$agy_skills_link" ]; then
  echo "🔗 Repo already lives at $agy_skills_link, no symlink needed."
elif [ -L "$agy_skills_link" ]; then
  ln -sfn "$repo_root" "$agy_skills_link"
  echo "🔗 Symlink repointed: $agy_skills_link -> $repo_root"
elif [ -e "$agy_skills_link" ]; then
  echo "⚠️  $agy_skills_link exists and is not a symlink. Move it aside and re-run." >&2
  exit 1
else
  ln -s "$repo_root" "$agy_skills_link"
  echo "🔗 Symlinked $agy_skills_link -> $repo_root"
fi

if [ -L "$agy_agents_link" ]; then
  ln -sfn "$repo_root/CLAUDE.md" "$agy_agents_link"
  echo "🔗 Symlink repointed: $agy_agents_link -> $repo_root/CLAUDE.md"
else
  if [ -e "$agy_agents_link" ]; then
    mv "$agy_agents_link" "$agy_agents_link.bak"
    echo "📦 Old $agy_agents_link moved to $agy_agents_link.bak"
  fi
  ln -s "$repo_root/CLAUDE.md" "$agy_agents_link"
  echo "🔗 Symlinked $agy_agents_link -> $repo_root/CLAUDE.md"
fi

python3 -I - "$agy_hooks" "$agy_pull_command" <<'PY'
import json, sys
from pathlib import Path

path, command = Path(sys.argv[1]), sys.argv[2]
hooks = json.loads(path.read_text()) if path.exists() else {}
hook = hooks.setdefault("skills-auto-pull", {})
session_start = hook.setdefault("SessionStart", [])

if any(handler.get("command") == command for handler in session_start):
    print(f"🔄 {path} already pulls this repo on session start.")
    sys.exit()

session_start.append({"type": "command", "command": command, "timeout": 10})
path.write_text(json.dumps(hooks, indent=2) + "\n")
print(f"🔄 {path} now pulls this repo on every new session.")
PY

echo "✅ Done. Changes load on the next session or after /clear."
