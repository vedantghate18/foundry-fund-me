// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.18;
import {Script} from"forge-std/Script.sol";
import {MockV3Aggregator} from "../test/mocks/MockV3Aggregator.sol";

contract HelperConfig is Script {
    NetworkConfig public activeNetworkConfig;

    uint8 public constant DECIMALS = 8;
    int256 public constant INITIAL_ANSWER = 2000e8;

    struct NetworkConfig {
        address priceFeed; // ETH/USD priceFeed Address
    }

    constructor(){
        if(block.chainid == 11155111) {
            activeNetworkConfig = getSepoliaEthConfig();
        }else {
            activeNetworkConfig = getAnvilEthConfig();
        }
    }

    function getSepoliaEthConfig() public pure returns(NetworkConfig memory) {
        // price feed address
        NetworkConfig memory sepoliaConfig = NetworkConfig({
            priceFeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306
        });
        return sepoliaConfig;
    }

    function getAnvilEthConfig() public returns (NetworkConfig memory) {
        if(activeNetworkConfig.priceFeed != address(0)){
            return activeNetworkConfig;
        }


        //  price feed address
        //Deploy mocks
        //return mock address
        vm.startBroadcast();
       MockV3Aggregator mockPriceFeed = new MockV3Aggregator(
        DECIMALS,
        INITIAL_ANSWER
        );
       vm.stopBroadcast();
       NetworkConfig memory anvilConfig = NetworkConfig({
        priceFeed : address(mockPriceFeed)
       });
       return anvilConfig;
    }

}



// 1. Deploy mocks when wwe are on a local anvil chain 
// 2. Keep track of contract address accross different chains.