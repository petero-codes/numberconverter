@echo off
title Number System Converter - Flutter App
echo.
echo ========================================
echo    Number System Converter Flutter App
echo ========================================
echo.
echo Project Location: %~dp0
echo.

REM Check if Flutter is installed
echo Checking Flutter installation...
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Flutter is not installed or not in PATH
    echo.
    echo Please install Flutter from: https://flutter.dev/docs/get-started/install
    echo.
    echo After installing Flutter:
    echo 1. Add Flutter to your PATH environment variable
    echo 2. Restart your command prompt
    echo 3. Run this script again
    echo.
    pause
    exit /b 1
)

echo Flutter found! Getting dependencies...
flutter pub get

echo.
echo Starting the Number System Converter app...
echo.
echo Instructions:
echo - Select input number system (Binary, Decimal, Octal, Hexadecimal)
echo - Enter a number in the selected system
echo - Click Convert to see all conversions
echo - Use the menu to change themes and backgrounds
echo - Toggle "Show Steps" to see conversion process
echo.
echo Press Ctrl+C to stop the app
echo.

flutter run

echo.
echo App stopped. Press any key to exit...
pause >nul

