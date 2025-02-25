// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {Test} from "forge-std/Test.sol";
import {Upgrades} from "openzeppelin-foundry-upgrades/Upgrades.sol";
import {UpgradeableBeacon} from "@openzeppelin/contracts/proxy/beacon/UpgradeableBeacon.sol";
import {BeaconProxy} from "@openzeppelin/contracts/proxy/beacon/BeaconProxy.sol";
import {POAP} from "src/POAP.sol";

contract POAPTest is Test {
    POAP public instance;

    function setUp() public {
        address initialOwner = vm.addr(1);

        // Deploy implementation contract
        POAP implementation = new POAP();

        // Deploy beacon contract
        UpgradeableBeacon mainBeacon = new UpgradeableBeacon(address(implementation), initialOwner);

        // Create POAP
        address poapOwner = vm.addr(2);
        BeaconProxy proxy =
            new BeaconProxy(address(mainBeacon), abi.encodeCall(POAP.initialize, (poapOwner, "POAP", "P1")));
        instance = POAP(address(proxy));
    }

    function testName() public view {
        assertEq(instance.name(), "POAP");
    }

    function testMint() public {
        address recipient = vm.addr(3);
        vm.prank(vm.addr(2));
        instance.safeMint(recipient);
        assertEq(instance.ownerOf(0), recipient);
    }
}
