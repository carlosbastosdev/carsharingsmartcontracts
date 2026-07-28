import { ethers } from "hardhat";
import fs from "fs";

async function main() {

  const Registry =
    await ethers.getContractFactory("VehicleRegistry");

  const registry = await Registry.deploy();

  await registry.waitForDeployment();

  const address = await registry.getAddress();

  save("VehicleRegistry", address);

  console.log("VehicleRegistry:", address);
}

function save(name:string,address:string){
  const file="./deployments/amoy/addresses.json";

  const data=JSON.parse(fs.readFileSync(file,"utf8"));

  data[name]=address;

  fs.writeFileSync(
    file,
    JSON.stringify(data,null,2)
  );
}

main().catch(console.error);