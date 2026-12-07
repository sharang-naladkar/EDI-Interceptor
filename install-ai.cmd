@echo off
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  python -m venv .venv
  if errorlevel 1 goto :failed
)
".venv\Scripts\python.exe" -m pip install -r requirements-ai.txt
if errorlevel 1 goto :failed
echo installed>".venv\base-ready.txt"
echo AI dependencies installed. Run launch.cmd --ai --mode "AI MONITORING"
pause
exit /b 0
:failed
echo AI installation failed. Check Python compatibility, disk space and network.
pause
exit /b 1
