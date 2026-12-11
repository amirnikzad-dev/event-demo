// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {EventDemo} from "../src/EventDemo.sol";

contract EventDemoTest is Test {
    EventDemo public demo;

    function setUp() public {
        demo = new EventDemo();
    }

    function testEmitEvent() public {
        // 1. Tell Foundry to expect the event
        vm.expectEmit(true, true, true, true);

        // 2. Declare the event we expect to see
        emit EventDemo.ValueChanged(0, 42, address(this));

        // 3. Call the function that should emit it
        demo.setValue(42);

        assertEq(demo.value(), 42);
    }
}
