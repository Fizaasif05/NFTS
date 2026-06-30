// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {MoodNFTS} from "../src/MoodNFTS.sol";
import {MoodCaller} from "../src/MoodCaller.sol";

contract Deploy is Script {

    function run() external returns (MoodNFTS, MoodCaller) {

        vm.startBroadcast();

        string memory sadSVG = "PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPjwv c3ZnPg==";
        string memory happySVG = "PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPjwv c3ZnPg==";

        address priceFeed = 0x694AA1769357215DE4FAC081bf1f309aDC325306; 
        // Sepolia ETH/USD Chainlink feed

        MoodNFTS nft = new MoodNFTS(
            sadSVG,
            happySVG,
            priceFeed
        );

        MoodCaller caller = new MoodCaller(address(nft));

        vm.stopBroadcast();

        return (nft, caller);
    }
}