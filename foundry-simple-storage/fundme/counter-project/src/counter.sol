// SPDX-LIcense-Identifier :MIT

pragma solidity 0.8.18;

contract counter {
    uint public count;

    function Increament() public {
        count++;
    }

    function Decrement() public {
        require(count > 0, "cant decrease");
        count--;
    }

    function reset() public {
        count = 0;
    }
}
