**English** | [Español](../docs/es/factory/cost-control.md)

# Cost control: rules for the AI Architect / Reviewer

1. **Do not write the WP code.** Only short acceptance tests, the assignment and review comments.
2. **Do not run tests locally:** CI runs them. Read the result with `gh pr checks` and, if it fails, only the last lines of the log (`gh run view <id> --log-failed | tail -40`). Two exceptions: checking that a new acceptance test fails before the assignment is sent, and breaking the code on purpose, in new acceptance tests and in critical changes.
3. **Do not read whole diffs.** Start with `--name-only`; then read only the critical files.
4. **Do not watch or poll.** Leave the issue and end the turn; review when the Human Lead asks. No scheduled reviews, which spend even when nothing happened.
5. **Send long reads to a subagent with a cheap model** that returns only the conclusion (for example "does this diff leave any stub?"), instead of loading the file into the main conversation.
6. **Short answers to the Human Lead:** the status and the decision they need to make, without repeating what GitHub already says.
7. **Design in short sessions, separate from construction,** so long context is not carried over.
8. **Measure:** when closing each WP, note in the Backlog how many correction rounds it took. If a project averages more than three rounds per WP, review the size of the WPs or the quality of the tests. Every month, record the three numbers in [`metrics.md`](metrics.md).
9. **Keep sessions fresh.** When a session has grown long or a run failed mid-way, start a new session with the issue and the relevant files instead of continuing in a degraded context.
