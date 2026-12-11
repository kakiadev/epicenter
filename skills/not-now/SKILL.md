---
name: not-now
description: >-
  Says no by default to work outside the epicenter: parks new feature ideas, "while we're here"
  extras and the agent's own urge to add things on the Not now list in EPICENTER.md, then returns
  to the current task. Use when a new request or idea arrives mid-task, when about to add something
  nobody asked for, or when scope is growing.
---

# Not now

With an agent, every idea is one prompt away, so every idea gets built. The cost does not show up
when the code is written. It shows up later as mass: more to test, more to explain, more to break,
and less attention for the thing that matters.

The default answer to a new feature is **not now**. Not "no forever": parked, written down, and
picked up only if it keeps coming back.

## When it applies

- The user asks for something new while the epicenter is not done yet.
- You notice something you could add: a setting, an export, a nicer abstraction, dark mode,
  a second provider, a CLI flag "for flexibility".
- A fix starts to grow into a refactor of things around it.
- A plan has more steps than the "done when" in EPICENTER.md needs.

## What to do

1. **Check it against EPICENTER.md.** Does "done when" need this to be true? If yes, it is part of
   the epicenter: do it. If no, continue.
2. **Park it.** Add one line to **Not now** in EPICENTER.md, with the reason in a few words if it is
   not obvious. If there is no EPICENTER.md, use the `epicenter` skill first.
3. **Say so in one sentence**, then go back to the task:
   > "Parked *CSV export* under Not now; it isn't needed for the first invoice. Back to the PDF."
4. **Do not build a little bit of it.** No stub, no TODO hook, no "prepared for later" interface.
   Later can add it when later comes.

## Your own ideas count most

Agents add things unasked: extra options, defensive layers, generic helpers, broader refactors.
Before writing anything the user did not ask for, apply the same test. If it fails, leave it out
and, if it seems genuinely useful, mention it as a Not now line rather than doing it.

## When the user insists

The user decides. If they want it now after hearing why it can wait, build it, and record it under
**Decisions** in EPICENTER.md ("Pulled CSV export forward: the accountant needs it for the pilot").
If it changes what the product is for, suggest rewriting the one thing instead of adding to it.

## Reading the Not now list

An item that keeps coming up from real use is a signal. An item nobody mentions again was not
needed. When the epicenter is done, review the list with the user and pick the next thing from
what people actually asked for, not from what was easy to imagine.
