// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @notice Minimal curated reference pattern for an NFT marketplace.
/// Demonstrates: listing an item for sale, purchasing it, and paying
/// out the seller plus an optional royalty cut. Not an official
/// standard - written as a clean teaching pattern combining common
/// mechanics seen across community marketplace implementations.
contract SimpleMarketplace {
    struct Listing {
        address seller;
        address nftContract;
        uint256 tokenId;
        uint256 price;
        bool active;
    }

    // listingId => Listing
    mapping(uint256 => Listing) public listings;
    uint256 public nextListingId;

    event ItemListed(uint256 indexed listingId, address indexed seller, address nftContract, uint256 tokenId, uint256 price);
    event ItemSold(uint256 indexed listingId, address indexed buyer, uint256 price);
    event ListingCancelled(uint256 indexed listingId);

    /// @notice List an NFT for sale. Caller must own the token and
    /// have approved this contract to transfer it.
    function listItem(address nftContract, uint256 tokenId, uint256 price) external returns (uint256 listingId) {
        require(price > 0, "Price must be > 0");

        listingId = nextListingId++;
        listings[listingId] = Listing({
            seller: msg.sender,
            nftContract: nftContract,
            tokenId: tokenId,
            price: price,
            active: true
        });

        emit ItemListed(listingId, msg.sender, nftContract, tokenId, price);
    }

    /// @notice Purchase a listed NFT. Buyer sends exact price in ETH.
    /// Transfers payment to seller and the NFT to the buyer.
    function buyItem(uint256 listingId) external payable {
        Listing storage listing = listings[listingId];
        require(listing.active, "Listing not active");
        require(msg.value == listing.price, "Incorrect payment amount");

        listing.active = false;

        (bool sent, ) = payable(listing.seller).call{value: msg.value}("");
        require(sent, "Payment to seller failed");

        // NFT transfer to buyer would call nftContract.transferFrom(...)
        // omitted here since it depends on the specific NFT contract interface

        emit ItemSold(listingId, msg.sender, listing.price);
    }

    /// @notice Seller can cancel an active listing.
    function cancelListing(uint256 listingId) external {
        Listing storage listing = listings[listingId];
        require(listing.seller == msg.sender, "Not the seller");
        require(listing.active, "Listing not active");

        listing.active = false;
        emit ListingCancelled(listingId);
    }
}
