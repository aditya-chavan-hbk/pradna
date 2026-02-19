#!/bin/bash

echo "=========================================="
echo "🧪 TESTING FILE STORAGE IMPLEMENTATION"
echo "=========================================="
echo ""

# Test 1: Check if backend is responding
echo "Test 1: Backend API Health Check"
RESPONSE=$(curl -s -w "\n%{http_code}" http://localhost:8080/api/groups/names/all 2>&1)
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
if [ "$HTTP_CODE" = "200" ]; then
    echo "✅ Backend is responding (HTTP 200)"
else
    echo "❌ Backend not responding (HTTP $HTTP_CODE)"
fi
echo ""

# Test 2: Check if frontend is responding
echo "Test 2: Frontend Server Check"
FRONTEND=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3000 2>&1)
if [ "$FRONTEND" = "200" ]; then
    echo "✅ Frontend is responding (HTTP 200)"
else
    echo "❌ Frontend not responding"
fi
echo ""

# Test 3: Check data directory
echo "Test 3: Data Directory"
if [ -d "/Users/msadhu01/Documents/pradna/data" ]; then
    echo "✅ Data directory exists"
    echo "   Contents:"
    ls -lh /Users/msadhu01/Documents/pradna/data/ 2>/dev/null | awk '{print "   " $0}'
else
    echo "⏳ Data directory will be created on first signup"
fi
echo ""

# Test 4: Check source files exist
echo "Test 4: Source Files"
if [ -f "/Users/msadhu01/Documents/pradna/backend/pradna-api/src/main/java/com/pradna/util/FileStorageUtil.java" ]; then
    echo "✅ FileStorageUtil.java exists"
else
    echo "❌ FileStorageUtil.java missing"
fi
echo ""

echo "=========================================="
echo "📝 MANUAL TEST STEPS:"
echo "=========================================="
echo "1. Open http://localhost:3000 in browser"
echo "2. Click login icon → Sign Up"
echo "3. Select 'Admin/Team Signup'"
echo "4. Fill form with:"
echo "   - Admin Name: John Doe"
echo "   - Email: john@example.com"
echo "   - Team/Organization Name: Pradna Foundation"
echo "   - Username: john_admin"
echo "   - Password: password123"
echo "5. Click 'Create Account'"
echo "6. Check data folder:"
echo "   cat data/users.json"
echo "   cat data/signup_records.csv"
echo ""
echo "=========================================="

