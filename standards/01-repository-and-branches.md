**English** | [Español](../docs/es/standards/01-repository-and-branches.md)

# Repository, branches and reviews

**Tool:** Git, with repositories on GitHub. The same rules apply to other hosts with equivalent features.

## Rules
1. **One repository per system.** Private by default for product code.
2. **`main` always works** and is what can be released. It is protected: nobody writes to it directly.
3. **One branch per task**, created from `main`, with a short name: `feat/csv-importer`, `fix/status-indicator`, `docs/readme`. Coding agents may use the branch name their tool generates.
4. **Pull request (PR) to merge.** Every change enters `main` through a PR that:
   - says what it does and which work package (WP-x) or backlog item (BL-x) it resolves;
   - passes the automated tests (CI green);
   - is reviewed before approval by someone who did not write it (the Human Lead, or the AI Architect / Reviewer recommending to the Human Lead).
5. **Small PRs.** One PR does one thing. A huge PR is split.
6. **No secrets in the repository** (see [`04-security.md`](04-security.md)). Use `.gitignore` from the first commit.
7. **A tag per release**: `v1.2.0` (see [`02-commits-and-versions.md`](02-commits-and-versions.md)).

## Review levels
The Human Lead approves every merge. **The level of the change decides how much is reviewed.**

| Level | Which changes | What the reviewer does | What the Human Lead receives |
|---|---|---|---|
| **Routine** | Documentation that does not change rules; wording; new tests that do not touch acceptance tests; minor dependency updates (PATCH) | CI green and the file list | One line: what changed |
| **Normal** | Features already specified, touching nothing critical | The full checklist | A short summary: what it does, how it was tested and what risk remains |
| **Critical** | Access and permissions; secrets; personal data; money; data migrations or deletion; CI and deployment; existing acceptance tests; test configuration; rules the project marks as critical | Reads the whole critical diff and tries at least one deliberate error and one hidden case. Done by a session that did not write the change | An explanation in plain language, what happens if it fails and how to roll back |

**How the level is decided**
1. **Which files the change touches** decides it, not who wrote it or how big it is.
2. If it touches files of several levels, **the highest one** applies. When in doubt, go up.
3. Critical paths are the ones listed by name in `CODEOWNERS`. Everything listed there is critical, with three exceptions: documentation that does not change rules, a new acceptance test identical to the one in the issue, and the general `*` line, which is there so that every merge needs the Human Lead.
4. Whoever writes the change cannot lower its level.
5. The reviewer states the level when recommending: "PR 12, routine, ready to approve".

## Minimum configuration on GitHub
- `main` branch protection: require a PR, require CI checks to pass (see [`07-automated-controls.md`](07-automated-controls.md)), require code owner review, require at least one approval, and dismiss approvals when new commits are pushed.
- **The Human Lead owns everything.** `CODEOWNERS` starts with `* @human-lead`, and no agent account is an owner. Without that line, code owner review only covers the listed paths, and an agent account with Write permission could merge its own PR in the rest. The protection has no exceptions for agent accounts.
- No auto-merge for agent pull requests.
- Dependabot alerts and secret scanning enabled when the GitHub plan includes them.
- A PR template with: what it does, how it was tested, what is missing.
