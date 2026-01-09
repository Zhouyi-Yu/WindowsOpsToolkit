# Windows Ops Toolkit 🛠️

A collection of professional PowerShell utility scripts designed for Windows system administration, network diagnostics, and production troubleshooting.

## 📋 Toolkit Contents

- **[health-check.ps1](./scripts/health-check.ps1)**: Monitors CPU, RAM, and Disk metrics with top-process identification.
- **[net-diagnose.ps1](./scripts/net-diagnose.ps1)**: Performs DNS resolution, ICMP tests, and port-connectivity checks for web endpoints.
- **[tls-check.ps1](./scripts/tls-check.ps1)**: Validates TLS handshakes, protocol versions, and SSL certificate expiry.
- **[service-audit.ps1](./scripts/service-audit.ps1)**: Audits critical infrastructure services and identifies failed automatic startup tasks.
- **[log-scrape.ps1](./scripts/log-scrape.ps1)**: Automates event log analysis for critical errors in the last 24 hours.

## 🚀 Use Cases
- **Monitoring**: Automated resource tracking and reporting.
- **Troubleshooting**: Quick-look diagnostics for network latency or service failure.
- **Security**: Verifying protocol versions and certificate health for internal/external web services.

## 🛠️ Usage
To run a script, open PowerShell as Administrator and execute:
```powershell
./scripts/health-check.ps1
```

---
*Note: These scripts are designed for operational efficiency and were built to demonstrate Windows proficiency in production environments.*
