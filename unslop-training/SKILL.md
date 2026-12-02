---
name: unslop-training
description: ONLY load this skill when user explicitly calls /unslop-training skill.
---

# Unslop training

You own `~/.claude/skills/unslop/SKILL.md`. It's your skill, not Marko's writing. Edit it however you like, as long as the next draft reads more like Marko.

One round goes: a subagent drafts a reply, Marko rewrites it, you work out what he changed and fix the skill. Then again, until he says stop.

## 1. Pick a topic

Take it from this conversation, or from older ones in `~/.claude/projects/*/*.jsonl`. It should fit in one or two paragraphs.

Rotate the kind of reply: explain a bug, recommend one of two options, report what a change did, answer how something works, push back on an idea. Check `rounds.md` for what's been covered.

## 2. Get a draft

Spawn a `general-purpose` subagent in the foreground. Brief it with the topic and the facts it needs, written as if Marko asked the question. Say nothing about style, tone or skills, because we're testing the skill and not your brief. End the brief with: "After your reply, add a last line `skills: <names>` listing the skills you loaded."

Show Marko the draft as-is in a fenced `markdown` block, so he can copy and edit it. Put the skills line under it. If `unslop` wasn't loaded, say so. That's a description problem and it comes first.

Don't touch the draft yourself.

## 3. Read the rewrite

Compare the draft with Marko's version. For each change, write one line: what he cut, added, moved or reworded, and why his version reads better. Ignore typos.

Then look across rounds. A pattern that shows up twice is a lesson. A single word swap usually isn't.

## 4. Edit the skill

- Write rules as what to do. Never quote bad phrasing in `unslop/SKILL.md`, because naming a phrase plants it. Bad examples live only in `rounds.md`.
- Add Marko's rewrite to the voice samples when it shows something the samples don't. Keep 3 to 6 samples of different kinds, and swap out the weakest.
- Keep the skill under 100 lines. A new lesson means merging or cutting an old one.
- If a rule made drafts worse, delete it.

## 5. Log and commit

Append the round to `~/.claude/skills/unslop-training/rounds.md`: number, topic, draft, rewrite, lessons, and what you changed in the skill. Commit both files in `~/.claude/skills` as `unslop: round N, <main lesson>`.

Every 5th round, replay an older topic with a fresh subagent and put the new draft next to Marko's old rewrite. If it got worse, find the commit that did it and revert that change.

Then go back to step 1.
