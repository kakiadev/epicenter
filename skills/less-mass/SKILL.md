---
name: less-mass
description: >-
  Audits a codebase, diff, pull request or architecture plan for mass: dependencies, abstractions,
  duplicated state, configuration and code that the epicenter does not need, and proposes what to
  delete. Use before merging, when refactoring, when a project feels slow to change, or after an
  agent has generated a lot of code.
---

# Less mass

Mass is everything you have to carry when you change direction: dependencies, layers, options,
files, and code nobody uses. Agents add mass quickly because generating code costs them nothing.
Reading, testing and changing it later costs you.

The goal of this audit is a shorter list of things to delete, not a longer list of things to add.

## Checklist

### Dependencies
For each dependency in `package.json`, `requirements.txt`, `pyproject.toml`, `go.mod`,
`Cargo.toml`, `Package.swift` or equivalent:
- Does the standard library or the platform already do this? (`fetch`, `URL`, `Intl`,
  `structuredClone`, CSS grid, `pathlib`, `datetime`...)
- Is it used in one or two places for something 10 to 20 lines of plain code would do?
- Does it pull in far more than the one function you use?
- Is it still used at all?

### Abstractions
- Interfaces, base classes, factories or "providers" with only one implementation.
- Plugin systems, registries and event buses with one plugin or one listener.
- Configuration options and feature flags nobody sets.
- Wrappers around a library that only rename its functions.

Rule of thumb: inline it until there are three real, different uses.

### State
- The same fact stored in two places (a store and the URL, a cache and the database, a copy in
  component state). Keep one source and derive the rest.
- Global state for something only one screen uses.

### Code and files
- Dead code, unused exports, commented-out blocks and stale TODOs: delete them; git remembers.
- One feature spread over many folders: bring it together.
- Generated boilerplate that nothing calls.
- Anything built for an item on the Not now list in EPICENTER.md.

## Output

Report the findings as a list of cuts, most mass removed first. For each: what to remove, what
replaces it (often nothing), and the risk. Example:

```markdown
1. Remove `lodash` (used for `debounce` and `groupBy` only): 12 lines of plain code. Low risk.
2. Inline `StorageProvider` interface: one implementation (`LocalStorage`). Low risk.
3. Delete `src/admin/`: on the Not now list, not reachable from any route. No risk.
```

Then apply the low-risk cuts if the user agrees, run the tests or the app to confirm nothing broke,
and report how much went: files, lines and dependencies removed.
