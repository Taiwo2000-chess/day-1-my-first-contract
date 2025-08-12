// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/fundme.sol";

contract DeployFundMe is Script {
    function run() external {
        // Replace with the correct price feed address for your network
        address priceFeed = 0x0000000000000000000000000000000000000000;

        vm.startBroadcast();
        FundMe fundMe = new FundMe(priceFeed);
        vm.stopBroadcast();
    }
}
