# Epicenter

**Stay on the one thing.** Agent skills that keep your AI on the core of what you are building,
instead of building everything it can.

Coding agents made features cheap. Ask for an invoicing app and you get accounts, a settings page,
dark mode, three export formats and a dashboard, all half working, before a single invoice comes
out right. You can't do everything, but now it is very easy to start everything.

Epicenter is a small set of skills, inspired by
[*Rework*](https://basecamp.com/books/rework) by Jason Fried and David Heinemeier Hansson, that
pushes the other way: find the epicenter, build that properly, park the rest, and stop when it
works.

## How it works

Everything hangs off one file in your project, `EPICENTER.md`:

```markdown
# Epicenter

**The one thing:** A freelancer can paste their hours for the month and get a correct invoice PDF.

**Done when:** I paste last month's hours and download a PDF I would send to a client, unedited.

## Not now
- Accounts (single user, local file)
- Email sending, currencies, client portal, dark mode

## Decisions
- 2026-12-11: One JSON file, no database until there are two users.
```

The agent writes it, reads it at the start of every session, and checks new ideas against it.
Anything that "done when" does not need goes to **Not now**, which means parked and written down,
not built a little bit. [Full example](examples/EPICENTER.md).

## Skills

| Skill | What it does |
|---|---|
| [`epicenter`](skills/epicenter/SKILL.md) | Finds the one thing, writes EPICENTER.md with a "done when" check and a Not now list, and builds only that. |
| [`not-now`](skills/not-now/SKILL.md) | Says no by default. Parks new requests and the agent's own extras, then gets back to work. |
| [`make-the-call`](skills/make-the-call/SKILL.md) | Turns an open debate into one decision, a dated line in EPICENTER.md, and the next step. |
| [`next-three`](skills/next-three/SKILL.md) | Cuts a long backlog or a twenty-step agent plan down to the next three concrete steps. |
| [`less-mass`](skills/less-mass/SKILL.md) | Audits code or a plan for dependencies, abstractions and files you don't need, and proposes cuts. |
| [`rework`](skills/rework/SKILL.md) | A short, opinionated review of a plan, spec or PR: what to cut, what to finish, what to decide. |

Agents pick these up on their own when they fit (starting a project, a long plan, a new idea
mid-task, a PR). You can also call them by name, for example `/epicenter` in Claude Code.

[`AGENTS.md`](AGENTS.md) has the same principles as always-on rules for your project.

## Before and after

> **You:** Build me an invoicing app for freelancers: accounts, clients, time tracking, invoices,
> PDF export, email sending, Stripe payments, recurring invoices, multi-currency and a dashboard.

**Without Epicenter**, the agent scaffolds auth, a database schema for twelve tables, a dashboard
with charts and settings pages. An hour later there is a lot of code and no invoice.

**With Epicenter**, it answers:

> The epicenter is: a freelancer pastes their hours and gets a correct invoice PDF. Done when you
> can paste last month's hours and download a PDF you would send unedited. I've parked accounts,
> email, Stripe, recurring invoices, currencies and the dashboard under Not now in EPICENTER.md.
> Next three: parse pasted hours, the invoice layout, the PDF download. Starting with the parser.

## Install

**Claude Code** (as a plugin, which also loads EPICENTER.md at the start of every session):

```
/plugin marketplace add kakiadev/epicenter
/plugin install epicenter@epicenter
```

**Codex, Cursor, Gemini CLI, Antigravity, Claude Code and other agents** that support Agent Skills:

```bash
npx skills add kakiadev/epicenter
```

**By hand:** copy the folders in `skills/` into your agent's skills directory, for example
`~/.claude/skills/` for Claude Code.

For always-on rules, copy [`AGENTS.md`](AGENTS.md) into your project root (or paste it into
`CLAUDE.md`, `GEMINI.md` or your agent's rules file).

## Contributing

**We only accept LLM-generated changes.** We do not accept human-written code, including tests.
See the [contribution guide](CONTRIBUTING.md) for the required authorship declaration and PR
checklist.

Issues and pull requests are welcome. In keeping with the idea, the bar for new skills is high:
fewer, sharper skills beat a long list. A good contribution usually makes an existing skill shorter
or clearer.

## Credits and license

The principles come from *Rework* by Jason Fried and David Heinemeier Hansson (37signals). Read
the book; this repo is a working reminder of it, not a substitute. Epicenter is not affiliated with
37signals.

MIT. See [LICENSE](LICENSE).
