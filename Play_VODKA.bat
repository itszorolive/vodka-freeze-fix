@echo off
title VODKA helper
rem based on the idea of its_zorolive's Play_VODKA.bat (personal use)

set "DIR=%LOCALAPPDATA%\VODKA"
set "STATE=%TEMP%\vodka_oldplan.txt"
set HIGH=8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c

if not exist "%DIR%\vodka-launcher.exe" (
    echo cant find vodka-launcher.exe in %DIR%
    pause
    exit /b
)

rem clean up if the PC shut down last time
call :restore

set OLDPLAN=
for /f "tokens=4" %%G in ('powercfg /getactivescheme') do set OLDPLAN=%%G
if /i "%OLDPLAN%"=="%HIGH%" set OLDPLAN=
if defined OLDPLAN (
    >"%STATE%" echo %OLDPLAN%
    powercfg /setactive %HIGH%
)

rem hidden watcher: restores settings if this window is closed
powershell -NoProfile -Command "$p=(Get-CimInstance Win32_Process -Filter ('ProcessId='+$PID)).ParentProcessId; Start-Process powershell -WindowStyle Hidden -ArgumentList ('-NoProfile -Command Wait-Process -Id '+$p+'; powercfg /setactive %OLDPLAN%; Remove-Item $env:TEMP\vodka_oldplan.txt; foreach($x in Get-Process vodka-launcher,vodka -ErrorAction SilentlyContinue){$x.PriorityClass=32}')"

set LARP_DEFER_LISTS=0
start "" /d "%DIR%" "%DIR%\vodka-launcher.exe"
echo running. closing this window puts your settings back.

:check
timeout /t 5 /nobreak >nul
powershell -NoProfile -Command "foreach($x in Get-Process vodka-launcher,vodka -ErrorAction SilentlyContinue){$x.PriorityClass='AboveNormal'}"
tasklist | findstr /i /b "vodka-launcher.exe vodka.exe" >nul && goto check

call :restore
exit /b

:restore
if not exist "%STATE%" exit /b
set /p SAVED=<"%STATE%"
powercfg /setactive %SAVED%
del "%STATE%"
exit /b
