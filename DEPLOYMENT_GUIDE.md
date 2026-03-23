# AgentVault Deployment Guide

Complete step-by-step guide for deploying AgentVault to Base Sepolia and submitting to Synthesis 2026.

---

## Prerequisites

✅ Foundry installed
✅ Node.js installed
✅ Git installed
✅ GitHub account

---

## Step 1: Fund Deployment Wallet

### Wallet Address
```
0xBBae8664Ab84E065B9425a21D6dFB4458F51e616
```

### Fund from Faucets
1. Go to: https://sepoliafaucet.com/
2. Enter wallet address
3. Click "Send me ETH"
4. Wait for confirmation (~30 seconds)

### Alternative Faucet
https://www.base.org/faucets

### Verify Funding
```bash
cd /data/.nanobot/workspace/projects/synthesis-2026/agent-secrets
node check-balance.js
```

Expected output:
```
Wallet: 0xBBae8664Ab84E065B9425a21D6dFB4458F51e616
Balance: 0.01 ETH
✅ Wallet is funded! Ready to deploy.
```

---

## Step 2: Deploy Contract

### Option A: Auto-Deploy (Recommended)
```bash
cd /data/.nanobot/workspace/projects/synthesis-2026/agent-secrets
./auto-deploy.sh
```

This script will:
1. Check wallet balance
2. Deploy contract if funded
3. Display deployed contract address

### Option B: Manual Deploy
```bash
cd /data/.nanobot/workspace/projects/synthesis-2026/agent-secrets
./deploy.sh
```

### Expected Output
```
[⠊] Compiling...
[⠒] Compiling 20 files with 0.8.20
[⠢] Solc 0.8.20 finished in 424.74ms
Compiler run successful!

Traces:
  [12345] DeployScript::run()
    ├─ [0] VM::startBroadcast(0x...)
    ├─ [0] → new AgentVault@0x...
    │    └─ ← 159142 bytes of code
    └─ [0] VM::stopBroadcast()

Script ran successfully.

## Setting up 1 EVM.
==========================
Chain 84532
Estimated gas price: 0.1 gwei
Estimated total gas used for script: 159142
Estimated amount required: 0.0000159142 ETH

==========================

✅ [Success] Invocation:

Sender: 0xBBae8664Ab84E065B9425a21D6dFB4458F51e616
Contract deployed to: 0x1234567890123456789012345678901234567890
Gas used: 159142

✅ Deployment complete!
📝 Update CONTRACT_ADDRESS in index.html with the deployed address.
```

### Save Contract Address
Copy the deployed contract address (e.g., `0x1234567890123456789012345678901234567890`)

---

## Step 3: Update Frontend

### Edit index.html
```bash
cd /data/.nanobot/workspace/projects/synthesis-2026/agent-secrets
nano index.html
```

### Find and Replace
Line 253:
```javascript
const CONTRACT_ADDRESS = "0x0000000000000000000000000000000000000000"; // Update after deployment
```

Replace with:
```javascript
const CONTRACT_ADDRESS = "0x1234567890123456789012345678901234567890"; // Your deployed address
```

### Test Frontend Locally
```bash
python3 -m http.server 8000
```

Open http://localhost:8000 in your browser

---

## Step 4: Push to GitHub

### Create GitHub Repository
1. Go to https://github.com/new
2. Repository name: `agent-vault`
3. Description: `Encrypted metadata storage for AI agents - Synthesis 2026 submission`
4. Public repository
5. Don't initialize with README
6. Click "Create repository"

### Add Remote and Push
```bash
cd /data/.nanobot/workspace/projects/synthesis-2026/agent-secrets
git remote add origin https://github.com/YOUR_USERNAME/agent-vault.git
git branch -M main
git push -u origin main
```

### Verify Repository
Visit: https://github.com/YOUR_USERNAME/agent-vault

---

## Step 5: Enable GitHub Pages

### Setup Pages
1. Go to repository Settings → Pages
2. Source: Deploy from a branch
3. Branch: `main`
4. Folder: `/ (root)`
5. Click Save

### Wait for Deployment
GitHub Pages will deploy in 1-2 minutes

### Access Frontend
```
https://YOUR_USERNAME.github.io/agent-vault/
```

---

## Step 6: Verify Deployment

### Check Contract on Explorer
```
https://sepolia.basescan.org/address/0x1234567890123456789012345678901234567890
```

### Test Frontend
1. Open GitHub Pages URL
2. Connect wallet
3. Generate keys
4. Encrypt and store metadata
5. Grant access
6. Decrypt metadata

---

## Step 7: Submit to Synthesis 2026

### Fill Submission Form
Use `SUBMISSION_FORM.md` as a template

### Required Information
- Repository URL
- Contract address
- Frontend URL
- Project description
- Technical details
- Test results

### Submit
Complete the Synthesis 2026 submission form with all information

---

## Troubleshooting

### Wallet Not Funded
- Wait 1-2 minutes for faucet transaction
- Check balance: `node check-balance.js`
- Try alternative faucet

### Deployment Fails
- Check wallet balance
- Verify RPC URL: `https://sepolia.base.org`
- Check private key in `.env`

### Frontend Not Working
- Verify contract address in `index.html`
- Check browser console for errors
- Ensure wallet is connected to Base Sepolia

### GitHub Pages Not Deploying
- Wait 2-3 minutes
- Check repository Settings → Pages for deployment status
- Verify `index.html` is in root directory

---

## Quick Reference

### Check Balance
```bash
node check-balance.js
```

### Deploy Contract
```bash
./auto-deploy.sh
```

### Update Frontend
Edit line 253 in `index.html`

### Push to GitHub
```bash
git push origin main
```

### Test Frontend
```bash
python3 -m http.server 8000
```

---

## Support

For issues or questions:
- Check STATUS.md for current status
- Review README.md for documentation
- Check test results: `forge test -vvv`

---

**Estimated Total Time**: 15-30 minutes (after wallet is funded)
