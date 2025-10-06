@echo off
echo Starting Number System Converter Flutter App...
echo.

REM Check if Flutter is installed
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Flutter is not installed or not in PATH
    echo Please install Flutter from https://flutter.dev/docs/get-started/install
    pause
    exit /b 1
)

echo Flutter found! Getting dependencies...
flutter pub get

echo.
echo Starting the app...
echo Press Ctrl+C to stop the app
echo.

flutter run
