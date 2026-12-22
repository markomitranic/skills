---
name: browser-access
description: Guide on how to use browsers. Load whenever you need to interact with a web browser, both headless or real.
---

# Browser access

Default: `agent-browser`, which runs on this machine. Use it for all browser work,
including screenshots and videos you attach to your replies.

Use the T3 Code `preview_*` tools only when the user explicitly asks for a preview
or asks you to share the screen. Wanting to show the user a result is not a request
for preview.

The `preview_*` tools are listed even when no client is attached. Only when the user
asked for preview, call `preview_status` first. No answer within 10s means no client
is attached: tell the user and use `agent-browser` instead.

When delegating browser work to a subagent, tell it to use `agent-browser`, unless
the user asked for preview.

## Using Agent Browser

Run `agent-browser skills get core` before the first browser command in a
session. The skills ship with the CLI and are version-matched, so they beat
guessing from `agent-browser --help`.

Export a named session first, or you risk conflicts with other agents:

```sh
export AGENT_BROWSER_SESSION="$(agent-browser session id --scope worktree --prefix task)"
```

Core workflow:

1. `agent-browser open <url>` - Navigate to page
2. `agent-browser snapshot -i` - Get interactive elements with refs (@e1, @e2)
3. `agent-browser click @e1` / `fill @e2 "text"` - Interact using refs
4. Re-snapshot after page changes

**Using the user's own browser with agent-browser**

!! Only when the user explicitly asks you to use their Brave (for their logins).
User should have `brave://inspect/#remote-debugging` turned on.

1. Read the port and path: `cat ~/Library/Application\ Support/BraveSoftware/Brave-Origin/DevToolsActivePort` (line 1 is the port, line 2 is `/devtools/browser/<uuid>`).
2. Connect with the full WebSocket URL. `--cdp <port>` and `--auto-connect` fail in toggle mode, and the UUID changes each time Brave restarts: `agent-browser --cdp "ws://127.0.0.1:<port>/devtools/browser/<uuid>" --pin-tab tab new <url>`
3. Work only in your pinned tab. Never close, navigate or read the user's own tabs.
4. When done, run `agent-browser close` and remind the user to turn the toggle off, because while it's on any local process can control Brave.
