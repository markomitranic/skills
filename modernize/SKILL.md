---
name: modernize
description: Use when asked to "modernize", or to bring an old or stale pull request up to date. Not for a plain rebase.
---

# Modernize

Modernize the idea, not just the branch. A clean rebase does not prove the PR
still belongs.

## Guardrails

- Use a disposable worktree if the active checkout is dirty or in use.
- Work locally until the user approves the push. Never merge, close, retarget,
  or comment on the PR.

## 1. Check intent and drift

Fetch latest base and PR head, record the pre-rebase head SHA, and read the
PR's goal, reviews, and full diff. Inspect commits and merged/open PRs on the
base branch since divergence for conceptual conflicts:

- Was the problem already solved or replaced?
- Did APIs, types, schemas, or ownership boundaries change?
- Was the touched code deleted, moved, or intentionally simplified?
- Would landing this restore old behavior or create two ways to do the same
  thing?
- Can part of this PR be deleted because the base now does it? A modernized PR
  should ideally get smaller.

## 2. Choose a disposition

- **MODERNIZE:** Goal and shape still fit. Rebase onto fetched base, resolve
  conflicts to preserve intent and newer invariants (reassess if a conflict
  reveals an architecture clash), drop what the base made redundant, inspect
  `git range-diff` and final diff, and run focused checks.
- **REWORK:** Goal still holds, but a mechanical rebase keeps the wrong design.
  Explain the smallest rewrite and stop unless rework was asked.
- **CLOSE:** Superseded, obsolete, or not worth the cost. Cite concrete
  evidence and stop.

## 3. Review

Once the branch is modernized or reworked, run the `pr-review` skill on it
before pushing, so its fixes go out in the same push. Rerun the focused checks
if it changed anything.

## 4. Report, then push

Lead with `MODERNIZE`, `REWORK`, or `CLOSE` and the reason. Include clickable
PR link, meaningful base-branch changes or conceptual conflicts, what got
deleted, check and review results, the pre-rebase head SHA, and the remaining
decision or unverified gaps.

If there is something to push, ask "are you sure?". After a yes, push with
`--force-with-lease` against the pre-rebase head SHA.
