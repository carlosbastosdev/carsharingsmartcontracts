// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/governance/Governor.sol";
import "@openzeppelin/contracts/governance/extensions/GovernorCountingSimple.sol";
import "@openzeppelin/contracts/governance/extensions/GovernorVotes.sol";
import "@openzeppelin/contracts/governance/extensions/GovernorVotesQuorumFraction.sol";

contract GovernanceDAO is
    Governor,
    GovernorVotes,
    GovernorVotesQuorumFraction,
    GovernorCountingSimple
{
    constructor(
        IVotes token
    )
        Governor("CarShareDAO")
        GovernorVotes(token)
        GovernorVotesQuorumFraction(4)
    {}

    function votingDelay()
        public
        pure
        override
        returns(uint256)
    {
        return 1 days;
    }

    function votingPeriod()
        public
        pure
        override
        returns(uint256)
    {
        return 7 days;
    }

    function proposalThreshold()
        public
        pure
        override
        returns(uint256)
    {
        return 100000 ether;
    }
}