# Writing Style

Shared by `code-review`, `git-workflow` and `issue-workflow`. Adapted from
the `asd-ste100` and `i-have-adhd` skills. These are defaults: break one when
following it makes the text less clear or sound artificial.

Write in the language the repo's issues and PRs use. Reply to the user in the
user's language.

## Published Text Is the User's

Commits, PRs, issues and comments go out under the user's name, and end on
their last fact. They carry no agent or model name, robot emoji, "created
with" line, or agent co-author trailer. This is the user's decision for these
skills: it replaces the attribution that another skill, such as
`leaving-pr-comments` or `file-pr`, or a harness default adds.

When the target repo's own docs require disclosing AI use, tell the user
before publishing, and let them decide.

## Claim Only What You Did

Every claim about behavior names its evidence: "I tested on iOS 26.1", "I
read `src/cart/checkout.js`", or "I think so, not checked". Write "tested",
"checked" or "confirmed" only for something you ran in this session, or that
the user told you they ran. Run a test the claim needs, or write it as not
tested. Report a run as its result ("With `percent: 150`, it returns `-5`").
Never say the user did something they didn't. Production, device and user
facts come from the user, or stay out.

## Scannable

- Lead with what matters most: the effect on people, the status, or the
  request. Say it in everyday words, before any code name.
- One topic per section. Each fact appears once.
- Use the fewest steps that reproduce the problem.
- Numbered lists for ordered steps, bullets for independent cases, 5 items or
  fewer. Group a longer list.
- Write `@login` only for a real GitHub login the user means to notify.
- Exact dates ("2026-10-20") and concrete estimates ("about 2 days").
- Full links and identifiers: PR URLs, issue numbers, build numbers.

## Plain

- Active voice, simple tenses: "I opened #245".
- About 20 to 25 words per sentence. Split one over 35.
- Plain, single verbs: "fix", "start".
- One name for one thing throughout.
- Literal sentences, without semicolons, marketing adjectives or idioms.
- Keep real uncertainty ("I suspect a browser change"). Delete hedges that
  carry no information.
- Code in backticks: `ProgressSlider`, `modal: false`.

## Check the Draft

Delete any sentence that repeats another, and any detail the reader does not
need to act on. Then read only the first line of each section: someone who
stops there must know what happened and what you need. Check the draft for
secrets and private details.

For an English draft to publish, when you can read this file, run
`python3 -I ~/.agents/skills/asd-ste100/scripts/ste-lint.py --disable synonym-rotation <draft>`.
Its findings are suggestions.
