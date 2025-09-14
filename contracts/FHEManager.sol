// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "./euint32.sol";
import "./TFHE.sol";

// Quản lý biến euint32 toàn cục
contract FHEManager {
    euint32 internal baseValue;

    constructor() {
        baseValue = TFHE.asEuint32(0);
    }

    function getBaseValue() public view returns (uint32) {
        return euint32.unwrap(baseValue);
    }
}
