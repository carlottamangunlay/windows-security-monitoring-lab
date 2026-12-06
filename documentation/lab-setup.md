
# Lab 01 — Windows Security Monitoring & Log Analysis

## 1. Project Objective

The objective of this lab is to explore Windows security monitoring and investigate authentication activity using Windows Event Viewer and PowerShell.

This project simulates a basic Security Operations Center (SOC) investigation by generating controlled authentication events, reviewing Windows Security logs, and identifying successful and failed logon attempts.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Operating System | Windows 11 Home |
| Monitoring Tool | Windows Event Viewer |
| Log Source | Windows Security Log |
| Command-Line Tool | PowerShell |
| Test Account | SOC_Lab_User |
| Account Type | Local Standard User |

## 3. Lab Preparation

The following steps were completed before beginning the investigation:

1. Collected basic system information using PowerShell.
2. Verified the Windows Security event log was enabled.
3. Created a separate local standard user account named `SOC_Lab_User`.
4. Used the test account to generate controlled authentication activity.
5. Returned to the administrator account to review the Security event logs.

## 4. Tools and Commands

The following PowerShell commands were used to collect initial system information:

```powershell
Get-ComputerInfo 

whoami

Get-Date

Get-WinEvent -ListLog Security 
```

## 5. Investigation Scope

The investigation focuses on two Windows Security Event IDs:

- **4624:** An account successfully logged on.
- **4625:** An account failed to log on.

The goal is to understand what these events represent and how an analyst can use them to investigate authentication activity.

## 6. Learning Objectives

- Navigate Windows Event Viewer.
- Locate and filter Windows Security events.
- Understand Windows authentication event IDs.
- Interpret logon types and authentication failure reasons.
- Use PowerShell to retrieve and analyze event logs.
- Document investigation findings using a SOC-style reporting format.

## 7. Safety and Scope

All authentication activity in this lab was intentionally generated using a local test account on my own Windows system.

No third-party systems or accounts were accessed.
