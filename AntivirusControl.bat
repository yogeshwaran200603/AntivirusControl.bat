@echo off
title Antivirus Control Tool
color 0A
mode con: cols=70 lines=25

:MAIN_MENU
cls
echo ========================================
echo        ANTIVIRUS CONTROL TOOL
echo ========================================
echo.
echo    Current Status: Checking...
echo.
echo ========================================
echo.
echo    Enable Antivirus  : Press 1
echo    Disable Antivirus : Press 2
echo    Check Status      : Press 3
echo    Exit              : Press X
echo.
echo ========================================
echo.
set /p choice="Enter your choice (1, 2, 3, or X): "

if "%choice%"=="1" goto ENABLE_ANTIVIRUS
if "%choice%"=="2" goto DISABLE_ANTIVIRUS
if "%choice%"=="3" goto CHECK_STATUS
if "%choice%"=="x" goto EXIT
if "%choice%"=="X" goto EXIT
goto INVALID_CHOICE

:ENABLE_ANTIVIRUS
cls
echo ========================================
echo        ENABLING ANTIVIRUS...
echo ========================================
echo.
echo Please wait while we enable Windows Defender...
echo.
powershell -Command "Start-Process PowerShell -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command ""Set-MpPreference -DisableRealtimeMonitoring `$false; Set-MpPreference -DisableBehaviorMonitoring `$false; Start-Service WinDefend; Write-Host \"ANTIVIRUS ENABLED SUCCESSFULLY\" -ForegroundColor Green""' -Verb RunAs"
echo.
echo ========================================
echo     ANTIVIRUS ENABLED SUCCESSFULLY
echo ========================================
echo.
pause
goto MAIN_MENU

:DISABLE_ANTIVIRUS
cls
echo ========================================
echo        WARNING - SECURITY ALERT
echo ========================================
echo.
echo DISABLING ANTIVIRUS MAKES YOUR SYSTEM VULNERABLE!
echo.
echo Only disable for:
echo - Software installation
echo - Troubleshooting
echo - Testing purposes
echo.
echo RE-ENABLE ANTIVIRUS IMMEDIATELY AFTER!
echo.
set /p confirm="Are you sure? (Type YES to continue): "
if not "%confirm%"=="YES" (
    if not "%confirm%"=="yes" (
        echo.
        echo Operation cancelled.
        timeout /t 2 >nul
        goto MAIN_MENU
    )
)

cls
echo ========================================
echo        DISABLING ANTIVIRUS...
echo ========================================
echo.
echo Please wait while we disable Windows Defender...
echo.
powershell -Command "Start-Process PowerShell -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command ""Set-MpPreference -DisableRealtimeMonitoring `$true; Set-MpPreference -DisableBehaviorMonitoring `$true; Stop-Service WinDefend -Force; Write-Host \"ANTIVIRUS DISABLED SUCCESSFULLY\" -ForegroundColor Yellow""' -Verb RunAs"
echo.
echo ========================================
echo     ANTIVIRUS DISABLED SUCCESSFULLY
echo ========================================
echo.
echo WARNING: Your system is now vulnerable!
echo Please re-enable antivirus soon.
echo.
pause
goto MAIN_MENU

:CHECK_STATUS
cls
echo ========================================
echo        ANTIVIRUS STATUS CHECK
echo ========================================
echo.
echo Checking Windows Defender status...
echo.
powershell -Command "`$status = Get-Service WinDefend -ErrorAction SilentlyContinue; `$realtime = (Get-MpPreference -ErrorAction SilentlyContinue).DisableRealtimeMonitoring; if (`$status.Status -eq 'Running' -and `$realtime -eq `$false) { Write-Host 'Status: ENABLED' -ForegroundColor Green; Write-Host 'Real-time Protection: ON' -ForegroundColor Green } else { Write-Host 'Status: DISABLED' -ForegroundColor Red; Write-Host 'Real-time Protection: OFF' -ForegroundColor Red }"
echo.
pause
goto MAIN_MENU

:INVALID_CHOICE
echo.
echo Invalid choice! Please enter 1, 2, 3, or X
timeout /t 2 >nul
goto MAIN_MENU

:EXIT
cls
echo ========================================
echo            THANK YOU
echo ========================================
echo.
echo Exiting Antivirus Control Tool...
echo.
timeout /t 2 >nul
exit