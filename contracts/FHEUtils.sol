// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "./euint32.sol";

// Một số hàm hỗ trợ demo
library FHEUtils {
    function unwrapToUint(euint32 value) internal pure returns (uint32) {
        return euint32.unwrap(value);
    }
}
