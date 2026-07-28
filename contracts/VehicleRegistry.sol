// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract VehicleRegistry is ERC721URIStorage, Ownable {

    uint256 private _tokenIds;

    mapping(address => bytes32) public kycRegistry;

    struct Vehicle {
        uint256 id;
        address owner;
        bool active;
    }

    mapping(uint256 => Vehicle) public vehicles;

    event VehicleRegistered(
        uint256 indexed tokenId,
        address indexed owner,
        string metadataURI
    );

    constructor() ERC721("CarShare Vehicle", "CSV") Ownable(msg.sender) {}

    function approveKYC(
        address user,
        bytes32 kycHash
    ) external onlyOwner {
        kycRegistry[user] = kycHash;
    }

    function registerVehicle(
        string calldata metadataURI,
        bytes32 kycHash
    ) external returns(uint256)
    {
        require(
            kycRegistry[msg.sender] == kycHash,
            "KYC required"
        );

        _tokenIds++;

        uint256 tokenId = _tokenIds;

        _safeMint(msg.sender, tokenId);
        _setTokenURI(tokenId, metadataURI);

        vehicles[tokenId] = Vehicle(
            tokenId,
            msg.sender,
            true
        );

        emit VehicleRegistered(
            tokenId,
            msg.sender,
            metadataURI
        );

        return tokenId;
    }
}