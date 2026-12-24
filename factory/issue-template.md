**English** | [Español](../docs/es/factory/issue-template.md)

# Template: issue for the Coding Agent

> Copy into the body of an issue with the factory's trigger label (for example `agent-ready`). The Coding Agent does not see the design conversation or the design folder: **everything it needs must be in the issue or in the repo.**

```
## Package
WP-<n>: <name>. Read AGENTS.md before you start.

## What to achieve
<2 to 4 lines in plain language: the visible result, not the implementation.>

## Rules it implements
<IDs and short text of each rule, copied from the specification: R-xxx ...>

## Acceptance test
Create tests/acceptance/test_wp_<n>.<ext> with **exactly** this content.
It fails today; the assignment is finished when it passes without modifying it
and CI is green. If you think it is wrong, say so in the PR; do not change it.
<full test code>

## Files you may touch
<list of paths or modules, plus README.md and CHANGELOG.md>

## Out of scope (do not touch)
<list: other modules, existing migrations, existing acceptance tests, test configuration (conftest.py, pytest.ini...), CI>

## Forbidden
- Leaving empty functions, stubs or TODOs in what this WP asks for.
- Making a test pass by injecting the result or by mocking the code under test.
- Skipping, disabling or deleting tests.
- Deciding something that is not specified: if something is missing, write it as a question in the PR.
- Writing personal data or secrets (see AGENTS.md).

## Delivery
A PR with: what you did, the output of the repository's verification command,
what is pending and any questions you have.
```

**Notes for the reviewer:**
- Do not set a branch name in the issue: the factory uses its own (for example `agent/issue-<n>`), and asking for another one confuses it.
- To order assignments, add `Depends on: #<n>` in the body: the factory waits until that issue is closed.
- The only gate for the factory to pick up an issue is the trigger label. Triage labels (`ready-for-dev`, `priority:*`) only order the queue.
