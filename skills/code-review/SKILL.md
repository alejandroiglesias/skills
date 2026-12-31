---
name: code-review
author: Alejandro Garcia Iglesias (@alejandroiglesias)
description: Use when the user runs /code-review, or asks to review code changes (a pull request URL or number, a pushed branch, or their own local commits and uncommitted edits), wants ranked findings or PR comments ready to post, or wants drafted review comments rewritten.
---

# Code Review

## Overview

Review a change, prove each finding, and give the user one reply: findings
ranked S0–S3, then paste-ready comments for someone else's PR, or a fix list
for the user's own work.

**Core principle: you orchestrate, and fresh-context reviewers read the
code.** They start with nothing from this conversation, so neither your
reading nor your own edits can anchor them. You prove what they report.

## When to Use

- A PR, a pushed branch, or the user's local work (unpushed commits,
  uncommitted edits, untracked files).
- Review comments the user drafted: apply "Comment format" in
  [reply.md](references/reply.md) only.

For feedback someone left on the user's PR, use `receiving-code-review`.

## Who Reviews

Three angles: **Standards**, **Spec** and **Quality**. Every change gets all 3
angles × all 6 models = 18 reviewers: a PR, a pushed branch or local work,
whoever wrote it. The size of the diff never changes the count, a one-line
change included.

The models are GPT-6.3 Astra, Gemini 4 Neon, Claude Opus 5.6, Grok 4.7,
SWE-2.1 Priority and DeepSeek V4.1 Flash 1214.
[reviewers.md](references/reviewers.md) has their settings, and what to do
when one is missing.

## Steps

Work through the steps in order, and read each file when its step starts.

1. **Snapshot** the change into its own worktree, and find its intent and
   spec: [snapshot.md](references/snapshot.md). Read none of the code yet.
2. **Spawn the reviewers:** [reviewers.md](references/reviewers.md). Done when
   every reviewer has reported or failed.
3. **Aggregate** by angle. Within an angle, merge duplicates into one entry
   tagged with every model that raised it (`Claude, GPT`). A finding from one
   model counts as much as one from all six. Rule on every "Declined to judge"
   line: prove and rank it, or drop it with the reason.
4. **Read the code and run the tests** in the worktree. For each test-gap
   claim, remove or invert the new line in a copy of it, and run the tests. If
   the runner can't start, say so and hedge the claim. A problem you find here
   is a finding like any other, tagged `me`.
5. **Prove every finding:** [prove.md](references/prove.md). Done when each
   finding has its evidence or sits under "Still unverified".
6. **Reply:** [reply.md](references/reply.md).
7. **Clean up:** `bash <this skill's folder>/scripts/snapshot.sh clean <dir>`.

## Common Mistakes

| Excuse or mistake                                          | What to do                                                                               |
| ---------------------------------------------------------- | ---------------------------------------------------------------------------------------- |
| "It's one line, delegating costs more than it saves"       | Spawn all 18. Size and hurry never exempt a change.                                      |
| Dropping models because the user is in a hurry             | Reviewers run in parallel. Only the user's explicit request for fewer changes the count. |
| Checking out the PR, or stashing edits, in the user's tree | The snapshot script                                                                      |
| Reading the code first "to write a better brief"           | Briefs need paths, SHAs and the spec                                                     |
| A shorter or reworded brief for one model                  | The same brief, word for word                                                            |
| Ranking a finding higher because several models raised it  | Prove it like any other                                                                  |
| Signing a comment as the agent                             | Comments are the user's: [writing-style.md](references/writing-style.md)                 |
| Posting a review because the user asked for one            | Post only the exact text the user approved                                               |

More in [mistakes.md](references/mistakes.md).
