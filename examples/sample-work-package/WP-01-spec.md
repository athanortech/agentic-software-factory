# WP-01: Mask personal data before sending text to external services

- **Depends on:** none (the Quality Gate is already installed)
- **Specification it implements:** `06_Rules.md`: R-010, R-011, R-012
- **Stories it covers:** US-007

## Scope
Add a function that replaces email addresses and phone numbers in a text with placeholders, so the text can be sent to an external model or service without exposing personal data.

## Out of scope
- Detecting names, postal addresses or national ID numbers (future work packages).
- Telling a phone number apart from another number with 9 to 15 digits.
- Calling any external service.
- Logging, storage or configuration.

## Rules
| ID | Rule |
|---|---|
| R-010 | Every email address in the text is replaced by `[EMAIL]`. |
| R-011 | Every phone number in the text is replaced by `[PHONE]`. A phone number has 9 to 15 digits, may start with `+`, and may contain spaces or hyphens. |
| R-012 | Text that contains neither emails nor phone numbers is returned unchanged. |

## Acceptance criteria
| ID | Criterion | How it is tested |
|---|---|---|
| AC-010 | Given a text with an email address, when it is masked, then the address is replaced by `[EMAIL]` and the rest of the text is unchanged | `tests/acceptance/test_wp_01.py::test_R010_*` |
| AC-011 | Given a text with phone numbers in different formats, when it is masked, then each number is replaced by `[PHONE]` | `tests/acceptance/test_wp_01.py::test_R011_*` |
| AC-012 | Given a text without personal data, when it is masked, then it is returned unchanged | `tests/acceptance/test_wp_01.py::test_R012_*` |

## Acceptance tests
`tests/acceptance/test_wp_01.py`, written by the AI Architect / Reviewer and included verbatim in the issue.

## Deliverables
- `masking.py` with `mask_personal_data(text)`.
- Unit tests written by the Coding Agent, in addition to the acceptance test.
- CHANGELOG updated.
- PR report: what was done, what is pending, questions.
