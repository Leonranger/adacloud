# Install-OpenCloudAccess.ps1
# One-time setup so THIS machine can open OpenCloud securely (padlock, no warning).
# It (1) trusts the OpenCloud test CA and (2) points the opencloud.test.com names at Laptop A.
# HOW TO RUN: right-click this file > "Run with PowerShell". Approve the admin prompt.

# --- Laptop A's IP address. Change this if Laptop A's IP is different. ---
$AIP = '172.23.1.118'
$names = 'cloud.opencloud.test.com','collabora.opencloud.test.com','keycloak.opencloud.test.com'

# --- Self-elevate to Administrator if needed ---
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell -Verb RunAs -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File","`"$PSCommandPath`""
    exit
}

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$ca   = Join-Path $here 'rootCA.crt'

# 1) Trust the CA (so browsers show the padlock, no warning)
if (-not (Test-Path $ca)) { Write-Host "ERROR: rootCA.crt not found next to this script." -ForegroundColor Red; Read-Host "Press Enter"; exit 1 }
Import-Certificate -FilePath $ca -CertStoreLocation Cert:\LocalMachine\Root | Out-Null
Write-Host "[1/2] Trusted the OpenCloud CA." -ForegroundColor Green

# 2) Resolve the .yc names to Laptop A
$hosts = "$env:SystemRoot\System32\drivers\etc\hosts"
$content = Get-Content $hosts
foreach ($n in $names) { $content = $content | Where-Object { $_ -notmatch "\s$([regex]::Escape($n))\s*$" } }
$content += '# OpenCloud (Laptop A)'
foreach ($n in $names) { $content += "$AIP $n" }
Set-Content -Path $hosts -Value $content -Encoding ASCII
Write-Host "[2/2] Pointed cloud/collabora/keycloak.opencloud.test.com -> $AIP" -ForegroundColor Green

Write-Host ""
Write-Host "Done. Open https://cloud.opencloud.test.com in Chrome or Edge - it should be secure." -ForegroundColor Cyan
Write-Host "If it later says 'site can't be reached' (DNS), your hosts file was reset by IT policy -" -ForegroundColor Yellow
Write-Host "use open-opencloud.bat in this folder instead (it bypasses the hosts file)." -ForegroundColor Yellow
Read-Host "Press Enter to close"
