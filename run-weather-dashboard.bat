@echo off
cd /d %~dp0
echo Starting Weather Dashboard setup...

where node >nul 2>&1
if errorlevel 1 (
  echo Node.js is not installed or not available on PATH.
  echo Please install Node.js from https://nodejs.org/ and retry.
  pause
  exit /b 1
)

if not exist package.json (
  echo package.json not found in %cd%.
  pause
  exit /b 1
)

if not exist node_modules (
  echo Installing dependencies...
  npm install
  if errorlevel 1 (
    echo npm install failed.
    pause
    exit /b 1
  )
) else (
  echo Dependencies already installed.
)

echo Launching development server...
start "Vite Dev Server" cmd /k "npm run dev"
timeout /t 3 /nobreak >nul
start "" "http://localhost:5173"
exit /b 0
