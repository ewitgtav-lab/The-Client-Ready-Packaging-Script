@echo off
setlocal

REM ========= Configuration =========
set "VENV_DIR=venv"
set "MAIN_SCRIPT=main.py"
REM =================================

echo.
echo ================================
echo   Bot Runner
echo ================================
echo.

if not exist "%VENV_DIR%\Scripts\python.exe" (
  echo Virtual environment not found.
  echo Please run "setup.bat" first.
  echo.
  pause
  exit /b 1
)

if not exist "%MAIN_SCRIPT%" (
  echo ERROR: "%MAIN_SCRIPT%" was not found in this folder.
  echo If your main file has a different name, edit run_bot.bat and change MAIN_SCRIPT.
  echo.
  pause
  exit /b 1
)

call "%VENV_DIR%\Scripts\activate.bat"

echo Starting bot...
python "%MAIN_SCRIPT%"

echo.
echo Bot finished. Press any key to close.
pause >nul
exit /b 0
