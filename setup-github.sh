#!/bin/bash
# =============================================================
# [AGT-07 Rex] bracelet-store GitHub Setup Script
# Run this ONCE from your own Mac terminal (not inside Claude).
# =============================================================

set -e

PAT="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"
USERNAME="henrychener"
REPO="bracelet-store"

# Get the directory where this script lives
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo ""
echo "🔧 [Rex] Setting up GitHub for bracelet-store..."
echo "   Working in: $SCRIPT_DIR"
echo ""

# ── Step 1: Clean up stale lock file ──────────────────────────
if [ -f ".git/index.lock" ]; then
  echo "🔓 Removing stale .git/index.lock..."
  rm -f .git/index.lock
  echo "   Done."
fi

# ── Step 2: Configure git identity ────────────────────────────
git config user.email "henrychener@gmail.com"
git config user.name "Henrii"
echo "✅ Git identity configured."

# ── Step 3: Create GitHub repo via API ────────────────────────
echo ""
echo "🌐 Creating GitHub repo '$REPO'..."
RESPONSE=$(curl -s -X POST \
  -H "Authorization: token $PAT" \
  -H "Accept: application/vnd.github.v3+json" \
  -H "Content-Type: application/json" \
  https://api.github.com/user/repos \
  -d "{\"name\":\"$REPO\",\"description\":\"Crystal & wooden bead bracelet e-commerce — overseas market\",\"private\":false,\"auto_init\":false}")

REPO_URL=$(echo "$RESPONSE" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('html_url',''))" 2>/dev/null)

if [ -z "$REPO_URL" ]; then
  ERROR=$(echo "$RESPONSE" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('message','unknown error'))" 2>/dev/null)
  if [[ "$ERROR" == *"already exists"* ]]; then
    echo "   ℹ️  Repo already exists — that's fine, continuing."
    REPO_URL="https://github.com/$USERNAME/$REPO"
  else
    echo "   ❌ Failed to create repo: $ERROR"
    exit 1
  fi
else
  echo "   ✅ Repo created: $REPO_URL"
fi

# ── Step 4: Add remote ────────────────────────────────────────
echo ""
echo "🔗 Setting remote origin..."
# Use PAT embedded in URL for authentication
REMOTE_URL="https://$PAT@github.com/$USERNAME/$REPO.git"

if git remote | grep -q "^origin$"; then
  git remote set-url origin "$REMOTE_URL"
  echo "   Updated existing remote."
else
  git remote add origin "$REMOTE_URL"
  echo "   Remote added."
fi

# ── Step 5: Stage and commit all files ────────────────────────
echo ""
echo "📦 Staging and committing project files..."
git add -A
git commit -m "chore: initial project setup — docs, design system, wireframes

- CLAUDE.md with full agent team definitions (Max, Sam, Iris, Leo, Wade, Cole, Nova, Rex, Quinn, Dana)
- PRD v1.1 with confirmed decisions
- Design system with 3 theme proposals (Mystic / Nature / Zen)
- Three simplified HTML wireframes (Design A/B/C)
- User stories, page flows, agent config" || echo "   Nothing new to commit."

# ── Step 6: Push to GitHub ────────────────────────────────────
echo ""
echo "🚀 Pushing to GitHub..."
git push -u origin main
echo ""
echo "✅ Done! Your repo is live at: https://github.com/$USERNAME/$REPO"
echo ""

# ── Step 7: Install auto-push post-commit hook ────────────────
echo "⚙️  Installing auto-push git hook..."
cat > .git/hooks/post-commit << 'HOOK'
#!/bin/bash
# Auto-push after every commit
BRANCH=$(git rev-parse --abbrev-ref HEAD)
echo "[Rex hook] Auto-pushing branch '$BRANCH' to origin..."
git push origin "$BRANCH" 2>&1
if [ $? -eq 0 ]; then
  echo "[Rex hook] ✅ Pushed successfully."
else
  echo "[Rex hook] ⚠️  Push failed — check your connection or PAT."
fi
HOOK

chmod +x .git/hooks/post-commit
echo "   ✅ Auto-push hook installed."
echo "   Every future 'git commit' will automatically push to GitHub."
echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  🎉 Setup complete! bracelet-store is on GitHub."
echo "  Repo: https://github.com/$USERNAME/$REPO"
echo "═══════════════════════════════════════════════════════════"
