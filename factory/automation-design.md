**English** | [Español](../docs/es/factory/automation-design.md)

# Design the automation

> For level 4 of the [adoption path](../guides/README.md#the-four-levels-of-adoption). This repository does not ship the automation. This document says how it should behave and how to prove it, whichever tool you build it with.

Do not start here. First complete several packages launching the agent by hand. If the assignment, the test or the review do not work by hand, automating them only makes the mistakes faster.

## The parts

| Part | What it does | What it must not do |
|---|---|---|
| **Coding runner** | Turns a labeled issue into a draft PR | Merge, or decide what was not specified |
| **Correction runner** | Takes the reviewer's comments to the same branch | Open another PR |
| **Review runner** (optional) | Leaves a first review on the PR | Approve |
| **State record** | Remembers what was picked up, in which attempt and with what result | Live only in memory |
| **Model gateway** (recommended) | One access point to the models, with limits and cost per run | Keep keys in the repositories |

## The life of an issue

```mermaid
stateDiagram-v2
    [*] --> Ready: label added by an authorized account
    Ready --> Waiting: depends on an open issue
    Waiting --> Ready: dependency closed
    Ready --> Running: recorded, then started
    Running --> InReview: PR confirmed on GitHub
    Running --> Retrying: temporary failure
    Retrying --> Running: new session
    Running --> Failed: no PR
    Retrying --> Failed: limit reached
    InReview --> Correcting: changes requested
    Correcting --> InReview: new commit
    InReview --> [*]: merged by the Human Lead
    Failed --> [*]: comment and label on the issue
```

## One cycle, step by step

1. **Read** the open issues that have the trigger label.
2. **Check who added the label.** If the account has no write permission, ignore the issue.
3. **Discard** the ones already recorded, those with an open or merged PR and those waiting for another issue. Read the issue again just before starting: it may have been closed a second ago.
4. **Record first, start later.** If the process dies in between, the issue shows as started and is not built twice.
5. **Start the agent** in a clean environment, with the agent's account, only the tools it needs, test credentials, a time limit and an output limit.
6. **Check the result on GitHub.** Is there a PR, on the expected branch, with commits? The agent's message does not count.
7. **Record and report.** With a PR, link it. Without a PR, comment the reason and add the failure label.

## Rules that avoid the expensive mistakes

1. **Classify the failure before retrying.** A rate limit is worth waiting for. A content filter or a bad assignment will fail again.
2. **Retry in a new session**, a small and fixed number of times. We recommend one retry.
3. **Limit the simultaneous runs**, per repository and in total.
4. **Set a maximum spend per day** in the gateway, not only an alert.
5. **Treat text from outside as data.** Comments from accounts without write permission do not reach the agent. See [rule 14](../standards/04-security.md).
6. **One failure, one notice.** Repeating it every five minutes teaches people to ignore it.
7. **Back up the record** before updating the automation, and restore it afterwards.
8. **The automation is also a product.** It has its own repository, tests, CI and protected `main`. It does not modify itself without a person's approval.

## Prove it before trusting it

Use a test repository and a trivial issue. Provoke each situation:

| Provoke | What must happen |
|---|---|
| Add the label to one issue | One run, one draft PR, opened by the agent's account |
| Run two cycles in a row | It does not start a second run |
| Restart the process during a run | The issue is not lost or duplicated |
| Label an issue that depends on another open one | It waits |
| Cut off the model halfway | One retry in a new session; then a comment and the failure label |
| Make the agent finish without a PR | It is reported as a failure, not as a success |
| Comment from an account without permission | It is ignored |
| Mark the review as failed | It corrects on the same branch |
| Merge the PR while the runner is reading issues | The issue is not picked up again |
| Try to merge with the agent's account | GitHub refuses |

**Ready when:** the ten cases behave as expected, and you have written down how to stop everything with one action.

## What to look at every week

- Failed runs, and whether each one had a notice.
- Cost by part: coding, triage and review.
- Expiry dates of the credentials.
- Issues that have been "running" for longer than the time limit.

The monthly numbers are in [`metrics.md`](metrics.md). The setup we use as a reference is in [Claude with OpenHands and GitHub](../implementations/claude-openhands-github/README.md).
