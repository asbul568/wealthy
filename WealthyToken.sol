// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract WealthyToken is ERC20Burnable, Ownable {

    uint256 public constant TOTAL_SUPPLY = 1_000_000 * 10 ** 18;

    constructor() ERC20("Wealthy Token", "WLT") {
        _mint(msg.sender, TOTAL_SUPPLY);
    }

    function renounceOwnershipForever() public onlyOwner {
        renounceOwnership();
    }
}
