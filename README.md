# Car Sharing Smart Contracts

A Hardhat-based Solidity project for a car sharing ecosystem. This repository includes smart contracts for tokenized access, vehicle registration, rental management, governance, and dispute arbitration.

## Contracts

- `contracts/CarShareToken.sol` - ERC-20 token used within the car sharing platform.
- `contracts/VehicleRegistry.sol` - Registry for vehicles and owners.
- `contracts/RentalManager.sol` - Rental workflow management and access control for vehicle rentals.
- `contracts/GovernanceDao.sol` - DAO governance module for platform decisions.
- `contracts/DisputeArbiter.sol` - Arbitration and dispute resolution logic.

## Requirements

- Node.js 18+ (or a compatible version)
- npm
- Hardhat

## Setup

```bash
npm install
```

## Common commands

- Compile contracts:

```bash
npx hardhat compile
```

- Run tests:

```bash
npx hardhat test
```

- Run a script:

```bash
npx hardhat run scripts/deploy/01_token.ts --network <network>
```

## Project structure

- `contracts/` - Solidity contract source files.
- `scripts/` - Deployment and helper scripts.
- `test/` - Unit and integration tests.
- `typechain-types/` - Generated TypeScript contract bindings.
- `deployments/` - Deployment metadata and addresses.

## Notes

- This repository uses OpenZeppelin contracts and Chainlink integration.
- Adjust network configuration and environment variables in `hardhat.config.ts` as needed.
