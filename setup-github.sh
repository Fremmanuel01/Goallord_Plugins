#!/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
# GOALLORD PLUGINS — GitHub Setup Script
# Run this ONCE on your local machine or inside Project IDX terminal.
# Usage:  bash setup-github.sh YOUR_GITHUB_USERNAME
# ─────────────────────────────────────────────────────────────────────────────

set -e

GITHUB_USERNAME="${1:-Fremmanuel01}"
REPO_NAME="Goallord_Plugins"
REMOTE_URL="https://github.com/Fremmanuel01/${REPO_NAME}.git"

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║       Goallord Plugin Collection — GitHub Setup          ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# Initialise git if not already done
if [ ! -d ".git" ]; then
  echo "→ Initialising git repository..."
  git init
  git branch -M main
else
  echo "→ Git already initialised."
fi

# .gitignore
if [ ! -f ".gitignore" ]; then
  echo "→ Creating .gitignore..."
  cat > .gitignore << 'EOF'
.DS_Store
Thumbs.db
*.log
dist/
node_modules/
vendor/
*.zip
EOF
fi

# Stage everything
echo "→ Staging all files..."
git add -A

# Initial commit
if git diff --cached --quiet; then
  echo "→ Nothing new to commit."
else
  git commit -m "Initial commit: Pastoral Diary widget v1.1.0"
  echo "→ Initial commit created."
fi

echo ""
echo "─────────────────────────────────────────────────────────────"
echo "  NEXT STEP: Create the GitHub repo manually, then run:"
echo ""
echo "  git remote add origin https://github.com/Fremmanuel01/Goallord_Plugins.git"
echo "  git push -u origin main"
echo ""
echo "  Or if you already have the remote:"
echo "  git remote set-url origin https://github.com/Fremmanuel01/Goallord_Plugins.git"
echo "  git push -u origin main"
echo "─────────────────────────────────────────────────────────────"
echo ""
echo "  To create the repo via GitHub CLI (if installed):"
echo "  gh repo create Fremmanuel01/Goallord_Plugins --public --source=. --push"
echo "─────────────────────────────────────────────────────────────"
