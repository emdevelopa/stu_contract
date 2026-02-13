// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {Student} from "../src/Student.sol";

contract StudentScript is Script {
    Student public counter;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        counter = new Student();

        vm.stopBroadcast();
    }
}
