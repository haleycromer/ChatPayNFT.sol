# ChatPayNFT.sol
ERC721 NFT with chat-to-pay minting, owner-controlled price, metadata support, and burn/withdraw functionality.

ChatNFT is an ERC721 smart contract designed for modern NFT applications with chat-to-pay style minting.  
It demonstrates secure, professional Solidity patterns suitable for production and interviews.

## Features

- **Payable Minting:** Users can mint NFTs by sending ETH directly. Excess ETH is automatically refunded.
- **Limited Supply:** Enforces a maximum number of NFTs.
- **Owner-Controlled Price:** The contract owner can update the mint price dynamically.
- **Metadata Support:** Supports updating the base URI for token metadata.
- **Burn Functionality:** Token owners can burn their NFTs if desired.
- **Withdraw Funds:** Owner can safely withdraw collected ETH.
- **OpenZeppelin Standards:** Uses ERC721Enumerable and Ownable for safe token tracking and access control.
- **Events & Custom Errors:** Gas-efficient and transparent logging of all important actions.

## Deployment Parameters

When deploying the contract, provide:

- `name_` – Name of the NFT collection (e.g., "Advanced Chat NFT")  
- `symbol_` – Symbol for the collection (e.g., "ACNFT")  
- `baseURI_` – Base URI for metadata (e.g., `"ipfs://Qm..."`)  
- `maxSupply_` – Maximum number of NFTs that can be minted  
- `initialPrice_` – Price in wei for minting each NFT

## Usage

1. **Minting:** Users call `mint()` and send ETH ≥ `mintPrice`.  
2. **Burning:** Token owners can call `burn(tokenId)` to burn their NFT.  
3. **Update Base URI:** Owner can call `setBaseURI(newURI)` to change metadata location.  
4. **Update Mint Price:** Owner can call `setMintPrice(newPrice)` to adjust the mint price.  
5. **Withdraw Funds:** Owner calls `withdraw()` to transfer collected ETH to their wallet.

## Events

- `Minted(address indexed to, uint256 indexed tokenId, uint256 paid)` – Emitted when a new NFT is minted  
- `BaseURIUpdated(string newBaseURI)` – Emitted when base URI changes  
- `MintPriceUpdated(uint256 newPrice)` – Emitted when mint price changes  
- `Withdrawn(address indexed owner, uint256 amount)` – Emitted when owner withdraws ETH

## Notes

- The contract uses **custom errors** for gas efficiency.  
- Metadata is off-chain, stored via base URI (e.g., IPFS).  
- Designed for clarity, security, and auditability.  

