**English** | [Español](../../docs/es/examples/sample-work-package/README.md)

# Sample work package: personal data masking filter

A small, self-contained example of how one work package moves through the Quality Gate.

| File | What it shows |
|---|---|
| [`WP-01-spec.md`](WP-01-spec.md) | The work package: scope, out of scope, rules by ID and acceptance criteria |
| [`tests/acceptance/test_wp_01.py`](tests/acceptance/test_wp_01.py) | The protected acceptance test, written before the code by the AI Architect / Reviewer |
| [`CODEOWNERS`](CODEOWNERS) | How the acceptance tests, CI and scripts are protected |
| [`issue.md`](issue.md) | The issue the Coding Agent receives, with the test included verbatim |

## How the pieces fit

1. The AI Architect / Reviewer writes `WP-01-spec.md` from the approved plan and writes the acceptance test.
2. The reviewer runs the test against the current code and confirms it **fails** (the feature does not exist yet).
3. The reviewer opens the issue in `issue.md`. The Coding Agent implements the filter, creates the test file exactly as given, and opens a PR.
4. CI runs the acceptance test against the real module. A stub, a mock of the code under test or an injected result fails it.
5. The reviewer applies the [review checklist](../../factory/review-checklist.md) and breaks the function on purpose in a copy, to confirm that the test fails. If the PR changed `tests/acceptance/`, `CODEOWNERS` requires the Human Lead's review anyway.
6. The Human Lead approves and merges.

## Try it

The acceptance test expects a module `masking` with a function `mask_personal_data(text) -> str`. In an empty project it fails, as it should. A minimal implementation that passes looks like this (do not put it in the issue; the agent has to write it):

```python
import re

_EMAIL = re.compile(r"[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}")
_PHONE = re.compile(r"(?<!\d)\+?\d(?:[\s-]?\d){8,14}(?!\d)")  # 9 to 15 digits

def mask_personal_data(text: str) -> str:
    text = _EMAIL.sub("[EMAIL]", text)
    return _PHONE.sub("[PHONE]", text)
```

And a stub that a weak pipeline would accept, but this test rejects:

```python
def mask_personal_data(text: str) -> str:
    return text  # TODO
```
