// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {PriceConverter} from "../src/PriceConverter.sol";
import {FundMe} from "../src/fundme.sol";

contract FundMeTest is Test {
    FundMe fundMe;

    function setUp() external {
        // Use address(1) as a placeholder; for real tests, deploy a mock price feed
        fundMe = new FundMe(address(this));
    }

    function testMinimumUsd() public {
        uint256 expectedMinimum = 5e18; // 5 USD in wei
        assertEq(
            fundMe.MINIMUM_USD(),
            expectedMinimum,
            "Minimum USD should be 5 USD"
        );
    }

    function testOwnerissender() public {
        console.log(fundMe.i_owner());
        console.log(msg.sender);
        assertEq(fundMe.i_owner(), address(this), "Owner should be the sender");
    }
}
