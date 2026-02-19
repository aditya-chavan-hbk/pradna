#!/bin/bash

# Start backend
echo "Starting backend..."
cd /Users/msadhu01/Documents/pradna/backend/pradna-api
mvn spring-boot:run &
BACKEND_PID=$!

# Wait for backend to start
sleep 10

# Start frontend
echo "Starting frontend..."
cd /Users/msadhu01/Documents/pradna/frontend
npm run dev &
FRONTEND_PID=$!

# Keep the script running
wait $BACKEND_PID $FRONTEND_PID

