**English** | [Español](../docs/es/factory/metrics.md)

# Factory metrics

Three numbers, one row per month and project. If a model changes mid-month, open another row.

| Number | How it is calculated | Where it comes from |
|---|---|---|
| **Accepted the first time** | PRs merged without asking for changes ÷ finished PRs (merged or closed) | GitHub |
| **Cut runs per assignment** | Agent runs that stopped without a PR ÷ assignments. Deliberate test failures do not count | Agent runtime or model gateway; failure label on GitHub |
| **Cost per PR** | (Coding + triage + automatic review) ÷ finished PRs | Model gateway, per run |

## Table to copy

| Month | Project | Coding / review models | PRs | Accepted the first time | Cut runs per assignment | Cost per PR |
|---|---|---|---|---|---|---|
| <YYYY-MM> | <...> | <...> | <n> | <n of n> | <n> | <...> |

## How to read them
- **Below 10 PRs, draw no conclusions**: write the row down and wait.
- Look for the cause if "accepted the first time" drops below 70 %, if there is more than one cut run every five assignments, or if cost per PR rises 50 % over the previous month.
- Change **one thing at a time** and compare with the previous row.
- These limits are a starting point. Adjust them after three months of data.
- Cost per PR covers the factory only. Track what the AI Architect / Reviewer spends separately.

The Human Lead asks for the row at the end of the month. No scheduled reviews.
