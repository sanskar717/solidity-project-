//SPDX-License-Identifier: MIT
pragma solidity ^0.8.8;



contract simplestorage{

    uint256  favortieNumber; 

    mapping (string => uint256) public nameToFavritenum;
    
    struct people {
        uint256 favortieNumber;
        string name;
    }

    // uint265[] public favortieNumberList;   
    people[] public People;     

    function  store(uint256 _favortieNumber) public virtual { 
        favortieNumber = _favortieNumber;
    }

    function retrive() public view  returns(uint256)  {
        return favortieNumber;
    }
    function addPerson(string memory _name, uint256 _favortieNumber) public {
        People.push(people(_favortieNumber,  _name));
        nameToFavritenum [_name] = _favortieNumber;
    }
}
 