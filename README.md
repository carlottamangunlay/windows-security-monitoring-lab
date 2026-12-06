# Windows Security Monitoring & Log Analysis

A hands-on cybersecurity lab focused on Windows authentication monitoring, Security Event Log analysis, and foundational SOC investigation techniques.

## Project Overview

This project demonstrates how Windows Security logs can be used to investigate authentication activity, distinguish successful and failed logon attempts, and identify relevant event details.

The lab uses a dedicated local standard user account to generate controlled authentication events. These events are then examined through Windows Event Viewer and documented from a security analyst's perspective.

## Objectives

- Explore Windows Security Event Logs.
- Identify successful and failed authentication events.
- Understand Windows Security Event IDs 4624 and 4625.
- Examine logon types and authentication details.
- Document investigation findings and analyst assessments.
- Use PowerShell to retrieve and filter authentication events.

## Lab Environment

| Component | Configuration |
|---|---|
| Operating System | Windows 11 Home |
| Platform | Local Windows environment |
| Monitoring Tool | Windows Event Viewer |
| Command Line | PowerShell |
| Test Account | SOC_Lab_User |
| Account Type | Local standard user |

## Investigations

### Investigation 01 — Failed Interactive Logon

**Event ID:** 4625

Examined a controlled failed authentication attempt generated using the local test account.

Key observations:
- Failed authentication recorded by Windows Security.
- Logon Type 2 — Interactive.
- Failure reason: Unknown user name or bad password.
- Event correlated with the intentionally incorrect password entered during testing.

[View Investigation Report](documentation/01-failed-interactive-logon.md)

### Investigation 02 — Successful Interactive Logon

**Event ID:** 4624

Examined a successful interactive logon using the local test account.

Key observations:
- Successful authentication recorded by Windows Security.
- Logon Type 2 — Interactive.
- Account identified in the New Logon section.
- Source address: 127.0.0.1 (loopback address).
- No elevated administrator token was assigned.

[View Investigation Report](documentation/02-successful-interactive-logon.md)

## Evidence

Screenshots and supporting evidence are organized in the `screenshots/` directory.

| Screenshot | Description |
|---|---|
| `01-system-information.png` | Windows system information and current user |
| `02-security-log-status.png` | Windows Security log status |
| `03-test-user-account.png` | Local test account desktop |
| `04-failed-logon-event-4625.png` | Failed authentication event |
| `05-successful-logon-event-4624.png` | Successful authentication event |

## Repository Structure

```text
windows-security-monitoring-lab/
│
├── documentation/
│   ├── 01-failed-interactive-logon.md
│   └── 02-successful-interactive-logon.md
│
├── screenshots/
│   ├── 01-system-information.png
│   ├── 02-security-log-status.png
│   ├── 03-test-user-account.png
│   ├── 04-failed-logon-event-4625.png
│   └── 05-successful-logon-event-4624.png
│
├── scripts/
│
└── README.md
```

## Key Skills Demonstrated

- Windows Security Event Log analysis
- Authentication monitoring
- Windows Event IDs and logon types
- Basic incident investigation and documentation
- PowerShell fundamentals
- Security event interpretation

## Future Improvements

- Develop PowerShell scripts to automate authentication event collection.
- Extract relevant event fields for easier analysis.
- Compare successful and failed authentication activity.
- Expand investigations to include additional Windows Security Event IDs.
- Explore suspicious authentication patterns and detection logic.

## Disclaimer

This project was conducted in a controlled personal lab environment using a local Windows test account. No unauthorized systems or accounts were accessed.

The purpose of this project is educational and focused on developing practical cybersecurity and security operations skills.
