// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Capped.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title KWHToken
 * @dev Implements standard ERC20 features, burn functionality, and enforces a 1 trillion supply cap.
 * Each KWH token is pegged to one kilowatt-hour of electricity.
 * Issuer: NewField Worldwide Ltd
 */
contract KWHToken is ERC20, ERC20Burnable, ERC20Capped, Ownable {
    
    // Total Supply Cap: 1 Trillion (1,000,000,000,000)
    uint256 private constant SUPPLY_CAP = 1_000_000_000_000;
    
    // Custom event: Used to record details of token minting operations by the Owner
    event Mint(address indexed recipient, uint256 amount, address indexed minter);

    /**
     * @dev Constructor
     * 1. Sets the token name ("KWH token") and symbol ("KWH").
     * 2. Sets the supply cap (Cap) to 1 Trillion multiplied by 10^18 (decimals).
     * 3. Sets the contract deployer as the Owner.
     * * Note: The total supply is initially 0. The Owner must call mintTokens to mint.
     */
    constructor() 
        ERC20("KWH token", "KWH") // Sets the name and symbol
        ERC20Capped(SUPPLY_CAP * 10 ** 18) // Sets the Cap
        Ownable(msg.sender)                // Sets the deployer as the contract Owner
    {
    }

    /**
     * @dev Mints new tokens and sends them to the specified address.
     * Only the contract owner (Owner) can call this function.
     * * Important: This function automatically checks and prevents minting that exceeds the 1 Trillion cap.
     */
    function mintTokens(address recipient, uint256 amount) public onlyOwner {
        // 1. Executes the minting operation, _mint automatically checks for cap exceeding
        _mint(recipient, amount);
        
        // 2. Emits a custom event for increased transparency
        emit Mint(recipient, amount, msg.sender);
    }  

    /**
    * @dev Overrides the internal update hook to resolve method conflict 
    * between ERC20 and ERC20Capped.
    */
    function _update(address from, address to, uint256 value) 
        internal 
        virtual 
        override(ERC20, ERC20Capped) {
        super._update(from, to, value);
    }
}