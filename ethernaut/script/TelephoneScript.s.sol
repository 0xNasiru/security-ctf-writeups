// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;
import {Script} from "forge-std/Script.sol";
import {TelephoneAttack} from "../src/TelephoneAttack.sol";

contract CoinFlipScript is Script {
    address constant INSTANCE = 0x3523D98e83FEa93e9b24B0baCbD19A2fF4Bb9988;

    function run() public {
        vm.startBroadcast();
            new TelephoneAttack(INSTANCE);
        vm.stopBroadcast();
    }
}