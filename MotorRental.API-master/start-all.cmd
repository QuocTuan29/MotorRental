@echo off
cd /d "%~dp0"

echo Starting API and UI in separate windows...
start "MotorRental API" cmd /k "%~dp0start-api.cmd"
timeout /t 5 /nobreak > nul
start "MotorRental UI" cmd /k "%~dp0start-ui.cmd"

echo.
echo API Swagger: https://localhost:7225/swagger
echo UI:          http://localhost:4200
echo              If port 4200 is busy, UI will use http://localhost:4201
echo.
pause
