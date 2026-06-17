@echo off
cd /d "%~dp0MotorRental.UI"

set UI_PORT=4200
netstat -ano | findstr /R /C:":4200 .*LISTENING" > nul
if %ERRORLEVEL% EQU 0 (
  set UI_PORT=4201
)

if not exist node_modules (
  echo Installing UI packages...
  npm install
)

echo Starting MotorRental UI on http://localhost:%UI_PORT% ...
npm start -- --port %UI_PORT%
pause
