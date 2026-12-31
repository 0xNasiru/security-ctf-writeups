// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;
import {Script} from "forge-std/Script.sol";
import {CoinFlipAttack} from "../src/CoinFlipAttack.sol";

contract CoinFlipScript is Script {
    address constant INSTANCE =  0x0Eae25C93C84CFf03F0BcEf4fDFDB4dfB2eFaf3D;

    function run() public {
        vm.startBroadcast();
            new CoinFlipAttack(INSTANCE);
        vm.stopBroadcast();
    }
}