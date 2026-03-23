// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/AgentVault.sol";

contract AgentVaultTest is Test {
    AgentVault vault;
    address alice = address(0x1);
    address bob = address(0x2);

    function setUp() public {
        vm.prank(alice);
        vault = new AgentVault();
    }

    function testStoreMetadata() public {
        bytes32 metadataId = keccak256("test-metadata");
        bytes memory encryptedData = hex"deadbeef";
        bytes memory encryptionKeyId = hex"cafe";

        vm.prank(alice);
        vault.storeMetadata(metadataId, encryptedData, encryptionKeyId);

        (bytes memory storedData, bytes memory storedKeyId, uint256 timestamp) = vault.getMetadata(alice, metadataId);

        assertEq(storedData, encryptedData);
        assertEq(storedKeyId, encryptionKeyId);
        assertGt(timestamp, 0);
    }

    function testGrantAccess() public {
        bytes32 metadataId = keccak256("test-metadata");
        bytes memory encryptedData = hex"deadbeef";
        bytes memory encryptionKeyId = hex"cafe";
        bytes memory reKey = hex"72656b6579";

        vm.prank(alice);
        vault.storeMetadata(metadataId, encryptedData, encryptionKeyId);

        vm.prank(alice);
        vault.grantAccess(metadataId, bob, reKey, 0);

        (bytes memory storedReKey, uint256 expiresAt) = vault.getReEncryptionKey(alice, metadataId, bob);

        assertEq(storedReKey, reKey);
        assertEq(expiresAt, 0);
    }

    function testRevokeAccess() public {
        bytes32 metadataId = keccak256("test-metadata");
        bytes memory encryptedData = hex"deadbeef";
        bytes memory encryptionKeyId = hex"cafe";
        bytes memory reKey = hex"72656b6579";

        vm.prank(alice);
        vault.storeMetadata(metadataId, encryptedData, encryptionKeyId);

        vm.prank(alice);
        vault.grantAccess(metadataId, bob, reKey, 0);

        vm.prank(alice);
        vault.revokeAccess(metadataId, bob);

        (bytes memory storedReKey, uint256 expiresAt) = vault.getReEncryptionKey(alice, metadataId, bob);

        assertEq(storedReKey.length, 0);
        assertEq(expiresAt, 0);
    }

    function testOnlyOwnerCanGrantAccess() public {
        bytes32 metadataId = keccak256("test-metadata");
        bytes memory encryptedData = hex"deadbeef";
        bytes memory encryptionKeyId = hex"cafe";
        bytes memory reKey = hex"72656b6579";

        vm.prank(alice);
        vault.storeMetadata(metadataId, encryptedData, encryptionKeyId);

        vm.prank(bob);
        vm.expectRevert("Not owner");
        vault.grantAccess(metadataId, bob, reKey, 0);
    }

    function testAccessExpiry() public {
        bytes32 metadataId = keccak256("test-metadata");
        bytes memory encryptedData = hex"deadbeef";
        bytes memory encryptionKeyId = hex"cafe";
        bytes memory reKey = hex"72656b6579";

        vm.prank(alice);
        vault.storeMetadata(metadataId, encryptedData, encryptionKeyId);

        uint256 expiry = block.timestamp + 3600; // 1 hour from now

        vm.prank(alice);
        vault.grantAccess(metadataId, bob, reKey, expiry);

        (bytes memory storedReKey, uint256 expiresAt) = vault.getReEncryptionKey(alice, metadataId, bob);

        assertEq(storedReKey, reKey);
        assertEq(expiresAt, expiry);

        // Fast forward past expiry
        vm.warp(block.timestamp + 3700);

        vm.expectRevert("Access expired");
        vault.getReEncryptionKey(alice, metadataId, bob);
    }
}
