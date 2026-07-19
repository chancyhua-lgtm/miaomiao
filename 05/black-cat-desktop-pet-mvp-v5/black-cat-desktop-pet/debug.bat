@echo off
cd /d "%~dp0"
set "LOG=%TEMP%\BlackCatPet-startup.log"

echo Black Cat Pet startup diagnostic>"%LOG%"
echo Date: %date% %time%>>"%LOG%"
echo App directory: %CD%>>"%LOG%"
echo.>>"%LOG%"

echo Starting Black Cat Pet...
echo Log file: %LOG%
echo.

powershell.exe -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Launch.ps1" >>"%LOG%" 2>&1
set "EXIT_CODE=%ERRORLEVEL%"

echo.>>"%LOG%"
echo PowerShell exit code: %EXIT_CODE%>>"%LOG%"

echo.
echo Diagnostic output:
echo ==================================================
type "%LOG%"
echo ==================================================
echo.
echo Log saved to: %LOG%
pause
