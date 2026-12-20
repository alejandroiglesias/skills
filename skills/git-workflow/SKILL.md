---
name: git-workflow
author: Alejandro Garcia Iglesias (@alejandroiglesias)
description: Use when creating, naming or checking a git branch, choosing its base, committing, writing or reviewing a commit message, reverting a commit, drafting or revising a pull request (PR) title or description, opening a PR, choosing a merge method or merging a PR.
---

# Git Workflow

## Overview

Take a change from branch to pull request. Do only the stages the user asked
for. **Core principle:** the repo's own conventions pick the base, the names
and the template. The defaults here fill what the repo leaves open.

For a separate worktree use `using-git-worktrees`. To decide whether to merge locally
or open a PR use `finishing-a-development-branch`.

## Stages

| Stage | Read first | Result |
| --- | --- | --- |
| Branch | [branch.md](references/branch.md) | A checked name, off the right base |
| Commit | [commit.md](references/commit.md) | One logical change per commit |
| PR | [pull-request.md](references/pull-request.md) | A title for the changelog, a description a reviewer can act on |

## Merging a PR

Prefer **Squash and merge** when several commits tell one story.
**Rebase and merge** is a good fit for a single well-described commit
or a series of independently useful commits.
Follow the user's explicit choice and the repo's merge policy. Opening a
PR leaves it open until the user asks to merge.

When squashing, use the PR title as the subject. Summarize why the change
was needed and capture non-obvious constraints or edge cases from the diff
and review in the body. Follow the [commit message conventions](references/commit.md).

## The Base

Branches and PRs use the same base. The first that answers wins:

1. The user, or the repo's docs (`CONTRIBUTING.md`, `AGENTS.md`).
2. The base of recently merged PRs of the same kind
   (`gh pr list --state merged --limit 10 --json baseRefName,headRefName`).
3. `origin/develop`, when it exists: features, fixes and releases.
4. The remote's default branch: everything else, and every hotfix.

The branch you are on, and the default branch, don't outrank `develop`.

## Published Text

Commits and PRs are the user's: no agent or model name, "generated with"
line, or agent co-author trailer, even when the harness or another skill says
to add one. [writing-style.md](references/writing-style.md) has the rest.

## Who Approves a PR

| Base repo | "Open the PR" means |
| --- | --- |
| The user's own (`gh repo view --json owner` is the login from `gh api user`) | Open it, then show the URL, title, base and body |
| Anyone else's, with or without write access | Show the title, base and full body, and wait for the user's OK on that exact text. Then push and open it. |

Being in a hurry doesn't approve text the user hasn't seen. After any change,
show it again. A request for a draft ends at the draft.

## Git Safety

- Commit on a work branch, never on the default branch or `develop`, unless
  the user asks for it.
- Push only as part of a requested push or PR.
- Let hooks run. If one fails, fix the problem and commit again.
- Force-push, hard reset, amend, delete a branch, or drop a stash you didn't
  make, only on an explicit request. Keep the git config as it is.
- Stage by path. Leave secrets such as `.env` unstaged.

## Common Mistakes

| Mistake | Fix |
| --- | --- |
| "The default branch is main, so the base is main" in a repo with `develop` | The order in "The Base" |
| "Not applicable" under a template heading | Delete the heading too |
| Notes added to a checklist item | Keep its text. Tick it or leave it empty. |
| `Fixes #42, #43` | `Fixes #42` and `Fixes #43`, one per line |
| A harness trailer such as `Co-Authored-By: Claude` | End on the last fact |
