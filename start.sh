#!/bin/bash

# Pradna Web Application - Quick Start Script
# This script helps you start the application quickly

set -e  # Exit on error

echo "╔════════════════════════════════════════════════════════════╗"
echo "║                                                            ║"
echo "║         Pradna - Full Stack Web Application                ║"
echo "║              Quick Start Helper Script                     ║"
echo "║                                                            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

PROJECT_DIR="/Users/msadhu01/Documents/pradna"
BACKEND_DIR="$PROJECT_DIR/backend/pradna-api"
FRONTEND_DIR="$PROJECT_DIR/frontend"

# Color codes
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to print colored output
print_header() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Check prerequisites
check_prerequisites() {
    print_header "Checking Prerequisites"

    # Check Java
    if command -v java &> /dev/null; then
        JAVA_VERSION=$(java -version 2>&1 | grep version | awk '{print $3}' | tr -d '"')
        print_success "Java $JAVA_VERSION found"
    else
        print_error "Java not found. Please install Java 11 or higher"
        exit 1
    fi

    # Check Maven
    if command -v mvn &> /dev/null; then
        MVN_VERSION=$(mvn -version 2>/dev/null | head -1)
        print_success "$MVN_VERSION"
    else
        print_error "Maven not found. Please install Maven"
        exit 1
    fi

    # Check Node.js
    if command -v node &> /dev/null; then
        NODE_VERSION=$(node -v)
        print_success "Node.js $NODE_VERSION found"
    else
        print_error "Node.js not found. Please install Node.js 16 or higher"
        exit 1
    fi

    # Check npm
    if command -v npm &> /dev/null; then
        NPM_VERSION=$(npm -v)
        print_success "npm $NPM_VERSION found"
    else
        print_error "npm not found"
        exit 1
    fi

    echo ""
}

# Setup backend
setup_backend() {
    print_header "Setting Up Backend"

    if [ ! -d "$BACKEND_DIR" ]; then
        print_error "Backend directory not found: $BACKEND_DIR"
        exit 1
    fi

    print_info "Building backend..."
    cd "$BACKEND_DIR"
    mvn clean install -q
    print_success "Backend build complete"
    echo ""
}

# Setup frontend
setup_frontend() {
    print_header "Setting Up Frontend"

    if [ ! -d "$FRONTEND_DIR" ]; then
        print_error "Frontend directory not found: $FRONTEND_DIR"
        exit 1
    fi

    print_info "Installing frontend dependencies..."
    cd "$FRONTEND_DIR"

    if [ ! -d "node_modules" ]; then
        npm install -q
    fi

    print_success "Frontend setup complete"
    echo ""
}

# Start backend
start_backend() {
    print_header "Starting Backend Server"

    print_info "Starting Spring Boot application..."
    print_warning "Backend will run in the foreground"
    print_info "Press Ctrl+C to stop"
    print_info "Access: http://localhost:8080"
    print_info "API Health: http://localhost:8080/api/health"
    echo ""

    cd "$BACKEND_DIR"
    mvn spring-boot:run
}

# Start frontend
start_frontend() {
    print_header "Starting Frontend Server"

    print_info "Starting Vite development server..."
    print_warning "Frontend will run in the foreground"
    print_info "Press Ctrl+C to stop"
    print_info "The app will open in your browser automatically"
    echo ""

    cd "$FRONTEND_DIR"
    npm run dev
}

# Show menu
show_menu() {
    echo ""
    print_header "Pradna Quick Start Options"
    echo ""
    echo "1. Check Prerequisites"
    echo "2. Setup Backend (Maven build)"
    echo "3. Setup Frontend (npm install)"
    echo "4. Start Backend Only"
    echo "5. Start Frontend Only"
    echo "6. Start Both (requires 2 terminals)"
    echo "7. Full Build (maven + npm)"
    echo "8. Show Documentation"
    echo "9. Exit"
    echo ""
}

# Show documentation
show_documentation() {
    print_header "Documentation Files"
    echo ""
    echo "📄 README.md"
    echo "   └─ Project overview and quick start"
    echo ""
    echo "📄 SETUP_GUIDE.md"
    echo "   └─ Detailed setup and configuration instructions"
    echo ""
    echo "📄 DEVELOPMENT.md"
    echo "   └─ Development guidelines and best practices"
    echo ""
    echo "📄 API.md"
    echo "   └─ REST API documentation and examples"
    echo ""
    echo "📄 PROJECT_STRUCTURE.md"
    echo "   └─ Detailed project structure explanation"
    echo ""
    echo "To read a file:"
    echo "  cat README.md"
    echo "  cat SETUP_GUIDE.md"
    echo ""
}

# Main menu loop
while true; do
    show_menu
    read -p "Enter your choice (1-9): " choice

    case $choice in
        1)
            check_prerequisites
            ;;
        2)
            check_prerequisites
            setup_backend
            print_success "Backend setup complete!"
            ;;
        3)
            check_prerequisites
            setup_frontend
            print_success "Frontend setup complete!"
            ;;
        4)
            check_prerequisites
            start_backend
            ;;
        5)
            check_prerequisites
            start_frontend
            ;;
        6)
            echo ""
            print_warning "To start both, open 2 terminal windows and run:"
            echo ""
            echo "  Terminal 1:"
            echo "  cd $BACKEND_DIR"
            echo "  mvn spring-boot:run"
            echo ""
            echo "  Terminal 2:"
            echo "  cd $FRONTEND_DIR"
            echo "  npm run dev"
            echo ""
            ;;
        7)
            check_prerequisites
            setup_backend
            setup_frontend
            print_success "Full build complete!"
            print_info "Now run the following in 2 terminals:"
            echo "  Terminal 1: cd $BACKEND_DIR && mvn spring-boot:run"
            echo "  Terminal 2: cd $FRONTEND_DIR && npm run dev"
            ;;
        8)
            show_documentation
            ;;
        9)
            print_info "Goodbye! 👋"
            exit 0
            ;;
        *)
            print_error "Invalid choice. Please enter 1-9"
            ;;
    esac
done

