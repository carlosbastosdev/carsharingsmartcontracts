import { ethers } from "hardhat";
import fs from "fs";

async function main() {

  const [deployer] = await ethers.getSigners();

  const Timelock =
    await ethers.getContractFactory("TimelockController");

  const timelock =
    await Timelock.deploy(
      172800, //48h
      [],
      [ethers.ZeroAddress],
      deployer.address
    );

  await timelock.waitForDeployment();

  const address =
    await timelock.getAddress();

  save("Timelock", address);

  console.log("Timelock:", address);
}

function save(name:string,address:string){
 const file="./deployments/amoy/addresses.json";
 const data=JSON.parse(fs.readFileSync(file,"utf8"));
 data[name]=address;
 fs.writeFileSync(file,JSON.stringify(data,null,2));
}

main().catch(console.error);