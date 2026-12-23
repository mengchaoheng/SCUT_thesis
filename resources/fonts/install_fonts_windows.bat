@echo off
setlocal
set "mode="
if /i "%~1"=="--check" set "mode=-Check"
if not "%~1"=="" if not defined mode (
    echo Usage: install_fonts_windows.bat [--check]
    exit /b 2
)
if not "%~2"=="" exit /b 2
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0install_fonts_windows.ps1" %mode%
set "result=%errorlevel%"
if not defined mode pause
exit /b %result%
