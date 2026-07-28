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

  const Arbiter =
    await ethers.getContractFactory(
      "DisputeArbiter"
    );

  const arbiter =
    await Arbiter.deploy();

  await arbiter.waitForDeployment();

  cfg.DisputeArbiter =
    await arbiter.getAddress();

  fs.writeFileSync(
    "./deployments/amoy/addresses.json",
    JSON.stringify(cfg,null,2)
  );

  console.log(
    "DisputeArbiter:",
    cfg.DisputeArbiter
  );
}

main().catch(console.error);