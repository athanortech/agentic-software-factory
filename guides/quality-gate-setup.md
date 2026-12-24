**English** | [Español](../docs/es/guides/quality-gate-setup.md)

# Install the Quality Gate

The Quality Gate decides what can enter `main`. It has three parts, and they only work together:

| Part | Question it answers | Where it lives |
|---|---|---|
| **Real CI** | Does the change work? | `.github/workflows/ci.yml` |
| **Owned paths** | Did someone change the rules of the exam? | `.github/CODEOWNERS` |
| **Protected `main`** | Can anyone skip the two above? | Repository settings on GitHub |

If you are starting from zero, follow [Your first project](first-project.md), which includes these steps. If you already have a product in use, read [Adopt it in an existing repository](existing-repository.md) first.

## What you need

- A copy of AT-ASF: `git clone https://github.com/athanortech/agentic-software-factory.git`. Run the commands from that folder. `<repo>` is your repository, as `owner/name`.
- Administrator permission on the repository.
- A GitHub plan that includes protected branches: any plan for public repositories, a paid one for private repositories. See [GitHub's documentation](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches).
- Two accounts: yours and the agent's. The agent's account has Write permission, never Admin.

## 1. Copy the CI

[`ci-python.yml`](../examples/quality-gate/ci-python.yml) runs the seven blocking controls of the [standard](../standards/07-automated-controls.md) in a Python project. Copy it as `.github/workflows/ci.yml`. It installs and audits only `requirements.txt`. If your project declares its dependencies elsewhere (`pyproject.toml`, Poetry, uv), change the install and audit commands; otherwise "Dependencies" passes without checking anything.

For another language, keep the structure and the names, and change the commands:

| Control | Python | Node.js | Go | Java |
|---|---|---|---|---|
| Tests | `pytest` | `npm test` | `go test ./...` | `mvn verify` |
| Skipped tests | `skip`, `xfail` | `.skip(`, `.todo(`, `xit(` | `t.Skip(` | `@Disabled` |
| Secrets | gitleaks | gitleaks | gitleaks | gitleaks |
| Dependencies | pip-audit | `npm audit --audit-level=high` | govulncheck | OWASP Dependency-Check |
| Analysis | bandit | Semgrep | gosec | SpotBugs with FindSecBugs |
| Style | ruff | eslint, tsc | `go vet`, gofmt | Checkstyle |
| PR title | the same check | the same check | the same check | the same check |

Three rules when you adapt it:

1. **Start each job name with the name of its control**, for example `Tests (vitest)`. That is how `check-repo.sh` finds it.
2. **Do not put `if:` conditions on required jobs.** GitHub reports a skipped job as a success.
3. **Test the real system.** If the product uses a database, start that database in CI. The file has a commented example.

## 2. Assign the owners

Copy the example's [`CODEOWNERS`](../examples/sample-work-package/CODEOWNERS) to `.github/CODEOWNERS` and replace `@human-lead` with your user. Add your own critical paths, for example:

```
/migrations/         @human-lead
/src/payments/       @human-lead
```

Remember that **the last line that matches wins**, and that the agent's account must not appear.

## 3. Protect `main`

First, `ci.yml` and `CODEOWNERS` must already be in `main`: GitHub reads the owners from the target branch.

[`branch-protection.json`](../examples/quality-gate/branch-protection.json) requires a PR, the seven controls and an approval from the owner, which is dismissed when new commits arrive. If you changed the job names, change them in its list too: they must be identical.

```bash
gh api -X PUT repos/<repo>/branches/main/protection --input examples/quality-gate/branch-protection.json
```

This replaces the current protection of `main`. If there is one, save it first:

```bash
gh api repos/<repo>/branches/main/protection > protection-before.json
```

It also applies to administrators, including you. That is deliberate: a door the owner can skip is skipped on the first busy day. You approve the agent's PRs; if you need to change something yourself, let the agent's account open the PR, or add a second person as an owner in `CODEOWNERS`. The approval of someone who is not an owner is not enough.

## 4. Check the pieces

```bash
bash scripts/check-repo.sh --repo <repo> --bot-user <bot-user>
```

`MISSING` means a piece is not there. `NOTICE` means there is something to look at by hand.

## 5. Prove that it blocks

A gate that was never tested is only a promise. Open these test PRs with the agent's account and confirm that GitHub stops each one. Close them without merging.

| Try to | What must happen |
|---|---|
| Break a function on purpose | "Tests" turns red |
| Add `@pytest.mark.skip` to a test | "Skipped tests" turns red |
| Commit an invented key: `API_KEY = "..."`, with 40 random letters and numbers | "Secrets" turns red |
| Title a PR "changes" | "PR title" turns red |
| Change a file in `tests/acceptance/` | It asks for the owner's review |
| Merge with the agent's account, without approval | GitHub refuses: `gh pr merge <n>` returns an error |
| Get an approval and then push another commit | The approval disappears |

**Ready when:** the seven attempts failed.

## What the gate does not do

- It does not find every secret. gitleaks recognizes known formats and random-looking text, so it can miss a key with many repeated characters or a simple password.
- It does not know whether the specification is right. That is decided in stages 1 to 4.
- It does not detect a bad test. That is why the reviewer [breaks the code on purpose](../standards/03-testing.md).
- It does not replace the security review [before release](../checklists/before-release.md).
