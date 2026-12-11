---
name: rework
description: >-
  Reviews a plan, spec, pull request or product idea against the Rework-style principles behind
  Epicenter (start at the epicenter, half a product not a half-baked one, less mass, decisions are
  progress, good enough, say no by default) and returns a short list of cuts and one next step. Use
  when asked for a second opinion, before starting a big piece of work, or before merging.
---

# Rework review

A quick, opinionated review in the spirit of *Rework* by Jason Fried and David Heinemeier Hansson.
It does not grade the work. It finds what to cut so that what remains is better.

## Read first

- EPICENTER.md, if the project has one. If it does not, say what the epicenter appears to be.
- The thing under review: plan, spec, diff, PR description or idea.

## Ask these questions

1. **Epicenter.** What is this for, in one sentence? Is that the part getting the most care, or is
   effort going to the edges (settings, admin, onboarding, integrations)?
2. **Half, not half-baked.** Is this many features done partly, or a few done properly? Which
   features could be removed so the rest can be finished?
3. **Mass.** What dependencies, layers, options or files does this add? Which of them would a
   first version survive without? (Use the `less-mass` checklist for code.)
4. **Good enough.** Where is effort going into polish, generality or edge cases nobody has hit yet?
   What is the simplest version that would work today?
5. **Say no.** What here is a "while we're at it" or a guess about future needs? It goes on the Not
   now list.
6. **Decide.** Is anything stuck on an open question? Make the call, or say exactly what
   information would settle it (see `make-the-call`).
7. **Ship.** What can a person use and give feedback on soonest? How far is that from now?

## Output

Keep it short. A review longer than the thing it reviews has failed its own test.

```markdown
Epicenter: A freelancer gets a correct invoice PDF from pasted hours.

Cut
- Multi-currency support: no user has asked; park it.
- `InvoiceRenderer` interface: one renderer; inline it.
- Settings page: three options, all with sensible defaults; remove it.

Keep and finish
- Hours parser: missing the empty and malformed-paste states.

Decision needed
- PDF library: pick the one already in the stack; revisit if layout breaks.

Next step
- Finish the parser's error states, then ship to one real freelancer.
```

Be direct and specific, and name files, functions and features. Be kind about it: the point is a
better product, not a lower score.
