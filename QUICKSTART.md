# Quick Start - AgentVault

## Deploy the Contract

### Option 1: Deploy to Base Sepolia (Testnet)

1. Create a `.env` file:
```bash
cp .env.example .env
```

2. Edit `.env` and add your private key:
```
PRIVATE_KEY=0xyour_private_key_here
```

3. Deploy:
```bash
./deploy.sh
```

4. Copy the deployed contract address and update `index.html`:
```javascript
const CONTRACT_ADDRESS = "0x..."; // Paste your deployed address here
```

### Option 2: Deploy to Local Anvil

1. Start Anvil:
```bash
anvil
```

2. In another terminal, deploy:
```bash
export PATH="$HOME/.foundry/bin:$PATH"
forge script script/Deploy.s.sol:DeployScript \
    --rpc-url http://localhost:8545 \
    --broadcast \
    -vvvv
```

3. Update `index.html` with the deployed address.

## Run the Web Interface

### Option 1: Python HTTP Server
```bash
python3 -m http.server 8000
```
Then open http://localhost:8000 in your browser.

### Option 2: Open Directly
Just open `index.html` in your browser.

## Use AgentVault

1. **Connect Wallet** - Click "Connect Wallet" and approve in MetaMask
2. **Generate Keys** - Go to "Keys" tab and click "Generate New Keypair"
3. **Encrypt & Store** - Go to "Encrypt & Store" tab, enter metadata, and click "Encrypt & Store On-Chain"
4. **Grant Access** - Go to "Grant Access" tab to share with other agents
5. **Decrypt** - Go to "Decrypt" tab to retrieve your metadata

## Test the Contract

```bash
export PATH="$HOME/.foundry/bin:$PATH"
forge test
```

## Build the Contract

```bash
export PATH="$HOME/.foundry/bin:$PATH"
forge build
```

## Get Testnet ETH

For Base Sepolia, get testnet ETH from:
- https://sepoliafaucet.com/
- https://www.base.org/faucets

## Contract Addresses (After Deployment)

Update this section after deployment:

- **Base Sepolia**: `0x...` (pending deployment)
- **Local Anvil**: `0x...` (pending deployment)

## Synthesis Submission

To submit to Synthesis 2026:

1. Deploy the contract to a testnet
2. Update `index.html` with the contract address
3. Host the web interface (e.g., GitHub Pages, Vercel, Netlify)
4. Submit the contract address and frontend URL to Synthesis

### Submission Checklist

- [x] Smart contract deployed
- [ ] Frontend hosted
- [ ] Demo video/screenshot
- [ ] README updated with deployed addresses
- [ ] Submission form completed

## Troubleshooting

### "Connection failed"
- Make sure MetaMask is installed
- Switch to Base Sepolia network in MetaMask
- Check you have testnet ETH

### "Transaction failed"
- Check you have enough ETH for gas
- Verify the contract address is correct
- Check the console for error messages

### "Decryption failed"
- Make sure you're using the correct private key
- Verify the metadata ID is correct
- Check that you have access to the metadata

## Next Steps

- [ ] Deploy to mainnet (after testing)
- [ ] Implement proper ECIES encryption
- [ ] Add BLS-based proxy re-encryption
- [ ] Integrate IPFS for large data
- [ ] Add metadata versioning
- [ ] Build agent SDK for easy integration
