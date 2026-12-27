@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo  Lettuce AI ^| Full Stack Startup
echo ==========================================

:: Install workspace deps if missing
if not exist "node_modules" (
    echo [!] Installing workspace dependencies...
    pnpm install
)

echo.
echo [1/3] Starting FastAPI backend on port 8000...
start "Lettuce-Backend" cmd /k "cd /d "%~dp0" && pnpm dev:backend"

echo [2/3] Starting Next.js web server on port 3000 (LAN-accessible)...
start "Lettuce-Web" cmd /k "cd /d "%~dp0" && pnpm dev:web"

echo [3/3] Waiting 4 s for servers to initialise...
timeout /t 4 /nobreak >nul

echo Starting Expo mobile bundler...
set EXPO_NO_TELEMETRY=1
pnpm dev:mobile
