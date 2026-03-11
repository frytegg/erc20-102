// SPDX-License-Identifier: MIT
pragma solidity >=0.8.24;

import "forge-std/Script.sol";
import "../contracts/ExerciseSolution.sol";
import "../contracts/ExerciseSolutionToken.sol";

contract DeployScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        address deployer = vm.addr(deployerPrivateKey);
        uint64 nonce = vm.getNonce(deployer);
        
        address predictedSolution = vm.computeCreateAddress(deployer, nonce + 1);
        
        ExerciseSolutionToken token = new ExerciseSolutionToken(predictedSolution);
        ExerciseSolution solution = new ExerciseSolution(
            0xD829b447AbABDb689C1F6DC81CCe3d29b37c5992,
            address(token)
        );

        console.log("ExerciseSolutionToken deployed at:", address(token));
        console.log("ExerciseSolution deployed at:", address(solution));

        vm.stopBroadcast();
    }
}