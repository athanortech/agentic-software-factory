# Template for AGENTS.md (or CLAUDE.md) in a project repository

> Copy as `AGENTS.md` in the repository root. Most coding agents read `AGENTS.md`; Claude Code reads `CLAUDE.md`, so you can keep `CLAUDE.md` as a copy or a short pointer to `AGENTS.md`. Keep it short (under 200 lines is a good limit).
>
> These files are context for the agent. They are not enforced rules. Anything that must hold no matter what goes into a test, a CI check, CODEOWNERS or branch protection.

```markdown
# <Project>

## Before you start
- The design rules. Read `docs/DECISIONS.md` and the specification in `docs/specification/`.
- Do not invent: if something is not specified, stop and write it as a question in the PR.
- Follow the work package and the issue you were given. Work only within their scope.

## How we work here
- One branch per task from `main`; changes are merged through a pull request.
- Commit messages follow Conventional Commits (feat:, fix:, docs:...).
- Every new feature comes with automated tests.
- Never store secrets (keys, tokens, passwords) in the repository.
- Never commit real personal data. Test data is synthetic and marked as such.

## Keep the code small
- Build only what the assignment asks for, with no extra options or features.
- Before writing something new, use what already exists: first this repository, then the language's own library, then the packages already installed.
- Do not add a dependency to save a few lines.
- Do not create classes or layers that are used only once.
- Follow the structure of this repository, and fix a cause once, in the shared code.
- Small code does not mean fewer safeguards: keep types, validation, error handling and tests.

## Protected paths
- `tests/acceptance/`, `.github/`, `scripts/` and the test configuration
  (`conftest.py`, `pytest.ini`...) are owned by the Human Lead.
- Do not modify existing acceptance tests. If you think one is wrong, say so in the PR.

## Critical rules
<Rules that must never be broken, by ID, for example:>
- R-004: <short text>
- R-011: <short text>

## Data that must never be written
<For example: real names, national ID numbers, email addresses, credentials.>

## Commands
- Install: <command>
- Test: <command>
- Run locally: <command>
- Full verification: <command>

## When you finish a work package
- Run the tests and check the Definition of Done.
- Update CHANGELOG.md.
- Report what you did, what is pending and which decisions are missing.
```
