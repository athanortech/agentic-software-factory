**English** | [Español](../docs/es/factory/lessons-learned.md)

# Lessons learned

> Lessons from real projects and from real runs of coding agents in our factory, anonymized. Each one became a rule, a barrier or a checklist question somewhere in this repository.

| # | What happened | Lesson | Where it lives now |
|---|---|---|---|
| 1 | An agent delivered a PR with CI green. The pipeline steps it implemented were stubs, and its tests injected the expected result instead of exercising the system. | A green CI only proves what CI actually runs. Acceptance tests must be written or approved before the code by someone other than the builder, measure the real end-to-end result, and be protected so the builder cannot change them. | Quality Gate in [`README.md`](README.md); [`../standards/03-testing.md`](../standards/03-testing.md) rules 7 to 9 |
| 2 | The agent's report twice marked as passing tests that did not cover the bug being fixed. | Check that every new test fails on the code before the change. Review the critical parts of the code directly. | [`review-checklist.md`](review-checklist.md), questions 6 and 7 |
| 3 | Long assignments produced more drift: the agent solved a nearby problem, touched files outside the scope or left partial work. | One assignment is one or two days of work, at most around 400 lines of diff. Split anything larger. | [`lead-workflow.md`](lead-workflow.md) step 1 |
| 4 | A model that reasoned at length hit the default output limit of the agent runtime and ended without an answer. | Set each model's output limit explicitly instead of relying on the runtime default. When a run is cut this way, retry in a fresh session rather than continuing a broken one. | [`README.md`](README.md), requirements |
| 5 | Some model providers cut responses on security and governance repositories (keys, signatures, synthetic personal data) as "sensitive content", even though the agent was reasoning correctly. | Choose coding and review models that can handle the project's domain, and confirm it with a small pilot issue before sending real work packages. | [`README.md`](README.md), requirements |
| 6 | A change was made to fix a failure before looking at the logs, and it did not address the real cause. | Read the logs first: the agent runtime log, then the model gateway log. Diagnose, then change. | [`lead-workflow.md`](lead-workflow.md) step 4 |
| 7 | A run failed and nothing on GitHub said so, so the reviewer could not tell a failure from work still in progress. | Every failure must leave a comment with the reason on the issue and a failure label. | [`README.md`](README.md), requirements |
| 8 | Recreating a runner lost its record of issues it had already picked up, and it started picking up old issues again. | Back up runner state before recreating a runner and restore it afterwards. | [`connecting-a-repo.md`](connecting-a-repo.md) step 5 |
| 9 | Agent instruction files (`AGENTS.md`, `CLAUDE.md`) were read as context, and agents still broke rules written there. | Instructions guide; tests, CI, CODEOWNERS and branch protection enforce. Move every repeated correction into a barrier. | [`../templates/07-agents-md-template.md`](../templates/07-agents-md-template.md) |
| 10 | Reviewing every PR in full, and checking on the factory while it worked, spent reviewer budget without improving quality. | Review in a fixed order, stop at the first failure, read file lists before diffs, and never poll. | [`cost-control.md`](cost-control.md) |
| 11 | Writing the code was a small part of the factory's cost. Most of it was triage and automatic review, which ran on a much more expensive model. | Measure cost by part, not only by PR. An expensive model in review must earn its place by finding what others miss. | [`metrics.md`](metrics.md); [`README.md`](README.md), requirements |
| 12 | Every run loaded tool connectors it never used. Removing them cut the starting context by about 70 %. | Give each agent profile only the tools it needs. | [`README.md`](README.md), requirements |
| 13 | Before writing any code, a simulated end-to-end case with a fictional customer found more than 30 gaps in a design that looked complete. | Simulate a real case before specifying. It is much cheaper than redoing code. | Stage 3 in [`../method/stages.md`](../method/stages.md) |
| 14 | A PR passed all its tests because they simulated an external server, and the simulation accepted a format that the real server rejected. | Simulating is fine, but check at least once against the real service before accepting. | [`../standards/03-testing.md`](../standards/03-testing.md) rule 16 |

## How to record a new lesson

When something goes wrong, or at the end of an important stage, add a row: what happened, the lesson, and what changed in the method. If the lesson changes a rule, update the corresponding file in the same step.
