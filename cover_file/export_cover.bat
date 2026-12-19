@echo off
setlocal
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0export_cover.ps1"
set "result=%errorlevel%"
pause
exit /b %result%
