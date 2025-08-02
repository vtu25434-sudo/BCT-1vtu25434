// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Base contract definition
contract Base {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }
}

// Derived contract definition
contract Derived is Base {
    string public data;

    function setData(string memory _data) public onlyOwner {
        data = _data;
    }
}