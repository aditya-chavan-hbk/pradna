#!/bin/bash

# Color codes
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  🚀 Pradna Backend Startup${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# Check if Java is installed
echo -e "${YELLOW}✓ Checking Java...${NC}"
if ! command -v java &> /dev/null; then
    echo -e "${RED}✗ Java not found!${NC}"
    echo "Please install Java from https://www.oracle.com/java/technologies/downloads/"
    exit 1
fi
echo -e "${GREEN}✓ Java found: $(java -version 2>&1 | grep version)${NC}"

# Check if Maven is installed
echo -e "${YELLOW}✓ Checking Maven...${NC}"
if ! command -v mvn &> /dev/null; then
    echo -e "${RED}✗ Maven not found!${NC}"
    echo "Please install Maven from https://maven.apache.org/download.cgi"
    exit 1
fi
echo -e "${GREEN}✓ Maven found: $(mvn --version | head -1)${NC}"
echo ""

# Navigate to backend
echo -e "${YELLOW}📁 Navigating to backend directory...${NC}"
cd /Users/msadhu01/Documents/pradna/backend/pradna-api || exit 1
echo -e "${GREEN}✓ Current directory: $(pwd)${NC}"
echo ""

# Kill existing processes
echo -e "${YELLOW}🛑 Killing any existing Java processes on port 8080...${NC}"
lsof -ti:8080 2>/dev/null | xargs kill -9 2>/dev/null
echo -e "${GREEN}✓ Cleared port 8080${NC}"
echo ""

# Build backend
echo -e "${YELLOW}🔨 Building backend (this may take a minute)...${NC}"
mvn clean package -DskipTests -q
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Backend built successfully${NC}"
else
    echo -e "${RED}✗ Build failed!${NC}"
    exit 1
fi
echo ""

# Start backend
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  ✅ Starting Backend Server${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}Starting Spring Boot application...${NC}"
echo -e "${YELLOW}Press Ctrl+C to stop${NC}"
echo ""

java -jar target/pradna-backend-1.0.0.jar

