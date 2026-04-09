// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

contract EnterView {
    // This is our 'State Variable' - it lives on the blockchain
    string public myName;

    // The 'Set' function: Changes the data
    // We use 'memory' for strings because they are dynamic in size
    function setName(string memory _newName) public {
        myName = _newName;
    }

    // The 'Get' function: Reads the data
    // 'view' means we are just looking, not changing anything
    function getName() public view returns (string memory) {
        return myName;
    }
}