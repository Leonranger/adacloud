@echo off
REM Opens OpenCloud in a clean Chrome window pointed at Laptop A (172.23.1.118).
REM Use this if the normal browser says "site can't be reached" (DNS) because the
REM Windows hosts file was reset by IT policy. This bypasses the hosts file.
REM You must still run Install-OpenCloudAccess.ps1 once first (to trust the certificate).
start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" ^
  --user-data-dir="%LOCALAPPDATA%\opencloud-access-profile" ^
  --host-resolver-rules="MAP cloud.opencloud.test.com 172.23.1.118,MAP collabora.opencloud.test.com 172.23.1.118,MAP keycloak.opencloud.test.com 172.23.1.118" ^
  --proxy-server="direct://" ^
  https://cloud.opencloud.test.com
