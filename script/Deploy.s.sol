// SPDX-License-Identifier: AGPL-3.0
pragma solidity 0.8.33;

import {Script} from "forge-std/Script.sol";
import {LayoutEnded} from "token-descriptor/metadata/layouts/LayoutEnded.sol";
import {LayoutOngoing} from "token-descriptor/metadata/layouts/LayoutOngoing.sol";
import {TokenDescriptor} from "token-descriptor/metadata/TokenDescriptor.sol";

contract Deploy is Script {
    function run() public returns (LayoutEnded, LayoutOngoing, TokenDescriptor) {
        vm.startBroadcast();
        LayoutEnded layoutEnded = new LayoutEnded();
        LayoutOngoing layoutOngoing = new LayoutOngoing();
        TokenDescriptor tokenDescriptor = new TokenDescriptor(address(layoutEnded), address(layoutOngoing));
        vm.stopBroadcast();

        return (layoutEnded, layoutOngoing, tokenDescriptor);
    }
}