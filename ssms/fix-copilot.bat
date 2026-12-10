@echo off
setlocal EnableDelayedExpansion

echo.
echo ============================================
echo   SSMS GitHub Copilot Cache Fix Tool
echo ============================================
echo.

taskkill /F /IM Ssms.exe >nul 2>&1

for /f "tokens=1-4 delims=/.- " %%a in ("%date%") do (
    set D1=%%a
    set D2=%%b
    set D3=%%c
)

set TS=%DATE:~-4%%DATE:~3,2%%DATE:~0,2%_%TIME:~0,2%%TIME:~3,2%
set TS=%TS: =0%

echo Timestamp: %TS%
echo.

REM ----------------------------------------------------
REM TEMP LOGS
REM ----------------------------------------------------

if exist "%TEMP%\VSGitHubCopilotLogs" (
    echo Renaming VSGitHubCopilotLogs...
    ren "%TEMP%\VSGitHubCopilotLogs" "VSGitHubCopilotLogs_%TS%"
)

REM ----------------------------------------------------
REM LOCALAPPDATA\ssmscopilot
REM ----------------------------------------------------

if exist "%LOCALAPPDATA%\ssmscopilot" (
    echo Renaming ssmscopilot...
    ren "%LOCALAPPDATA%\ssmscopilot" "ssmscopilot_%TS%"
)

REM ----------------------------------------------------
REM FIND SSMS PROFILE
REM ----------------------------------------------------

for /d %%D in ("%LOCALAPPDATA%\Microsoft\SSMS\22.0_*") do (

    echo.
    echo Found SSMS Profile:
    echo %%D

    if exist "%%D\SSMSGitHubCopilot" (
        echo Renaming SSMSGitHubCopilot...
        ren "%%D\SSMSGitHubCopilot" "SSMSGitHubCopilot_%TS%"
    )

    if exist "%%D\ComponentModelCache" (
        echo Renaming ComponentModelCache...
        ren "%%D\ComponentModelCache" "ComponentModelCache_%TS%"
    )
)

echo.
echo ============================================
echo Completed
echo ============================================
echo.
echo Next Steps:
echo 1. Start SSMS
echo 2. Open Copilot
echo 3. Sign out from GitHub account
echo 4. Sign in again
echo.
pause