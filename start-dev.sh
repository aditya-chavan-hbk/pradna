#!/bin/bash

# Start the development environment for Pradna

echo "========================================="
echo "Starting Pradna Development Environment"
echo "========================================="
echo ""

# Start Backend
echo "Starting Backend Server (Spring Boot)..."
echo "Building and running on port 8080..."
cd /Users/msadhu01/Documents/pradna/backend

# Build the backend
echo "Building backend..."
mvn clean package -DskipTests -q

# Check if build was successful
if [ -f pradna-api/target/pradna-backend-1.0.0.jar ]; then
    echo "✓ Backend build successful"
    echo "Starting backend server..."
    java -jar pradna-api/target/pradna-backend-1.0.0.jar &
    BACKEND_PID=$!
    echo "Backend PID: $BACKEND_PID"
else
    echo "✗ Backend build failed"
    exit 1
fi

# Wait for backend to start
echo "Waiting for backend to start (max 30 seconds)..."
for i in {1..30}; do
    if curl -s http://localhost:8080/api/health > /dev/null 2>&1; then
        echo "✓ Backend is running!"
        break
    fi
    echo "Waiting... ($i/30)"
    sleep 1
done

# Start Frontend
echo ""
echo "Starting Frontend Server (Vite)..."
echo "Running on port 5173..."
cd /Users/msadhu01/Documents/pradna/frontend

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "Installing frontend dependencies..."
    npm install -q
    echo "✓ Dependencies installed"
fi

# Start frontend
npm run dev &
FRONTEND_PID=$!
echo "Frontend PID: $FRONTEND_PID"

echo ""
echo "========================================="
echo "✓ Development Environment Started!"
echo "========================================="
echo ""
echo "Backend:  http://localhost:8080"
echo "Frontend: http://localhost:5173"
echo ""
echo "Press Ctrl+C to stop both servers"
echo ""

# Wait for both processes
wait $BACKEND_PID $FRONTEND_PID

