# Step 5: Prove Each Finding

Reviewer output is a hypothesis. Rank a finding only after its row in this
table is done. Run every check yourself. "Still unverified" is only for
checks you can't run, such as a device test or a person's answer.

| If the finding… | Then |
|---|---|
| says what a call or method does | Reproduce it through the real receiver (`new CheckoutForm()`, not its base class). Grep the whole class chain for an override (`git grep -n "submit(" -- src`). |
| would be S0 | Give a command the user can run to see it, and the folder to run it in. No proof: put it under "Still unverified", not in S0. |
| repeats a rule or tool behavior ("the release script bumps the version from the commit type") | Find the source (doc, config, skill file) and name it. No source: drop it. |
| suggests limiting or removing behavior ("only guests need this") | Check why the code exists. Not checked: write it as a question to the author. |
| mentions another PR's or issue's state | Check it again just before the reply. States change during a review. |
| cites a line | Path from the repo root, line in the reviewed state (`test/unit/cart.test.js:112`). For a test, add its name ("retries once after a dropped connection"). Unchanged line: attach it to the changed line that exposes it. |
| names an API, event or option | Confirm it in the docs or typings for the version that ships. |
| claims frequency or cost | Count the call sites. State the number and whether it matters. |
| describes behavior with a verb ("strips", "normalizes") | Add an input → output example (`pt-BR` → `pt`). |
| says "I checked prod" from reading code | Write "I read prod's code", or test on a device first. |
