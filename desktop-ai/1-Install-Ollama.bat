@echo off
title Step 1 - Install Ollama
where ollama >nul 2>nul
if not errorlevel 1 (
  echo Ollama is already installed:
  ollama --version
  pause
  exit /b 0
)
where winget >nul 2>nul
if not errorlevel 1 (
  echo Installing Ollama with winget... please wait.
  winget install --id Ollama.Ollama -e --accept-source-agreements --accept-package-agreements
  echo.
  echo Done. Close this window, then run 2-Download-Model.bat
  pause
  exit /b 0
)
echo winget not found. Opening official download page...
start https://ollama.com/download/windows
echo Install OllamaSetup.exe, then run 2-Download-Model.bat
pause
