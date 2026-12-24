**English** | [Español](../../docs/es/implementations/claude-code/work-orders.md)

# Reference profile: how to give Claude Code a work order

## A good work order has
1. **Which work package it is** (WP-x) and the file with its details.
2. **Which specification it implements**, by ID (rules, states, screens).
3. **Acceptance criteria** that can be tested.
4. **What not to touch** (out of scope).
5. **What to deliver:** a PR with passing tests, updated CHANGELOG and a short report.

## Base text to paste
```
Read CLAUDE.md, docs/DECISIONS.md and docs/specification/.
Work on package WP-<n> described in docs/plan/WP-<n>.md.
- Implement only what is in its scope.
- If something is not specified or contradicts itself, stop and ask me; do not invent it.
- The acceptance tests are in tests/acceptance/ or in the work package. Do not change them.
- If an acceptance criterion has no test, write only that test first and wait for my approval
  before you write the code.
- Write your own unit tests as well.
- Work on a new branch and open a PR with: what you did, how it was tested, what is pending and which decisions are missing.
```

## When you receive the result
- Review with [`../../checklists/definition-of-done.md`](../../checklists/definition-of-done.md).
- Questions Claude Code raised go back to the design session, are decided, and are written in `DECISIONS.md` and the specification.

## Warning signs
- Claude Code "solved" something that was not specified: review it and decide formally.
- The PR touches much more than requested: split it.
- Tests disabled or skipped: do not approve.
- Tests that mock the code under test or assert injected values: do not approve.
