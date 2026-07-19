@echo off
cd /d "%~dp0"
powershell.exe -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0Launch.ps1"
if errorlevel 1 (
  echo Black Cat Pet failed to start.
  echo Run debug.bat to see the error.
  pause
)
