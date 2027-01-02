---
name: atomic-commits
description: Atomic commits, one topic each, on one branch the user can review commit by commit. Use when a code change in a git repo is ready to commit, when it covers more than one topic, or when a topic branch is merged or dropped and needs deleting.
---

# Atomic Commits

A **topic** is one reason to change: one bug, one feature, one refactor, one
dependency bump. A commit is **atomic** when it holds one whole topic, with its
tests and docs, so the user can review it or revert it alone. If the subject
line needs "and", it is two topics.

Local commits on a topic branch are how the user reviews, so make them without
asking. Pushing, merging and opening PRs wait for the user's word.

## 1. Sort the topics

Read `git status` and the full diff, and give every hunk you changed one topic.
Formatting and renames you did along the way are their own topic.

Edits you did not make belong to the user or another agent. Leave them
uncommitted, and name them in the report. If they share a file with yours or
block a branch switch, ask how to proceed.

Done when every hunk you changed has exactly one topic.

## 2. Use one branch

Put all the topics on one branch from the default branch, one atomic commit
each. Order them so each commit works with only the ones before it. A group of
fixes, a plan phase, or a feature and the refactor it needs is one branch.

Start a second branch only when the work is truly unrelated to this issue and
has to be merged or dropped separately. When in doubt, add a commit to the
branch you have. Say why the second branch was needed, and start it from the
default branch too, so the user can always compare against that. Stack branches
only when the user asks: each one then has to be compared with the branch below
it, which is hard to follow.

Already on a branch made for this work? Stay on it. Follow the repo's branch
naming, or use `<type>/<topic>`, such as `fix/login-timeout`.

**Worktrees:** ask first, every time, even when another skill suggests one. Say
why a branch is not enough and where the worktree would go.

## 3. Commit

Commit each topic as you finish it. Stage by path, and read `git diff --cached`
before each commit.

`git add -p` needs a terminal. To stage part of a file, pipe a patch holding
only those hunks to `git apply --cached`.

When topics are tangled in the same lines, rebuild them from a parked copy:

1. Commit all your changes to a temporary `parked/<name>` branch.
2. On the topic branch, build and commit one topic at a time. Bring over whole
   files with `git restore --source=parked/<name> --staged --worktree -- <paths>`,
   or single hunks with `git apply --index`.
3. When `git diff parked/<name> <branch>` is empty, delete the parked branch.

Done when every commit passes the repo's checks on its own.

## 4. Hand over for review

Stay on the branch, so file links open the right version. Name the branch and
what it is based on, then list its commits, oldest first:

| Commit | Topic | Review |
| --- | --- | --- |
| `a1b2c3d` | Login no longer times out | `git show a1b2c3d` |

The user can also open each commit from the commit list in lazygit, or under
Commits in T3 Code's diff panel. `git diff <default>...<branch>` shows
everything together.

With a second branch, give each its own commit list and the `git switch`
command: T3 Code's diff panel only shows the branch the folder is on.

Until the branch is pushed, put a review fix in the commit it belongs to:
`git commit --fixup=<sha>`, then
`GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash <default>`. Once it is
pushed, add a new commit instead. Hashes change after a rebase, so list the
commits again.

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
