# Pull Request

1. **Check the work.** Read `git status` and the diff against the base. Run
   the project's lint and tests. If one fails, stop and show the failure.
   Check that the branch has no open PR.
2. **Title:** a commit header (see [commit.md](commit.md)), since it becomes
   the squash commit.
3. **Body:** the sections below, checked with "Check the Draft" in
   [writing-style.md](writing-style.md). Write it to a temporary file.
   [pr-example.md](pr-example.md) shows one.
4. **Approval:** SKILL.md, "Who Approves a PR". With the text you show, list
   the checklist items you couldn't verify.
5. **Create it**, then show the URL:

```bash
git push -u origin "$(git branch --show-current)"
gh pr create --base <base> --title "<title>" --body-file <file>
```

Add `--reviewer` only for logins the user gives.

## Body

Fill the repo's PR template: its headings, in its order. A section with
nothing to say goes away with its heading. The checklist stays where the
template has it, with its exact text, and only the items you verified are
ticked. Without a
template, use these:

| Section | What goes in it |
| --- | --- |
| What does this PR do? | 1 to 3 sentences. The effect for users first, then the cause. Keep the effect to its real size. |
| Where should the reviewer start? | The file or function to read first, and why. Only when it isn't obvious. |
| How should this be manually tested? | Requirements in one line, then steps. Each check says what the reviewer should see. |
| Any background context? | What the code can't show: limits, what is left out, open questions. |
| Related issues | `Fixes #42`, one per line. A private tracker: the link only. |
| Screenshots | Only for visual changes. |

Check each claim and test step against the base branch
(`git grep <term> origin/<base>`). At most 200 words, and fewer for a small change. Leave out a
file-by-file recap of the diff.
