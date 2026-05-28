// SPDX-License-Identifier: MIT
//The purpose of this script is to deploy the HelperConfig contract and set the active network's configuration
//deploy mocks when on the local chain, otherwise grab the existing address from the helperconfig
//Keep track of contract addresses across different chains and store them in a map
//The script should be able to be run on any chain and automatically figure out which configuration to use based on the chain id
//The script should also be able to deploy mocks if necessary and update the configuration accordingly

pragma solidity ^0.8.33;

import {Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "../test/mocks/MockV3Aggregatot.sol";

contract HelperConfig is Script{

    NetworkConfig public activeNetworkConfig;

    struct NetworkConfig {
        address priceFeed;
    }

    constructor() {
        if(block.chainid == 11155111) {
            activeNetworkConfig = getSepoliaEthConfig();
        } else {
            activeNetworkConfig = getAnvilEthConfig();
        }
    }

    function getSepoliaEthConfig() public pure returns (NetworkConfig memory) {
        NetworkConfig memory sepoliaConfig = NetworkConfig({
            priceFeed: address(0x694AA1769357215DE4FAC081bf1f309aDC325306)
        });
        return sepoliaConfig;

    }

    function getAnvilEthConfig() public returns (NetworkConfig memory) {
        //deploy mocks
        vm.startBroadcast();
        MockV3Aggregator mockPriceFeed = new MockV3Aggregator(8, 2000e8);
        vm.stopBroadcast();
        NetworkConfig memory anvilConfig = NetworkConfig({
            priceFeed: address(mockPriceFeed)
        });
        activeNetworkConfig = anvilConfig;
        return anvilConfig;
    }
}
