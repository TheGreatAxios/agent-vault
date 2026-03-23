// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title AgentVault
 * @notice Encrypted metadata storage for AI agents
 * @dev Agents store encrypted data (CTXs) on-chain with selective access via re-encryption keys
 */
contract AgentVault {
    struct Metadata {
        bytes encryptedData;      // The encrypted ciphertext
        bytes encryptionKeyId;     // Identifier for the encryption key used
        uint256 timestamp;
        address owner;
    }

    struct AccessGrant {
        bytes reEncryptionKey;     // Proxy re-encryption key for delegate access
        uint256 expiresAt;
    }

    // Mapping: agent address => metadata ID => Metadata
    mapping(address => mapping(bytes32 => Metadata)) public metadata;

    // Mapping: agent address => metadata ID => delegate address => AccessGrant
    mapping(address => mapping(bytes32 => mapping(address => AccessGrant))) public accessGrants;

    // Mapping: agent address => list of metadata IDs
    mapping(address => bytes32[]) public agentMetadataIds;

    // Events
    event MetadataStored(address indexed agent, bytes32 indexed metadataId, bytes encryptionKeyId);
    event AccessGranted(address indexed agent, bytes32 indexed metadataId, address indexed delegate, uint256 expiresAt);
    event AccessRevoked(address indexed agent, bytes32 indexed metadataId, address indexed delegate);

    /**
     * @notice Store encrypted metadata for an agent
     * @param metadataId Unique identifier for this metadata
     * @param encryptedData The encrypted ciphertext (CTX)
     * @param encryptionKeyId ID of the encryption key used
     */
    function storeMetadata(
        bytes32 metadataId,
        bytes calldata encryptedData,
        bytes calldata encryptionKeyId
    ) external {
        require(metadata[msg.sender][metadataId].timestamp == 0, "Metadata already exists");

        metadata[msg.sender][metadataId] = Metadata({
            encryptedData: encryptedData,
            encryptionKeyId: encryptionKeyId,
            timestamp: block.timestamp,
            owner: msg.sender
        });

        agentMetadataIds[msg.sender].push(metadataId);

        emit MetadataStored(msg.sender, metadataId, encryptionKeyId);
    }

    /**
     * @notice Grant access to another agent via proxy re-encryption key
     * @param metadataId The metadata to grant access to
     * @param delegate The agent address to grant access to
     * @param reEncryptionKey The proxy re-encryption key
     * @param expiresAt When the access expires (0 = never)
     */
    function grantAccess(
        bytes32 metadataId,
        address delegate,
        bytes calldata reEncryptionKey,
        uint256 expiresAt
    ) external {
        require(metadata[msg.sender][metadataId].owner == msg.sender, "Not owner");
        require(delegate != address(0), "Invalid delegate");
        require(expiresAt == 0 || expiresAt > block.timestamp, "Invalid expiry");

        accessGrants[msg.sender][metadataId][delegate] = AccessGrant({
            reEncryptionKey: reEncryptionKey,
            expiresAt: expiresAt
        });

        emit AccessGranted(msg.sender, metadataId, delegate, expiresAt);
    }

    /**
     * @notice Revoke access from a delegate
     * @param metadataId The metadata to revoke access from
     * @param delegate The agent address to revoke access from
     */
    function revokeAccess(bytes32 metadataId, address delegate) external {
        require(metadata[msg.sender][metadataId].owner == msg.sender, "Not owner");

        delete accessGrants[msg.sender][metadataId][delegate];

        emit AccessRevoked(msg.sender, metadataId, delegate);
    }

    /**
     * @notice Get encrypted metadata (public - anyone can see the CTX)
     * @param agent The agent address
     * @param metadataId The metadata ID
     */
    function getMetadata(address agent, bytes32 metadataId)
        external
        view
        returns (bytes memory, bytes memory, uint256)
    {
        Metadata storage m = metadata[agent][metadataId];
        require(m.timestamp != 0, "Metadata not found");
        return (m.encryptedData, m.encryptionKeyId, m.timestamp);
    }

    /**
     * @notice Get re-encryption key for delegated access
     * @param agent The agent address
     * @param metadataId The metadata ID
     * @param delegate The delegate address
     */
    function getReEncryptionKey(address agent, bytes32 metadataId, address delegate)
        external
        view
        returns (bytes memory, uint256)
    {
        AccessGrant storage grant = accessGrants[agent][metadataId][delegate];
        require(grant.expiresAt == 0 || grant.expiresAt > block.timestamp, "Access expired");
        return (grant.reEncryptionKey, grant.expiresAt);
    }

    /**
     * @notice Get all metadata IDs for an agent
     * @param agent The agent address
     */
    function getAgentMetadataIds(address agent) external view returns (bytes32[] memory) {
        return agentMetadataIds[agent];
    }

    /**
     * @notice Check if metadata exists
     * @param agent The agent address
     * @param metadataId The metadata ID
     */
    function metadataExists(address agent, bytes32 metadataId) external view returns (bool) {
        return metadata[agent][metadataId].timestamp != 0;
    }
}
