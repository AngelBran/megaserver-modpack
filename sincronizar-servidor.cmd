@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0sincronizar-servidor.ps1" %*
pause
