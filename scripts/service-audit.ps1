Write-Output "========================================="
Write-Output "WINDOWS SERVICE AUDIT"
Write-Output "========================================="

# List Stopped Automatic Services (Potential Issues)
Write-Output "Stopped Services (Set to Automatic):"
Get-Service | Where-Object { $_.Status -eq 'Stopped' -and $_.StartType -eq 'Automatic' } | Select-Object Name, DisplayName, StartType

# Critical System Services Check
$criticalServices = "W3SVC", "WinRM", "RemoteRegistry", "LanmanServer"
Write-Output "`nCritical Infrastructure Service Status:"
foreach ($s in $criticalServices) {
    try {
        $status = Get-Service $s -ErrorAction Stop
        Write-Output "$s : $($status.Status)"
    } catch {
        Write-Output "$s : NOT INSTALLED"
    }
}
