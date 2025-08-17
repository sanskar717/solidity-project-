// SPDX-License-Identifier: MIT
pragma solidity ^0.8.8;

import "./priceConvertor.sol";

error NotOwner();

contract Fundme {
    using PriceConverter for uint256;
//	764638
//	744541 
//	744541
    uint256 public constant MINIMUM_USD = 50 * 1e18;

    address[] public funders;
    mapping(address => uint256) public addressToamountFunded;
    
    address public immutable i_owner;
    //	2574 
    //  439
    constructor () {
        i_owner = msg.sender;

    }

    function fund() public payable {
        require(msg.value.getConversionRate() >= MINIMUM_USD, "Didn't send enough");
        funders.push(msg.sender);
        addressToamountFunded[msg.sender] = msg.value;
    }

    function withdraw() public onlyowner {

        for (uint256 fundersIndex = 0; fundersIndex < funders.length; fundersIndex++) {
            address funder = funders[fundersIndex];
            addressToamountFunded[funder] = 0;
        }
        // reset array
        funders = new address[](0);
       (bool callSuccess, ) = payable(msg.sender).call{value: address(this).balance}("");
        require(callSuccess, "Call failed");
        revert();
        //transfer
        // payable (msg.sender).transfer(address(this).balance);
        // //send
        // bool sendSuccess = payable (msg.sender).send(address(this).balance);
        // require(sendSuccess, "Send, failed");
    }

    modifier onlyowner{
        // require(msg.sender == i_owner, "Sender is not i_owner!");
        if(msg.sender != i_owner){
            revert NotOwner();
        }
        _;
    }

    receive() external payable { 
        fund();
    }

    fallback() external payable {
        fund();
    }
}