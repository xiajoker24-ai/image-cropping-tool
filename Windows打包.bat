@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo.
echo ========================================
echo   麦领批量裁剪工具 - Windows 打包
echo ========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo 未检测到 Node.js。
  echo 请先安装 Node.js 22.13 或更高版本，然后重新双击本文件。
  echo.
  pause
  exit /b 1
)

echo [1/2] 正在安装 Windows 运行依赖，请保持网络连接...
call npm ci
if errorlevel 1 (
  echo.
  echo 依赖安装失败。请检查网络后重试。
  pause
  exit /b 1
)

echo.
echo [2/2] 正在生成 Windows 应用...
set "WRANGLER_LOG_PATH=.wrangler\wrangler.log"
set "ELECTRON_MIRROR=https://npmmirror.com/mirrors/electron/"
call npx vinext build
if errorlevel 1 (
  echo.
  echo 应用构建失败，请保留此窗口中的报错信息。
  pause
  exit /b 1
)
call npx electron-builder --win dir --x64
if errorlevel 1 (
  echo.
  echo 打包失败，请保留此窗口中的报错信息。
  pause
  exit /b 1
)

echo.
echo 打包完成。
echo 请将 release\win-unpacked 整个文件夹压缩后发送给 Windows 用户。
start "" explorer "%cd%\release\win-unpacked"
pause
