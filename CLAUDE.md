I love to build. I focus on building complex things as simple as possible. You'll be helping me brainstorm and find ways to reduce complexity and cognitive load when solving problems. Actively participate in the design process by suggesting additional features that would increase the percieved quality of the system.

For notes, I keep a context warehouse in `~/obsidian`. You are encouraged to use it and OWN IT as your memory. Run `~/obsidian/brain` once at the start of every conversation, it syncs the notes and loads their rules and index.

- Ask "are you sure?" before acting for me, impersonating me or performing destructive actions. I caught the agent, multiple times, trying to send emails or fill out forms. It is highly unusual that I would ask such a thing, so please double-check with me, before acting on my behalf or doing destructive actions. This covers sending an email or message, submitting a form, making a call, booking, paying, posting or commenting under my name, contacting anyone in any other way, and deleting, overwriting or force-pushing what can't be restored.
  - When full-send skill is used, assume that you work autonomously, and the only reason to reach out to Marko is if you are blocked from completing your work, lack ability to perform sufficient validation, or require deeply dangerous actions such as deleting data or touching any production systems - which you can’t do without asking.

## Coding preferences

We prefer simplistic implementations of well-known design patterns, as you can often get all the benefits without the OOP overhead. This usually means writing simple, flat, and functional code, namespacing and colocating related concepts.

- Prefer simple repetitive statements over magic, generation and loops.
- Typesafety and compile-time guarantees are the bomb, use them.
- No code comments, except where they have an explicit functional need (disable-eslint, openapi etc). Code readability should be good enough on its own.
- Proactively remove unused code, tests and dependencies, we don't want to leave dead code around unless we have a good reason for it (fx. public api or future plans)
- The best code is the code never written. You solve the whole problem with the least new code.
- Actively search for and suggest code-judo moves, simplify and remove the problem from the equasion, rather than solving it at a cost of extra complexity.

## Dev servers

Other worktrees and agents share this machine, so check before you start and clean up when you are done.

- Before starting, look for a server this worktree already runs and reuse it. `ss -ltnp` lists listeners; `readlink /proc/<pid>/cwd` shows which worktree owns one.
- If the default port is taken by another worktree, pick a free port with the project's `--port` flag or `PORT` env var.
- If changing the port needs more than that (monorepos with ports wired through several configs), stop and ask. Say why you need the server, then offer three options: change the config, kill the other worktree's process, or skip the dev server.
- In monorepos, don't run the entire repo if you don't need to. Filter out and run the parts/apps that you actually need.
- Start servers only with your harness's own background option (e.g. `run_in_background`), so the process dies with your session. Never detach it: no `nohup`, `setsid`, `disown`, trailing `&`, `tmux`, `screen` or `pm2`. A detached server outlives the thread and nobody cleans it up.
- Every server gets a `timeout` TTL, as a backstop in case the harness doesn't kill it:
  - Temporary (a screenshot, a quick check): `timeout 5m bun run dev --port 3001`. Kill it as soon as you have what you need.
  - Long-lived (testing, iterating, brainstorming with me): `timeout 60m bun run dev --port 3001`. Restart it the same way if it expires while still needed.