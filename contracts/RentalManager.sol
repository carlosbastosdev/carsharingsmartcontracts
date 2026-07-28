// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract RentalManager is ReentrancyGuard {

    IERC20 public immutable token;

    constructor(address tokenAddress) {
        token = IERC20(tokenAddress);
    }

    enum RentalStatus {
        Available,
        Reserved,
        Active,
        Completed,
        Disputed
    }

    struct VehicleListing {
        address owner;
        uint256 dailyRate;
        uint256 deposit;
        bool available;
    }

    struct Rental {
        uint256 vehicleId;
        address renter;
        address owner;
        uint256 startTime;
        uint256 endTime;
        uint256 amountPaid;
        uint256 deposit;
        RentalStatus status;
    }

    uint256 public nextRentalId;

    mapping(uint256 => VehicleListing) public vehicles;
    mapping(uint256 => Rental) public rentals;

    event RentalCreated(
        uint256 rentalId,
        uint256 vehicleId,
        address renter
    );

    event RentalCompleted(
        uint256 rentalId
    );

    function listVehicle(
        uint256 vehicleId,
        uint256 dailyRate,
        uint256 deposit
    ) external
    {
        vehicles[vehicleId] = VehicleListing(
            msg.sender,
            dailyRate,
            deposit,
            true
        );
    }

    function createRental(
        uint256 vehicleId,
        uint256 durationDays
    )
        external
        nonReentrant
        returns(uint256)
    {
        VehicleListing storage vehicle =
            vehicles[vehicleId];

        require(vehicle.available,
            "Unavailable");

        uint256 rentCost =
            vehicle.dailyRate * durationDays;

        uint256 total =
            rentCost + vehicle.deposit;

        token.transferFrom(
            msg.sender,
            address(this),
            total
        );

        nextRentalId++;

        rentals[nextRentalId] = Rental(
            vehicleId,
            msg.sender,
            vehicle.owner,
            block.timestamp,
            block.timestamp +
                durationDays * 1 days,
            rentCost,
            vehicle.deposit,
            RentalStatus.Reserved
        );

        vehicle.available = false;

        emit RentalCreated(
            nextRentalId,
            vehicleId,
            msg.sender
        );

        return nextRentalId;
    }

    function confirmDelivery(
        uint256 rentalId
    ) external
    {
        Rental storage rental =
            rentals[rentalId];

        require(
            msg.sender ==
            rental.owner,
            "Only owner"
        );

        rental.status =
            RentalStatus.Active;
    }

    function completeRental(
        uint256 rentalId
    ) external
    {
        Rental storage rental =
            rentals[rentalId];

        require(
            msg.sender ==
            rental.owner,
            "Only owner"
        );

        rental.status =
            RentalStatus.Completed;

        token.transfer(
            rental.renter,
            rental.deposit
        );

        token.transfer(
            rental.owner,
            rental.amountPaid
        );

        emit RentalCompleted(
            rentalId
        );
    }
}