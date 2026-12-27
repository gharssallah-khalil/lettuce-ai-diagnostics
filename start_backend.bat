@echo off
cd /d "%~dp0"

echo ==========================================
echo  Lettuce AI | Python / FastAPI Backend
echo ==========================================

:: Check for venv in root or backend
if exist ".venv\Scripts\python.exe" (
    set VENV_PATH=.venv
) else if exist "backend\.venv\Scripts\python.exe" (
    set VENV_PATH=backend\.venv
) else (
    echo [!] Virtualenv not found. Creating in root...
    py -3.11 -m venv .venv 2>nul || python -m venv .venv
    set VENV_PATH=.venv
    %VENV_PATH%\Scripts\python.exe -m pip install --upgrade pip
    %VENV_PATH%\Scripts\python.exe -m pip install -r backend\requirements.txt
)

echo Starting Backend on http://127.0.0.1:8000...
%VENV_PATH%\Scripts\python.exe -m uvicorn scripts.main:app --host 0.0.0.0 --port 8000 --reload
pause
