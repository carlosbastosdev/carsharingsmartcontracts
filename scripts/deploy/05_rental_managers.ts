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

  const Rental =
    await ethers.getContractFactory(
      "RentalManager"
    );

  const rental =
    await Rental.deploy(
      cfg.CarShareToken
    );

  await rental.waitForDeployment();

  cfg.RentalManager =
    await rental.getAddress();

  fs.writeFileSync(
    "./deployments/amoy/addresses.json",
    JSON.stringify(cfg, null, 2)
  );

  console.log(
    "RentalManager:",
    cfg.RentalManager
  );
}

main().catch(console.error);