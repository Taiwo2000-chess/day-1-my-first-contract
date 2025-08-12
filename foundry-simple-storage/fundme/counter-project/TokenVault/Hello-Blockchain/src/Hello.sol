// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract HelloBlockchain {
    string public message = "Hello, Blockchain!";

    function updateMessage(string calldata newMessage) external {
        message = newMessage;
    }
}
