@echo off
setlocal
title XREAL Air virtual multi-screen

rem ============================================================
rem  XREAL Air virtual multi-screen launcher (native release)
rem
rem  Double-clicking this file opens the layout selection window:
rem  screen count, arrangement, resolution, gap, mapping, zoom range
rem  and anti-shake. Settings are saved to the ini beside this file.
rem
rem  Scripted usage bypasses the window with layout flags:
rem    --layout single | dual | triple-arc
rem    --count 1..3 --shape arc|flat --resolution 1920x1080
rem    --no-window
rem
rem  Hotkeys while running:
rem    Alt + Wheel        zoom the band around view centre
rem    Alt + Middle-Click re-centre (same as Home)
rem    Ctrl + Esc         exit session (Esc stays with apps)
rem
rem  Keep this file ASCII-only; all paths derive from %~dp0.
rem ============================================================

set "ROOT=%~dp0"
set "EXE=%ROOT%src\XrealAir.Vdd\bin\XrealDesk.exe"

if not exist "%EXE%" (
    echo [ERROR] not found: %EXE%
    echo Extract the complete release package before running this launcher.
    if not "%NO_PAUSE%"=="1" pause
    exit /b 1
)

"%EXE%" %*
set "RC=%ERRORLEVEL%"
echo.
if "%RC%"=="7" (
    echo Another session is already running. Close it first.
) else (
    echo exit code = %RC%
)
if not "%NO_PAUSE%"=="1" pause
exit /b %RC%
