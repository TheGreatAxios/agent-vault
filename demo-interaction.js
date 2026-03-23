/**
 * AgentVault Demo - Programmatic Interaction
 *
 * This script demonstrates how to interact with the AgentVault contract
 * programmatically using ethers.js
 */

const { ethers } = require('ethers');

// Configuration
const RPC_URL = 'https://sepolia.base.org';
const CONTRACT_ADDRESS = '0x0000000000000000000000000000000000000000'; // Update after deployment

// Contract ABI (only the functions we need)
const contractABI = [
  'function storeMetadata(bytes32 metadataId, bytes encryptedData, bytes encryptionKeyId) external',
  'function getMetadata(address agent, bytes32 metadataId) external view returns (bytes, bytes, uint256)',
  'function grantAccess(bytes32 metadataId, address delegate, bytes reEncryptionKey, uint256 expiresAt) external',
  'function revokeAccess(bytes32 metadataId, address delegate) external',
  'function getReEncryptionKey(address agent, bytes32 metadataId, address delegate) external view returns (bytes, uint256)',
  'function getAgentMetadataIds(address agent) external view returns (bytes32[])',
  'function metadataExists(address agent, bytes32 metadataId) external view returns (bool)'
];

// Simple XOR encryption for demo (NOT secure for production!)
function encrypt(data, key) {
  const dataBytes = ethers.utils.toUtf8Bytes(data);
  const keyBytes = ethers.utils.toUtf8Bytes(key);
  const encrypted = [];

  for (let i = 0; i < dataBytes.length; i++) {
    encrypted.push(dataBytes[i] ^ keyBytes[i % keyBytes.length]);
  }

  return ethers.utils.hexlify(encrypted);
}

// Simple XOR decryption for demo
function decrypt(encryptedHex, key) {
  const encrypted = ethers.utils.arrayify(encryptedHex);
  const keyBytes = ethers.utils.toUtf8Bytes(key);
  const decrypted = [];

  for (let i = 0; i < encrypted.length; i++) {
    decrypted.push(encrypted[i] ^ keyBytes[i % keyBytes.length]);
  }

  return ethers.utils.toUtf8String(decrypted);
}

async function main() {
  console.log('🔐 AgentVault Demo\n');

  // Connect to provider
  const provider = new ethers.providers.JsonRpcProvider(RPC_URL);
  console.log('✅ Connected to Base Sepolia\n');

  // Create wallet (for demo, use a random wallet)
  const wallet = ethers.Wallet.createRandom().connect(provider);
  console.log(`📝 Demo Wallet: ${wallet.address}\n`);

  // Connect to contract
  const contract = new ethers.Contract(CONTRACT_ADDRESS, contractABI, wallet);
  console.log(`📜 Contract: ${CONTRACT_ADDRESS}\n`);

  // Example metadata
  const metadata = {
    preferences: {
      language: 'en',
      timezone: 'UTC-8',
      communication_style: 'formal'
    }
  };

  const metadataJson = JSON.stringify(metadata);
  const encryptionKey = 'demo-secret-key-123';
  const metadataId = ethers.utils.keccak256(ethers.utils.toUtf8Bytes('agent-preferences'));

  console.log('📦 Metadata to store:');
  console.log(metadataJson);
  console.log();

  // Encrypt metadata
  console.log('🔒 Encrypting metadata...');
  const encryptedData = encrypt(metadataJson, encryptionKey);
  console.log(`Encrypted: ${encryptedData}`);
  console.log();

  // Store metadata
  console.log('💾 Storing metadata on-chain...');
  try {
    const tx = await contract.storeMetadata(
      metadataId,
      encryptedData,
      ethers.utils.toUtf8Bytes('key-id-1')
    );
    console.log(`Transaction hash: ${tx.hash}`);
    await tx.wait();
    console.log('✅ Metadata stored!\n');
  } catch (error) {
    console.log('❌ Error storing metadata:', error.message);
    console.log('Note: This is expected if contract is not deployed yet.\n');
    return;
  }

  // Retrieve metadata
  console.log('🔍 Retrieving metadata...');
  const [storedData, keyId, timestamp] = await contract.getMetadata(wallet.address, metadataId);
  console.log(`Stored data: ${storedData}`);
  console.log(`Key ID: ${ethers.utils.toUtf8String(keyId)}`);
  console.log(`Timestamp: ${new Date(timestamp * 1000).toISOString()}`);
  console.log();

  // Decrypt metadata
  console.log('🔓 Decrypting metadata...');
  const decrypted = decrypt(storedData, encryptionKey);
  console.log('Decrypted:');
  console.log(decrypted);
  console.log();

  // Grant access to another agent
  const delegateAddress = '0x1234567890123456789012345678901234567890';
  const reEncryptionKey = ethers.utils.toUtf8Bytes('re-encryption-key');
  const expiresAt = Math.floor(Date.now() / 1000) + 3600; // 1 hour from now

  console.log('🔑 Granting access to delegate...');
  try {
    const tx = await contract.grantAccess(
      metadataId,
      delegateAddress,
      reEncryptionKey,
      expiresAt
    );
    console.log(`Transaction hash: ${tx.hash}`);
    await tx.wait();
    console.log('✅ Access granted!\n');
  } catch (error) {
    console.log('❌ Error granting access:', error.message);
    console.log();

    // Check if metadata exists
    const exists = await contract.metadataExists(wallet.address, metadataId);
    console.log(`Metadata exists: ${exists}`);
  }

  console.log('🎉 Demo complete!');
}

// Run demo
main().catch(console.error);
