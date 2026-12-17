@echo off
title Step 2 - Download Model (16GB RAM)
where ollama >nul 2>nul
if errorlevel 1 (
  echo Ollama not found. Run 1-Install-Ollama.bat first.
  pause
  exit /b 1
)
echo Choose model for 16GB RAM:
echo   1 = qwen2.5:7b   Recommended, about 4.7 GB download
echo   2 = qwen2.5:3b   Faster, smaller, about 1.9 GB download
echo   3 = llama3.1:8b  English strong, about 4.9 GB download
set /p choice=Type 1, 2 or 3 then Enter:
if "%choice%"=="2" set MODEL=qwen2.5:3b
if "%choice%"=="3" set MODEL=llama3.1:8b
if not defined MODEL set MODEL=qwen2.5:7b
echo Downloading %MODEL% ... keep internet on, do not close.
ollama pull %MODEL%
echo.
echo Test:
ollama run %MODEL% "Say hello in one short sentence."
echo.
echo Done. Now run START-A3-AI.bat
pause
