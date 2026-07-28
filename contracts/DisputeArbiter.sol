// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DisputeArbiter {

    struct Dispute {
        uint256 rentalId;
        bool resolved;
        uint256 votesOwner;
        uint256 votesRenter;
    }

    uint256 public nextDisputeId;

    mapping(uint256 => Dispute)
        public disputes;

    mapping(address => bool)
        public jurors;

    address public admin;

    constructor() {
        admin = msg.sender;
    }

    function addJuror(
        address juror
    ) external
    {
        require(
            msg.sender == admin
        );

        jurors[juror] = true;
    }

    function openDispute(
        uint256 rentalId
    ) external returns(uint256)
    {
        nextDisputeId++;

        disputes[nextDisputeId] = Dispute({
            rentalId: rentalId,
            resolved: false,
            votesOwner: 0,
            votesRenter: 0
        });

        return nextDisputeId;
    }

    function vote(
        uint256 disputeId,
        bool ownerWins
    ) external
    {
        require(
            jurors[msg.sender],
            "Not juror"
        );

        if(ownerWins)
            disputes[disputeId]
            .votesOwner++;
        else
            disputes[disputeId]
            .votesRenter++;
    }

    function resolve(
        uint256 disputeId
    )
        external
        returns(bool ownerWon)
    {
        Dispute storage d =
            disputes[disputeId];

        require(!d.resolved);

        d.resolved = true;

        ownerWon =
            d.votesOwner >
            d.votesRenter;
    }
}