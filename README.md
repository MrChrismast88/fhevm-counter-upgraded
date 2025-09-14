# fhevm-counter-upgraded

Demo counter contract for Zama fhEVM on Sepolia testnet.  
This version has **6 files** (closer to the Nerevarine repo).

## Deploy Guide

1. Open Remix: https://remix.ethereum.org
2. Create folder `contracts/`, add all 6 files
3. Compile `FHECounter.sol` with compiler `0.8.24`
4. Deploy with "Injected Provider – MetaMask" on Sepolia
5. Interact:
   - `increment()` → tăng counter
   - `decrement()` → giảm counter
   - `getCounter()` → xem giá trị counter
