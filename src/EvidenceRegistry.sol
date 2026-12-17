// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Experimental append-only evidence commitments. Does not verify report truth.
contract EvidenceRegistry {
    address public immutable owner;
    mapping(address => bool) public publishers;
    struct Evidence {
        address publisher;
        uint64 sourceChainId;
        uint64 sourceBlockNumber;
        bytes32 sourceBlockHash;
        bytes32 reportHash;
    }
    mapping(bytes32 => Evidence) private records;
    error Unauthorized();
    error InvalidEvidence();
    error AlreadyExists();
    error UnknownEvidence();
    event PublisherSet(address indexed publisher, bool allowed);
    event EvidenceCommitted(bytes32 indexed id, address indexed publisher, bytes32 indexed reportHash, uint64 sourceChainId, uint64 sourceBlockNumber, bytes32 sourceBlockHash);
    constructor() { owner = msg.sender; publishers[msg.sender] = true; emit PublisherSet(msg.sender, true); }
    function setPublisher(address publisher, bool allowed) external {
        if (msg.sender != owner) revert Unauthorized();
        if (publisher == address(0)) revert InvalidEvidence();
        publishers[publisher] = allowed;
        emit PublisherSet(publisher, allowed);
    }
    function commit(uint64 sourceChainId, uint64 sourceBlockNumber, bytes32 sourceBlockHash, bytes32 reportHash) external returns (bytes32 id) {
        if (!publishers[msg.sender]) revert Unauthorized();
        if (sourceChainId == 0 || sourceBlockHash == bytes32(0) || reportHash == bytes32(0)) revert InvalidEvidence();
        id = keccak256(abi.encode(msg.sender, sourceChainId, sourceBlockNumber, sourceBlockHash, reportHash));
        if (records[id].publisher != address(0)) revert AlreadyExists();
        records[id] = Evidence(msg.sender, sourceChainId, sourceBlockNumber, sourceBlockHash, reportHash);
        emit EvidenceCommitted(id, msg.sender, reportHash, sourceChainId, sourceBlockNumber, sourceBlockHash);
    }
    function getEvidence(bytes32 id) external view returns (Evidence memory) {
        Evidence memory evidence = records[id];
        if (evidence.publisher == address(0)) revert UnknownEvidence();
        return evidence;
    }
}
