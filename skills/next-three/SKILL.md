---
name: next-three
description: >-
  Cuts a long backlog, roadmap, TODO list or agent plan down to the next three things that move the
  epicenter, and parks the rest. Use when a list has more than a handful of items, when planning a
  session or sprint, or when an agent produces a long multi-step plan.
---

# Next three

Long lists do not get done. They get partly done, in whatever order was most fun, and the
important item sits at number fourteen. Agents make this worse: a plan with twenty steps looks
thorough and is easy to generate.

## What to do

1. **Read EPICENTER.md** for the one thing and its "done when". If it does not exist, run the
   `epicenter` skill first.
2. **Score each item with one question:** does it bring "done when" closer, right now?
   - Yes, directly: candidate.
   - Only after something else exists: later.
   - No: Not now.
3. **Pick three.** Order them so each one leaves something working that you can try. Prefer the
   smallest item that unblocks the next.
4. **Make each one concrete:** a verb, an outcome and a check, e.g. *"Parse pasted hours into rows:
   pasting last month's sheet shows 22 rows with the right totals."*
5. **Park the rest.** Move items that are not the epicenter to **Not now** in EPICENTER.md. Drop
   duplicates and vague items ("improve UX", "refactor") unless they can be stated as a check.

## Output

```markdown
Next three
1. Parse pasted hours into rows: pasting last month's sheet shows 22 rows with correct totals.
2. Invoice layout: one page with client, period, lines and total, matching the sample.
3. PDF download: the button saves a PDF that opens and prints correctly.

Parked under Not now: email sending, currencies, client portal, dark mode (4 more items).
```

Then start on number one. When all three are done, run this again: the list will look different
once something real exists.
