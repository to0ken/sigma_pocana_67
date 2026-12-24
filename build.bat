@echo off
setlocal
cd /d "%~dp0"

where cl >nul 2>nul
if %errorlevel%==0 (
    echo [*] MSVC detected, building...
    cl /nologo /std:c++17 /O2 /EHsc /utf-8 sigma_pocana_67.cpp ^
       /Fe:sigma_pocana_67.exe /link wlanapi.lib advapi32.lib netapi32.lib
    if errorlevel 1 goto fail
    goto ok
)

where g++ >nul 2>nul
if %errorlevel%==0 (
    echo [*] MinGW detected, building...
    g++ -std=c++17 -O2 -static -o sigma_pocana_67.exe sigma_pocana_67.cpp ^
        -lwlanapi -ladvapi32 -lnetapi32
    if errorlevel 1 goto fail
    goto ok
)

echo [!] neither cl nor g++ found in PATH
echo     install Visual Studio Build Tools or MinGW-w64
exit /b 1

:ok
echo.
echo [+] built: sigma_pocana_67.exe
echo     run it with run.bat or directly
exit /b 0

:fail
echo.
echo [-] build failed
exit /b 1