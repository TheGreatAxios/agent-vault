# Contributing to AgentVault

Thank you for your interest in contributing to AgentVault! This document provides guidelines and instructions for contributing to the project.

---

## 🤝 How to Contribute

### Reporting Bugs

If you find a bug, please open an issue on GitHub with:
- A clear description of the bug
- Steps to reproduce the bug
- Expected behavior vs. actual behavior
- Screenshots or error messages (if applicable)

### Suggesting Enhancements

We welcome suggestions for improvements! Please open an issue with:
- A clear description of the enhancement
- Why this enhancement would be useful
- Any potential implementation ideas

### Pull Requests

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/amazing-feature`)
3. **Make your changes**
4. **Run tests** (`forge test`)
5. **Commit your changes** (`git commit -m 'Add amazing feature'`)
6. **Push to the branch** (`git push origin feature/amazing-feature`)
7. **Open a Pull Request**

---

## 📋 Development Guidelines

### Code Style

- Follow Solidity style guidelines
- Use meaningful variable and function names
- Add comments for complex logic
- Keep functions small and focused

### Testing

- Write tests for all new features
- Ensure all tests pass before submitting PR
- Aim for high test coverage
- Test edge cases and error conditions

### Documentation

- Update README.md if adding new features
- Add comments to complex code
- Update relevant documentation files
- Keep documentation in sync with code changes

---

## 🧪 Testing

```bash
# Run all tests
forge test

# Run tests with gas reporting
forge test --gas-report

# Run specific test
forge test --match-test testStoreMetadata

# Run tests with verbose output
forge test -vvv
```

---

## 📝 Commit Messages

Follow conventional commit format:

```
feat: add new feature
fix: resolve bug in metadata storage
docs: update README with new instructions
test: add tests for access control
refactor: improve code structure
```

---

## 🏗️ Project Structure

```
agent-secrets/
├── src/                    # Smart contracts
│   └── AgentVault.sol
├── test/                   # Tests
│   └── AgentVault.t.sol
├── script/                 # Deployment scripts
│   └── Deploy.s.sol
├── lib/                    # Dependencies
│   └── forge-std/
├── index.html              # Frontend
├── docs/                   # Documentation
└── scripts/                # Utility scripts
```

---

## 🎯 Areas for Contribution

### High Priority
- [ ] Implement proper ECIES encryption
- [ ] Add BLS-based proxy re-encryption
- [ ] Improve test coverage
- [ ] Add more comprehensive documentation

### Medium Priority
- [ ] IPFS integration for large data
- [ ] Metadata versioning
- [ ] Batch operations
- [ ] Access control lists

### Low Priority
- [ ] EIP-4337 account abstraction
- [ ] Multi-chain support
- [ ] Advanced analytics dashboard

---

## 📞 Getting Help

If you need help:
- Open an issue on GitHub
- Contact the maintainer: @thegreataxios
- Join our community discussions

---

## 📄 License

By contributing to AgentVault, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to AgentVault! 🚀
