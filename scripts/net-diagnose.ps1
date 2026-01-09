param(
    [string]$Target = "google.com"
)

Write-Output "========================================="
Write-Output "NETWORK DIAGNOSTICS: $Target"
Write-Output "========================================="

# DNS Resolution
Write-Output "DNS Resolution:"
Resolve-DnsName $Target | Select-Object Name, IPAddress

# ICMP Ping
Write-Output "`nPing Test:"
Test-Connection $Target -Count 4 -Quiet

# Common Web Port Test (80, 443)
Write-Output "`nPort Connectivity (80/443):"
80, 443 | ForEach-Object {
    $res = Test-NetConnection $Target -Port $_ -ErrorAction SilentlyContinue
    Write-Output "Port $_ : $($res.TcpTestSucceeded)"
}

# Traceroute
Write-Output "`nRunning Traceroute (Max 10 hops)..."
Test-NetConnection $Target -TraceRoute -Hops 10 | Select-Object -ExpandProperty TraceRoute
