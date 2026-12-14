@echo off
REM Opens Microsoft Edge pointed at the local OpenCloud core stack.
REM Self-contained: bypasses the Windows hosts file (corporate-reverted on
REM this machine), Edge Secure DNS, the local 8888 proxy, and extensions.
REM Edge resolves the names itself and connects directly, in a clean profile.
start "" "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" ^
  --user-data-dir="C:\opencloud-core\edge-profile" ^
  --host-resolver-rules="MAP cloud.opencloud.test.com 127.0.0.1,MAP collabora.opencloud.test.com 127.0.0.1,MAP keycloak.opencloud.test.com 127.0.0.1" ^
  --proxy-server="direct://" ^
  https://cloud.opencloud.test.com
