**English** | [Español](../docs/es/factory/README.md)

# The Agentic Software Factory

> An optional way to run stage 7 (Build) of the method. **It does not change the core method:** stages 1 to 6, the templates, the standards and the checklists stay the same. It only changes **who writes the code**.

## Why it exists

Writing code takes a large share of the credits of a strong AI model. In the factory, a Coding Agent running on a cheaper or separate model writes the code, while the AI Architect / Reviewer prepares the work, writes the acceptance tests and reviews the pull requests with little effort. The Human Lead keeps the decisions and every merge.

## One factory for all projects

The factory is **one setup**: the same runners, the same agent account and the same models serve every repository. **A new project does not create another factory: it connects to this one** ([`connecting-a-repo.md`](connecting-a-repo.md)).

| Belongs to the factory (same for all) | Belongs to each project (lives in its repo) |
|---|---|
| Runners and schedules, models, agent account, labels, failure notice | `AGENTS.md`: what the project is, commands, style, data that must not be written |
| Lead workflow, issue template and review checklist | CI, `CODEOWNERS` and `tests/acceptance/` |
| Factory configuration | Plan (stage 6) and assignments |

Rule: nothing in the factory carries a project name. An improvement made for one project is saved in the factory and serves all of them.

## When to use it

- The project repository is connected to the factory ([`connecting-a-repo.md`](connecting-a-repo.md)).
- Stage 6 is approved: there are work packages (WP) with acceptance criteria.
- The **Quality Gate** exists (see below). Until it exists, the factory only receives the pilot and the work package that installs the gate.

## Roles

| Role | Does | Does not |
|---|---|---|
| **Human Lead** | Decides; approves every merge on GitHub; operates the factory infrastructure if needed | Write code |
| **AI Architect / Reviewer** | Turns each WP into an assignment for the Coding Agent; writes or reviews the acceptance tests first; opens the issue; reviews the PR with low effort; recommends approval or asks for changes | Write the WP code; approve or merge a PR; make decisions that are not in `DECISIONS.md` |
| **Coding Agent** | Picks up the issue, writes the code and its unit tests, opens the PR with the agent account and fixes what review asks | Change protected acceptance tests; touch anything out of scope; decide |

The AI Architect / Reviewer and the Coding Agent do not talk to each other directly: **they meet on GitHub.** One leaves issues and comments; the other leaves branches and PRs. The reviewer does not need access to the agent's machine or interface.

## The Quality Gate (required)

What the Coding Agent's report says does not count as evidence. What counts:

1. **CI that really tests:** end-to-end tests, with a real database when there is one, run on every PR and block the merge if they fail.
2. **Protected acceptance tests:** they live under a `CODEOWNERS` path (for example `/tests/acceptance/`). If the Coding Agent changes an existing one, the reviewer rejects the PR, unless the issue was opened to change that test. The test configuration (`conftest.py`, `pytest.ini`...) is protected the same way, because it can cancel the tests without touching them.
3. **Protection of `main`:** no auto-merge; every merge is approved by the Human Lead, who owns the whole repository in `CODEOWNERS`.

> Why the gate exists: on one of our projects, the factory delivered empty steps and tests that injected the expected result by hand, with CI green. See [`lessons-learned.md`](lessons-learned.md).

## Requirements learned from running the factory

- **A model without an aggressive content filter.** Repositories about security or governance (keys, signatures, synthetic personal data) can trigger some providers' filters: the agent reasons correctly and the provider cuts the response as "sensitive content". Pick models for coding and for review that can handle the project's domain, and confirm it with the pilot issue.
- **Set each model's output limit explicitly.** If the field is left empty, the agent runtime may fall back to a default (for example 16,384 tokens), and a model that reasons at length may run out before answering.
- **A failure must be visible on GitHub.** The runner comments the reason on the issue and adds a failure label; without that, the reviewer cannot tell a failure from work in progress.
- **Keep state when recreating a runner.** If a runner keeps a record of issues it already picked up, back it up before recreating it and restore it afterwards.
- **The agent's report is not enough.** More than once, an agent reported as passing tests that did not cover the bug. The reviewer checks the critical parts in the code and asks that every new test fail on the previous code.
- **Review can cost more than code.** Triage and automatic review also call a model, often with more context. Choose those models as carefully as the coding one and measure each part ([`metrics.md`](metrics.md)).
- **Load only the tools a run needs.** Each connected tool server adds its definitions to the context of every call.
- **Track credential expiry.** If the agent account's credential expires, the factory stops for every project. Renew it ahead of time.
- **No runner uses the Human Lead's personal credential.** With it, an agent could approve and merge in the human's name.

## Files in this folder

| File | Contents |
|---|---|
| [`lead-workflow.md`](lead-workflow.md) | The life cycle of one work package, step by step, with commands |
| [`issue-template.md`](issue-template.md) | The issue text the Coding Agent receives |
| [`review-checklist.md`](review-checklist.md) | The short checklist to review a PR without reading all of it |
| [`cost-control.md`](cost-control.md) | Rules to keep the reviewer's spend low |
| [`automation-design.md`](automation-design.md) | How the automation should behave, and ten cases to prove it |
| [`metrics.md`](metrics.md) | Three monthly numbers: accepted the first time, cut runs and cost per PR |
| [`connecting-a-repo.md`](connecting-a-repo.md) | How to connect a repository, step by step |
| [`lessons-learned.md`](lessons-learned.md) | Lessons from real agent runs, anonymized |

A concrete setup with Claude Code, OpenHands and GitHub is described in [`../implementations/claude-openhands-github/`](../implementations/claude-openhands-github/).
