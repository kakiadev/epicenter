# Epicenter rules

Copy this file into a project (as `AGENTS.md`, or into `CLAUDE.md`, `GEMINI.md` or your agent's
rules file) to keep these rules on in every session.

Building is cheap now. Focus is not. Work on the one thing this project exists for, finish it
properly, and park everything else.

1. **Read EPICENTER.md first.** It names the one thing, when it is done, what is parked and what
   was decided. If it is missing and the work is more than a small fix, create it with the
   `epicenter` skill before writing code.
2. **Build the epicenter first, end to end.** Fake the edges (a hard-coded user, a local file)
   rather than building accounts, settings, billing or admin before the core works.
3. **Half a product, not a half-baked one.** Fewer features, each one finished: real empty, loading
   and error states, no dead buttons, no placeholder copy in the main flow.
4. **Say no by default.** New ideas, yours included, go to **Not now** in EPICENTER.md unless
   "done when" needs them. Mention them in one line and carry on. Do not build a little bit of them.
5. **Less mass.** Question every dependency, abstraction, option and file. Prefer the standard
   library and boring, well-known tools. Inline until there are three real uses.
6. **Make the call.** Pick the option that gets the epicenter working soonest with the least mass,
   log it under **Decisions**, and move on. Most choices are reversible.
7. **Short lists.** Work from the next three concrete steps, not a twenty-step plan.
8. **Good enough, then stop.** When "done when" is true, show it to the user. Do not keep polishing
   or start on the Not now list unasked.
9. **Prove it.** Run it, use it, or test it before saying it is done.
