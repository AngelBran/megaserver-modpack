@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0actualizar-pack.ps1" -Publicar
pause
