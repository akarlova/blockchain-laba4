// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.20;

contract SimpleStorage {
    uint256 private value;
    address public owner;

    event ValueChanged(uint256 oldValue, uint256 newValue, 
    address changedBy);

    constructor() {
        owner = msg.sender;
        value = 0;
    }

    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;

        emit ValueChanged(oldValue, newValue, msg.sender);
    }

    function getValue() public view returns (uint256) {
        return value;
    }

    function addNumbers(uint256 a, uint256 b) public pure returns (uint256) {
        return a + b;
    }
}