# Claude Skills

Personal collection of [Claude Code](https://docs.claude.com/en/docs/claude-code) skills. Each subfolder is a self-contained skill defined by a `SKILL.md` with frontmatter (`name`, `description`) that Claude auto-loads when the description matches the user's intent.

## Install

```sh
git clone https://github.com/markomitranic/skills.git ~/skills
~/skills/install.sh
```

`install.sh` wires this repo into both Claude Code and Antigravity:

- **Claude Code**: symlinks `~/.claude/skills` to this repo, makes `~/.claude/CLAUDE.md` import `@~/.claude/skills/CLAUDE.md` (machine-specific instructions go below the import line), and adds a `SessionStart` pull hook to `~/.claude/settings.json`.
- **Antigravity**: symlinks `~/.gemini/config/skills` to this repo, symlinks `~/.gemini/AGENTS.md` to `CLAUDE.md`, and adds a `SessionStart` pull hook to `~/.gemini/config/hooks.json`.

The pull only fast-forwards. A machine with unpushed commits skips it until you sync by hand. A push is guaranteed to be live from the second session after it.

## Other tooling

- `**status-line/**` — Bash script that renders the Claude Code status line (branch, model, context window usage with rot warnings, session cost). Wire it up in `~/.claude/settings.json`:
  ```json
  "statusLine": {
    "type": "command",
    "command": "~/.claude/skills/status-line/statusline.sh"
  }
  ```
