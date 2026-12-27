@echo off
cd /d "%~dp0"

echo ==========================================
echo  Lettuce AI | Expo/React Native  Mobile App
echo ==========================================

if not exist "node_modules" (
    echo [!] Root node_modules not found. Installing workspace dependencies...
    pnpm install
)

cd apps\mobile

if not exist ".env.local" (
    echo PYTHON_API_URL=http://127.0.0.1:8000 > .env.local
    echo [OK] Created .env.local
)

echo Starting Mobile Dev Server...
pnpm dev
pause
