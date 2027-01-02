---
name: atomic-commits
description: Atomic commits, one topic each, on branches the user can switch between to review. Use when a code change in a git repo is ready to commit, when it covers more than one topic, or when a topic branch is merged or dropped and needs deleting.
---

# Atomic Commits

A **topic** is one reason to change: one bug, one feature, one refactor, one
dependency bump. A commit is **atomic** when it holds one whole topic, with its
tests and docs, so the user can review it or revert it alone. If the subject
line needs "and", it is two topics.

Local commits on topic branches are how the user reviews, so make them without
asking. Pushing, merging and opening PRs wait for the user's word.

## 1. Sort the topics

Read `git status` and the full diff, and give every hunk you changed one topic.
Formatting and renames you did along the way are their own topic.

Edits you did not make belong to the user or another agent. Leave them
uncommitted, and name them in the report. If they share a file with yours or
block a branch switch, ask how to proceed.

Done when every hunk you changed has exactly one topic.

## 2. Pick the branches

| Topics | Branches |
| --- | --- |
| One | One topic branch from the default branch |
| Several, independent | One branch each, all from the default branch |
| One needs another | Stack it: branch from the topic it needs |
| Small steps of one topic | One branch, one atomic commit per step |

Already on a branch made for this topic? Stay on it. Follow the repo's branch
naming, or use `<type>/<topic>`, such as `fix/login-timeout`.

**Worktrees:** ask first, every time, even when another skill suggests one. Say
why a branch is not enough and where the worktree would go.

## 3. Commit

Commit each topic on its branch as you finish it. Stage by path, and read
`git diff --cached` before each commit.

`git add -p` needs a terminal. To stage part of a file, pipe a patch holding
only those hunks to `git apply --cached`.

When topics are already mixed in the working tree, switching branches can fail
or carry changes along. Split them from a parked copy:

1. Commit all your changes to a temporary `parked/<name>` branch.
2. For each topic, create its branch from its base. Bring over whole files with
   `git restore --source=parked/<name> --staged --worktree -- <paths>`, or
   single hunks with `git apply --index`. Commit.
3. Compare the topic diffs with the parked diff. When every parked hunk is in
   exactly one topic, delete the parked branch.

Done when each branch passes the repo's checks on its own.

## 4. Hand over for review

Stay on the first branch to review, so file links open the right version. List
the branches in review order:

| Branch | Topic | Based on | Review |
| --- | --- | --- | --- |
| `fix/login-timeout` | Login no longer times out | `main` | `git diff main...fix/login-timeout` |

Put review fixes on the branch they belong to. Then rebase any branch stacked
on it.

## 5. Delete finished branches

Delete a topic branch you created once its work is merged or the user drops it.
Switch off it first.

- **Merged:** prove it. Either
  `git merge-base --is-ancestor <branch> <default>` succeeds, or its PR is
  merged and the PR's head commit equals the local tip. A clean
  `git branch -d` is not proof: it also passes when the branch only matches its
  own remote copy. Squash merges need the PR check, then `git branch -D`.
- **Dropped:** the user said so for this branch. Report the tip SHA so it can be
  restored.
- **Neither:** keep it and list it as still open.

Delete the remote copy too if you pushed it.
