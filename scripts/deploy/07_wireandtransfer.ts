import { ethers } from "hardhat";
import fs from "fs";

async function main() {

  const cfg =
    JSON.parse(
      fs.readFileSync(
        "./deployments/amoy/addresses.json",
        "utf8"
      )
    );

  const token =
    await ethers.getContractAt(
      "CarShareToken",
      cfg.CarShareToken
    );

  const registry =
    await ethers.getContractAt(
      "VehicleRegistry",
      cfg.VehicleRegistry
    );

  const rental =
    await ethers.getContractAt(
      "RentalManager",
      cfg.RentalManager
    );

  const arbiter =
    await ethers.getContractAt(
      "DisputeArbiter",
      cfg.DisputeArbiter
    );

  console.log("Wiring contracts...");

  // examples
  // await token.grantRole(...)
  // await registry.setRentalManager(...)
  // await rental.setDisputeArbiter(...)

  console.log("Done.");
}

main().catch(console.error);