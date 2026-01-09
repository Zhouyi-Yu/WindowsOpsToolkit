param(
    [int]$Hours = 24
)

Write-Output "========================================="
Write-Output "EVENT LOG SCRAPER (Last $Hours Hours)"
Write-Output "========================================="

$logTypes = @("System", "Application")

foreach ($log in $logTypes) {
    Write-Output "`n[ $log Log Errors ]"
    Get-WinEvent -FilterHashtable @{LogName=$log; Level=2; StartTime=(Get-Date).AddHours(-$Hours)} -ErrorAction SilentlyContinue | 
    Select-Object TimeCreated, Id, Message -First 10 | 
    Format-Table -AutoSize -Wrap
}
