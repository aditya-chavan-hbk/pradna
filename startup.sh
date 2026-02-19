#!/bin/bash

# Kill any existing processes
pkill -9 -f "java" 2>/dev/null || true
pkill -9 -f "npm run dev" 2>/dev/null || true
sleep 2

# Start backend
echo "Starting backend..."
cd /Users/msadhu01/Documents/pradna/backend/pradna-api
java -jar target/pradna-backend-1.0.0.jar &
BACKEND_PID=$!
echo "Backend PID: $BACKEND_PID"

# Wait for backend
sleep 12

# Start frontend
echo "Starting frontend..."
cd /Users/msadhu01/Documents/pradna/frontend
npm run dev &
FRONTEND_PID=$!
echo "Frontend PID: $FRONTEND_PID"

sleep 5

echo "=========================================="
echo "✅ APPLICATION IS RUNNING"
echo "=========================================="
echo "Backend:  http://localhost:8080"
echo "Frontend: http://localhost:3000"
echo "=========================================="

# Keep processes alive
wait

