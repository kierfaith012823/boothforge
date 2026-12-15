@echo off
setlocal
cd /d "%~dp0"
title BoothForge Windows Installer Builder

echo ==========================================
echo       BoothForge Windows Installer
echo ==========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo ERROR: Node.js was not found.
  echo Install the Node.js LTS version from https://nodejs.org/ and run this file again.
  echo.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo ERROR: npm was not found. Reinstall Node.js LTS with npm included.
  echo.
  pause
  exit /b 1
)

echo Node.js version:
node --version
echo npm version:
npm --version
echo.

echo [1/2] Installing project dependencies...
call npm install
if errorlevel 1 (
  echo.
  echo ERROR: Dependency installation failed. Check your internet connection and try again.
  pause
  exit /b 1
)

echo.
echo [2/2] Building the Windows x64 installer...
call npm run dist:win
if errorlevel 1 (
  echo.
  echo ERROR: Installer build failed. Review the messages above.
  pause
  exit /b 1
)

echo.
echo SUCCESS! Check the release folder for BoothForge-Setup-1.0.0.exe.
echo Output folder: %CD%\release
if exist "%CD%\release" start "" explorer "%CD%\release"
pause
endlocal
