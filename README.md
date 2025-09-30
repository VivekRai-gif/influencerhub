# InfluenceHub - Influencer Connect Platform

🌟 A smart, end-to-end platform that connects brands and creators seamlessly.

![Build Status](https://img.shields.io/badge/build-passing-brightgreen)
![Version](https://img.shields.io/badge/version-1.0.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)

## 🚀 Project Overview

InfluenceHub is a comprehensive influencer marketing platform that bridges the gap between brands and content creators. It provides tools for influencer discovery, campaign management, analytics, and secure payments.

## ✨ Key Features

- **Influencer Discovery & Database** - Search influencers by niche, location, audience size, engagement rate
- **Campaign Management** - Create, launch, and manage influencer campaigns
- **Analytics & Insights** - Measure performance and ROI of influencer content
- **Influencer Relationship Management** - CRM-like system for managing communications
- **Payment & Contracts** - Secure payment gateway and contract management
- **Audience Insights** - Real data about influencer followers and engagement
- **Content Approval Workflow** - Review and approve content before publishing

## 🛠 Technology Stack

### Frontend
- **Next.js 15** with TypeScript and App Router
- **Tailwind CSS** for styling and responsive design
- **React 18** with modern hooks and components
- **Turbopack** for fast development builds

### Backend
- **Node.js** with Express.js framework
- **TypeScript** for type safety and better DX
- **JWT Authentication** & OAuth integration
- **RESTful APIs** with comprehensive error handling

### Database
- **PostgreSQL** for structured data and transactions
- **MongoDB** for flexible influencer profiles (planned)

### Infrastructure & DevOps
- **Docker** containers for consistent environments
- **GitHub Actions** for CI/CD pipeline
- **Cloud deployment** ready (AWS/Vercel/Railway)

### Integrations (Planned)
- Social Media APIs (Instagram, YouTube, TikTok, Twitter)
- Payment Gateways (Stripe, PayPal, Razorpay)
- Email services (SendGrid/Resend)
- Analytics and monitoring tools

## 📁 Project Structure

```
influencehub/
├── frontend/                    # Next.js React application
│   ├── src/
│   │   ├── app/                # App Router pages
│   │   │   ├── dashboard/      # Dashboard page
│   │   │   ├── login/          # Authentication pages
│   │   │   ├── layout.tsx      # Root layout
│   │   │   ├── page.tsx        # Home page
│   │   │   └── globals.css     # Global styles
│   │   ├── components/         # Reusable React components
│   │   │   ├── layout/         # Layout components
│   │   │   └── ui/             # UI components (shadcn/ui)
│   │   ├── lib/                # Utility functions
│   │   └── types/              # TypeScript type definitions
│   ├── public/                 # Static assets
│   ├── package.json
│   ├── tsconfig.json
│   └── next.config.ts
├── backend/                     # Express.js API server
│   ├── src/
│   │   ├── controllers/        # API route controllers
│   │   ├── middleware/         # Express middleware
│   │   ├── models/             # Database models
│   │   ├── routes/             # API route definitions
│   │   ├── types/              # TypeScript types
│   │   ├── utils/              # Utility functions
│   │   └── index.ts            # Server entry point
│   ├── package.json
│   ├── tsconfig.json
│   └── .env.example            # Environment variables template
├── database/                    # Database schemas and migrations
│   ├── schema.sql              # PostgreSQL schema
│   ├── sample_data.sql         # Sample data for development
│   └── README.md               # Database documentation
├── docs/                        # Documentation
│   └── DEVELOPMENT.md          # Development guidelines
├── .github/                     # GitHub workflows and templates
├── docker-compose.yml           # Docker composition
├── package.json                 # Root package.json for scripts
└── README.md                    # This file
```

## 🚀 Quick Start

### Prerequisites
- **Node.js** 18+ 
- **npm** or **yarn**
- **PostgreSQL** 12+ (for production)
- **Git**

### 📦 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/VivekRai-gif/influencerhub.git
   cd influencehub
   ```

2. **Install dependencies**
   ```bash
   # Install root dependencies
   npm install

   # Install frontend dependencies
   cd frontend && npm install && cd ..

   # Install backend dependencies
   cd backend && npm install && cd ..
   ```

3. **Environment Setup**
   ```bash
   # Copy environment variables
   cp backend/.env.example backend/.env
   
   # Edit the .env file with your configuration
   ```

4. **Start Development Servers**
   ```bash
   # Start both frontend and backend concurrently
   npm run dev
   
   # Or start individually:
   npm run dev:frontend  # Frontend on http://localhost:3001
   npm run dev:backend   # Backend on http://localhost:5000
   ```

### 🖥 Available Scripts

#### Root Level
```bash
npm run dev            # Start both frontend and backend
npm run dev:frontend   # Start frontend only
npm run dev:backend    # Start backend only
npm run build          # Build both applications
npm run start          # Start production backend
```

#### Frontend (./frontend)
```bash
npm run dev            # Start development server
npm run build          # Build for production
npm run start          # Start production server
npm run lint           # Run ESLint
```

#### Backend (./backend)
```bash
npm run dev            # Start development server with nodemon
npm run build          # Compile TypeScript
npm run start          # Start production server
```

## 🌐 API Endpoints

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `POST /api/auth/logout` - User logout
- `POST /api/auth/refresh` - Refresh JWT token

### Users
- `GET /api/users/profile` - Get user profile
- `PUT /api/users/profile` - Update user profile

### Influencers
- `GET /api/influencers` - Get influencers list
- `GET /api/influencers/:id` - Get influencer details
- `POST /api/influencers` - Create influencer profile

### Brands
- `GET /api/brands` - Get brands list
- `POST /api/brands` - Create brand profile

### Campaigns
- `GET /api/campaigns` - Get campaigns
- `POST /api/campaigns` - Create campaign
- `PUT /api/campaigns/:id` - Update campaign

## 🔧 Environment Variables

### Backend (.env)
```bash
# Server Configuration
NODE_ENV=development
PORT=5000
FRONTEND_URL=http://localhost:3001

# Database
DATABASE_URL=postgresql://user:password@localhost:5432/influencehub

# JWT Configuration
JWT_SECRET=your-super-secret-jwt-key
JWT_EXPIRES_IN=24h

# Email Configuration
EMAIL_SERVICE=gmail
EMAIL_USER=your-email@gmail.com
EMAIL_PASSWORD=your-app-password
```

## 🐳 Docker Deployment

```bash
# Build and start with Docker Compose
docker-compose up --build

# Start in detached mode
docker-compose up -d

# Stop services
docker-compose down
```

## 🚢 Deployment

### Vercel (Frontend)
1. Connect your GitHub repository to Vercel
2. Set environment variables in Vercel dashboard
3. Deploy automatically on push to main branch

### Railway/Render (Backend)
1. Connect your GitHub repository
2. Set environment variables
3. Deploy the backend folder

### Traditional VPS
1. Set up Node.js and PostgreSQL
2. Clone repository and install dependencies
3. Set up reverse proxy with Nginx
4. Use PM2 for process management

## 🧪 Testing

```bash
# Run tests (when implemented)
npm run test

# Run tests with coverage
npm run test:coverage
```

## 📝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

Please read [CONTRIBUTING.md](docs/CONTRIBUTING.md) for details on our code of conduct and development process.

## 📋 Features Roadmap

### Phase 1 (Current)
- [x] Project setup and configuration
- [x] Basic frontend with Next.js
- [x] Backend API structure
- [ ] User authentication system
- [ ] Basic UI components

### Phase 2 (Next)
- [ ] Influencer profile management
- [ ] Brand dashboard
- [ ] Campaign creation
- [ ] Search and discovery

### Phase 3 (Future)
- [ ] Analytics and reporting
- [ ] Payment processing
- [ ] Mobile application
- [ ] AI-powered recommendations

## 🐛 Known Issues

- Backend ES modules configuration resolved
- Hydration warnings fixed
- Port conflicts handled automatically

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Team

- **Vivek Rai** - Initial work - [@VivekRai-gif](https://github.com/VivekRai-gif)

## 📞 Support

If you have any questions or need help, please:
1. Check the [Issues](https://github.com/VivekRai-gif/influencerhub/issues) page
2. Create a new issue if your problem isn't already listed
3. Join our [Discussions](https://github.com/VivekRai-gif/influencerhub/discussions)

## 🙏 Acknowledgments

- [Next.js](https://nextjs.org/) for the amazing React framework
- [Tailwind CSS](https://tailwindcss.com/) for the utility-first CSS framework
- [Express.js](https://expressjs.com/) for the backend framework
- [TypeScript](https://www.typescriptlang.org/) for type safety

---

**Happy Coding! 🚀**