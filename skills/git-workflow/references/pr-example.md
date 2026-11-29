# Example PR Description

A description for a small accessibility fix, written to these rules:

```markdown
#### What does this PR do?

Pressing Escape in the search suggestions closes the whole settings dialog,
not just the suggestions list. Keyboard users lose what they typed in the
dialog. Escape now closes only the list, and a second Escape closes the
dialog.

#### How should this be manually tested?

Any desktop browser. Use the demo page at `examples/settings.html`.

1. Open the dialog with the "Settings" button.
2. Type "da" in the search field, so suggestions appear.
3. Press Escape. The list closes, the dialog stays open, and focus stays in
   the search field.
4. Press Escape again. The dialog closes and focus returns to "Settings".

#### Any background context?

I suspect this broke when the dialog started listening for Escape on
`document`. The suggestions list still listens on the input, so both
handlers run. Mouse behavior doesn't change.

#### Related issues

Fixes #318

- [x] The title follows Conventional Commits
- [x] Lint and tests pass
- [ ] Docs updated
```
