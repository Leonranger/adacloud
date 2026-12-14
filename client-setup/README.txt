OpenCloud access setup - for Laptop B and any other machine
===========================================================

This makes your machine open OpenCloud SECURELY (padlock, no warning).
You only need to do this ONCE per machine.

WHAT'S IN HERE
  - rootCA.crt                   the certificate authority to trust
  - Install-OpenCloudAccess.ps1  the one-click setup (trust CA + name resolution)
  - open-opencloud.bat           a backup way to open the site if DNS is reset

STEPS
  1. Keep all files in this folder together.
  2. Right-click "Install-OpenCloudAccess.ps1"  ->  "Run with PowerShell".
  3. Approve the Administrator (UAC) prompt.
  4. Open https://cloud.opencloud.test.com in Chrome or Edge. It should be secure.
     Log in with your OpenCloud (Keycloak) account.

NOTES
  - Laptop A's IP is set to 172.23.1.118 inside the script. If Laptop A's IP
    changes, edit the $AIP line in Install-OpenCloudAccess.ps1 and re-run it.
  - Laptop A must allow inbound TCP 80/443 through its firewall, or this machine
    cannot reach it.
  - If the browser later says "site can't be reached" (DNS), your hosts file was
    reset by company policy - just double-click open-opencloud.bat instead.
  - This only affects YOUR machine. Nothing here touches Laptop A or the servers.
