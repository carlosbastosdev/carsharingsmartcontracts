import { ethers } from "hardhat";
import fs from "fs";

async function main() {
  const [deployer] = await ethers.getSigners();

  console.log("Deploying CarShareToken...");
  console.log("Deployer:", deployer.address);

  const Token = await ethers.getContractFactory("CarShareToken");

  const token = await Token.deploy(
    deployer.address
  );

  await token.waitForDeployment();

  const address = await token.getAddress();

  save("CarShareToken", address);

  console.log("CarShareToken:", address);
}

function save(name: string, address: string) {
  const file = "./deployments/amoy/addresses.json";

  let data:any = {};

  if (fs.existsSync(file))
    data = JSON.parse(fs.readFileSync(file, "utf8"));

  data[name] = address;

  fs.mkdirSync("./deployments/amoy", { recursive: true });

  fs.writeFileSync(file, JSON.stringify(data, null, 2));
}

main().catch(console.error);