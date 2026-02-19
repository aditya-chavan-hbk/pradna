#!/bin/bash

# Color codes
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  🚀 Pradna Application Startup${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# Check if Node is installed
echo -e "${YELLOW}✓ Checking Node.js...${NC}"
if ! command -v node &> /dev/null; then
    echo -e "${RED}✗ Node.js not found!${NC}"
    echo "Please install Node.js from https://nodejs.org"
    exit 1
fi
echo -e "${GREEN}✓ Node.js found: $(node --version)${NC}"

# Check if npm is installed
echo -e "${YELLOW}✓ Checking npm...${NC}"
if ! command -v npm &> /dev/null; then
    echo -e "${RED}✗ npm not found!${NC}"
    exit 1
fi
echo -e "${GREEN}✓ npm found: $(npm --version)${NC}"
echo ""

# Navigate to frontend
echo -e "${YELLOW}📁 Navigating to frontend directory...${NC}"
cd /Users/msadhu01/Documents/pradna/frontend || exit 1
echo -e "${GREEN}✓ Current directory: $(pwd)${NC}"
echo ""

# Kill existing processes
echo -e "${YELLOW}🛑 Killing any existing processes on ports 5173 and 8080...${NC}"
lsof -ti:5173 2>/dev/null | xargs kill -9 2>/dev/null
lsof -ti:8080 2>/dev/null | xargs kill -9 2>/dev/null
echo -e "${GREEN}✓ Cleared ports${NC}"
echo ""

# Install dependencies
echo -e "${YELLOW}📦 Installing dependencies...${NC}"
npm install --legacy-peer-deps || npm install
echo -e "${GREEN}✓ Dependencies installed${NC}"
echo ""

# Start frontend
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  ✅ Starting Frontend Server${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}Starting Vite development server...${NC}"
echo -e "${YELLOW}Press Ctrl+C to stop${NC}"
echo ""

npm run dev

