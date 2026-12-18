@echo off
setlocal
cd /d "%~dp0..\.." || exit /b 1
where git >nul 2>nul || (
    echo Install Git and add it to PATH.
    exit /b 1
)
py -3.12 -m venv .venv || exit /b 1
findstr /v /i /b /c:"git+https://github.com/New-dev0/instagrapi.git" /c:"tgcrypto" "resources\startup\optional-requirements.txt" > ".venv\plugin-requirements.txt" || exit /b 1
".venv\Scripts\python.exe" -m pip install -r requirements.txt -r ".venv\plugin-requirements.txt" redis || exit /b 1
".venv\Scripts\python.exe" -m pip check
