@echo off
setlocal
cd /d "%~dp0"
set PERMUTE_SUPORTE_ENV=dev
powershell -NoProfile -ExecutionPolicy Bypass -File ".\scripts\abrir-suporte.ps1" -Agent suporte-dev
if errorlevel 1 pause
endlocal
