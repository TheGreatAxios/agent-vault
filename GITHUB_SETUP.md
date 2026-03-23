# GitHub Repository Setup

## Option 1: Create New Repository (Manual)

1. Go to https://github.com/new
2. Repository name: `agent-vault`
3. Description: `Encrypted metadata storage for AI agents - Synthesis 2026 submission`
4. Public repository
5. Don't initialize with README (we have one)
6. Click "Create repository"

Then run:
```bash
cd /data/.nanobot/workspace/projects/synthesis-2026/agent-secrets
git remote add origin https://github.com/YOUR_USERNAME/agent-vault.git
git branch -M main
git push -u origin main
```

## Option 2: Use GitHub CLI (if available)

```bash
gh repo create agent-vault --public --source=. --remote=origin --push
```

## GitHub Pages Setup

After pushing to GitHub:

1. Go to repository Settings → Pages
2. Source: Deploy from a branch
3. Branch: `main` (or `master`)
4. Folder: `/ (root)`
5. Click Save

Your frontend will be available at:
`https://YOUR_USERNAME.github.io/agent-vault/`

## Update Frontend URL

After GitHub Pages is live, update the following in documentation:
- README.md
- SUBMISSION.md
- PROJECT_SUMMARY.md

Replace `https://...` with your actual GitHub Pages URL.

## Repository Structure

```
agent-vault/
├── src/
│   └── AgentVault.sol          # Smart contract
├── test/
│   └── AgentVault.t.sol        # Tests
├── script/
│   └── Deploy.s.sol            # Deployment script
├── index.html                  # Frontend
├── README.md                   # Documentation
├── SUBMISSION.md               # Synthesis submission
├── deploy.sh                   # Deployment script
├── auto-deploy.sh              # Auto-deploy script
└── check-balance.js            # Balance checker
```

## Security Notes

⚠️ **Never commit `.env` file** - it contains your private key!

The `.gitignore` is already configured to exclude:
- `.env`
- `out/` (build artifacts)
- `cache/` (Foundry cache)
- `node_modules/`
