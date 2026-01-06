// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {WhitelistToken} from "../src/WhitelistToken.sol";

contract WhitelistTokenScript is Script {
    WhitelistToken public whitelistToken;

    function setUp() public {}

    function run() public {
        string memory pkString = vm.promptSecret("Enter private key");
        uint256 deployerPrivateKey = vm.parseUint(pkString);
        address owner = vm.addr(deployerPrivateKey);

        vm.startBroadcast(owner);

        whitelistToken = new WhitelistToken(owner);

        vm.stopBroadcast();
    }
}
