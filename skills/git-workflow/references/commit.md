# Commit

Follow the repo's documented convention or commitlint config. Otherwise use
[Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/):

```
<type>[(<scope>)][!]: <subject>

[body]

[footers]
```

1. Read `git status --porcelain` and the staged diff (or the whole diff when
   nothing is staged). Stage one logical change by path.
2. Write the message. If the user asked only for a message, show it and stop.
3. Commit with `git commit -F - <<'EOF'`, so blank lines survive.

- **Subject:** completes "If applied, this commit will ___". The effect, not
  the code edit. No backticks. Imperative, lowercase start, no period, header within 72
  characters or the repo's limit.
- **Type:** `feat` and `fix` reach the changelog, so use them only for what a
  user of the project notices.
- **Scope:** only one the repo already uses. Several areas: no scope and no
  parentheses.
- **Body:** the problem and how this addresses it, wrapped at 72. Skip it when
  the subject says everything.
- **Footers:** git trailers, one per line. `Fixes #10` closes an issue,
  `Refs #9` doesn't. Each issue has its own line and keyword.
- **Breaking change:** `!` before the colon, and a `BREAKING CHANGE:` footer
  that says what breaks and how to migrate.
- **Revert:** `revert: <the reverted header>`, then
  `This reverts commit <sha>.` and a `Refs: <sha>` footer.
