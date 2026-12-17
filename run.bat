@echo off
setlocal
call "%~dp0build.bat" || exit /b 1
cd /d "%~dp0build-x64" || exit /b 1
start "" "dw2003.exe" %*
