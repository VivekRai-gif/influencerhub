# Quick Setup Guide for InfluenceHub

Welcome to InfluenceHub! This guide will help you get the project running quickly.

## Prerequisites

Before you start, make sure you have:

- ✅ **Node.js 18+** - [Download here](https://nodejs.org/)
- ✅ **npm 8+** (comes with Node.js)
- ✅ **Git** - [Download here](https://git-scm.com/)
- ✅ **Docker** (optional) - [Download here](https://docker.com/)

## Quick Start (5 minutes)

### 1. Clone and Setup
```bash
# Clone the repository
git clone https://github.com/VivekRai-gif/influencerhub.git
cd influencerhub

# Install all dependencies
npm install
```

### 2. Environment Configuration
```bash
# Copy environment files
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env

# Edit the .env files if needed (optional for local development)
```

### 3. Start Development Servers
```bash
# Start both frontend and backend
npm run dev
```

That's it! 🎉

- **Frontend**: http://localhost:3001
- **Backend**: http://localhost:5000
- **API Health**: http://localhost:5000/health

## Alternative Setup Methods

### Using Docker (Recommended for Production)
```bash
# Build and start with Docker
docker-compose up --build

# Access the application
# Frontend: http://localhost:3000
# Backend: http://localhost:5000
```

### Using Deployment Scripts

#### Windows
```powershell
# Local development
.\deploy.ps1 -Command local

# Docker deployment
.\deploy.ps1 -Command docker
```

#### Linux/macOS
```bash
# Make script executable
chmod +x deploy.sh

# Local development
./deploy.sh local

# Docker deployment
./deploy.sh docker
```

## Project Structure

```
influencehub/
├── frontend/          # Next.js React app (Port 3001)
├── backend/           # Express.js API (Port 5000)
├── database/          # Database schemas
├── docs/              # Documentation
└── .github/           # CI/CD workflows
```

## Available Scripts

### Root Level
- `npm run dev` - Start both frontend and backend
- `npm run build` - Build both applications
- `npm run docker:up` - Start with Docker

### Frontend (./frontend)
- `npm run dev` - Development server
- `npm run build` - Production build
- `npm run lint` - Code linting

### Backend (./backend)
- `npm run dev` - Development server with hot reload
- `npm run build` - TypeScript compilation
- `npm run start` - Production server

## Troubleshooting

### Port Already in Use
If you get port errors:
- Frontend will automatically use port 3001 if 3000 is busy
- Backend uses port 5000 (change in backend/.env if needed)

### Dependencies Issues
```bash
# Clean install
rm -rf node_modules package-lock.json
npm install

# Or for each service
cd frontend && rm -rf node_modules && npm install
cd ../backend && rm -rf node_modules && npm install
```

### Environment Variables
Make sure you have:
- `backend/.env` (copied from `.env.example`)
- `frontend/.env` (optional, copied from `.env.example`)

## Need Help?

1. 📖 Check the [full README](README.md)
2. 📋 Read [Contributing Guidelines](docs/CONTRIBUTING.md)
3. 🐛 [Report Issues](https://github.com/VivekRai-gif/influencerhub/issues)
4. 💬 [Join Discussions](https://github.com/VivekRai-gif/influencerhub/discussions)

## Next Steps

Once you have the project running:

1. 🔍 Explore the codebase
2. 📚 Read the documentation in `/docs`
3. 🧪 Try the API endpoints
4. 🎨 Customize the frontend
5. 🚀 Deploy your changes

Happy coding! 🚀