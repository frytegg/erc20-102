// SPDX-License-Identifier: MIT
pragma solidity >=0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "./IERC20Mintable.sol";

contract ExerciseSolutionToken is ERC20, IERC20Mintable {
    mapping(address => bool) private _minters;
    address private _owner;

    constructor(address minter) ERC20("ExerciseSolutionToken", "EST") {
        _owner = msg.sender;
        _minters[minter] = true;
    }

    function isMinter(address account) external view override returns (bool) {
        return _minters[account];
    }

    function setMinter(address minterAddress, bool minterStatus) external override {
        require(msg.sender == _owner, "Not owner");
        _minters[minterAddress] = minterStatus;
    }

    function mint(address to, uint256 amount) external override {
        require(_minters[msg.sender], "Not a minter");
        _mint(to, amount);
    }

    function burn(uint256 amount) external override {
        _burn(msg.sender, amount);
    }

    // Used by ExerciseSolution to burn on behalf of a user
    function burnFrom(address from, uint256 amount) external {
        require(_minters[msg.sender], "Not a minter");
        _burn(from, amount);
    }
}