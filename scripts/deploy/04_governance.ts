import { ethers } from "hardhat";
import fs from "fs";

async function main() {

  const addresses =
    JSON.parse(
      fs.readFileSync(
        "./deployments/amoy/addresses.json",
        "utf8"
      )
    );

  const DAO =
    await ethers.getContractFactory(
      "GovernanceDAO"
    );

  const dao =
    await DAO.deploy(
      addresses.CarShareToken
    );

  await dao.waitForDeployment();

  const daoAddress =
    await dao.getAddress();

  addresses.GovernanceDAO =
    daoAddress;

  fs.writeFileSync(
    "./deployments/amoy/addresses.json",
    JSON.stringify(addresses,null,2)
  );

  console.log(
    "GovernanceDAO:",
    daoAddress
  );
}

main().catch(console.error);