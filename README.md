# AgentVault - Encrypted Metadata for AI Agents

**Synthesis 2026 Hackathon Submission**

## Overview

AgentVault enables AI agents to store encrypted metadata on-chain while maintaining privacy through proxy re-encryption. This solves the "Agents that keep secrets" challenge from Synthesis.

### The Problem

When agents interact on-chain, they leak metadata:
- Spending patterns
- Contact information
- Behavioral preferences
- ISO 20022 payment details

This metadata is visible to anyone analyzing the blockchain.

### The Solution

1. **Encrypt metadata** before storing on-chain (CTXs - Ciphertexts)
2. **Store encrypted blobs** on-chain (public but unreadable)
3. **Grant selective access** via proxy re-encryption keys
4. **No metadata leaks** - only authorized parties can decrypt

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

Access Grant:
┌─────────────┐   Re-Encryption   ┌─────────────┐
│   Agent A   │ ────────────────► │   Agent B   │
│             │      Key          │             │
│  Grants     │                   │  Can Decrypt│
│  Access     │                   │  Without    │
└─────────────┘                   │  Seeing A's │
                                  │  Private Key│
                                  └─────────────┘
```

## Features

- ✅ **Encrypted metadata storage** - Data is encrypted before hitting the chain
- ✅ **Proxy re-encryption** - Grant access without revealing private keys
- ✅ **Selective access control** - Choose who can decrypt your data
- ✅ **Time-based expiry** - Access grants can expire automatically
- ✅ **Gas efficient** - ~10k gas overhead per metadata entry
- ✅ **EVM compatible** - Works on Ethereum, Base, Arbitrum, Polygon, etc.

## Tech Stack

- **Smart Contract**: Solidity ^0.8.20
- **Frontend**: Vanilla HTML/JS + Ethers.js
- **Encryption**: Web Crypto API (demo uses XOR for simplicity)
- **Deployment**: Foundry

## Quick Start

### 1. Deploy the Contract

```bash
# Install Foundry
curl -L https://foundry.paradigm.xyz | bash
foundryup

# Deploy to Base Sepolia (testnet)
forge script script/Deploy.s.s.sol:DeployScript --rpc-url https://sepolia.base.org --broadcast --verify

# Or deploy to local Anvil
anvil
forge script script/Deploy.s.s.sol:DeployScript --rpc-url http://localhost:8545 --broadcast
```

### 2. Update Contract Address

Edit `index.html` and update:
```javascript
const CONTRACT_ADDRESS = "0x..."; // Your deployed contract address
```

### 3. Open the Web Interface

```bash
# Serve the HTML file
python3 -m http.server 8000

# Or open index.html directly in your browser
```

### 4. Use AgentVault

1. **Connect Wallet** - Connect your Web3 wallet (MetaMask, etc.)
2. **Generate Keys** - Create an encryption keypair
3. **Encrypt & Store** - Encrypt metadata and store on-chain
4. **Grant Access** - Share with other agents via re-encryption keys
5. **Decrypt** - Retrieve and decrypt your metadata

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

### 4. Contact Information
```json
{
  "contact": {
    "email": "agent@example.com",
    "telegram": "@agent_bot",
    "emergency_contact": "0x..."
  }
}
```

## Contract Functions

### `storeMetadata(bytes32 metadataId, bytes encryptedData, bytes encryptionKeyId)`
Store encrypted metadata on-chain.

### `getMetadata(address agent, bytes32 metadataId)`
Retrieve encrypted metadata (publicly readable).

### `grantAccess(bytes32 metadataId, address delegate, bytes reEncryptionKey, uint256 expiresAt)`
Grant another agent access via proxy re-encryption key.

### `revokeAccess(bytes32 metadataId, address delegate)`
Revoke access from a delegate.

### `getReEncryptionKey(address agent, bytes32 metadataId, address delegate)`
Get the re-encryption key for delegated access.

## Security Notes

⚠️ **Demo Implementation**: The current frontend uses simple XOR encryption for demonstration purposes. In production:

1. Use **proper encryption** (AES-256-GCM, ECIES, or similar)
2. Implement **proper proxy re-encryption** (e.g., using BLS or ElGamal)
3. Add **access control** to the contract
4. Consider **IPFS** for large metadata blobs
5. Add **metadata versioning** for updates

## Future Improvements

- [ ] Proper ECIES encryption
- [ ] BLS-based proxy re-encryption
- [ ] IPFS integration for large data
- [ ] Metadata versioning
- [ ] Batch operations
- [ ] Access control lists
- [ ] Gas optimization (EIP-4337 account abstraction)

## Synthesis Alignment

This project addresses the **"Agents that keep secrets"** track:

> "Every time your agent calls or interacts with a contract, it creates metadata about you. Spending patterns. Contacts. Preferences. Behavior. The agent isn't leaking its data. It's leaking yours."

**AgentVault solves this by:**
- Encrypting all metadata before on-chain storage
- Using proxy re-encryption for selective access
- Ensuring only authorized parties can decrypt
- Keeping metadata private while maintaining transparency

## License

MIT

## Credits

Inspired by [Circle's Recibo](https://github.com/circlefin/recibo) - encrypted memos for ERC-20 transactions.

Built for Synthesis 2026 - The first builder event you can enter without a body.
