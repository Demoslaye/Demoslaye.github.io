#!/bin/bash
set -euo pipefail

REPO_NAME="Demoslaye.github.io"
GITHUB_USER="Demoslaye"
SITE_URL="https://demoslaye.github.io/"

cd "$(dirname "$0")"

if ! command -v gh &>/dev/null; then
  echo "❌ GitHub CLI (gh) introuvable. Installez-le : brew install gh"
  exit 1
fi

if ! gh auth status &>/dev/null; then
  echo "❌ Non connecté à GitHub. Lancez : gh auth login"
  exit 1
fi

echo "📦 Préparation du dépôt Git..."

# Init sans hooks (évite les erreurs de permissions sur macOS)
if [ ! -d .git ]; then
  git -c core.hooksPath=/dev/null init -b main
fi

git add index.html README.md .nojekyll 2>/dev/null || git add index.html README.md

# Premier commit ou mise à jour
if ! git rev-parse HEAD &>/dev/null; then
  git -c user.name="${GIT_AUTHOR_NAME:-Demoslaye}" \
      -c user.email="${GIT_AUTHOR_EMAIL:-bossoutoureibrahim158@gmail.com}" \
      commit -m "Deploy portfolio — Bossou Touré Ibrahim"
elif [ -n "$(git status --porcelain)" ]; then
  git commit -m "Update portfolio — Bossou Touré Ibrahim"
fi

echo "🚀 Création / mise à jour du dépôt GitHub..."
if gh repo view "$GITHUB_USER/$REPO_NAME" &>/dev/null; then
  echo "   Dépôt existant : $GITHUB_USER/$REPO_NAME"
  git remote remove origin 2>/dev/null || true
  git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"
  git push -u origin main --force
else
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
fi

echo "🌐 Activation de GitHub Pages..."
gh api "repos/$GITHUB_USER/$REPO_NAME/pages" \
  -X POST \
  -f "build_type=legacy" \
  -f "source[branch]=main" \
  -f "source[path]=/" 2>/dev/null || \
gh api "repos/$GITHUB_USER/$REPO_NAME/pages" \
  -X PUT \
  -f "build_type=legacy" \
  -f "source[branch]=main" \
  -f "source[path]=/" 2>/dev/null || true

echo ""
echo "✅ Portfolio publié !"
echo "   URL : $SITE_URL"
echo "   Repo : https://github.com/$GITHUB_USER/$REPO_NAME"
echo ""
echo "⏳ Attendez 1–2 minutes puis ouvrez le lien dans votre navigateur."
