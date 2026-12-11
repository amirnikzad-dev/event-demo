// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EventDemo {
    uint256 public value;

    // 1. Declare the event
    event ValueChanged(uint256 indexed oldValue, uint256 indexed newValue, address indexed changedBy);

    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;

        // 2. Emit the event
        emit ValueChanged(oldValue, newValue, msg.sender);
    }
}
