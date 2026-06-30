// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IMoodNFTS {
    function mintNFTS() external payable;
}

contract MoodCaller {

    address public nft;

    constructor(address _nft) {
        nft = _nft;
    }

    function mintViaCall() external payable {
        require(msg.value > 0, "Send ETH");

        // safer + cleaner than abi.encodeWithSignature
        IMoodNFTS(nft).mintNFTS{value: msg.value}();
    }

    receive() external payable {}
}