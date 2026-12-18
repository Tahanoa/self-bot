@echo off
setlocal
cd /d "%~dp0..\.." || exit /b 1
where git >nul 2>nul || (
    echo Install Git and add it to PATH.
    exit /b 1
)
py -3.12 -m venv .venv || exit /b 1
".venv\Scripts\python.exe" -m pip install -r requirements.txt -r resources/startup/optional-requirements.txt "redis" || exit /b 1
".venv\Scripts\python.exe" -m pip check
