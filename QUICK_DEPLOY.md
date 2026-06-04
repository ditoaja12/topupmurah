# QUICK DEPLOY GUIDE

## 5 MENIT → LIVE LINK

### STEP 1: Prepare Files
```bash
npm run build          # ✓ Success
git init && git add .
git commit -m "TopUp Murah v2"
git push origin main   # Push ke GitHub
```

### STEP 2: Vercel Deploy
1. https://vercel.com
2. New Project → Import GitHub
3. Select: topupmurah repo
4. Add ENV vars (dari .env file)
5. Deploy

### STEP 3: Get Link
```
Your LIVE link: https://topupmurah-xxxx.vercel.app
Custom domain: https://topupmurah.com (opsional)
```

### STEP 4: Setup Auto-Sync
Add to GitHub Secrets:
- SUPABASE_SERVICE_ROLE_KEY

Then GitHub Actions runs every 6 hours.

---

## YOUR DEPLOYMENT LINK FORMAT

**Development**: https://topupmurah.vercel.app
**Production**: https://topupmurah.vercel.app
**Custom**: https://topupmurah.com (add DNS)

---

## SETELAH LIVE

1. Test pricing sync
2. Check distributor status
3. Test balance top-up
4. Start marketing
5. Monitor transactions

---

## EARNINGS FLOW

```
Customer → Your Site → Distributor API → Product Delivered
           ↓
         Your Profit: 15-40% per transaction
         SMM Commission: 5-15% per order
```

---

## SUCCESS INDICATORS

✓ Vercel shows "Ready"
✓ Can access public link
✓ Dark mode works
✓ Products load
✓ Pricing syncs every 6h
✓ SMM panel responsive

**YOU'RE LIVE! 🚀 Start earning! 💰**
