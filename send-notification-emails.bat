@echo off
cd /d C:\opencloud-core
docker compose exec -T opencloud opencloud notifications send-email --daily
