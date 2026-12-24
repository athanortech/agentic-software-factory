**English** | [Español](../../docs/es/implementations/claude-openhands-github/README.md)

# Reference profile: Claude Code as reviewer, OpenHands as Coding Agent, GitHub as coordination layer

> One concrete way to run the generic factory described in [`../../factory/`](../../factory/). Other agents and platforms can fill the same roles.

## The core idea in this profile

This profile applies the factory's core idea: **one model designs, organizes and reviews, and on the other side one or more economical models write the code and run the tests.**

- **Claude thinks.** As the AI Architect / Reviewer, Claude Code designs, writes the specifications, splits the work into scoped packages, writes or reviews the acceptance tests, and reviews each pull request.
- **OpenHands executes.** One or more economical models, running through [OpenHands](https://github.com/OpenHands/OpenHands), pick up the work packages from GitHub issues, write the code, run the tests and open pull requests. You can start with a single model; a common split is one model for the code and another for the automatic review.
- **Credits go where judgment matters.** Writing code takes a large share of a frontier model's credits. Moving it to economical models keeps Claude's credits for design, specification and review, where its judgment matters most, and lets the lead run several projects in parallel.
- **Control stays high.** The Quality Gate (protected acceptance tests, real end-to-end CI and human merge approval) makes it much harder for work that does not meet the specification to reach `main`, whichever model wrote it.

## What you need to build

This repository documents the profile; **it does not ship the automation that connects GitHub with OpenHands.** Installing OpenHands alone does not give you the flow below. You need something that runs on a schedule or on GitHub events and does this:

| It must | Why |
|---|---|
| Pick up issues with the `openhands` label, once each, and start one agent run per issue | The label is the entry gate; without a record of what was picked up, work is repeated |
| Act only on issues labeled by, and comments written by, accounts with write access; ignore everyone else | Anyone can write on a public repository and try to give the agent orders ([security rule 14](../../standards/04-security.md)) |
| Give each run only test credentials, never production secrets | A manipulated run cannot leak what it does not have |
| Wait while an issue named in `Depends on: #<n>` is still open | Keeps the order of the plan |
| Push to one branch per issue and open a draft PR with the bot account | The human approves and merges, never the agent |
| Watch for the failed `software-factory/review` status and send the reviewer's comments to the agent, on the same branch | This is how a PR is returned |
| Comment the reason and add `openhands-failed` when a run ends without a PR | A failure must be visible on GitHub |
| Limit how many runs are active at the same time | Protects the budget and the provider's rate limits |
| Optional: run an automatic review on PRs labeled `openhands-review` | A first pass before the AI Architect / Reviewer |

OpenHands has its own GitHub integrations, which may cover part of this list. Check its current documentation before writing your own. If you do not want to build the automation yet, start with the method and the Quality Gate, and launch the agent by hand for each issue.

How it should behave, step by step, and how to prove it before trusting it: [`automation-design.md`](../../factory/automation-design.md).

## Role mapping

| Generic role | In this profile |
|---|---|
| Human Lead | The repository owner, who approves every merge on GitHub |
| AI Architect / Reviewer | Claude Code |
| Coding Agent | OpenHands, running on models served through a model gateway |
| Coordination layer | GitHub issues, labels, branches, pull requests and commit statuses |
| Agent identity | A dedicated GitHub bot account with Write permission, never the owner's personal account. It is not in `CODEOWNERS` |
| Reviewer identity | Preferably its own account, also outside `CODEOWNERS`. It needs Write permission to set commit statuses. If Claude Code uses the Human Lead's session instead, only an instruction stops it from approving or merging, so block `gh pr merge` and `gh pr review --approve` in its permissions |

Claude Code and OpenHands do not talk directly. Claude Code leaves issues and review comments; OpenHands leaves branches and PRs.

## Labels

| Label | Meaning |
|---|---|
| `openhands` | Assignment ready for the factory. This is the only trigger |
| `openhands-review` | Requests an automatic review of the PR |
| `openhands-failed` | The factory finished without opening a PR; the reason is in an issue comment |

## Flow

1. **Stage 6 approved.** Claude Code splits each work package into assignments of at most around 400 lines of diff.
2. **Acceptance tests first.** Claude Code writes short acceptance tests into the issue, or asks OpenHands for a "tests only" PR. That PR is reviewed and approved, not merged, and its tests are copied into the code issue (see [`lead-workflow.md`](../../factory/lead-workflow.md), step 1).
3. **Issue.** Claude Code opens the issue with the [`issue-template.md`](../../factory/issue-template.md) body and the `openhands` label:

   ```bash
   gh issue create -R <repo> --label openhands \
     --title "WP-<n>: <name>" --body-file ./issue_wp_<n>.md
   ```

4. **OpenHands picks it up** on its next scheduled run and opens a draft PR from a branch such as `openhands/issue-<n>`. Do not set a branch name in the issue.
5. **Review.** When the Human Lead asks, Claude Code reviews with the [`review-checklist.md`](../../factory/review-checklist.md): CI first, then file list, then only critical files.
6. **Return.** Claude Code comments the concrete list of fixes and sets a failing commit status so the factory retries on the same branch:

   ```bash
   gh api repos/<repo>/statuses/<sha> -f state=failure \
     -f context=software-factory/review -f description="Changes requested in the PR"
   ```

   The original issue stays open.
7. **Recommend.** If the checklist passes, Claude Code tells the Human Lead the PR is ready, and the Human Lead approves and merges.

## Quality Gate setup

- `.github/CODEOWNERS` with the Human Lead as owner of the whole repository (`*`), with the critical paths listed by name: `/.github/`, `/tests/acceptance/`, `/scripts/` and the test configuration files.
- CI workflow that runs unit, integration and end-to-end tests with real services on every PR.
- Branch protection on `main`: require PRs, require the CI checks, require code owner reviews and at least one approval, dismiss approvals when new commits are pushed, no auto-merge.
- Check it with:

  ```bash
  bash scripts/check-repo.sh --repo <repo> --bot-user <bot-user> \
    --labels openhands,openhands-review,openhands-failed
  ```

## Setup notes specific to this profile

- **Output limits.** Set the maximum output tokens for each model in the OpenHands or gateway configuration. If left empty, a default applies and long-reasoning models can be cut off before answering.
- **Content filters.** Some providers cut responses on security-related code. Test the chosen model with the pilot issue.
- **Failures.** Configure the automation so a failed run comments on the issue and adds `openhands-failed`. To relaunch, remove and re-add `openhands`.
- **Credentials.** Track the bot account's credential expiry; when it expires, the factory stops for every connected repository.
- **Runner state.** If the automation keeps a list of issues it already handled, back it up before recreating the automation.

Factory configuration (runners, models, schedules) belongs in the factory's own private configuration, kept in one place so there is a single source of truth.
