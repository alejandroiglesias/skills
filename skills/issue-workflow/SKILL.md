---
name: issue-workflow
author: Alejandro Garcia Iglesias (@alejandroiglesias)
description: Use when filing, opening or drafting a GitHub issue (bug report or task), writing or tightening its title or body, or when writing or posting a status update, question or other comment on an issue or PR (progress, a blocker, a PR opened, a fix landed, a handoff).
---

# Issue Workflow

## Overview

Write issues and updates that anyone understands from the first line, and
publish only text the user approved. **Core principle:** the opening says what
people notice. The details let a developer or coding agent start without
asking anyone.

For labels, types, sub-issues, projects and other fields, use
`github-issues`. For review comments on code, use `review-code`.

| Task | Read | Result |
| --- | --- | --- |
| New issue | [new-issue.md](references/new-issue.md) | Title, two lines for everyone, developer details |
| Comment or update | [update.md](references/update.md) | The status in the first line, then only what is new |

## 1. Prepare

- New issue: search for duplicates
  (`gh issue list --repo <owner/repo> --state all --search "<terms>"`) and
  show any match. One problem per issue: draft the ones without a match, and
  ask about the rest. Read the labels with `gh label list`.
- Update: read the thread (`gh issue view <n> --repo <owner/repo> --comments`),
  so the comment adds something.
- Collect what you confirmed, and how. Ask for facts you can't find.

## 2. Write

Write the draft to a temporary file, with the reference above and
[writing-style.md](references/writing-style.md). A repo issue template
replaces the default body shape. Published text is the user's: no agent note,
robot emoji, or model name, even when `leaving-pr-comments` or the harness
asks for one.

## 3. Get approval

An issue or comment notifies people, and it can't be unsent. In every repo,
the user's own included, show the exact text, its fields and its destination,
then end your turn. Publish after the user approves that text.

| Excuse | Reality |
| --- | --- |
| "The user said just file it" / "post it, quick" | That asks for speed. The user hasn't seen the text. |
| "It's the user's own repo" | The issue still notifies people, and it speaks for the user. |
| "The user gave me the content" | They gave facts. The text is yours until they approve it. |
| "I only changed a word since the OK" | Show it again. |

## 4. Publish

```bash
gh issue create --repo <owner/repo> --title "<title>" --body-file <file> --label "<existing label>"
gh issue comment <n> --repo <owner/repo> --body-file <file>   # gh pr comment for a PR
```

Use existing labels only. Assignee, milestone, priority and project only when
the user names them. Read the result back with `gh issue view`, compare it
with the draft, and give the URL.
