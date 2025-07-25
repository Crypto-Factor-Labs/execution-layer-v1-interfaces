// SPDX-License-Identifier: GPL-3.0-or-later
pragma solidity ^0.8.7;

interface TokenBridgeDeployerInterface {
    // In the future
    //function deployMultiChain(address erc20Token, bytes32 refCode) payable external returns (address);

    struct TokenBridgeDeploymentInputs {
        address tokenAddress;
        uint256 initialLiquidity;
    }

    function deployLocalInstance(TokenBridgeDeploymentInputs calldata bridgeData, bytes32 refCode) payable external returns (address);
    function upgradeLocalInstance(address erc20Token) external returns (address);
}
