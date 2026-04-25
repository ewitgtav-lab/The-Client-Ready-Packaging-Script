@echo off
setlocal

REM ========= Configuration =========
set "VENV_DIR=venv"
set "REQ_FILE=requirements.txt"
REM =================================

echo.
echo ================================
echo   Bot Setup (Windows)
echo ================================
echo.

if not exist "%REQ_FILE%" (
  echo ERROR: "%REQ_FILE%" was not found in this folder.
  echo Please keep "%REQ_FILE%" next to this file.
  echo.
  pause
  exit /b 1
)

if not exist "%VENV_DIR%\Scripts\python.exe" (
  echo Creating virtual environment: %VENV_DIR%
  py -3 -m venv "%VENV_DIR%" 2>nul
  if errorlevel 1 (
    echo.
    echo Could not run: py -3 -m venv "%VENV_DIR%"
    echo - Make sure Python 3 is installed.
    echo - During installation, tick: "Add Python to PATH".
    echo.
    pause
    exit /b 1
  )
)

echo Activating virtual environment...
call "%VENV_DIR%\Scripts\activate.bat"

echo.
echo Upgrading pip...
python -m pip install --upgrade pip

echo.
echo Installing requirements...
pip install -r "%REQ_FILE%"
if errorlevel 1 (
  echo.
  echo ERROR: pip install failed.
  echo Try running setup again, or check your internet connection.
  echo.
  pause
  exit /b 1
)

echo.
echo Setup complete.
echo You can now double-click "run_bot.bat".
echo.
pause
exit /b 0
