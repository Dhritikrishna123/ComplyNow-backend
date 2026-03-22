#!/bin/bash

# ComplyNow Backend Startup Script

echo "======================================"
echo "Starting ComplyNow Backend Environment"
echo "======================================"

# 1. Start Database and Queue Services via Docker
echo "[1/3] Starting dependencies (PostgreSQL, MongoDB, Redis)..."
if command -v docker-compose &> /dev/null; then
    docker-compose up -d
elif command -v docker run &> /dev/null && docker compose version &> /dev/null; then
    docker compose up -d
else
    echo "⚠️ Warning: docker-compose or docker compose not found. Please ensure your databases are running manually."
fi

# 2. Wait for dependencies to initialize
echo "[2/3] Waiting for databases to initialize..."
sleep 3

# 3. Ensure local dependencies are installed
if [ ! -d "node_modules" ]; then
    echo "[*] node_modules not found. Installing packages..."
    npm install
fi

# 4. Start the Node.js Server
echo "[3/3] Booting up the ComplyNow API..."
if [ -f "package.json" ]; then
    npm start
else
    # Fallback if package.json scripts fail
    node --env-file=.env src/server.js
fi
