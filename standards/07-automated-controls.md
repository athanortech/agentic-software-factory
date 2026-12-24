**English** | [Español](../docs/es/standards/07-automated-controls.md)

# Automated controls

What does not block the merge is only a recommendation. These controls run on every PR.

| Control | What it detects | Blocks? | Suggested tool | Rule it enforces |
|---|---|---|---|---|
| **Tests** | Code that does not do what was specified | Yes | The language's own | [`03-testing.md`](03-testing.md), 1 to 3 |
| **Skipped tests** | New `skip`, `xfail` or disabled tests | Yes | A search in the diff | [`03-testing.md`](03-testing.md), 10 |
| **Secrets** | Keys, tokens and passwords | Yes | gitleaks | [`04-security.md`](04-security.md), 3 |
| **Dependencies** | Known vulnerabilities | Yes, if high or critical and a fix exists | osv-scanner or the language's own audit | [`04-security.md`](04-security.md), 4 |
| **Analysis** | Security flaws in the code (SAST) | Yes, if high | Semgrep or equivalent | [`04-security.md`](04-security.md), 5 |
| **Style** | Common mistakes, types and format | Yes | The language's own (ruff, tsc, eslint) | |
| **PR title** | That it follows Conventional Commits | Yes | A regular expression | [`02-commits-and-versions.md`](02-commits-and-versions.md) |
| **PR size** | More than 400 changed lines, not counting generated files | No, it warns | A count of the diff | [`01-repository-and-branches.md`](01-repository-and-branches.md), 5 |

A ready-to-copy version for Python is in [`../examples/quality-gate/ci-python.yml`](../examples/quality-gate/ci-python.yml). It covers the seven that block.

## Rules
1. **The job name starts with the control name** (`Secrets (gitleaks)`), so its presence can be checked. [`scripts/check-repo.sh`](../scripts/check-repo.sh) looks for these names; use `--controls` if yours are different.
2. **It is required in the protection of `main`.** A control that runs but is not required does not protect.
3. **Exceptions are written down** in a file in the repository, with a reason and an expiry date. That file is in `CODEOWNERS`.
4. **Fixed versions** of the tools and of the Actions.
5. **In an existing project**, a new control only reports at first. Once its findings are fixed, it starts to block.

**What a person still reviews:** whether the specification is right, whether the tests measure what matters, and whether access and data handling make sense.

> Confirm the license and cost of each tool for private repositories before installing it.
