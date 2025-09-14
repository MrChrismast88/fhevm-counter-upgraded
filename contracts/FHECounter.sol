// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "./TFHE.sol";
import "./FHELibrary.sol";
import "./FHEUtils.sol";
import "./FHEManager.sol";

contract FHECounter is FHEManager {
    event Increment(address indexed sender, uint32 newValue);

    constructor() FHEManager() {}

    function increment() public {
        baseValue = FHELibrary.increment(baseValue);
        emit Increment(msg.sender, FHEUtils.unwrapToUint(baseValue));
    }

    function decrement() public {
        baseValue = FHELibrary.decrement(baseValue);
    }

    function getCounter() public view returns (uint32) {
        return FHEUtils.unwrapToUint(baseValue);
    }
}
