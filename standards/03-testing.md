**English** | [Español](../docs/es/standards/03-testing.md)

# Testing

## Types of tests (test pyramid)
| Type | What it tests | How many |
|---|---|---|
| **Unit** | One function or rule in isolation (for example, a risk score calculation) | Many, fast |
| **Integration** | Two pieces working together (for example, the system and its database, or a call to another service) | Several |
| **End-to-end** | A complete flow as a user would run it | Few, the important ones |
| **Acceptance** | That the system meets the acceptance criteria of the specification | One per criterion; includes the official functional test |

## Rules
1. **Every business rule with an ID has at least one automated test** that verifies it. The test cites the ID (for example, `test_R004_confidentiality_floor`).
2. **Every fixed bug leaves a test** that would have caught it.
3. **Tests run on their own on every PR** (continuous integration, for example GitHub Actions). If they fail, nothing is merged.
4. **Test data is synthetic** and marked as such. Never real customer data.
5. **The functional test from the design (stage 3) is automated** and becomes the official acceptance test (stage 8).
6. Coverage is a signal, not a goal: what matters is that the rules are tested.

## Rules for agent-written tests
7. **Acceptance tests are written before the code**, by the AI Architect / Reviewer or by the Coding Agent in a separate "tests only" issue whose PR is reviewed and approved first, but not merged: the approved tests are copied into the code issue, because on their own they would leave CI red.
8. **An acceptance test measures the real result end to end.** It must fail on the code before the change and pass after it. A test that passes because the expected value was injected, or because the code under test was mocked, does not count.
9. **Existing acceptance tests are protected** by `CODEOWNERS`. If the specification changes, the test is changed in its own issue, after the decision and the specification are updated, and the Human Lead approves it. In any other PR, a modified acceptance test is rejected.
10. **Skipped tests do not count as green.** New `skip`, `xfail` or equivalent markers in a PR are treated as a failure unless the Human Lead approved them.
11. **The test configuration is protected like the tests.** Files such as `conftest.py`, `pytest.ini`, `jest.config.*` or the test section of `pyproject.toml` can skip or replace every test without touching one. They are in `CODEOWNERS`, and a PR that adds or changes one is critical.
12. **Every new acceptance test is proven to catch a failure.** Once the code exists, the reviewer breaks the function on purpose, in a copy that is not pushed, and confirms that the test fails. If it still passes, the test does not measure the rule and has to be fixed first.
13. **What did not run is not approved.** A control that was cancelled, skipped or cut off is a gap, not a pass. On GitHub, a job skipped by a condition (`if:`) reports success, so required jobs carry no conditions that can skip them, and the reviewer checks that they really ran.
14. **An unstable test is not a criterion.** Every new acceptance test runs twice on the same code. If the result changes, the test is fixed before it is used.
15. **Critical changes get one hidden case.** The reviewer tries a case of the same written rule that was not in the issue. If it fails, the agent may have coded only for the test it could see. The case never adds a new requirement, and afterwards it joins the acceptance tests.
16. **A simulated service is checked against the real one.** Tests may simulate an external service, but at least one check runs against the real service, or its test environment, before the change is accepted. If the simulation accepts what the real service rejects, every test passes and the product still fails.
