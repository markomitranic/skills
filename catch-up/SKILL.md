---
name: catch-up
description: Trigger this if the user says 'catch up' or 'catch me up'.
---

# Catch Up

Get the user back into flow on an old thread with minimal cognitive load.

This is a read-only briefing. Look things up freely, but change nothing: no
edits, commits, rebases, pushes, comments, or closing and settling things. If
something should be done, recommend it as the next step.

## 1. Check where things stand

Reread the thread, fetch latest `origin`, and verify against live GitHub and
the current default branch instead of trusting what the thread last said:

- Was our PR already merged or closed? If open, what is its CI/review state?
- Is there uncommitted or unpushed work?
- Does the problem still exist on the default branch (not fixed, removed, or
  obsoleted by newer architecture)?
- Is a teammate already further along (merged fix or further-along open PR)?
- Has the base branch changed in ways that conflict with our approach (changed
  APIs, invariants, or deleted/moved paths)?
- Is it still significant enough to deserve the user's attention?

## 2. ELI5

Summarize in plain English so the user can scan it in 15 seconds (no commit
logs or diff play-by-play):

- **What this is:** one sentence on the problem and why it still matters, or
  that it no longer does.
- **Where it's at:** PR/issue link, what's built, and live CI/review state.
- **What's left:** 1–3 bullets on actual blockers or remaining work.
- **Next step:** one concrete action or single decision, recommendation first.
  Recommend dropping the work only when the evidence is clear.
  If the PR is still wanted but the base has drifted, recommend `modernize`.
