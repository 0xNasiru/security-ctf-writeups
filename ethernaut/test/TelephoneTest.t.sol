// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;
import {Test} from "forge-std/Test.sol";
import {Telephone} from "../src/Telephone.sol";
import {TelephoneAttack} from "../src/TelephoneAttack.sol";

contract TelephoneTest is Test {
    Telephone telephone;
    TelephoneAttack telephoneAttack;
    address attacker = makeAddr("attacker");

    function setUp() public{
        telephone = new Telephone();
        telephoneAttack = new TelephoneAttack(address(telephone));
    }

    function testDirectCallDoesNotChangeOwnership() public {
        vm.prank(attacker, attacker);

        telephone.changeOwner(attacker);

        assertEq(telephone.owner(), address(this), "owner should not change");
    }

    function testAttackerCanTakeOwnership() public {
        vm.prank(attacker);
        telephoneAttack.Attack(attacker);

        assertEq(telephone.owner(), attacker, "owner should be attacker");
    }

}