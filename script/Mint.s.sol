// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {Token} from "../src/Token.sol";

contract Mint is Script {
    struct MintConfig {
        address tokenAddress;
        address recipient;
        uint256 amount;
    }

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        // Configure your minting operations here
        // Replace these addresses with your actual deployed token addresses
        MintConfig[] memory mints = new MintConfig[](3);
        
        // Example: Mint to your own address or any other address
        address recipient = vm.addr(deployerPrivateKey); // Your wallet address
        
        mints[0] = MintConfig({
            tokenAddress: 0x1234567890123456789012345678901234567890, // Replace with actual MTK address
            recipient: recipient,
            amount: 1000000 // Will mint 1,000,000 tokens (adjusted for decimals)
        });
        
        mints[1] = MintConfig({
            tokenAddress: 0x2345678901234567890123456789012345678901, // Replace with actual STK address
            recipient: recipient,
            amount: 500000 // Will mint 500,000 tokens (adjusted for decimals)
        });
        
        mints[2] = MintConfig({
            tokenAddress: 0x3456789012345678901234567890123456789012, // Replace with actual TTK address
            recipient: recipient,
            amount: 2000000 // Will mint 2,000,000 tokens (adjusted for decimals)
        });
        
        vm.startBroadcast(deployerPrivateKey);
        
        for (uint256 i = 0; i < mints.length; i++) {
            Token token = Token(mints[i].tokenAddress);
            uint8 decimals = token.decimals();
            uint256 amountWithDecimals = mints[i].amount * (10 ** uint256(decimals));
            
            // Mint tokens
            token.mint(mints[i].recipient, amountWithDecimals);
            
            console.log("\n=== Mint", i + 1, "===");
            console.log("Token Address:", mints[i].tokenAddress);
            console.log("Token Symbol:", token.symbol());
            console.log("Recipient:", mints[i].recipient);
            console.log("Amount (tokens):", mints[i].amount);
            console.log("Amount (wei):", amountWithDecimals);
            console.log("Decimals:", uint256(decimals));
            
            // Check balance after minting
            uint256 balance = token.balanceOf(mints[i].recipient);
            console.log("New Balance:", balance);
        }
        
        vm.stopBroadcast();
        
        console.log("\n=== Minting Complete ===");
        console.log("Total operations:", mints.length);
    }
    
    // Alternative: Use faucet function for all tokens
    function runFaucet() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        // Add your deployed token addresses here
        address[] memory tokenAddresses = new address[](8);
        tokenAddresses[0] = 0x7d7619d76756D46587ce12d361c353Bd3746aFC8; // MTK
        tokenAddresses[1] = 0x6564a13c54441A0AF3BF77eF76f33f21B4Fe25b1; // STK
        tokenAddresses[2] = 0x301aEce151Df9103359C6357389357e7d9E308D2; // TTK
        tokenAddresses[3] = 0xBdfDCAb93a3BD07ED2dF17F900Cdb2E7c4C6532A; // MTK
        tokenAddresses[4] = 0xF5BA28b9DA755BD59B755db26BE1A7698e3050Ed; // STK
        tokenAddresses[5] = 0x68392CfB6C000634Af9639147671268c79b0d5aE; // TTK
        tokenAddresses[6] = 0xE8B8691BDf9983257C0B1f481cd25245b6887c3e; // MTK
        tokenAddresses[7] = 0xda864046262CfF221ea3809d73cEFfeB656337E1; // STK
        
        vm.startBroadcast(deployerPrivateKey);
        
        for (uint256 i = 0; i < tokenAddresses.length; i++) {
            Token token = Token(tokenAddresses[i]);
            
            // Call faucet (mints 1000 tokens adjusted for decimals)
            token.faucet();
            
            console.log("\n=== Faucet", i + 1, "===");
            console.log("Token:", token.symbol());
            console.log("Address:", tokenAddresses[i]);
            console.log("Minted: 1000 tokens");
            console.log("New Balance:", token.balanceOf(vm.addr(deployerPrivateKey)));
        }
        
        vm.stopBroadcast();
        
        console.log("\n=== Faucet Complete ===");
    }
}