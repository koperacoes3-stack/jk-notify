@echo off
title JK Notifications - Servidor Mobile
echo.
echo ========================================
echo   JK NOTIFICATIONS - SERVIDOR MOBILE
echo ========================================
echo.
echo   Abra no celular (mesma rede Wi-Fi):
echo.

REM Pegar IP local
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /i "IPv4" ^| findstr /v "127.0"') do (
    set IP=%%a
    goto :found
)
:found
set IP=%IP: =%

echo   http://%IP%:8080
echo.
echo   Ou use: python -m http.server 8080
echo.
echo ========================================
echo.

cd /d "%~dp0"
python -m http.server 8080 --bind 0.0.0.0
pause
