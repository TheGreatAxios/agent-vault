# AgentVault Quick Reference

## One-Liner Status
**Ready to deploy - just need testnet ETH!**

---

## Wallet Info
```
Address: 0xBBae8664Ab84E065B9425a21D6dFB4458F51e616
Balance: 0.0 ETH (awaiting funding)
```

## Fund Wallet
1. Go to: https://sepoliafaucet.com/
2. Enter: `0xBBae8664Ab84E065B9425a21D6dFB4458F51e616`
3. Click "Send me ETH"

## Auto-Deploy
```bash
cd /data/.nanobot/workspace/projects/synthesis-2026/agent-secrets
./auto-deploy.sh
```

## Check Balance
```bash
node check-balance.js
```

## Manual Deploy
```bash
./deploy.sh
```

## Test Results
```
✅ testStoreMetadata() - 159,142 gas
✅ testGrantAccess() - 189,949 gas
✅ testRevokeAccess() - 173,914 gas
✅ testOnlyOwnerCanGrantAccess() - 158,648 gas
✅ testAccessExpiry() - 216,786 gas
```

## Key Files
- `src/AgentVault.sol` - Smart contract
- `index.html` - Frontend
- `test/AgentVault.t.sol` - Tests
- `deploy.sh` - Deployment script
- `auto-deploy.sh` - Auto-deploy (checks balance first)
- `STATUS.md` - Full status report

## Documentation
- `README.md` - Full documentation
- `SUBMISSION.md` - Synthesis 2026 submission
- `QUICKSTART.md` - Quick start guide
- `DEPLOYMENT_CHECKLIST.md` - Deployment steps
- `GITHUB_SETUP.md` - GitHub setup

## After Deployment
1. Update `CONTRACT_ADDRESS` in `index.html` (line 253)
2. Push to GitHub
3. Enable GitHub Pages
4. Submit to Synthesis 2026

---

**That's it! Fund the wallet and everything else is automated.** 🚀
