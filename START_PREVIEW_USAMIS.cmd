@echo off
REM One-click USAMIS preview. Database comes from .env (no Docker required).
setlocal
cd /d "%~dp0"
set FLASK_ENV=development
set FLASK_RUN_HOST=127.0.0.1
set FLASK_RUN_PORT=5000
set USAMIS_DISABLE_RATELIMIT=1
echo Starting USAMIS at http://127.0.0.1:5000
echo Database URL is read from .env (edit .env if PostgreSQL runs elsewhere).
".venv\Scripts\python.exe" -u serve.py
if errorlevel 1 pause
