---
name: epicenter
description: >-
  Use first, before planning or writing code, whenever the user asks to build, plan or scope a new
  app, product, tool or feature, and always when the request lists several features at once.
  Finds the one capability the product exists for, writes it to EPICENTER.md with a "done when"
  check and a "not now" list, and builds only that. Also use when an idea is vague or the user
  asks what to build first.
---

# Epicenter

AI agents make features cheap to start. That is the trap: it becomes easy to build ten things
halfway instead of one thing well. This skill picks the one thing, writes it down, and makes
everything else wait.

The epicenter is the part of the product that cannot be removed without the product ceasing to
exist. A calendar without reminders is still a calendar. A calendar without events is nothing.

## 1. Find it

Read what the user wants, then strip it down. Set aside, for now:

- accounts, sign-up, roles and permissions
- billing, plans and limits
- settings, themes, preferences
- landing pages, onboarding, emails, notifications
- admin dashboards, analytics, exports
- integrations, plugins, APIs for other people

What is left is usually one interaction. Name it in one sentence, in this shape:

> **[Who]** can **[do one thing]** and **[gets one result]**.

If you need "and" twice, it is two things. Pick the one the other depends on.

If the request is too vague to tell, ask the user one question: *"If this could do only one thing
on day one, what would it be?"* Do not ask more than that before proposing an answer.

## 2. Write EPICENTER.md

Create `EPICENTER.md` at the project root (or update it if it exists). Keep it short enough to
read in thirty seconds:

```markdown
# Epicenter

**The one thing:** A freelancer can paste their hours for the month and get a correct invoice PDF.

**Done when:** I paste last month's hours from a spreadsheet and download a PDF I would send to a
client, without editing it.

## Not now
- Accounts (single user, local file)
- Sending invoices by email
- Multiple currencies
- Client portal

## Decisions
- 2026-12-11: Store everything in one JSON file. No database until there are two users.
```

Rules for each part:

- **The one thing:** one sentence, no "and also".
- **Done when:** something a person can check by using it, not "tests pass" or "code complete".
  It should be reachable in an afternoon of focused work. If it is not, cut the one thing smaller.
- **Not now:** everything you set aside, so it is parked, not forgotten. Write the reason in a few
  words when it is not obvious.
- **Decisions:** one dated line per call that would otherwise be argued about again.

## 3. Build only that

- Build the epicenter end to end before anything around it. Fake what you must at the edges: a
  hard-coded user, a local file, a seeded list.
- Make the part you do build good: real states for empty, loading and error, no dead buttons, no
  placeholder copy in the main flow. Half a product, finished, beats a whole product, half done.
- When "done when" is true, stop and show the user. Do not keep polishing or quietly start on the
  "not now" list.

## 4. Keep it

From now on, check new requests and your own ideas against EPICENTER.md. Anything outside it goes
to **Not now** (see the `not-now` skill). The file is the memory between sessions: read it at the
start of each one.

The epicenter can change, but only on purpose. If the user decides the one thing was wrong, rewrite
the file and log the change under **Decisions**. Do not let it drift by accumulation.
