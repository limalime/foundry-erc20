// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {Token} from "../src/Token.sol";

contract TokenTest is Test {
    Token token;
    address user = makeAddr("user");

    function setUp() public {
        token = new Token("TestToken", "TTK", 6); // Custom decimals: 6 (e.g., like USDC)
    }

    function testDecimals() public {
        assertEq(token.decimals(), 6);
    }

    function testMint() public {
        vm.prank(user);
        token.mint(user, 1000 * 10 ** 6); // Matches decimals
        assertEq(token.balanceOf(user), 1000 * 10 ** 6);
    }

    function testFaucet() public {
        vm.prank(user);
        token.faucet();
        assertEq(token.balanceOf(user), 1000 * 10 ** 6); // 1000 tokens with 6 decimals
    }

    // Permit test remains similar...
}
