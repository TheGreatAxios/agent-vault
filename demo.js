/**
 * AgentVault Demo Script
 * Shows how to interact with the AgentVault contract programmatically
 */

const { ethers } = require("ethers");

// Contract ABI (minimal)
const contractABI = [
    "function storeMetadata(bytes32 metadataId, bytes calldata encryptedData, bytes calldata encryptionKeyId) external",
    "function getMetadata(address agent, bytes32 metadataId) external view returns (bytes memory, bytes memory, uint256)",
    "function grantAccess(bytes32 metadataId, address delegate, bytes calldata reEncryptionKey, uint256 expiresAt) external",
    "function getAgentMetadataIds(address agent) external view returns (bytes32[])"
];

// Configuration
const CONTRACT_ADDRESS = "0x..."; // Update after deployment
const RPC_URL = "https://sepolia.base.org";
const PRIVATE_KEY = "0x..."; // Your private key

async function main() {
    // Connect to provider
    const provider = new ethers.providers.JsonRpcProvider(RPC_URL);
    const wallet = new ethers.Wallet(PRIVATE_KEY, provider);
    const contract = new ethers.Contract(CONTRACT_ADDRESS, contractABI, wallet);

    console.log("Connected as:", wallet.address);

    // Example 1: Store metadata
    console.log("\n=== Storing Metadata ===");
    const metadataId = ethers.utils.formatBytes32String("agent-preferences-v1");
    const metadataContent = JSON.stringify({
        preferences: {
            language: "en",
            timezone: "UTC-8",
            communication_style: "formal"
        }
    });

    // Simple encryption (use proper encryption in production!)
    const encryptionKey = "demo-key-123456789012345678901234";
    const encryptedData = simpleEncrypt(metadataContent, encryptionKey);
    const encryptedBytes = ethers.utils.hexlify(ethers.utils.toUtf8Bytes(encryptedData));
    const encryptionKeyId = ethers.utils.hexlify(ethers.utils.toUtf8Bytes(encryptionKey.slice(0, 32)));

    const tx = await contract.storeMetadata(metadataId, encryptedBytes, encryptionKeyId);
    console.log("Transaction hash:", tx.hash);
    await tx.wait();
    console.log("✓ Metadata stored!");

    // Example 2: Retrieve metadata
    console.log("\n=== Retrieving Metadata ===");
    const [storedData, storedKeyId, timestamp] = await contract.getMetadata(wallet.address, metadataId);
    console.log("Timestamp:", new Date(timestamp * 1000).toISOString());
    console.log("Encrypted data length:", storedData.length);

    // Decrypt
    const storedEncrypted = ethers.utils.toUtf8String(storedData);
    const decrypted = simpleDecrypt(storedEncrypted, encryptionKey);
    console.log("Decrypted content:", decrypted);

    // Example 3: List all metadata
    console.log("\n=== Listing All Metadata ===");
    const metadataIds = await contract.getAgentMetadataIds(wallet.address);
    console.log("Total metadata entries:", metadataIds.length);
    for (const id of metadataIds) {
        const idStr = ethers.utils.parseBytes32String(id);
        console.log("  -", idStr);
    }

    // Example 4: Grant access
    console.log("\n=== Granting Access ===");
    const delegateAddress = "0x..."; // Delegate address
    const reEncryptionKey = "re-encryption-key-demo";
    const reKeyBytes = ethers.utils.hexlify(ethers.utils.toUtf8Bytes(reEncryptionKey));

    const grantTx = await contract.grantAccess(
        metadataId,
        delegateAddress,
        reKeyBytes,
        0 // Never expires
    );
    console.log("Grant access transaction:", grantTx.hash);
    await grantTx.wait();
    console.log("✓ Access granted to", delegateAddress);
}

// Simple XOR encryption (for demo only!)
function simpleEncrypt(text, key) {
    let result = '';
    for (let i = 0; i < text.length; i++) {
        result += String.fromCharCode(text.charCodeAt(i) ^ key.charCodeAt(i % key.length));
    }
    return Buffer.from(result).toString('base64');
}

function simpleDecrypt(encrypted, key) {
    const text = Buffer.from(encrypted, 'base64').toString();
    let result = '';
    for (let i = 0; i < text.length; i++) {
        result += String.fromCharCode(text.charCodeAt(i) ^ key.charCodeAt(i % key.length));
    }
    return result;
}

// Run the demo
main().catch(console.error);
