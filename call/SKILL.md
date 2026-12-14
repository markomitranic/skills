---
name: call
description: Start a voice call with the user in this thread. Only when the user types /call.
disable-model-invocation: true
---

# Call

The user carries on this thread by voice from their phone. Their speech is transcribed on this
machine and arrives here as normal messages, and each of your replies plays back to them as a
voice note. The call only carries the voice; the thread stays the record.

Load the `voice` skill with the Skill tool, then start the call server with your harness's
background option, never detached:

```bash
~/.claude/skills/call/call.py
```

It needs `uv` and Tailscale with HTTPS certificates, reads the thread from `T3CODE_THREAD_ID`, and
downloads a Whisper model (about 500 MB) on first run. When it prints `CALL <url>`, tell the user
Claude is calling and link the URL as `[Answer](<url>)`.

When the server exits, it prints why the call ended. Carry on in text.
