@echo off
set "target=%~1"
set "dest=%~2"

if "%target%"=="" (
    echo Usage: %~nx0 ^<path^> ^<dest^>
    exit /b 1
)

if "%dest%"=="" (
    echo Usage: %~nx0 ^<path^> ^<dest^>
    exit /b 1
)

:loop
move /y "%target%" "%dest%" >nul 2>&1
if exist "%target%" (
    timeout /t 1 /nobreak >nul
    goto loop
)

del /f /q "%~f0"
