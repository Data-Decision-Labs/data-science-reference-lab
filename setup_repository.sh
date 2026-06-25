#!/usr/bin/env bash
set -euo pipefail

# Publish this complete reference library to GitHub.
# Run from the extracted repository folder:
#   chmod +x setup_repository.sh
#   ./setup_repository.sh

command_exists() { command -v "$1" >/dev/null 2>&1; }

if ! command_exists git; then
  echo "Git is required. Install Git, then run this script again."
  exit 1
fi

if ! command_exists gh; then
  echo "GitHub CLI (gh) is required. Install it, then run this script again."
  echo "Official manual: https://cli.github.com/manual/"
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "GitHub authentication is required. Starting the secure browser login flow..."
  gh auth login
fi

gh auth setup-git >/dev/null

DEFAULT_NAME="messy-data-decision-lab-reference"
read -r -p "Repository name [${DEFAULT_NAME}]: " REPO_NAME
REPO_NAME=${REPO_NAME:-$DEFAULT_NAME}

read -r -p "GitHub owner or organisation [current account]: " OWNER
if [[ -z "$OWNER" ]]; then
  OWNER=$(gh api user --jq .login)
fi

read -r -p "Visibility (public/private) [public]: " VISIBILITY
VISIBILITY=${VISIBILITY:-public}
if [[ "$VISIBILITY" != "public" && "$VISIBILITY" != "private" ]]; then
  echo "Visibility must be public or private."
  exit 1
fi

read -r -p "Initial commit message [Initial reference library release]: " COMMIT_MESSAGE
COMMIT_MESSAGE=${COMMIT_MESSAGE:-Initial reference library release}

if [[ ! -d .git ]]; then
  git init
fi

git branch -M main
git add .
if git diff --cached --quiet; then
  echo "No new files need to be committed."
else
  git commit -m "$COMMIT_MESSAGE"
fi

FULL_NAME="$OWNER/$REPO_NAME"
REMOTE_URL="https://github.com/${FULL_NAME}.git"

if gh repo view "$FULL_NAME" >/dev/null 2>&1; then
  echo "Repository $FULL_NAME already exists; pushing this local copy to it."
  if git remote get-url origin >/dev/null 2>&1; then
    git remote set-url origin "$REMOTE_URL"
  else
    git remote add origin "$REMOTE_URL"
  fi
  git push -u origin main
else
  # gh repo create supports publishing an existing local repository with
  # --source, adding a remote with --remote, and pushing with --push.
  if git remote get-url origin >/dev/null 2>&1; then
    git remote remove origin
  fi
  gh repo create "$FULL_NAME" "--$VISIBILITY" \
    --description "Notebook-first data science reference library for Messy Data Decision Lab" \
    --source=. --remote=origin --push
fi

echo "Repository published: https://github.com/${FULL_NAME}"
