@echo off
setlocal EnableExtensions
cd /d "%~dp0"

set "PORT=5173"

echo ============================================================
echo   201-tracker - local server
echo ============================================================
echo.

where node >nul 2>nul
if errorlevel 1 (
    echo Node.js is not installed or not on PATH.
    echo Install it from https://nodejs.org, then run this again.
    echo.
    pause
    exit /b 1
)

set "IP="
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4 Address"') do if not defined IP set "IP=%%a"
set "IP=%IP: =%"

echo Open on this PC:     http://localhost:%PORT%/
if defined IP echo Open on other PCs:  http://%IP%:%PORT%/
echo.
echo Keep this window open - closing it stops the server.
echo ------------------------------------------------------------
echo.

if exist package.json (
    echo Project source found - starting the dev server...
    if not exist node_modules call npm install
    call npm run dev -- --host 0.0.0.0
) else (
    echo No package.json - serving the compiled files in this folder...
    npx --yes serve -l %PORT% -s .
)

echo.
echo Server stopped.
pause