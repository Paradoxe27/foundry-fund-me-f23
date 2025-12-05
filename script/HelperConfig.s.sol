//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "../test/mocks/MockV3Aggreagator.sol";

contract HelperCOnfig is Script {
    struct NetwworkConfig {
        address priceFeed;
    }

    NetwworkConfig public activeNetWorkconfig;

    uint8 public constant DECIMALS = 8;
    int256 public constant INITIAL_PRICE = 2000e8;

    constructor() {
        if (block.chainid == 11155111) {
            activeNetWorkconfig = getSepoliaEthCOnfig();
        } else {
            activeNetWorkconfig = getOrCreateAnvilEthConfig();
        }
    }

    function getSepoliaEthCOnfig() public pure returns (NetwworkConfig memory) {
        NetwworkConfig memory sepoliaConfig = NetwworkConfig({priceFeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306});

        return sepoliaConfig;
    }

    function getOrCreateAnvilEthConfig() public returns (NetwworkConfig memory) {
        if (activeNetWorkconfig.priceFeed != address(0)) {
            return activeNetWorkconfig;
        }
        vm.startBroadcast();
        MockV3Aggregator mockPriceFeed = new MockV3Aggregator(DECIMALS, INITIAL_PRICE);

        vm.stopBroadcast();

        NetwworkConfig memory anvilConfig = NetwworkConfig({priceFeed: address(mockPriceFeed)});

        return anvilConfig;
    }
}
