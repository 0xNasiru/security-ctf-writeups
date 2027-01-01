# [H-1] Flawed `tx.origin` check in `Telephone::changeOwner` lets anyone take ownership

**Level:** Ethernaut 04, Telephone

## Description
`tx.origin` is the wallet that started the transaction, while `msg.sender` is the immediate caller, which can be a wallet or a contract. `changeOwner()` only requires the two to differ, and never checks who the current owner is.

```solidity
if (tx.origin != msg.sender) {
    owner = _owner;
}
```

Calling through any contract satisfies this check.

## Impact
Anyone can take ownership at no cost beyond gas, without the owner doing anything. `Telephone` holds no funds, but any owner-only action relying on this variable would be exposed.

## Proof of Concept
```solidity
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
```

## Recommended Mitigation
Only let the current owner change ownership, checked with `msg.sender`.

```diff
 function changeOwner(address _owner) public {
-    if (tx.origin != msg.sender) {
-        owner = _owner;
-    }
+    require(msg.sender == owner, "not owner");
+    owner = _owner;
 }
```

## How I spotted it
A change to `owner` was guarded only by comparing `tx.origin` with `msg.sender`, not by checking the caller against `owner`.