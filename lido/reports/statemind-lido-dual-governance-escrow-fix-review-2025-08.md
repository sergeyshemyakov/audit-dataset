# **Dual Governance escrow fix review and** **deployment validation**

### **18-08-2025 - 19-08-2025**



**0**


## **Table of contents**

**2**
### **1. Project brief**


**4**
### **2. Conclusion**



**1**


## **1. Project brief**

**Title** **Description**



**Client**


**Project name**


**Timeline**

### **Project Log**



**Lido**


**Dual Governance escrow fix review and deployment validation**


**18-08-2025 - 19-08-2025**



**Date** **Commit Hash** **Note**


**Commit for DG updated**
**18-08-2025** **8c77d57a4c415bb69c6873d174be7c30b1103907**
**contracts and service contracts**

### **Short Overview**


**Lido has requested Statemind to review the fix of their Dual Governance contracts and to validate the deployment and service**

**contracts.**


**The purpose of the validation is to ensure that deployed contracts' sources match the audited commit and has the proper**

**parameters. A fix review verifies that the issue has been resolved correctly and that the implementation is sound. Review of**

**service contracts involves verifying their logic and ensuring the correctness of vote construction and Dual Governance state**

**verification.**


**The validation consists of two main parts:**


**[Dual Governance contracts: dual-governance/contracts](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts)**

**[Sevice contracts dual-governance/scripts/escrow-upgrade](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/scripts/escrow-upgrade/mainnet)**

### **Reference commits and audit reports**


**Repository** **Commit** **Audit Report** **Type**


