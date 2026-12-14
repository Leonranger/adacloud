@echo off
REM Launches Chrome pointed at the local OpenCloud core stack.
REM Self-contained: does NOT rely on the Windows hosts file (which corporate
REM management reverts on this machine). Chrome resolves the names itself and
REM connects directly, in a clean separate profile.
start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" ^
  --user-data-dir="C:\opencloud-core\chrome-profile" ^
  --host-resolver-rules="MAP cloud.opencloud.test.com 127.0.0.1,MAP collabora.opencloud.test.com 127.0.0.1,MAP keycloak.opencloud.test.com 127.0.0.1" ^
  --proxy-server="direct://" ^
  https://cloud.opencloud.test.com
