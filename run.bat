@echo off
cd /d "%~dp0"
if not exist sigma_pocana_67.exe (
    echo [!] sigma_pocana_67.exe not found, building...
    call build.bat
    if not exist sigma_pocana_67.exe (
        pause
        exit /b 1
    )
)
sigma_pocana_67.exe
pause