**[dual-governance](https://github.com/lidofinance/dual-governance)** **[3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75](https://github.com/lidofinance/dual-governance/tree/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75)** **<u>[2025-02-05](https://github.com/statemindio/public-audits/blob/main/Lido%20Finance/2024-09-12_Lido_Dual_Governance_2024.pdf)</u>** **Audit**


**[dual-governance](https://github.com/lidofinance/dual-governance)** **[7480c3cdc813312c0c36d6faf0f7e6e4148ebfb2*](https://github.com/lidofinance/dual-governance/tree/7480c3cdc813312c0c36d6faf0f7e6e4148ebfb2)** **<u>[2025-06-05](https://github.com/statemindio/public-audits/blob/main/Lido%20Finance/2025-05-27_Dual_Governance_Script_Review_2025.pdf)</u>** **Deployment**

### **Notes**


*** - As part of the upgrade plan, only a subset of contracts was redeployed. In the new deployment commit**

**8c77d57a4c415bb69c6873d174be7c30b1103907 only the Escrow.sol contract’s code was changed; the other contracts have**



**2**


**not changed since the previous deployment commit.**


**Accordingly, the, DualGovernance.sol, TiebreakerCoreCommittee.sol, TiebreakerSubCommittee.sol contracts were**

**redeployed, but their code was untouched and their bytecode is identical to the audited version. The updated Escrow.sol code**

**has been reviewed. The composition of the Tiebreaker Sub-Committees remains the same. All other deployed contracts remain**

**current.**


**Additional ImmutableDualGovernanceConfigProvider.sol was deployed for legacy contracts to prevent entry into a vulnerable**

**state and allow users to freely withdraw funds from the old Escrow.sol.**

### **Project Scope**


**The audit covered the following files:**


**<u>[Escrow.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/Escrow.sol)</u>** **<u>[AssetsAccounting.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/AssetsAccounting.sol)</u>** **<u>[DualGovernance.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/DualGovernance.sol)</u>**


**<u>[DualGovernanceStateTransitions.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/DualGovernanceStateTransitions.sol)</u>** **<u>[EmergencyProtectedTimelock.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/EmergencyProtectedTimelock.sol)</u>** **<u>[HashConsensus.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/committees/HashConsensus.sol)</u>**


**<u>[ExecutableProposals.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/ExecutableProposals.sol)</u>** **<u>[DualGovernanceStateMachine.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/DualGovernanceStateMachine.sol)</u>** **<u>[WithdrawalsBatchesQueue.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/WithdrawalsBatchesQueue.sol)</u>**


**<u>[Tiebreaker.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/Tiebreaker.sol)</u>** **<u>[EmergencyProtection.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/EmergencyProtection.sol)</u>** **<u>[DualGovernanceConfig.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/DualGovernanceConfig.sol)</u>**


**<u>[EscrowState.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/EscrowState.sol)</u>** **<u>[Proposers.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/Proposers.sol)</u>** **<u>[TiebreakerCoreCommittee.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/committees/TiebreakerCoreCommittee.sol)</u>**


**<u>[TiebreakerSubCommittee.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/committees/TiebreakerSubCommittee.sol)</u>** **<u>[Duration.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/types/Duration.sol)</u>** **<u>[TimelockState.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/TimelockState.sol)</u>**


**<u>[EnumerableProposals.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/EnumerableProposals.sol)</u>** **<u>[PercentD16.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/types/PercentD16.sol)</u>** **<u>[ETHValue.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/types/ETHValue.sol)</u>**


**<u>[ImmutableDualGovernanceConfigProvider.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/ImmutableDualGovernanceConfigProvider.sol)</u>** **<u>[Timestamp.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/types/Timestamp.sol)</u>** **<u>[TimelockedGovernance.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/TimelockedGovernance.sol)</u>**


**<u>[SharesValue.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/types/SharesValue.sol)</u>** **<u>[ResealManager.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/ResealManager.sol)</u>** **<u>[IndexOneBased.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/types/IndexOneBased.sol)</u>**


**<u>[Resealer.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/Resealer.sol)</u>** **<u>[ProposalsList.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/committees/ProposalsList.sol)</u>** **<u>[Executor.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/Executor.sol)</u>**


**<u>[SealableCalls.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/SealableCalls.sol)</u>** **<u>[ExternalCalls.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/libraries/ExternalCalls.sol)</u>** **<u>[DGUpgradeOmnibusMainnet.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/scripts/escrow-upgrade/mainnet/DGUpgradeOmnibusMainnet.sol)</u>**


**<u>[DGUpgradeStateVerifierMainnet.sol](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907/scripts/escrow-upgrade/mainnet/DGUpgradeStateVerifierMainnet.sol)</u>**


**3**


## **2. Conclusion**

**Deployment has been successfully validated, meaning that:**


**Audited commit matches the deployed contracts fully.**

**Default configurations are correct.**

**The contracts are ready for use.**


**Review of fix and service contracts have been successfully completed, meaning that:**


**The Escrow.sol fix resolved the issue and did not introduce any new ones.**

**The service contracts correctly construct vote data and validate the Dual Governance state following the upgrade.**

**No serious vulnerabilities or undisclosed functionality had been found.**

### **Validated commits and audit reports**


**Repository** **Final validated commit** **Audit Report** **Type**


**[dual-governance](https://github.com/lidofinance/dual-governance)** **[8c77d57a4c415bb69c6873d174be7c30b1103907](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907)** **<u>[2025-02-05](https://github.com/statemindio/public-audits/blob/main/Lido%20Finance/2024-09-12_Lido_Dual_Governance_2024.pdf)</u>** **Audit**


**[dual-governance](https://github.com/lidofinance/dual-governance)** **[8c77d57a4c415bb69c6873d174be7c30b1103907](https://github.com/lidofinance/dual-governance/tree/8c77d57a4c415bb69c6873d174be7c30b1103907)** **<u>[2025-06-05](https://github.com/statemindio/public-audits/blob/main/Lido%20Finance/2025-05-27_Dual_Governance_Script_Review_2025.pdf)</u>** **Deployment**

### **Review**


**File name** **Contract deployed on mainnet**


**DGUpgradeOmnibusMainnet.sol** **[0x67988077f29FbA661911d9567E05cc52C51ca1B0](https://etherscan.io/address/0x67988077f29FbA661911d9567E05cc52C51ca1B0#code)**


**DGUpgradeStateVerifierMainnet.sol** **[0x487b764a2085ffd595D9141BAec0A766B7904786](https://etherscan.io/address/0x487b764a2085ffd595D9141BAec0A766B7904786#code)**

### **Deployment**


**File name** **Contract deployed on mainnet**



**DualGovernance.sol**


**Escrow.sol (Implementation)**


**TiebreakerCoreCommittee.sol**


**TiebreakerSubCommittee.sol (Sub Committee 1)**



**<u>[0xC1db28B3301331277e307FDCfF8DE28242A4486E](https://etherscan.io/address/0xC1db28B3301331277e307FDCfF8DE28242A4486E#code)</u>**


**<u>[0xd6A67636c05BeB5B4a5c90D408b03A63c4e39426](https://etherscan.io/address/0xd6A67636c05BeB5B4a5c90D408b03A63c4e39426#code)</u>**


**<u>[0xf65614d73952Be91ce0aE7Dd9cFf25Ba15bEE2f5](https://etherscan.io/address/0xf65614d73952Be91ce0aE7Dd9cFf25Ba15bEE2f5#code)</u>**


**<u>[0x3D3ba54D54bbFF40F2Dfa2A8e27bD4dE3dab2951](https://etherscan.io/address/0x3D3ba54D54bbFF40F2Dfa2A8e27bD4dE3dab2951#code)</u>**



**4**


**TiebreakerSubCommittee.sol (Sub Committee 2)**


**TiebreakerSubCommittee.sol (Sub Committee 3)**


**ImmutableDualGovernanceConfigProvider.sol (for legacy**

**Dual Governance)**



**<u>[0xDBfa0B8A15a503f25224fcA5F84a3853230A715C](https://etherscan.io/address/0xDBfa0B8A15a503f25224fcA5F84a3853230A715C#code)</u>**


**<u>[0xBF048f2111497B6Df5E062811f5fC422804D4baE](https://etherscan.io/address/0xBF048f2111497B6Df5E062811f5fC422804D4baE#code)</u>**


**<u>[0xc934E90E76449F09f2369BB85DCEa056567A327a](https://etherscan.io/address/0xc934E90E76449F09f2369BB85DCEa056567A327a#code)</u>**



**5**


**0**


