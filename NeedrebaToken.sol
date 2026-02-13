// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
Needreba Token (NEED) — Fixed Supply + Burn
- No minting (hard cap)
- Transparent: all supply minted once to deployer
- Optional burn enabled (holders can burn their own tokens)

Works on: BNB Smart Chain / Polygon / Base / Arbitrum / Ethereum
*/

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

contract NeedrebaToken is ERC20, ERC20Burnable {
    // Set your total supply here in whole tokens (not wei)
    uint256 public constant TOTAL_SUPPLY = 1_000_000 * 10 ** 18; // 1,000,000 NEED

    constructor() ERC20("Needreba", "NEED") {
        _mint(msg.sender, TOTAL_SUPPLY);
    }
}
