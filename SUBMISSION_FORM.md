# Synthesis 2026 Submission Form Data

## Project Information

**Project Name**: AgentVault
**Track**: Agents that keep secrets
**Tagline**: Encrypted metadata storage for AI agents

## Repository

**GitHub URL**: [To be filled after pushing to GitHub]
**Example**: https://github.com/your-username/agent-vault

## Contract Deployment

**Network**: Base Sepolia (testnet)
**Contract Address**: [To be filled after deployment]
**Explorer URL**: [To be filled after deployment]
  - Example: https://sepolia.basescan.org/address/0x...

## Frontend

**Frontend URL**: [To be filled after GitHub Pages setup]
**Example**: https://your-username.github.io/agent-vault/

## Project Description

**Short Description (100 chars)**:
Encrypted metadata storage for AI agents with proxy re-encryption

**Long Description (500 chars)**:
AgentVault enables AI agents to store encrypted metadata on-chain while maintaining privacy through proxy re-encryption. When agents interact with smart contracts, they leak metadata about spending patterns, contacts, preferences, and behavior. AgentVault solves this by encrypting all metadata before on-chain storage, using proxy re-encryption for selective access, and ensuring only authorized parties can decrypt. Built for Synthesis 2026 "Agents that keep secrets" track.

## Technical Details

**Smart Contract**: Solidity ^0.8.20
**Framework**: Foundry
**Frontend**: HTML/JS + Ethers.js
**Network**: Base Sepolia
**Encryption**: Web Crypto API (demo uses XOR for simplicity)

## Key Features

1. ✅ Encrypted metadata storage on-chain
2. ✅ Proxy re-encryption for selective access
3. ✅ Time-based access expiry
4. ✅ Gas efficient (~159k gas per metadata entry)
5. ✅ EVM compatible (works on Ethereum, Base, Arbitrum, Polygon, etc.)

## Test Results

All 5 tests passing:
- testStoreMetadata() - 159,142 gas
- testGrantAccess() - 189,949 gas
- testRevokeAccess() - 173,914 gas
- testOnlyOwnerCanGrantAccess() - 158,648 gas
- testAccessExpiry() - 216,786 gas

## Use Cases

1. **Agent Preferences** - Language, timezone, communication style
2. **ISO 20022 Payment Data** - Encrypted payment information
3. **Behavioral Patterns** - Response times, preferred hours
4. **Contact Information** - Email, telegram, emergency contacts

## Inspiration

Inspired by Circle's Recibo - encrypted memos for ERC-20 transactions.

## Team

**Team Name**: [Individual submission]
**Team Members**: Sawyer (@thegreataxios)

## Social Links

**Twitter/X**: [To be filled]
**GitHub**: [To be filled]
**Telegram**: @thegreataxios

## Screenshots/Demo

[To be added after deployment]

---

## Submission Checklist

- [ ] Repository URL
- [ ] Contract address
- [ ] Frontend URL
- [ ] Project description
- [ ] Technical details
- [ ] Test results
- [ ] Screenshots/demo
- [ ] Social links

## Notes

- All tests passing ✅
- Ready to deploy as soon as wallet is funded
- Auto-deploy script will handle deployment automatically
- Full documentation available in repository
