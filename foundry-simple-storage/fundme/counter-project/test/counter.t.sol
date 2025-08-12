// SPDX-Licence-Identifier: MIT
pragma solidity 0.8.18;
import "forge-std/Test.sol";
import "../src/counter.sol";

contract CounterTest is Test {
    counter public count;

    function setUp() public {
        count = new counter();
    }

    function testInitialCount() public {
        assertEq(count.count(), 0);
    }

    function testIncrement() public {
        count.Increament();
        assertEq(count.count(), 1);
    }

    function testDecrement() public {
        count.Increament();
        count.Decrement();
        assertEq(count.count(), 0);
    }

    function testDecrementRevertsWhenCountIsZero() public {
        vm.expectRevert("cant decrease");
        count.Decrement();
    }

    function testReset() public {
        count.Increament();
        count.reset();
        assertEq(count.count(), 0);
    }
}
