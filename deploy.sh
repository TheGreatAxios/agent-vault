#!/bin/bash

# Deploy AgentVault to Base Sepolia

export PATH="$HOME/.foundry/bin:$PATH"

# Check if PRIVATE_KEY is set
if [ -z "$PRIVATE_KEY" ]; then
    echo "Error: PRIVATE_KEY environment variable not set"
    echo "Create a .env file with your private key:"
    echo "PRIVATE_KEY=0x..."
    exit 1
fi

# Deploy to Base Sepolia
forge script script/Deploy.s.sol:DeployScript \
    --rpc-url https://sepolia.base.org \
    --broadcast \
    --verify \
    -vvvv

echo ""
echo "Deployment complete!"
echo "Update CONTRACT_ADDRESS in index.html with the deployed address."
