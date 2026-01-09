<#
.SYNOPSIS
    Windows Ops Toolkit - Script Collection for System Administration and Troubleshooting
    Author: Zhouyi Yu
#>

# 1. Health-Check.ps1: System Resource Monitor
$healthReport = @"
=========================================
SYSTEM HEALTH REPORT - $(Get-Date)
=========================================
"@
Write-Output $healthReport

# CPU Usage
$cpu = Get-Counter '\Processor(_Total)\% Processor Time' -SampleInterval 1 -MaxSamples 1
Write-Output "CPU Usage: $($cpu.CounterSamples.CookedValue.ToString("F2"))%"

# RAM Usage
$mem = Get-CimInstance Win32_OperatingSystem
$freeMem = [math]::Round($mem.FreePhysicalMemory / 1MB, 2)
$totalMem = [math]::Round($mem.TotalVisibleMemorySize / 1MB, 2)
Write-Output "Memory: $freeMem GB free of $totalMem GB"

# Disk Usage
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
    $size = [math]::Round($_.Size / 1GB, 2)
    $free = [math]::Round($_.FreeSpace / 1GB, 2)
    Write-Output "Disk $($_.DeviceID): $free GB free of $size GB"
}

# Top 5 Processes by Memory
Write-Output "`nTop 5 Memory Consumers:"
Get-Process | Sort-Object WorkingSet -Descending | Select-Object -First 5 | Name, @{Name="RAM(MB)";Expression={[math]::Round($_.WorkingSet / 1MB, 2)}}
