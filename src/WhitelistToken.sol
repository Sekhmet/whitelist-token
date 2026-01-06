pragma solidity ^0.8.27;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Permit} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";
import {ERC20Votes} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol";
import {Nonces} from "@openzeppelin/contracts/utils/Nonces.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract WhitelistToken is ERC20, Ownable, ERC20Permit, ERC20Votes {
    mapping(address => bool) public whitelist;

    constructor(address initialOwner)
        ERC20("WhitelistToken", "WTK")
        Ownable(initialOwner)
        ERC20Permit("WhitelistToken")
    {}

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    function setWhitelist(address account, bool status) external onlyOwner {
        whitelist[account] = status;
    }

    modifier onlyWhitelisted(address from, address to) {
        _checkWhitelist(from, to);
        _;
    }

    function _checkWhitelist(address from, address to) internal view {
        require(whitelist[from] || whitelist[to], "Sender or receiver not whitelisted");
    }

    // The following functions are overrides required by Solidity.
    function _update(address from, address to, uint256 value)
        internal
        onlyWhitelisted(from, to)
        override(ERC20, ERC20Votes)
    {
        super._update(from, to, value);
    }

    function nonces(address owner)
        public
        view
        override(ERC20Permit, Nonces)
        returns (uint256)
    {
        return super.nonces(owner);
    }
}
