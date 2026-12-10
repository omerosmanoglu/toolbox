@echo off
setlocal EnableExtensions
title NSSM - Service Removal

set "NSSM=%~dp0nssm.exe"

echo ============================================================
echo             NSSM - REMOVE WINDOWS SERVICE
echo ============================================================
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo ERROR: Run this BAT file as Administrator.
    echo Right-click it and select "Run as administrator".
    echo.
    pause
    exit /b 1
)

if not exist "%NSSM%" (
    echo ERROR: nssm.exe was not found next to this BAT file.
    echo Expected: "%NSSM%"
    echo.
    pause
    exit /b 1
)

set "SERVICE="
set /p "SERVICE=Enter the service name to remove (example: DomainTescil): "
if not defined SERVICE goto :missing

echo.
sc query "%SERVICE%" >nul 2>&1
if errorlevel 1 (
    echo Service "%SERVICE%" was not found. Nothing to remove.
    echo.
    pause
    exit /b 0
)

echo The following service will be stopped and removed:
echo   %SERVICE%
echo.
choice /c YN /n /m "Are you sure? (Y=Yes / N=No): "
if errorlevel 2 goto :cancel

echo.
echo [1/3] Stopping service...
"%NSSM%" stop "%SERVICE%"
echo.

echo [2/3] Removing service...
"%NSSM%" remove "%SERVICE%" confirm
if errorlevel 1 (
    echo.
    echo ERROR: NSSM could not remove the service.
    echo Check the service name and permissions.
    pause
    exit /b 1
)

echo.
echo [3/3] Verifying removal...
sc query "%SERVICE%" >nul 2>&1
if errorlevel 1 (
    echo SUCCESS: Service "%SERVICE%" has been removed.
    echo The EXE and its data files have NOT been deleted.
) else (
    echo WARNING: The service still appears to exist.
    sc query "%SERVICE%"
)

echo.
pause
exit /b 0

:missing
echo.
echo Service name cannot be empty.
pause
exit /b 1

:cancel
echo.
echo Operation cancelled. No changes were made.
pause
exit /b 0
