const { ethers } = require('ethers');

const WALLET_ADDRESS = '0xBBae8664Ab84E065B9425a21D6dFB4458F51e616';
const RPC_URL = 'https://sepolia.base.org';

async function checkBalance() {
  const provider = new ethers.providers.JsonRpcProvider(RPC_URL);
  const balance = await provider.getBalance(WALLET_ADDRESS);
  const balanceEth = ethers.utils.formatEther(balance);

  console.log(`Wallet: ${WALLET_ADDRESS}`);
  console.log(`Balance: ${balanceEth} ETH`);

  if (parseFloat(balanceEth) > 0) {
    console.log('✅ Wallet is funded! Ready to deploy.');
    process.exit(0);
  } else {
    console.log('⏳ Waiting for funding...');
    process.exit(1);
  }
}

checkBalance().catch(console.error);
