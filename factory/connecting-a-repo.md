**English** | [Español](../docs/es/factory/connecting-a-repo.md)

# Connecting a repository to the factory

> Works for any repository and language. No new factory is created. `<repo>` = `owner/name`.

| # | Step | Who |
|---|---|---|
| 1 | Run `bash scripts/check-repo.sh --repo <repo> --bot-user <bot-user>` and see what is missing | AI Architect / Reviewer |
| 2 | Invite the agent account to the repo with Write permission (not admin) and accept the invitation | Human Lead |
| 3 | Create the labels (command below) | AI Architect / Reviewer |
| 4 | Have an `AGENTS.md`: what the project is, test commands, critical parts and data that must not be written | Reviewer drafts; Human Lead approves |
| 5 | Add the repo to the factory's list of served repositories, without creating new runners, profiles or secrets, and without removing repos already served | Factory operator |
| 6 | Launch a **pilot issue**: a small, real fix, with a test. If the repo has no CI yet, do step 7 first | AI Architect / Reviewer |
| 7 | Install the Quality Gate as the first work package (below) | Coding Agent; reviewer reads the whole diff |
| 8 | Record the project in the factory's list of connected projects | AI Architect / Reviewer |

## Step 3: labels

Label names are an example; use the names your factory listens to. `agent-ready` starts the work and `agent-failed` reports a failure. `agent-review` is only used if you have an automatic review; without one, create it anyway or pass your own list to `check-repo.sh` with `--labels`.

```bash
gh label create agent-ready -R <repo> --color 0E8A16 --description "Assignment ready for the factory"
gh label create agent-review -R <repo> --color 1D76DB --description "Requests automatic PR review"
gh label create agent-failed -R <repo> --color B60205 --description "The factory finished without a PR"
```

## Step 5: request to the factory operator
```
Add repository <repo> to the factory. Do not create new runners, profiles or secrets.
1. Check that the agent account can read it and push branches.
2. Add it to the list of repositories of the active runners, without removing the ones already there
   and without losing the record of issues already picked up.
3. Confirm the final list of repositories for each runner.
Do not pick up any issue without the agent-ready label.
```

## Step 7: minimum Quality Gate
Adapt it to the project's language; the requirements do not change. The files to copy and the commands are in [Install the Quality Gate](../guides/quality-gate-setup.md).

1. **Protection:** `CODEOWNERS` makes the Human Lead the owner of the whole repository (`*`) and lists the critical paths by name: `.github/`, `/tests/acceptance/`, the test configuration (`conftest.py`, `pytest.ini`...) and the verification scripts. `main` requires green CI, owner review and at least one approval, which is dismissed when new commits arrive (see [minimum configuration](../standards/01-repository-and-branches.md#minimum-configuration-on-github)).
2. **Real CI:** tests run with the services the product uses (database included). A skipped test does not count as green.
3. **End to end:** CI starts the product and tests its main journey. What does not work yet goes in a visible list that only changes with the Human Lead's approval.
4. **Deployment:** only from `main`. If there is a self-hosted runner, enforce the block on the server too, because the agent can edit the workflows on its branch.
5. **Automated controls:** the ones in [`../standards/07-automated-controls.md`](../standards/07-automated-controls.md), required in `main`.

A worked example of a spec, its protected test and its issue is in [`../examples/sample-work-package/`](../examples/sample-work-package/).

## Done when
- `scripts/check-repo.sh` reports no missing items, and every notice is resolved or explained. The script does not read rulesets: if the repository uses them, check the same points by hand.
- The pilot arrived as a PR with CI green.
