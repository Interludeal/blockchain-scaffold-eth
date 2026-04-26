// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TipJarPlus {
    address public owner;
    uint256 public minimumTip;
    mapping(address => uint256) public tipAmounts;

    event TipReceived(address indexed tipper, uint256 amount);
    event TipWithdrawn(address indexed owner, uint256 amount);
    event MinimumTipUpdated(uint256 newMinimumTip);

    constructor(uint256 _minimumTip) {
        owner = msg.sender;
        minimumTip = _minimumTip;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can call this function.");
        _;
    }

    function tip() public payable {
        require(msg.value >= minimumTip, "Tip is below minimum amount.");

        tipAmounts[msg.sender] += msg.value;
        emit TipReceived(msg.sender, msg.value);
    }

    function withdrawTips() public onlyOwner {
        uint256 contractBalance = address(this).balance;
        require(contractBalance > 0, "There are no tips to withdraw.");

        (bool success, ) = payable(owner).call{ value: contractBalance }("");
        require(success, "Transfer failed.");

        emit TipWithdrawn(owner, contractBalance);
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    function getTipperTotal(address tipper) public view returns (uint256) {
        return tipAmounts[tipper];
    }

    function setMinimumTip(uint256 _minimumTip) public onlyOwner {
        minimumTip = _minimumTip;
        emit MinimumTipUpdated(_minimumTip);
    }
}
