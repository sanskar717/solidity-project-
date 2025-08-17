// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./new.sol";  

contract  StorageFactory  {
    SimpleStorage[] public  simpleStorageArray; 
    function creatSimpleStorageContrac() public {
        SimpleStorage  simpleStorage  = new SimpleStorage(); 
        simpleStorageArray.push(simpleStorage);
    }
    
    function sfStore (uint256 _simpleStorageIndex, uint256 _simpleStorageNUmber) public  {
        //Adress
        //ABI - Application Binary Interface
        simpleStorageArray[_simpleStorageIndex].store(_simpleStorageNUmber); 
    }

    function sfGet(uint256 _simpleStorageIndex) public view returns(uint256) {
       return simpleStorageArray[_simpleStorageIndex].retrieve();
    }
}