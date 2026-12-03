# Claude Skills

Personal collection of [Claude Code](https://docs.claude.com/en/docs/claude-code) skills. Each subfolder is a self-contained skill defined by a `SKILL.md` with frontmatter (`name`, `description`) that Claude auto-loads when the description matches the user's intent.

## Install

```sh
git clone https://github.com/markomitranic/skills.git ~/skills
~/skills/install.sh
```

`install.sh` symlinks the repo to `~/.claude/skills`, where Claude Code looks for user-level skills, and makes `~/.claude/CLAUDE.md` import this repo's `CLAUDE.md`:

```md
@~/.claude/skills/CLAUDE.md
```

Machine-specific instructions go below the import line in `~/.claude/CLAUDE.md`.

It also adds a `SessionStart` hook to `~/.claude/settings.json` that pulls this repo whenever a new Claude session starts, so every machine stays on the latest push:

```json
"hooks": {
  "SessionStart": [{
    "matcher": "startup",
    "hooks": [{ "type": "command", "command": "GIT_TERMINAL_PROMPT=0 git -C ~/.claude/skills pull --ff-only --quiet", "timeout": 10 }]
  }]
}
```

The pull only fast-forwards. A machine with unpushed commits skips it until you sync by hand. A push is guaranteed to be live from the second session after it.

## Other tooling

- `**status-line/**` — Bash script that renders the Claude Code status line (branch, model, context window usage with rot warnings, session cost). Wire it up in `~/.claude/settings.json`:
  ```json
  "statusLine": {
    "type": "command",
    "command": "~/.claude/skills/status-line/statusline.sh"
  }
  ```
