// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {Upgrades} from "openzeppelin-foundry-upgrades/Upgrades.sol";
import {POAP} from "src/POAP.sol";
import {UpgradeableBeacon} from "@openzeppelin/contracts/proxy/beacon/UpgradeableBeacon.sol";
import {BeaconProxy} from "@openzeppelin/contracts/proxy/beacon/BeaconProxy.sol";

contract POAPScript is Script {
    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        address owner = vm.addr(1);

        // Deploy implementation contract
        POAP implementation = new POAP();

        // Deploy beacon contract
        UpgradeableBeacon mainBeacon = new UpgradeableBeacon(address(implementation), owner);
        console.log("Beacon deployed to %s", address(mainBeacon));
        console.log("Implementation deployed to %s", mainBeacon.implementation());

        // Create POAP
        address poapOwner = vm.addr(2);
        BeaconProxy proxy =
            new BeaconProxy(address(mainBeacon), abi.encodeCall(POAP.initialize, (poapOwner, "POAP", "P1")));
        console.log("First POAP deployed to %s", address(proxy));

        vm.stopBroadcast();
    }
}
