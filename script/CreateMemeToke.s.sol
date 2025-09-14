// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;


import {Script} from "forge-std/Script.sol";
import {MemeLaunchpad} from "../src/MemeLaunchpad.sol";


contract CreateMemeToken is Script {
function run() external {
uint256 key = vm.envUint("PRIVATE_KEY");
address launchpad = vm.envAddress("LAUNCHPAD_ADDRESS");
string memory name_ = vm.envString("TOKEN_NAME");
string memory symbol_ = vm.envString("TOKEN_SYMBOL");
uint256 supply_ = vm.envUint("TOKEN_SUPPLY"); // whole tokens
uint256 feeBps = vm.envUint("TOKEN_FEE_BPS");
address feeCollector = vm.envAddress("TOKEN_FEE_COLLECTOR");


vm.startBroadcast(key);
MemeLaunchpad(launchpad).createMemeToken(name_, symbol_, supply_, feeBps, feeCollector);
vm.stopBroadcast();
}

}