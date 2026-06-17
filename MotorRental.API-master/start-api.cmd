@echo off
cd /d "%~dp0"

taskkill /F /IM MotorRental.Infrastructure.Presentation.exe > nul 2> nul

echo Starting MotorRental API...
dotnet run --project MotorRental.Infrastructure.Presentation\MotorRental.Infrastructure.Presentation.csproj --launch-profile https
pause
