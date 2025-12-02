@echo off
REM Quick setup script for AI-Kanban project (Windows)
REM Run from Command Prompt or PowerShell

echo.
echo 🚀 AI-Kanban Setup Script (Windows)
echo ===================================
echo.

REM Check for Git
where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Git not found! Please install from https://git-scm.com/download/win
    pause
    exit /b 1
)
echo ✅ Git found

REM Check for Node
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Node.js not found! Please install from https://nodejs.org/
    pause
    exit /b 1
)
echo ✅ Node.js found

REM Check for npm
where npm >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ npm not found! Reinstall Node.js
    pause
    exit /b 1
)
echo ✅ npm found

echo.
echo 📂 Setting up project directory...

REM Create projects folder
if not exist "%USERPROFILE%\Documents\Cursor-Projects" mkdir "%USERPROFILE%\Documents\Cursor-Projects"
cd /d "%USERPROFILE%\Documents\Cursor-Projects"

REM Clone or update repository
if exist "AI-Kanban" (
    echo 📂 AI-Kanban folder exists, pulling latest...
    cd AI-Kanban
    git pull
) else (
    echo 📥 Cloning AI-Kanban repository...
    git clone https://github.com/kleiser135/Kanban-AI.git AI-Kanban
    cd AI-Kanban
)

echo.
echo 📦 Installing dependencies...
call npm install

REM Setup environment
if not exist ".env" (
    echo.
    echo 📝 Creating .env file...
    copy .env.example .env
    echo ⚠️  Please edit .env with your database password!
)

echo.
echo ===================================
echo ✅ Dependencies installed!
echo.
echo 📋 NEXT STEPS:
echo.
echo 1. Create PostgreSQL database:
echo    - Open pgAdmin or psql
echo    - Run: CREATE DATABASE ai_kanban;
echo.
echo 2. Edit .env file:
echo    - Update DATABASE_URL with your password
echo    - Set JWT_SECRET and NEXTAUTH_SECRET
echo.
echo 3. Run database setup:
echo    npx prisma migrate dev
echo    npx prisma db seed
echo.
echo 4. Start the server:
echo    npm run dev
echo.
echo 5. Open browser:
echo    http://localhost:3000/kanban
echo.
echo ===================================
pause
