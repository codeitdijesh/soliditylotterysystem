// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.21;


contract powerBatLottery {
    address payable [] public participants;
    address public owner;
    constructor(){
      owner =msg.sender;
    }

    receive() external payable{
        require(msg.value == 10 gwei, "10 gwei  is required to participate in this Lottery");
        participants.push(payable(msg.sender));
    }

    function get_balance() public view returns (uint) {
        return address(this).balance;
    }

    function random() public view returns (uint){
        return uint(keccak256(abi.encode(blockhash(block.number-1), block.timestamp, participants.length)));
    }

    function selectWinner() public{
        require(msg.sender == owner, "Only the owner can select a winner.");
        require(participants.length > 0, "No participants in the Lottery.");

        uint index = random() % participants.length;
        address payable winner = participants[index];
        winner.transfer(get_balance()*90 / 100 );
        participants = new address payable[](0);
    }
    function getDeployer() external view returns (address) {
    return msg.sender; // Returns the caller (deployer if called during deployment)
}

}
