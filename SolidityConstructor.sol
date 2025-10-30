// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ExampleContract {
    address public owner;
    uint256 public value;
    string public name;
    bool public isActive;

    constructor(address _owner, uint256 _value, string memory _name, bool _isActive) {
        owner = _owner;
        value = _value;
        name = _name;
        isActive = _isActive;
    }

    function updateValue(uint256 newValue) public {
        require(msg.sender == owner, "Only owner can update value");
        value = newValue;
    }
}