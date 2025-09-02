@echo off
REM Happy Holidays Development Server Startup Script for Windows
REM This script starts both the React frontend and PHP backend

echo 🚀 Starting Happy Holidays Development Servers...
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

REM Check if PHP is installed
php --version >nul 2>&1
if errorlevel 1 (
    echo ❌ PHP is not installed. Please install PHP first.
    pause
    exit /b 1
)

REM Check if MySQL is running (optional check)
mysqladmin ping -h localhost --silent >nul 2>&1
if errorlevel 1 (
    echo ⚠️  Warning: MySQL might not be running. Please start MySQL if you need the database.
) else (
    echo ✅ MySQL is running
)

echo.
echo 🔧 Starting PHP backend server on http://localhost:8000...
cd backend
start "PHP Backend" php -S localhost:8000
cd ..

echo ⚛️  Starting React frontend server on http://localhost:5173...
start "React Frontend" npm run dev

echo.
echo ✅ Development servers started successfully!
echo.
echo 📱 Frontend: http://localhost:5173
echo 🔧 Backend:  http://localhost:8000
echo 🗄️  Database: MySQL (localhost)
echo.
echo 📋 Available endpoints:
echo    GET  http://localhost:8000/api/packages/read.php
echo    POST http://localhost:8000/api/packages/create.php
echo    PUT  http://localhost:8000/api/packages/update.php
echo    DELETE http://localhost:8000/api/packages/delete.php
echo.
echo 🛑 Close the terminal windows to stop the servers
echo.
pause 