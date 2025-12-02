# Development Environment Setup

**Everything you need to get the AI-Kanban (and other Node.js/Next.js) projects running.**

## Quick Start (Windows)

### 1. Install Required Software

Download and install these in order:

| Software | Download Link | Notes |
|----------|--------------|-------|
| **Git** | https://git-scm.com/download/win | Use Git Bash as default terminal |
| **Node.js 20 LTS** | https://nodejs.org/en/download/ | Choose LTS version |
| **PostgreSQL 16** | https://www.postgresql.org/download/windows/ | Remember your password! |
| **VS Code** | https://code.visualstudio.com/ | Or Cursor IDE |
| **Docker Desktop** | https://www.docker.com/products/docker-desktop/ | Optional but recommended |

### 2. Clone Your Projects

```bash
# Create projects folder
mkdir -p ~/Documents/Cursor-Projects
cd ~/Documents/Cursor-Projects

# Clone AI-Kanban
git clone https://github.com/kleiser135/Kanban-AI.git AI-Kanban

# Clone CardBoard (if needed)
git clone https://github.com/kleiser135/CardBoard-Website.git CardboardApplications/CardBoard-Website
```

### 3. Setup AI-Kanban

```bash
cd AI-Kanban

# Install dependencies
npm install

# Copy environment file
cp .env.example .env

# Edit .env with your settings (see below)
```

### 4. Configure Environment Variables

Edit `.env` file with these minimum settings:

```dotenv
# Database - Update with your PostgreSQL password
DATABASE_URL="postgresql://postgres:YOUR_PASSWORD@localhost:5432/ai_kanban"

# Security Keys (generate random strings)
JWT_SECRET="generate-a-random-32-char-string-here123"
NEXTAUTH_SECRET="another-random-32-char-string-here456"

# Kanban API Key (for AI access)
KANBAN_API_KEY="kanban-dev-key-123"

# App Settings
NODE_ENV="development"
NEXTAUTH_URL="http://localhost:3000"
```

### 5. Setup Database

```bash
# Create the database
# Option A: Using psql
psql -U postgres -c "CREATE DATABASE ai_kanban;"

# Option B: Using Docker (recommended)
docker run --name postgres-dev -e POSTGRES_PASSWORD=yourpassword -p 5432:5432 -d postgres:16

# Run migrations
npx prisma migrate dev

# Seed initial data
npx prisma db seed

# Verify with Prisma Studio
npx prisma studio
```

### 6. Run the Project

```bash
# Start development server
npm run dev

# Open in browser
# http://localhost:3000/kanban
```

### 7. Test API Access

```bash
# Set your API key
export KANBAN_API_KEY="kanban-dev-key-123"

# List tasks
curl http://localhost:3000/api/kanban/tasks \
  -H "Authorization: Bearer $KANBAN_API_KEY"

# Create a task
curl -X POST http://localhost:3000/api/kanban/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $KANBAN_API_KEY" \
  -d '{"title": "Test Task", "priority": "HIGH"}'
```

---

## Detailed Installation Guides

### Git Setup

1. Download from https://git-scm.com/download/win
2. Run installer with these options:
   - ✅ Git Bash Here
   - ✅ Use Git from Windows Command Prompt
   - ✅ Use bundled OpenSSH
   - ✅ Checkout Windows-style, commit Unix-style
3. Configure git:
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Node.js Setup

1. Download LTS version from https://nodejs.org/
2. Run installer (include npm)
3. Verify installation:
```bash
node --version  # Should show v20.x.x
npm --version   # Should show 10.x.x
```

### PostgreSQL Setup

**Option A: Native Install**
1. Download from https://www.postgresql.org/download/windows/
2. Run installer, set password (remember it!)
3. Add to PATH: `C:\Program Files\PostgreSQL\16\bin`
4. Verify: `psql --version`

**Option B: Docker (Recommended)**
```bash
# Pull and run PostgreSQL
docker run --name postgres-dev \
  -e POSTGRES_PASSWORD=yourpassword \
  -e POSTGRES_USER=postgres \
  -p 5432:5432 \
  -v postgres_data:/var/lib/postgresql/data \
  -d postgres:16

# Create database
docker exec -it postgres-dev psql -U postgres -c "CREATE DATABASE ai_kanban;"
```

### VS Code Extensions

Install these extensions for the best experience:

```
# Essential
dbaeumer.vscode-eslint
esbenp.prettier-vscode
prisma.prisma
bradlc.vscode-tailwindcss

# Recommended
github.copilot
github.copilot-chat
formulahendry.auto-rename-tag
christian-kohler.path-intellisense
```

Or run this command:
```bash
code --install-extension dbaeumer.vscode-eslint
code --install-extension esbenp.prettier-vscode
code --install-extension prisma.prisma
code --install-extension bradlc.vscode-tailwindcss
code --install-extension github.copilot
code --install-extension github.copilot-chat
```

---

## Troubleshooting

### "prisma: command not found"
```bash
npx prisma migrate dev  # Use npx prefix
```

### "ECONNREFUSED 127.0.0.1:5432"
PostgreSQL isn't running. Start it:
```bash
# Docker
docker start postgres-dev

# Windows Service
net start postgresql-x64-16
```

### "P1001: Can't reach database server"
Check your DATABASE_URL in `.env`:
- Correct password?
- Database exists?
- Port 5432 open?

### "npm install" errors
```bash
# Clear cache and reinstall
rm -rf node_modules package-lock.json
npm cache clean --force
npm install
```

### Port 3000 already in use
```bash
# Find and kill process
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Or use different port
PORT=3001 npm run dev
```

---

## Project-Specific Commands

### AI-Kanban

```bash
# Development
npm run dev              # Start dev server
npm run build            # Production build
npm run lint             # Check code quality
npm test                 # Run tests

# Database
npx prisma studio        # Visual DB browser
npx prisma migrate dev   # Apply migrations
npx prisma db seed       # Seed data
npx prisma generate      # Regenerate client

# Full validation
npm run lint && npm test -- --run && npm run build && npm audit
```

---

## Generate Secure Keys

Use this to generate random keys for your `.env`:

```bash
# Generate JWT_SECRET (Node.js)
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"

# Generate NEXTAUTH_SECRET
openssl rand -base64 32

# Or use online: https://generate-secret.vercel.app/32
```

---

## Quick Reference

| Task | Command |
|------|---------|
| Start dev server | `npm run dev` |
| Run tests | `npm test` |
| Check lint | `npm run lint` |
| Build for prod | `npm run build` |
| Open DB browser | `npx prisma studio` |
| Apply migrations | `npx prisma migrate dev` |
| Seed database | `npx prisma db seed` |

---

**Last Updated**: December 2, 2025
