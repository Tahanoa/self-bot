@echo off
setlocal
cd /d "%~dp0..\.." || exit /b 1
if not exist ".env" (
    echo Create a private .env file from .env.sample before starting Ultroid.
    exit /b 1
)
if not exist ".venv\Scripts\python.exe" (
    echo Run deploy\smarterasp\install.cmd first.
    exit /b 1
)
".venv\Scripts\python.exe" -m pyUltroid
exit /b %errorlevel%
