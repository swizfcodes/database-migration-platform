@echo off
REM Database Migration Platform - Windows Startup Script

echo.
echo ========================================
echo  Database Migration Platform - Starting
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not installed. Please install Node.js v14 or higher.
    pause
    exit /b 1
)

echo [OK] Node.js version:
node --version
echo.

REM Navigate to backend directory
cd /d "%~dp0backend"

REM Check if node_modules exists
if not exist "node_modules\" (
    echo [INFO] Installing dependencies...
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo [ERROR] Failed to install dependencies
        pause
        exit /b 1
    )
    echo [OK] Dependencies installed successfully
    echo.
)

REM Check if .env exists, if not copy from template
if not exist ".env" (
    if exist ".env.template" (
        echo [INFO] Creating .env file from template...
        copy ".env.template" ".env"
        echo [OK] .env file created. Please edit it with your configuration.
        echo.
    )
)

REM Start the server
echo ========================================
echo  Starting server...
echo ========================================
echo  Server will be available at:
echo  http://localhost:3000
echo.
echo  Press Ctrl+C to stop the server
echo ========================================
echo.

node server.js

pause