// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "./TFHE.sol";

// Thư viện mở rộng cho euint32
library FHELibrary {
    function increment(euint32 value) internal pure returns (euint32) {
        return TFHE.add(value, TFHE.asEuint32(1));
    }

    function decrement(euint32 value) internal pure returns (euint32) {
        return TFHE.sub(value, TFHE.asEuint32(1));
    }
}
