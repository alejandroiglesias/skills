# New Issue

## Title

What goes wrong, in everyday words and present tense, in about 90 characters
or fewer: "Removing a carousel without autoplay fails partway", not
"Carousel.destroy throws when autoplay is false". A code name only when the
thing has no everyday name. Copy the repo's title prefix if it has one.

## Body

Fill in this shape. The first two lines are for everyone, under about 60
words, without code names or file names. The details add to them in code terms.

```markdown
<What goes wrong, in 1 or 2 sentences: what people notice, and where.>
**Impact:** <who it affects and how much. Mark guesses: "I didn't check which pages do this.">

### Developer details

**Steps:**
1. <A step the reader can run, including any flag or config it needs.>

**Expected:** <result>
**Actual:** <the exact error text or behavior>

**Cause:** <up to 3 sentences: the file and function, and what goes wrong there.>

**Fix:** <the change, in 1 or 2 sentences.>
**Verify:** <a test to add or re-enable, or a page to check.>
```

A task, rather than a bug: replace Steps, Expected, Actual and Cause with
**Now:** and **Wanted:**. Add a line only when it applies: **Called from:**,
**Not checked:**, **Watch out:** (code that hides the problem, or behavior the
fix must keep), **Failing test:**, `Blocks #<n>`.

Developer details run about 80 to 180 words, not counting URLs and error text.
Leave out how you found the problem and who last changed the code.

## Example

```markdown
Removing an image carousel that has autoplay turned off fails partway, so its slides can stay on the page.
**Impact:** pages that remove these carousels, for example when a modal closes. I didn't check which pages do this.

### Developer details

**Steps:**
1. Create a carousel with `new Carousel(el, { autoplay: false })`.
2. Call `carousel.destroy()`.

**Expected:** no error, and `el` is empty.
**Actual:** `TypeError: this._timer.stop is not a function`. The rest of `destroy()` doesn't run.

**Cause:** with `autoplay: false`, `src/carousel/createTimer.js` returns a placeholder object that has no `stop()`. `Carousel.destroy()` in `src/carousel/Carousel.js` calls it without a check.

**Fix:** add `stop()` to the placeholder object.
**Verify:** add a unit test that destroys a carousel made with `autoplay: false`, and check that `el` is empty.
```
