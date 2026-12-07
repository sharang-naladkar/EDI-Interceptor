@echo off
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  python -m venv .venv
  if errorlevel 1 goto :failed
)
if not exist ".venv\base-ready.txt" (
  ".venv\Scripts\python.exe" -m pip install -r requirements-groundstation.txt
  if errorlevel 1 goto :failed
  echo installed>".venv\base-ready.txt"
)
if "%~1"=="" (
  ".venv\Scripts\python.exe" -m groundstation --mode "AI MONITORING"
) else (
  ".venv\Scripts\python.exe" -m groundstation %*
)
if errorlevel 1 goto :failed
exit /b 0
:failed
echo.
echo Launch failed. Install Python 3.11 or 3.12 with Add Python to PATH enabled.
echo Check your internet connection during first-time dependency installation.
pause
exit /b 1
