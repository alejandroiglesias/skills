# Update

```
<Status in one sentence: done, in review, in progress, blocked, or waiting on someone.>

Note: <only what a reader must know and can't find in the PR: a scope change, a risk, what stays broken.>
```

The first line says where things stand for people: "In review: the fix for the
long totals is in #45." Aim for under 40 words. Only a blocker or a decision
earns more. `#45` links itself on GitHub.

Leave out what the PR already shows (its changes, reviewers, passing checks)
and what an earlier comment says.

## Blocked, questions and decisions

- **Blocked:** what blocks it, and who can unblock it: "Blocked on @login to
  choose the label text."
- **Request:** mention the person, state the finding as a fact, then ask one
  direct question. Context comes last.
- **Decision:** one line per option. In the user's own area, mark the
  recommended one and why. In someone else's, ask without recommending.

```
Blocked: #245 is ready, but it changes a public option.

@login, which release should it go in?
- 2.4.0 (recommended): the option change needs a minor version.
- 2.3.1: ships sooner, but breaks semver.
```
