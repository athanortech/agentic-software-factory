# WP-01: Mask personal data before sending text to external services

> Body of the GitHub issue, labeled with the factory trigger label.

```
## Package
WP-01: Mask personal data before sending text to external services. Read AGENTS.md before you start.

## What to achieve
Add a function mask_personal_data(text) in masking.py that replaces email
addresses with [EMAIL] and phone numbers with [PHONE], leaving everything else
unchanged. Details are in docs/plan/WP-01.md.

## Rules it implements
- R-010: Every email address in the text is replaced by [EMAIL].
- R-011: Every phone number in the text is replaced by [PHONE]. A phone number
  has 9 to 15 digits, may start with +, and may contain spaces or hyphens.
- R-012: Text that contains neither emails nor phone numbers is returned unchanged.

## Acceptance test
Create tests/acceptance/test_wp_01.py with **exactly** this content.
It fails today; the assignment is finished when it passes without modifying it
and CI is green. If you think it is wrong, say so in the PR; do not change it.

"""Protected acceptance tests for WP-01 (rules R-010, R-011, R-012).

These tests call the real function and check its real output.
Do not modify this file. If you think a test is wrong, say so in the PR.
All data below is synthetic.
"""

from masking import mask_personal_data


def test_R010_email_is_replaced():
    text = "Contact jane.doe@example.com for details."
    assert mask_personal_data(text) == "Contact [EMAIL] for details."


def test_R010_several_emails_are_replaced():
    text = "Send it to a.b@example.org and c_d@example.net today."
    assert mask_personal_data(text) == "Send it to [EMAIL] and [EMAIL] today."


def test_R011_phone_numbers_in_different_formats_are_replaced():
    assert mask_personal_data("Call +56 9 1234 5678 now") == "Call [PHONE] now"
    assert mask_personal_data("Call 912345678 now") == "Call [PHONE] now"
    assert mask_personal_data("Call 555-123-4567 now") == "Call [PHONE] now"


def test_R011_email_and_phone_together():
    text = "Write to jane.doe@example.com or call +1 555 123 4567."
    assert mask_personal_data(text) == "Write to [EMAIL] or call [PHONE]."


def test_R012_text_without_personal_data_is_unchanged():
    text = "The meeting is on Tuesday at 10 in room 204."
    assert mask_personal_data(text) == text


def test_R012_empty_text_is_unchanged():
    assert mask_personal_data("") == ""


def test_R012_dates_and_long_numbers_are_unchanged():
    text = "Order 12345678901234567890 was shipped on 2026-12-23 as planned."
    assert mask_personal_data(text) == text

## Files you may touch
- masking.py (new)
- tests/unit/ (new unit tests)
- tests/acceptance/test_wp_01.py (create only, exactly as given above)
- README.md and CHANGELOG.md

## Out of scope (do not touch)
- Detection of names, addresses or national ID numbers
- Telling a phone number apart from another number with 9 to 15 digits
- Any external service client
- Existing acceptance tests, test configuration (conftest.py, pytest.ini), .github/, scripts/

## Forbidden
- Leaving empty functions, stubs or TODOs in what this WP asks for.
- Making a test pass by injecting the result or by mocking the code under test.
- Skipping, disabling or deleting tests.
- Deciding something that is not specified: if something is missing, write it as a question in the PR.
- Writing personal data or secrets (see AGENTS.md).

## Delivery
A PR with: what you did, the output of `python -m pytest -q`, what is pending
and any questions you have.
```
