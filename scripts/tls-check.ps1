param(
    [string]$URL = "https://google.com"
)

Write-Output "========================================="
Write-Output "TLS/SSL HANDSHAKE CHECK: $URL"
Write-Output "========================================="

try {
    $uri = New-Object System.Uri($URL)
    $request = [System.Net.HttpWebRequest]::Create($uri)
    $response = $request.GetResponse()
    
    Write-Output "Success: Connection Established"
    Write-Output "Status: $($response.StatusCode)"
    Write-Output "Protocol: $($request.ServicePoint.ProtocolVersion)"
    
    # Certificate Info
    $cert = $request.ServicePoint.Certificate
    if ($cert) {
        Write-Output "`nCertificate Subject: $($cert.Subject)"
        Write-Output "Issuer: $($cert.Issuer)"
        Write-Output "Expiry: $($cert.GetExpirationDateString())"
    }

    $response.Close()
} catch {
    Write-Error "Handshake failed: $($_.Exception.Message)"
}
