**English** | [Español](../docs/es/guides/existing-repository.md)

# Adopt it in an existing repository

You do not have to stop the product or write the documentation of everything it already does. You put up the barriers first, and then apply the method **only to what changes**.

## 1. Look before touching

Download AT-ASF with `git clone https://github.com/athanortech/agentic-software-factory.git` and run the check from that folder. `<repo>` is your repository, as `owner/name`. The check is read-only:

```bash
bash scripts/check-repo.sh --repo <repo>
```

Then ask your AI Architect for a one-page picture. It does not need to change anything:

```
Read this repository without modifying it. Tell me in one page: what the product does,
how it is tested today, what is not tested, how it is deployed, which paths would do the most
damage if they broke (money, personal data, access, migrations), and whether merging into main
deploys automatically. Cite the files. Mark what you could not confirm.
```

**Ready when:** you know your critical paths, and whether a merge deploys to production.

## 2. Put up the barriers, one at a time

| Order | What | Care |
|---|---|---|
| 1 | `CODEOWNERS`, with you as the owner of everything and the critical paths by name | Agree on it with the team: from now on, their PRs need your review |
| 2 | The **Tests** and **Secrets** controls, required in `main` | If the history contains a real secret, **rotate it first**. Deleting it from the file is not enough |
| 3 | The other controls, first **only reporting** | An old project can show hundreds of findings on the first day |
| 4 | Fix or record the findings, and then require the controls | Each exception has a reason and an expiry date |
| 5 | The agent's account, with Write permission | Before this step, no agent works in the repository |

The details are in [Install the Quality Gate](quality-gate-setup.md). In step 2, leave only `Tests (pytest)` and `Secrets (gitleaks)` in the `contexts` list of `branch-protection.json`; add the others in step 4.

> If the tests are already failing, fix that first. With a CI that is always red, nobody looks at it.

## 3. Protect what works today

Before an agent changes old code, write tests that record **what it does now**, even if it is not ideal. They are called characterization tests:

```
For <module>, write tests that record its current behavior, including the odd cases.
Do not change the code. If something looks like a bug, do not fix it: list it separately.
Tell me which parts are still not covered.
```

Do it only for the module you are about to change. Doing it for the whole product at once is slow and hard to review.

**Ready when:** breaking that module on purpose makes at least one test fail.

## 4. Start the design from today

- Create `docs/DECISIONS.md` with the decisions that **are still valid**, even if nobody wrote them down at the time. Do not reconstruct the history.
- Create `AGENTS.md` from the [template](../templates/07-agents-md-template.md), with the real commands and the critical rules.
- Specify only what you are going to change. The specification grows with each package.

## 5. Do a pilot

Choose a **small, real and not urgent** fix, outside the critical paths. Take it through the whole [lead workflow](../factory/lead-workflow.md).

At the end, answer three questions: did the test find a real problem? How many times did the PR come back? What did you have to explain that should be in `AGENTS.md`?

**Ready when:** the pilot is merged and you adjusted what was missing.

## 6. Extend it

Go on with normal packages. Leave the critical ones for when the team trusts the gate, not just the agent. After about ten PRs, look at the [metrics](../factory/metrics.md) and decide whether the next level is worth it.

## Common situations

| Situation | What to do |
|---|---|
| Merging into `main` deploys to production | Separate the two first: deploy to staging, and to production with a person's approval |
| There are no tests at all | Start with one end-to-end test of the main journey |
| The repository uses rulesets instead of branch protection | They work too, but `check-repo.sh` does not read them: check the same points by hand |
| Several repositories make up the product | Install the gate in each one. The shared contracts are decided in an ADR |
| The team already has its own process | Keep it. Add what is missing: tests before code, protected tests and evidence |
| Someone needs an urgent fix | The same path, with a smaller package. If you must skip a barrier, record who, why and when it will be put back |
