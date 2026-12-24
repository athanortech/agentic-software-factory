**English** | [Español](../docs/es/factory/review-checklist.md)

# Reviewer checklist

> Goal: decide "changes requested" or "ready to approve" while reading as little as possible. Follow it in order and stop at the first "no".

**0. Which level is it?** See [review levels](../standards/01-repository-and-branches.md#review-levels). For a routine change, questions 1 to 4 are enough. For a critical one, question 6 includes reading the whole critical diff, trying a deliberate error and trying one hidden case ([testing rule 15](../standards/03-testing.md)).

| # | Question | How to check | If "no" |
|---|---|---|---|
| 1 | Is CI green, including the end-to-end tests? | `gh pr checks`; a skipped or cancelled job is not green. Exception: in a "tests only" PR, the new tests must fail, and only them | Return without reading more |
| 2 | Is the acceptance test the one from the assignment, unchanged? | Compare it with the issue; no other file in `tests/acceptance/` changed (unless the issue is about changing that test), and no test configuration file (`conftest.py`, `pytest.ini`...) was added or changed unless the issue asks for it | Reject |
| 3 | Did it touch only what was allowed? | File list against "Files you may touch" | Ask it to remove the rest |
| 4 | Are there no skipped or disabled tests? | Search the diff for new `skip`, `xfail`, `pytest.mark`, `.skip(`, `xit(` | Return |
| 5 | Are there no stubs or TODOs in the requested work? | Search the diff for new `pass`, `TODO`, `NotImplemented`, `...` | Return |
| 6 | Are the critical parts right? | Read only the diff of files that touch **fixed** rules (the ones the project's `AGENTS.md` marks as critical) | Return citing the rule |
| 7 | Is each new acceptance test stable, and does it catch a failure? | Run it twice on the same code; then break the function on purpose in a copy that is not pushed; the test must fail | Return: fix the test first |
| 8 | Is the PR report free of open questions and decisions? | PR body | Take them to the Human Lead before approving |

If everything is "yes", the reviewer recommends that the Human Lead approve the PR. The short version of [`../checklists/definition-of-done.md`](../checklists/definition-of-done.md) also applies.
