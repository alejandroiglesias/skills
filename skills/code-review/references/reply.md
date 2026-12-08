# Step 6: The Reply

Write the reply in the user's language, with the rules in
[writing-style.md](writing-style.md). The reply has these parts, in this
order:

1. **First line:** the verdict and the one next action. For someone else's
   PR: approve, approve with comments, or request changes. For the user's own
   work: ready, ready after fixes, or not ready. Under it, any difference
   between the reviewers that ran and the plan.
2. **Ranked findings.** One numbered list, grouped under these headings:
   - **S0, broken:** the change doesn't work, or it breaks something.
     Required.
   - **S1, resolve before merge:** a decision someone must make (product,
     design, accessibility, security) or a release risk. Required.
   - **S2, should fix:** a follow-up ticket is fine.
   - **S3, nice to have:** naming, comments, conventions.
   - **FYI:** no action. Changelog notes, pre-existing problems.

   An S0 or S1 item has 1–3 bullets: what happens, with a concrete example;
   how you know (`ran it`, `read only` or `inferred`) and which models raised
   it; and the cost to fix (`about 15 min`). Other items are one line. When
   an item rests on something outside the code (a browser event, a stacked
   branch, a version bump), explain it in one clause. Under the list, a
   `Dropped:` line names each reviewer finding you rejected, and why.
3. **Close calls:** items whose rank you're unsure of, with your pick and
   why. The user decides.
4. **By source:** for someone else's PR, a comment for every S0 and S1, in
   the format below, with line numbers from the PR head for the "Files
   changed" view. For the user's own work, a fix list: one line per S0 and
   S1 under its finding number, with the file and the fix, or the decision it
   waits for. Then an offer to make them.
5. **Last:** "S2 and S3 comments on request" (or "fixes on request"), then
   "Still unverified" (each claim and the step that settles it), then
   `Next:` with one action.

## Comment format

```
**1. `src/checkout/submitOrder.js` line 88** (Required)
> Required: Could we keep the retry here? Without it, a dropped connection during checkout shows an error, and #412 added that retry on purpose (I read the code, not tested). Is that intended?
```

- The label opens the body: S0 and S1 `Required:`, S2 `Consider:`, S3
  `Nit:`, FYI `FYI:`.
- Two or three sentences of 25 words or fewer, as one plain paragraph, with
  at most a one-line inline code suggestion. Open with the ask, as a question
  ("Could we…?"). Then the evidence in one clause. End on a second question
  only when you need the author's intent or a decision ("Is that
  intended?").
- Voice: friendly and direct, the user's own, with no agent signature. Keep
  every real hedge ("I think"). Thank the author only for a specific thing
  done well.
- Each behavior claim names its evidence: "I tested on iPhone 16", "I read
  prod's `Cart.submit`", or "I think, not checked".
- The language of the PR.
- A finding about the PR title or body is a general comment, not a line
  comment.

## Posting

Post only when the user asks, and only the exact text they approved. After a
change, show the text again and wait. Then check that GitHub returned the
comment URL.

## Follow-ups

- The user re-ranks or drops a finding: accept it and restate the required
  list.
- "Where did you get this?": name the source, or say it was your inference
  and rewrite the comment as a question.
- The user can't find a line: give the full path, the reviewed SHA, and the
  code on that line.
