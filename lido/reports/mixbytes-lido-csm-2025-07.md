# Lido CSM Security Audit Report

##### JULY 18, 2025


### Table of Contents

1. Introduction


1.1 Disclaimer


1.3 Project Overview


1.4 Project Dashboard


1.5 Summary of findings


1.6 Conclusion


2. FINDINGS REPORT


2.1 Critical


2.2 High


2.3 Medium


2.4 Low


3. ABOUT MIXBYTES


1.4 Security Assessment Methodology


1.5 Risk Classification


1.6 Summary of Findings


2. Findings Report


2.1 Critical


2.2 High


2.3 Medium


M-1 Inconsistent Bond Curve Update Handling


M-2 Potential Mismanagement of Updated Withdrawal Vault Addresses


M-3 Unchecked Guardian Quorum Value


M-4 Reuse of Guardian Signatures for Pausing Deposits


M-5 Bond Curve is Not Reset Inside the submitInitialSlashing Function


M-6 Possible missing _updateDepositableValidatorsCount calls


M-7 Griefing of CSModule.addValidatorKeysETH() with CSModule.depositETH()



4


4


4


5


10


11


13


13


14


15


20


33


34


36


37


40


40


40


40


40


41


42


43


44


45


46


#### 1


M-8 Griefing of CSModule.compensateELRewardsStealingPenalty()


M-9 Incorrect Check For data.length in the AccountingOracle Contract


M-10 Potential Misallocation of Validators in _getDepositsAllocation Function


2.4 Low


L-1 Inefficient Conversion Method in Bond Calculation


L-2 Lack of Validation for curveId in Constructor


L-3 Potential Front-Running Vulnerability in Reward Claim Process


L-4 Lack of Checks for Service Addresses


L-5 Lack of Existence Check for Node Operator ID


L-6 Missing Validation of Key Removal Charge


L-7 Redundant Function Definition


L-8 Lack of Upper Limit Validation


L-9 Inflexibility in Contract Pause Duration Extension


L-10 reportELRewardsStealingPenalty can be called with amount set to 0


L-11 ELRewardsStealingPenaltySettled event shouldn't be emitted in some cases


L-12 Unused AlreadyWithdrawn error


L-13 _treeCid is not checked for duplicate value


L-14 Unused function _checkProcessingDeadline()


L-15 Unnecessary modifier whenPaused


L-16 Possibility of overflow inside an unchecked block in CSBondLock._lock()


L-17 Using of a constant value instead of a constant name in

CSModule.initialize()


L-18 Missing Validation for Withdrawal Queue Limits


L-19 Missing Nonce Increment in addNodeOperator Function


L-20 Potential Issue with Signature Verification in pauseDeposits Function


L-21 Missing Validation of depositCalldata in depositBufferedEther Function


L-22 Potential Rounding Errors in _getDepositsAllocation Function


L-23 Lack of Index Validation in at Function



47


48


49


50


50


51


52


53


54


55


56


57


58


59


60


61


62


63


64


65


66


67


68


69


70


71


72


#### 2


L-24 Missing Checks for _pauseIntentValidityPeriodBlocks and

_maxOperatorsPerUnvetting Values


L-25 Unnecessary Inheritance


L-26 Incorrect Comment


L-27 Possible Multiple Signature Usage in

DepositSecurityModule.depositBufferedEther()


L-28 Lack of genesisTime Check in HashConsensus and BaseOracle Constructors


L-29 Missing Proof Length Check in getFeesToDistribute Function


L-30 Chain Id Value is Used in the DepositSecurityModule Constructor


L-31 Missing Nonce Increment in _updateRefundValidatorsKeysCount Function


3. About MixBytes



73


74


75


76


77


78


79


80


81


#### 3


## 1. Introduction

### 1.1 Disclaimer

The audit makes no statements or warranties regarding the utility, safety, or security of


the code, the suitability of the business model, investment advice, endorsement of the


platform or its products, the regulatory regime for the business model, or any other claims


about the fitness of the contracts for a particular purpose or their bug-free status.

### 1.3 Project Overview


The Community Staking Module (CSM) is a permissionless staking module designed to onboard


community stakers as Node Operators within the Lido on Ethereum protocol. The primary


objective of CSM is to democratize the participation in staking activities by minimizing


entry barriers and fostering a decentralized network of validators.

#### 4


### 1.4 Project Dashboard

Project Summary


Title Description


Client Lido


Project name CSM


Timeline 23.07.2024 - 08.07.2025


Number of Auditors 3


Project Log


Date Commit Hash Note


23.07.2024 a898d045b63303294752d1a60ad9dfe8d8ba69ca Commit for the


audit (Community


Staking Module)


23.07.2024 fafa232a7b3522fdee5600c345b5186b4bcb7ada Commit for the


audit (Core)


23.07.2024 6d63d68f8d01668114dc46e170a24e400976d950 Commit for the


audit (EasyTrack


1)


23.07.2024 13f78f1ec44436abfb1b2a55f640e2178f79d029 Commit for the


audit (EasyTrack


2)


14.08.2024 638933f0e0740e049328b6e2dba616a4b93d1e64 Commit for the


audit (Data Bus)


17.09.2024 0e4b33a2a0c8679319c4befd0c92c84107fa2bd1 Commit for the


re-audit


(Community


Staking Module)


25.09.2024 1ffbb7e49e112fcac678f59bf63ba57a7e522874 Commit for the


re-audit (Core)


#### 5


Date Commit Hash Note


26.09.2024 cdc6e335ae907a5ba1160091824ce2ebe2e0842f Commit for the


re-audit 2


(Community


Staking Module)


01.10.2024 9c7d014844395b37a64b3ca4ed5dc27de0af23a5 Commit for the


re-audit 3


(Community


Staking Module)


07.10.2024 347496df916c3b987a7f3fe8b0bd85c9b62ad730 Commit with the


update (Community


Staking Module)


23.01.2025 3469910c0d29a54b37d0c4de3cf527a3e7be2099 Commit with the


update (Community


Staking Module)


08.07.2025 d29a0bf4dac8d78550016beb82dbf16431db5ced Commit with the


update (Community


Staking Module)


Project Scope


The audit covered the following files:


File name Link


src/ CSFeeDistributor.sol [CSFeeDistributor.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSFeeDistributor.sol)


src/ CSAccounting.sol [CSAccounting.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSAccounting.sol)


src/ CSFeeOracle.sol [CSFeeOracle.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSFeeOracle.sol)


