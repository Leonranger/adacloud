# Run this in an ELEVATED PowerShell (Run as Administrator).
# It does the two host-system changes for the OpenCloud core stack:
#   1) inbound firewall rule for TCP 80/443
#   2) hosts entries for cloud/collabora.opencloud.yc -> this laptop (A-IP 172.23.2.52)

$ErrorActionPreference = 'Stop'

# --- 1. Firewall ---
if (-not (Get-NetFirewallRule -DisplayName 'OpenCloud Core (HTTP/HTTPS)' -ErrorAction SilentlyContinue)) {
    New-NetFirewallRule -DisplayName 'OpenCloud Core (HTTP/HTTPS)' -Direction Inbound -Action Allow -Protocol TCP -LocalPort 80,443 -Profile Any | Out-Null
    Write-Host 'Firewall rule created: OpenCloud Core (HTTP/HTTPS) TCP 80,443 inbound'
} else {
    Write-Host 'Firewall rule already exists; left as-is'
}

# --- 2. Hosts file ---
$hosts = "$env:SystemRoot\System32\drivers\etc\hosts"
$aip   = '172.23.2.52'
$names = @('cloud.opencloud.yc','collabora.opencloud.yc')
$content = Get-Content $hosts
foreach ($n in $names) {
    # remove any existing line that maps this exact name, then add ours
    $content = $content | Where-Object { $_ -notmatch "\s$([regex]::Escape($n))\s*$" }
}
$content += '# OpenCloud core (Laptop A)'
foreach ($n in $names) { $content += "$aip $n" }
Set-Content -Path $hosts -Value $content -Encoding ASCII
Write-Host "Hosts entries added -> $aip for: $($names -join ', ')"

Write-Host ''
Write-Host 'Done. Both host-system changes applied.'
