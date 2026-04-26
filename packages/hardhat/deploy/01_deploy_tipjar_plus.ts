import { HardhatRuntimeEnvironment } from "hardhat/types";
import { DeployFunction } from "hardhat-deploy/types";

const deployTipJarPlus: DeployFunction = async function (hre: HardhatRuntimeEnvironment) {
  const { deployer } = await hre.getNamedAccounts();
  const { deploy } = hre.deployments;

  // 0.001 ETH = 1000000000000000 wei
  const minimumTip = "1000000000000000";

  await deploy("TipJarPlus", {
    from: deployer,
    args: [minimumTip],
    log: true,
    autoMine: true,
  });

  console.log("✅ TipJarPlus deployed with minimumTip:", minimumTip);
};

export default deployTipJarPlus;
deployTipJarPlus.tags = ["TipJarPlus"];