src/ CSVerifier.sol [CSVerifier.sol](https://github.com/lidofinance/community-staking-module/blob/d29a0bf4dac8d78550016beb82dbf16431db5ced/src/CSVerifier.sol)


src/ CSModule.sol [CSModule.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol)


src/ CSEarlyAdoption.sol [CSEarlyAdoption.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSEarlyAdoption.sol)



src/ lib/ base-oracle/


HashConsensus.sol


src/ lib/ base-oracle/


BaseOracle.sol



[HashConsensus.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/base-oracle/HashConsensus.sol)


[BaseOracle.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/base-oracle/BaseOracle.sol)


#### 6


File name Link


src/ lib/ SigningKeys.sol [SigningKeys.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/SigningKeys.sol)



src/ lib/ proxy/


OssifiableProxy.sol


src/ lib/


TransientUintUintMapLib.sol



[OssifiableProxy.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/proxy/OssifiableProxy.sol)


[TransientUintUintMapLib.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/TransientUintUintMapLib.sol)



src/ lib/ NOAddresses.sol [NOAddresses.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/NOAddresses.sol)



src/ lib/


ValidatorCountsReport.sol



[ValidatorCountsReport.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/ValidatorCountsReport.sol)



src/ lib/ utils/ PausableUntil.sol [PausableUntil.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/utils/PausableUntil.sol)


src/ lib/ utils/ Versioned.sol [Versioned.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/utils/Versioned.sol)


src/ lib/ Types.sol [Types.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/Types.sol)


src/ lib/ SSZ.sol [SSZ.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/SSZ.sol)


src/ lib/ GIndex.sol [GIndex.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/GIndex.sol)


src/ lib/ QueueLib.sol [QueueLib.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/QueueLib.sol)


src/ lib/ AssetRecovererLib.sol [AssetRecovererLib.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/AssetRecovererLib.sol)


src/ lib/ UnstructuredStorage.sol [UnstructuredStorage.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/UnstructuredStorage.sol)


src/ abstract/ CSBondLock.sol [CSBondLock.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondLock.sol)


src/ abstract/ CSBondCurve.sol [CSBondCurve.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCurve.sol)


src/ abstract/ CSBondCore.sol [CSBondCore.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCore.sol)


src/ abstract/ AssetRecoverer.sol [AssetRecoverer.sol](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/AssetRecoverer.sol)



contracts/ 0.4.24/ nos/


NodeOperatorsRegistry.sol


contracts/ 0.8.9/


DepositSecurityModule.sol


contracts/ 0.8.9/


StakingRouter.sol



[NodeOperatorsRegistry.sol](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.4.24/nos/NodeOperatorsRegistry.sol)


[DepositSecurityModule.sol](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol)


[StakingRouter.sol](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/StakingRouter.sol)


#### 7


File name Link



contracts/ 0.8.9/ oracle/


AccountingOracle.sol


contracts/ 0.8.9/ sanity_checks/


OracleReportSanityChecker.sol


contracts/ common/ lib/


MinFirstAllocationStrategy.sol


contracts/ EVMScriptFactories/


UpdateTargetValidatorLimits.sol


contracts/ EVMScriptFactories/


CSMSettleELStealingPenalty.sol



[AccountingOracle.sol](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/oracle/AccountingOracle.sol)


[OracleReportSanityChecker.sol](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol)


[MinFirstAllocationStrategy.sol](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/common/lib/MinFirstAllocationStrategy.sol)


[UpdateTargetValidatorLimits.sol](https://github.com/lidofinance/easy-track/blob/6d63d68f8d01668114dc46e170a24e400976d950/contracts/EVMScriptFactories/UpdateTargetValidatorLimits.sol)


[CSMSettleELStealingPenalty.sol](https://github.com/lidofinance/easy-track/blob/13f78f1ec44436abfb1b2a55f640e2178f79d029/contracts/EVMScriptFactories/CSMSettleELStealingPenalty.sol)



contracts/ DataBus.sol [DataBus.sol](https://github.com/lidofinance/data-bus/blob/638933f0e0740e049328b6e2dba616a4b93d1e64/contracts/DataBus.sol)


Deployments



File name



Contract deployed on


mainnet



Comment



OssifiableProxy.sol [0xdA7dE2...Bf9EA83F](https://etherscan.io/address/0xdA7dE2ECdDfccC6c3AF10108Db212ACBBf9EA83F) Proxy for CSModule.sol


CSModule.sol [0x8daEa5...7c1D895B](https://etherscan.io/address/0x8daEa53b17a629918CDFAB785C5c74077c1D895B)


CSVerifier.sol [0xec6cc1...f587b05d](https://etherscan.io/address/0xec6cc185f671f627fb9b6f06c8772755f587b05d)


CSEarlyAdoption.sol [0x3D5148...67F90c0E](https://etherscan.io/address/0x3D5148ad93e2ae5DedD1f7A8B3C19E7F67F90c0E)


OssifiableProxy.sol [0x4d72BF...b069e5Da](https://etherscan.io/address/0x4d72BFF1BeaC69925F8Bd12526a39BAAb069e5Da) Proxy for


CSAccounting.sol


CSAccounting.sol [0x71FCD2...aabf2758](https://etherscan.io/address/0x71FCD2a6F38B644641B0F46c345Ea03Daabf2758)


OssifiableProxy.sol [0xD99CC6...F6F618D0](https://etherscan.io/address/0xD99CC66fEC647E68294C6477B40fC7E0F6F618D0) Proxy for


CSFeeDistributor.sol


CSFeeDistributor.sol [0x17Fc61...22E444f0](https://etherscan.io/address/0x17Fc610ecbbAc3f99751b3B2aAc1bA2b22E444f0)


OssifiableProxy.sol [0x4D4074...38DdF7FB](https://etherscan.io/address/0x4D4074628678Bd302921c20573EEa1ed38DdF7FB) Proxy for


CSFeeOracle.sol


CSFeeOracle.sol [0x919ac5...a7B0381E](https://etherscan.io/address/0x919ac5C6c62B6ef7B05cF05070080525a7B0381E)


#### 8


File name



Contract deployed on


mainnet



Comment



HashConsensus.sol [0x71093e...C80688e4](https://etherscan.io/address/0x71093efF8D8599b5fA340D665Ad60fA7C80688e4)


AssetRecovererLib.sol [0xa74528...71Cc01D9](https://etherscan.io/address/0xa74528edc289b1a597Faf83fCfF7eFf871Cc01D9)


NOAddresses.sol [0xF8E5de...57131C72](https://etherscan.io/address/0xF8E5de8bAf8Ad7C93DCB61D13d00eb3D57131C72)


QueueLib.sol [0xD19B40...452f70f9](https://etherscan.io/address/0xD19B40Cb5401f1413D014A56529f03b3452f70f9)


MinFirstAllocationStrategy.sol [0x7e70De...7142d993](https://etherscan.io/address/0x7e70De6D1877B3711b2bEDa7BA00013C7142d993)


StakingRouter.sol [0x89eDa9...D2eF81aA](https://etherscan.io/address/0x89eDa99C0551d4320b56F82DDE8dF2f8D2eF81aA)


NodeOperatorsRegistry.sol [0x177004...c9B42135](https://etherscan.io/address/0x1770044a38402e3CfCa2Fcfa0C84a093c9B42135)


DepositSecurityModule.sol [0xfFA96D...8e3d72fD](https://etherscan.io/address/0xfFA96D84dEF2EA035c7AB153D8B991128e3d72fD)


AccountingOracle.sol [0x0e6589...6Dc29bC7](https://etherscan.io/address/0x0e65898527E77210fB0133D00dd4C0E86Dc29bC7)


OracleReportSanityChecker.sol [0x623239...E9461E75](https://etherscan.io/address/0x6232397ebac4f5772e53285B26c47914E9461E75)


UpdateTargetValidatorLimits.sol [0x161a45...ee0f399B](https://etherscan.io/address/0x161a4552A625844c822954C5AcBac928ee0f399B)


CSMSettleElStealingPenalty.sol [0xF6B6E7...5fDa76f4](https://etherscan.io/address/0xF6B6E7997338C48Ea3a8BCfa4BB64a315fDa76f4)


#### 9


### 1.5 Summary of findings

Severity # of Findings


CRITICAL 0


HIGH 0


MEDIUM 10


LOW 31


#### 10


### 1.6 Conclusion

During the audit, we thoroughly tested critical attack vectors and verified the following:



















It is impossible to initialize or compromise contract implementations. The Versioned


contract is used in upgradeable contracts. It helps control the contract version and


ensures that any upgrades correctly increase the contract version number. Each initialize


function is properly protected by the onlyInit modifier or by the check inside the


Versioned contract, which ensures that the current contract version is equal to 0 (can be


initialized), and each finalizeUpgrade function can be called only if there has been no


previous upgrade to the target contract version.


calldata parameters cannot be exploited to upload invalid keys. It is possible to add


invalid deposit data, but it won't be used to perform a deposit to the Beacon Chain. Also,


each added set of validator data requires a bond to be deposited, so there is an


economical disincentive to provide invalid data. Even if attempted, off-chain services


would detect and reject them. bytes arrays passed as calldata are correctly processed. For


publicKeys and signatures, when a new validator is created, the SigningKeys library is


used to read public keys and signatures from the bytes arrays provided in calldata. In


case any incorrect validator data is added, there is an unvetting functionality. It is


used to mark stored keys and signatures as invalid to prevent their use as deposit data in


the future.


Tiny deposits from random external accounts to a Node Operator's bond are safely handled


as donations, without affecting internal logic. It is possible to deposit ETH, stETH, or


wstETH to the CSModule. This can be done by anyone, but only to an existing Node Operator.


All such deposits are accounted for in the Node Operator's bond. During each deposit, an


internal function _increaseBond is invoked to update the bond shares counters.


The minimum bond for active validators is correctly enforced by the CSAccounting contract.


There are multiple functions, such as _getUnbondedKeysCount and


getRequiredBondForNextKeys, which use bond curves for Node Operators to determine how much


bond is needed for the number of added validator keys. These functions also check if there


is any locked bond due to reported slashings or EL rewards stealing.


If a node operator removes keys before unvetting, the fee and nonce checks in DSM prevent


misuse. There is an unvetSigningKeys function in the DepositSecurityModule contract which


checks that the nonce of the staking module matches the nonce provided to DSM with the


unvet message. If a user decides to call removeKeys right before the


decreaseVettedSigningKeysCount is called by the Staking Router, they would be charged a


fee for each removed key and the staking module nonce would be increased. These checks and


charges make such an attack worthless.


The _updateDepositableValidatorsCount function is secure against underflow. All


calculations in this function are performed after checks that ensure there are no reverts


or underflows inside unchecked blocks. The most important part is accounting for unbonded,


stuck, and non-deposited validator counts. This affects the newCount variable, which is


used to update the depositableValidatorsCount variable for a particular Node Operator.


A node operator in the CSModule can remove multiple keys with minimal charges if they were


slashed, which is intentional behavior. If there is a locked bond after the Node Operator


penalization, and a user tries to remove not-yet-deposited validator keys, then the

#### 11


keyRemovalCharge should be deducted from the Node Operator's bond. However, if the key


removal charge is larger than the current Node Operator bond, the _reduceBond function in


the CSBondCore contract would reduce the bond only by the current amount of shares.


Despite being a highly unlikely scenario, this case was thoroughly checked and there


weren't any additional attack vectors discovered.


There is a known delay in processing reports, which may cause the availableValidatorsCount


to temporarily show a lower value than expected. There is a multi-phased oracle report


processing system in place. In the first phase, exited validators' counts are updated only


in the Staking Router, and during the second phase, oracle reports update stuck and exited


validators' counts directly to the staking modules. Additionally, stuck and exited


validators' data is reported in multiple consecutive transactions, which allows for


separating extra report data into chunks.


The addNodeOperatorStETH and addNodeOperatorWstETH functions correctly process permit


front-running. If anyone decides to front-run a call to either of the mentioned functions


with specified permit data, it will not break the staking module logic or result in


depositing on behalf of another user.


Adding multiple Node Operators with just one validator key doesn't lead to contract DoS.


In such cases, each validator key would be added to the queue as a separate batch, which


theoretically could lead to out-of-gas errors if there are any loops going over the whole


queue. However, each function that accesses the queue uses special arguments which limit


the number of iterations. For example, there is maxItems for the queue clean function and


maxDepositsPerBlock in DepositSecurityModule, which is then used as depositsCount in the


obtainDepositData function.


It is impossible to withdraw bond shares belonging to Node Operators from the CSAccounting


contract using the recoverStETHShares function. If any stETH shares were mistakenly sent


directly to the CSAccounting contract, they can still be recovered. The recoverable amount


is calculated using the contract balance minus the totalBondShares belonging to the Node


Operators' bonds.


Reports with an incorrect refSlot are filtered in the HashConsensus contract. There is a


_checkConsensus function which ensures that the submitted report is at the correct refSlot


of the frame and that a report with the provided refSlot hasn't been submitted for


processing earlier.


Each operation that changes the number of validator keys leads to a staking module nonce


increment. All functions that lead to a change in the number of validator keys were


thoroughly checked to update the module nonce, so that off-chain services and the Deposit


Security Module can check it against the tracked value.



[CSVerifier contract update (presented in the commit CSVerifier.sol):](https://github.com/lidofinance/community-staking-module/blob/d29a0bf4dac8d78550016beb82dbf16431db5ced/src/CSVerifier.sol)


[The voting script presented in PR-435 rotates the CSVerifier contract configured in the](https://github.com/lidofinance/scripts/pull/435/files)


[Community Staking Module (CSM) from the old implementation (0x0c345d...ffA38e8B) to the new](https://etherscan.io/address/0x0c345dFa318f9F4977cdd4f33d80F9D0ffA38e8B)


[one (0xeC6Cc1...F587b05d). The script was reviewed, and it was confirmed that the rotation](https://etherscan.io/address/0xeC6Cc185f671F627fb9b6f06C8772755F587b05d)


is performed correctly by transferring the VERIFIER_ROLE from the old address to the new


one, as seen in steps 17–18 of the script.

#### 12


## 2. FINDINGS REPORT

### 2.1 Critical

Not found


#### 13


### 2.2 High

Not found


#### 14


### 2.3 Medium

1. Inconsistent Bond Curve Update Handling


Status


ACKNOWLEDGED


Description


[The issue is identified within the function CSAccounting.sol#L168-L173 of contract](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSAccounting.sol#L168-L173)


CSAccounting. When updating a bond curve, there is a potential issue where the unbonded


validators amount increases for a specific NO (node operator), but the corresponding


depositable amount is not updated accordingly. This inconsistency can lead to unexpected


behavior in the system, as the depositable amount should be forced to update, but currently,


it is not possible to enforce this.


The issue is classified as Medium severity because it can result in inconsistencies within


the contract's logic, potentially leading to deposits of NO's keys without appropriate bond.


Recommendation


We recommend conducting bond curve update in a 2-step way, when NO's curve Id is updated on


any action of this NO which will guarantee that unbonded keys and depositable keys update


simultaneously.


Client's commentary


_Making a two-step change might be complicated. Also, it is assumed that in most cases, the curve would be changed to_

_lower values than the current one. However, should the curve be changed to higher values, the_ normalizeQueue _method_

_can be called individually for each NO with the change curve since the_ normalizeQueue _method was changed to_

_permissionless after the start of the audits._


2. Potential Mismanagement of Updated Withdrawal Vault Addresses


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the function CSVerifier.sol#L308-L310 of the contract](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSVerifier.sol#L308-L310)


CSVerifier. The current implementation verifies that the withdrawalAddress matches


WITHDRAWAL_ADDRESS. However, if the withdrawal vault address is updated through a contract


upgrade, this check may fail for old deposits, leading to incorrect handling of those


withdrawal processes.


The issue is classified as Medium severity because it can cause inconsistencies in


withdrawal processing, potentially affecting users' funds and the contract's reliability.


Recommendation


We recommend implementing a mechanism to track historical withdrawal vault addresses or


ensuring backward compatibility when updating the withdrawal vault address.


Client's commentary


_It's possible to have multiple instances of_ CSVerifier _attached via the_ VERIFIER_ROLE _role to the_ CSModule _with_

_different_ WITHDRAWAL_ADDRESS _'es configured. A user should just use the correct instance to bring its proof._


3. Unchecked Guardian Quorum Value

#### 15


Status


ACKNOWLEDGED


Description


[The issue is identified within the DepositSecurityModule.sol#L247-L254 function of the](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L247-L254)


DepositSecurityModule contract. The function allows setting a guardian quorum value without


checking if it exceeds the number of active guardians.


The issue is classified as Medium severity because it could lead to operational disruptions


and governance issues if the quorum set is greater than the number of available guardians.


Recommendation


We recommend introducing a validation step within the _setGuardianQuorum function to ensure


that the new quorum value does not exceed the current number of guardians.


Client's commentary


_Changing the quorum can only be done through on-chain voting. All parameters are double-checked, acceptance tests are_

_expected to be written for each vote, and any inflated quorum value can be corrected by subsequent voting. The absence of_

_the check is intentional, and this behavior is documented in the code._


4. Reuse of Guardian Signatures for Pausing Deposits


Status


ACKNOWLEDGED


Description


[The issue is identified within the DepositSecurityModule.sol#L384 function of the](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L384)


DepositSecurityModule contract. This function checks for guardians' signatures to pause


deposits but does not utilize a nonce mechanism. Consequently, a previously used signature


could potentially be replayed to initiate another pause, leading to abuse or unintended


operational disruptions.


The issue is classified as Medium severity because it could allow an attacker to repeatedly


pause the system by reusing an old, valid signature, thereby disrupting normal operations


and potentially causing governance issues.


Recommendation


We recommend implementing a nonce system for signing operations. This will prevent the reuse


of signatures and enhance the security and robustness of the contract.


Client's commentary


_The DSM setup assumes that the unpausing of deposits can only be performed through on-chain DAO voting, the duration of_

_which is significantly shorter than the expiration time of the pause intention._

_Therefore, by the time the pause is lifted, all signed pause intentions will have expired._


5. Bond Curve is Not Reset Inside the submitInitialSlashing Function


Status


ACKNOWLEDGED


Description


[The issue is identified within the CSModule.sol#L1174 function of the CSModule contract,](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1174)


where the initial slashing penalty is applied to the Node Operator bond. While this


penalization occurs, the Bond Curve for that Node Operator is not reset to the default.


The issue is classified as Medium severity because it may lead to incorrect accounting of


the unbonded validator keys count after the Node Operator penalization.

#### 16


Recommendation


We recommend resetting the Node Operator bond curve during the mentioned penalization event


via a call to accounting.resetBondCurve(nodeOperatorId).


Client's commentary


_[The corresponding bond curve reset is done within the submitWithdrawal method CSModule.sol#L1139 It is done](https://github.com/lidofinance/community-staking-module/blob/939482e028139603fbdc13536194ebd22a3e3868/src/CSModule.sol#L1139)_

_intentionally to prevent unnecessary unbonded validators that might occur after slashing reporting but before withdrawal_

_reporting that will reduce totalKeysCount used to calculate required bond_


6. Possible missing _updateDepositableValidatorsCount calls


Status


ACKNOWLEDGED


Description


[The issue is identified within the CSAccounting.sol#L178 and CSAccounting.sol#L188 functions](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSAccounting.sol#L178)


of the CSAccounting contract.


It is expected that the mentioned functions may be called by an external trusted entity like


DAO. The functions change Node Operator bond curve which may lead to unbonded validator keys


count change.


The issue is classified as Medium severity because it may lead to incorrect accounting of


unbonded validator keys count after the Node Operator bond curve update.


Recommendation


We recommend making the calls to setBondCurve and resetBondCurve functions only from


CSModule contract. Such calls should be followed by the _updateDepositableValidatorsCount


calls which will update depositable validators count. In the future, when the DAO would be


permitted to call the mentioned functions, the entry point for such calls would be inside


the CSModule contract with all necessary updates.


Client's commentary


_Similarly to the finding #1 it is proposed to call_ normalizeQueue _after calling_ setBondCurve _and_ resetBondCurve

_externally._


7. Griefing of CSModule.addValidatorKeysETH() with
CSModule.depositETH()


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


CSModule.addValidatorKeysETH() [CSModule.sol#L388-L393 that msg.value is equal to](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L388-L393)


accounting.getRequiredBondForNextKeys(). accounting.getRequiredBondForNextKeys()


[CSAccounting.sol#L527 that relies on the current node operator's bond. The](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSAccounting.sol#L527)


CSModule.depositETH() [CSModule.sol#L471-L481 so anyone can increase the Node Operator's](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L471-L481)


bond. A griefer may front-run a call to accounting.getRequiredBondForNextKeys() and deposit


a few weis for 1 bond share. This would cause the initial call to revert. The griefer can do


this multiple times, forcing the node operator manager to use another function for adding


keys.


Additionally, a potential DoS vector exists if a user deposits 0 wei of ETH. This could


block deposits of new keys initiated from the DSM contract because of the nonce update.


Recommendation

#### 17


We recommend making CSModule.depositETH() permissioned so that only the Node Operator


manager can call it. Additionally, we recommend adding a minimum limit for ETH deposit


amounts and using private pools for deposits through the DSM contract.


Client's commentary


_Check for_ msg.value _[changed to 'less than' via b17b4eb9. Described DoS attack vector is not applicable, since 0 wei](https://github.com/lidofinance/community-staking-module/commit/b17b4eb9af41b902621ad6f7209afe7fb047a0e9)_

_deposits doesn't lead to a nonce change if there's no new depositable keys observed._


8. Griefing of CSModule.compensateELRewardsStealingPenalty()


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


CSModule.compensateELRewardsStealingPenalty() [CSModule.sol#L1096-L1108. At the same time](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1096-L1108)


[CSBondLock.sol#L126-L128 to compensate no more than what was locked. A griefer may frontrun](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondLock.sol#L126-L128)


a CSModule.compensateELRewardsStealingPenalty() call and compensate 1 locked share, causing


the initial call to revert. The griefer can do this multiple times, putting the Node


Operator manager at risk of having to settle their lock with a reset of the bond curve.


Recommendation


We recommend making the CSModule.compensateELRewardsStealingPenalty() function permissioned


so that only the Node Operator manager can call it.


Client's commentary


_[Fixed via 1c9532ab](https://github.com/lidofinance/community-staking-module/commit/1c9532abe413028163f40825822ac61f9aacf3e5)_


9. Incorrect Check For data.length in the AccountingOracle Contract


Status


[Fixed in 1ffbb7e4](https://github.com/lidofinance/core/commit/1ffbb7e49e112fcac678f59bf63ba57a7e522874)


Description


[The issue is identified within the AccountingOracle.sol#L741 function of the contract](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/oracle/AccountingOracle.sol#L741)


NodeOperatorsRegistry.


There is a check whether data.length is smaller than 67 bytes, which is incorrect, because


its length should be 72 bytes minimum (nextHash (32 bytes) + itemIndex (3 bytes) + itemType


(2 bytes) + itemPayload (moduleId (3 bytes) + nodeOpsCount (8 bytes) + nodeOperatorIds (8


bytes * nodeOpsCount) + validatorsCounts (16 bytes * nodeOpsCount))).


The issue is classified as Medium severity because it could lead to processing data in an


incorrect format, despite the fact that it is provided in a permissioned way.


Recommendation


We recommend changing the check to data.length < 72 to disallow incorrect data processing


Client's commentary


_The check has been completely removed in commit beb6ceb23cc3b54a74e74e25f1f9aeda65d04afe03e as it looks_

_redundant. Incorrect data is checked further in the code in _processExtraDataItem_


10. Potential Misallocation of Validators in _getDepositsAllocation
Function

#### 18


Status


ACKNOWLEDGED


Description


[The issue is identified within the StakingRouter.sol#L1406-L1434 function of the contract](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/StakingRouter.sol#L1406-L1434)


StakingRouter. If a deposit is made before the system updates the status of stuck


validators, there is a risk that funds could be allocated to a Node Operator (NO) that has


violated an exit request. This can occur because the calculation uses


availableValidatorsCount, which may not reflect the true status if stuck validators have not


been accounted for yet.


The issue is classified as Medium severity because it could lead to the misallocation of


validators, resulting in staking funds being deposited into a node operator that is not


operating properly or has violated an exit request. The most probable scenario is when NO


loses private keys for validators and cannot exit them. In this case, the protocol may


allocate new deposits for such NO if the deposit is made before the stuck keys update.


Recommendation


We recommend implementing a mechanism to ensure that the status of all validators,


especially stuck validators, is updated before deposits are made. This can be done by adding


a flag to the AccountingOracle contract that prevents new deposits from being made after a


new report is submitted until the stuck validators update is finalized.


Client's Commentary


_It is assumed that operators in the curated modules receive only half of the rewards and do not receive a new stake if they_

_do not exit keys in the time specified in the policy. This feature is intended to incentivize operators to exit keys on time, but is_

_not a security tool to limit the new stake on an operator. To limit the stake on a particular operator, DAO has another tool:_

_target limit._

#### 19


### 2.4 Low

1. Inefficient Conversion Method in Bond Calculation


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSAccounting.sol#L535-L572 view functions of the contract](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSAccounting.sol#L535-L572)


CSAccounting. The function currently uses WSTETH.getWstETHByStETH() to convert stEth amount


to shares. However, it would be more efficient to use _sharesByEth() instead of


WSTETH.getWstETHByStETH() for the conversion process.


The issue is classified as Low severity because it does not impact the security or core


functionality but could lead to inefficiencies.


Recommendation


We recommend replacing the use of WSTETH.getWstETHByStETH() with _sharesByEth() in the


functions from the description to improve efficiency and consistency in bond calculations.


Client's commentary


_[Fixed via aafd9984](https://github.com/lidofinance/community-staking-module/commit/aafd9984793453aea9db6bff13c307d596459359)_


2. Lack of Validation for curveId in Constructor


Status


ACKNOWLEDGED


Description


[The issue is identified within the CSEarlyAdoption.sol#L34 of the CSEarlyAdoption contract.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSEarlyAdoption.sol#L34)


While the curveId parameter is required and checked for being non-zero, there is no


validation to ensure that the provided curveId is valid within the system. This could lead


to the assignment of an invalid or non-existent bond curve, potentially causing issues


during the contract's operation.


The issue is classified as Low severity because it does not immediately affect the


contract's security or functionality but could lead to future issues if an invalid curveId


is used.


Recommendation


We recommend adding a validation step to ensure that the curveId provided during the


contract's deployment corresponds to a valid bond curve in the system.


Client's commentary


_Deploy parameters and deployment itself are manually validated to ensure correctness._


3. Potential Front-Running Vulnerability in Reward Claim Process


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSModule.sol#L548-L554 function of the CSModule contract.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L548-L554)


Specifically, the process might be vulnerable to a front-running attack, where an attacker

#### 20


could front-run the function to claim an unfair amount of funds. This could occur in


scenarios where NO has stolen EL rewards and is punished for it but manages to front-run


reporting of stealing and claims an unfair amount.


The issue is classified as Low severity because while this vulnerability could allow an


attacker to claim more rewards than intended, it requires precise timing and specific


conditions, limiting its overall impact.


Recommendation


We recommend using private pools for EL rewards stealing reporting.


Client's commentary


_There is also a chance to claim rewards right before the block proposal if Node Operator is planning to steal MEV. Private_

_pools will be used by the corresponding role member._


4. Lack of Checks for Service Addresses


Status


ACKNOWLEDGED


Description


The issue is identified within the CSModule contract. Specifically, there is a potential


concern if the rewardAddress or managerAddress address of a Node Operator is one of the


service addresses (CSAccounting for example). This could result in the user bond being


reduced, and some funds becoming stuck in the accounting. Although this situation might seem


acceptable under current conditions, it would be more robust to include appropriate checks


during the initialization phase to prevent such scenarios.


The issue is classified as Low severity because the current implementation could lead to


inefficiencies in fund management, though it does not directly compromise the security or


functionality of the system.


Recommendation


We recommend adding validation checks during the Node Operator initialization phase to


ensure that neither the rewardAddress nor the managerAddress address is one of the service


addresses.


Client's commentary


_Service addresses are not the only addresses that can cause issues if used as a manager or reward address. It is the user's_

_responsibility to set the addresses correctly._

_Misdirected funds can be recovered for the majority of the CSM contracts._


5. Lack of Existence Check for Node Operator ID


Status


ACKNOWLEDGED


Description


[The issue is identified within the CSModule.sol#L1447 function of the contract. The function](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1447)


currently does not check whether the provided nodeOperatorId corresponds to an existing node


operator, potentially leading to the retrieval of incorrect or uninitialized data if an


invalid ID is queried. This oversight could result in unexpected behavior or errors when


[interacting with the contract. The same issue is present for CSBondCurve.sol#L75-L79 and](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCurve.sol#L75-L79)


[CSBondCurve.sol#L84-L88 functions.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCurve.sol#L84-L88)

#### 21


The issue is classified as Low severity because, while it might lead to incorrect data being


returned and potentially misleading the users or administrators of the contract, it does not


directly compromise the contract's security.


Recommendation


We recommend implementing a validation step at the beginning of the getNodeOperatorSummary,


getBondCurve and getBondCurveId functions to ensure that the nodeOperatorId exists in the


system before proceeding with the rest of the function.


Client's commentary


_Since the methods mentioned are view methods, it is proposed that inputs be verified off-chain. All on-chain calls of the_

_methods outlined already contain Node Operator existence validation._


6. Missing Validation of Key Removal Charge


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the function CSModule.sol#L1674-L1677 of the contract. This](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1674-L1677)


function currently allows setting any amount for the key removal charge without enforcing a


limit. Without an upper boundary, excessively high charges could be set, potentially


creating barriers for node operators needing to remove keys or manage their nodes


effectively.


The issue is classified as Low severity because while it could lead to operational


inefficiencies or financial burdens for Node Operators, it does not directly compromise the


contract's security.


Recommendation


We recommend implementing a cap on the key removal charge to ensure it remains within


reasonable limits.


Client's commentary


_[Fixed via 982e236d](https://github.com/lidofinance/community-staking-module/commit/982e236d830d5c28c539385dc6ca42cef3324eb7)_


7. Redundant Function Definition


Status


ACKNOWLEDGED


Description


[The issue is identified within the CSBondCore.sol#L275-L279 function of the CSBondCore](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCore.sol#L275-L279)


contract. This function is redundant as it is overridden in the CSAccounting contract,


suggesting that its definition in the current context might be unnecessary. This redundancy


could lead to confusion and potential maintenance issues, as developers might overlook which


version of the function is being called in different contexts.


The issue is classified as Low severity because it primarily affects the clarity and


maintainability of the code rather than its functionality or security.


Recommendation


We recommend removing the _getClaimableBondShares function from the current contract to


streamline the codebase and avoid confusion.


Client's commentary

#### 22


_This function is kept in the code base to ensure no issues in case of partial code reuse in the other projects that will decide_

_not to use the CSBondCurve abstract contract._


8. Lack of Upper Limit Validation


Status


ACKNOWLEDGED


Description


[The issue is identified within the CSBondCurve.sol#L59 of the CSBondCurve contract. While](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCurve.sol#L59)


there is a check to ensure the maximum curve length is not below a minimum threshold, there


is no upper limit enforced for the maximum curve length. This lack of upper-limit validation


could potentially lead to excessively long bond curves being created.


The issue is classified as Low severity because it primarily affects the potential


efficiency and operability of the contract rather than posing a direct security risk.


Recommendation


We recommend introducing a reasonable upper limit for the maximum curve length during the


initialization of the contract.


Client's commentary


_Deploy parameters and deployment itself are manually validated to ensure correctness._


9. Inflexibility in Contract Pause Duration Extension


Status


ACKNOWLEDGED


Description


[The issue is identified within the PausableUntil.sol#L59-L70 function of the PausableUntil](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/utils/PausableUntil.sol#L59-L70)


contract. Currently, the function does not allow for the prolongation of an existing pause


duration. Once set, the pause duration is fixed until it expires. This lack of flexibility


could lead to poor user experience, especially in scenarios where extending a pause without


resuming the contract would be beneficial.


The issue is classified as Low severity because it pertains to the user experience and


administrative flexibility rather than the core functionality or security of the contract.


Recommendation


We recommend enhancing the _pauseFor function to allow for the extension of the current


pause duration.


Client's commentary


_This functionality was borrowed from the core protocol code. It is preferable to keep it consistent with the existing protocol._


10. reportELRewardsStealingPenalty can be called with amount set to 0


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSModule.sol#L1014 function of the CSModule contract. The](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1014)


mentioned function can be called with amount set to 0. In that case, only

#### 23


EL_REWARDS_STEALING_FINE is applied, and the ELRewardsStealingPenaltyReported event with


stolenAmount == 0 is emitted.


The issue is classified as Low severity because it requires a mistake made by the


REPORT_EL_REWARDS_STEALING_PENALTY_ROLE role owner.


Recommendation


We recommend restricting calls to the reportELRewardsStealingPenalty with the amount


parameter set to 0.


Client's commentary


_[Fixed via 7c3df56c](https://github.com/lidofinance/community-staking-module/commit/7c3df56c995537191d3e6ab30438f8db39ea759c)_


11. ELRewardsStealingPenaltySettled event shouldn't be emitted in
some cases


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSModule.sol#L1089 function of the CSModule contract.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1089)


This function emits ELRewardsStealingPenaltySettled event even if the retention period for


the locked bond has passed.


The issue is classified as Low severity because it may lead to an incorrect event being


emitted when the penalty wasn't actually settled.


Recommendation


We recommend emitting the ELRewardsStealingPenaltySettled event only if lockedBondBefore > 0


is returned from the accounting.settleLockedBondETH(nodeOperatorId) call.


Client's commentary


_[Fixed via 143c4fb8](https://github.com/lidofinance/community-staking-module/commit/143c4fb8ac93ec79753c6bd937302a77036d742e)_


12. Unused AlreadyWithdrawn error


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified at the CSModule.sol#L155 in the CSModule contract. The mentioned](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L155)


[error is unused despite the check in the CSModule.sol#L1131 function where AlreadySubmitted](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1131)


error is used instead.


The issue is classified as Low severity because there is a potentially misused error that


doesn't affect protocol functionality.


Recommendation


We recommend removing the unused error or changing AlreadySubmitted error inside the


submitWithdrawal function.


Client's commentary


_[Fixed via fd2e869a](https://github.com/lidofinance/community-staking-module/commit/fd2e869a8e3147f1bd62d9efee9563266af331d1)_


13. _treeCid is not checked for duplicate value

#### 24


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSFeeDistributor.sol#L129 function of the](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSFeeDistributor.sol#L129)


CSFeeDistributor contract. _treeCid should be checked against the previously stored value as


it should also be changed when the tree root changes.


The issue is classified as Low severity because it is possible to start processing an oracle


report with an unchanged treeCID.


Recommendation


We recommend adding a revert statement for cases when _treeCid == treeCid.


Client's commentary


_[Fixed via dca28fd0](https://github.com/lidofinance/community-staking-module/commit/dca28fd09d06683abcd3df9699de708d3273ff4a)_


14. Unused function _checkProcessingDeadline()


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified at the BaseOracle.sol#L410 in the BaseOracle contract. The](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/base-oracle/BaseOracle.sol#L410)


_checkProcessingDeadline() function, which doesn't accept parameters, is never used.


The issue is classified as Low severity because there is an alternative function


_checkProcessingDeadline(uint256 deadlineTime) which is used inside the _startProcessing


function.


Recommendation


We recommend removing the mentioned unused function.


Client's commentary


_[Fixed via 19ebb5d5](https://github.com/lidofinance/community-staking-module/commit/19ebb5d5f3401d0395c077c3c1c88b7bb8a51e3b)_


15. Unnecessary modifier whenPaused


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSFeeOracle.sol#L139 function of the CSFeeOracle](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSFeeOracle.sol#L139)


contract. There is an unnecessary whenPaused modifier used because there is a _checkPaused


[check inside the _resume function at the PausableUntil.sol#L54.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/utils/PausableUntil.sol#L54)


The issue is classified as Low severity because it doesn't affect the protocol


functionality, but the unnecessary modifier removal can improve its efficiency.


Recommendation


We recommend removing the mentioned unnecessary modifier from the resume function.


Client's commentary


_[Fixed via a0dc831e](https://github.com/lidofinance/community-staking-module/commit/a0dc831ed3edf1d9a3b4ef344fad308ec5df4064)_


16. Possibility of overflow inside an unchecked block in
CSBondLock._lock()

#### 25


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[If CSModule.sol#L1014 is called by mistake with amount parameter close to type(uint256).max](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1014)


and the node operator already has locked bond, an overflow inside an unchecked block in


CSBondLock._lock() may happen. So stored node operator's lock becomes less than it should


be.


Recommendation


We recommend moving


if ($.bondLock[nodeOperatorId].retentionUntil > block.timestamp) {


amount += $.bondLock[nodeOperatorId].amount;


}


outside of the unchecked block.


Client's commentary


_[Fixed via 583338b3](https://github.com/lidofinance/community-staking-module/commit/583338b3ec07eef372347d8443789cc95d7898da)_


17. Using of a constant value instead of a constant name in
CSModule.initialize()


Status


[Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


_pauseFor(type(uint256).max); [CSModule.sol#L206-L207 in CSModule.initialize() for an](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L206-L207)


infinite pause. However, PausableUntil.PAUSE_INFINITELY is a special constant for this


purpose.


Recommendation


We recommend changing


_pauseFor(type(uint256).max);


to


_pauseFor(PAUSE_INFINITELY);


in CSModule.initialize().


Client's commentary


_[Fixed via 5d822028](https://github.com/lidofinance/community-staking-module/commit/5d8220280b281f47dd86b7a2aae0e299cc5c6745)_


18. Missing Validation for Withdrawal Queue Limits


Status


ACKNOWLEDGED


Description


[The issue is identified within the function CSBondCore.sol#L187-L190 of the contract](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCore.sol#L187-L190)


CSBondCore. The current implementation does not validate the minimum and maximum limits


imposed by the withdrawal queue when processing withdrawal requests. This omission can lead

#### 26


to unexpected behavior, as withdrawal requests that fall outside these limits will be


rejected.


The issue is classified as Low severity because it can disrupt the withdrawal process,


leading to unexpected reverts for users.


Recommendation


We recommend implementing checks to ensure that the requested withdrawal amounts adhere to


the withdrawal queue's minimum and maximum limits.


Client's commentary


_[Client: The described checks are already present in the corresponding WQ method: WithdrawalQueue.sol#L395-L402. Given](https://github.com/lidofinance/core/blob/dfee3bdbb447be997d7f38af72e4b09b661418f8/contracts/0.8.9/WithdrawalQueue.sol#L395-L402)_

_that, the revert is inevitable. Hence, it is not clear what unexpected behavior can occur._

_MixBytes: Reverting inside the_ CSModule _contract is more straightforward for users, rather than passing incorrect_

_withdrawal amounts to the_ WithdrawalQueue _contract and reverting there._

_Client: Revert in the external contract seems more appropriate than keeping the limits in two contracts in sync._


19. Missing Nonce Increment in addNodeOperator Function


Status


ACKNOWLEDGED


Description


[The issue is identified within the function NodeOperatorsRegistry.sol#L317-L337 of the](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.4.24/nos/NodeOperatorsRegistry.sol#L317-L337)


contract NodeOperatorRegistry. The current implementation does not increment the nonce


within the addNodeOperator function, which is inconsistent with the behavior in related


functions such as activateNodeOperator and deactivateNodeOperator. Although this omission


does not impact the obtainDepositData function directly, it may lead to future issues with


state tracking.


Recommendation


We recommend adding a nonce increment within the addNodeOperator function to ensure


consistency across the contract and to prevent potential issues related to state tracking.


Client's Commentary


_not issue_

_According to the description of the_ getNonce() _method, its value should change only as a result of actions that modify the_

_state of keys in the module. Adding an operator does not fall under such actions._

_[See: NodeOperatorsRegistry.sol#L1386](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.4.24/nos/NodeOperatorsRegistry.sol#L1386)_


20. Potential Issue with Signature Verification in pauseDeposits
Function


Status


ACKNOWLEDGED


Description


[The issue is identified within the DepositSecurityModule.sol#L384 function of the contract](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L384)


DepositSecurityModule. The current implementation of the function relies on the


ECDSA.recover method to verify the signature provided by the guardian. However, there is a


very low probability that the recover function can return a random address if the signature


is invalid, potentially allowing the check to pass unexpectedly. This could result in


unauthorized parties influencing the decision to pause deposits, which could pose a security


risk.

#### 27


Recommendation


We recommend adding an index to the message that is signed by the guardian. This will ensure


that each guardian's approval is uniquely identifiable and prevent the possibility of an


invalid signature inadvertently passing the check.


Client's Commentary


_The_ ECDSA.recover _method eliminates the risk of signature reuse by recalculating it from the upper range of the elliptic_

_curve. Additionally, it ensures that invalid_ s _,_ r _, or_ v _values can't result in a zero address being returned, as can happen with_

_EVM's_ ecrecover _, thus guaranteeing signature validity._

_The method also receives the hash of the message, which includes a prefix and block number, but restricted range of valid_

_block numbers limiting the potential for message manipulation and craft alternative signatures that recover to the some_

_valid address. Since the recovered address must be present in the contract's internal storage, the chance of randomly_

_guessing a valid address is reduced to the extremely low probability of guessing a guardian's private key — an acceptable risk_

_in practice within the crypto industry._

_Therefore, adding the guardian index to the hashed message seems redundant._


21. Missing Validation of depositCalldata in depositBufferedEther
Function


Status


ACKNOWLEDGED


Description


[The issue is identified within the DepositSecurityModule.sol#L500 function of the contract](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L500)


DepositSecurityModule. The depositCalldata parameter is not included in the guardian


signatures' validation process. Although depositCalldata is not currently used within


staking modules, this omission could lead to potential security risks or inconsistencies in


future implementations where depositCalldata might be utilized. An unchecked depositCalldata


could allow unintended or malicious data to be processed, compromising the integrity of the


deposit process.


Recommendation


We recommend either verifying that depositCalldata is empty within the current


implementation or incorporating it into the message hash that is signed by the guardians.


This will ensure that any future use of depositCalldata is secure and validated by the


guardian signatures.


Client's Commentary


_In the current design, the depositCalldata argument is the data might be necessary to prepare the deposit data by the staking_

_module. Depending on the staking module implementation, it might be empty (NodeOperatorsRegistry) or contain complete_

_deposit data (hypothetical staking module implementation that uses offchain storage for the deposit data). But for any_

_staking module, the following is ALWAYS true: passed depositCalldata MUST NOT affect the deposit data set of the staking_

_module. This requirement is explicitly defined in the comments of IStakingModule.obtainDepositData() method. In other_

_words, call of StakingModule.obtainDepositData() with different valid depositCalldata for the same StakingModule.nonce_

_leads to the same unambiguous set of deposited validators. For example, the offchain staking module might store a hash of_

_the expected depositCalldata onchain to validate it and reject any call with unexpected depositCalldata._


22. Potential Rounding Errors in _getDepositsAllocation Function


Status


ACKNOWLEDGED

#### 28


Description


[The issue is identified within the StakingRouter.sol#L1424 function of the contract](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/StakingRouter.sol#L1424)


StakingRouter. The current implementation could lead to rounding errors when calculating the


allocation of deposits among staking modules. Specifically, the sum of capacities minus the


sum of allocations may be less than the total deposits to allocate (_depositsToAllocate),


which could result in some staking modules not receiving their full allocation of


validators. This could cause inefficiencies or under-utilization of available validators.


Recommendation


We recommend accumulating any remaining "dust" (i.e., small amounts resulting from rounding


errors) and assigning it to one of the staking modules. This will ensure that the total


number of validators allocated matches the expected amount, maximizing the use of available


validators.


Client's Commentary


_The stake distribution logic enforces that a module's share doesn't exceed its stakeShareLimit. Since stake allocation is_

_always an integer, determining the number of active validator keys, accounting for fractional "dust" at the end of the cycle will_

_also yield an integer. This leftover stake may need to be allocated to a module, potentially exceeding its stakeShareLimit, or_

_additional logic would be required to find a module with sufficient key reserve and stake capacity. Adding such logic_

_increases complexity and gas costs, making deposit operations more expensive._


23. Lack of Index Validation in at Function


Status


ACKNOWLEDGED


Description


[The issue is identified within the QueueLib.sol#L229-L234 function of the QueueLib library.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/QueueLib.sol#L229-L234)


The function currently does not validate whether the provided index falls within the


allowable range between head and tail. This could result in the function returning incorrect


data or even accessing uninitialized memory, leading to unpredictable behavior.


Recommendation


We recommend adding a check to ensure that the index falls within the range between


self.head and self.tail. This will prevent out-of-bounds access and ensure that the function


only returns valid data.


Client's Commentary


_The ability to get old items is crucial for the historical purposes. Items with indexes higher that head should be 0, and it is_

_assumed that requested indexes are validated off-chain or on the integration side._


24. Missing Checks for _pauseIntentValidityPeriodBlocks and
_maxOperatorsPerUnvetting Values


Status


ACKNOWLEDGED


Description


[The issue is identified within the DepositSecurityModule.sol#L108. There are two parameters,](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L108)


_pauseIntentValidityPeriodBlocks and _maxOperatorsPerUnvetting passed. These parameters are


not checked for the maximum values.


The issue is classified as Low severity because it may lead to incorrect contract


configuration.

#### 29


Recommendation


We recommend adding checks to the functions _setPauseIntentValidityPeriodBlocks and


_setMaxOperatorsPerUnvetting to ensure that the mentioned parameter values don't exceed


acceptable boundaries.


Client's commentary


_No issue: All variables passed to the constructor will be double-checked before and after deployment manually and via_

_acceptance tests. In case of wrong parameters passed, there is always an option to redeploy a contract with correct values._


25. Unnecessary Inheritance


Status


ACKNOWLEDGED


Description


[The issue is identified within the CSFeeOracle.sol#L17. CSFeeOracle contract inherits both](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSFeeOracle.sol#L17)


from AssetRecoverer contract and IAssetRecovererLib interface, but AssetRecoverer contract


already implements IAssetRecovererLib and there is no need for CSFeeOracle to follow the


same interface.


Recommendation


We recommend removing unnecessary inheritance from the IAssetRecovererLib interface.


Client's commentary


IAssetRecovererLib _encapsulate events and errors definitions._ CSFeeOracle _inherits_ IAssetRecovererLib _to make_

_sure the ABI for the contract contains all the errors and events from the interface. Other contracts with recovery functionality_

_use inheritance on their interfaces level._


26. Incorrect Comment


Status


[Fixed in cdc6e335](https://github.com/lidofinance/community-staking-module/commit/cdc6e335ae907a5ba1160091824ce2ebe2e0842f)


Description


[The issue is identified within the BaseOracle.sol#L268 of the contract BaseOracle. There are](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/base-oracle/BaseOracle.sol#L268)


duplicate list numbers in the comment and info about the check for report processing


deadline, but it is not implemented.


The issue is classified as Low severity because this missing check doesn't affect contract


functionality.


Recommendation


We recommend fixing the mentioned comment and removing info about the deadline check.


Client's commentary


_[Fixed via PR-331](https://github.com/lidofinance/community-staking-module/pull/331)_


27. Possible Multiple Signature Usage in
DepositSecurityModule.depositBufferedEther()


Status


ACKNOWLEDGED


Description

#### 30


In certain cases, it is possible to use the same signature to invoke


[DepositSecurityModule.sol#L494-L523 without a revert more than once. This can happen if the](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L494-L523)


following conditions are met:


1. The amount of buffered ETH in Lido was 0 during the first invocation.


2. The depositRoot did not change during the minDepositBlockDistance blocks.


DepositSecurityModule.depositBufferedEther() is permissionless (in case of the correct set


of signatures), so it may be a problem.


Recommendation


We recommend reverting the DepositSecurityModule.depositBufferedEther() call if there is no


buffered ETH at the moment of invocation.


Client's commentary


_It is assumed that a quorum of signatures confirms that the state of the deposit contract and module is checked and it is_

_safe to perform a deposit to the module keys. Expectedly, if the module key state or the deposit_root have not changed, the_

_signature remains valid. In case of an empty buffer, deposits do not pass and the signature is not invalidated._

_Since the first version of DSM, there has indeed been a scenario to call the deposit method for an empty buffer. We have left_

_it unchanged to maintain backward compatibility with off-chain tooling._


28. Lack of genesisTime Check in HashConsensus and BaseOracle
Constructors


Status


ACKNOWLEDGED


Description


[The constructors of HashConsensus (HashConsensus.sol#L240-L265, HashConsensus.sol#L269-L299)](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/oracle/HashConsensus.sol#L240-L265)


[and BaseOracle (BaseOracle.sol#L103-L107, BaseOracle.sol#L129-L133) lack a validation check](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/oracle/BaseOracle.sol#L103-L107)


to ensure that genesisTime is less than or equal to block.timestamp. This omission could


allow incorrect values for the genesisTime parameter to be passed during the deployment.


Recommendation


We recommend adding checks in the HashConsensus and BaseOracle constructors to ensure that


genesisTime is less than or equal to block.timestamp.


Client's commentary


genesisTime _is a critical parameter checked both by off-chain oracles and post-deployment/acceptance tests. Therefore_

_we do not see the need for an additional check of this parameter in the constructors._


29. Missing Proof Length Check in getFeesToDistribute Function


Status


[Fixed in cdc6e335](https://github.com/lidofinance/community-staking-module/commit/cdc6e335ae907a5ba1160091824ce2ebe2e0842f)


Description


[The issue is identified within the CSFeeDistributor.sol#L175-L179 function of the contract](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSFeeDistributor.sol#L175-L179)


CSFeeDistributor. The function currently does not validate the length of the Merkle proof


provided in the proof parameter. As a result, there is a possibility that an empty or


malformed proof could be passed, potentially allowing a user to craft a situation where they


extract stETH shares without proper verification. This could lead to an unauthorized


distribution of funds.


The issue is classified as Low severity because it requires to find shares amount that will


generate a valid Merkle root. However, ensuring that the proof length is checked adds an

#### 31


extra layer of security to prevent potential exploits.


Recommendation


We recommend adding a check to validate the length of the Merkle proof before verifying it.


Client's commentary


_[Fixed in PR-332](https://github.com/lidofinance/community-staking-module/pull/332)_


30. Chain Id Value is Used in the DepositSecurityModule Constructor


Status


ACKNOWLEDGED


Description


The issue is identified within the constructor of the contract DepositSecurityModule. The


immutable variables ATTEST_MESSAGE_PREFIX, PAUSE_MESSAGE_PREFIX, and UNVET_MESSAGE_PREFIX


values are calculated using block.chainid. There is a possibility of the chain id value


changing due to potential modifications in the Ethereum chain. This may lead to replay


attacks using signatures with the mentioned message prefixes.


The issue is classified as Low severity because it is unlikely that the chain id would


change, and it is still better to follow EIP-712 domainSeparator calculation.


Recommendation


We recommend calculating the ATTEST_MESSAGE_PREFIX, PAUSE_MESSAGE_PREFIX, and


UNVET_MESSAGE_PREFIX message prefixes at the time when the message hash is calculated. This


will ensure the use of the actual chain id.


Client's commentary


_This is indeed an extremely unlikely event, but in case it happens, it is assumed that the dev team will have enough time to_

_prepare a deployment of the new DSM contract and switch to it, or initiate a deposit pause to mitigate a possible attack_


31. Missing Nonce Increment in _updateRefundValidatorsKeysCount
Function


Status


[Fixed in 1ffbb7e4](https://github.com/lidofinance/core/commit/1ffbb7e49e112fcac678f59bf63ba57a7e522874)


Description


[The issue is identified within the NodeOperatorsRegistry.sol#L744-L766 function of the](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.4.24/nos/NodeOperatorsRegistry.sol#L744-L766)


contract NodeOperatorsRegistry. The current implementation lacks a call to the


_increaseValidatorsKeysNonce() function when the REFUNDED_VALIDATORS_COUNT_OFFSET variable


is modified. This is particularly important because the REFUNDED_VALIDATORS_COUNT_OFFSET


variable can decrease, and failing to update the nonce could lead to discrepancies in the


contract's state, affecting other functionalities that depend on accurate nonce tracking of


depositable validators' updates.


The issue is classified as Low severity because it could result in inconsistencies in the


contract's state, potentially affecting the integrity of validator key management and


related operations.


Recommendation


We recommend adding a call to the _increaseValidatorsKeysNonce() function after updating the


REFUNDED_VALIDATORS_COUNT_OFFSET variable to ensure that all state changes are properly


tracked and the nonce remains consistent.

#### 32


## 3. ABOUT MIXBYTES

MixBytes is a team of blockchain developers, auditors and analysts keen on decentralized


systems. We build opensource solutions, smart contracts and blockchain protocols, perform


security audits, work on benchmarking and software testing solutions, do research and tech


consultancy.

#### 33


### 1.4 Security Assessment Methodology

Project Flow


Stage Scope of Work



Interim


audit



Project Architecture Review:


- Review project documentation


- Conduct a general code review







Perform reverse engineering to analyze the project's architecture


based solely on the source code




- Develop an independent perspective on the project's architecture


- Identify any logical flaws in the design


OBJECTIVE: UNDERSTAND THE OVERALL STRUCTURE OF THE PROJECT AND IDENTIFY

POTENTIAL SECURITY RISKS.


Code Review with a Hacker Mindset:













Each team member independently conducts a manual code review,


focusing on identifying unique vulnerabilities.


Perform collaborative audits (pair auditing) of the most complex


code sections, supervised by the Team Lead.


Develop Proof-of-Concepts (PoCs) and conduct fuzzing tests using


tools like Foundry, Hardhat, and BOA to uncover intricate logical


flaws.


Review test cases and in-code comments to identify potential


weaknesses.



OBJECTIVE: IDENTIFY AND ELIMINATE THE MAJORITY OF VULNERABILITIES, INCLUDING

THOSE UNIQUE TO THE INDUSTRY.


Code Review with a Nerd Mindset:









Conduct a manual code review using an internally maintained


checklist, regularly updated with insights from past hacks,


research, and client audits.


Utilize static analysis tools (e.g., Slither, Mythril) and


vulnerability databases (e.g., Solodit) to uncover potential


undetected attack vectors.



OBJECTIVE: ENSURE COMPREHENSIVE COVERAGE OF ALL KNOWN ATTACK VECTORS DURING

THE REVIEW PROCESS.


#### 34


Stage Scope of Work


Consolidation of Auditors' Reports:


        - Cross-check findings among auditors


        - Discuss identified issues


        - Issue an interim audit report for client review


OBJECTIVE: COMBINE INTERIM REPORTS FROM ALL AUDITORS INTO A SINGLE

COMPREHENSIVE DOCUMENT.


Re-audit Bug Fixing & Re-Audit:


        - The client addresses the identified issues and provides feedback







Auditors verify the fixes and update their statuses with supporting


evidence



Final


audit




- A re-audit report is generated and shared with the client


OBJECTIVE: VALIDATE THE FIXES AND REASSESS THE CODE TO ENSURE ALL

VULNERABILITIES ARE RESOLVED AND NO NEW VULNERABILITIES ARE ADDED.


Final Code Verification & Public Audit Report:







Verify the final code version against recommendations and their


statuses




- Check deployed contracts for correct initialization parameters


- Confirm that the deployed code matches the audited version







Issue a public audit report, published on our official GitHub


repository




- Announce the successful audit on our official X account


OBJECTIVE: PERFORM A FINAL REVIEW AND ISSUE A PUBLIC REPORT DOCUMENTING THE

AUDIT.


#### 35


### 1.5 Risk Classification

Severity Level Matrix


Severity Impact: High Impact: Medium Impact: Low


Likehood: High Critical High Medium


Likehood: Medium High Medium Low


Likehood: Low Medium Low Low


Impact











High - Theft from 0.5% OR partial/full blocking of funds (>0.5%) on the contract without


the possibility of withdrawal OR loss of user funds (>1%) who interacted with the


protocol.


Medium - Contract lock that can only be fixed through a contract upgrade OR one-time theft


of rewards or an amount up to 0.5% of the protocol's TVL OR funds lock with the


possibility of withdrawal by an admin.


Low - One-time contract lock that can be fixed by the administrator without a contract


upgrade.



Likelihood









High - The event has a 50-60% probability of occurring within a year and can be triggered


by any actor (e.g., due to a likely market condition that the actor cannot influence).


Medium - An unlikely event (10-20% probability of occurring) that can be triggered by a


trusted actor.




- Low - A highly unlikely event that can only be triggered by the owner.


Action Required


- Critical - Must be fixed as soon as possible.


- High - Strongly advised to be fixed to minimize potential risks.


- Medium - Recommended to be fixed to enhance security and stability.


- Low - Recommended to be fixed to improve overall robustness and effectiveness.


Finding Status











Fixed - The recommended fixes have been implemented in the project code and no longer


impact its security.


Partially Fixed - The recommended fixes have been partially implemented, reducing the


impact of the finding, but it has not been fully resolved.


Acknowledged - The recommended fixes have not yet been implemented, and the finding


remains unresolved or does not require code changes.


#### 36


### 1.6 Summary of Findings

Findings Count


Severity Count


Critical 0


High 0


Medium 10


Low 31


Findings Statuses


ID Finding Severity Status


M-1 Inconsistent Bond Curve Update Handling Medium Acknowledged



M-2 Potential Mismanagement of Updated Withdrawal


Vault Addresses



Medium Fixed



M-3 Unchecked Guardian Quorum Value Medium Acknowledged



M-4 Reuse of Guardian Signatures for Pausing


Deposits


M-5 Bond Curve is Not Reset Inside the


submitInitialSlashing Function


M-6 Possible missing


_updateDepositableValidatorsCount calls


M-7 Griefing of CSModule.addValidatorKeysETH()


with CSModule.depositETH()


M-8 Griefing of


CSModule.compensateELRewardsStealingPenalty()


M-9 Incorrect Check For data.length in the


AccountingOracle Contract


M-10 Potential Misallocation of Validators in


_getDepositsAllocation Function



Medium Acknowledged


Medium Acknowledged


Medium Acknowledged


Medium Fixed


Medium Fixed


Medium Fixed


Medium Acknowledged


#### 37


L-1 Inefficient Conversion Method in Bond


Calculation



Low Fixed



L-2 Lack of Validation for curveId in Constructor Low Acknowledged



L-3 Potential Front-Running Vulnerability in


Reward Claim Process



Low Fixed



L-4 Lack of Checks for Service Addresses Low Acknowledged


L-5 Lack of Existence Check for Node Operator ID Low Acknowledged


L-6 Missing Validation of Key Removal Charge Low Fixed


L-7 Redundant Function Definition Low Acknowledged


L-8 Lack of Upper Limit Validation Low Acknowledged



L-9 Inflexibility in Contract Pause Duration


Extension


L-10 reportELRewardsStealingPenalty can be called


with amount set to 0


L-11 ELRewardsStealingPenaltySettled event


shouldn't be emitted in some cases



Low Acknowledged


Low Fixed


Low Fixed



L-12 Unused AlreadyWithdrawn error Low Fixed


L-13 _treeCid is not checked for duplicate value Low Fixed


L-14 Unused function _checkProcessingDeadline() Low Fixed


L-15 Unnecessary modifier whenPaused Low Fixed



L-16 Possibility of overflow inside an unchecked


block in CSBondLock._lock()


L-17 Using of a constant value instead of a


constant name in CSModule.initialize()



Low Fixed


Low Fixed



L-18 Missing Validation for Withdrawal Queue Limits Low Acknowledged



L-19 Missing Nonce Increment in addNodeOperator


Function


L-20 Potential Issue with Signature Verification in


pauseDeposits Function



Low Acknowledged


Low Acknowledged


#### 38


L-21 Missing Validation of depositCalldata in


depositBufferedEther Function


L-22 Potential Rounding Errors in


_getDepositsAllocation Function



Low Acknowledged


Low Acknowledged



L-23 Lack of Index Validation in at Function Low Acknowledged



L-24 Missing Checks for


_pauseIntentValidityPeriodBlocks and


_maxOperatorsPerUnvetting Values



Low Acknowledged



L-25 Unnecessary Inheritance Low Acknowledged


L-26 Incorrect Comment Low Fixed



L-27 Possible Multiple Signature Usage in


DepositSecurityModule.depositBufferedEther()


L-28 Lack of genesisTime Check in HashConsensus and


BaseOracle Constructors


L-29 Missing Proof Length Check in


getFeesToDistribute Function


L-30 Chain Id Value is Used in the


DepositSecurityModule Constructor


L-31 Missing Nonce Increment in


_updateRefundValidatorsKeysCount Function



Low Acknowledged


Low Acknowledged


Low Fixed


Low Acknowledged


Low Fixed


#### 39


## 2. Findings Report

### 2.1 Critical

Not Found

### 2.2 High


Not Found

### 2.3 Medium


M-1 Inconsistent Bond Curve Update Handling


Severity Medium Status Acknowledged


Description


[The issue is identified within the function CSAccounting.sol#L168-L173 of contract](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSAccounting.sol#L168-L173)


CSAccounting. When updating a bond curve, there is a potential issue where the unbonded


validators amount increases for a specific NO (node operator), but the corresponding


depositable amount is not updated accordingly. This inconsistency can lead to unexpected


behavior in the system, as the depositable amount should be forced to update, but currently,


it is not possible to enforce this.


The issue is classified as Medium severity because it can result in inconsistencies within


the contract's logic, potentially leading to deposits of NO's keys without appropriate bond.


Recommendation


We recommend conducting bond curve update in a 2-step way, when NO's curve Id is updated on


any action of this NO which will guarantee that unbonded keys and depositable keys update


simultaneously.


Client's commentary


_Making a two-step change might be complicated. Also, it is assumed that in most cases, the curve would be changed to_

_lower values than the current one. However, should the curve be changed to higher values, the_ normalizeQueue _method_

_can be called individually for each NO with the change curve since the_ normalizeQueue _method was changed to_

_permissionless after the start of the audits._

#### 40


M-2 Potential Mismanagement of Updated Withdrawal Vault Addresses


Severity Medium Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the function CSVerifier.sol#L308-L310 of the contract](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSVerifier.sol#L308-L310)


CSVerifier. The current implementation verifies that the withdrawalAddress matches


WITHDRAWAL_ADDRESS. However, if the withdrawal vault address is updated through a contract


upgrade, this check may fail for old deposits, leading to incorrect handling of those


withdrawal processes.


The issue is classified as Medium severity because it can cause inconsistencies in


withdrawal processing, potentially affecting users' funds and the contract's reliability.


Recommendation


We recommend implementing a mechanism to track historical withdrawal vault addresses or


ensuring backward compatibility when updating the withdrawal vault address.


Client's commentary


_It's possible to have multiple instances of_ CSVerifier _attached via the_ VERIFIER_ROLE _role to the_ CSModule _with_

_different_ WITHDRAWAL_ADDRESS _'es configured. A user should just use the correct instance to bring its proof._

#### 41


M-3 Unchecked Guardian Quorum Value


Severity Medium Status Acknowledged


Description


[The issue is identified within the DepositSecurityModule.sol#L247-L254 function of the](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L247-L254)


DepositSecurityModule contract. The function allows setting a guardian quorum value without


checking if it exceeds the number of active guardians.


The issue is classified as Medium severity because it could lead to operational disruptions


and governance issues if the quorum set is greater than the number of available guardians.


Recommendation


We recommend introducing a validation step within the _setGuardianQuorum function to ensure


that the new quorum value does not exceed the current number of guardians.


Client's commentary


_Changing the quorum can only be done through on-chain voting. All parameters are double-checked, acceptance tests are_

_expected to be written for each vote, and any inflated quorum value can be corrected by subsequent voting. The absence of_

_the check is intentional, and this behavior is documented in the code._

#### 42


M-4 Reuse of Guardian Signatures for Pausing Deposits


Severity Medium Status Acknowledged


Description


[The issue is identified within the DepositSecurityModule.sol#L384 function of the](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L384)


DepositSecurityModule contract. This function checks for guardians' signatures to pause


deposits but does not utilize a nonce mechanism. Consequently, a previously used signature


could potentially be replayed to initiate another pause, leading to abuse or unintended


operational disruptions.


The issue is classified as Medium severity because it could allow an attacker to repeatedly


pause the system by reusing an old, valid signature, thereby disrupting normal operations


and potentially causing governance issues.


Recommendation


We recommend implementing a nonce system for signing operations. This will prevent the reuse


of signatures and enhance the security and robustness of the contract.


Client's commentary


_The DSM setup assumes that the unpausing of deposits can only be performed through on-chain DAO voting, the duration of_

_which is significantly shorter than the expiration time of the pause intention._

_Therefore, by the time the pause is lifted, all signed pause intentions will have expired._

#### 43


M-5 Bond Curve is Not Reset Inside the submitInitialSlashing Function


Severity Medium Status Acknowledged


Description


[The issue is identified within the CSModule.sol#L1174 function of the CSModule contract,](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1174)


where the initial slashing penalty is applied to the Node Operator bond. While this


penalization occurs, the Bond Curve for that Node Operator is not reset to the default.


The issue is classified as Medium severity because it may lead to incorrect accounting of


the unbonded validator keys count after the Node Operator penalization.


Recommendation


We recommend resetting the Node Operator bond curve during the mentioned penalization event


via a call to accounting.resetBondCurve(nodeOperatorId).


Client's commentary


_[The corresponding bond curve reset is done within the submitWithdrawal method CSModule.sol#L1139 It is done](https://github.com/lidofinance/community-staking-module/blob/939482e028139603fbdc13536194ebd22a3e3868/src/CSModule.sol#L1139)_

_intentionally to prevent unnecessary unbonded validators that might occur after slashing reporting but before withdrawal_

_reporting that will reduce totalKeysCount used to calculate required bond_

#### 44


M-6 Possible missing _updateDepositableValidatorsCount calls


Severity Medium Status Acknowledged


Description


[The issue is identified within the CSAccounting.sol#L178 and CSAccounting.sol#L188 functions](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSAccounting.sol#L178)


of the CSAccounting contract.


It is expected that the mentioned functions may be called by an external trusted entity like


DAO. The functions change Node Operator bond curve which may lead to unbonded validator keys


count change.


The issue is classified as Medium severity because it may lead to incorrect accounting of


unbonded validator keys count after the Node Operator bond curve update.


Recommendation


We recommend making the calls to setBondCurve and resetBondCurve functions only from


CSModule contract. Such calls should be followed by the _updateDepositableValidatorsCount


calls which will update depositable validators count. In the future, when the DAO would be


permitted to call the mentioned functions, the entry point for such calls would be inside


the CSModule contract with all necessary updates.


Client's commentary


_Similarly to the finding #1 it is proposed to call_ normalizeQueue _after calling_ setBondCurve _and_ resetBondCurve

_externally._

#### 45


M-7 Griefing of CSModule.addValidatorKeysETH() with


CSModule.depositETH()


Severity Medium Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


CSModule.addValidatorKeysETH() [CSModule.sol#L388-L393 that msg.value is equal to](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L388-L393)


accounting.getRequiredBondForNextKeys(). accounting.getRequiredBondForNextKeys()


[CSAccounting.sol#L527 that relies on the current node operator's bond. The](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSAccounting.sol#L527)


CSModule.depositETH() [CSModule.sol#L471-L481 so anyone can increase the Node Operator's](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L471-L481)


bond. A griefer may front-run a call to accounting.getRequiredBondForNextKeys() and deposit


a few weis for 1 bond share. This would cause the initial call to revert. The griefer can do


this multiple times, forcing the node operator manager to use another function for adding


keys.


Additionally, a potential DoS vector exists if a user deposits 0 wei of ETH. This could


block deposits of new keys initiated from the DSM contract because of the nonce update.


Recommendation


We recommend making CSModule.depositETH() permissioned so that only the Node Operator


manager can call it. Additionally, we recommend adding a minimum limit for ETH deposit


amounts and using private pools for deposits through the DSM contract.


Client's commentary


_Check for_ msg.value _[changed to 'less than' via b17b4eb9. Described DoS attack vector is not applicable, since 0 wei](https://github.com/lidofinance/community-staking-module/commit/b17b4eb9af41b902621ad6f7209afe7fb047a0e9)_

_deposits doesn't lead to a nonce change if there's no new depositable keys observed._

#### 46


M-8 Griefing of CSModule.compensateELRewardsStealingPenalty()


Severity Medium Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


CSModule.compensateELRewardsStealingPenalty() [CSModule.sol#L1096-L1108. At the same time](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1096-L1108)


[CSBondLock.sol#L126-L128 to compensate no more than what was locked. A griefer may frontrun](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondLock.sol#L126-L128)


a CSModule.compensateELRewardsStealingPenalty() call and compensate 1 locked share, causing


the initial call to revert. The griefer can do this multiple times, putting the Node


Operator manager at risk of having to settle their lock with a reset of the bond curve.


Recommendation


We recommend making the CSModule.compensateELRewardsStealingPenalty() function permissioned


so that only the Node Operator manager can call it.


Client's commentary


_[Fixed via 1c9532ab](https://github.com/lidofinance/community-staking-module/commit/1c9532abe413028163f40825822ac61f9aacf3e5)_

#### 47


M-9 Incorrect Check For data.length in the AccountingOracle Contract


Severity Medium Status [Fixed in 1ffbb7e4](https://github.com/lidofinance/core/commit/1ffbb7e49e112fcac678f59bf63ba57a7e522874)


Description


[The issue is identified within the AccountingOracle.sol#L741 function of the contract](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/oracle/AccountingOracle.sol#L741)


NodeOperatorsRegistry.


There is a check whether data.length is smaller than 67 bytes, which is incorrect, because


its length should be 72 bytes minimum (nextHash (32 bytes) + itemIndex (3 bytes) + itemType


(2 bytes) + itemPayload (moduleId (3 bytes) + nodeOpsCount (8 bytes) + nodeOperatorIds (8


bytes * nodeOpsCount) + validatorsCounts (16 bytes * nodeOpsCount))).


The issue is classified as Medium severity because it could lead to processing data in an


incorrect format, despite the fact that it is provided in a permissioned way.


Recommendation


We recommend changing the check to data.length < 72 to disallow incorrect data processing


Client's commentary


_The check has been completely removed in commit beb6ceb23cc3b54a74e74e25f1f9aeda65d04afe03e as it looks_

_redundant. Incorrect data is checked further in the code in _processExtraDataItem_

#### 48


M-10 Potential Misallocation of Validators in _getDepositsAllocation


Function


Severity Medium Status Acknowledged


Description


[The issue is identified within the StakingRouter.sol#L1406-L1434 function of the contract](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/StakingRouter.sol#L1406-L1434)


StakingRouter. If a deposit is made before the system updates the status of stuck


validators, there is a risk that funds could be allocated to a Node Operator (NO) that has


violated an exit request. This can occur because the calculation uses


availableValidatorsCount, which may not reflect the true status if stuck validators have not


been accounted for yet.


The issue is classified as Medium severity because it could lead to the misallocation of


validators, resulting in staking funds being deposited into a node operator that is not


operating properly or has violated an exit request. The most probable scenario is when NO


loses private keys for validators and cannot exit them. In this case, the protocol may


allocate new deposits for such NO if the deposit is made before the stuck keys update.


Recommendation


We recommend implementing a mechanism to ensure that the status of all validators,


especially stuck validators, is updated before deposits are made. This can be done by adding


a flag to the AccountingOracle contract that prevents new deposits from being made after a


new report is submitted until the stuck validators update is finalized.


Client's Commentary


_It is assumed that operators in the curated modules receive only half of the rewards and do not receive a new stake if they_

_do not exit keys in the time specified in the policy. This feature is intended to incentivize operators to exit keys on time, but is_

_not a security tool to limit the new stake on an operator. To limit the stake on a particular operator, DAO has another tool:_

_target limit._

#### 49


### 2.4 Low

L-1 Inefficient Conversion Method in Bond Calculation


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSAccounting.sol#L535-L572 view functions of the contract](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSAccounting.sol#L535-L572)


CSAccounting. The function currently uses WSTETH.getWstETHByStETH() to convert stEth amount


to shares. However, it would be more efficient to use _sharesByEth() instead of


WSTETH.getWstETHByStETH() for the conversion process.


The issue is classified as Low severity because it does not impact the security or core


functionality but could lead to inefficiencies.


Recommendation


We recommend replacing the use of WSTETH.getWstETHByStETH() with _sharesByEth() in the


functions from the description to improve efficiency and consistency in bond calculations.


Client's commentary


_[Fixed via aafd9984](https://github.com/lidofinance/community-staking-module/commit/aafd9984793453aea9db6bff13c307d596459359)_

#### 50


L-2 Lack of Validation for curveId in Constructor


Severity Low Status Acknowledged


Description


[The issue is identified within the CSEarlyAdoption.sol#L34 of the CSEarlyAdoption contract.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSEarlyAdoption.sol#L34)


While the curveId parameter is required and checked for being non-zero, there is no


validation to ensure that the provided curveId is valid within the system. This could lead


to the assignment of an invalid or non-existent bond curve, potentially causing issues


during the contract's operation.


The issue is classified as Low severity because it does not immediately affect the


contract's security or functionality but could lead to future issues if an invalid curveId


is used.


Recommendation


We recommend adding a validation step to ensure that the curveId provided during the


contract's deployment corresponds to a valid bond curve in the system.


Client's commentary


_Deploy parameters and deployment itself are manually validated to ensure correctness._

#### 51


L-3 Potential Front-Running Vulnerability in Reward Claim Process


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSModule.sol#L548-L554 function of the CSModule contract.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L548-L554)


Specifically, the process might be vulnerable to a front-running attack, where an attacker


could front-run the function to claim an unfair amount of funds. This could occur in


scenarios where NO has stolen EL rewards and is punished for it but manages to front-run


reporting of stealing and claims an unfair amount.


The issue is classified as Low severity because while this vulnerability could allow an


attacker to claim more rewards than intended, it requires precise timing and specific


conditions, limiting its overall impact.


Recommendation


We recommend using private pools for EL rewards stealing reporting.


Client's commentary


_There is also a chance to claim rewards right before the block proposal if Node Operator is planning to steal MEV. Private_

_pools will be used by the corresponding role member._

#### 52


L-4 Lack of Checks for Service Addresses


Severity Low Status Acknowledged


Description


The issue is identified within the CSModule contract. Specifically, there is a potential


concern if the rewardAddress or managerAddress address of a Node Operator is one of the


service addresses (CSAccounting for example). This could result in the user bond being


reduced, and some funds becoming stuck in the accounting. Although this situation might seem


acceptable under current conditions, it would be more robust to include appropriate checks


during the initialization phase to prevent such scenarios.


The issue is classified as Low severity because the current implementation could lead to


inefficiencies in fund management, though it does not directly compromise the security or


functionality of the system.


Recommendation


We recommend adding validation checks during the Node Operator initialization phase to


ensure that neither the rewardAddress nor the managerAddress address is one of the service


addresses.


Client's commentary


_Service addresses are not the only addresses that can cause issues if used as a manager or reward address. It is the user's_

_responsibility to set the addresses correctly._

_Misdirected funds can be recovered for the majority of the CSM contracts._

#### 53


L-5 Lack of Existence Check for Node Operator ID


Severity Low Status Acknowledged


Description


[The issue is identified within the CSModule.sol#L1447 function of the contract. The function](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1447)


currently does not check whether the provided nodeOperatorId corresponds to an existing node


operator, potentially leading to the retrieval of incorrect or uninitialized data if an


invalid ID is queried. This oversight could result in unexpected behavior or errors when


[interacting with the contract. The same issue is present for CSBondCurve.sol#L75-L79 and](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCurve.sol#L75-L79)


[CSBondCurve.sol#L84-L88 functions.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCurve.sol#L84-L88)


The issue is classified as Low severity because, while it might lead to incorrect data being


returned and potentially misleading the users or administrators of the contract, it does not


directly compromise the contract's security.


Recommendation


We recommend implementing a validation step at the beginning of the getNodeOperatorSummary,


getBondCurve and getBondCurveId functions to ensure that the nodeOperatorId exists in the


system before proceeding with the rest of the function.


Client's commentary


_Since the methods mentioned are view methods, it is proposed that inputs be verified off-chain. All on-chain calls of the_

_methods outlined already contain Node Operator existence validation._

#### 54


L-6 Missing Validation of Key Removal Charge


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the function CSModule.sol#L1674-L1677 of the contract. This](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1674-L1677)


function currently allows setting any amount for the key removal charge without enforcing a


limit. Without an upper boundary, excessively high charges could be set, potentially


creating barriers for node operators needing to remove keys or manage their nodes


effectively.


The issue is classified as Low severity because while it could lead to operational


inefficiencies or financial burdens for Node Operators, it does not directly compromise the


contract's security.


Recommendation


We recommend implementing a cap on the key removal charge to ensure it remains within


reasonable limits.


Client's commentary


_[Fixed via 982e236d](https://github.com/lidofinance/community-staking-module/commit/982e236d830d5c28c539385dc6ca42cef3324eb7)_

#### 55


L-7 Redundant Function Definition


Severity Low Status Acknowledged


Description


[The issue is identified within the CSBondCore.sol#L275-L279 function of the CSBondCore](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCore.sol#L275-L279)


contract. This function is redundant as it is overridden in the CSAccounting contract,


suggesting that its definition in the current context might be unnecessary. This redundancy


could lead to confusion and potential maintenance issues, as developers might overlook which


version of the function is being called in different contexts.


The issue is classified as Low severity because it primarily affects the clarity and


maintainability of the code rather than its functionality or security.


Recommendation


We recommend removing the _getClaimableBondShares function from the current contract to


streamline the codebase and avoid confusion.


Client's commentary


_This function is kept in the code base to ensure no issues in case of partial code reuse in the other projects that will decide_

_not to use the CSBondCurve abstract contract._

#### 56


L-8 Lack of Upper Limit Validation


Severity Low Status Acknowledged


Description


[The issue is identified within the CSBondCurve.sol#L59 of the CSBondCurve contract. While](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCurve.sol#L59)


there is a check to ensure the maximum curve length is not below a minimum threshold, there


is no upper limit enforced for the maximum curve length. This lack of upper-limit validation


could potentially lead to excessively long bond curves being created.


The issue is classified as Low severity because it primarily affects the potential


efficiency and operability of the contract rather than posing a direct security risk.


Recommendation


We recommend introducing a reasonable upper limit for the maximum curve length during the


initialization of the contract.


Client's commentary


_Deploy parameters and deployment itself are manually validated to ensure correctness._

#### 57


L-9 Inflexibility in Contract Pause Duration Extension


Severity Low Status Acknowledged


Description


[The issue is identified within the PausableUntil.sol#L59-L70 function of the PausableUntil](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/utils/PausableUntil.sol#L59-L70)


contract. Currently, the function does not allow for the prolongation of an existing pause


duration. Once set, the pause duration is fixed until it expires. This lack of flexibility


could lead to poor user experience, especially in scenarios where extending a pause without


resuming the contract would be beneficial.


The issue is classified as Low severity because it pertains to the user experience and


administrative flexibility rather than the core functionality or security of the contract.


Recommendation


We recommend enhancing the _pauseFor function to allow for the extension of the current


pause duration.


Client's commentary


_This functionality was borrowed from the core protocol code. It is preferable to keep it consistent with the existing protocol._

#### 58


L-10 reportELRewardsStealingPenalty can be called with amount set to 0


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSModule.sol#L1014 function of the CSModule contract. The](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1014)


mentioned function can be called with amount set to 0. In that case, only


EL_REWARDS_STEALING_FINE is applied, and the ELRewardsStealingPenaltyReported event with


stolenAmount == 0 is emitted.


The issue is classified as Low severity because it requires a mistake made by the


REPORT_EL_REWARDS_STEALING_PENALTY_ROLE role owner.


Recommendation


We recommend restricting calls to the reportELRewardsStealingPenalty with the amount


parameter set to 0.


Client's commentary


_[Fixed via 7c3df56c](https://github.com/lidofinance/community-staking-module/commit/7c3df56c995537191d3e6ab30438f8db39ea759c)_

#### 59


L-11 ELRewardsStealingPenaltySettled event shouldn't be emitted in some


cases


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSModule.sol#L1089 function of the CSModule contract.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1089)


This function emits ELRewardsStealingPenaltySettled event even if the retention period for


the locked bond has passed.


The issue is classified as Low severity because it may lead to an incorrect event being


emitted when the penalty wasn't actually settled.


Recommendation


We recommend emitting the ELRewardsStealingPenaltySettled event only if lockedBondBefore > 0


is returned from the accounting.settleLockedBondETH(nodeOperatorId) call.


Client's commentary


_[Fixed via 143c4fb8](https://github.com/lidofinance/community-staking-module/commit/143c4fb8ac93ec79753c6bd937302a77036d742e)_

#### 60


L-12 Unused AlreadyWithdrawn error


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified at the CSModule.sol#L155 in the CSModule contract. The mentioned](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L155)


[error is unused despite the check in the CSModule.sol#L1131 function where AlreadySubmitted](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1131)


error is used instead.


The issue is classified as Low severity because there is a potentially misused error that


doesn't affect protocol functionality.


Recommendation


We recommend removing the unused error or changing AlreadySubmitted error inside the


submitWithdrawal function.


Client's commentary


_[Fixed via fd2e869a](https://github.com/lidofinance/community-staking-module/commit/fd2e869a8e3147f1bd62d9efee9563266af331d1)_

#### 61


L-13 _treeCid is not checked for duplicate value


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSFeeDistributor.sol#L129 function of the](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSFeeDistributor.sol#L129)


CSFeeDistributor contract. _treeCid should be checked against the previously stored value as


it should also be changed when the tree root changes.


The issue is classified as Low severity because it is possible to start processing an oracle


report with an unchanged treeCID.


Recommendation


We recommend adding a revert statement for cases when _treeCid == treeCid.


Client's commentary


_[Fixed via dca28fd0](https://github.com/lidofinance/community-staking-module/commit/dca28fd09d06683abcd3df9699de708d3273ff4a)_

#### 62


L-14 Unused function _checkProcessingDeadline()


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified at the BaseOracle.sol#L410 in the BaseOracle contract. The](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/base-oracle/BaseOracle.sol#L410)


_checkProcessingDeadline() function, which doesn't accept parameters, is never used.


The issue is classified as Low severity because there is an alternative function


_checkProcessingDeadline(uint256 deadlineTime) which is used inside the _startProcessing


function.


Recommendation


We recommend removing the mentioned unused function.


Client's commentary


_[Fixed via 19ebb5d5](https://github.com/lidofinance/community-staking-module/commit/19ebb5d5f3401d0395c077c3c1c88b7bb8a51e3b)_


#### 63


L-15 Unnecessary modifier whenPaused


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[The issue is identified within the CSFeeOracle.sol#L139 function of the CSFeeOracle](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSFeeOracle.sol#L139)


contract. There is an unnecessary whenPaused modifier used because there is a _checkPaused


[check inside the _resume function at the PausableUntil.sol#L54.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/utils/PausableUntil.sol#L54)


The issue is classified as Low severity because it doesn't affect the protocol


functionality, but the unnecessary modifier removal can improve its efficiency.


Recommendation


We recommend removing the mentioned unnecessary modifier from the resume function.


Client's commentary


_[Fixed via a0dc831e](https://github.com/lidofinance/community-staking-module/commit/a0dc831ed3edf1d9a3b4ef344fad308ec5df4064)_

#### 64


L-16 Possibility of overflow inside an unchecked block in


CSBondLock._lock()


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


[If CSModule.sol#L1014 is called by mistake with amount parameter close to type(uint256).max](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L1014)


and the node operator already has locked bond, an overflow inside an unchecked block in


CSBondLock._lock() may happen. So stored node operator's lock becomes less than it should


be.


Recommendation


We recommend moving


if ($.bondLock[nodeOperatorId].retentionUntil > block.timestamp) {


amount += $.bondLock[nodeOperatorId].amount;


}


outside of the unchecked block.


Client's commentary


_[Fixed via 583338b3](https://github.com/lidofinance/community-staking-module/commit/583338b3ec07eef372347d8443789cc95d7898da)_

#### 65


L-17 Using of a constant value instead of a constant name in


CSModule.initialize()


Severity Low Status [Fixed in 0e4b33a2](https://github.com/lidofinance/community-staking-module/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1)


Description


_pauseFor(type(uint256).max); [CSModule.sol#L206-L207 in CSModule.initialize() for an](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSModule.sol#L206-L207)


infinite pause. However, PausableUntil.PAUSE_INFINITELY is a special constant for this


purpose.


Recommendation


We recommend changing


_pauseFor(type(uint256).max);


to


_pauseFor(PAUSE_INFINITELY);


in CSModule.initialize().


Client's commentary


_[Fixed via 5d822028](https://github.com/lidofinance/community-staking-module/commit/5d8220280b281f47dd86b7a2aae0e299cc5c6745)_


#### 66


L-18 Missing Validation for Withdrawal Queue Limits


Severity Low Status Acknowledged


Description


[The issue is identified within the function CSBondCore.sol#L187-L190 of the contract](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/abstract/CSBondCore.sol#L187-L190)


CSBondCore. The current implementation does not validate the minimum and maximum limits


imposed by the withdrawal queue when processing withdrawal requests. This omission can lead


to unexpected behavior, as withdrawal requests that fall outside these limits will be


rejected.


The issue is classified as Low severity because it can disrupt the withdrawal process,


leading to unexpected reverts for users.


Recommendation


We recommend implementing checks to ensure that the requested withdrawal amounts adhere to


the withdrawal queue's minimum and maximum limits.


Client's commentary


_[Client: The described checks are already present in the corresponding WQ method: WithdrawalQueue.sol#L395-L402. Given](https://github.com/lidofinance/core/blob/dfee3bdbb447be997d7f38af72e4b09b661418f8/contracts/0.8.9/WithdrawalQueue.sol#L395-L402)_

_that, the revert is inevitable. Hence, it is not clear what unexpected behavior can occur._

_MixBytes: Reverting inside the_ CSModule _contract is more straightforward for users, rather than passing incorrect_

_withdrawal amounts to the_ WithdrawalQueue _contract and reverting there._

_Client: Revert in the external contract seems more appropriate than keeping the limits in two contracts in sync._

#### 67


L-19 Missing Nonce Increment in addNodeOperator Function


Severity Low Status Acknowledged


Description


[The issue is identified within the function NodeOperatorsRegistry.sol#L317-L337 of the](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.4.24/nos/NodeOperatorsRegistry.sol#L317-L337)


contract NodeOperatorRegistry. The current implementation does not increment the nonce


within the addNodeOperator function, which is inconsistent with the behavior in related


functions such as activateNodeOperator and deactivateNodeOperator. Although this omission


does not impact the obtainDepositData function directly, it may lead to future issues with


state tracking.


Recommendation


We recommend adding a nonce increment within the addNodeOperator function to ensure


consistency across the contract and to prevent potential issues related to state tracking.


Client's Commentary


_not issue_

_According to the description of the_ getNonce() _method, its value should change only as a result of actions that modify the_

_state of keys in the module. Adding an operator does not fall under such actions._

_[See: NodeOperatorsRegistry.sol#L1386](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.4.24/nos/NodeOperatorsRegistry.sol#L1386)_

#### 68


L-20 Potential Issue with Signature Verification in pauseDeposits


Function


Severity Low Status Acknowledged


Description


[The issue is identified within the DepositSecurityModule.sol#L384 function of the contract](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L384)


DepositSecurityModule. The current implementation of the function relies on the


ECDSA.recover method to verify the signature provided by the guardian. However, there is a


very low probability that the recover function can return a random address if the signature


is invalid, potentially allowing the check to pass unexpectedly. This could result in


unauthorized parties influencing the decision to pause deposits, which could pose a security


risk.


Recommendation


We recommend adding an index to the message that is signed by the guardian. This will ensure


that each guardian's approval is uniquely identifiable and prevent the possibility of an


invalid signature inadvertently passing the check.


Client's Commentary


_The_ ECDSA.recover _method eliminates the risk of signature reuse by recalculating it from the upper range of the elliptic_

_curve. Additionally, it ensures that invalid_ s _,_ r _, or_ v _values can't result in a zero address being returned, as can happen with_

_EVM's_ ecrecover _, thus guaranteeing signature validity._

_The method also receives the hash of the message, which includes a prefix and block number, but restricted range of valid_

_block numbers limiting the potential for message manipulation and craft alternative signatures that recover to the some_

_valid address. Since the recovered address must be present in the contract's internal storage, the chance of randomly_

_guessing a valid address is reduced to the extremely low probability of guessing a guardian's private key — an acceptable risk_

_in practice within the crypto industry._

_Therefore, adding the guardian index to the hashed message seems redundant._

#### 69


L-21 Missing Validation of depositCalldata in depositBufferedEther


Function


Severity Low Status Acknowledged


Description


[The issue is identified within the DepositSecurityModule.sol#L500 function of the contract](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L500)


DepositSecurityModule. The depositCalldata parameter is not included in the guardian


signatures' validation process. Although depositCalldata is not currently used within


staking modules, this omission could lead to potential security risks or inconsistencies in


future implementations where depositCalldata might be utilized. An unchecked depositCalldata


could allow unintended or malicious data to be processed, compromising the integrity of the


deposit process.


Recommendation


We recommend either verifying that depositCalldata is empty within the current


implementation or incorporating it into the message hash that is signed by the guardians.


This will ensure that any future use of depositCalldata is secure and validated by the


guardian signatures.


Client's Commentary


_In the current design, the depositCalldata argument is the data might be necessary to prepare the deposit data by the staking_

_module. Depending on the staking module implementation, it might be empty (NodeOperatorsRegistry) or contain complete_

_deposit data (hypothetical staking module implementation that uses offchain storage for the deposit data). But for any_

_staking module, the following is ALWAYS true: passed depositCalldata MUST NOT affect the deposit data set of the staking_

_module. This requirement is explicitly defined in the comments of IStakingModule.obtainDepositData() method. In other_

_words, call of StakingModule.obtainDepositData() with different valid depositCalldata for the same StakingModule.nonce_

_leads to the same unambiguous set of deposited validators. For example, the offchain staking module might store a hash of_

_the expected depositCalldata onchain to validate it and reject any call with unexpected depositCalldata._

#### 70


L-22 Potential Rounding Errors in _getDepositsAllocation Function


Severity Low Status Acknowledged


Description


[The issue is identified within the StakingRouter.sol#L1424 function of the contract](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/StakingRouter.sol#L1424)


StakingRouter. The current implementation could lead to rounding errors when calculating the


allocation of deposits among staking modules. Specifically, the sum of capacities minus the


sum of allocations may be less than the total deposits to allocate (_depositsToAllocate),


which could result in some staking modules not receiving their full allocation of


validators. This could cause inefficiencies or under-utilization of available validators.


Recommendation


We recommend accumulating any remaining "dust" (i.e., small amounts resulting from rounding


errors) and assigning it to one of the staking modules. This will ensure that the total


number of validators allocated matches the expected amount, maximizing the use of available


validators.


Client's Commentary


_The stake distribution logic enforces that a module's share doesn't exceed its stakeShareLimit. Since stake allocation is_

_always an integer, determining the number of active validator keys, accounting for fractional "dust" at the end of the cycle will_

_also yield an integer. This leftover stake may need to be allocated to a module, potentially exceeding its stakeShareLimit, or_

_additional logic would be required to find a module with sufficient key reserve and stake capacity. Adding such logic_

_increases complexity and gas costs, making deposit operations more expensive._

#### 71


L-23 Lack of Index Validation in at Function


Severity Low Status Acknowledged


Description


[The issue is identified within the QueueLib.sol#L229-L234 function of the QueueLib library.](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/QueueLib.sol#L229-L234)


The function currently does not validate whether the provided index falls within the


allowable range between head and tail. This could result in the function returning incorrect


data or even accessing uninitialized memory, leading to unpredictable behavior.


Recommendation


We recommend adding a check to ensure that the index falls within the range between


self.head and self.tail. This will prevent out-of-bounds access and ensure that the function


only returns valid data.


Client's Commentary


_The ability to get old items is crucial for the historical purposes. Items with indexes higher that head should be 0, and it is_

_assumed that requested indexes are validated off-chain or on the integration side._

#### 72


L-24 Missing Checks for _pauseIntentValidityPeriodBlocks and


_maxOperatorsPerUnvetting Values


Severity Low Status Acknowledged


Description


[The issue is identified within the DepositSecurityModule.sol#L108. There are two parameters,](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L108)


_pauseIntentValidityPeriodBlocks and _maxOperatorsPerUnvetting passed. These parameters are


not checked for the maximum values.


The issue is classified as Low severity because it may lead to incorrect contract


configuration.


Recommendation


We recommend adding checks to the functions _setPauseIntentValidityPeriodBlocks and


_setMaxOperatorsPerUnvetting to ensure that the mentioned parameter values don't exceed


acceptable boundaries.


Client's commentary


_No issue: All variables passed to the constructor will be double-checked before and after deployment manually and via_

_acceptance tests. In case of wrong parameters passed, there is always an option to redeploy a contract with correct values._

#### 73


L-25 Unnecessary Inheritance


Severity Low Status Acknowledged


Description


[The issue is identified within the CSFeeOracle.sol#L17. CSFeeOracle contract inherits both](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSFeeOracle.sol#L17)


from AssetRecoverer contract and IAssetRecovererLib interface, but AssetRecoverer contract


already implements IAssetRecovererLib and there is no need for CSFeeOracle to follow the


same interface.


Recommendation


We recommend removing unnecessary inheritance from the IAssetRecovererLib interface.


Client's commentary


IAssetRecovererLib _encapsulate events and errors definitions._ CSFeeOracle _inherits_ IAssetRecovererLib _to make_

_sure the ABI for the contract contains all the errors and events from the interface. Other contracts with recovery functionality_

_use inheritance on their interfaces level._

#### 74


L-26 Incorrect Comment


Severity Low Status [Fixed in cdc6e335](https://github.com/lidofinance/community-staking-module/commit/cdc6e335ae907a5ba1160091824ce2ebe2e0842f)


Description


[The issue is identified within the BaseOracle.sol#L268 of the contract BaseOracle. There are](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/lib/base-oracle/BaseOracle.sol#L268)


duplicate list numbers in the comment and info about the check for report processing


deadline, but it is not implemented.


The issue is classified as Low severity because this missing check doesn't affect contract


functionality.


Recommendation


We recommend fixing the mentioned comment and removing info about the deadline check.


Client's commentary


_[Fixed via PR-331](https://github.com/lidofinance/community-staking-module/pull/331)_

#### 75


L-27 Possible Multiple Signature Usage in


DepositSecurityModule.depositBufferedEther()


Severity Low Status Acknowledged


Description


In certain cases, it is possible to use the same signature to invoke


[DepositSecurityModule.sol#L494-L523 without a revert more than once. This can happen if the](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/DepositSecurityModule.sol#L494-L523)


following conditions are met:


1. The amount of buffered ETH in Lido was 0 during the first invocation.


2. The depositRoot did not change during the minDepositBlockDistance blocks.


DepositSecurityModule.depositBufferedEther() is permissionless (in case of the correct set


of signatures), so it may be a problem.


Recommendation


We recommend reverting the DepositSecurityModule.depositBufferedEther() call if there is no


buffered ETH at the moment of invocation.


Client's commentary


_It is assumed that a quorum of signatures confirms that the state of the deposit contract and module is checked and it is_

_safe to perform a deposit to the module keys. Expectedly, if the module key state or the deposit_root have not changed, the_

_signature remains valid. In case of an empty buffer, deposits do not pass and the signature is not invalidated._

_Since the first version of DSM, there has indeed been a scenario to call the deposit method for an empty buffer. We have left_

_it unchanged to maintain backward compatibility with off-chain tooling._

#### 76


L-28 Lack of genesisTime Check in HashConsensus and BaseOracle


Constructors


Severity Low Status Acknowledged


Description


[The constructors of HashConsensus (HashConsensus.sol#L240-L265, HashConsensus.sol#L269-L299)](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/oracle/HashConsensus.sol#L240-L265)


[and BaseOracle (BaseOracle.sol#L103-L107, BaseOracle.sol#L129-L133) lack a validation check](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.8.9/oracle/BaseOracle.sol#L103-L107)


to ensure that genesisTime is less than or equal to block.timestamp. This omission could


allow incorrect values for the genesisTime parameter to be passed during the deployment.


Recommendation


We recommend adding checks in the HashConsensus and BaseOracle constructors to ensure that


genesisTime is less than or equal to block.timestamp.


Client's commentary


genesisTime _is a critical parameter checked both by off-chain oracles and post-deployment/acceptance tests. Therefore_

_we do not see the need for an additional check of this parameter in the constructors._

#### 77


L-29 Missing Proof Length Check in getFeesToDistribute Function


Severity Low Status [Fixed in cdc6e335](https://github.com/lidofinance/community-staking-module/commit/cdc6e335ae907a5ba1160091824ce2ebe2e0842f)


Description


[The issue is identified within the CSFeeDistributor.sol#L175-L179 function of the contract](https://github.com/lidofinance/community-staking-module/blob/a898d045b63303294752d1a60ad9dfe8d8ba69ca/src/CSFeeDistributor.sol#L175-L179)


CSFeeDistributor. The function currently does not validate the length of the Merkle proof


provided in the proof parameter. As a result, there is a possibility that an empty or


malformed proof could be passed, potentially allowing a user to craft a situation where they


extract stETH shares without proper verification. This could lead to an unauthorized


distribution of funds.


The issue is classified as Low severity because it requires to find shares amount that will


generate a valid Merkle root. However, ensuring that the proof length is checked adds an


extra layer of security to prevent potential exploits.


Recommendation


We recommend adding a check to validate the length of the Merkle proof before verifying it.


Client's commentary


_[Fixed in PR-332](https://github.com/lidofinance/community-staking-module/pull/332)_

#### 78


L-30 Chain Id Value is Used in the DepositSecurityModule Constructor


Severity Low Status Acknowledged


Description


The issue is identified within the constructor of the contract DepositSecurityModule. The


immutable variables ATTEST_MESSAGE_PREFIX, PAUSE_MESSAGE_PREFIX, and UNVET_MESSAGE_PREFIX


values are calculated using block.chainid. There is a possibility of the chain id value


changing due to potential modifications in the Ethereum chain. This may lead to replay


attacks using signatures with the mentioned message prefixes.


The issue is classified as Low severity because it is unlikely that the chain id would


change, and it is still better to follow EIP-712 domainSeparator calculation.


Recommendation


We recommend calculating the ATTEST_MESSAGE_PREFIX, PAUSE_MESSAGE_PREFIX, and


UNVET_MESSAGE_PREFIX message prefixes at the time when the message hash is calculated. This


will ensure the use of the actual chain id.


Client's commentary


_This is indeed an extremely unlikely event, but in case it happens, it is assumed that the dev team will have enough time to_

_prepare a deployment of the new DSM contract and switch to it, or initiate a deposit pause to mitigate a possible attack_

#### 79


L-31 Missing Nonce Increment in _updateRefundValidatorsKeysCount Function


Severity Low Status [Fixed in 1ffbb7e4](https://github.com/lidofinance/core/commit/1ffbb7e49e112fcac678f59bf63ba57a7e522874)


Description


[The issue is identified within the NodeOperatorsRegistry.sol#L744-L766 function of the](https://github.com/lidofinance/core/blob/fafa232a7b3522fdee5600c345b5186b4bcb7ada/contracts/0.4.24/nos/NodeOperatorsRegistry.sol#L744-L766)


contract NodeOperatorsRegistry. The current implementation lacks a call to the


_increaseValidatorsKeysNonce() function when the REFUNDED_VALIDATORS_COUNT_OFFSET variable


is modified. This is particularly important because the REFUNDED_VALIDATORS_COUNT_OFFSET


variable can decrease, and failing to update the nonce could lead to discrepancies in the


contract's state, affecting other functionalities that depend on accurate nonce tracking of


depositable validators' updates.


The issue is classified as Low severity because it could result in inconsistencies in the


contract's state, potentially affecting the integrity of validator key management and


related operations.


Recommendation


We recommend adding a call to the _increaseValidatorsKeysNonce() function after updating the


REFUNDED_VALIDATORS_COUNT_OFFSET variable to ensure that all state changes are properly


tracked and the nonce remains consistent.

#### 80


## 3. About MixBytes

MixBytes is a leading provider of smart contract audit and research services, helping


blockchain projects enhance security and reliability. Since its inception, MixBytes has been


committed to safeguarding the Web3 ecosystem by delivering rigorous security assessments and


cutting-edge research tailored to DeFi projects.


Our team comprises highly skilled engineers, security experts, and blockchain researchers


with deep expertise in formal verification, smart contract auditing, and protocol research.


With proven experience in Web3, MixBytes combines in-depth technical knowledge with a


proactive security-first approach.


Why MixBytes











Proven Track Record: Trusted by top-tier blockchain projects like Lido, Aave, Curve, and


others, MixBytes has successfully audited and secured billions in digital assets.


Technical Expertise: Our auditors and researchers hold advanced degrees in cryptography,


cybersecurity, and distributed systems.


Innovative Research: Our team actively contributes to blockchain security research,


sharing knowledge with the community.



Our Services







Smart Contract Audits: A meticulous security assessment of DeFi protocols to prevent


vulnerabilities before deployment.




- Blockchain Research: In-depth technical research and security modeling for Web3 projects.







Custom Security Solutions: Tailored security frameworks for complex decentralized


applications and blockchain ecosystems.



MixBytes is dedicated to securing the future of blockchain technology by delivering


unparalleled security expertise and research-driven solutions. Whether you are launching a


DeFi protocol or developing an innovative dApp, we are your trusted security partner.


Contact Information


[https://mixbytes.io/](https://mixbytes.io/)


[https://github.com/mixbytes/audits_public](https://github.com/mixbytes/audits_public)


[hello@mixbytes.io](mailto:hello@mixbytes.io)


[https://x.com/mixbytes](https://x.com/mixbytes)

#### 81


