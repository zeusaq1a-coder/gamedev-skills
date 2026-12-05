#!/usr/bin/env bash
# Usage: ./PUSH-TO-GITHUB.sh YOUR-GITHUB-USERNAME [repo-name]
set -e
USER_NAME="${1:?Usage: ./PUSH-TO-GITHUB.sh GITHUB_USERNAME [repo-name]}"
REPO="${2:-gamedev-skills}"
if command -v gh >/dev/null 2>&1; then
  gh repo create "$USER_NAME/$REPO" --public --source=. --remote=origin --push
else
  echo "Create an EMPTY repo named '$REPO' at https://github.com/new, then press Enter"; read -r
  git remote remove origin 2>/dev/null || true
  git remote add origin "https://github.com/$USER_NAME/$REPO.git"
  git push -u origin main
fi
echo "Done. Install anywhere with: npx skills add $USER_NAME/$REPO"
