# StrictNFT — Customizable Per-Token Metadata NFT Collection

## Overview  
A Solidity ERC-721 NFT smart contract deployed on Ethereum testnets (Sepolia) supporting dynamic, per-token metadata with immutability guarantees once metadata is locked. Metadata and images are hosted on IPFS.

## Table of Contents  
- [StrictNFT — Customizable Per-Token Metadata NFT Collection](#strictnft--customizable-per-token-metadata-nft-collection)
  - [Overview](#overview)
  - [Table of Contents](#table-of-contents)
  - [Contract Details](#contract-details)
  - [Deployment](#deployment)
  - [Minting Rules](#minting-rules)
  - [Metadata Handling](#metadata-handling)
  - [Ownership \& Access Control](#ownership--access-control)
  - [Testing and Verification](#testing-and-verification)
  - [Mainnet Deployment Notes](#mainnet-deployment-notes)
  - [Known Limitations](#known-limitations)
  - [Support \& Contact](#support--contact)
  - [Appendix: Useful Commands](#appendix-useful-commands)

## Contract Details  
- **Contract Name:** StrictNFT  
- **Compiler Version:** Solidity ^0.8.19  
- **Max Supply:** 10,000 NFTs  
- **Token IDs:** Sequential starting at 1  
- **Metadata Storage:** Per-token URI stored on-chain mapping, immutable after locking  
- **Minting:** Only contract owner can mint tokens  
- **Ownership:** Owner can transfer contract ownership

## Deployment

| Network  | Contract Address                        | Notes                   |
| -------- | ------------------------------------- | ----------------------- |
| Sepolia  | `0xYourSepoliaContractAddressHere`    | Testnet deployment      |
| Mainnet  | _To be deployed_                       | Requires real ETH gas   |

- Deployment was done via [your deployment method/tool].  
- Metadata and images are hosted on IPFS with public gateways.

## Minting Rules  
- Only **contract owner** can mint NFTs.  
- NFTs are minted sequentially: tokenId 1, 2, 3... up to max supply.  
- Minting past max supply (10,000) will revert.  
- `_safeMint` is used to ensure safe transfers to contracts.  

## Metadata Handling  
- Metadata URI is **settable once per token** by owner only.  
- Once set, metadata is **immutable** (cannot be changed).  
- Metadata includes JSON conforming to ERC-721 standard, typically with `name`, `description`, and `image`.  
- Images and metadata JSON files are hosted on IPFS, enabling decentralized storage.  
- Marketplaces can fetch and display metadata dynamically via `tokenURI()`.

## Ownership & Access Control  
- Contract uses OpenZeppelin `Ownable` pattern.  
- The deployer is initially the owner.  
- Ownership can be transferred via `transferOwnership(address newOwner)`.  
- Only owner can mint and set metadata.  

**Important:** Ensure ownership is transferred to client or managed according to agreement before production deployment.

## Testing and Verification  
- Contract tested on Sepolia testnet.  
- Verified minting, metadata assignment, and locking logic.  
- Metadata properly reflected on OpenSea (testnet).  
- Includes safeguards to prevent metadata overwrites.  
- Custom errors used for gas efficiency and clarity.

## Mainnet Deployment Notes  
- Must deploy with a secure wallet holding sufficient ETH for gas fees.  
- Use a reliable Ethereum mainnet RPC provider (Infura, Alchemy, etc.).  
- Update frontend/client apps with new mainnet contract address.  
- Verify and publish contract source code on Etherscan for transparency.  
- Recommended: Final security audit or review before mainnet launch.

## Known Limitations  
- Metadata immutability depends on the owner properly locking each token's metadata.  
- Minting and metadata setting require owner access; no public minting feature implemented.  
- Metadata storage off-chain on IPFS; availability depends on IPFS pinning services.  

## Support & Contact  
For questions, issues, or future enhancements:  
- **Developer:** Muhammad Zaid Zaheer  
- **Email:** muhammadzaidzaheer@gmail.com  
- **GitHub:** https://github.com/ZaIdZaHeEr 
- **Project Repo:** [link to repo]  

## Appendix: Useful Commands  

**Mint NFT**  
```solidity
mint(address to);
