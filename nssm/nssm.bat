@echo off
setlocal EnableExtensions
title NSSM - Service Setup

set "NSSM=%~dp0nssm.exe"

echo ============================================================
echo             NSSM - SERVICE SETUP
echo ============================================================
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo ERROR: Run this BAT file as Administrator.
    pause
    exit /b 1
)

if not exist "%NSSM%" (
    echo ERROR: nssm.exe was not found next to this BAT file.
    echo Expected: "%NSSM%"
    pause
    exit /b 1
)

set "SERVICE="
set /p "SERVICE=Service name (example: DomainTescil): "
if not defined SERVICE goto :missing

set "DISPLAY="
set /p "DISPLAY=Display name [default: %SERVICE%]: "
if not defined DISPLAY set "DISPLAY=%SERVICE%"

set "DESC="
set /p "DESC=Description (optional): "

echo.
set "EXE="
set /p "EXE=Full path to EXE: "
if not defined EXE goto :missing
if not exist "%EXE%" (
    echo ERROR: EXE file not found: "%EXE%"
    pause
    exit /b 1
)

for %%I in ("%EXE%") do set "DEFAULTDIR=%%~dpI"
set "WORKDIR="
set /p "WORKDIR=Working folder [default: %DEFAULTDIR%]: "
if not defined WORKDIR set "WORKDIR=%DEFAULTDIR%"
if not exist "%WORKDIR%\" (
    echo ERROR: Working folder not found: "%WORKDIR%"
    pause
    exit /b 1
)

set "ARGS="
set /p "ARGS=EXE arguments (leave blank if none): "

echo.
echo Startup type:
echo   1 - Automatic (starts with Windows)
echo   2 - Manual
set "STARTCHOICE="
set /p "STARTCHOICE=Select [1]: "
if not defined STARTCHOICE set "STARTCHOICE=1"
if "%STARTCHOICE%"=="1" (
    set "STARTTYPE=SERVICE_AUTO_START"
) else if "%STARTCHOICE%"=="2" (
    set "STARTTYPE=SERVICE_DEMAND_START"
) else (
    echo Invalid selection.
    pause
    exit /b 1
)

echo.
echo ============================================================
echo Service name : %SERVICE%
echo Display name : %DISPLAY%
echo EXE          : %EXE%
echo Working dir  : %WORKDIR%
echo Arguments    : %ARGS%
echo Startup      : %STARTCHOICE%
echo ============================================================
echo.

sc query "%SERVICE%" >nul 2>&1
if not errorlevel 1 (
    echo This service already exists. Its settings will be updated.
    choice /c YN /n /m "Continue? (Y/N): "
    if errorlevel 2 goto :cancel
    "%NSSM%" stop "%SERVICE%" >nul 2>&1
    "%NSSM%" set "%SERVICE%" Application "%EXE%"
    if errorlevel 1 goto :failed
    "%NSSM%" set "%SERVICE%" AppDirectory "%WORKDIR%"
    "%NSSM%" set "%SERVICE%" AppParameters "%ARGS%"
) else (
    if defined ARGS (
        "%NSSM%" install "%SERVICE%" "%EXE%" %ARGS%
    ) else (
        "%NSSM%" install "%SERVICE%" "%EXE%"
    )
    if errorlevel 1 goto :failed
    "%NSSM%" set "%SERVICE%" AppDirectory "%WORKDIR%"
)

"%NSSM%" set "%SERVICE%" DisplayName "%DISPLAY%"
"%NSSM%" set "%SERVICE%" Description "%DESC%"
"%NSSM%" set "%SERVICE%" Start "%STARTTYPE%"
"%NSSM%" set "%SERVICE%" AppExit Default Restart
"%NSSM%" set "%SERVICE%" AppRestartDelay 5000
"%NSSM%" set "%SERVICE%" AppNoConsole 1

echo.
echo Service settings completed.
choice /c YN /n /m "Start service now? (Y/N): "
if errorlevel 2 goto :done

"%NSSM%" start "%SERVICE%"
if errorlevel 1 (
    echo Service start failed. Check the output below.
    sc query "%SERVICE%"
    pause
    exit /b 1
)

echo.
sc query "%SERVICE%"
echo.
echo Check the application's own log file to confirm it is running.
goto :done

:missing
echo.
echo This field is required.
pause
exit /b 1

:failed
echo.
echo ERROR: NSSM operation failed. Review the message above.
pause
exit /b 1

:cancel
echo Operation cancelled.
goto :done

:done
echo.
pause
endlocal
