//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import "./sans.sol";

contract ExtraStorage is simplestorage {


    function store(uint256 _favortieNumber) public override {
        favortieNumber = _favortieNumber + 5;
    }

}