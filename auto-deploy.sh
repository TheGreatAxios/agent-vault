#!/bin/bash

# Auto-deploy script for AgentVault
# Checks wallet balance and deploys when funded

set -e

export PATH="$HOME/.foundry/bin:$PATH"

WALLET_ADDRESS="0xBBae8664Ab84E065B9425a21D6dFB4458F51e616"
RPC_URL="https://sepolia.base.org"

echo "🔍 Checking wallet balance..."
BALANCE=$(node -e "const { ethers } = require('ethers'); const provider = new ethers.providers.JsonRpcProvider('$RPC_URL'); provider.getBalance('$WALLET_ADDRESS').then(b => console.log(ethers.utils.formatEther(b)))")

if [ "$(echo "$BALANCE > 0" | bc)" -eq 1 ]; then
  echo "✅ Wallet funded with $BALANCE ETH"
  echo "🚀 Deploying AgentVault..."

  # Deploy contract
  forge script script/Deploy.s.sol:DeployScript \
    --rpc-url $RPC_URL \
    --broadcast \
    -vvvv

  echo ""
  echo "✅ Deployment complete!"
  echo "📝 Check the output above for the deployed contract address"
  echo "🔧 Update CONTRACT_ADDRESS in index.html with the deployed address"
else
  echo "⏳ Wallet not funded yet (balance: $BALANCE ETH)"
  echo "💰 Please fund $WALLET_ADDRESS with testnet ETH"
  exit 1
fi
