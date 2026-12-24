**English** | [Español](../docs/es/factory/lead-workflow.md)

# Lead workflow: the life cycle of a work package

> Everything goes through GitHub with the `gh` CLI. `<repo>` = `owner/name`.

## 0. Before the project's first work package
- Confirm the Quality Gate ([`README.md`](README.md)). In a new project, the first work package installs it. The Coding Agent can do that package, but the reviewer reads its whole diff, once.
- Run `bash scripts/check-repo.sh --repo <repo> --bot-user <bot-user>`: it reports what is missing. Fix missing pieces with [`connecting-a-repo.md`](connecting-a-repo.md).

## 1. Prepare the assignment (AI Architect / Reviewer)
1. Split large WPs: **one assignment is one or two days of work**, at most around 400 lines of diff. Agents drift more as the assignment gets longer.
2. Copy the WP from `06_Plan.md` to `docs/plan/WP-<n>.md` in the repo, complete according to the [work package template](../templates/06-work-package.md). It reaches `main` through a PR opened by the agent's account or the reviewer's own account, never the Human Lead's, who approves it. Merge it before opening the issue. The same applies to `AGENTS.md`, `DECISIONS.md` and the specification.
3. **Acceptance tests first**, in one of two ways:
   - **a) The reviewer writes them** when they are short, and they go **inside the issue**, so the Coding Agent creates them exactly as given in `tests/acceptance/test_wp_<n>.py`. The reviewer checks beforehand that they fail today. They are not pushed to `main` on their own: that would leave CI red for everyone.
   - **b) The Coding Agent writes them in a separate issue** ("tests only, no code"). The reviewer reads that whole PR (it is short) and the Human Lead approves it before the code is requested. **That PR is approved but not merged**: its tests fail until the code exists, so CI is red as expected. Copy the approved tests into the code issue, as in option a, and close the tests PR.
4. The test must measure the real end-to-end result, never an injected value. Example: "the external service receives a placeholder and the caller receives the real value", not "the function returns mask when it is passed mask".

## 2. Leave the assignment
```bash
gh issue create -R <repo> --label agent-ready \
  --title "WP-<n>: <name>" --body-file ./issue_wp_<n>.md
```
The body comes from [`issue-template.md`](issue-template.md). The factory picks it up on its next run and opens a draft PR. **The reviewer does not wait or watch:** the session ends there.

## 3. Review (when the Human Lead asks to review the factory's work)
```bash
gh pr list -R <repo> --author <bot-user> --state open
gh pr checks <n> -R <repo>                      # 1. Is CI green?
gh pr diff <n> -R <repo> --name-only            # 2. Which files did it touch?
gh pr view <n> -R <repo> --json body            # 3. The Coding Agent's report
# 4. Only the critical parts, one path at a time
gh api repos/<repo>/pulls/<n>/files --paginate \
  --jq '.[] | select(.filename | startswith("<critical path>")) | .filename, .patch'
```
GitHub leaves out the patch of very large files; open those on the web. Apply [`review-checklist.md`](review-checklist.md). If CI is red, the reviewer reads nothing else and returns the PR (step 4).

## 4. Return or recommend
- **Fix in the same PR:** the reviewer leaves a comment on the PR with the concrete list of what fails and marks the latest commit as rejected, so a factory that watches review status picks it up on its next run and pushes the fix to the same branch. The original issue must stay open.
  ```bash
  gh api repos/<repo>/statuses/<sha of the latest commit> -f state=failure \
    -f context=software-factory/review -f description="Changes requested in the PR"
  ```
  Otherwise, ask for the changes in the PR comment and re-add the trigger label the factory uses.
- **No PR and the failure label is set:** read the issue comment and check the logs before changing anything (the agent runtime logs, then the model gateway logs). Fix the cause, remove the failure label and add the trigger label again. If the same run keeps failing at the output limit or in a corrupted context, retry in a fresh session.
- **Before recommending the merge:** check whether merging into `main` deploys automatically. If it does, tell the Human Lead and check the deployment afterwards.
- **Recommend the merge:** the reviewer takes the PR out of draft with `gh pr ready <n> -R <repo>`, because GitHub does not merge drafts, and tells the Human Lead "PR <n>, <level>, ready to approve" and why (see [review levels](../standards/01-repository-and-branches.md#review-levels)). **The Human Lead approves and merges on GitHub.** The reviewer never merges.
- **Third failed attempt on the same WP:** the reviewer stops returning it and takes it to the Human Lead with two options: split the WP, or have the AI Architect / a developer write it.

## 5. Close
- If the work was on the factory itself, update the factory's log: status, findings, decisions and pending items.
- Update the project's `Backlog.md` (WP to Done, once it works in staging), note the number of review rounds, and record the questions the Coding Agent left; decisions go to `DECISIONS.md`.
- If a factory error repeats, add a barrier (a test, a CI rule or a line in `AGENTS.md`) and a lesson in [`lessons-learned.md`](lessons-learned.md).
