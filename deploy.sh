#!/bin/bash

# InfluenceHub Deployment Script
# This script helps deploy the application to various environments

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Docker is installed
check_docker() {
    if ! command -v docker &> /dev/null; then
        print_error "Docker is not installed. Please install Docker first."
        exit 1
    fi
    
    if ! command -v docker-compose &> /dev/null; then
        print_error "Docker Compose is not installed. Please install Docker Compose first."
        exit 1
    fi
}

# Check if Node.js is installed
check_node() {
    if ! command -v node &> /dev/null; then
        print_error "Node.js is not installed. Please install Node.js 18+ first."
        exit 1
    fi
    
    NODE_VERSION=$(node --version | cut -d 'v' -f 2 | cut -d '.' -f 1)
    if [ "$NODE_VERSION" -lt 18 ]; then
        print_error "Node.js version 18 or higher is required. Current version: $(node --version)"
        exit 1
    fi
}

# Install dependencies
install_deps() {
    print_status "Installing dependencies..."
    
    # Root dependencies
    npm install
    
    # Frontend dependencies
    cd frontend && npm install && cd ..
    
    # Backend dependencies
    cd backend && npm install && cd ..
    
    print_success "Dependencies installed successfully!"
}

# Build the applications
build_apps() {
    print_status "Building applications..."
    
    # Build backend
    print_status "Building backend..."
    cd backend && npm run build && cd ..
    
    # Build frontend
    print_status "Building frontend..."
    cd frontend && npm run build && cd ..
    
    print_success "Applications built successfully!"
}

# Deploy with Docker
deploy_docker() {
    print_status "Deploying with Docker..."
    
    check_docker
    
    # Stop existing containers
    print_status "Stopping existing containers..."
    docker-compose down
    
    # Build and start new containers
    print_status "Building and starting containers..."
    docker-compose up --build -d
    
    print_success "Docker deployment completed!"
    print_status "Application is running at:"
    print_status "  Frontend: http://localhost:3000"
    print_status "  Backend: http://localhost:5000"
    print_status "  Database: localhost:5432"
}

# Deploy locally
deploy_local() {
    print_status "Deploying locally..."
    
    check_node
    install_deps
    build_apps
    
    print_status "Starting development servers..."
    npm run dev
}

# Deploy to production
deploy_production() {
    print_status "Deploying to production..."
    
    # Check environment variables
    if [ ! -f "backend/.env" ]; then
        print_error "Backend .env file not found. Please create it from .env.example"
        exit 1
    fi
    
    if [ ! -f "frontend/.env" ]; then
        print_warning "Frontend .env file not found. Using defaults."
    fi
    
    install_deps
    build_apps
    
    print_status "Starting production servers..."
    
    # Start backend in production mode
    cd backend && npm start &
    BACKEND_PID=$!
    
    # Start frontend in production mode
    cd frontend && npm start &
    FRONTEND_PID=$!
    
    print_success "Production deployment completed!"
    print_status "Backend PID: $BACKEND_PID"
    print_status "Frontend PID: $FRONTEND_PID"
    
    # Save PIDs for later use
    echo "$BACKEND_PID" > backend.pid
    echo "$FRONTEND_PID" > frontend.pid
}

# Stop production servers
stop_production() {
    print_status "Stopping production servers..."
    
    if [ -f "backend.pid" ]; then
        BACKEND_PID=$(cat backend.pid)
        kill -TERM "$BACKEND_PID" 2>/dev/null || true
        rm backend.pid
        print_status "Backend server stopped"
    fi
    
    if [ -f "frontend.pid" ]; then
        FRONTEND_PID=$(cat frontend.pid)
        kill -TERM "$FRONTEND_PID" 2>/dev/null || true
        rm frontend.pid
        print_status "Frontend server stopped"
    fi
    
    print_success "Production servers stopped!"
}

# Show help
show_help() {
    echo "InfluenceHub Deployment Script"
    echo ""
    echo "Usage: ./deploy.sh [COMMAND]"
    echo ""
    echo "Commands:"
    echo "  local         Deploy locally with development servers"
    echo "  docker        Deploy with Docker containers"
    echo "  production    Deploy in production mode"
    echo "  stop          Stop production servers"
    echo "  build         Build applications only"
    echo "  install       Install dependencies only"
    echo "  help          Show this help message"
    echo ""
    echo "Examples:"
    echo "  ./deploy.sh local"
    echo "  ./deploy.sh docker"
    echo "  ./deploy.sh production"
}

# Main script logic
case "$1" in
    "local")
        deploy_local
        ;;
    "docker")
        deploy_docker
        ;;
    "production")
        deploy_production
        ;;
    "stop")
        stop_production
        ;;
    "build")
        check_node
        install_deps
        build_apps
        ;;
    "install")
        check_node
        install_deps
        ;;
    "help"|"--help"|"-h")
        show_help
        ;;
    "")
        print_error "No command specified."
        show_help
        exit 1
        ;;
    *)
        print_error "Unknown command: $1"
        show_help
        exit 1
        ;;
esac