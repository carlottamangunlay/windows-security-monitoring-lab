# Investigation 02 — Successful Interactive Logon

## Event Overview

- **Event ID:** 4624
- **Event Description:** An account was successfully logged on
- **Account:** SOC_Lab_User
- **Account Domain:** Local computer
- **Logon Type:** 2 — Interactive
- **Timestamp:** December 6, 2026, 5:27:48 PM
- **Authentication Package:** Negotiate
- **Logon Process:** User32
- **Source Address:** 127.0.0.1

## Investigation

A successful authentication event was generated after signing in to Windows using the local standard account created for this lab.

Windows Security recorded Event ID 4624, confirming that a new logon session was successfully created for SOC_Lab_User.

The Logon Type value of 2 identifies an interactive logon, consistent with signing in through the local Windows sign-in interface.

The New Logon section identified SOC_Lab_User as the account associated with the new session.

The source address was 127.0.0.1, the loopback address representing the local computer.

The event also showed that the account did not receive an elevated administrator token.

## Analyst Assessment

The event was expected and consistent with the controlled test performed in this lab.

The successful authentication complements the documented failed authentication event (4625).

Together, these events demonstrate how Windows Security logs can provide visibility into authentication activity.

In a production environment, an analyst would correlate these events with timestamps, account details, logon types, source addresses, and surrounding activity to determine whether the behavior is expected.

## Key Takeaways

- Windows Event ID 4624 records successful logon events.
- Logon Type 2 represents an interactive logon.
- The New Logon section identifies the account associated with the new session.
- The loopback address 127.0.0.1 represents the local computer.
- Authentication events should be analyzed in context and correlated with other activity.

**Conclusion:** The test successfully generated and recorded an interactive logon event for the local SOC_Lab_User account.
