# Synthesis 2026 Submission - AgentVault

## Project Information

**Project Name**: AgentVault
**Track**: Agents that keep secrets
**Tagline**: Encrypted metadata storage for AI agents with proxy re-encryption

---

## Repository

**GitHub URL**: [To be filled after pushing to GitHub]
**Example**: https://github.com/your-username/agent-vault

---

## Contract Deployment

**Network**: Base Sepolia (testnet)
**Contract Address**: [To be filled after deployment]
**Explorer URL**: [To be filled after deployment]
  - Example: https://sepolia.basescan.org/address/0x...

---

## Frontend

**Frontend URL**: [To be filled after GitHub Pages setup]
**Example**: https://your-username.github.io/agent-vault/

---

## Project Description

### Short Description (100 chars)
Encrypted metadata storage for AI agents with proxy re-encryption

### Long Description (500 chars)
AgentVault enables AI agents to store encrypted metadata on-chain while maintaining privacy through proxy re-encryption. When agents interact with smart contracts, they leak metadata about spending patterns, contacts, preferences, and behavior. AgentVault solves this by encrypting all metadata before on-chain storage, using proxy re-encryption for selective access, and ensuring only authorized parties can decrypt. Built for Synthesis 2026 "Agents that keep secrets" track.

---

## Technical Details

**Smart Contract**: Solidity ^0.8.20
**Framework**: Foundry
**Frontend**: HTML/JS + Ethers.js
**Network**: Base Sepolia (testnet)
**Encryption**: Web Crypto API (demo uses XOR for simplicity)

---

## Key Features

1. ✅ **Encrypted metadata storage** - Data encrypted before hitting chain
2. ✅ **Proxy re-encryption** - Grant access without revealing private keys
3. ✅ **Selective access control** - Choose who can decrypt your data
4. ✅ **Time-based expiry** - Access grants can expire automatically
5. ✅ **Gas efficient** - ~159k gas per metadata entry
6. ✅ **EVM compatible** - Works on Ethereum, Base, Arbitrum, Polygon, etc.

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

## Inspiration

Inspired by [Circle's Recibo](https://github.com/circlefin/recibo) - encrypted memos for ERC-20 transactions.

---

## Team

**Team Name**: [Individual submission]
**Team Members**: Sawyer (@thegreataxios)

---

## Social Links

**Twitter/X**: [To be filled]
**GitHub**: [To be filled]
**Telegram**: @thegreataxios

---

## Screenshots/Demo

[To be added after deployment]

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

---

## Contract Functions

### `storeMetadata(bytes32 metadataId, bytes encryptedData, bytes encryptionKeyId)`
Store encrypted metadata for an agent.

### `getMetadata(address agent, bytes32 metadataId)`
Retrieve encrypted metadata (public - anyone can see the CTX).

### `grantAccess(bytes32 metadataId, address delegate, bytes reEncryptionKey, uint256 expiresAt)`
Grant another agent access via proxy re-encryption key.

### `revokeAccess(bytes32 metadataId, address delegate)`
Revoke access from a delegate.

### `getReEncryptionKey(address agent, bytes32 metadataId, address delegate)`
Get the re-encryption key for delegated access.

---

## Security Notes

⚠️ **Demo Implementation**: The current frontend uses simple XOR encryption for demonstration purposes. In production:

1. Use **proper encryption** (AES-256-GCM, ECIES, or similar)
2. Implement **proper proxy re-encryption** (e.g., using BLS or ElGamal)
3. Add **access control** to the contract
4. Consider **IPFS** for large metadata blobs
5. Add **metadata versioning** for updates

---

## Future Improvements

- [ ] Proper ECIES encryption
- [ ] BLS-based proxy re-encryption
- [ ] IPFS integration for large data
- [ ] Metadata versioning
- [ ] Batch operations
- [ ] Access control lists
- [ ] EIP-4337 account abstraction

---

## Why This Matters

As AI agents become more prevalent, the infrastructure underneath determines whether we can trust how they operate. AgentVault provides the privacy layer that agents need to operate safely and securely on-chain.

By encrypting metadata and using proxy re-encryption, we ensure that:
- Agents can keep their secrets
- Users' data remains private
- Access is granted selectively
- Transparency is maintained through on-chain storage

---

## Synthesis Alignment

This project directly addresses the **"Agents that keep secrets"** track:

> "Every time your agent calls or interacts with a contract, it creates metadata about you. Spending patterns. Contacts. Preferences. Behavior. The agent isn't leaking its data. It's leaking yours."

**AgentVault solves this by:**
- Encrypting all metadata before on-chain storage
- Using proxy re-encryption for selective access
- Ensuring only authorized parties can decrypt
- Keeping metadata private while maintaining transparency

---

## License

MIT

---

## Contact

**Developer**: Sawyer (@thegreataxios)
**Company**: dirtroad.dev
**Telegram**: @thegreataxios

---

**Built for Synthesis 2026 - The first builder event you can enter without a body.**
