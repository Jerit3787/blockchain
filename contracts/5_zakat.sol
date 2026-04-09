// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

contract Zakat {
    uint256 wealthAmount;
    uint256 private NISAB = 24500;

    function setWealth(uint256 _wealth) public {
        wealthAmount = _wealth;
    }

    function getZakatAmount() public view returns (uint256) {
        if (wealthAmount >= NISAB) {
            return wealthAmount * 25 / 1000;
        } else {
            return 0;
        }
    }


}