# More Common Mistakes

| Mistake | Fix |
|---|---|
| Reviewing only `git diff` for local work, missing untracked files or unpushed commits | The snapshot script covers commits, staged, unstaged and untracked files |
| Briefing a review of work done in this conversation with what changed and why | Give the diff and the spec only. The reviewers judge the change, not your account of it. |
| S0 "proved" on a base class, but the subclass overrides the method | Build the real receiver. Grep the class chain. |
| Passing on a reviewer's rule ("the release script picks the bump") | Name the source or drop the claim |
| "I checked prod… so this matches prod" from reading code only | "I read prod's code", or test on a device first |
| "Only those cases need it" with no check | Ask the author which cases hit the bug |
| "#251 is still open" when it closed an hour ago | Check again just before the reply |
| `:112`, or `cart.test.js:63` | `test/unit/cart.test.js:112` ("retries once after a dropped connection") |
| Long, structured comments with bold labels and code blocks | Two or three friendly sentences, ask first |
| Issue-tracker priorities (P1–P5) | S0–S3 in the list, labels in the comments |
| "Run this grep and paste the output" | Run it yourself, then rank |
| A reviewer's "Declined to judge" item left out of the reply | Prove and rank it, or drop it with the reason |
