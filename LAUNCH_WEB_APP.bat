@echo off
title Number System Converter - Web App
echo.
echo ========================================
echo    Number System Converter - Web App
echo ========================================
echo.
echo Opening web converter in your browser...
echo.

REM Get the current directory
set "CURRENT_DIR=%~dp0"

REM Open the HTML file in the default browser
start "" "%CURRENT_DIR%index.html"

echo Web app launched successfully!
echo.
echo Features:
echo - Convert between Binary, Decimal, Octal, and Hexadecimal
echo - Real-time validation and conversion
echo - Dark/Light theme toggle
echo - Step-by-step conversion display
echo - Modern, responsive design
echo.
echo The app should now be open in your browser.
echo Close this window when done.
echo.
pause
