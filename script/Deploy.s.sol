// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/AgentVault.sol";

contract DeployScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        AgentVault vault = new AgentVault();

        vm.stopBroadcast();

        console.log("AgentVault deployed to:", address(vault));
        console.log("Chain ID:", block.chainid);
    }
}
