@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0"
title NauticalUI Setup

echo Checking for Python...
where python >nul 2>&1
if %errorlevel%==0 goto havepy

echo Python was not found. Downloading Python 3.12...
powershell -NoProfile -Command "try { Invoke-WebRequest -Uri https://www.python.org/ftp/python/3.12.7/python-3.12.7-amd64.exe -OutFile python-setup.exe } catch { exit 1 }"
if not exist python-setup.exe (
  echo Could not download Python. Install it from https://www.python.org/downloads/ then run this again.
  pause
  exit /b 1
)
echo Installing Python. This can take a minute...
python-setup.exe /quiet InstallAllUsers=0 PrependPath=1 Include_pip=1 Include_launcher=1 Include_tcltk=1
del python-setup.exe
set "PATH=%LocalAppData%\Programs\Python\Python312;%LocalAppData%\Programs\Python\Python312\Scripts;%PATH%"

:havepy
echo Installing NauticalUI requirements...
python -m pip install --upgrade pip
python -m pip install mss opencv-python numpy pillow pystray
if errorlevel 1 (
  echo Requirement install failed.
  pause
  exit /b 1
)

echo.
echo Done. Python and the NauticalUI requirements are installed.
pause
