# InfluenceHub Deployment Script for Windows
# This script helps deploy the application to various environments

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet("local", "docker", "production", "stop", "build", "install", "help")]
    [string]$Command = "help"
)

# Colors for output
function Write-Info { param($Message) Write-Host "[INFO] $Message" -ForegroundColor Blue }
function Write-Success { param($Message) Write-Host "[SUCCESS] $Message" -ForegroundColor Green }
function Write-Warning { param($Message) Write-Host "[WARNING] $Message" -ForegroundColor Yellow }
function Write-Error { param($Message) Write-Host "[ERROR] $Message" -ForegroundColor Red }

# Check if Docker is installed
function Test-Docker {
    if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
        Write-Error "Docker is not installed. Please install Docker first."
        exit 1
    }
    
    if (-not (Get-Command docker-compose -ErrorAction SilentlyContinue)) {
        Write-Error "Docker Compose is not installed. Please install Docker Compose first."
        exit 1
    }
}

# Check if Node.js is installed
function Test-Node {
    if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
        Write-Error "Node.js is not installed. Please install Node.js 18+ first."
        exit 1
    }
    
    $nodeVersion = (node --version).Substring(1).Split('.')[0]
    if ([int]$nodeVersion -lt 18) {
        Write-Error "Node.js version 18 or higher is required. Current version: $(node --version)"
        exit 1
    }
}

# Install dependencies
function Install-Dependencies {
    Write-Info "Installing dependencies..."
    
    # Root dependencies
    npm install
    
    # Frontend dependencies
    Set-Location frontend
    npm install
    Set-Location ..
    
    # Backend dependencies
    Set-Location backend
    npm install
    Set-Location ..
    
    Write-Success "Dependencies installed successfully!"
}

# Build the applications
function Build-Applications {
    Write-Info "Building applications..."
    
    # Build backend
    Write-Info "Building backend..."
    Set-Location backend
    npm run build
    Set-Location ..
    
    # Build frontend
    Write-Info "Building frontend..."
    Set-Location frontend
    npm run build
    Set-Location ..
    
    Write-Success "Applications built successfully!"
}

# Deploy with Docker
function Deploy-Docker {
    Write-Info "Deploying with Docker..."
    
    Test-Docker
    
    # Stop existing containers
    Write-Info "Stopping existing containers..."
    docker-compose down
    
    # Build and start new containers
    Write-Info "Building and starting containers..."
    docker-compose up --build -d
    
    Write-Success "Docker deployment completed!"
    Write-Info "Application is running at:"
    Write-Info "  Frontend: http://localhost:3000"
    Write-Info "  Backend: http://localhost:5000"
    Write-Info "  Database: localhost:5432"
}

# Deploy locally
function Deploy-Local {
    Write-Info "Deploying locally..."
    
    Test-Node
    Install-Dependencies
    Build-Applications
    
    Write-Info "Starting development servers..."
    npm run dev
}

# Deploy to production
function Deploy-Production {
    Write-Info "Deploying to production..."
    
    # Check environment variables
    if (-not (Test-Path "backend\.env")) {
        Write-Error "Backend .env file not found. Please create it from .env.example"
        exit 1
    }
    
    if (-not (Test-Path "frontend\.env")) {
        Write-Warning "Frontend .env file not found. Using defaults."
    }
    
    Install-Dependencies
    Build-Applications
    
    Write-Info "Starting production servers..."
    
    # Start backend in production mode
    Set-Location backend
    Start-Process -FilePath "npm" -ArgumentList "start" -WindowStyle Hidden
    Set-Location ..
    
    # Start frontend in production mode
    Set-Location frontend
    Start-Process -FilePath "npm" -ArgumentList "start" -WindowStyle Hidden
    Set-Location ..
    
    Write-Success "Production deployment completed!"
    Write-Info "Servers started in background processes"
}

# Stop production servers
function Stop-Production {
    Write-Info "Stopping production servers..."
    
    # Stop Node.js processes
    Get-Process | Where-Object { $_.ProcessName -eq "node" -and $_.MainWindowTitle -like "*influencehub*" } | Stop-Process -Force
    
    Write-Success "Production servers stopped!"
}

# Show help
function Show-Help {
    Write-Host "InfluenceHub Deployment Script for Windows" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Usage: .\deploy.ps1 -Command [COMMAND]" -ForegroundColor White
    Write-Host ""
    Write-Host "Commands:" -ForegroundColor White
    Write-Host "  local         Deploy locally with development servers" -ForegroundColor Gray
    Write-Host "  docker        Deploy with Docker containers" -ForegroundColor Gray
    Write-Host "  production    Deploy in production mode" -ForegroundColor Gray
    Write-Host "  stop          Stop production servers" -ForegroundColor Gray
    Write-Host "  build         Build applications only" -ForegroundColor Gray
    Write-Host "  install       Install dependencies only" -ForegroundColor Gray
    Write-Host "  help          Show this help message" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Examples:" -ForegroundColor White
    Write-Host "  .\deploy.ps1 -Command local" -ForegroundColor Gray
    Write-Host "  .\deploy.ps1 -Command docker" -ForegroundColor Gray
    Write-Host "  .\deploy.ps1 -Command production" -ForegroundColor Gray
}

# Main script logic
switch ($Command) {
    "local" { Deploy-Local }
    "docker" { Deploy-Docker }
    "production" { Deploy-Production }
    "stop" { Stop-Production }
    "build" { 
        Test-Node
        Install-Dependencies
        Build-Applications
    }
    "install" { 
        Test-Node
        Install-Dependencies
    }
    "help" { Show-Help }
    default { 
        Write-Error "Unknown command: $Command"
        Show-Help
    }
}