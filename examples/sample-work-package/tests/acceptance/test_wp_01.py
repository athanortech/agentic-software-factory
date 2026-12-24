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
