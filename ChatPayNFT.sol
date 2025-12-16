// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @title ChatPayNFT
/// @author Your Name
/// @notice ERC721 NFT with payable minting, limited supply, and burn functionality
contract ChatPayNFT is ERC721Enumerable, Ownable {
    /*//////////////////////////////////////////////////////////////
                                ERRORS
    //////////////////////////////////////////////////////////////*/

    error MaxSupplyReached();
    error InsufficientPayment();
    error NotTokenOwner();

    /*//////////////////////////////////////////////////////////////
                                STORAGE
    //////////////////////////////////////////////////////////////*/

    uint256 public immutable MAX_SUPPLY;
    uint256 public mintPrice;
    string private baseTokenURI;

    /*//////////////////////////////////////////////////////////////
                                EVENTS
    //////////////////////////////////////////////////////////////*/

    event Minted(address indexed to, uint256 indexed tokenId, uint256 paid);
    event BaseURIUpdated(string newBaseURI);
    event MintPriceUpdated(uint256 newPrice);
    event Withdrawn(address indexed owner, uint256 amount);

    /*//////////////////////////////////////////////////////////////
                              CONSTRUCTOR
    //////////////////////////////////////////////////////////////*/

    constructor(
        string memory name_,
        string memory symbol_,
        string memory baseURI_,
        uint256 maxSupply_,
        uint256 initialPrice_
    ) ERC721(name_, symbol_) {
        require(maxSupply_ > 0, "Max supply must be > 0");
        baseTokenURI = baseURI_;
        MAX_SUPPLY = maxSupply_;
        mintPrice = initialPrice_;
    }

    /*//////////////////////////////////////////////////////////////
                               MINTING
    //////////////////////////////////////////////////////////////*/

    /// @notice Users can mint by sending ETH
    function mint() external payable returns (uint256 tokenId) {
        uint256 supply = totalSupply();
        if (supply >= MAX_SUPPLY) revert MaxSupplyReached();
        if (msg.value < mintPrice) revert InsufficientPayment();

        tokenId = supply + 1;
        _safeMint(msg.sender, tokenId);

        // Refund excess ETH if user sent too much
        if (msg.value > mintPrice) {
            payable(msg.sender).transfer(msg.value - mintPrice);
        }

        emit Minted(msg.sender, tokenId, mintPrice);
    }

    /*//////////////////////////////////////////////////////////////
                               METADATA
    //////////////////////////////////////////////////////////////*/

    function _baseURI() internal view override returns (string memory) {
        return baseTokenURI;
    }

    /// @notice Update base URI for metadata
    function setBaseURI(string calldata newBaseURI) external onlyOwner {
        baseTokenURI = newBaseURI;
        emit BaseURIUpdated(newBaseURI);
    }

    /// @notice Update mint price
    function setMintPrice(uint256 newPrice) external onlyOwner {
        mintPrice = newPrice;
        emit MintPriceUpdated(newPrice);
    }

    /*//////////////////////////////////////////////////////////////
                               BURNING
    //////////////////////////////////////////////////////////////*/

    /// @notice Allow token owner to burn their NFT
    function burn(uint256 tokenId) external {
        if (ownerOf(tokenId) != msg.sender) revert NotTokenOwner();
        _burn(tokenId);
    }

    /*//////////////////////////////////////////////////////////////
                             WITHDRAW
    //////////////////////////////////////////////////////////////*/

    /// @notice Owner can withdraw ETH collected from minting
    function withdraw() external onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "No funds");
        payable(owner()).transfer(balance);
        emit Withdrawn(owner(), balance);
    }
}
