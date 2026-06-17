@echo off
cd /d "%~dp0"

taskkill /F /IM MotorRental.Infrastructure.Presentation.exe > nul 2> nul

echo Building Angular UI...
call npm --prefix MotorRental.UI install
if errorlevel 1 goto error

call npm --prefix MotorRental.UI run build:prod
if errorlevel 1 goto error

echo Copying UI build into API wwwroot...
xcopy /E /I /Y "MotorRental.UI\dist\motor-rental-fe\*" "MotorRental.Infrastructure.Presentation\wwwroot\" > nul
if errorlevel 1 goto error

echo Starting combined MotorRental app...
echo.
echo App:     http://localhost:5043
echo Swagger: http://localhost:5043/swagger
echo.
dotnet run --project MotorRental.Infrastructure.Presentation\MotorRental.Infrastructure.Presentation.csproj --launch-profile http
pause
exit /b 0

:error
echo.
echo Failed to start combined app. Check the error above.
pause
exit /b 1
