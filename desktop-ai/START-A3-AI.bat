@echo off
title A3 Desktop Personal AI
cd /d "%~dp0"
where ollama >nul 2>nul
if errorlevel 1 (
  echo Ollama not found. Run 1-Install-Ollama.bat first.
  pause
  exit /b 1
)
echo Starting A3 Desktop Personal AI...
echo Browser will open: http://127.0.0.1:8765/
echo Keep this window open. Close it to stop.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server.ps1"
pause
