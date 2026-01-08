// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {ERC721} from "lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "lib/openzeppelin-contracts/contracts/access/Ownable.sol";

contract StrictNFT is ERC721, Ownable {
    uint256 public totalMinted;
    uint256 public constant MAX_SUPPLY = 10000;
    mapping(uint256 => string) private idToTokenUri;

    error StrictNFT__MaxNFTLimitReached();
    error StrictNFT__MetaDataCanOnlyBeChangedOnce();
    error StrictNFT__InvalidTokenId();
    error StrictNFT__InvalidTokenURI();

    event StrictNFT__NFTMinted(address indexed mintedTo, uint256 indexed tokenId);
    event StrictNFT__NFTMetadataUpdated(uint256 indexed tokenId);

    constructor(string memory _name, string memory _symbol) ERC721(_name, _symbol) Ownable(msg.sender) {}

    function mint(address to) external onlyOwner {
        require(MAX_SUPPLY > totalMinted, StrictNFT__MaxNFTLimitReached());
        _safeMint(to, totalMinted);
        totalMinted++;
        emit StrictNFT__NFTMinted(to, totalMinted);
    }

    function checkIfNftExistForTokenId(uint256 _id) public view returns (bool) {
        if (totalMinted > _id && _id >= 0) {
            return true;
        } else {
            return false;
        }
    }

    function setTokenURI(uint256 _id, string memory _newTokenUri) external onlyOwner {
        if (!checkIfNftExistForTokenId(_id)) {
            revert StrictNFT__InvalidTokenId();
        }
        if (bytes(idToTokenUri[_id]).length != 0) {
            revert StrictNFT__MetaDataCanOnlyBeChangedOnce();
        }
        if (bytes(_newTokenUri).length == 0) {
            revert StrictNFT__InvalidTokenURI();
        }
        idToTokenUri[_id] = _newTokenUri;
        emit StrictNFT__NFTMetadataUpdated(_id);
    }

    function tokenURI(uint256 _id) public view override returns (string memory) {
        if (!checkIfNftExistForTokenId(_id)) {
            revert StrictNFT__InvalidTokenId();
        }
        return idToTokenUri[_id];
    }
}
