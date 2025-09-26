# InfluenceHub Development Setup

This document provides step-by-step instructions to get the InfluenceHub platform running locally.

## Prerequisites

- Node.js 18+
- npm 8+
- PostgreSQL 12+ (for database)
- Git

## Quick Start

1. **Clone and Setup**
```bash
# Navigate to the project root
cd influencehub

# Install root dependencies
npm install

# Install frontend dependencies
cd frontend
npm install

# Install backend dependencies
cd ../backend
npm install
```

2. **Database Setup**
```bash
# Create PostgreSQL database
createdb influencehub

# Run schema
psql -d influencehub -f database/schema.sql

# Insert sample data (optional)
psql -d influencehub -f database/sample_data.sql
```

3. **Environment Configuration**
```bash
# Backend environment
cd backend
cp .env.example .env
# Edit .env with your database credentials and other settings

# Frontend environment (if needed)
cd ../frontend
# Create .env.local file if you need custom environment variables
```

4. **Start Development Servers**

Open two terminal windows:

**Terminal 1 - Backend:**
```bash
cd backend
npm run dev
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm run dev
```

## Access the Application

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **API Health Check**: http://localhost:5000/health

## Available Scripts

### Root Level
- `npm run dev` - Start both frontend and backend concurrently
- `npm run build` - Build both applications
- `npm run start` - Start production servers

### Frontend (Next.js)
- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run start` - Start production server
- `npm run lint` - Run ESLint

### Backend (Express)
- `npm run dev` - Start development server with nodemon
- `npm run build` - Compile TypeScript to JavaScript
- `npm run start` - Start production server

## Project Structure

```
influencehub/
├── frontend/                # Next.js React application
│   ├── src/
│   │   ├── app/            # App Router pages
│   │   ├── components/     # Reusable components
│   │   ├── lib/            # Utility functions
│   │   └── types/          # TypeScript type definitions
│   ├── public/             # Static files
│   └── package.json
├── backend/                # Express.js API server
│   ├── src/
│   │   ├── controllers/    # Route controllers
│   │   ├── middleware/     # Express middleware
│   │   ├── models/         # Data models
│   │   ├── routes/         # API routes
│   │   ├── types/          # TypeScript types
│   │   ├── utils/          # Utility functions
│   │   └── index.ts        # Server entry point
│   ├── dist/               # Compiled JavaScript (generated)
│   └── package.json
├── database/               # Database schema and migrations
│   ├── schema.sql          # PostgreSQL schema
│   ├── sample_data.sql     # Sample data
│   └── README.md
├── docs/                   # Documentation
├── package.json            # Root package.json
└── README.md               # Main project README
```

## API Endpoints

The backend provides the following API endpoints:

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `POST /api/auth/logout` - User logout
- `POST /api/auth/refresh` - Token refresh

### Users
- `GET /api/users/profile` - Get user profile
- `PUT /api/users/profile` - Update user profile
- `DELETE /api/users/profile` - Delete user account

### Influencers
- `GET /api/influencers` - Search influencers
- `GET /api/influencers/:id` - Get influencer profile
- `PUT /api/influencers/:id` - Update influencer profile
- `GET /api/influencers/:id/portfolio` - Get portfolio
- `POST /api/influencers/:id/portfolio` - Add portfolio item

### Brands
- `GET /api/brands` - Get brands
- `GET /api/brands/:id` - Get brand profile
- `PUT /api/brands/:id` - Update brand profile

### Campaigns
- `GET /api/campaigns` - Get campaigns
- `POST /api/campaigns` - Create campaign
- `GET /api/campaigns/:id` - Get campaign details
- `PUT /api/campaigns/:id` - Update campaign
- `DELETE /api/campaigns/:id` - Delete campaign
- `POST /api/campaigns/:id/apply` - Apply to campaign
- `GET /api/campaigns/:id/applications` - Get applications

## Development Workflow

1. **Feature Development**
   - Create feature branch from main
   - Implement frontend and backend changes
   - Test locally with sample data
   - Submit pull request

2. **Database Changes**
   - Create migration files for schema changes
   - Update sample data if necessary
   - Test migration on local database

3. **Testing**
   - Write unit tests for new features
   - Test API endpoints with tools like Postman
   - Verify frontend functionality in browser

## Common Issues

### Port Conflicts
- Frontend default: 3000
- Backend default: 5000
- Change ports in environment variables if needed

### Database Connection
- Ensure PostgreSQL is running
- Check database credentials in .env file
- Verify database exists and schema is loaded

### Build Errors
- Clear node_modules and reinstall dependencies
- Check TypeScript configuration
- Verify all required dependencies are installed

## Next Steps

1. Implement authentication system with JWT
2. Add database connection and ORM (Prisma/TypeORM)
3. Build UI components for dashboard
4. Integrate social media APIs
5. Add payment processing
6. Implement real-time notifications
7. Add comprehensive testing
8. Set up CI/CD pipeline
9. Deploy to production environment

For more detailed information, see the individual README files in each directory.