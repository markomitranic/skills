---
name: full-send
description: Only use when the user explicitly says "full send" or invokes /full-send.
---

# Full Send

Complete the task end-to-end unattended, from current state to a merged PR.

## 1. Confirm once, then go

Before changing anything, collect everything you need from the user in a single
message, so nothing stalls later:

- The goal in one sentence, the repo, and the branch it will merge into.
- What merging triggers, such as a production deploy.
- Anything missing: the Jira ticket, or an ambiguity in the goal.

End with "are you sure?". A yes covers this task only, and grants:

- Committing, pushing, and opening the PR.
- Force-pushing this task's branch with `--force-with-lease` after a rebase.
- Replying to and resolving review bot threads.
- Running whatever proof the change needs (browser, device, app, dev server).
- Merging the PR once the merge gate passes.

It does not cover replying to humans, or anything outside this PR.

## 2. Steps

1. **Finish the change:** Create a branch if on the default branch. Make the
   smallest change that solves the goal.
2. **Prove it:** Verify every change directly (repro before/after, repo checks,
   or running the app for UI/runtime work). Delete temporary repro tests; keep
   a permanent one only if it is worth it by `writing-tests`.
3. **Review it:** Run `pr-review` and prove its fixes too.
4. **Open the PR:** Use `pr-open`. Open a real PR, not a draft, so CI and
   review bots run.
5. **Babysit to green:** Use `pr-triage`, with `watch_pull_request` in T3 Code.
   Prove any fixes before pushing.
6. **Merge:** When the merge gate passes, merge via the repo's normal method,
   never `--admin`. With a merge queue or auto-merge, wait until GitHub shows
   the PR as merged.
7. **Report:** Share the PR link, merge commit, proof, and the decisions you
   made along the way.

## Merge gate

All true on the latest commit:

- Proof covers every change in the diff.
- Required checks are green and review bots finished, with each finding fixed
  or dismissed with a reason.
- Required approvals are in, and no human comment or change request is
  unanswered.
- Branch is up to date with the default branch and mergeable (`BEHIND` or
  `DIRTY` means rebase and re-verify).

## When to stop and ask

Stop watching the PR and ask, with the PR link, the blocker, and options
(recommendation first), when:

- The change cannot be proven, or the merge gate cannot pass.
- A human reviewer commented. Draft the reply, do not post it.
- `pr-triage` lands on an **Unsure** verdict, or fixes start growing the PR.
- The PR became obsolete.
- The task needs something out of scope, such as touching production or
  deleting data.

Decide everything else yourself and list those calls in the report.
