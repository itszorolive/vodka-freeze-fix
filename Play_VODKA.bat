@echo off
title VODKA helper - its_zorolive

rem VODKA launcher helper v1.2
rem made by its_zorolive
rem insta: instagram.com/its_zorolive
rem yt: youtube.com/@its_zorolive
rem
rem (c) 2026 its_zorolive, all rights reserved.
rem free to use and share for personal use, keep this header + credits.
rem only edit the settings below. dont repost it as yours or sell it.
rem no warranty, use at your own risk. not affiliated with VODKA devs.

rem ---- settings, 1 = on, 0 = off ----
set FREEZE_FIX=1
set HIGH_POWER_PLAN=1
set SET_PRIORITY=1
rem game process name without .exe, leave empty if you dont know it
set GAME_PROC=
set PERSIST=0
rem ---- end settings ----

set HANDLE=its_zorolive
set "FOLDER=%LOCALAPPDATA%\VODKA"
set EXE=vodka-launcher.exe

findstr /i /c:"instagram.com/%HANDLE%" "%~f0" >nul || goto bad
findstr /i /c:"youtube.com/@%HANDLE%" "%~f0" >nul || goto bad
goto ok

:bad
echo this file was edited, get the original from @%HANDLE%
pause
exit /b

:ok
cls
echo ------------------------------------------
echo   VODKA helper by its_zorolive
echo   insta: instagram.com/its_zorolive
echo   yt: youtube.com/@its_zorolive
echo   i just play games, follow + support me :)
echo ------------------------------------------
echo.

if not exist "%FOLDER%\%EXE%" (
    echo cant find %EXE% in %FOLDER%
    dir /b "%FOLDER%\*.exe"
    pause
    exit /b
)

set "STATE=%TEMP%\vodka_oldplan.txt"
rem restore the old plan if the PC shut down last time
if exist "%STATE%" for /f "usebackq" %%G in ("%STATE%") do powercfg /setactive %%G >nul 2>&1
del "%STATE%" >nul 2>&1

if "%HIGH_POWER_PLAN%"=="1" (
    for /f "tokens=4" %%G in ('powercfg /getactivescheme') do set OLDPLAN=%%G
    powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c >nul 2>&1 || set OLDPLAN=
)

if "%FREEZE_FIX%"=="1" (
    set LARP_DEFER_LISTS=0
    if "%PERSIST%"=="1" setx LARP_DEFER_LISTS 0 >nul
    echo freeze fix on
)

if defined OLDPLAN >"%STATE%" echo %OLDPLAN%
set "NAMES=vodka-launcher,vodka"
if defined GAME_PROC set "NAMES=%NAMES%,%GAME_PROC%"
set "UNDO=Remove-Item $env:TEMP\vodka_oldplan.txt"
if defined OLDPLAN set "UNDO=%UNDO%; powercfg /setactive %OLDPLAN%"
if "%PERSIST%"=="1" set "UNDO=%UNDO%; reg delete HKCU\Environment /v LARP_DEFER_LISTS /f"
if "%SET_PRIORITY%"=="1" set "UNDO=%UNDO%; foreach($x in Get-Process %NAMES% -ErrorAction SilentlyContinue){$x.PriorityClass=32}"

rem hidden watcher: puts things back if this window is closed
powershell -NoProfile -Command "$p=(Get-CimInstance Win32_Process -Filter ('ProcessId='+$PID)).ParentProcessId; Start-Process powershell -WindowStyle Hidden -ArgumentList ('-NoProfile -Command Wait-Process -Id '+$p+'; '+$env:UNDO)"

echo starting launcher...
start "" "%FOLDER%\%EXE%"
timeout /t 5 /nobreak >nul
echo running, keep this window open while you play

set TICK=0
:check
timeout /t 3 /nobreak >nul
set /a TICK+=1
if %TICK%==5 call :prio
if %TICK%==20 call :prio
tasklist /fi "imagename eq %EXE%" 2>nul | find /i "%EXE%" >nul
if not errorlevel 1 goto check

echo launcher closed, putting things back
if defined OLDPLAN powercfg /setactive %OLDPLAN% >nul 2>&1
if "%PERSIST%"=="1" reg delete "HKCU\Environment" /v LARP_DEFER_LISTS /f >nul 2>&1
del "%STATE%" >nul 2>&1
echo done. follow @%HANDLE% on insta and yt
timeout /t 3 >nul
exit /b

:prio
if not "%SET_PRIORITY%"=="1" exit /b
powershell -NoProfile -Command "foreach($n in '%EXE:.exe=%','%GAME_PROC%'){ if($n){ Get-Process -Name $n -ErrorAction SilentlyContinue | %% { try{ $_.PriorityClass='High' }catch{} } } }" >nul 2>&1
exit /b
