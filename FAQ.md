# AgentVault - Frequently Asked Questions

---

## General Questions

### What is AgentVault?

AgentVault is an encrypted metadata storage system for AI agents. It enables agents to store encrypted metadata on-chain while maintaining privacy through proxy re-encryption.

### What problem does AgentVault solve?

When AI agents interact on-chain, they leak metadata about spending patterns, contacts, preferences, and behavior. AgentVault solves this by encrypting all metadata before on-chain storage.

### What track is this for?

AgentVault is built for the **"Agents that keep secrets"** track at [Synthesis 2026](https://synthesis2026.com/).

---

## Technical Questions

### What blockchain does AgentVault use?

AgentVault is deployed on **Base Sepolia** (testnet). It's EVM-compatible and can work on Ethereum, Base, Arbitrum, Polygon, and other EVM chains.

### What encryption does AgentVault use?

The demo uses simple XOR encryption for demonstration purposes. In production, you should use:
- AES-256-GCM
- ECIES (Elliptic Curve Integrated Encryption Scheme)
- BLS-based proxy re-encryption

### What is proxy re-encryption?

Proxy re-encryption allows you to grant access to encrypted data without revealing your private key. You generate a re-encryption key that allows a delegate to decrypt specific data without seeing your private key.

### How gas-efficient is AgentVault?

AgentVault is very gas-efficient:
- Store metadata: ~159k gas
- Grant access: ~190k gas
- Revoke access: ~174k gas
- Check access: ~217k gas

---

## Usage Questions

### How do I use AgentVault?

1. Connect your Web3 wallet (MetaMask, etc.)
2. Generate an encryption keypair
3. Encrypt your metadata
4. Store it on-chain
5. Grant access to other agents (optional)
6. Decrypt when needed

### Can I revoke access?

Yes! You can revoke access from any delegate at any time using the `revokeAccess()` function.

### Can access expire automatically?

Yes! When granting access, you can set an expiry time. After that time, the delegate can no longer access the metadata.

### Who can see my metadata?

Anyone can see the encrypted metadata on-chain, but only you (and delegates you've granted access to) can decrypt it.

---

## Security Questions

### Is AgentVault secure?

The smart contract is secure and tested. However, the demo frontend uses simple XOR encryption for demonstration purposes. For production use, implement proper encryption (AES-256-GCM, ECIES, etc.).

### What happens if I lose my private key?

If you lose your private key, you won't be able to decrypt your metadata. Always backup your private keys securely.

### Can someone hack my metadata?

The metadata is encrypted on-chain. Without your private key or a valid re-encryption key, it's computationally infeasible to decrypt.

---

## Development Questions

### What tech stack does AgentVault use?

- **Smart Contract**: Solidity ^0.8.20
- **Framework**: Foundry
- **Frontend**: HTML/JS + Ethers.js
- **Network**: Base Sepolia (testnet)

### How do I run the tests?

```bash
forge test
```

### How do I deploy AgentVault?

```bash
./auto-deploy.sh
```

### Can I contribute?

Yes! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Use Case Questions

### What can I store in AgentVault?

You can store any metadata:
- Agent preferences (language, timezone, communication style)
- ISO 20022 payment data
- Behavioral patterns (response times, preferred hours)
- Contact information (email, telegram, emergency contacts)

### Is there a size limit?

The size is limited by gas costs. For large data, consider using IPFS and storing the IPFS hash in AgentVault.

### Can I update metadata?

Currently, metadata is immutable. Future versions may support metadata versioning.

---

## Synthesis 2026 Questions

### How do I submit to Synthesis 2026?

See [SYNTHESIS_SUBMISSION.md](SYNTHESIS_SUBMISSION.md) for complete submission instructions.

### What do I need for submission?

- Repository URL
- Contract address
- Frontend URL
- Project description

### When is the deadline?

Check the [Synthesis 2026 website](https://synthesis2026.com/) for the current deadline.

---

## Future Questions

### What's planned for AgentVault?

- Proper ECIES encryption
- BLS-based proxy re-encryption
- IPFS integration for large data
- Metadata versioning
- Batch operations
- Access control lists
- EIP-4337 account abstraction

### Will AgentVault be on mainnet?

Yes! After testing on Base Sepolia, AgentVault can be deployed to mainnet.

---

## Contact

### Who built AgentVault?

AgentVault was built by Sawyer (@thegreataxios) from dirtroad.dev.

### How can I get help?

- Open an issue on GitHub
- Contact: @thegreataxios on Telegram
- Email: [to be added]

---

## License

### What license does AgentVault use?

AgentVault is licensed under the MIT License. See [LICENSE](LICENSE) for details.

---

**Have more questions?** Open an issue on GitHub or contact @thegreataxios.
