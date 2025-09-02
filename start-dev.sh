#!/bin/bash

# Happy Holidays Development Server Startup Script
# This script starts both the React frontend and PHP backend

echo "🚀 Starting Happy Holidays Development Servers..."
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    exit 1
fi

# Check if PHP is installed
if ! command -v php &> /dev/null; then
    echo "❌ PHP is not installed. Please install PHP first."
    exit 1
fi

# Check if MySQL is running (optional check)
if command -v mysql &> /dev/null; then
    if ! mysqladmin ping -h localhost --silent; then
        echo "⚠️  Warning: MySQL might not be running. Please start MySQL if you need the database."
    else
        echo "✅ MySQL is running"
    fi
fi

# Function to cleanup background processes
cleanup() {
    echo ""
    echo "🛑 Stopping development servers..."
    kill $FRONTEND_PID $BACKEND_PID 2>/dev/null
    exit 0
}

# Set up signal handlers
trap cleanup SIGINT SIGTERM

# Start PHP backend server
echo "🔧 Starting PHP backend server on http://localhost:8000..."
cd backend
php -S localhost:8000 > ../backend.log 2>&1 &
BACKEND_PID=$!
cd ..

# Wait a moment for backend to start
sleep 2

# Start React frontend server
echo "⚛️  Starting React frontend server on http://localhost:5173..."
npm run dev > frontend.log 2>&1 &
FRONTEND_PID=$!

echo ""
echo "✅ Development servers started successfully!"
echo ""
echo "📱 Frontend: http://localhost:5173"
echo "🔧 Backend:  http://localhost:8000"
echo "🗄️  Database: MySQL (localhost)"
echo ""
echo "📋 Available endpoints:"
echo "   GET  http://localhost:8000/api/packages/read.php"
echo "   POST http://localhost:8000/api/packages/create.php"
echo "   PUT  http://localhost:8000/api/packages/update.php"
echo "   DELETE http://localhost:8000/api/packages/delete.php"
echo ""
echo "🛑 Press Ctrl+C to stop all servers"
echo ""

# Wait for user to stop servers
wait 