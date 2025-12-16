#!/bin/bash

# Database Migration Platform - Startup Script

echo "🚀 Database Migration Platform - Starting..."
echo "=============================================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js v14 or higher."
    exit 1
fi

echo "✅ Node.js version: $(node --version)"
echo ""

# Navigate to backend directory
cd "$(dirname "$0")/backend"

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
    if [ $? -ne 0 ]; then
        echo "❌ Failed to install dependencies"
        exit 1
    fi
    echo "✅ Dependencies installed successfully"
    echo ""
fi

# Check if .env exists, if not copy from template
if [ ! -f ".env" ]; then
    if [ -f ".env.template" ]; then
        echo "📝 Creating .env file from template..."
        cp .env.template .env
        echo "✅ .env file created. Please edit it with your configuration."
        echo ""
    fi
fi

# Start the server
echo "🌐 Starting server..."
echo "=============================================="
echo "Server will be available at: http://localhost:3000"
echo "Press Ctrl+C to stop the server"
echo "=============================================="
echo ""

node server.js