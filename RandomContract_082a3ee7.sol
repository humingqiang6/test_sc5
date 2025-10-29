// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event UserRegistered(address indexed user, string name);
    event Transfer(address indexed from, address indexed to, uint256 value);

    uint256 public value;
    mapping(address => uint256) public balances;

    constructor() {
        value = 0;
    }

    // 函数1：修改值并触发ValueChanged事件
    function setValue(uint256 _newValue) public {
        uint256 _oldValue = value;
        value = _newValue;
        
        // 触发事件
        emit ValueChanged(msg.sender, _oldValue, _newValue);
    }

    // 函数2：注册用户并触发UserRegistered事件
    function registerUser(string memory _name) public {
        // 触发事件
        emit UserRegistered(msg.sender, _name);
    }

    // 函数3：转账并触发Transfer事件
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发事件
        emit Transfer(msg.sender, _to, _value);
    }

    // 函数4：存入资金
    function deposit(uint256 _amount) public {
        balances[msg.sender] += _amount;
        emit Transfer(address(0), msg.sender, _amount);
    }
}