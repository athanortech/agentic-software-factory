**English** | [Español](../docs/es/guides/troubleshooting.md)

# Troubleshooting

Look for the symptom. If yours is not here, [open an issue](https://github.com/athanortech/agentic-software-factory/issues) with the command, the full message and what you expected. Remove any private data first.

## Installing the gate

| Symptom | Usual cause | What to do |
|---|---|---|
| `Upgrade to GitHub Pro or make this repository public` when protecting `main` | The plan does not include protected branches in private repositories | Make the repository public or change the plan. Without protection, the gate is only an agreement |
| `Branch not found` when protecting `main` | There is still no commit in `main`, or it has another name | Push the first commit; check the name with `git branch` |
| A check waits forever: "Expected — Waiting for status to be reported" | The name in the protection is not identical to the name of the job | Compare them: `gh pr checks <n>` against the `contexts` list |
| `check-repo.sh` cannot read the protection | Your account is not an administrator, or the repository uses rulesets | Use an administrator account, or check by hand |
| `CODEOWNERS` seems to have no effect | It has an error, the user does not have Write permission, or a later line replaces the earlier one | Open the file on GitHub: it marks the errors. The last line that matches wins |
| "Secrets" finds an old key | The control reads the whole history | Treat it as leaked: rotate it. Then record the exception |

## Working with the agent

| Symptom | Usual cause | What to do |
|---|---|---|
| You cannot approve the PR | Your account opened it | Check the agent's session with `GH_CONFIG_DIR="$HOME/.config/gh-agent" gh auth status`; close that PR and have the agent open another one |
| The merge button is disabled with everything approved | The branch is behind `main`, or the PR is a draft | "Update branch", then approve again if the approval was dismissed; or "Ready for review" |
| The agent pushes with your account | Git is using the credentials saved on your computer | Repeat [step 6 of the first project](first-project.md#step-6-give-the-agent-its-own-identity) |
| CI passes, but the product does not work | CI does not run the real product, or the test uses a mock of what it should test | Break the code on purpose. If CI stays green, fix the test before going on |
| The agent changed the acceptance test | It could not meet it, or it thinks it is wrong | Reject the PR. If the test really is wrong, change it in its own issue |
| It touched files that it should not | The issue did not list the files allowed, or it was too big | Ask it to remove them, and improve the next issue |
| The PR comes back again and again | The assignment is ambiguous | At the third attempt, stop. Split it or rewrite the rule |
| "PR title" is red | The title does not follow Conventional Commits | Change it on GitHub: `feat: ...`, `fix: ...`. The check runs again |

## Running the factory

| Symptom | Usual cause | What to do |
|---|---|---|
| The issue is labeled and nothing happens | The automation does not see the repository, the credential expired or it had already recorded that issue | Look in that order: list of repositories, credential, record of issues |
| The run stops halfway | Output limit, provider's rate limit or content filter | Read the log of the last call to the model **before** changing anything |
| The agent says it finished, but there is no PR | The run ended without checking the result | The automation must check GitHub, not the agent's message. See [design the automation](../factory/automation-design.md) |
| An issue is built twice | The record of issues was lost, or it was read while its PR was being merged | Check for an existing PR before starting |
| The cost goes up with the same number of PRs | Automatic review, many corrections or connectors nobody uses | Measure by part: coding, triage and review |
