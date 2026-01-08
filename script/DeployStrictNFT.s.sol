// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "lib/forge-std/src/Script.sol";
import {StrictNFT} from "src/StrictNFT.sol";

contract DeployStrictNft is Script {
    function run() public {
        StrictNFT nft;
        vm.startBroadcast();
        nft = new StrictNFT("MyNFT", "MNFT");
        vm.stopBroadcast();
    }
}
// 0xc33b860a8C4eE363E037BAC755DF67995cF6439d

// base uri QmdbbvSXS6JSK6mAEXKEyqeLR9WDGZw59qkVJp2k8ufQZv