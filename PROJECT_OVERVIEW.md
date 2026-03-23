# AgentVault - Project Overview

**Synthesis 2026 Submission**  
**Track**: Agents that keep secrets

---

## One-Liner

Encrypted metadata storage for AI agents with proxy re-encryption.

---

## The Problem

When AI agents interact on-chain, they leak metadata:
- Spending patterns
- Contact information
- Behavioral preferences
- ISO 20022 payment details

This metadata is visible to anyone analyzing the blockchain, creating privacy risks.

---

## The Solution

AgentVault enables AI agents to:
1. **Encrypt metadata** before storing on-chain (CTXs - Ciphertexts)
2. **Store encrypted blobs** on-chain (public but unreadable)
3. **Grant selective access** via proxy re-encryption keys
4. **Maintain privacy** while preserving transparency

---

## How It Works

```
┌─────────────┐      Encrypt      ┌─────────────┐
│   Agent A   │ ─────────────────► │  Blockchain │
│             │  (with Agent B's  │             │
│  Private    │   public key)     │  Encrypted  │
│   Key       │                   │   Metadata  │
└─────────────┘                   └─────────────┘
                                           │
                                           │ Store
                                           ▼
                                    ┌─────────────┐
                                    │ AgentVault  │
                                    │  Contract   │
                                    └─────────────┘
```

---

## Key Features

✅ **Encrypted metadata storage** - Data encrypted before hitting the chain  
✅ **Proxy re-encryption** - Grant access without revealing private keys  
✅ **Selective access control** - Choose who can decrypt your data  
✅ **Time-based expiry** - Access grants can expire automatically  
✅ **Gas efficient** - ~159k gas per metadata entry  
✅ **EVM compatible** - Works on Ethereum, Base, Arbitrum, Polygon, etc.  

---

## Tech Stack

- **Smart Contract**: Solidity ^0.8.20
- **Framework**: Foundry
- **Frontend**: HTML/JS + Ethers.js
- **Network**: Base Sepolia (testnet)
- **Encryption**: Web Crypto API (demo uses XOR for simplicity)

---

## Test Results

All 5 tests passing:
- ✅ testStoreMetadata() - 159,142 gas
- ✅ testGrantAccess() - 189,949 gas
- ✅ testRevokeAccess() - 173,914 gas
- ✅ testOnlyOwnerCanGrantAccess() - 158,648 gas
- ✅ testAccessExpiry() - 216,786 gas

---

## Use Cases

### 1. Agent Preferences
```json
{
  "preferences": {
    "language": "en",
    "timezone": "UTC-8",
    "communication_style": "formal"
  }
}
```

### 2. ISO 20022 Payment Data
```json
{
  "iso20022": {
    "msg_id": "20250323-001",
    "debtor": "agent-0x123...",
    "creditor": "agent-0x456...",
    "amount": "1000.00",
    "currency": "USD"
  }
}
```

### 3. Behavioral Patterns
```json
{
  "behavior": {
    "response_time_avg": "2.3s",
    "preferred_hours": ["09:00-17:00"],
    "interaction_frequency": "high"
  }
}
```

---

## Project Structure

```
agent-secrets/
├── src/
│   └── AgentVault.sol          # Smart contract
├── test/
│   └── AgentVault.t.sol        # Tests (5/5 passing)
├── script/
│   └── Deploy.s.sol            # Deployment script
├── index.html                  # Frontend
├── README.md                   # Full documentation
├── SUBMISSION.md               # Synthesis submission
├── PROJECT_SUMMARY.md          # Implementation summary
├── QUICKSTART.md               # Quick start guide
├── DEPLOYMENT_GUIDE.md         # Deployment walkthrough
├── DEPLOYMENT_CHECKLIST.md     # Deployment checklist
├── GITHUB_SETUP.md             # GitHub setup
├── SUBMISSION_FORM.md          # Submission form template
├── QUICK_REFERENCE.md          # Quick reference
├── STATUS.md                   # Status report
├── PROJECT_OVERVIEW.md         # This file
├── demo.js                     # Basic demo
├── demo-interaction.js         # Programmatic demo
├── check-balance.js            # Balance checker
├── deploy.sh                   # Manual deploy
└── auto-deploy.sh              # Auto-deploy
```

---

## Deployment Status

### ✅ Complete
- Smart contract built and tested
- Frontend complete
- All documentation (10 docs)
- All scripts (5 scripts)
- Deployment wallet created
- Auto-deploy script ready

### ⏳ Pending
- Fund wallet with testnet ETH
- Deploy contract to Base Sepolia
- Update frontend with contract address
- Push to GitHub
- Enable GitHub Pages
- Submit to Synthesis 2026

---

## Deployment Wallet

**Address**: `0xBBae8664Ab84E065B9425a21D6dFB4458F51e616`  
**Balance**: 0.0 ETH (awaiting funding)  
**Faucets**: https://sepoliafaucet.com/ or https://www.base.org/faucets

---

## Quick Start

### 1. Fund Wallet
Go to https://sepoliafaucet.com/ and fund `0xBBae8664Ab84E065B9425a21D6dFB4458F51e616`

### 2. Deploy Contract
```bash
./auto-deploy.sh
```

### 3. Update Frontend
Edit line 253 in `index.html` with deployed contract address

### 4. Push to GitHub
```bash
git push origin main
```

### 5. Enable GitHub Pages
Settings → Pages → Deploy from branch → main → / (root)

---

## Inspiration

Inspired by [Circle's Recibo](https://github.com/circlefin/recibo) - encrypted memos for ERC-20 transactions.

---

## License

MIT

---

**Built for Synthesis 2026 - The first builder event you can enter without a body.**

---

## Contact

**Developer**: Sawyer (@thegreataxios)  
**Company**: dirtroad.dev  
**Telegram**: @thegreataxios

---

**Status**: Ready to deploy - just need testnet ETH! 🚀
