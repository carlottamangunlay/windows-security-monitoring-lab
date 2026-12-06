# Windows Security Monitoring & Log Analysis

A hands-on cybersecurity lab focused on Windows authentication monitoring, Security Event Log analysis, and foundational Security Operations Center (SOC) investigation techniques.

## Project Overview

This project explores how Windows Security logs can be used to monitor and investigate authentication activity.

Using a dedicated local standard user account, I generated controlled successful and failed authentication events, examined the resulting Windows Security logs, and documented the findings from a security analyst's perspective.

The project demonstrates foundational skills relevant to security operations, including event log analysis, authentication monitoring, investigation documentation, and PowerShell.

## Objectives

- Understand the Windows Security Event Log.
- Identify successful and failed authentication events.
- Investigate Windows Event IDs 4624 and 4625.
- Understand interactive logons and logon types.
- Examine authentication details and failure reasons.
- Document findings and assess activity in context.
- Develop PowerShell skills for authentication event collection and analysis.

## Lab Environment

| Component | Configuration |
|---|---|
| Operating System | Windows 11 Home |
| Environment | Local Windows machine |
| Monitoring Tool | Windows Event Viewer |
| Command Line | PowerShell |
| Test Account | SOC_Lab_User |
| Account Type | Local standard user |

## Lab Documentation

The following documentation describes the lab configuration and investigation activities.

### Lab Setup

Documentation covering the preparation and configuration of the Windows lab environment.

[View Lab Setup Documentation](documentation/lab-setup.md)

### Investigation 01 — Failed Interactive Logon

**Event ID:** 4625

Investigated a controlled failed authentication attempt using the local test account.

Key observations:
- Windows recorded an unsuccessful authentication attempt.
- Logon Type 2 — Interactive.
- Failure reason: Unknown user name or bad password.
- The event was consistent with the intentionally incorrect password entered during testing.

[View Investigation 01 — Failed Logon](documentation/investigation-01-failed-logon.md)

### Investigation 02 — Successful Interactive Logon

**Event ID:** 4624

Investigated a successful interactive logon using the local test account.

Key observations:
- Windows recorded a successful authentication event.
- Logon Type 2 — Interactive.
- The New Logon section identified SOC_Lab_User.
- Source address: 127.0.0.1 (loopback address).
- The account did not receive an elevated administrator token.

[View Investigation 02 — Successful Logon](documentation/investigation-02-successful-logon.md)

## Screenshots & Evidence

Screenshots documenting the lab environment and authentication investigations are stored in the `screenshots/` directory.

| File | Description |
|---|---|
| `01-system-information.png` | Windows system information, date, and current user |
| `02-security-log-status.png` | Windows Security log status |
| `03-test-user-account.png` | Desktop of the local test account |
| `04-failed-logon-event-4625.png` | Failed authentication event |
| `05-successful-logon-event-4624.png` | Successful authentication event |

## Repository Structure

```text
windows-security-monitoring-lab/
│
├── documentation/
│   ├── lab.setup.md
│   ├── investigation-01-failed-logon.md
│   └── investigation-02-successful-logon.md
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

## Skills Demonstrated

- Windows Security Event Log analysis
- Authentication monitoring
- Windows Event IDs and logon types
- Basic security investigation
- Event interpretation and correlation
- Technical documentation
- PowerShell fundamentals

## Future Improvements

- Develop PowerShell scripts to automate authentication event collection.
- Extract relevant event fields for easier analysis.
- Compare successful and failed authentication activity.
- Investigate additional Windows Security Event IDs.
- Develop detection logic for suspicious authentication patterns.

## Disclaimer

This project was conducted in a controlled personal lab environment using a local Windows test account. No unauthorized systems or accounts were accessed.

The project is intended for educational purposes and to develop practical cybersecurity and security operations skills.
