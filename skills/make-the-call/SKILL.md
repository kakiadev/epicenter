---
name: make-the-call
description: >-
  Turns an open question or a long back-and-forth about options into one decision, a one-line
  record in EPICENTER.md, and the next concrete step. Use when comparing libraries, architectures
  or approaches, when a discussion is going in circles, or when work is blocked on a choice that
  can be reversed.
---

# Make the call

Agents can produce a tidy comparison of five options in seconds, and it is easy to keep asking
for one more. Comparing is not progress. Shipping a working slice is, and most choices are cheap to
undo once you have one.

## 1. Sort the decision

- **Reversible** (most of them): which library, which file layout, which UI pattern, which
  provider behind one function. Decide now, in a minute, and move on.
- **Expensive to reverse:** data that users will create in a format you must keep, public URLs,
  public APIs, money and security. Spend a little more time, but still decide today.

## 2. Pick

Choose the option that:

1. gets the epicenter working soonest,
2. adds the least mass (fewest dependencies, fewest moving parts, least to learn), and
3. you can explain in two sentences.

Prefer boring, well-known technology. The interesting part should be the product, not the stack.

Do not pick on hypothetical scale, hypothetical users or features on the Not now list.

## 3. Record it

Add one dated line under **Decisions** in EPICENTER.md:

```markdown
- 2026-12-11: SQLite file, not Postgres. One user for now; revisit when there are two.
```

The "revisit when" part is the condition that would change the call. It stops the same debate from
starting again next week without new information.

## 4. Move

State the decision and the next step in two sentences, then do the step:

> "Going with SQLite: it is one file and needs no server, and nothing on the roadmap needs more.
> Next: the invoices table and the paste-hours import."

If the user disagrees, they decide; record their call the same way and continue.
