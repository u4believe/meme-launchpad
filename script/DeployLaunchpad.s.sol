// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;


import {Script} from "forge-std/Script.sol";
import {MemeLaunchpad} from "../src/MemeLaunchpad.sol";


contract DeployLaunchpad is Script {
function run() external returns (MemeLaunchpad) {

vm.startBroadcast();

MemeLaunchpad memeLaunchpad = new MemeLaunchpad();

vm.stopBroadcast();
return memeLaunchpad;
}
}