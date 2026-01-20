//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// deploy mock contract
//keep track of contracts address across different chains
// sepolia ETH/USD
//mainnet ETH/USD

import {Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "../test/Mock/MockV3Aggregator.sol";

contract HelperConfig is Script {
    NetworkConfig public activeNetworkConfig;

    uint8 public constant DECIMALS = 8;
    int256 public constant INITIAL_PRICE = 2000e8;

    struct NetworkConfig {
        address dataFeed;
    }

    constructor() {
        if (block.chainid == 11155111) {
            activeNetworkConfig = getSepoliaEthConfig();
        } else if (block.chainid == 1) {
            activeNetworkConfig = getMainnetEthConfig();
        } else {
            activeNetworkConfig = getAnvilEthConfig();
        }
    }

    function getSepoliaEthConfig() public pure returns (NetworkConfig memory) {
        //datafeed address
        NetworkConfig memory sepoliaConfig = NetworkConfig({
            dataFeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306
        });
        return sepoliaConfig;
    }

    function getMainnetEthConfig() public pure returns (NetworkConfig memory) {
        //datafeed address
        NetworkConfig memory mainnetConfig = NetworkConfig({
            dataFeed: 0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419
        });
        return mainnetConfig;
    }

    function getAnvilEthConfig() public returns (NetworkConfig memory) {
        //datafeed address  }\
        // if (activeNetworkConfig.dataFeed == address(0)) {
        //     return activeNetworkConfig;
        // }

        vm.startBroadcast();
        MockV3Aggregator mockDataFeed = new MockV3Aggregator(
            DECIMALS,
            INITIAL_PRICE
        );
        vm.stopBroadcast();

        NetworkConfig memory anvilConfig = NetworkConfig({
            dataFeed: address(mockDataFeed)
        });
        return anvilConfig;
    }
}
