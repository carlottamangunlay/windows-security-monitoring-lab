# Get-AuthenticationEvents.ps1
# Retrieves recent successful and failed logon events
# for the SOC_Lab_User account.

$AccountName = 'SOC_Lab_User'
$HoursBack = 2

Write-Host "Searching Windows Security logs..."
Write-Host "Account: $AccountName"
Write-Host "Time range: Last $HoursBack hours"
Write-Host ""

$Events = Get-WinEvent -FilterHashtable @{
    LogName   = 'Security'
    Id        = 4624, 4625
    StartTime = (Get-Date).AddHours(-$HoursBack)
} | Where-Object {
    $_.Message -match [regex]::Escape($AccountName)
}

$Events | Select-Object TimeCreated, Id, ProviderName, Message |
    Format-List

Write-Host "Total matching events: $($Events.Count)"
