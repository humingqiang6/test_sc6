// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event UserRegistered(address indexed user, string name, uint timestamp);
    event Transfer(address indexed from, address indexed to, uint value);

    uint public value;
    mapping(address => uint) public balances;

    constructor(uint initialValue) {
        value = initialValue;
    }

    // 触发ValueChanged事件的函数
    function updateValue(uint newValue) public {
        uint oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    // 触发UserRegistered事件的函数
    function registerUser(string memory name) public {
        emit UserRegistered(msg.sender, name, block.timestamp);
    }

    // 触发Transfer事件的函数
    function transfer(address to, uint amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        emit Transfer(msg.sender, to, amount);
    }

    // 为用户充值的辅助函数
    function deposit(uint amount) public {
        balances[msg.sender] += amount;
    }
}