// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test} from "lib/forge-std/src/Test.sol";
import {StrictNFT} from "src/StrictNFT.sol";

contract TestStrictNFT is Test {
    StrictNFT nft;
    address owner = makeAddr("OWNER");
    address client1 = makeAddr("CLIENT1");

    function setUp() public {
        vm.prank(owner);
        nft = new StrictNFT("MyNFT", "MNFT");
    }

    function testMint() public {
        vm.prank(owner);
        nft.mint(client1);
        assertEq(nft.totalMinted(), 1, "No of mints not correct");
        assertEq(nft.ownerOf(0), client1, "Intended person has not gotten the nft");
    }

    function testMintNotOwner() public {
        vm.prank(client1);
        vm.expectRevert();
        nft.mint(owner);
    }

    function testMaxSupplyLimit() public {
        for (uint256 i = 0; i < 10000; i++) {
            vm.prank(owner);
            nft.mint(client1);
        }
        vm.prank(owner);
        vm.expectRevert();
        nft.mint(client1);
    }

    function testSetTokenUriExtreme() public {
        vm.startPrank(owner);
        nft.mint(client1);
        nft.setTokenURI(0, "abc");
        vm.expectRevert();
        nft.setTokenURI(1, "abc");
        vm.expectRevert();
        nft.setTokenURI(0, "");
        vm.expectRevert();
        nft.setTokenURI(0, "abdc");
    }

    function testTransferOwnership() public {
        vm.startPrank(owner);
        nft.mint(client1);
        assertEq(nft.owner(), owner, "Owner is not the owner");
        address newOwner = makeAddr("NEWOWNER");
        nft.transferOwnership(newOwner);
        assertEq(nft.owner(), newOwner, "Ownership not chnged.");
    }

    function testCheckIfNftExistForTokenId() public {
        vm.startPrank(owner);
        nft.mint(client1);
        vm.expectRevert();
        nft.setTokenURI(0, "");
        vm.stopPrank();
    }

    function testTokenURI() public {
        vm.prank(owner);
        nft.mint(client1);
        vm.prank(owner);
        nft.setTokenURI(0, "abc");
        vm.stopPrank();
        string memory tokenUri = nft.tokenURI(0);
        assertEq(tokenUri, "abc", "TokenURI not returned right.");
        vm.expectRevert();
        nft.tokenURI(1);
    }
}
