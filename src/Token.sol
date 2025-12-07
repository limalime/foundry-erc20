// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Permit} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";

contract Token is ERC20, ERC20Permit {
    uint8 private _decimals;

    constructor(string memory name_, string memory symbol_, uint8 decimals_) ERC20(name_, symbol_) ERC20Permit(name_) {
        _decimals = decimals_;
    }

    /**
     * @dev Returns the number of decimals used to get its user representation.
     * Overrides OpenZeppelin's default to use the custom value.
     */
    function decimals() public view virtual override returns (uint8) {
        return _decimals;
    }

    /**
     * @dev Mint new tokens to a specified address.
     * WARNING: This is unrestricted for simplicity. In production, add access control (e.g., onlyOwner).
     */
    function mint(address to, uint256 amount) public {
        _mint(to, amount);
    }

    /**
     * @dev Faucet function for testing: Mints 1,000 tokens (adjusted for decimals) to the caller.
     * Add rate limiting (e.g., via timestamps) for real use.
     */
    function faucet() public {
        mint(msg.sender, 1000 * (10 ** uint256(decimals())));
    }
}
