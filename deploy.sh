#!/bin/bash
# Deploy index.html to GitHub Pages (yonipixellot/halo-preview)
# Usage: ./deploy.sh
# Requires: curl, base64, jq (optional for nicer output)

REPO="yonipixellot/halo-preview"
FILE="index.html"
BRANCH="main"
MESSAGE="v3.1 — RTL support, multi-step Sign Up, share sheet, guest→registered flow, lock states, redesigned Games tab + PostGame, drops added to profile + home"

# Check for GitHub token
if [ -z "$GITHUB_TOKEN" ]; then
  echo "❌ GITHUB_TOKEN not set."
  echo ""
  echo "Create a token at: https://github.com/settings/tokens/new"
  echo "  → Select 'repo' scope"
  echo ""
  echo "Then run:"
  echo "  export GITHUB_TOKEN=ghp_your_token_here"
  echo "  ./deploy.sh"
  exit 1
fi

echo "📦 Reading $FILE..."
CONTENT=$(base64 -i "$FILE" 2>/dev/null || base64 "$FILE")

echo "🔍 Getting current SHA..."
SHA=$(curl -s \
  -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  "https://api.github.com/repos/$REPO/contents/$FILE?ref=$BRANCH" \
  | grep '"sha"' | head -1 | sed 's/.*"sha": "\(.*\)".*/\1/')

if [ -z "$SHA" ]; then
  echo "❌ Could not get SHA. Check your token and repo access."
  exit 1
fi

echo "   SHA: $SHA"
echo "🚀 Uploading to GitHub..."

RESPONSE=$(curl -s -w "\n%{http_code}" \
  -X PUT \
  -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  "https://api.github.com/repos/$REPO/contents/$FILE" \
  -d "{
    \"message\": \"$MESSAGE\",
    \"content\": \"$CONTENT\",
    \"sha\": \"$SHA\",
    \"branch\": \"$BRANCH\"
  }")

HTTP_CODE=$(echo "$RESPONSE" | tail -1)
BODY=$(echo "$RESPONSE" | sed '$d')

if [ "$HTTP_CODE" = "200" ]; then
  echo "✅ Deployed! GitHub Pages will update in ~30 seconds."
  echo "   https://yonipixellot.github.io/halo-preview/"
else
  echo "❌ Failed (HTTP $HTTP_CODE)"
  echo "$BODY" | head -5
fi
