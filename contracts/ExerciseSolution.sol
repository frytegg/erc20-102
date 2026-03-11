// SPDX-License-Identifier: MIT
pragma solidity >=0.8.24;

import "./IExerciseSolution.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

interface IClaimableToken is IERC20 {
    function claimTokens() external;
    function distributedAmount() external view returns (uint256);
}

interface IExerciseSolutionToken {
    function mint(address to, uint256 amount) external;
    function burnFrom(address from, uint256 amount) external;
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
}

contract ExerciseSolution is IExerciseSolution {
    IClaimableToken public claimableToken;
    IExerciseSolutionToken public exerciseSolutionToken;
    mapping(address => uint256) public custody;

    constructor(address _claimableToken, address _exerciseSolutionToken) {
        claimableToken = IClaimableToken(_claimableToken);
        exerciseSolutionToken = IExerciseSolutionToken(_exerciseSolutionToken);
    }

    function claimTokensOnBehalf() external override {
        uint256 balanceBefore = claimableToken.balanceOf(address(this));
        claimableToken.claimTokens();
        uint256 received = claimableToken.balanceOf(address(this)) - balanceBefore;
        custody[msg.sender] += received;
    }

    function tokensInCustody(address callerAddress) external view override returns (uint256) {
        return custody[callerAddress];
    }

    function withdrawTokens(uint256 amountToWithdraw) external override returns (uint256) {
        require(custody[msg.sender] >= amountToWithdraw, "Not enough tokens in custody");
        custody[msg.sender] -= amountToWithdraw;
        exerciseSolutionToken.burnFrom(msg.sender, amountToWithdraw);
        claimableToken.transfer(msg.sender, amountToWithdraw);
        return amountToWithdraw;
    }

    function depositTokens(uint256 amountToDeposit) external override returns (uint256) {
        claimableToken.transferFrom(msg.sender, address(this), amountToDeposit);
        custody[msg.sender] += amountToDeposit;
        exerciseSolutionToken.mint(msg.sender, amountToDeposit);
        return amountToDeposit;
    }

    function getERC20DepositAddress() external view override returns (address) {
        return address(exerciseSolutionToken);
    }
}