#!/bin/bash
# DEPLOY TOPUPMURAH - PRODUCTION READY

# 1. VERCEL SETUP
# https://vercel.com → New Project → Import GitHub
# Add Environment Variables:
VITE_SUPABASE_URL="https://xxxxx.supabase.co"
VITE_SUPABASE_ANON_KEY="eyJhbGc..."
VITE_APP_URL="https://topupmurah.vercel.app"

# 2. GITHUB ACTIONS - AUTO SYNC (Create .github/workflows/sync-prices.yml)
cat > .github/workflows/sync-prices.yml << 'EOF'
name: Sync Prices Every 6 Hours
on:
  schedule:
    - cron: '0 */6 * * *'
jobs:
  sync:
    runs-on: ubuntu-latest
    steps:
      - name: Trigger price sync
        run: |
          curl -X POST https://your-project.supabase.co/functions/v1/sync-distributor-prices \
            -H "Authorization: Bearer ${{ secrets.SUPABASE_SERVICE_ROLE_KEY }}" \
            -H "Content-Type: application/json" \
            -d '{"action":"sync-and-calculate"}'
EOF

# 3. ENV FILE
cat > .env << 'EOF'
VITE_SUPABASE_URL=https://xxxxx.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGc...
VITE_APP_URL=https://topupmurah.vercel.app
EOF

# 4. BUILD & TEST
npm run build
npm run preview

# 5. GIT INIT & PUSH
git init
git add .
git commit -m "TopUp Murah - Production Ready"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/topupmurah.git
git push -u origin main

# 6. DEPLOY STEPS
echo "=== DEPLOY CHECKLIST ==="
echo "1. Go to https://vercel.com"
echo "2. New Project → Import from GitHub"
echo "3. Select: topupmurah repository"
echo "4. Add Environment Variables (copy from .env)"
echo "5. Click Deploy"
echo ""
echo "6. Wait 1-2 minutes..."
echo "7. Get your PUBLIC LINK! 🎉"
echo ""
echo "=== LIVE LINK WILL BE ==="
echo "✓ https://topupmurah.vercel.app"
echo "✓ OR Custom: https://topupmurah.com"
