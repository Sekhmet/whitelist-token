// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {WhitelistToken} from "../src/WhitelistToken.sol";

contract WhitelistTokenTest is Test {
    WhitelistToken public token;

    function setUp() public {
        token = new WhitelistToken(address(this));
        token.setWhitelist(address(this), true);

        token.mint(address(this), 1000);

        token.setWhitelist(address(this), false);
    }

    function test_sendWithoutWhitelist() public {
        address to = address(0x1234);
        uint256 amount = 100;

        vm.expectRevert("Sender or receiver not whitelisted");
        token.transfer(to, amount);
    }

    function test_sendToWhitelisted() public {
        token.setWhitelist(address(0x1234), true);

        
        address to = address(0x1234);
        uint256 amount = 100;

        token.transfer(to, amount);
    }

    function test_sendFromWhitelisted() public {
        token.setWhitelist(address(this), true);
        
        address to = address(0x1234);
        uint256 amount = 100;

        token.transfer(to, amount);
    }
}
