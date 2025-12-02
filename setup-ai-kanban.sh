#!/bin/bash
# Quick setup script for AI-Kanban project
# Run with: bash setup-ai-kanban.sh

set -e

echo "🚀 AI-Kanban Setup Script"
echo "========================="

# Check prerequisites
echo ""
echo "📋 Checking prerequisites..."

check_command() {
    if command -v $1 &> /dev/null; then
        echo "  ✅ $1 found: $($1 --version 2>&1 | head -n1)"
        return 0
    else
        echo "  ❌ $1 NOT FOUND - Please install it first"
        return 1
    fi
}

MISSING=0
check_command git || MISSING=1
check_command node || MISSING=1
check_command npm || MISSING=1

# Check for psql or docker
if command -v psql &> /dev/null; then
    echo "  ✅ PostgreSQL found: $(psql --version)"
elif command -v docker &> /dev/null; then
    echo "  ✅ Docker found (will use for PostgreSQL)"
else
    echo "  ❌ Neither PostgreSQL nor Docker found"
    MISSING=1
fi

if [ $MISSING -eq 1 ]; then
    echo ""
    echo "❌ Missing prerequisites. Please install them first."
    echo "   See README.md for installation instructions."
    exit 1
fi

echo ""
echo "📦 All prerequisites found!"
echo ""

# Clone repository
PROJECTS_DIR="$HOME/Documents/Cursor-Projects"
mkdir -p "$PROJECTS_DIR"
cd "$PROJECTS_DIR"

if [ -d "AI-Kanban" ]; then
    echo "📂 AI-Kanban folder already exists"
    cd AI-Kanban
    echo "   Pulling latest changes..."
    git pull
else
    echo "📥 Cloning AI-Kanban repository..."
    git clone https://github.com/kleiser135/Kanban-AI.git AI-Kanban
    cd AI-Kanban
fi

echo ""
echo "📦 Installing dependencies..."
npm install

# Setup environment
if [ ! -f ".env" ]; then
    echo ""
    echo "📝 Creating .env file..."
    cp .env.example .env
    echo "   ⚠️  Please edit .env with your database password!"
fi

# Database setup
echo ""
echo "🗄️  Database Setup"
echo "   You need to create a PostgreSQL database named 'ai_kanban'"
echo ""
echo "   Option A - If you have PostgreSQL installed:"
echo "   psql -U postgres -c \"CREATE DATABASE ai_kanban;\""
echo ""
echo "   Option B - Using Docker:"
echo "   docker run --name postgres-dev -e POSTGRES_PASSWORD=yourpassword -p 5432:5432 -d postgres:16"
echo "   docker exec -it postgres-dev psql -U postgres -c \"CREATE DATABASE ai_kanban;\""
echo ""
read -p "Press Enter once database is created, or Ctrl+C to exit..."

echo ""
echo "🔄 Running database migrations..."
npx prisma migrate dev --name init

echo ""
echo "🌱 Seeding database..."
npx prisma db seed

echo ""
echo "✅ Setup complete!"
echo ""
echo "🚀 To start the project:"
echo "   cd $PROJECTS_DIR/AI-Kanban"
echo "   npm run dev"
echo ""
echo "🌐 Then open: http://localhost:3000/kanban"
echo ""
