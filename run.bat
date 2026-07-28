@echo off
chcp 65001 >nul
cd /d "%~dp0"

where python >nul 2>nul
if errorlevel 1 (
  echo Chưa tìm thấy Python. Hãy cài Python 3.11 hoặc 3.12.
  pause
  exit /b 1
)

if not exist .venv (
  echo Đang tạo môi trường Python...
  python -m venv .venv
)

call .venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt
python main.py

if errorlevel 1 pause
