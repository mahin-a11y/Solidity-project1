// SPDX-License-Identifier: MIT
pragma solidity ^0.8.2;

contract project_1 {

address owner ;
    string public  developed = "By mahin modasiya " ;
    
    constructor() {
         owner = msg.sender ;
    }
   
   mapping (address=>uint256) contributions   ;


string note = " enter your address to check yoour balance " ;

    function transfereth ()  public payable 
    {
        
        require ( msg.value > 1 ether  , "please transfer more than 0.1") ;
        contributions[msg.sender] += msg.value  ;

    }
    
    function checkbalance () public view returns (uint256) {

        return address(this).balance ;
    }

function checkyourcontribution (address user ) public view returns ( string memory,uint256) {
 
     return (note, contributions[user]) ; 
     
}

function getbackyoureth (uint256 amount ) payable  public {

require(contributions[msg.sender]>= amount , "not enough eth");

contributions[msg.sender]-= amount ;

payable(msg.sender).transfer(amount) ;

}

function onlywoner (uint256 amount) payable public {

 require (owner==msg.sender , " you are not the owner of this contract ") ;

 require (address(this).balance >= amount , "not enough balance in the contract account ") ;

 payable(owner).transfer(amount) ;
}
    
}