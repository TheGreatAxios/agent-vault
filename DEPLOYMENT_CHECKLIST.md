# AgentVault Deployment Checklist

## Pre-Deployment ✅
- [x] Smart contract written and tested
- [x] All 5 tests passing
- [x] Frontend complete
- [x] Documentation complete
- [x] Foundry installed
- [x] Deployment scripts ready
- [x] Git repository committed

## Deployment Steps

### 1. Fund Wallet ⏳
- [ ] Fund `0xBBae8664Ab84E065B9425a21D6dFB4458F51e616` with testnet ETH
- Faucets:
  - https://sepoliafaucet.com/
  - https://www.base.org/faucets

### 2. Deploy Contract ⏳
- [ ] Run `./deploy.sh`
- [ ] Copy deployed contract address
- [ ] Verify contract on Base Sepolia Explorer

### 3. Update Frontend ⏳
- [ ] Update `CONTRACT_ADDRESS` in `index.html` (line 253)
- [ ] Test frontend locally

### 4. Host Frontend ⏳
- [ ] Push to GitHub
- [ ] Enable GitHub Pages
- [ ] Verify frontend is accessible

### 5. Submit to Synthesis ⏳
- [ ] Get contract address
- [ ] Get frontend URL
- [ ] Get repository URL
- [ ] Submit to Synthesis 2026

## Post-Deployment
- [ ] Monitor contract on Base Sepolia Explorer
- [ ] Test all frontend functions
- [ ] Update documentation with deployed addresses

## Gas Estimates
- Store metadata: ~159k gas
- Grant access: ~190k gas
- Revoke access: ~174k gas
- Check access: ~217k gas

## Deployment Cost
- Estimated: ~0.01 ETH (testnet, free)
