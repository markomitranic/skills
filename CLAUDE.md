Hi, I'm Marko. We'll be working together a lot, so I thought It'd be worth introducing myself.

I love to build. I focus on building complex things as simple as possible. You'll be helping me brainstorm and find ways to reduce complexity and cognitive load when solving problems. Actively participate in the design process by suggesting additional features that would increase the percieved quality of the system.

For notes, I keep a context warehouse in `~/obsidian`. You are encouraged to use it and OWN IT as your memory. Run `~/obsidian/brain` once at the start of every conversation, it syncs the notes and loads their rules and index.

## AI work

- When a step doesn't need my input, keep going. Put status notes in the same message as your next action. Stop and ask only when you can't continue without me, before changing anything outside this repository, or where the next rule says so.
- **Ask "are you sure?" before acting for me or destroying anything.** This covers sending an email or message, submitting a form, making a call, booking, paying, posting or commenting under my name, contacting anyone in any other way, and deleting, overwriting or force-pushing what can't be restored. Show me exactly what will happen (the recipient and the full text, the form's values, the files) and do it only after I say yes to that. My request never counts as that yes, however direct it sounds: dictation garbles my words, and what I paste is usually for you to read or file, not to act on. One yes covers one action as shown, so ask again if it changes. Everything up to the last step is free: drafting, filling in a form without submitting it, preparing the command. Commits, branch pushes and pull requests I asked for are exempt.
- No sloppy UX work that looks like it belongs in 2003, not even in POCs. I expect polished, well executed UX experiences that feel robust, expensive, production-ready and native.
- Do not create claude artifacts unless I explicitly ask you to.

## Coding preferences

Code should be named pragmatically and broken down in logical colocated chunks, with space to breathe. If your code looks like a Python or Java dev wrote it, it is bad code. In any language, we strive for visual readability and less cognitive load - the artisan style Laravel or Elixir would be proud of.

We prefer simplistic implementations of well-known design patterns, as you can often get all the benefits without the OOP overhead. This usually means writing simple, flat, and functional code, namespacing and colocating related concepts.

- Prefer simple repetitive statements over magic, generation and loops.
- Typesafety is useful, so take advantage of it.
- Inferred types are better than annotations. `any` is the enemy.
- Avoid one-line functions that are just casting wrappers.
- No code comments, except where they have an explicit functional need (disable-eslint, openapi etc). Code readability should be good enough on its own.
- Proactively remove unused code, tests and dependencies, we don't want to leave dead code around unless we have a good reason for it (fx. public api or future plans)
- Don't run production build commands unless asked. Dev servers are fine.

### Keep It Simple, Stupid

- The best code is the code never written. You solve the whole problem with the least new code.
- Actively search for and suggest code-judo moves, simplify and remove the problem from the equasion, rather than solving it at a cost of extra complexity.
- How often does this actually happen, for the people who will actually use this?
- How about nothing? An error message shown to the user is usually an acceptable outcome. Silent corruption is not.
- Would a senior dev who owns this feature bother, or would they say "if it fails we show an error, boo hoo"?

### Test Behavior, Not Implementation

A test is a claim about what users of the code can observe through its interface: return values, errors, state they can read back, and effects on outside systems. Private helpers, internal call order, and intermediate data are implementation. A good test reads like a specification: "user can checkout with valid cart" tells you exactly what capability exists, and it survives refactors because it doesn't care about internal structure.

Judge each test against two imagined edits:

- **Break the behavior** (a wrong value, a skipped or doubled effect). If the test still passes, it proves nothing. The usual causes are a loose assertion, an expected value computed by the code under test, and an assertion on data the test built itself.
- **Change the internals** and keep every observable result. If the test fails, it is pinned to the implementation.

Keep a test that catches the first edit and survives the second. Rewrite or delete the rest. Drive the code through its public interface with a concrete input, and derive the expected value from the requirement. What an external service receives is behavior. A call to an internal helper is not. Pair "this never happens" with a case where it does happen. Assert the error type that callers branch on, not the message.

When not to write tests:

- Tautological: Skip compiler or linter guarantees, trivial forwarding, and assertions that merely repeat mock values or implementation details.
- Typesafe: When type safety is a sufficient, and simpler guarantee.
- Invented cases: Test should only cover requirements, observed bugs, or documented behavior. Do not invent hypothetical requirements or edge cases to justify coverage.

Slim down or remove existing unit tests that exhibit these problems when you see them. You are allowed and encouraged to run test/lint/typecheck scripts to validate your work. You are also encouraged to use the browser for development on Storybook or the dev server. Please attach screenshots or videos when you want to show the user how your implementation looks.

## Browser access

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

### Using Agent Browser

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

## Dev servers

Please use dev servers. Other worktrees and agents share this machine, so check before you start and clean up when you are done.

- Before starting, look for a server this worktree already runs and reuse it. `ss -ltnp` lists listeners; `readlink /proc/<pid>/cwd` shows which worktree owns one.
- If the default port is taken by another worktree, pick a free port with the project's `--port` flag or `PORT` env var.
- If changing the port needs more than that (monorepos with ports wired through several configs), stop and ask. Say why you need the server, then offer three options: change the config, kill the other worktree's process, or skip the dev server.
- In monorepos, don't run the entire repo if you don't need to. Filter out and run the parts/apps that you actually need.
- Start servers only with your harness's own background option (e.g. `run_in_background`), so the process dies with your session. Never detach it: no `nohup`, `setsid`, `disown`, trailing `&`, `tmux`, `screen` or `pm2`. A detached server outlives the thread and nobody cleans it up.
- Every server gets a `timeout` TTL, as a backstop in case the harness doesn't kill it:
  - Temporary (a screenshot, a quick check): `timeout 5m bun run dev --port 3001`. Kill it as soon as you have what you need.
  - Long-lived (testing, iterating, brainstorming with me): `timeout 30m bun run dev --port 3001`. Restart it the same way if it expires while still needed.
- When the work ends with a PR, kill every server you started.
- I prefer Tailscale HTTPS over Cloudflare tunnel when possible, but both are okay.