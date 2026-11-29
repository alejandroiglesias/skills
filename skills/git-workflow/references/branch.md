# Branch

1. `git fetch origin`, then pick the base (SKILL.md, "The Base").
2. Name it `{type}/{issue}-{description}`, such as `feat/153-add-zooming` or
   `fix/activity-map-ie`. Releases and hotfixes are `release/x.x.x` and
   `hotfix/x.x.x`. When the repo's recent branches
   (`git branch -r --sort=-committerdate`) follow another pattern, follow the
   repo.
   - `{type}`: `feat`, `fix`, `perf`, `revert`, `docs`, `style`, `refactor`,
     `test`, `build`, `ci` or `chore`.
   - `{issue}`: the number the user or the issue gives. No number: leave it
     out.
   - `{description}`: a few lowercase words joined by hyphens, about the
     change, in your own words.
3. Create and check it:

```bash
git switch --no-track -c feat/153-add-zooming origin/<base>
bash <the skill's folder>/scripts/check-branch-name.sh   # "ok: …" or "INVALID: … (reason)"
```

The check is for the default pattern. Skip it when the repo has its own.
`--no-track` keeps `git push` and `git pull` away from the base.

When `git switch` says local changes would be overwritten, ask the user
whether to commit, stash or keep them, unless they already said. To stash, run
this in place of `git switch`:

```bash
bash <the skill's folder>/scripts/carry-changes.sh feat/153-add-zooming origin/<base>
```

It moves edits to tracked files through a stash of its own, and leaves
untracked files and other stashes alone. Tell the user about any "already in
the base" file it prints. On a conflict it keeps the stash: stop and show it.
