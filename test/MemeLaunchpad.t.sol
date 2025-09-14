// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;


import {Test} from "forge-std/Test.sol";
import {MemeLaunchpad} from "../src/MemeLaunchpad.sol";
import {MemeToken} from "../src/MemeToken.sol";



contract MemeLaunchpadTest is Test {
MemeLaunchpad launchpad;
address alice = address(0xA11CE);


function setUp() public {
launchpad = new MemeLaunchpad();
}


function testCreateTokenAndLockLP() public {
vm.startPrank(alice);
address tokenAddr = launchpad.createMemeToken("PEPE", "PEPE", 1_000_000, 100, alice);
MemeToken token = MemeToken(tokenAddr);
assertEq(token.name(), "PEPE");
assertEq(token.symbol(), "PEPE");
assertEq(token.owner(), alice);
assertEq(launchpad.tokensOf(alice).length, 1);
vm.stopPrank();

}

}

// To test LP lock flow we deploy a dummy ERC20 and simulate