#!/bin/bash

echo "======================================"
echo "🚀 Starting Pradna Application"
echo "======================================"
echo ""

# Start Backend
echo "📦 Starting Backend (Spring Boot)..."
echo "Port: 8080"
cd /Users/msadhu01/Documents/pradna/backend/pradna-api
mvn spring-boot:run -DskipTests &
BACKEND_PID=$!
echo "Backend PID: $BACKEND_PID"
sleep 3

# Start Frontend
echo ""
echo "⚡ Starting Frontend (Vite)..."
echo "Port: 5173"
cd /Users/msadhu01/Documents/pradna/frontend
npm run dev &
FRONTEND_PID=$!
echo "Frontend PID: $FRONTEND_PID"
sleep 3

echo ""
echo "======================================"
echo "✅ Application Started!"
echo "======================================"
echo ""
echo "📱 Frontend: http://localhost:5173"
echo "🔌 Backend: http://localhost:8080"
echo ""
echo "Press Ctrl+C to stop the application"
echo "======================================"

# Wait for processes
wait

