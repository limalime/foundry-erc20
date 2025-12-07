pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {Token} from "../src/Token.sol";

contract Deploy is Script {
    struct TokenConfig {
        string name;
        string symbol;
        uint8 decimals;
    }

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        // Configure your tokens here
        TokenConfig[] memory configs = new TokenConfig[](9);
        
        configs[0] = TokenConfig({
            name: "cbETH",
            symbol: "cbETH",
            decimals: 18
        });
        
        configs[1] = TokenConfig({
            name: "rsETH",
            symbol: "rsETH",
            decimals: 18
        });
        
        configs[2] = TokenConfig({
            name: "ezETH",
            symbol: "ezETH",
            decimals: 18
        });
        
        configs[3] = TokenConfig({
            name: "weETH",
            symbol: "weETH",
            decimals: 18
        });
        
        configs[4] = TokenConfig({
            name: "tBTC",
            symbol: "tBTC",
            decimals: 18
        });
        
        configs[5] = TokenConfig({
            name: "AAVE",
            symbol: "AAVE",
            decimals: 18
        });
        
        configs[6] = TokenConfig({
            name: "LINK",
            symbol: "LINK",
            decimals: 18
        });
        
        configs[7] = TokenConfig({
            name: "AERO",
            symbol: "AERO",
            decimals: 18
        });
        
        configs[8] = TokenConfig({
            name: "SOLANA",
            symbol: "SOL",
            decimals: 18
        });
        
        vm.startBroadcast(deployerPrivateKey);
        
        // Deploy all tokens
        Token[] memory deployedTokens = new Token[](configs.length);
        
        for (uint256 i = 0; i < configs.length; i++) {
            deployedTokens[i] = new Token(
                configs[i].name,
                configs[i].symbol,
                configs[i].decimals
            );
            
            console.log("\n=== Token", i + 1, "===");
            console.log("Address:", address(deployedTokens[i]));
            console.log("Name:", configs[i].name);
            console.log("Symbol:", configs[i].symbol);
            console.log("Decimals:", uint256(configs[i].decimals));
        }
        
        vm.stopBroadcast();
        
        // Summary
        console.log("\n=== Deployment Summary ===");
        console.log("Total tokens deployed:", configs.length);
        for (uint256 i = 0; i < deployedTokens.length; i++) {
            console.log(configs[i].symbol, "->", address(deployedTokens[i]));
        }
    }
}
