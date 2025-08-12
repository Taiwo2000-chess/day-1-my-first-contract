// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/TokenVault.sol";
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract TestToken is ERC20 {
    constructor() ERC20("TestToken", "TT") {
        _mint(msg.sender, 1000 ether);
    }
}

contract TokenVaultTest is Test {
    TokenVault vault;
    TestToken token;

    function setUp() public {
        vault = new TokenVault();
        token = new TestToken();
        token.approve(address(vault), type(uint256).max);
    }

    function testDeposit() public {
        vault.deposit(address(token), 100 ether);
        assertEq(vault.balances(address(this)), 100 ether);
    }

    function testWithdraw() public {
        vault.deposit(address(token), 100 ether);
        vault.withdraw(address(token), 50 ether);
        assertEq(vault.balances(address(this)), 50 ether);
    }
}
