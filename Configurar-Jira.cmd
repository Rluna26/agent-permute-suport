@echo off
setlocal
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File ".\scripts\config-jira.ps1"
if errorlevel 1 (
    echo.
    echo [ERRO] Falha na configuracao. Tente novamente.
    pause
    exit /b 1
)
echo.
echo Configuracao concluida. Abra (ou reabra) o projeto no OpenCode Desktop.
pause
endlocal
