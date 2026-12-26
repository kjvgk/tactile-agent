@echo off
rem Starts Tactile from this folder. Anything you type after run.bat is passed on, for example: run.bat --install
setlocal
cd /d "%~dp0"

if exist "%~dp0Tactile.exe" (
    start "" "%~dp0Tactile.exe" %*
    goto :end
)

where py >nul 2>nul
if %errorlevel%==0 (
    py -3 tactile.py %*
    goto :end
)

where python >nul 2>nul
if %errorlevel%==0 (
    python tactile.py %*
    goto :end
)

echo.
echo Python 3.9 or newer was not found.
echo Install it from https://www.python.org/downloads/windows/ and tick "Add python.exe to PATH",
echo or put Tactile.exe in this folder. It needs no Python.
echo.
pause

:end
endlocal
