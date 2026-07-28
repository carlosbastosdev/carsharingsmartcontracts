// scripts/test.ts

import hre from "hardhat";

async function main() {

    const provider = hre.ethers.provider;

    const block = await provider.getBlockNumber();

    console.log("Current block:", block);

    const [signer] =
        await hre.ethers.getSigners();

    console.log(
        "Signer:",
        signer.address
    );
}

main().catch(console.error);