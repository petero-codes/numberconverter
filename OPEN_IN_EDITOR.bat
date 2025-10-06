@echo off
echo Opening Flutter Number System Converter in your default editor...
echo.

REM Try to open with VS Code/Cursor
code "C:\Users\Admin\FlutterProjects\number_system_converter" 2>nul
if %errorlevel% equ 0 (
    echo Opened in VS Code/Cursor successfully!
    goto :end
)

REM Try to open with Android Studio
start "" "C:\Users\Admin\FlutterProjects\number_system_converter" 2>nul
if %errorlevel% equ 0 (
    echo Opened in file explorer. You can now drag the folder into your editor.
    goto :end
)

echo Could not automatically open in editor.
echo Please manually open: C:\Users\Admin\FlutterProjects\number_system_converter
echo.

:end
pause

