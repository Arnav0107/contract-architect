# Corpus Sources

## OpenZeppelin Contracts (v5.6.1)
Source: https://github.com/OpenZeppelin/openzeppelin-contracts (tag v5.6.1)
Copied from local split-bill lib/ on 2026-07-24

Files:
- ERC721.sol
- ERC721Royalty.sol
- Ownable.sol
- ReentrancyGuard.sol
- AccessControl.sol

## Solidity Official Docs - Auction Examples
Source: https://github.com/ethereum/solidity/blob/develop/docs/examples/blind-auction.rst
Extracted 2026-08-02

Files:
- SimpleAuction.sol (open auction reference)
- BlindAuction.sol (sealed-bid auction reference)

## Storage Layout Notes
Source: curated notes (not a direct doc extract) — summarized from
Solidity storage layout conventions
Created 2026-08-02

## Simple Marketplace Pattern
Source: curated notes (not an official standard - no OpenZeppelin or
Solidity-docs marketplace exists). Combines common listing/buy/cancel
mechanics observed across community marketplace implementations,
written as clean original reference code.
Created 2026-08-05
