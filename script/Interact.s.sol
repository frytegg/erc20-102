// SPDX-License-Identifier: MIT
pragma solidity >=0.8.24;

import "forge-std/Script.sol";

interface IEvaluator {
    function submitExercice(address studentExercice) external;
    function ex2_claimedFromContract() external;
    function ex3_withdrawFromContract() external;
    function ex4_approvedExerciceSolution() external;
    function ex5_revokedExerciceSolution() external;
    function ex6_depositTokens() external;
    function ex7_createERC20() external;
    function ex8_depositAndMint() external;
    function ex9_withdrawAndBurn() external;
}

interface IClaimableToken {
    function approve(address spender, uint256 amount) external returns (bool);
}

contract SubmitExercise is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(pk);
        IEvaluator(0x822aF04084720Ade89E34e316c169435bBA9C886)
            .submitExercice(0xE3F40B8e34BD79FC199C86C68E091A59F78a2ac0);
        vm.stopBroadcast();
    }
}

contract ClaimEx2 is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(pk);
        IEvaluator(0x822aF04084720Ade89E34e316c169435bBA9C886)
            .ex2_claimedFromContract();
        vm.stopBroadcast();
    }
}

contract ClaimEx3 is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(pk);
        IEvaluator(0x822aF04084720Ade89E34e316c169435bBA9C886)
            .ex3_withdrawFromContract();
        vm.stopBroadcast();
    }
}


contract ClaimEx4 is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(pk);
        // Approve ton ExerciseSolution à dépenser tes tokens
        IClaimableToken(0xD829b447AbABDb689C1F6DC81CCe3d29b37c5992)
            .approve(0xFB40c9492Fcd7e0b05B4a6B7f78fd130cbe3260c, 1000);
        // Claim points
        IEvaluator(0x822aF04084720Ade89E34e316c169435bBA9C886)
            .ex4_approvedExerciceSolution();
        vm.stopBroadcast();
    }
}

contract ClaimEx5 is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(pk);
        // Revoke : approve à 0
        IClaimableToken(0xD829b447AbABDb689C1F6DC81CCe3d29b37c5992)
            .approve(0xFB40c9492Fcd7e0b05B4a6B7f78fd130cbe3260c, 0);
        // Claim points
        IEvaluator(0x822aF04084720Ade89E34e316c169435bBA9C886)
            .ex5_revokedExerciceSolution();
        vm.stopBroadcast();
    }
}

contract ClaimEx6 is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(pk);
        IEvaluator(0x822aF04084720Ade89E34e316c169435bBA9C886)
            .ex6_depositTokens();
        vm.stopBroadcast();
    }
}

contract ClaimEx7 is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(pk);
        IEvaluator(0x822aF04084720Ade89E34e316c169435bBA9C886)
            .ex7_createERC20();
        vm.stopBroadcast();
    }
}

contract ClaimEx8 is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(pk);
        IEvaluator(0x822aF04084720Ade89E34e316c169435bBA9C886)
            .ex8_depositAndMint();
        vm.stopBroadcast();
    }
}

contract ClaimEx9 is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(pk);
        IEvaluator(0x822aF04084720Ade89E34e316c169435bBA9C886)
            .ex9_withdrawAndBurn();
        vm.stopBroadcast();
    }
}