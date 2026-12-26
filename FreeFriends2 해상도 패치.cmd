@echo off
setlocal
cd /d "%~dp0" || exit /b 1
if not exist ".\FreeFriends2.exe" exit /b 1
if /i not "%~1"=="--minimized" (
    start "Free Friends 2 - Launcher" /min "%ComSpec%" /d /c ""%~f0" --minimized"
    exit /b
)

tasklist /fi "IMAGENAME eq FreeFriends2.exe" /nh | find /i "FreeFriends2.exe" >nul
if not errorlevel 1 (
    exit /b 1
)

echo Keep this window open until the game exits.
start "" /wait ".\FreeFriends2.exe" -screen-fullscreen 0 -screen-width 1360 -screen-height 1020

set "key=HKCU\Software\Mangagamer\Free Friends 2"
reg delete "%key%" /v "Screenmanager Resolution Width_h182942802" /f
reg delete "%key%" /v "Screenmanager Resolution Height_h2627697771" /f
reg delete "%key%" /v "Screenmanager Is Fullscreen mode_h3981298716" /f
