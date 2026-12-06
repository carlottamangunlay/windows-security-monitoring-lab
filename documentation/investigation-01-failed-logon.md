
# Investigation 01 — Failed Interactive Logon

## Event Overview

- **Event ID:** 4625
- **Event Description:** An account failed to log on
- **Account:** SOC_Lab_User
- **Logon Type:** 2 — Interactive
- **Failure Reason:** Unknown user name or bad password
- **Date:** December 6, 2026

## Investigation

A controlled failed authentication attempt was generated using the local SOC_Lab_User account.

Windows Security recorded Event ID 4625, indicating that the authentication attempt was unsuccessful.

The Logon Type value of 2 identifies the attempt as an interactive logon, consistent with an attempt through the local Windows sign-in interface.

The failure reason indicated that the username was unknown or the password was incorrect.

## Analyst Assessment

The event was expected because an incorrect password was intentionally entered during this lab exercise.

A single failed authentication event does not automatically indicate malicious activity.

In a production environment, an analyst would investigate surrounding authentication activity, including repeated failures, successful logons, timestamps, account details, and source addresses.

## Key Takeaways

- Event ID 4625 records failed authentication attempts.
- Logon Type 2 represents an interactive logon.
- Failure reasons provide useful context for authentication investigations.
- Security events should be evaluated in context rather than automatically classified as malicious.

**Conclusion:** The test successfully generated and recorded a failed interactive authentication event.
