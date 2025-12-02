# Download Links for Development Tools

## Required Software

| Tool | Version | Download Link | Notes |
|------|---------|---------------|-------|
| Git | Latest | https://git-scm.com/download/win | Version control |
| Node.js | 20 LTS | https://nodejs.org/en/download/ | JavaScript runtime |
| PostgreSQL | 16 | https://www.postgresql.org/download/windows/ | Database |
| VS Code | Latest | https://code.visualstudio.com/download | Code editor |

## Recommended Software

| Tool | Download Link | Notes |
|------|---------------|-------|
| Docker Desktop | https://www.docker.com/products/docker-desktop/ | Container runtime |
| Cursor IDE | https://cursor.sh/ | AI-powered VS Code fork |
| Postman | https://www.postman.com/downloads/ | API testing |
| GitHub Desktop | https://desktop.github.com/ | Git GUI |

## VS Code Extensions

Install via Extensions panel (Ctrl+Shift+X):

### Essential
- ESLint (`dbaeumer.vscode-eslint`)
- Prettier (`esbenp.prettier-vscode`)
- Prisma (`prisma.prisma`)
- Tailwind CSS IntelliSense (`bradlc.vscode-tailwindcss`)

### Recommended
- GitHub Copilot (`github.copilot`)
- GitHub Copilot Chat (`github.copilot-chat`)
- Auto Rename Tag (`formulahendry.auto-rename-tag`)
- Path Intellisense (`christian-kohler.path-intellisense`)
- Thunder Client (`rangav.vscode-thunder-client`) - REST client
- Docker (`ms-azuretools.vscode-docker`)

## Quick Install Commands

### Windows (winget)
```powershell
# Install via Windows Package Manager
winget install Git.Git
winget install OpenJS.NodeJS.LTS
winget install PostgreSQL.PostgreSQL
winget install Microsoft.VisualStudioCode
winget install Docker.DockerDesktop
```

### Verify Installation
```bash
git --version
node --version
npm --version
psql --version
docker --version
code --version
```
