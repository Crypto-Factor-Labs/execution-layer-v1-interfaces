// SPDX-License-Identifier: GPL-3.0-or-later
pragma solidity ^0.8.7;


interface TokenBridgeInterface {
    function depositQuery(uint128 amount, uint32 targetChain, bool isPBC, uint8 accountType, address to) external view;
    function deposit(uint128 amount, uint32 targetChain, bool isPBC, uint8 accountType, address to, bytes calldata feeStructureFull) external payable;

    function withdraw(address to, uint128 amount, uint32 sourceChain, uint128 sourceQueueId) external;

    function burn(uint128 amount) external;

    function executed(uint128 queueId) external;
    function reverted(uint128 queueId) external;
}