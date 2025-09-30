# Contributing to InfluenceHub

🎉 Thank you for your interest in contributing to InfluenceHub! This document provides guidelines and information for contributors.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Workflow](#development-workflow)
- [Coding Standards](#coding-standards)
- [Commit Guidelines](#commit-guidelines)
- [Pull Request Process](#pull-request-process)
- [Issue Reporting](#issue-reporting)

## Code of Conduct

This project adheres to a Code of Conduct. By participating, you are expected to uphold this code. Please be respectful and constructive in all interactions.

### Our Pledge

- Be welcoming and inclusive
- Respect differing viewpoints and experiences
- Accept constructive criticism gracefully
- Focus on what is best for the community
- Show empathy towards other community members

## Getting Started

### Prerequisites

- Node.js 18+
- npm 8+
- Git
- PostgreSQL (for local development)
- Basic knowledge of TypeScript, React, and Express.js

### Development Setup

1. **Fork the repository**
   ```bash
   # Click the "Fork" button on GitHub, then clone your fork
   git clone https://github.com/YOUR_USERNAME/influencerhub.git
   cd influencerhub
   ```

2. **Set up the development environment**
   ```bash
   # Install dependencies
   npm install
   
   # Set up environment variables
   cp backend/.env.example backend/.env
   cp frontend/.env.example frontend/.env
   
   # Edit the .env files with your configuration
   ```

3. **Start development servers**
   ```bash
   npm run dev
   ```

## Development Workflow

### Branch Naming Convention

- `feature/description` - New features
- `bugfix/description` - Bug fixes
- `hotfix/description` - Critical fixes for production
- `docs/description` - Documentation updates
- `refactor/description` - Code refactoring
- `test/description` - Test additions or updates

### Workflow Steps

1. **Create a new branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes**
   - Write clean, well-documented code
   - Follow the coding standards below
   - Add tests for new functionality
   - Update documentation as needed

3. **Test your changes**
   ```bash
   # Run frontend tests
   cd frontend && npm test
   
   # Run backend tests
   cd backend && npm test
   
   # Check TypeScript compilation
   npm run type-check
   ```

4. **Commit your changes**
   ```bash
   git add .
   git commit -m "feat: add user authentication system"
   ```

5. **Push and create a Pull Request**
   ```bash
   git push origin feature/your-feature-name
   ```

## Coding Standards

### TypeScript/JavaScript

- Use TypeScript for all new code
- Follow strict TypeScript configuration
- Use meaningful variable and function names
- Add JSDoc comments for complex functions
- Prefer `const` over `let`, avoid `var`
- Use async/await over Promises when possible

### React/Next.js (Frontend)

- Use functional components with hooks
- Prefer composition over inheritance
- Use TypeScript interfaces for props
- Follow the App Router conventions
- Use Tailwind CSS for styling
- Keep components small and focused

```typescript
// Good
interface UserProfileProps {
  user: User;
  onUpdate: (user: User) => void;
}

export function UserProfile({ user, onUpdate }: UserProfileProps) {
  const [isEditing, setIsEditing] = useState(false);
  
  return (
    <div className="p-4 bg-white rounded-lg shadow">
      {/* Component content */}
    </div>
  );
}

// Bad
export function UserProfile(props: any) {
  // Implementation
}
```

### Express.js (Backend)

- Use middleware for common functionality
- Implement proper error handling
- Use TypeScript interfaces for request/response types
- Follow RESTful API conventions
- Validate input data

```typescript
// Good
interface CreateUserRequest {
  name: string;
  email: string;
  password: string;
}

export const createUser = async (
  req: Request<{}, {}, CreateUserRequest>,
  res: Response
) => {
  try {
    const { name, email, password } = req.body;
    // Implementation
  } catch (error) {
    next(error);
  }
};
```

### CSS/Styling

- Use Tailwind CSS classes
- Follow mobile-first responsive design
- Use semantic color names
- Maintain consistent spacing

### File Organization

```
src/
├── components/          # Reusable UI components
│   ├── ui/             # Basic UI elements
│   ├── layout/         # Layout components
│   └── forms/          # Form components
├── pages/              # Page components
├── hooks/              # Custom React hooks
├── utils/              # Utility functions
├── types/              # TypeScript type definitions
├── constants/          # Application constants
└── styles/             # Global styles
```

## Commit Guidelines

We follow the [Conventional Commits](https://www.conventionalcommits.org/) specification:

### Commit Message Format

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

### Types

- `feat`: A new feature
- `fix`: A bug fix
- `docs`: Documentation only changes
- `style`: Changes that do not affect the meaning of the code
- `refactor`: A code change that neither fixes a bug nor adds a feature
- `perf`: A code change that improves performance
- `test`: Adding missing tests or correcting existing tests
- `chore`: Changes to the build process or auxiliary tools

### Examples

```bash
feat: add user authentication system
fix: resolve login form validation issue
docs: update API documentation for campaigns endpoint
refactor: simplify database connection logic
test: add unit tests for user service
```

## Pull Request Process

### Before Submitting

- [ ] Code follows the project's coding standards
- [ ] All tests pass
- [ ] Documentation has been updated
- [ ] Self-review of the code has been performed
- [ ] Comments have been added for complex logic

### PR Template

Use this template for your pull request description:

```markdown
## Description
Brief description of what this PR does.

## Type of Change
- [ ] Bug fix (non-breaking change which fixes an issue)
- [ ] New feature (non-breaking change which adds functionality)
- [ ] Breaking change (fix or feature that would cause existing functionality to not work as expected)
- [ ] Documentation update

## Testing
- [ ] Unit tests pass
- [ ] Integration tests pass
- [ ] Manual testing completed

## Screenshots (if applicable)
Add screenshots to help explain your changes.

## Checklist
- [ ] My code follows the style guidelines of this project
- [ ] I have performed a self-review of my own code
- [ ] I have commented my code, particularly in hard-to-understand areas
- [ ] I have made corresponding changes to the documentation
- [ ] My changes generate no new warnings
- [ ] I have added tests that prove my fix is effective or that my feature works
```

### Review Process

1. All PRs must be reviewed by at least one maintainer
2. CI/CD checks must pass
3. No merge conflicts
4. Documentation updated if necessary

## Issue Reporting

### Bug Reports

Use the following template when reporting bugs:

```markdown
**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Go to '...'
2. Click on '....'
3. Scroll down to '....'
4. See error

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Environment:**
- OS: [e.g. iOS]
- Browser [e.g. chrome, safari]
- Version [e.g. 22]

**Additional context**
Add any other context about the problem here.
```

### Feature Requests

```markdown
**Is your feature request related to a problem? Please describe.**
A clear and concise description of what the problem is.

**Describe the solution you'd like**
A clear and concise description of what you want to happen.

**Describe alternatives you've considered**
A clear and concise description of any alternative solutions or features you've considered.

**Additional context**
Add any other context or screenshots about the feature request here.
```

## Development Environment Setup

### Recommended VS Code Extensions

- TypeScript and JavaScript Language Features
- ESLint
- Prettier
- Tailwind CSS IntelliSense
- Auto Rename Tag
- GitLens
- Thunder Client (for API testing)

### Environment Variables

Always use environment variables for:
- API keys
- Database connections
- External service URLs
- Feature flags

Never commit sensitive information to the repository.

## Questions?

If you have questions about contributing, please:

1. Check the [FAQ](docs/FAQ.md)
2. Search existing [Issues](https://github.com/VivekRai-gif/influencerhub/issues)
3. Create a new issue with the "question" label
4. Join our [Discussions](https://github.com/VivekRai-gif/influencerhub/discussions)

Thank you for contributing to InfluenceHub! 🚀