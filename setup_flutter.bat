@echo off
echo ========================================
echo    Flutter Environment Setup Script
echo ========================================
echo.

REM Check if Flutter is already installed
flutter --version >nul 2>&1
if %errorlevel% equ 0 (
    echo Flutter is already installed!
    flutter --version
    echo.
    echo Running Flutter Doctor...
    flutter doctor
    goto :end
)

echo Flutter is not installed or not in PATH.
echo.
echo Please follow these steps:
echo.
echo 1. Download Flutter SDK from: https://flutter.dev/docs/get-started/install/windows
echo 2. Extract to C:\flutter (or your preferred location)
echo 3. Add to PATH environment variable:
echo    - FLUTTER_ROOT = C:\flutter
echo    - Add to PATH: %%FLUTTER_ROOT%%\bin
echo.
echo 4. Restart your command prompt
echo 5. Run this script again
echo.
echo Alternative: Use the web version (web_converter.html) which works immediately!
echo.

:end
echo.
echo Press any key to exit...
pause >nul
