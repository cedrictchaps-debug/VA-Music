@echo off
echo  ============================================
echo   VANISTER ENAMA - Installation
echo  ============================================
echo.

where node >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo  Installez Node.js : https://nodejs.org
    pause
    exit /b 1
)

if not exist .env.local (
    mkdir db
    echo DATABASE_URL="file:./db/vanister.db" > .env.local
    echo ADMIN_PASSWORD="vanister2024" >> .env.local
)

echo  Installation des dependances...
call npm install --legacy-peer-deps
call npx prisma generate
call npx prisma db push

echo.
echo  ✅ Termine ! Tapez : npm run dev
echo  Ouvrez : http://localhost:3000
pause
