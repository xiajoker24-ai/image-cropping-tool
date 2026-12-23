@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo.
echo ========================================
echo   Mailing Batch Crop Tool - Windows Build
echo ========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js was not found.
  echo Install Node.js 22.13 or later, then run this file again.
  pause
  exit /b 1
)

echo [1/2] Installing Windows dependencies. Keep the network connected...
call npm ci
if errorlevel 1 (
  echo.
  echo Dependency installation failed. Check the network and try again.
  pause
  exit /b 1
)

echo.
echo [2/2] Building the Windows application...
set "WRANGLER_LOG_PATH=.wrangler\wrangler.log"
set "ELECTRON_MIRROR=https://npmmirror.com/mirrors/electron/"
call npx vinext build
if errorlevel 1 (
  echo.
  echo Application build failed. Keep this window open and send the error message.
  pause
  exit /b 1
)
call npx electron-builder --win dir --x64
if errorlevel 1 (
  echo.
  echo Build failed. Keep this window open and send the error message.
  pause
  exit /b 1
)

echo.
echo Build complete.
echo Zip the entire release\win-unpacked folder before sending it to users.
start "" explorer "%cd%\release\win-unpacked"
pause
