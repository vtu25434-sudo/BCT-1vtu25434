// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PauseContract {
    address public owner;
    bool public paused;

    event Paused(bool status);
    event Destroyed(address recipient);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    modifier whenNotPaused() {
        require(!paused, "Contract is paused");
        _;
    }

    function togglePause() public onlyOwner {
        paused = !paused;
        emit Paused(paused);
    }

    function destroy() public onlyOwner {
        emit Destroyed(owner);
        selfdestruct(payable(owner));
    }

    function performAction() public whenNotPaused {
        // Add your logic here
    }

    // Optional: to allow contract to receive ETH
    receive() external payable {}
}
