@echo off
title Shutdown Options
color 0A

:Menu
echo =========================
echo   Shutdown & Restart Menu
echo =========================
echo 1. Shutdown Immediately
echo 2. Shutdown with Timer
echo 3. Restart Immediately
echo 4. Restart with Timer
echo 5. Exit
echo =========================
set /p choice=Choose an option (1-5): 

if "%choice%"=="1" goto ShutdownNow
if "%choice%"=="2" goto ShutdownTimer
if "%choice%"=="3" goto RestartNow
if "%choice%"=="4" goto RestartTimer
if "%choice%"=="5" exit
echo Invalid choice! Please try again.
pause
cls
goto Menu

:ShutdownNow
echo Shutting down immediately...
shutdown /s /t 0
goto End

:ShutdownTimer
set /p timer=Enter time in seconds before shutdown: 
echo Shutting down in %timer% seconds...
shutdown /s /t %timer%
goto End

:RestartNow
echo Restarting immediately...
shutdown /r /t 0
goto End

:RestartTimer
set /p timer=Enter time in seconds before restart: 
echo Restarting in %timer% seconds...
shutdown /r /t %timer%
goto End

:End
echo Operation scheduled. Press any key to exit...
pause >nul
exit
