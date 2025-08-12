// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/TokenVault.sol";

contract DeployTokenVault is Script {
    function run() external {
        vm.startBroadcast();
        new TokenVault();
        vm.stopBroadcast();
    }
}
