// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;
import {Test} from "forge-std/Test.sol";
import {CoinFlip} from "../src/CoinFlip.sol";
import {CoinFlipAttack} from "../src/CoinFlipAttack.sol";

contract CoinFlipTest is Test {
    CoinFlip public coinFlip;
    CoinFlipAttack public attack;
    uint256 FACTOR = 57896044618658097711785492504343953926634992332820282019728792003956564819968;


    function setUp() public {
        coinFlip = new CoinFlip();
        attack = new CoinFlipAttack(address(coinFlip));
    }


    function testAttackerCanWin() public {
        for (uint i = 0; i < 10; i++) {   
            vm.roll(block.number + 1); // Move to the next block 
            attack.Attack();
        }
        assertEq(coinFlip.consecutiveWins(), 10);
    }
}