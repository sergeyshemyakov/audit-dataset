# Audit source summary: lido

Generated from [audit-summary.json](audit-summary.json). Do not edit manually.
Commit dates use Git committer timestamps (UTC). Paths are EVM contracts unless marked zk, cairo or other.

## lido-dao Security Assessment

- Report: [quantstamp-lido-dao-2020-12.md](<reports/quantstamp-lido-dao-2020-12.md>)
- Auditor: Quantstamp
- Date: 2020-12-19
- Description: Audit of the Lido (formerly DePool) DAO liquid staking contracts: the pool, stETH/cstETH tokens, oracle and node operators registry. Covers the initial depool-dao release v0.1.0-rc.1 and re-audits of lido-dao v0.2.0 and v0.2.1-rc.0.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/tree/v0.1.0-rc.1/contracts"><code>0199c0243e825e16e7b9b6aea05f31f158daf5c7</code></a> (tag <code>v0.1.0-rc.1</code>) | October 26, 2020 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/tree/d4171a13dc7bbd52a090c130558d4af1888071f8/contracts"><code>d4171a13dc7bbd52a090c130558d4af1888071f8</code></a> | November 26, 2020 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/tree/ad4b2f634850e46375bf5c8717abf0e49cdce3be/contracts"><code>ad4b2f634850e46375bf5c8717abf0e49cdce3be</code></a> | December 7, 2020 | <code>contracts</code> (recursive directory) |

## Lido Finance Security Assessment

- Report: [sigma-prime-lido-dao-2020-12.md](<reports/sigma-prime-lido-dao-2020-12.md>)
- Auditor: Sigma Prime
- Description: Security assessment of the Lido DAO staking contracts (lido-dao releases v0.1.0-rc.1, v0.2.0 and v0.2.1-rc.0) and of the dc4bc distributed key generation tool with its kyber dependency. Aragon dependencies were excluded.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/tree/f51a8bcbd4a86cae48f6d91716671532652a4ee2/contracts"><code>f51a8bcbd4a86cae48f6d91716671532652a4ee2</code></a> | October 26, 2020 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/tree/d4171a13dc7bbd52a090c130558d4af1888071f8/contracts"><code>d4171a13dc7bbd52a090c130558d4af1888071f8</code></a> | November 26, 2020 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/tree/ad4b2f634850e46375bf5c8717abf0e49cdce3be/contracts"><code>ad4b2f634850e46375bf5c8717abf0e49cdce3be</code></a> | December 7, 2020 | <code>contracts</code> (recursive directory) |

### Repository: <a href="https://github.com/lidofinance/dc4bc"><code>lidofinance/dc4bc</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

### Repository: <a href="https://github.com/corestario/kyber"><code>corestario/kyber</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

## Lido Oracle Smart Contract Audit

- Report: [mixbytes-lido-eth2-oracle-2021-04.md](<reports/mixbytes-lido-eth2-oracle-2021-04.md>)
- Auditor: MixBytes
- Date: 2021-04-26
- Description: Audit of the LidoOracle contract and its ReportUtils library, through which oracles report Beacon chain balances to Lido. Covers the initial commit and the final commit with fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/blob/34166528649d6873ad13a939d93cc212907bfc83/contracts/0.4.24/oracle/LidoOracle.sol"><code>34166528649d6873ad13a939d93cc212907bfc83</code></a> | April 10, 2021 | <code>contracts/0.4.24/oracle/LidoOracle.sol</code><br><code>contracts/0.4.24/oracle/ReportUtils.sol</code> |
| <a href="https://github.com/lidofinance/core/blob/bea1be988a6f5db1dc2bd002ab5919b71e4ce796/contracts/0.4.24/oracle/LidoOracle.sol"><code>bea1be988a6f5db1dc2bd002ab5919b71e4ce796</code></a> | April 27, 2021 | <code>contracts/0.4.24/oracle/LidoOracle.sol</code><br><code>contracts/0.4.24/oracle/ReportUtils.sol</code> |

## Lido Finance stETH Price Oracle Smart Contract Audit

- Report: [mixbytes-lido-steth-price-oracle-2021-05.md](<reports/mixbytes-lido-steth-price-oracle-2021-05.md>)
- Auditor: MixBytes
- Date: 2021-05-14
- Description: Audit of the trustless stETH/ETH Curve pool price oracle that verifies Merkle Patricia proofs of Ethereum state, including the external RLPReader library it uses. Covers the initial commits and the final commits with fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/curve-merkle-oracle"><code>lidofinance/curve-merkle-oracle</code></a>

_Commit dates unavailable: 2 revision(s) have no timestamp._

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/curve-merkle-oracle/commit/ae093b308999a564ed3f23d52c6c5dce946dbfa7"><code>ae093b308999a564ed3f23d52c6c5dce946dbfa7</code></a> | — | <code>contracts/StateProofVerifier.sol</code><br><code>contracts/StableSwapStateOracle.sol</code><br><code>contracts/StableSwapPriceHelper.vy</code><br><code>contracts/MerklePatriciaProofVerifier.sol</code> |
| <a href="https://github.com/lidofinance/curve-merkle-oracle/commit/1033b3e84142317ffd8f366b52e489d5eb49c73f"><code>1033b3e84142317ffd8f366b52e489d5eb49c73f</code></a> | — | <code>contracts/StateProofVerifier.sol</code><br><code>contracts/StableSwapStateOracle.sol</code><br><code>contracts/StableSwapPriceHelper.vy</code><br><code>contracts/MerklePatriciaProofVerifier.sol</code> |

### Repository: <a href="https://github.com/hamdiallam/Solidity-RLP"><code>hamdiallam/Solidity-RLP</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/hamdiallam/Solidity-RLP/commit/4fa53119e6dd7c4a950586e21b6068cd9520a649"><code>4fa53119e6dd7c4a950586e21b6068cd9520a649</code></a> | April 3, 2021 | <code>contracts/RLPReader.sol</code> |
| <a href="https://github.com/hamdiallam/Solidity-RLP/commit/a2837797e4da79070701339947f32f5725e08b56"><code>a2837797e4da79070701339947f32f5725e08b56</code></a> | May 12, 2021 | <code>contracts/RLPReader.sol</code> |

## Lido Finance Withdrawals Manager Stub Smart Contract Audit

- Report: [mixbytes-lido-withdrawals-manager-stub-2021-05.md](<reports/mixbytes-lido-withdrawals-manager-stub-2021-05.md>)
- Auditor: MixBytes
- Date: 2021-05-24
- Description: Audit of the upgradeable WithdrawalsManagerProxy and the WithdrawalsManagerStub implementation that Lido&#x27;s withdrawal credentials point to until withdrawals are specified. Covers the initial commit and the final commit with the fix.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/withdrawals-manager-stub"><code>lidofinance/withdrawals-manager-stub</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/withdrawals-manager-stub/blob/c41292ed9c3be765d06c4249b9f2ad4d427b84bf/contracts/WithdrawalsManagerProxy.sol"><code>c41292ed9c3be765d06c4249b9f2ad4d427b84bf</code></a> | May 13, 2021 | <code>contracts/WithdrawalsManagerProxy.sol</code><br><code>contracts/WithdrawalsManagerStub.sol</code> |
| <a href="https://github.com/lidofinance/withdrawals-manager-stub/blob/214d4773648134f970509bfe37184aee3aff4d24/contracts/WithdrawalsManagerProxy.sol"><code>214d4773648134f970509bfe37184aee3aff4d24</code></a> | May 21, 2021 | <code>contracts/WithdrawalsManagerProxy.sol</code><br><code>contracts/WithdrawalsManagerStub.sol</code> |

## Lido Finance stETH Price Feed Smart Contract Audit

- Report: [mixbytes-lido-steth-price-feed-2021-06.md](<reports/mixbytes-lido-steth-price-feed-2021-06.md>)
- Auditor: MixBytes
- Date: 2021-06-10
- Description: Audit of the stETH price feed, which aggregates the Curve stETH/ETH pool price and the Lido stETH price oracle with safe price range checks, and its proxy. Covers the initial commit and the final commit with fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/steth-price-feed"><code>lidofinance/steth-price-feed</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/steth-price-feed/commit/459495f07c97d04f6e3839e7a3b32acfcade22ad"><code>459495f07c97d04f6e3839e7a3b32acfcade22ad</code></a> | May 19, 2021 | <code>contracts/PriceFeedProxy.sol</code><br><code>contracts/StEthPriceFeed.vy</code> |
| <a href="https://github.com/lidofinance/steth-price-feed/commit/4a5db9ad4b0c8d815388d087a023f2b390af351a"><code>4a5db9ad4b0c8d815388d087a023f2b390af351a</code></a> | June 9, 2021 | <code>contracts/PriceFeedProxy.sol</code><br><code>contracts/StEthPriceFeed.vy</code> |

## Lido Finance Anchor Collateral Smart Contract Audit

- Report: [mixbytes-lido-anchor-collateral-beth-vault-2021-07.md](<reports/mixbytes-lido-anchor-collateral-beth-vault-2021-07.md>)
- Auditor: MixBytes
- Date: 2021-07-30
- Description: Audit of the Anchor collateral integration: the AnchorVault, the bETH token and the RewardsLiquidator, InsuranceConnector and BridgeConnectorShuttle delegates. Covers the initial commit and the final commit with fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/anchor-collateral-steth"><code>lidofinance/anchor-collateral-steth</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/anchor-collateral-steth/commit/8384738b043ea139bb0d01f0ccd446204fbfd43e"><code>8384738b043ea139bb0d01f0ccd446204fbfd43e</code></a> | July 1, 2021 | <code>contracts/AnchorVault.vy</code><br><code>contracts/BridgeConnectorShuttle.vy</code><br><code>contracts/InsuranceConnector.vy</code><br><code>contracts/RewardsLiquidator.vy</code><br><code>contracts/bEth.vy</code> |
| <a href="https://github.com/lidofinance/anchor-collateral-steth/commit/c24beb01afd7f6397e78062dd9a46906d38bc08b"><code>c24beb01afd7f6397e78062dd9a46906d38bc08b</code></a> | July 28, 2021 | <code>contracts/AnchorVault.vy</code><br><code>contracts/BridgeConnectorShuttle.vy</code><br><code>contracts/InsuranceConnector.vy</code><br><code>contracts/RewardsLiquidator.vy</code><br><code>contracts/bEth.vy</code> |

## Lido Finance Anchor Collateral Smart Contract Audit

- Report: [mixbytes-lido-anchor-collateral-beth-vault-2021-08.md](<reports/mixbytes-lido-anchor-collateral-beth-vault-2021-08.md>)
- Auditor: MixBytes
- Date: 2021-08-04
- Description: Follow-up audit of the Anchor collateral integration at a later commit, adding the AnchorVaultProxy and the BridgeConnectorWormhole to the vault, bETH token, rewards liquidator and insurance connector. No issues were found.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/anchor-collateral-steth"><code>lidofinance/anchor-collateral-steth</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/anchor-collateral-steth/commit/2fed0a0c0ba4ce67c82d0ed49cf6872245f44d20"><code>2fed0a0c0ba4ce67c82d0ed49cf6872245f44d20</code></a> | August 2, 2021 | <code>contracts/AnchorVault.vy</code><br><code>contracts/AnchorVaultProxy.sol</code><br><code>contracts/bEth.vy</code><br><code>contracts/RewardsLiquidator.vy</code><br><code>contracts/InsuranceConnector.vy</code><br><code>contracts/BridgeConnectorWormhole.vy</code> |

## Lido 1inch Rewards Manager Smart Contract Audit

- Report: [mixbytes-lido-1inch-rewards-manager-2021-09.md](<reports/mixbytes-lido-1inch-rewards-manager-2021-09.md>)
- Auditor: MixBytes
- Date: 2021-09-23
- Description: Audit of the RewardsManager contract that mediates between Lido DAO voting and the 1inch farming rewards contract to start LDO reward periods.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/1inch-rewards-manager"><code>lidofinance/1inch-rewards-manager</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/1inch-rewards-manager/commit/c2cd9665666deda9452fa9e3461fbf3537413945"><code>c2cd9665666deda9452fa9e3461fbf3537413945</code></a> | September 7, 2021 | <code>contracts/RewardsManager.vy</code> |

## Lido Easy Track Smart Contract Audit

- Report: [mixbytes-lido-easy-track-2021-09.md](<reports/mixbytes-lido-easy-track-2021-09.md>)
- Auditor: MixBytes
- Date: 2021-09-06
- Description: Audit of the Lido Easy Track motion contracts (EasyTrack, EVMScriptExecutor, EVMScript factories, registries and libraries) in lidofinance/easy-track. No critical or major issues were found, and the fixes were re-checked at a final commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/ec694adb872877db814da960d96ce767ccbdf462"><code>ec694adb872877db814da960d96ce767ccbdf462</code></a> | July 19, 2021 | <code>contracts/ContractProxy.sol</code><br><code>contracts/EVMScriptFactoriesRegistry.sol</code><br><code>contracts/EasyTrack.sol</code><br><code>contracts/EasyTrackStorage.sol</code><br><code>contracts/EvmScriptExecutor.sol</code><br><code>contracts/MotionSettings.sol</code><br><code>contracts/RewardProgramsRegistry.sol</code><br><code>contracts/TrustedCaller.sol</code><br><code>contracts/EVMScriptFactories/AddRewardProgram.sol</code><br><code>contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol</code><br><code>contracts/EVMScriptFactories/RemoveRewardProgram.sol</code><br><code>contracts/EVMScriptFactories/TopUpLegoProgram.sol</code><br><code>contracts/EVMScriptFactories/TopUpRewardPrograms.sol</code><br><code>contracts/libraries/BytesUtils.sol</code><br><code>contracts/libraries/EVMScriptCreator.sol</code><br><code>contracts/libraries/EVMScriptPermissions.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/7acdfe0cc9d0f2fc34b03e094c8225c0c9c659a3"><code>7acdfe0cc9d0f2fc34b03e094c8225c0c9c659a3</code></a> | August 31, 2021 | <code>contracts/ContractProxy.sol</code><br><code>contracts/EVMScriptFactoriesRegistry.sol</code><br><code>contracts/EasyTrack.sol</code><br><code>contracts/EasyTrackStorage.sol</code><br><code>contracts/EvmScriptExecutor.sol</code><br><code>contracts/MotionSettings.sol</code><br><code>contracts/RewardProgramsRegistry.sol</code><br><code>contracts/TrustedCaller.sol</code><br><code>contracts/EVMScriptFactories/AddRewardProgram.sol</code><br><code>contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol</code><br><code>contracts/EVMScriptFactories/RemoveRewardProgram.sol</code><br><code>contracts/EVMScriptFactories/TopUpLegoProgram.sol</code><br><code>contracts/EVMScriptFactories/TopUpRewardPrograms.sol</code><br><code>contracts/libraries/BytesUtils.sol</code><br><code>contracts/libraries/EVMScriptCreator.sol</code><br><code>contracts/libraries/EVMScriptPermissions.sol</code> |

## Lido-dao WstETH Smart Contract Audit

- Report: [mixbytes-lido-wsteth-2021-09.md](<reports/mixbytes-lido-wsteth-2021-09.md>)
- Auditor: MixBytes
- Date: 2021-09-07
- Description: Audit of the WstETH wrapper token, which gives stETH holders a non-rebasing balance, and of its IStETH interface at a single commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/blob/ea6fa222004b88e6a24b566a51e5b56b0079272d/contracts/0.6.12/WstETH.sol"><code>ea6fa222004b88e6a24b566a51e5b56b0079272d</code></a> | August 13, 2021 | <code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.6.12/interfaces/IStETH.sol</code> |

## Lido Aragon Voting Smart Contract Audit

- Report: [mixbytes-lido-aragon-voting-2021-10.md](<reports/mixbytes-lido-aragon-voting-2021-10.md>)
- Auditor: MixBytes
- Date: 2021-10-01
- Description: Audit of Lido&#x27;s fork of the Aragon Voting app contract, which adds the ability to change the vote duration, at a single commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/aragon-apps"><code>lidofinance/aragon-apps</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/aragon-apps/blob/8c46da8704d0011c42ece2896dbf4aeee069b84a/apps/voting/contracts/Voting.sol"><code>8c46da8704d0011c42ece2896dbf4aeee069b84a</code></a> | April 23, 2021 | <code>apps/voting/contracts/Voting.sol</code> |

## Easy Track Smart Contract Security Review (v2.0)

- Report: [sigma-prime-lido-easy-track-2021-10.md](<reports/sigma-prime-lido-easy-track-2021-10.md>)
- Auditor: Sigma Prime
- Description: Security review of the Lido Easy Track smart contracts in lidofinance/easy-track at commit bc0904c, with retesting of the fixes. One high-severity issue (uninitialized upgradeable EasyTrack implementation) was resolved by removing upgradability.
- Code the report does not list: not mentioned by the report
- Third-party dependencies: the report says they were not reviewed

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/bc0904c57c27ddadef058a641eb6fbe311a2f3e2"><code>bc0904c57c27ddadef058a641eb6fbe311a2f3e2</code></a> | August 6, 2021 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/easy-track/commit/6393f37c57e6eab20dd8497ac3bfe2909947a313"><code>6393f37c57e6eab20dd8497ac3bfe2909947a313</code></a> | September 27, 2021 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/easy-track/commit/1358fdcf1992cf797075f925c52f42663ebdbf2d"><code>1358fdcf1992cf797075f925c52f42663ebdbf2d</code></a> | September 27, 2021 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/easy-track/commit/bc15d5792316e758042d5387e9088a1355757e6d"><code>bc15d5792316e758042d5387e9088a1355757e6d</code></a> | September 27, 2021 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/easy-track/commit/d7c0b24776c5d6c673236ac70a15c6d1c17d2520"><code>d7c0b24776c5d6c673236ac70a15c6d1c17d2520</code></a> | September 28, 2021 | <code>contracts</code> (recursive directory) |

## Lido Anchor Collateral stETH Smart Contract Audit

- Report: [mixbytes-lido-anchor-collateral-steth-2022-01.md](<reports/mixbytes-lido-anchor-collateral-steth-2022-01.md>)
- Auditor: MixBytes
- Date: 2022-01-25
- Description: Audit of the updated Anchor collateral stETH integration: AnchorVault and its proxy, the bETH token, RewardsLiquidator, InsuranceConnector and BridgeConnectorWormhole. Covers the initial commit and the final commit with fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/anchor-collateral-steth"><code>lidofinance/anchor-collateral-steth</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/anchor-collateral-steth/commit/8d52ce72cb42d48dff1851222e3b624c941ddb30"><code>8d52ce72cb42d48dff1851222e3b624c941ddb30</code></a> | November 30, 2021 | <code>contracts/AnchorVault.vy</code><br><code>contracts/AnchorVaultProxy.sol</code><br><code>contracts/bEth.vy</code><br><code>contracts/RewardsLiquidator.vy</code><br><code>contracts/InsuranceConnector.vy</code><br><code>contracts/BridgeConnectorWormhole.vy</code> |
| <a href="https://github.com/lidofinance/anchor-collateral-steth/commit/9dd1e3433dd3d0360b95cf9470dd8af29dfce9e9"><code>9dd1e3433dd3d0360b95cf9470dd8af29dfce9e9</code></a> | January 22, 2022 | <code>contracts/AnchorVault.vy</code><br><code>contracts/AnchorVaultProxy.sol</code><br><code>contracts/bEth.vy</code><br><code>contracts/RewardsLiquidator.vy</code><br><code>contracts/InsuranceConnector.vy</code><br><code>contracts/BridgeConnectorWormhole.vy</code> |

## Lido Aave stETH Smart Contract Audit

- Report: [mixbytes-lido-aave-steth-2022-02.md](<reports/mixbytes-lido-aave-steth-2022-02.md>)
- Auditor: MixBytes
- Date: 2022-02-07
- Description: Audit of the stETH integration into Aave v2 (AStETH, StableDebtStETH and VariableDebtStETH with the supporting Aave token and math contracts) and of the AStETH incentives controller. Covers the initial commits and the final commits with fixes of both repositories.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/aave-protocol-v2"><code>lidofinance/aave-protocol-v2</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/aave-protocol-v2/commit/12c9111990c9699e84a36f30ba849486ef8f2a84"><code>12c9111990c9699e84a36f30ba849486ef8f2a84</code></a> | November 16, 2021 | <code>contracts/dependencies/uFragments/UInt256Lib.sol</code><br><code>contracts/interfaces/IAToken.sol</code><br><code>contracts/interfaces/ILendingPool.sol</code><br><code>contracts/protocol/libraries/math/MathUtils.sol</code><br><code>contracts/protocol/libraries/math/WadRayMath.sol</code><br><code>contracts/protocol/libraries/types/DataTypes.sol</code><br><code>contracts/protocol/tokenization/IncentivizedERC20.sol</code><br><code>contracts/protocol/tokenization/StableDebtToken.sol</code><br><code>contracts/protocol/tokenization/base/DebtTokenBase.sol</code><br><code>contracts/protocol/tokenization/lido/AStETH.sol</code><br><code>contracts/protocol/tokenization/lido/StableDebtStETH.sol</code><br><code>contracts/protocol/tokenization/lido/VariableDebtStETH.sol</code> |
| <a href="https://github.com/lidofinance/aave-protocol-v2/commit/2a42cb58d49c350d72c87614f0cf86819b29daa3"><code>2a42cb58d49c350d72c87614f0cf86819b29daa3</code></a> | February 2, 2022 | <code>contracts/interfaces/IAToken.sol</code><br><code>contracts/interfaces/ILendingPool.sol</code><br><code>contracts/protocol/libraries/math/MathUtils.sol</code><br><code>contracts/protocol/libraries/math/WadRayMath.sol</code><br><code>contracts/protocol/libraries/types/DataTypes.sol</code><br><code>contracts/protocol/tokenization/IncentivizedERC20.sol</code><br><code>contracts/protocol/tokenization/StableDebtToken.sol</code><br><code>contracts/protocol/tokenization/base/DebtTokenBase.sol</code><br><code>contracts/protocol/tokenization/lido/AStETH.sol</code><br><code>contracts/protocol/tokenization/lido/StableDebtStETH.sol</code><br><code>contracts/protocol/tokenization/lido/VariableDebtStETH.sol</code> |

### Repository: <a href="https://github.com/lidofinance/aave-asteth-incentives-controller"><code>lidofinance/aave-asteth-incentives-controller</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/aave-asteth-incentives-controller/commit/f9096e3a66ef96a59147a40f7cd045eb7e90e133"><code>f9096e3a66ef96a59147a40f7cd045eb7e90e133</code></a> | November 16, 2021 | <code>contracts/incentives/AaveAStETHIncentivesController.sol</code><br><code>contracts/incentives/AaveIncentivesControllerStub.sol</code><br><code>contracts/utils/RewardsUtils.sol</code><br><code>contracts/versioning/UnstructuredStorageVersionised.sol</code> |
| <a href="https://github.com/lidofinance/aave-asteth-incentives-controller/commit/3f7fab329403553df5a39449735c1d8e2debe403"><code>3f7fab329403553df5a39449735c1d8e2debe403</code></a> | December 20, 2021 | <code>contracts/incentives/AaveAStETHIncentivesController.sol</code><br><code>contracts/utils/RewardsUtils.sol</code> |

## Lido Deposit Security Module Smart Contract Audit

- Report: [mixbytes-lido-deposit-security-module-2022-02.md](<reports/mixbytes-lido-deposit-security-module-2022-02.md>)
- Auditor: MixBytes
- Date: 2022-02-28
- Description: Audit of the contracts involved in mitigating the deposit front-running vulnerability: the new DepositSecurityModule, Lido, NodeOperatorsRegistry, the deposit contract and helper libraries. Covers the initial commit and the final commit with all fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/blob/5b449b740cddfbef5c107505677e6a576e2c2b69/contracts/0.4.24/Lido.sol"><code>5b449b740cddfbef5c107505677e6a576e2c2b69</code></a> | October 18, 2021 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/interfaces/INodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/lib/MemUtils.sol</code><br><code>contracts/0.4.24/lib/Pausable.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/lib/ECDSA.sol</code> |
| <a href="https://github.com/lidofinance/core/blob/816bf1d0995ba5cfdfc264de4acda34a7fe93eba/contracts/0.4.24/Lido.sol"><code>816bf1d0995ba5cfdfc264de4acda34a7fe93eba</code></a> | October 27, 2021 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/interfaces/INodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/lib/MemUtils.sol</code><br><code>contracts/0.4.24/lib/Pausable.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/lib/ECDSA.sol</code> |

### Repository: <a href="https://github.com/GNSPS/solidity-bytes-utils"><code>GNSPS/solidity-bytes-utils</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/GNSPS/solidity-bytes-utils/blob/5d251ad816e804d55ac39fa146b4622f55708579/contracts/BytesLib.sol"><code>5d251ad816e804d55ac39fa146b4622f55708579</code></a> | April 12, 2021 | <code>contracts/BytesLib.sol</code> |

## Lido In-protocol Coverage Smart Contract Audit

- Report: [mixbytes-lido-in-protocol-coverage-2022-02.md](<reports/mixbytes-lido-in-protocol-coverage-2022-02.md>)
- Auditor: MixBytes
- Date: 2022-02-28
- Description: Audit of the in-protocol coverage mechanism: SelfOwnedStETHBurner, which burns stETH on oracle reports, and the CompositePostRebaseBeaconReceiver with its OrderedCallbacksArray. Covers the initial commit and the final commit with all fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/blob/ee1991b3bbea2a24b042b0a4433be04301992656/contracts/0.8.9/CompositePostRebaseBeaconReceiver.sol"><code>ee1991b3bbea2a24b042b0a4433be04301992656</code></a> | January 16, 2022 | <code>contracts/0.8.9/CompositePostRebaseBeaconReceiver.sol</code><br><code>contracts/0.8.9/OrderedCallbacksArray.sol</code><br><code>contracts/0.8.9/SelfOwnedStETHBurner.sol</code> |
| <a href="https://github.com/lidofinance/core/blob/3d6a3f527e27a87e33c97726cce7de1ae7262d9f/contracts/0.8.9/CompositePostRebaseBeaconReceiver.sol"><code>3d6a3f527e27a87e33c97726cce7de1ae7262d9f</code></a> | January 24, 2022 | <code>contracts/0.8.9/CompositePostRebaseBeaconReceiver.sol</code><br><code>contracts/0.8.9/OrderedCallbacksArray.sol</code><br><code>contracts/0.8.9/SelfOwnedStETHBurner.sol</code> |

## Lido KSM Smart Contract Audit

- Report: [mixbytes-lido-kusama-2022-02.md](<reports/mixbytes-lido-kusama-2022-02.md>)
- Auditor: MixBytes
- Date: 2022-02-08
- Description: MixBytes audit of the Lido KSM liquid staking contracts for Kusama on Moonriver (Lido, Ledger, Controller, Oracle, OracleMaster, stKSM, wstKSM, Withdrawal and supporting interfaces and utilities). Two Critical and eight Major findings in Lido, Controller and Ledger are reported fixed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mixbytes/lido-dot-ksm"><code>mixbytes/lido-dot-ksm</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mixbytes/lido-dot-ksm/blob/76a10efa5f223c4c613f26794802b8fb9bb188e1/contracts/AuthManager.sol"><code>76a10efa5f223c4c613f26794802b8fb9bb188e1</code></a> | November 17, 2021 | <code>contracts/AuthManager.sol</code><br><code>contracts/Controller.sol</code><br><code>contracts/Ledger.sol</code><br><code>contracts/Lido.sol</code><br><code>contracts/OracleMaster.sol</code><br><code>contracts/Oracle.sol</code><br><code>contracts/stKSM.sol</code><br><code>contracts/utils/LedgerUtils.sol</code><br><code>contracts/utils/ReportUtils.sol</code><br><code>interfaces/IAuthManager.sol</code><br><code>interfaces/IController.sol</code><br><code>interfaces/ILedger.sol</code><br><code>interfaces/ILido.sol</code><br><code>interfaces/IOracleMaster.sol</code><br><code>interfaces/IOracle.sol</code><br><code>interfaces/IRelayEncoder.sol</code><br><code>interfaces/IXcmTransactor.sol</code><br><code>interfaces/IxTokens.sol</code><br><code>interfaces/Types.sol</code> |
| <a href="https://github.com/mixbytes/lido-dot-ksm/blob/130bdc416933cb57ff5bf279e74d3f48decf224e/contracts/Ledger.sol"><code>130bdc416933cb57ff5bf279e74d3f48decf224e</code></a> | November 24, 2021 | <code>contracts/Ledger.sol</code><br><code>contracts/Lido.sol</code><br><code>contracts/OracleMaster.sol</code><br><code>interfaces/ILido.sol</code> |
| <a href="https://github.com/mixbytes/lido-dot-ksm/blob/30b1f028f7e73075845c07f69c70c1cd0926055b/contracts/AuthManager.sol"><code>30b1f028f7e73075845c07f69c70c1cd0926055b</code></a> | January 19, 2022 | <code>contracts/AuthManager.sol</code><br><code>contracts/Controller.sol</code><br><code>contracts/Ledger.sol</code><br><code>contracts/Lido.sol</code><br><code>contracts/OracleMaster.sol</code><br><code>contracts/Oracle.sol</code><br><code>contracts/stKSM.sol</code><br><code>contracts/utils/LedgerUtils.sol</code><br><code>contracts/utils/ReportUtils.sol</code><br><code>interfaces/IController.sol</code><br><code>interfaces/ILedger.sol</code><br><code>interfaces/ILido.sol</code><br><code>interfaces/IOracleMaster.sol</code><br><code>interfaces/IOracle.sol</code><br><code>interfaces/IRelayEncoder.sol</code><br><code>interfaces/IXcmTransactor.sol</code><br><code>interfaces/IxTokens.sol</code><br><code>interfaces/Types.sol</code> |
| <a href="https://github.com/mixbytes/lido-dot-ksm/blob/da1accb85e028b0d5e1e5ed1c10622e852d9b43b/contracts/Lido.sol"><code>da1accb85e028b0d5e1e5ed1c10622e852d9b43b</code></a> | January 23, 2022 | <code>contracts/Lido.sol</code><br><code>contracts/LedgerFactory.sol</code><br><code>contracts/Withdrawal.sol</code><br><code>contracts/wstKSM.sol</code><br><code>contracts/proxy/LedgerBeacon.sol</code><br><code>contracts/proxy/LedgerProxy.sol</code><br><code>contracts/utils/WithdrawalQueue.sol</code><br><code>interfaces/IWithdrawal.sol</code><br><code>interfaces/ILedgerFactory.sol</code><br><code>interfaces/IvKSM.sol</code> |
| <a href="https://github.com/mixbytes/lido-dot-ksm/blob/2f2725faa0bc371e4d1ddfceacd8c45d8f0905f8/contracts/Controller.sol"><code>2f2725faa0bc371e4d1ddfceacd8c45d8f0905f8</code></a> | February 9, 2022 | <code>contracts/Controller.sol</code><br><code>contracts/Ledger.sol</code><br><code>contracts/Lido.sol</code><br><code>contracts/OracleMaster.sol</code><br><code>contracts/Oracle.sol</code><br><code>contracts/stKSM.sol</code><br><code>interfaces/IController.sol</code><br><code>interfaces/ILedger.sol</code><br><code>interfaces/ILido.sol</code><br><code>interfaces/IOracleMaster.sol</code><br><code>interfaces/IxTokens.sol</code><br><code>interfaces/Types.sol</code><br><code>contracts/LedgerFactory.sol</code><br><code>contracts/Withdrawal.sol</code><br><code>contracts/utils/WithdrawalQueue.sol</code><br><code>interfaces/ILedgerFactory.sol</code> |

## Lido for Polygon Smart Contracts Security Audit Report

- Report: [oxorio-lido-polygon-2022-03.md](<reports/oxorio-lido-polygon-2022-03.md>)
- Auditor: Oxorio
- Date: 2022-03-10
- Description: Oxorio audit of the Lido on Polygon v1 Solidity contracts (stMATIC, NodeOperatorRegistry, PoLidoNFT, validator proxies, state tunnels) across six revisions plus six follow-up fix commits. All Critical and Major findings are reported fixed by the final commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Shard-Labs/PoLido"><code>Shard-Labs/PoLido</code></a>

_Commit dates unavailable: 12 revision(s) have no timestamp._

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Shard-Labs/PoLido/tree/05bff82670a76eb2ccf1c66d5cb242bbb375d40d/contracts"><code>05bff82670a76eb2ccf1c66d5cb242bbb375d40d</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/431300f0ebcad04376c2a90609519eb2ba410b70/contracts"><code>431300f0ebcad04376c2a90609519eb2ba410b70</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/0f50eebbc3d36a77d0b166963427c576fd5a3765/contracts"><code>0f50eebbc3d36a77d0b166963427c576fd5a3765</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/bda8645bff4916a12d21fff38df8379e036724fd/contracts"><code>bda8645bff4916a12d21fff38df8379e036724fd</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/511da0d53549e29145689f09a6666d3bd3c6c224/contracts"><code>511da0d53549e29145689f09a6666d3bd3c6c224</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/6e2ac6a5b93cecfcbd77f2a0c4e5021e30533741/contracts"><code>6e2ac6a5b93cecfcbd77f2a0c4e5021e30533741</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/0b1ce58cce24cbc6d5b5ad48cde2c765ba2e544a/contracts"><code>0b1ce58cce24cbc6d5b5ad48cde2c765ba2e544a</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/f4e7f53ac6b3a38197f6153b3b3e1b23f4f074cd/contracts"><code>f4e7f53ac6b3a38197f6153b3b3e1b23f4f074cd</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/ea33825882c188943d3f85b552e33322842406e2/contracts"><code>ea33825882c188943d3f85b552e33322842406e2</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/c383ab54802816d7a0ba516728d269c9028a35e4/contracts"><code>c383ab54802816d7a0ba516728d269c9028a35e4</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/2f4d94b116ba4a160c1c007a8e3870c3ad8aba1e/contracts"><code>2f4d94b116ba4a160c1c007a8e3870c3ad8aba1e</code></a> | — | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/Shard-Labs/PoLido/tree/5be86d9700201397b2fcff13daaaf9549cfe0272/contracts"><code>5be86d9700201397b2fcff13daaaf9549cfe0272</code></a> | — | <code>contracts</code> (recursive directory) |

## Lido On Polygon Smart Contracts Security Audit Report for PR#67

- Report: [oxorio-lido-polygon-pr67-2022-04.md](<reports/oxorio-lido-polygon-pr67-2022-04.md>)
- Auditor: Oxorio
- Date: 2022-04-25
- Description: Oxorio review of the fixes introduced in PoLido PR#67 (stMATIC NFT amount in total pooled MATIC, pending buffered tokens calculation, getMaticFromTokenId). One Major out-of-gas issue in StMATIC was found and reported fixed in PR#69.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Shard-Labs/PoLido"><code>Shard-Labs/PoLido</code></a>

_Commit dates unavailable: 2 revision(s) have no timestamp._

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Shard-Labs/PoLido/blob/b992dc60ccb638227022e912fab3face9097fc41/contracts/StMATIC.sol"><code>b992dc60ccb638227022e912fab3face9097fc41</code></a> | — | <code>contracts/StMATIC.sol</code><br><code>contracts/ValidatorProxy.sol</code> |
| <a href="https://github.com/Shard-Labs/PoLido/blob/1d8e4696d9a225f9079bcaff1cb8a60c8eff8131/contracts/StMATIC.sol"><code>1d8e4696d9a225f9079bcaff1cb8a60c8eff8131</code></a> | — | <code>contracts/StMATIC.sol</code> |

## Lido On Polygon Smart Contracts Security Audit Report for PR#69

- Report: [oxorio-lido-polygon-pr69-2022-04.md](<reports/oxorio-lido-polygon-pr69-2022-04.md>)
- Auditor: Oxorio
- Date: 2022-04-25
- Description: Oxorio review of the changes made in PoLido PR#69 to PoLidoNFT.sol and StMATIC.sol (owner token bookkeeping on burn). Only informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Shard-Labs/PoLido"><code>Shard-Labs/PoLido</code></a>

_Commit dates unavailable: 1 revision(s) have no timestamp._

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Shard-Labs/PoLido/blob/1d8e4696d9a225f9079bcaff1cb8a60c8eff8131/contracts/PoLidoNFT.sol"><code>1d8e4696d9a225f9079bcaff1cb8a60c8eff8131</code></a> | — | <code>contracts/PoLidoNFT.sol</code><br><code>contracts/StMATIC.sol</code> |

## Lido Protocol Security Audit Report

- Report: [mixbytes-lido-protocol-2022-05.md](<reports/mixbytes-lido-protocol-2022-05.md>)
- Auditor: MixBytes
- Date: 2022-05-24
- Description: Audit of the Lido core protocol contracts implementing LIP-6 to LIP-15 (in-protocol coverage, composite oracle receiver, execution layer rewards vault, stake limiting and others). Covers the initial commit, a fix re-audit, an additional stake limit audit and the merge-ready final commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/blob/801d3e854efb33ff33a59fe51187e187047a6be2/contracts/0.4.24/nos/NodeOperatorsRegistry.sol"><code>801d3e854efb33ff33a59fe51187e187047a6be2</code></a> | January 31, 2022 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/oracle/ReportUtils.sol</code><br><code>contracts/0.4.24/oracle/LidoOracle.sol</code><br><code>contracts/0.4.24/lib/MemUtils.sol</code><br><code>contracts/0.4.24/lib/Pausable.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/lib/ECDSA.sol</code><br><code>contracts/0.8.9/CompositePostRebaseBeaconReceiver.sol</code><br><code>contracts/0.8.9/OrderedCallbacksArray.sol</code><br><code>contracts/0.8.9/SelfOwnedStETHBurner.sol</code><br><code>contracts/0.8.9/LidoMevTxFeeVault.sol</code> |
| <a href="https://github.com/lidofinance/core/blob/b1fd2dc424567f206ea690e1a708f4584fe5231f/contracts/0.4.24/nos/NodeOperatorsRegistry.sol"><code>b1fd2dc424567f206ea690e1a708f4584fe5231f</code></a> | February 28, 2022 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/oracle/LidoOracle.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/CompositePostRebaseBeaconReceiver.sol</code><br><code>contracts/0.8.9/OrderedCallbacksArray.sol</code><br><code>contracts/0.8.9/SelfOwnedStETHBurner.sol</code><br><code>contracts/0.8.9/LidoMevTxFeeVault.sol</code> |
| <a href="https://github.com/lidofinance/core/blob/2c54f043c22cd8a23e8b8407ba7abff2c0f681ba/contracts/0.4.24/Lido.sol"><code>2c54f043c22cd8a23e8b8407ba7abff2c0f681ba</code></a> | April 21, 2022 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code> |
| <a href="https://github.com/lidofinance/core/blob/08436ce13d67501fa723169c1dc69fe47b90cde4/contracts/0.4.24/nos/NodeOperatorsRegistry.sol"><code>08436ce13d67501fa723169c1dc69fe47b90cde4</code></a> | May 19, 2022 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/oracle/ReportUtils.sol</code><br><code>contracts/0.4.24/oracle/LidoOracle.sol</code><br><code>contracts/0.4.24/lib/MemUtils.sol</code><br><code>contracts/0.4.24/lib/Pausable.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/lib/ECDSA.sol</code><br><code>contracts/0.8.9/CompositePostRebaseBeaconReceiver.sol</code><br><code>contracts/0.8.9/OrderedCallbacksArray.sol</code><br><code>contracts/0.8.9/SelfOwnedStETHBurner.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code> |

## Jumpgate Smart Contracts Security Audit Report

- Report: [oxorio-lido-jumpgate-2022-05.md](<reports/oxorio-lido-jumpgate-2022-05.md>)
- Auditor: Oxorio
- Date: 2022-05-04
- Description: Audit of Jumpgate, a contract that transfers tokens to a predefined recipient on another chain via the Wormhole Token Bridge, and its AssetRecoverer base. Covers the audited commit and the commit with fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/jumpgates"><code>lidofinance/jumpgates</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/jumpgates/commit/0802ae168c81c9a4aa32a1b3f1ac0099cd090428"><code>0802ae168c81c9a4aa32a1b3f1ac0099cd090428</code></a> | April 11, 2022 | <code>contracts/AssetRecoverer.sol</code><br><code>contracts/Jumpgate.sol</code> |
| <a href="https://github.com/lidofinance/jumpgates/commit/40f7e708b585238025abd5844a428f231bf3b464"><code>40f7e708b585238025abd5844a428f231bf3b464</code></a> | April 28, 2022 | <code>contracts/AssetRecoverer.sol</code><br><code>contracts/Jumpgate.sol</code> |

## Lido Two-Phase Voting Security Audit Report

- Report: [mixbytes-lido-two-phase-voting-2022-06.md](<reports/mixbytes-lido-two-phase-voting-2022-06.md>)
- Auditor: MixBytes
- Date: 2022-06-20
- Description: Audit of Lido&#x27;s Aragon Voting contract extended with an objection phase to mitigate last-moment voting. Covers the initial commit, a re-audit of the fixes and the final commit with all fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/aragon-apps"><code>lidofinance/aragon-apps</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/aragon-apps/blob/7e5cd1961697a1bc514bfebdeab08a296e51d700/apps/voting/contracts/Voting.sol"><code>7e5cd1961697a1bc514bfebdeab08a296e51d700</code></a> | May 25, 2022 | <code>apps/voting/contracts/Voting.sol</code> |
| <a href="https://github.com/lidofinance/aragon-apps/blob/32d56a7490702d303be1e09b4e24b767e83751c3/apps/voting/contracts/Voting.sol"><code>32d56a7490702d303be1e09b4e24b767e83751c3</code></a> | June 3, 2022 | <code>apps/voting/contracts/Voting.sol</code> |
| <a href="https://github.com/lidofinance/aragon-apps/blob/4f7646fbc90ac31fada5ed9e95669fc4aecbbc1c/apps/voting/contracts/Voting.sol"><code>4f7646fbc90ac31fada5ed9e95669fc4aecbbc1c</code></a> | June 7, 2022 | <code>apps/voting/contracts/Voting.sol</code> |

## Lido L2 Smart Contracts Security Audit Report

- Report: [oxorio-lido-l2-2022-07.md](<reports/oxorio-lido-l2-2022-07.md>)
- Auditor: Oxorio
- Date: 2022-07-21
- Description: Oxorio audit of the Lido L2 ERC20 token bridges for Arbitrum and Optimism (gateways, bridges, bridged token, ossifiable proxy and bridging manager) in lidofinance/lido-l2, with findings located at commit 83ad656 and the audited commit 082e7eb. One Critical finding was acknowledged and one Major finding was fixed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/lido-l2"><code>lidofinance/lido-l2</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/lido-l2/blob/83ad65669c25dfa76e793f46b2e54f12c8fee0af/contracts/BridgeableTokens.sol"><code>83ad65669c25dfa76e793f46b2e54f12c8fee0af</code></a> | June 15, 2022 | <code>contracts/BridgeableTokens.sol</code><br><code>contracts/BridgingManager.sol</code><br><code>contracts/token/ERC20Core.sol</code><br><code>contracts/token/ERC20Metadata.sol</code><br><code>contracts/token/ERC20Bridged.sol</code><br><code>contracts/proxy/OssifiableProxy.sol</code><br><code>contracts/optimism/CrossDomainEnabled.sol</code><br><code>contracts/optimism/L1ERC20TokenBridge.sol</code><br><code>contracts/optimism/L2ERC20TokenBridge.sol</code><br><code>contracts/arbitrum/InterchainERC20TokenGateway.sol</code><br><code>contracts/arbitrum/L1CrossDomainEnabled.sol</code><br><code>contracts/arbitrum/L1ERC20TokenGateway.sol</code><br><code>contracts/arbitrum/L2CrossDomainEnabled.sol</code><br><code>contracts/arbitrum/L2ERC20TokenGateway.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2/blob/ac3d5a28292a1816b90936a822bf424fcf892228/contracts/BridgeableTokens.sol"><code>ac3d5a28292a1816b90936a822bf424fcf892228</code></a> | June 26, 2022 | <code>contracts/BridgeableTokens.sol</code><br><code>contracts/BridgingManager.sol</code><br><code>contracts/token/ERC20Core.sol</code><br><code>contracts/token/ERC20Metadata.sol</code><br><code>contracts/token/ERC20Bridged.sol</code><br><code>contracts/proxy/OssifiableProxy.sol</code><br><code>contracts/optimism/CrossDomainEnabled.sol</code><br><code>contracts/optimism/L1ERC20TokenBridge.sol</code><br><code>contracts/optimism/L2ERC20TokenBridge.sol</code><br><code>contracts/arbitrum/InterchainERC20TokenGateway.sol</code><br><code>contracts/arbitrum/L1CrossDomainEnabled.sol</code><br><code>contracts/arbitrum/L1ERC20TokenGateway.sol</code><br><code>contracts/arbitrum/L2CrossDomainEnabled.sol</code><br><code>contracts/arbitrum/L2ERC20TokenGateway.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2/blob/6e243708bf2c46a3bea6d56f281b674e022d9575/contracts/proxy/OssifiableProxy.sol"><code>6e243708bf2c46a3bea6d56f281b674e022d9575</code></a> | June 26, 2022 | <code>contracts/proxy/OssifiableProxy.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2/blob/65c6d9844b486cb9e2dbd4f361bf8cb94a46a292/contracts/arbitrum/L1CrossDomainEnabled.sol"><code>65c6d9844b486cb9e2dbd4f361bf8cb94a46a292</code></a> | June 27, 2022 | <code>contracts/arbitrum/L1CrossDomainEnabled.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2/blob/2d638cd0fac64c229adecf84594288e70d7e4c59/contracts/arbitrum/L1CrossDomainEnabled.sol"><code>2d638cd0fac64c229adecf84594288e70d7e4c59</code></a> | June 27, 2022 | <code>contracts/arbitrum/L1CrossDomainEnabled.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2/blob/451d3ad4e3c66e24fe71fa52aa6b7ebed45179c7/contracts/token/ERC20Core.sol"><code>451d3ad4e3c66e24fe71fa52aa6b7ebed45179c7</code></a> | June 28, 2022 | <code>contracts/token/ERC20Core.sol</code><br><code>contracts/token/ERC20Bridged.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2/blob/082e7eb59de63bd376b30886568813408d04f00b/contracts/BridgeableTokens.sol"><code>082e7eb59de63bd376b30886568813408d04f00b</code></a> | July 6, 2022 | <code>contracts/BridgeableTokens.sol</code><br><code>contracts/BridgingManager.sol</code><br><code>contracts/token/ERC20Core.sol</code><br><code>contracts/token/ERC20Metadata.sol</code><br><code>contracts/token/ERC20Bridged.sol</code><br><code>contracts/proxy/OssifiableProxy.sol</code><br><code>contracts/optimism/CrossDomainEnabled.sol</code><br><code>contracts/optimism/L1ERC20TokenBridge.sol</code><br><code>contracts/optimism/L2ERC20TokenBridge.sol</code><br><code>contracts/arbitrum/InterchainERC20TokenGateway.sol</code><br><code>contracts/arbitrum/L1CrossDomainEnabled.sol</code><br><code>contracts/arbitrum/L1ERC20TokenGateway.sol</code><br><code>contracts/arbitrum/L2CrossDomainEnabled.sol</code><br><code>contracts/arbitrum/L2ERC20TokenGateway.sol</code> |

## Code Assessment of the Lido Smart Contracts

- Report: [chainsecurity-lido-smart-contracts-2022-08.md](<reports/chainsecurity-lido-smart-contracts-2022-08.md>)
- Auditor: ChainSecurity
- Date: 2022-08-23
- Description: Code assessment of the merge-ready Lido core contracts (Lido, StETH, WstETH, NodeOperatorsRegistry, LidoOracle, DepositSecurityModule, execution layer rewards vault, burner and helper libraries) at one commit. Imported libraries and contracts such as Aragon and BytesLib were excluded.
- Code the report does not list: excluded by the report
- Third-party dependencies: the report says they were not reviewed

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/blob/08436ce13d67501fa723169c1dc69fe47b90cde4/contracts/0.4.24/lib/MemUtils.sol"><code>08436ce13d67501fa723169c1dc69fe47b90cde4</code></a> | May 19, 2022 | <code>contracts/0.4.24/lib/MemUtils.sol</code><br><code>contracts/0.4.24/lib/Pausable.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LidoOracle.sol</code><br><code>contracts/0.4.24/oracle/ReportUtils.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/CompositePostRebaseBeaconReceiver.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/lib/ECDSA.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/OrderedCallbacksArray.sol</code><br><code>contracts/0.8.9/SelfOwnedStETHBurner.sol</code> |

## Governance Crosschain Bridges Smart Contracts Security Audit Report

- Report: [oxorio-lido-governance-crosschain-bridges-2022-08.md](<reports/oxorio-lido-governance-crosschain-bridges-2022-08.md>)
- Auditor: Oxorio
- Date: 2022-08-15
- Description: Oxorio audit of the Optimism and Arbitrum governance bridge executors that Lido governance uses to execute proposals on L2 networks, in lidofinance/governance-crosschain-bridges at commit 8fa25b0. No Critical or Major issues were found.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/governance-crosschain-bridges"><code>lidofinance/governance-crosschain-bridges</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/governance-crosschain-bridges/blob/8fa25b0080dd3dcc2390313631aea6796a12c9d8/contracts/bridges/OptimismBridgeExecutor.sol"><code>8fa25b0080dd3dcc2390313631aea6796a12c9d8</code></a> | July 20, 2022 | <code>contracts/bridges/OptimismBridgeExecutor.sol</code><br><code>contracts/bridges/ArbitrumBridgeExecutor.sol</code><br><code>contracts/dependencies/arbitrum/AddressAliasHelper.sol</code><br><code>contracts/bridges/L2BridgeExecutor.sol</code><br><code>contracts/bridges/BridgeExecutorBase.sol</code> |

## Lido On Polygon Smart Contracts Security Audit Report

- Report: [oxorio-lido-polygon-v2-2022-08.md](<reports/oxorio-lido-polygon-v2-2022-08.md>)
- Auditor: Oxorio
- Date: 2022-08-03
- Description: Oxorio audit of the Lido on Polygon V2 contracts (StMATIC, NodeOperatorRegistry, PoLidoNFT and the state-transfer tunnel and rate provider contracts) ahead of the V1 to V2 upgrade. No Critical or Major issues were found; warnings and informational findings were fixed or acknowledged in follow-up commits.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/polygon-contracts"><code>lidofinance/polygon-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/polygon-contracts/blob/6b18e23ae258ff0aa84aecb82d8498f3c52f29e4/contracts/StMATIC.sol"><code>6b18e23ae258ff0aa84aecb82d8498f3c52f29e4</code></a> | March 24, 2022 | <code>contracts/StMATIC.sol</code><br><code>contracts/NodeOperatorRegistry.sol</code><br><code>contracts/PoLidoNFT.sol</code><br><code>contracts/state-transfer/FxStateChildTunnel.sol</code><br><code>contracts/state-transfer/FxStateRootTunnel.sol</code><br><code>contracts/state-transfer/RateProvider.sol</code> |
| <a href="https://github.com/lidofinance/polygon-contracts/blob/7b65c37418cc69fd87992cfcd6c1069c4a8ca795/contracts/StMATIC.sol"><code>7b65c37418cc69fd87992cfcd6c1069c4a8ca795</code></a> | May 12, 2022 | <code>contracts/StMATIC.sol</code><br><code>contracts/PoLidoNFT.sol</code> |
| <a href="https://github.com/lidofinance/polygon-contracts/blob/11fb38e1ea85df1d7f36e0936d2f1808b7a3c523/contracts/StMATIC.sol"><code>11fb38e1ea85df1d7f36e0936d2f1808b7a3c523</code></a> | June 14, 2022 | <code>contracts/StMATIC.sol</code><br><code>contracts/NodeOperatorRegistry.sol</code><br><code>contracts/PoLidoNFT.sol</code> |
| <a href="https://github.com/lidofinance/polygon-contracts/blob/aff866a2c72d4c7daa8cf3eaa48d30a86867f202/contracts/StMATIC.sol"><code>aff866a2c72d4c7daa8cf3eaa48d30a86867f202</code></a> | July 10, 2022 | <code>contracts/StMATIC.sol</code><br><code>contracts/NodeOperatorRegistry.sol</code> |

## Easy Track

- Report: [statemind-lido-easy-track-payment-processor-limits-2022-09.md](<reports/statemind-lido-easy-track-payment-processor-limits-2022-09.md>)
- Auditor: Statemind
- Description: Audit of the Lido Easy Track contracts in lidofinance/easy-track, including the new allowed-recipients registry, limits checker and top-up factories. One high-severity finding (motion griefing through same-block objections) was acknowledged and left unfixed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/22c955540e6b9fb5cb46b2ea40bebf367d38eb24"><code>22c955540e6b9fb5cb46b2ea40bebf367d38eb24</code></a> | September 21, 2022 | <code>contracts/EVMScriptFactories/AddAllowedRecipient.sol</code><br><code>contracts/EVMScriptFactories/AddRewardProgram.sol</code><br><code>contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol</code><br><code>contracts/EVMScriptFactories/RemoveAllowedRecipient.sol</code><br><code>contracts/EVMScriptFactories/RemoveRewardProgram.sol</code><br><code>contracts/EVMScriptFactories/TopUpAllowedRecipients.sol</code><br><code>contracts/EVMScriptFactories/TopUpLegoProgram.sol</code><br><code>contracts/EVMScriptFactories/TopUpRewardPrograms.sol</code><br><code>contracts/interfaces/IBokkyPooBahsDateTimeContract.sol</code><br><code>contracts/interfaces/IEVMScriptExecutor.sol</code><br><code>contracts/interfaces/IEVMScriptFactory.sol</code><br><code>contracts/interfaces/IFinance.sol</code><br><code>contracts/libraries/BytesUtils.sol</code><br><code>contracts/libraries/EVMScriptCreator.sol</code><br><code>contracts/libraries/EVMScriptPermissions.sol</code><br><code>contracts/AllowedRecipientsRegistry.sol</code><br><code>contracts/EVMScriptExecutor.sol</code><br><code>contracts/EVMScriptFactoriesRegistry.sol</code><br><code>contracts/EasyTrack.sol</code><br><code>contracts/LimitsChecker.sol</code><br><code>contracts/MotionSettings.sol</code><br><code>contracts/RewardProgramsRegistry.sol</code><br><code>contracts/TrustedCaller.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/cf5e7887b60a3043f92f6cc0c25b5b4034431556"><code>cf5e7887b60a3043f92f6cc0c25b5b4034431556</code></a> | November 21, 2022 | <code>contracts/EVMScriptFactories/AddAllowedRecipient.sol</code><br><code>contracts/EVMScriptFactories/AddRewardProgram.sol</code><br><code>contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol</code><br><code>contracts/EVMScriptFactories/RemoveAllowedRecipient.sol</code><br><code>contracts/EVMScriptFactories/RemoveRewardProgram.sol</code><br><code>contracts/EVMScriptFactories/TopUpAllowedRecipients.sol</code><br><code>contracts/EVMScriptFactories/TopUpLegoProgram.sol</code><br><code>contracts/EVMScriptFactories/TopUpRewardPrograms.sol</code><br><code>contracts/interfaces/IBokkyPooBahsDateTimeContract.sol</code><br><code>contracts/interfaces/IEVMScriptExecutor.sol</code><br><code>contracts/interfaces/IEVMScriptFactory.sol</code><br><code>contracts/interfaces/IFinance.sol</code><br><code>contracts/libraries/BytesUtils.sol</code><br><code>contracts/libraries/EVMScriptCreator.sol</code><br><code>contracts/libraries/EVMScriptPermissions.sol</code><br><code>contracts/AllowedRecipientsRegistry.sol</code><br><code>contracts/EVMScriptExecutor.sol</code><br><code>contracts/EVMScriptFactoriesRegistry.sol</code><br><code>contracts/EasyTrack.sol</code><br><code>contracts/LimitsChecker.sol</code><br><code>contracts/MotionSettings.sol</code><br><code>contracts/RewardProgramsRegistry.sol</code><br><code>contracts/TrustedCaller.sol</code> |

## Insurance Fund

- Report: [statemind-lido-insurance-fund-2022-09.md](<reports/statemind-lido-insurance-fund-2022-09.md>)
- Auditor: Statemind
- Description: Audit of the Lido Insurance Fund contract, a vault that stores funds allocated for self-insurance and lets the owner transfer ether and tokens out. Covers the initial commit and the final commit with fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/insurance-fund"><code>lidofinance/insurance-fund</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/insurance-fund/commit/e2aadf7b548a69860a3f535faaf7170712466463"><code>e2aadf7b548a69860a3f535faaf7170712466463</code></a> | September 12, 2022 | <code>contracts/InsuranceFund.sol</code> |
| <a href="https://github.com/lidofinance/insurance-fund/commit/625d384f12c3df791085ecc2d15535e2121224d5"><code>625d384f12c3df791085ecc2d15535e2121224d5</code></a> | September 16, 2022 | <code>contracts/InsuranceFund.sol</code> |

## MEV-Boost relay allowlist

- Report: [statemind-lido-mev-boost-relay-allowlist-2022-09.md](<reports/statemind-lido-mev-boost-relay-allowlist-2022-09.md>)
- Auditor: Statemind
- Description: Audit of the on-chain MEV-Boost relay allowed list that Lido node operators use as the source of truth for permitted relays. Covers the initial commit and the commit with fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/mev-boost-relay-allowed-list"><code>lidofinance/mev-boost-relay-allowed-list</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/mev-boost-relay-allowed-list/commit/26ec6791c2466e784a894b8867db71d8de620745"><code>26ec6791c2466e784a894b8867db71d8de620745</code></a> | September 8, 2022 | <code>contracts/MEVBoostRelayAllowedList.vy</code> |
| <a href="https://github.com/lidofinance/mev-boost-relay-allowed-list/commit/912f4143387ab04a7042b4887df67d3eecc97179"><code>912f4143387ab04a7042b4887df67d3eecc97179</code></a> | September 12, 2022 | <code>contracts/MEVBoostRelayAllowedList.vy</code> |

## TRP vesting escrow

- Report: [statemind-lido-trp-vesting-escrow-2023-01.md](<reports/statemind-lido-trp-vesting-escrow-2023-01.md>)
- Auditor: Statemind
- Description: Audit of the token reward program (TRP) vesting escrow contracts for on-chain distribution and vesting of LDO rewards to Lido DAO contributors: the escrow, its factory and the voting adapter. Covers the initial commit and the final commit with fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/lido-vesting-escrow"><code>lidofinance/lido-vesting-escrow</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/lido-vesting-escrow/commit/dfe7bde8911382525819048b3beda524b2c3a3bf"><code>dfe7bde8911382525819048b3beda524b2c3a3bf</code></a> | January 25, 2023 | <code>contracts/VestingEscrow.vy</code><br><code>contracts/VestingEscrowFactory.vy</code><br><code>contracts/VotingAdapter.vy</code> |
| <a href="https://github.com/lidofinance/lido-vesting-escrow/commit/69dd13adcd9c5a88da8c134b221209ccded04121"><code>69dd13adcd9c5a88da8c134b221209ccded04121</code></a> | January 31, 2023 | <code>contracts/VestingEscrow.vy</code><br><code>contracts/VestingEscrowFactory.vy</code><br><code>contracts/VotingAdapter.vy</code> |

## Code Assessment of the Staking Router Smart Contracts

- Report: [chainsecurity-lido-staking-router-2023-02.md](<reports/chainsecurity-lido-staking-router-2023-02.md>)
- Auditor: ChainSecurity
- Date: 2023-02-03
- Description: Security assessment of the Lido Staking Router modularization: StakingRouter, NodeOperatorsRegistry, Lido, DepositSecurityModule, the allocation strategy and supporting libraries, reviewed over four code versions.
- Code the report does not list: excluded by the report
- Third-party dependencies: the report says they were not reviewed

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/64661e9e4b93452c6736bfc8d728bed924fe8c40"><code>64661e9e4b93452c6736bfc8d728bed924fe8c40</code></a> | January 3, 2023 | <code>contracts/0.4.24/lib/BytesLib.sol</code><br><code>contracts/0.4.24/lib/Math64.sol</code><br><code>contracts/0.4.24/lib/Pausable.sol</code><br><code>contracts/0.4.24/lib/SigningKeysStats.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/601161106a8c9832c966deb9dc5773b075ed766b"><code>601161106a8c9832c966deb9dc5773b075ed766b</code></a> | January 23, 2023 | <code>contracts/0.4.24/lib/BytesLib.sol</code><br><code>contracts/0.4.24/lib/Math64.sol</code><br><code>contracts/0.4.24/lib/Pausable.sol</code><br><code>contracts/0.4.24/lib/SigningKeysStats.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/9d1179834c720fd65e05411f384e2dcdd969a4c5"><code>9d1179834c720fd65e05411f384e2dcdd969a4c5</code></a> | January 30, 2023 | <code>contracts/0.4.24/lib/BytesLib.sol</code><br><code>contracts/0.4.24/lib/Math64.sol</code><br><code>contracts/0.4.24/lib/Pausable.sol</code><br><code>contracts/0.4.24/lib/SigningKeysStats.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/d820fddb0b298088db2a4d76fbc6007fdada908d"><code>d820fddb0b298088db2a4d76fbc6007fdada908d</code></a> | February 2, 2023 | <code>contracts/0.4.24/lib/BytesLib.sol</code><br><code>contracts/0.4.24/lib/Math64.sol</code><br><code>contracts/0.4.24/lib/Pausable.sol</code><br><code>contracts/0.4.24/lib/SigningKeysStats.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code> |

## Lido on Polygon Smart Contracts Audit Report (requestWithdraw fix)

- Report: [oxorio-lido-polygon-requestwithdraw-fix-2023-03.md](<reports/oxorio-lido-polygon-requestwithdraw-fix-2023-03.md>)
- Auditor: Oxorio
- Date: 2023-03-24
- Description: Oxorio review of the changes to StMATIC.sol made in two pull requests fixing the requestWithdraw bug and adding a recovery function. One Critical finding was raised and closed as no issue after the recovery plan was clarified.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/polygon-contracts"><code>lidofinance/polygon-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/polygon-contracts/blob/bebae1646de149b89d85888f6f15eb340fbf007a/contracts/StMATIC.sol"><code>bebae1646de149b89d85888f6f15eb340fbf007a</code></a> | March 9, 2023 | <code>contracts/StMATIC.sol</code> |
| <a href="https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol"><code>da2e7ee19ab8552ed278f9e3a3a25be57b8068cc</code></a> | March 10, 2023 | <code>contracts/StMATIC.sol</code> |

## Lido V2 Smart Contract Security Analysis Report and Formal Verification Properties

- Report: [certora-lido-v2-2023-04.md](<reports/certora-lido-v2-2023-04.md>)
- Auditor: Certora
- Date: 2023-04-27
- Description: Manual review and formal verification of the Lido V2 on-chain contracts (withdrawals, Staking Router, oracles) across the beta2, beta3 and rc2 commits. Selected off-chain oracle Python sources were also reviewed for their interaction with the contracts.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/e57517730c3e11a41e9cbc32ce018726722335b7"><code>e57517730c3e11a41e9cbc32ce018726722335b7</code></a> | February 21, 2023 | <code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.6.12/interfaces/IStETH.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/interfaces/IStakingModule.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/WithdrawalQueueERC721.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/common/interfaces/IEIP712StETH.sol</code><br><code>contracts/common/interfaces/ILidoLocator.sol</code><br><code>contracts/common/interfaces/IBurner.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/2bce10d4f0cb10cde11bead4719a5bcde76b93f9"><code>2bce10d4f0cb10cde11bead4719a5bcde76b93f9</code></a> | March 13, 2023 | <code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.6.12/interfaces/IStETH.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/interfaces/IStakingModule.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/WithdrawalQueueERC721.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/common/interfaces/IEIP712StETH.sol</code><br><code>contracts/common/interfaces/ILidoLocator.sol</code><br><code>contracts/common/interfaces/IBurner.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/common/lib/SignatureUtils.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/e45c4d6fb8120fd29426b8d969c19d8a798ca974"><code>e45c4d6fb8120fd29426b8d969c19d8a798ca974</code></a> | April 13, 2023 | <code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.6.12/interfaces/IStETH.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/interfaces/IStakingModule.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/WithdrawalQueueERC721.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/common/interfaces/IEIP712StETH.sol</code><br><code>contracts/common/interfaces/ILidoLocator.sol</code><br><code>contracts/common/interfaces/IBurner.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/common/lib/SignatureUtils.sol</code> |

### Repository: <a href="https://github.com/lidofinance/lido-oracle"><code>lidofinance/lido-oracle</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/lido-oracle/commit/833bf9486067b6e2cad37ec228549c35f2815891"><code>833bf9486067b6e2cad37ec228549c35f2815891</code></a> | April 10, 2023 | <code>src/services/withdrawal.py</code> (other)<br><code>src/services/validator_state.py</code> (other)<br><code>src/services/bunker.py</code> (other)<br><code>src/services/prediction.py</code> (other)<br><code>src/services/safe_border.py</code> (other)<br><code>src/variables.py</code> (other)<br><code>src/providers/consensus/client.py</code> (other)<br><code>src/providers/consensus/typings.py</code> (other)<br><code>src/providers/keys/client.py</code> (other)<br><code>src/providers/keys/typings.py</code> (other)<br><code>src/providers/http_provider.py</code> (other)<br><code>src/modules/ejector/ejector.py</code> (other)<br><code>src/modules/ejector/typings.py</code> (other)<br><code>src/modules/ejector/data_encode.py</code> (other)<br><code>src/modules/submodules/oracle_module.py</code> (other)<br><code>src/modules/submodules/typings.py</code> (other)<br><code>src/modules/submodules/consensus.py</code> (other)<br><code>src/modules/submodules/exceptions.py</code> (other)<br><code>src/modules/accounting/extra_data.py</code> (other)<br><code>src/modules/accounting/typings.py</code> (other)<br><code>src/modules/accounting/accounting.py</code> (other)<br><code>src/metrics/prometheus/basic.py</code> (other)<br><code>src/metrics/logging.py</code> (other)<br><code>src/metrics/healthcheck_server.py</code> (other)<br><code>src/utils/validator_state.py</code> (other)<br><code>src/utils/events.py</code> (other)<br><code>src/utils/abi.py</code> (other)<br><code>src/utils/types.py</code> (other)<br><code>src/utils/slot.py</code> (other)<br><code>src/utils/dataclass.py</code> (other)<br><code>src/utils/blockstamp.py</code> (other)<br><code>src/typings.py</code> (other)<br><code>src/web3py/typings.py</code> (other)<br><code>src/web3py/extensions/keys_api.py</code> (other)<br><code>src/web3py/extensions/contracts.py</code> (other)<br><code>src/web3py/extensions/lido_validators.py</code> (other)<br><code>src/web3py/extensions/consensus.py</code> (other)<br><code>src/web3py/extensions/tx_utils.py</code> (other)<br><code>src/web3py/contract_tweak.py</code> (other)<br><code>src/web3py/middleware.py</code> (other)<br><code>src/constants.py</code> (other)<br><code>src/main.py</code> (other) |

## Smart Contract Audit Report for Lido V2

- Report: [hexens-lido-v2-2023-04.md](<reports/hexens-lido-v2-2023-04.md>)
- Auditor: Hexens
- Date: 2023-04-14
- Description: Full review of the Lido V2 upgrade (withdrawals and modular Staking Router), covering the protocol smart contracts and the new off-chain oracle. The final validated version is commit e45c4d6 of lido-dao.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/e57517730c3e11a41e9cbc32ce018726722335b7"><code>e57517730c3e11a41e9cbc32ce018726722335b7</code></a> | February 21, 2023 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/2bce10d4f0cb10cde11bead4719a5bcde76b93f9"><code>2bce10d4f0cb10cde11bead4719a5bcde76b93f9</code></a> | March 13, 2023 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/e45c4d6fb8120fd29426b8d969c19d8a798ca974"><code>e45c4d6fb8120fd29426b8d969c19d8a798ca974</code></a> | April 13, 2023 | <code>contracts</code> (recursive directory) |

### Repository: <a href="https://github.com/lidofinance/lido-oracle"><code>lidofinance/lido-oracle</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/lido-oracle/commit/20bc575f4fae7b3139b210b92f6d05a28215a9fb"><code>20bc575f4fae7b3139b210b92f6d05a28215a9fb</code></a> | March 1, 2023 | <code>src</code> (recursive directory) (other) |
| <a href="https://github.com/lidofinance/lido-oracle/commit/f3b314c31d9823f8c68b8ab3458f4c24a0eef004"><code>f3b314c31d9823f8c68b8ab3458f4c24a0eef004</code></a> | March 18, 2023 | <code>src</code> (recursive directory) (other) |

## Lido V2 Contest Report

- Report: [mixbytes-camp-lido-v2-contest-2023-04.md](<reports/mixbytes-camp-lido-v2-contest-2023-04.md>)
- Auditor: MixBytes Camp
- Description: Unified report of the MixBytes Camp audit contest on the Lido V2 contracts at commit e575177 (beta2). The contest had no re-audit stage for the sponsor&#x27;s fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/e57517730c3e11a41e9cbc32ce018726722335b7"><code>e57517730c3e11a41e9cbc32ce018726722335b7</code></a> | February 21, 2023 | <code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/WithdrawalQueueERC721.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code> |

## GateSeals

- Report: [statemind-lido-gateseals-2023-04.md](<reports/statemind-lido-gateseals-2023-04.md>)
- Auditor: Statemind
- Description: Audit of GateSeal, a one-time panic button that lets a designated committee pause a set of contracts for a limited duration, and its factory. Covers the initial commit, an intermediate revision in which a High finding was made, and the final commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/gate-seals"><code>lidofinance/gate-seals</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/gate-seals/commit/08a57c242f902a8a3bc526a851afc32e3f6b6275"><code>08a57c242f902a8a3bc526a851afc32e3f6b6275</code></a> | March 13, 2023 | <code>contracts/GateSealFactory.vy</code><br><code>contracts/GateSeal.vy</code> |
| <a href="https://github.com/lidofinance/gate-seals/commit/051593e74df01a4131c485b4fda52e691cd4b7d8"><code>051593e74df01a4131c485b4fda52e691cd4b7d8</code></a> | April 11, 2023 | <code>contracts/GateSeal.vy</code> |
| <a href="https://github.com/lidofinance/gate-seals/commit/7e9704d9f40cd17652480a15f2ca9519d6b532d2"><code>7e9704d9f40cd17652480a15f2ca9519d6b532d2</code></a> | April 19, 2023 | <code>contracts/GateSealFactory.vy</code><br><code>contracts/GateSeal.vy</code> |

## Lido V2

- Report: [statemind-lido-v2-2023-04.md](<reports/statemind-lido-v2-2023-04.md>)
- Auditor: Statemind
- Description: Audit of the Lido V2 codebase (withdrawals, Staking Router, oracles, NodeOperatorsRegistry and libraries) from initial commit 89ad4cc to the final reviewed commit e45c4d6.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/89ad4cc35407609081afb94df535d71b27bb44b7"><code>89ad4cc35407609081afb94df535d71b27bb44b7</code></a> | February 13, 2023 | <code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/WithdrawalRequestNFT.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/e57517730c3e11a41e9cbc32ce018726722335b7"><code>e57517730c3e11a41e9cbc32ce018726722335b7</code></a> | February 21, 2023 | <code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/e45c4d6fb8120fd29426b8d969c19d8a798ca974"><code>e45c4d6fb8120fd29426b8d969c19d8a798ca974</code></a> | April 13, 2023 | <code>contracts/common/lib/SignatureUtils.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/WithdrawalQueueERC721.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code> |

## Lido V2 On-Chain Audit Report

- Report: [oxorio-lido-v2-on-chain-2023-05.md](<reports/oxorio-lido-v2-on-chain-2023-05.md>)
- Auditor: Oxorio
- Date: 2023-05-10
- Description: Audit of the Lido V2 on-chain contracts (Lido, StETH, withdrawal queue, Staking Router, NodeOperatorsRegistry, oracles and supporting libraries) over five successive commits from beta2 to rc2.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/e57517730c3e11a41e9cbc32ce018726722335b7"><code>e57517730c3e11a41e9cbc32ce018726722335b7</code></a> | February 21, 2023 | <code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.6.12/interfaces/IStETH.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/interfaces/IStakingModule.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/WithdrawalQueueERC721.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/common/interfaces/IEIP712StETH.sol</code><br><code>contracts/common/interfaces/ILidoLocator.sol</code><br><code>contracts/common/interfaces/IBurner.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/2bce10d4f0cb10cde11bead4719a5bcde76b93f9"><code>2bce10d4f0cb10cde11bead4719a5bcde76b93f9</code></a> | March 13, 2023 | <code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.6.12/interfaces/IStETH.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/interfaces/IStakingModule.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/WithdrawalQueueERC721.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/common/interfaces/IEIP712StETH.sol</code><br><code>contracts/common/interfaces/ILidoLocator.sol</code><br><code>contracts/common/interfaces/IBurner.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/common/lib/SignatureUtils.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/ac06171909b752124069671e9676507c1f733a72"><code>ac06171909b752124069671e9676507c1f733a72</code></a> | March 23, 2023 | <code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.6.12/interfaces/IStETH.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/interfaces/IStakingModule.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/WithdrawalQueueERC721.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/common/interfaces/IEIP712StETH.sol</code><br><code>contracts/common/interfaces/ILidoLocator.sol</code><br><code>contracts/common/interfaces/IBurner.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/common/lib/SignatureUtils.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/feafec437669a131a9e3c33ca680618d490c4fef"><code>feafec437669a131a9e3c33ca680618d490c4fef</code></a> | April 4, 2023 | <code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.6.12/interfaces/IStETH.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/interfaces/IStakingModule.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/WithdrawalQueueERC721.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/common/interfaces/IEIP712StETH.sol</code><br><code>contracts/common/interfaces/ILidoLocator.sol</code><br><code>contracts/common/interfaces/IBurner.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/common/lib/SignatureUtils.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/e45c4d6fb8120fd29426b8d969c19d8a798ca974"><code>e45c4d6fb8120fd29426b8d969c19d8a798ca974</code></a> | April 13, 2023 | <code>contracts/0.4.24/lib/Packed64x4.sol</code><br><code>contracts/0.4.24/lib/SigningKeys.sol</code><br><code>contracts/0.4.24/lib/StakeLimitUtils.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.4.24/oracle/LegacyOracle.sol</code><br><code>contracts/0.4.24/utils/Pausable.sol</code><br><code>contracts/0.4.24/utils/Versioned.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.4.24/StETHPermit.sol</code><br><code>contracts/0.6.11/deposit_contract.sol</code><br><code>contracts/0.6.12/interfaces/IStETH.sol</code><br><code>contracts/0.6.12/WstETH.sol</code><br><code>contracts/0.8.9/interfaces/IStakingModule.sol</code><br><code>contracts/0.8.9/lib/Math.sol</code><br><code>contracts/0.8.9/lib/PositiveTokenRebaseLimiter.sol</code><br><code>contracts/0.8.9/lib/UnstructuredStorage.sol</code><br><code>contracts/0.8.9/lib/UnstructuredRefStorage.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/BaseOracle.sol</code><br><code>contracts/0.8.9/oracle/HashConsensus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/proxy/OssifiableProxy.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/utils/access/AccessControl.sol</code><br><code>contracts/0.8.9/utils/access/AccessControlEnumerable.sol</code><br><code>contracts/0.8.9/utils/PausableUntil.sol</code><br><code>contracts/0.8.9/utils/Versioned.sol</code><br><code>contracts/0.8.9/BeaconChainDepositor.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/EIP712StETH.sol</code><br><code>contracts/0.8.9/LidoExecutionLayerRewardsVault.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/OracleDaemonConfig.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/WithdrawalQueueERC721.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/WithdrawalQueueBase.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/common/interfaces/IEIP712StETH.sol</code><br><code>contracts/common/interfaces/ILidoLocator.sol</code><br><code>contracts/common/interfaces/IBurner.sol</code><br><code>contracts/common/lib/ECDSA.sol</code><br><code>contracts/common/lib/Math256.sol</code><br><code>contracts/common/lib/MemUtils.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/common/lib/SignatureUtils.sol</code> |

## Lido on Polygon v2

- Report: [statemind-lido-polygon-v2-2023-05.md](<reports/statemind-lido-polygon-v2-2023-05.md>)
- Auditor: Statemind
- Description: Statemind audit of the Lido on Polygon v2 contracts: StMATIC, NodeOperatorRegistry, PoLidoNFT, the state-transfer tunnels and rate provider, and the Fx tunnel base contracts and proof libraries. One High finding in NodeOperatorRegistry was fixed before the final commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/polygon-contracts"><code>lidofinance/polygon-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol"><code>da2e7ee19ab8552ed278f9e3a3a25be57b8068cc</code></a> | March 10, 2023 | <code>contracts/StMATIC.sol</code><br><code>contracts/NodeOperatorRegistry.sol</code><br><code>contracts/PoLidoNFT.sol</code><br><code>contracts/state-transfer/RateProvider.sol</code><br><code>contracts/state-transfer/FxStateRootTunnel.sol</code><br><code>contracts/state-transfer/FxStateChildTunnel.sol</code> |
| <a href="https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol"><code>7a42b9b160ebb422621fb3d932a81122ccb9110b</code></a> | April 6, 2023 | <code>contracts/StMATIC.sol</code><br><code>contracts/NodeOperatorRegistry.sol</code><br><code>contracts/PoLidoNFT.sol</code><br><code>contracts/state-transfer/RateProvider.sol</code> |
| <a href="https://github.com/lidofinance/polygon-contracts/blob/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/StMATIC.sol"><code>eb197c6c189a07c1f30b72206ccb41ae02b639fc</code></a> | April 27, 2023 | <code>contracts/StMATIC.sol</code><br><code>contracts/NodeOperatorRegistry.sol</code><br><code>contracts/PoLidoNFT.sol</code><br><code>contracts/state-transfer/RateProvider.sol</code><br><code>contracts/state-transfer/FxStateRootTunnel.sol</code><br><code>contracts/state-transfer/FxStateChildTunnel.sol</code><br><code>contracts/tunnel/FxBaseRootTunnel.sol</code><br><code>contracts/tunnel/FxBaseChildTunnel.sol</code><br><code>contracts/lib/ExitPayloadReader.sol</code><br><code>contracts/lib/Merkle.sol</code><br><code>contracts/lib/MerklePatriciaProof.sol</code><br><code>contracts/lib/RLPReader.sol</code> |

## Mantle L2 ERC20 Token Bridge: Security Review Report

- Report: [verilog-lido-mantle-l2-erc20-token-bridge-2023-09.md](<reports/verilog-lido-mantle-l2-erc20-token-bridge-2023-09.md>)
- Auditor: Verilog Solutions
- Date: 2023-09-28
- Description: Verilog Solutions review of the Solidity contracts under the contracts folder of the Mantle fork of the Lido L2 ERC20 token bridge (mantlenetworkio/lido-l2) at commit 0ab4478, with final commit cdd513c. Only Low and Informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mantlenetworkio/lido-l2"><code>mantlenetworkio/lido-l2</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mantlenetworkio/lido-l2/tree/0ab4478fddaa013fade5b748d84499d565769de7/contracts"><code>0ab4478fddaa013fade5b748d84499d565769de7</code></a> | September 4, 2023 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/mantlenetworkio/lido-l2/tree/cdd513cd3d25699a8757f8e730b443a495d0240e/contracts"><code>cdd513cd3d25699a8757f8e730b443a495d0240e</code></a> | September 27, 2023 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/mantlenetworkio/lido-l2/commit/c02d936ff4f33dfb7292e66a9ff460e5678c5376"><code>c02d936ff4f33dfb7292e66a9ff460e5678c5376</code></a> | September 27, 2023 | <code>contracts/token/ERC20BridgedPermit.sol</code> |

## zkSync Lido Bridge Security Review

- Report: [cantina-lido-zksync-bridge-2023-10.md](<reports/cantina-lido-zksync-bridge-2023-10.md>)
- Auditor: Cantina
- Date: 2023-10-19
- Description: Cantina Managed review of the zkSync Lido (wstETH) bridge and its L1/L2 governance executors in txfusion/lido-l2 at commit a4d5c58, with fixes up to final commit fa6a77e. One Critical finding (unprotected setGovernance) was reported and fixed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/txfusion/lido-l2"><code>txfusion/lido-l2</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/txfusion/lido-l2/blob/a4d5c5887a7f1fd2407fed00c3507e83eaea34ba/zksync/common/BridgeableTokensUpgradable.sol"><code>a4d5c5887a7f1fd2407fed00c3507e83eaea34ba</code></a> | July 31, 2023 | <code>zksync/common/BridgeableTokensUpgradable.sol</code><br><code>zksync/common/BridgingManager.sol</code><br><code>zksync/l1/contracts/L1ERC20Bridge.sol</code><br><code>zksync/l1/contracts/governance/L1Executor.sol</code><br><code>zksync/l2/contracts/L2CrossDomainEnabled.sol</code><br><code>zksync/l2/contracts/L2ERC20Bridge.sol</code><br><code>zksync/l2/contracts/governance/BridgeExecutorBase.sol</code><br><code>zksync/l2/contracts/governance/L2BridgeExecutor.sol</code><br><code>zksync/l2/contracts/governance/ZkSyncBridgeExecutor.sol</code><br><code>zksync/l2/contracts/interfaces/IL2ERC20Bridge.sol</code><br><code>zksync/l2/contracts/interfaces/IL2Messenger.sol</code><br><code>zksync/l2/contracts/token/ERC20BridgedUpgradeable.sol</code><br><code>zksync/l2/contracts/token/ERC20CoreUpgradeable.sol</code><br><code>zksync/l2/contracts/token/ERC20MetadataUpgradeable.sol</code><br><code>contracts/BridgingManager.sol</code> (explicitly not audited) |
| <a href="https://github.com/txfusion/lido-l2/blob/8af93de464f83f8d0be587cdeaa80f5eba4d9bc9/zksync/l2/contracts/governance/L2BridgeExecutor.sol"><code>8af93de464f83f8d0be587cdeaa80f5eba4d9bc9</code></a> | August 4, 2023 | <code>zksync/l2/contracts/governance/L2BridgeExecutor.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/1799333748d0cf9e1fcd023d83572ab45a71a4c6/zksync/common/BridgingManager.sol"><code>1799333748d0cf9e1fcd023d83572ab45a71a4c6</code></a> | August 22, 2023 | <code>zksync/common/BridgingManager.sol</code><br><code>zksync/l2/contracts/token/ERC20MetadataUpgradeable.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/d8ba7c8eba318b69626f3507bd196466f860ce43/zksync/l2/contracts/governance/L2BridgeExecutor.sol"><code>d8ba7c8eba318b69626f3507bd196466f860ce43</code></a> | August 22, 2023 | <code>zksync/l2/contracts/governance/L2BridgeExecutor.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/6f8f117759f688249fc091c6fa399f17a48ec1f7/zksync/l2/contracts/governance/ZkSyncBridgeExecutor.sol"><code>6f8f117759f688249fc091c6fa399f17a48ec1f7</code></a> | August 22, 2023 | <code>zksync/l2/contracts/governance/ZkSyncBridgeExecutor.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/f50f445b403e2a815773040a7d327bb14bca34a9/zksync/l1/contracts/L1ERC20Bridge.sol"><code>f50f445b403e2a815773040a7d327bb14bca34a9</code></a> | August 23, 2023 | <code>zksync/l1/contracts/L1ERC20Bridge.sol</code><br><code>zksync/l2/contracts/L2ERC20Bridge.sol</code><br><code>zksync/l2/contracts/interfaces/IL2ERC20Bridge.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/251bda57166353aa70c9d582d869ef1edaf48180/zksync/l2/contracts/governance/BridgeExecutorBase.sol"><code>251bda57166353aa70c9d582d869ef1edaf48180</code></a> | August 23, 2023 | <code>zksync/l2/contracts/governance/BridgeExecutorBase.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/6053e2f570ae30e5416f9a95b8a98d30b6368ba4/zksync/l2/contracts/governance/BridgeExecutorBase.sol"><code>6053e2f570ae30e5416f9a95b8a98d30b6368ba4</code></a> | August 30, 2023 | <code>zksync/l2/contracts/governance/BridgeExecutorBase.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/3d21e510343fdcb50c58de6718f032714315c561/zksync/l2/contracts/governance/BridgeExecutorBase.sol"><code>3d21e510343fdcb50c58de6718f032714315c561</code></a> | August 30, 2023 | <code>zksync/l2/contracts/governance/BridgeExecutorBase.sol</code><br><code>zksync/l2/contracts/governance/L2BridgeExecutor.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/a6dab8d74dfc91e7b3b89a57ab10800a4da37bd0/zksync/common/BridgeableTokensUpgradable.sol"><code>a6dab8d74dfc91e7b3b89a57ab10800a4da37bd0</code></a> | August 30, 2023 | <code>zksync/common/BridgeableTokensUpgradable.sol</code><br><code>zksync/l1/contracts/L1ERC20Bridge.sol</code><br><code>zksync/l1/contracts/governance/L1Executor.sol</code><br><code>zksync/l2/contracts/L2CrossDomainEnabled.sol</code><br><code>zksync/l2/contracts/L2ERC20Bridge.sol</code><br><code>zksync/l2/contracts/governance/BridgeExecutorBase.sol</code><br><code>zksync/l2/contracts/governance/L2BridgeExecutor.sol</code><br><code>zksync/l2/contracts/interfaces/IL2ERC20Bridge.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/8e7361b1650e0e6ec99e10e10d08c2f2dba6087f/zksync/common/BridgingManager.sol"><code>8e7361b1650e0e6ec99e10e10d08c2f2dba6087f</code></a> | September 22, 2023 | <code>zksync/common/BridgingManager.sol</code><br><code>zksync/l1/contracts/governance/L1Executor.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/fa6a77e694a34dc6f03d57bb8c934941e554ac9d/zksync/l1/contracts/L1ERC20Bridge.sol"><code>fa6a77e694a34dc6f03d57bb8c934941e554ac9d</code></a> | October 3, 2023 | <code>zksync/l1/contracts/L1ERC20Bridge.sol</code><br><code>zksync/l1/contracts/governance/L1Executor.sol</code><br><code>zksync/l2/contracts/L2ERC20Bridge.sol</code><br><code>zksync/l2/contracts/governance/BridgeExecutorBase.sol</code><br><code>zksync/l2/contracts/governance/L2BridgeExecutor.sol</code> |
| <a href="https://github.com/txfusion/lido-l2/blob/a01cfe3cb6f9fafa08fc00af1a829e78dd5d5b45/zksync/l2/contracts/governance/ZkSyncBridgeExecutor.sol"><code>a01cfe3cb6f9fafa08fc00af1a829e78dd5d5b45</code></a> | October 3, 2023 | <code>zksync/l2/contracts/governance/ZkSyncBridgeExecutor.sol</code> |

## Linea Cross-Chain Governance Executor

- Report: [consensys-diligence-lido-linea-governance-executor-2023-10.md](<reports/consensys-diligence-lido-linea-governance-executor-2023-10.md>)
- Auditor: Consensys Diligence
- Date: 2023-11-28
- Description: Consensys Diligence review of the LineaBridgeExecutor contract (built on Aave&#x27;s cross-chain governance executors, intended for Lido governance of wstETH on Linea) and its IMessageService interface in Consensys/governance-crosschain-bridges at commit 7d4fd35. Only a NatSpec recommendation was reported, remediated in commit 315308a.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/Consensys/governance-crosschain-bridges"><code>Consensys/governance-crosschain-bridges</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Consensys/governance-crosschain-bridges/blob/7d4fd35e92688d7aa56ae2f94872f851bacae50c/contracts/bridges/LineaBridgeExecutor.sol"><code>7d4fd35e92688d7aa56ae2f94872f851bacae50c</code></a> | September 28, 2023 | <code>contracts/bridges/LineaBridgeExecutor.sol</code><br><code>contracts/dependencies/linea/interfaces/IMessageService.sol</code> |
| <a href="https://github.com/Consensys/governance-crosschain-bridges/blob/315308a2640c696937185732159b130417f29997/contracts/bridges/LineaBridgeExecutor.sol"><code>315308a2640c696937185732159b130417f29997</code></a> | October 16, 2023 | <code>contracts/bridges/LineaBridgeExecutor.sol</code> |

## Lido EasyTrack Smart Contracts Security Audit Report

- Report: [oxorio-lido-easy-track-2023-10.md](<reports/oxorio-lido-easy-track-2023-10.md>)
- Auditor: Oxorio
- Date: 2023-10-18
- Description: Audit of the Easy Track multi-token payment contracts in lidofinance/easy-track: AllowedTokensRegistry, TopUpAllowedRecipients, AllowedRecipientsBuilder and AllowedRecipientsFactory. No critical or major issues were found.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/425f4a254ceb2be389f669580b9dc76618e92756"><code>425f4a254ceb2be389f669580b9dc76618e92756</code></a> | October 9, 2023 | <code>contracts/AllowedTokensRegistry.sol</code><br><code>contracts/EVMScriptFactories/TopUpAllowedRecipients.sol</code><br><code>contracts/AllowedRecipientsBuilder.sol</code><br><code>contracts/AllowedRecipientsFactory.sol</code><br><code>contracts/AllowedRecipientsRegistry.sol</code> (explicitly not audited) |
| <a href="https://github.com/lidofinance/easy-track/commit/feb440dbe79031ca75d6956c08ce0c7d7f376ff7"><code>feb440dbe79031ca75d6956c08ce0c7d7f376ff7</code></a> | October 24, 2023 | <code>contracts/EVMScriptFactories/TopUpAllowedRecipients.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/f4efe8e49aa23fe4f1f161386b750659100f39d7"><code>f4efe8e49aa23fe4f1f161386b750659100f39d7</code></a> | October 24, 2023 | <code>contracts/EVMScriptFactories/TopUpAllowedRecipients.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/3b718ad094ed54da1d7e216c03b38b856dcac7a6"><code>3b718ad094ed54da1d7e216c03b38b856dcac7a6</code></a> | October 24, 2023 | <code>contracts/EVMScriptFactories/TopUpAllowedRecipients.sol</code><br><code>contracts/AllowedRecipientsBuilder.sol</code><br><code>contracts/AllowedRecipientsFactory.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/52b1b1d99531a7aa46d8474bef56b157b83f318a"><code>52b1b1d99531a7aa46d8474bef56b157b83f318a</code></a> | October 24, 2023 | <code>contracts/AllowedTokensRegistry.sol</code><br><code>contracts/EVMScriptFactories/TopUpAllowedRecipients.sol</code><br><code>contracts/AllowedRecipientsBuilder.sol</code><br><code>contracts/AllowedRecipientsFactory.sol</code> |

## Linea Custom Bridged Token

- Report: [consensys-diligence-lido-linea-custom-bridged-token-2023-12.md](<reports/consensys-diligence-lido-linea-custom-bridged-token-2023-12.md>)
- Auditor: Consensys Diligence
- Description: Consensys Diligence review of the Linea CustomBridgedToken contract (the bridged token variant used for wstETH on Linea, whose ownership is handed to the LineaBridgeExecutor) in Consensys/linea-contracts at commit 3cf8552. No issues were found.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/Consensys/linea-contracts"><code>Consensys/linea-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Consensys/linea-contracts/blob/3cf85529fd4539eb06ba998030c37e47f98c528a/contracts/tokenBridge/CustomBridgedToken.sol"><code>3cf85529fd4539eb06ba998030c37e47f98c528a</code></a> | October 18, 2023 | <code>contracts/tokenBridge/CustomBridgedToken.sol</code> |

## Linea Bridge Audit

- Report: [openzeppelin-lido-linea-bridge-2023-12.md](<reports/openzeppelin-lido-linea-bridge-2023-12.md>)
- Auditor: OpenZeppelin
- Date: 2023-12-07
- Description: OpenZeppelin audit of the Linea ZkEvmV2 rollup contract, the L1/L2 message services with rate limiter and pause manager, and the canonical TokenBridge (used to bridge wstETH) in Consensys/linea-contracts at commit f08c190, with fixes reviewed in Consensys/linea-contracts-fix up to commit 0949c40. One Critical and three High issues were reported; the Critical and one High were resolved.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Consensys/linea-contracts"><code>Consensys/linea-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Consensys/linea-contracts/blob/f08c1906855198e2dc0413a47dcb38291b7087e5/contracts/interfaces/IGenericErrors.sol"><code>f08c1906855198e2dc0413a47dcb38291b7087e5</code></a> | July 10, 2023 | <code>contracts/interfaces/IGenericErrors.sol</code><br><code>contracts/interfaces/IL1MessageManager.sol</code><br><code>contracts/interfaces/IL2MessageManager.sol</code><br><code>contracts/interfaces/IMessageService.sol</code><br><code>contracts/interfaces/IPauseManager.sol</code><br><code>contracts/interfaces/IRateLimiter.sol</code><br><code>contracts/interfaces/IZkEvmV2.sol</code><br><code>contracts/messageService/l1/L1MessageManager.sol</code><br><code>contracts/messageService/l1/L1MessageService.sol</code><br><code>contracts/messageService/l2/L2MessageManager.sol</code><br><code>contracts/messageService/l2/L2MessageService.sol</code><br><code>contracts/messageService/lib/Codec.sol</code><br><code>contracts/messageService/lib/PauseManager.sol</code><br><code>contracts/messageService/lib/RateLimiter.sol</code><br><code>contracts/messageService/lib/Rlp.sol</code><br><code>contracts/messageService/lib/TimeLock.sol</code><br><code>contracts/messageService/lib/TransactionDecoder.sol</code><br><code>contracts/messageService/MessageServiceBase.sol</code><br><code>contracts/tokenBridge/BridgedToken.sol</code><br><code>contracts/tokenBridge/interfaces/ITokenBridge.sol</code><br><code>contracts/tokenBridge/TokenBridge.sol</code><br><code>contracts/ZkEvmV2Init.sol</code><br><code>contracts/ZkEvmV2.sol</code> |

### Repository: <a href="https://github.com/Consensys/linea-contracts-fix"><code>Consensys/linea-contracts-fix</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/bb3691b67101e5cc9839b781af861defa81a2986/contracts/messageService/l1/L1MessageManager.sol"><code>bb3691b67101e5cc9839b781af861defa81a2986</code></a> | July 30, 2023 | <code>contracts/messageService/l1/L1MessageManager.sol</code><br><code>contracts/messageService/l1/L1MessageService.sol</code><br><code>contracts/messageService/l2/L2MessageManager.sol</code><br><code>contracts/messageService/l2/L2MessageService.sol</code><br><code>contracts/tokenBridge/BridgedToken.sol</code><br><code>contracts/tokenBridge/interfaces/ITokenBridge.sol</code><br><code>contracts/tokenBridge/TokenBridge.sol</code><br><code>contracts/ZkEvmV2.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/952bf56f92a903c6ce5dbe8ae62b44254fe5066f/contracts/tokenBridge/interfaces/ITokenBridge.sol"><code>952bf56f92a903c6ce5dbe8ae62b44254fe5066f</code></a> | August 8, 2023 | <code>contracts/tokenBridge/interfaces/ITokenBridge.sol</code><br><code>contracts/tokenBridge/TokenBridge.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/ac6185e512ec924ff0df35bf6c68d9dc93422d77/contracts/messageService/l2/L2MessageService.sol"><code>ac6185e512ec924ff0df35bf6c68d9dc93422d77</code></a> | August 22, 2023 | <code>contracts/messageService/l2/L2MessageService.sol</code><br><code>contracts/messageService/lib/Codec.sol</code><br><code>contracts/ZkEvmV2.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/2c715748618989e992dfb3bd480edace34ffb958/contracts/messageService/l1/L1MessageManager.sol"><code>2c715748618989e992dfb3bd480edace34ffb958</code></a> | August 22, 2023 | <code>contracts/messageService/l1/L1MessageManager.sol</code><br><code>contracts/messageService/lib/Codec.sol</code><br><code>contracts/messageService/lib/TransactionDecoder.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/f3fdf32bdd3183d9bfb24e958043821f75144070/contracts/interfaces/IGenericErrors.sol"><code>f3fdf32bdd3183d9bfb24e958043821f75144070</code></a> | November 17, 2023 | <code>contracts/interfaces/IGenericErrors.sol</code><br><code>contracts/interfaces/IL1MessageManager.sol</code><br><code>contracts/interfaces/IL2MessageManager.sol</code><br><code>contracts/interfaces/IMessageService.sol</code><br><code>contracts/interfaces/IPauseManager.sol</code><br><code>contracts/interfaces/IRateLimiter.sol</code><br><code>contracts/interfaces/IZkEvmV2.sol</code><br><code>contracts/messageService/l1/L1MessageManager.sol</code><br><code>contracts/messageService/l1/L1MessageService.sol</code><br><code>contracts/messageService/l2/L2MessageManager.sol</code><br><code>contracts/messageService/l2/L2MessageService.sol</code><br><code>contracts/messageService/lib/Codec.sol</code><br><code>contracts/messageService/lib/PauseManager.sol</code><br><code>contracts/messageService/lib/RateLimiter.sol</code><br><code>contracts/messageService/lib/Rlp.sol</code><br><code>contracts/messageService/lib/TimeLock.sol</code><br><code>contracts/messageService/lib/TransactionDecoder.sol</code><br><code>contracts/messageService/MessageServiceBase.sol</code><br><code>contracts/ZkEvmV2Init.sol</code><br><code>contracts/ZkEvmV2.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/dee21ef90436edbdc46b94c82255ec3876355c07/contracts/tokenBridge/interfaces/ITokenBridge.sol"><code>dee21ef90436edbdc46b94c82255ec3876355c07</code></a> | November 17, 2023 | <code>contracts/tokenBridge/interfaces/ITokenBridge.sol</code><br><code>contracts/tokenBridge/TokenBridge.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/0949c4096664e613f73ed3ce51c32f97fc56cdef/contracts/interfaces/IGenericErrors.sol"><code>0949c4096664e613f73ed3ce51c32f97fc56cdef</code></a> | November 17, 2023 | <code>contracts/interfaces/IGenericErrors.sol</code><br><code>contracts/interfaces/IL1MessageManager.sol</code><br><code>contracts/interfaces/IL2MessageManager.sol</code><br><code>contracts/interfaces/IMessageService.sol</code><br><code>contracts/interfaces/IPauseManager.sol</code><br><code>contracts/interfaces/IRateLimiter.sol</code><br><code>contracts/interfaces/IZkEvmV2.sol</code><br><code>contracts/messageService/l1/L1MessageManager.sol</code><br><code>contracts/messageService/l1/L1MessageService.sol</code><br><code>contracts/messageService/l2/L2MessageManager.sol</code><br><code>contracts/messageService/l2/L2MessageService.sol</code><br><code>contracts/messageService/lib/Codec.sol</code><br><code>contracts/messageService/lib/PauseManager.sol</code><br><code>contracts/messageService/lib/RateLimiter.sol</code><br><code>contracts/messageService/lib/Rlp.sol</code><br><code>contracts/messageService/lib/TimeLock.sol</code><br><code>contracts/messageService/lib/TransactionDecoder.sol</code><br><code>contracts/messageService/MessageServiceBase.sol</code><br><code>contracts/tokenBridge/BridgedToken.sol</code><br><code>contracts/tokenBridge/interfaces/ITokenBridge.sol</code><br><code>contracts/tokenBridge/TokenBridge.sol</code><br><code>contracts/ZkEvmV2Init.sol</code><br><code>contracts/ZkEvmV2.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/4f6dc3663c4825c7a51d5ef3c59ffe455ed13285/contracts/interfaces/IZkEvmV2.sol"><code>4f6dc3663c4825c7a51d5ef3c59ffe455ed13285</code></a> | November 17, 2023 | <code>contracts/interfaces/IZkEvmV2.sol</code><br><code>contracts/messageService/l1/L1MessageManager.sol</code><br><code>contracts/messageService/l1/L1MessageService.sol</code><br><code>contracts/messageService/l2/L2MessageManager.sol</code><br><code>contracts/messageService/l2/L2MessageService.sol</code><br><code>contracts/messageService/lib/Codec.sol</code><br><code>contracts/messageService/lib/PauseManager.sol</code><br><code>contracts/messageService/lib/RateLimiter.sol</code><br><code>contracts/messageService/lib/Rlp.sol</code><br><code>contracts/messageService/lib/TimeLock.sol</code><br><code>contracts/messageService/lib/TransactionDecoder.sol</code><br><code>contracts/messageService/MessageServiceBase.sol</code><br><code>contracts/ZkEvmV2Init.sol</code><br><code>contracts/ZkEvmV2.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/dc62eb9a6e7f0c14bfaa989ade47b53e953e3ec9/contracts/interfaces/IZkEvmV2.sol"><code>dc62eb9a6e7f0c14bfaa989ade47b53e953e3ec9</code></a> | November 17, 2023 | <code>contracts/interfaces/IZkEvmV2.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/8b887f7304d96b6c7ac994115287576f3bd59d04/contracts/messageService/l1/L1MessageManager.sol"><code>8b887f7304d96b6c7ac994115287576f3bd59d04</code></a> | November 17, 2023 | <code>contracts/messageService/l1/L1MessageManager.sol</code><br><code>contracts/messageService/l1/L1MessageService.sol</code><br><code>contracts/messageService/l2/L2MessageManager.sol</code><br><code>contracts/messageService/l2/L2MessageService.sol</code><br><code>contracts/messageService/lib/Codec.sol</code><br><code>contracts/messageService/lib/PauseManager.sol</code><br><code>contracts/messageService/lib/RateLimiter.sol</code><br><code>contracts/messageService/lib/Rlp.sol</code><br><code>contracts/messageService/lib/TimeLock.sol</code><br><code>contracts/messageService/lib/TransactionDecoder.sol</code><br><code>contracts/messageService/MessageServiceBase.sol</code><br><code>contracts/tokenBridge/BridgedToken.sol</code><br><code>contracts/tokenBridge/TokenBridge.sol</code><br><code>contracts/ZkEvmV2Init.sol</code><br><code>contracts/ZkEvmV2.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/c7633b325542b442f98b9255b415cbe1c2354aa6/contracts/interfaces/IL1MessageManager.sol"><code>c7633b325542b442f98b9255b415cbe1c2354aa6</code></a> | November 17, 2023 | <code>contracts/interfaces/IL1MessageManager.sol</code><br><code>contracts/interfaces/IL2MessageManager.sol</code><br><code>contracts/interfaces/IMessageService.sol</code><br><code>contracts/interfaces/IRateLimiter.sol</code><br><code>contracts/interfaces/IZkEvmV2.sol</code><br><code>contracts/messageService/l2/L2MessageManager.sol</code><br><code>contracts/ZkEvmV2.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/813eaeacc87edddc7b25c7728cf57bce390dd48d/contracts/interfaces/IL1MessageManager.sol"><code>813eaeacc87edddc7b25c7728cf57bce390dd48d</code></a> | November 17, 2023 | <code>contracts/interfaces/IL1MessageManager.sol</code><br><code>contracts/interfaces/IL2MessageManager.sol</code><br><code>contracts/interfaces/IZkEvmV2.sol</code><br><code>contracts/messageService/l1/L1MessageManager.sol</code><br><code>contracts/messageService/l2/L2MessageManager.sol</code><br><code>contracts/messageService/lib/TransactionDecoder.sol</code><br><code>contracts/messageService/MessageServiceBase.sol</code><br><code>contracts/ZkEvmV2.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/0b5eb9870a8ec3805f522fafa3d43650ed019c42/contracts/interfaces/IPauseManager.sol"><code>0b5eb9870a8ec3805f522fafa3d43650ed019c42</code></a> | November 17, 2023 | <code>contracts/interfaces/IPauseManager.sol</code><br><code>contracts/interfaces/IZkEvmV2.sol</code><br><code>contracts/ZkEvmV2.sol</code> |
| <a href="https://github.com/Consensys/linea-contracts-fix/blob/c14ffa9798eba14c5fdb4a50f8e63d77abaf76ce/contracts/messageService/l1/L1MessageService.sol"><code>c14ffa9798eba14c5fdb4a50f8e63d77abaf76ce</code></a> | November 17, 2023 | <code>contracts/messageService/l1/L1MessageService.sol</code><br><code>contracts/messageService/l2/L2MessageService.sol</code><br><code>contracts/tokenBridge/TokenBridge.sol</code> |

## Lido Stonks Security Analysis

- Report: [pessimistic-lido-stonks-2023-12.md](<reports/pessimistic-lido-stonks-2023-12.md>)
- Auditor: Pessimistic
- Date: 2023-12-07
- Description: Security analysis of the Lido Stonks contracts, which swap treasury tokens through CoW Swap orders priced with Chainlink feeds, covering the entire repository. An updated version with fixes was reviewed afterwards.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/stonks"><code>lidofinance/stonks</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/stonks/commit/8dc3711a4a11653b3d4e66b4b4e7dc0747e0c86e"><code>8dc3711a4a11653b3d4e66b4b4e7dc0747e0c86e</code></a> | November 27, 2023 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/lidofinance/stonks/commit/ad6a9e83c095f5052e404bc13585ad2c752f242f"><code>ad6a9e83c095f5052e404bc13585ad2c752f242f</code></a> | December 5, 2023 | <code>contracts</code> (recursive directory) |

## EasyTrack: Simple DVT factories

- Report: [statemind-lido-easy-track-simple-dvt-factories-2023-12.md](<reports/statemind-lido-easy-track-simple-dvt-factories-2023-12.md>)
- Auditor: Statemind
- Description: Audit of nine Easy Track EVMScript factories in lidofinance/easy-track that let a committee multisig manage the Simple DVT Node Operators Registry. Only informational issues were found.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/8e1c2aa5dbfcdf18c2511badd28dbe07daa6be43"><code>8e1c2aa5dbfcdf18c2511badd28dbe07daa6be43</code></a> | November 26, 2023 | <code>contracts/EVMScriptFactories/ActivateNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/AddNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/ChangeNodeOperatorManagers.sol</code><br><code>contracts/EVMScriptFactories/DeactivateNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/IncreaseVettedValidatorsLimit.sol</code><br><code>contracts/EVMScriptFactories/SetNodeOperatorNames.sol</code><br><code>contracts/EVMScriptFactories/SetNodeOperatorRewardAddresses.sol</code><br><code>contracts/EVMScriptFactories/SetVettedValidatorsLimits.sol</code><br><code>contracts/EVMScriptFactories/UpdateTargetValidatorLimits.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/a3edfe605cad21646240c3be7e4f5ebf35126723"><code>a3edfe605cad21646240c3be7e4f5ebf35126723</code></a> | December 21, 2023 | <code>contracts/EVMScriptFactories/ActivateNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/AddNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/ChangeNodeOperatorManagers.sol</code><br><code>contracts/EVMScriptFactories/DeactivateNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/SetNodeOperatorNames.sol</code><br><code>contracts/EVMScriptFactories/SetNodeOperatorRewardAddresses.sol</code><br><code>contracts/EVMScriptFactories/SetVettedValidatorsLimits.sol</code><br><code>contracts/EVMScriptFactories/UpdateTargetValidatorLimits.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/c9015ad2d3d89b97419c9fe602d49d02092689fe"><code>c9015ad2d3d89b97419c9fe602d49d02092689fe</code></a> | December 21, 2023 | <code>contracts/EVMScriptFactories/AddNodeOperators.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/f6b982e4c6ee807e12be40f7ed8e9c732810a7bb"><code>f6b982e4c6ee807e12be40f7ed8e9c732810a7bb</code></a> | December 21, 2023 | <code>contracts/EVMScriptFactories/ChangeNodeOperatorManagers.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/c206eae75d290b05cef5ee4785c665bfe9f497f2"><code>c206eae75d290b05cef5ee4785c665bfe9f497f2</code></a> | December 21, 2023 | <code>contracts/EVMScriptFactories/IncreaseVettedValidatorsLimit.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/176dc362bb660269d361c221d9c628064e3fd2f6"><code>176dc362bb660269d361c221d9c628064e3fd2f6</code></a> | December 21, 2023 | <code>contracts/EVMScriptFactories/ActivateNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/AddNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/ChangeNodeOperatorManagers.sol</code><br><code>contracts/EVMScriptFactories/DeactivateNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/IncreaseVettedValidatorsLimit.sol</code><br><code>contracts/EVMScriptFactories/SetNodeOperatorNames.sol</code><br><code>contracts/EVMScriptFactories/SetNodeOperatorRewardAddresses.sol</code><br><code>contracts/EVMScriptFactories/SetVettedValidatorsLimits.sol</code><br><code>contracts/EVMScriptFactories/UpdateTargetValidatorLimits.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/0ebb5e99fc0d9d4967164c321b5c2fa6052acad0"><code>0ebb5e99fc0d9d4967164c321b5c2fa6052acad0</code></a> | December 21, 2023 | <code>contracts/EVMScriptFactories/AddNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/SetVettedValidatorsLimits.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/bccc99912b8cd03cb152ebc13295cc3a3ea28664"><code>bccc99912b8cd03cb152ebc13295cc3a3ea28664</code></a> | December 25, 2023 | <code>contracts/EVMScriptFactories/ActivateNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/AddNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/ChangeNodeOperatorManagers.sol</code><br><code>contracts/EVMScriptFactories/DeactivateNodeOperators.sol</code><br><code>contracts/EVMScriptFactories/IncreaseVettedValidatorsLimit.sol</code><br><code>contracts/EVMScriptFactories/SetNodeOperatorNames.sol</code><br><code>contracts/EVMScriptFactories/SetNodeOperatorRewardAddresses.sol</code><br><code>contracts/EVMScriptFactories/SetVettedValidatorsLimits.sol</code><br><code>contracts/EVMScriptFactories/UpdateTargetValidatorLimits.sol</code> |

## Lido Gateway Smart Contract Security Assessment

- Report: [zellic-lido-scroll-lido-gateway-2024-01.md](<reports/zellic-lido-scroll-lido-gateway-2024-01.md>)
- Auditor: Zellic
- Date: 2024-01-23
- Description: Security assessment of the Lido wstETH gateway contracts for Scroll (L1/L2 gateways, the L2 wstETH token and gateway manager) and the Scroll governance bridge executor that relays Lido governance proposals.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/scroll-tech/scroll"><code>scroll-tech/scroll</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/scroll-tech/scroll/commit/69224ebb935d499c055c7859c1c8ade57244249c"><code>69224ebb935d499c055c7859c1c8ade57244249c</code></a> | January 16, 2024 | <code>contracts/src/lido/L1LidoGateway.sol</code><br><code>contracts/src/lido/L2LidoGateway.sol</code><br><code>contracts/src/lido/L2WstETHToken.sol</code><br><code>contracts/src/lido/LidoBridgeableTokens.sol</code><br><code>contracts/src/lido/LidoGatewayManager.sol</code> |

### Repository: <a href="https://github.com/scroll-tech/governance-crosschain-bridges"><code>scroll-tech/governance-crosschain-bridges</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/scroll-tech/governance-crosschain-bridges/commit/d023beed13f9b7f77c062b8fee43476788e48343"><code>d023beed13f9b7f77c062b8fee43476788e48343</code></a> | December 22, 2023 | <code>contracts/bridges/ScrollBridgeExecutor.sol</code> |

## Lido Finance Stonks

- Report: [ackee-lido-stonks-2024-03.md](<reports/ackee-lido-stonks-2024-03.md>)
- Auditor: Ackee Blockchain
- Date: 2024-03-18
- Description: Security review of the Lido Stonks contracts (Stonks, Order, AmountConverter, AssetRecoverer, Ownable and the factories), followed by a fix review and a verification of the mainnet deployment.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/stonks"><code>lidofinance/stonks</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/stonks/commit/4c51f220f5182a8d6a52504a003b610df1663784"><code>4c51f220f5182a8d6a52504a003b610df1663784</code></a> | February 8, 2024 | <code>contracts/Stonks.sol</code><br><code>contracts/Order.sol</code><br><code>contracts/AmountConverter.sol</code><br><code>contracts/AssetRecoverer.sol</code><br><code>contracts/Ownable.sol</code><br><code>contracts/factories/StonksFactory.sol</code><br><code>contracts/factories/AmountConverterFactory.sol</code> |
| <a href="https://github.com/lidofinance/stonks/commit/40af0bb3ede47b7666d402280b96f05e6c897546"><code>40af0bb3ede47b7666d402280b96f05e6c897546</code></a> | March 15, 2024 | <code>contracts/Order.sol</code><br><code>contracts/AmountConverter.sol</code> |

## Lido Voting (Simple Delegation)

- Report: [statemind-lido-simple-delegation-2024-03.md](<reports/statemind-lido-simple-delegation-2024-03.md>)
- Auditor: Statemind
- Date: 2024-03-12
- Description: Statemind audit of the Lido DAO Aragon Voting contract with the Simple Delegation feature at an initial and a final commit. Only informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/aragon-apps"><code>lidofinance/aragon-apps</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol"><code>997dd7e03f85b19a411b2ff721edc018563a1857</code></a> | March 4, 2024 | <code>apps/voting/contracts/Voting.sol</code> |
| <a href="https://github.com/lidofinance/aragon-apps/blob/50d9802f6e728388b80b275b7baea5d93b9b6b25/apps/voting/contracts/Voting.sol"><code>50d9802f6e728388b80b275b7baea5d93b9b6b25</code></a> | July 4, 2024 | <code>apps/voting/contracts/Voting.sol</code> |

## Lido: stETH on Optimism Audit Summary

- Report: [ackee-lido-steth-on-optimism-2024-06.md](<reports/ackee-lido-steth-on-optimism-2024-06.md>)
- Auditor: Ackee Blockchain
- Date: 2024-06-18
- Description: Security review of the Lido L2 bridge contracts that bring rebasable stETH to OP Stack chains (token bridges, token rate oracle and pusher, bridged ERC-20 tokens), followed by two fix reviews and an extended-scope review of the remaining contracts.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/lido-l2-with-steth"><code>lidofinance/lido-l2-with-steth</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/lido-l2-with-steth/commit/9d6f66c085c03652345df1c4c948ef45e39db42b"><code>9d6f66c085c03652345df1c4c948ef45e39db42b</code></a> | May 2, 2024 | <code>contracts/lido/TokenRateNotifier.sol</code><br><code>contracts/optimism/CrossDomainEnabled.sol</code><br><code>contracts/optimism/L1ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/L1LidoTokensBridge.sol</code><br><code>contracts/optimism/L2ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/OpStackTokenRatePusher.sol</code><br><code>contracts/optimism/RebasableAndNonRebasableTokens.sol</code><br><code>contracts/optimism/TokenRateOracle.sol</code><br><code>contracts/token/ERC20Bridged.sol</code><br><code>contracts/token/ERC20BridgedPermit.sol</code><br><code>contracts/token/ERC20Core.sol</code><br><code>contracts/token/ERC20Metadata.sol</code><br><code>contracts/token/ERC20RebasableBridged.sol</code><br><code>contracts/token/ERC20RebasableBridgedPermit.sol</code><br><code>contracts/token/PermitExtension.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2-with-steth/commit/a479315aef0197ccdfa9b87e0eae4eb9e53e3950"><code>a479315aef0197ccdfa9b87e0eae4eb9e53e3950</code></a> | May 31, 2024 | <code>contracts/lido/TokenRateNotifier.sol</code><br><code>contracts/optimism/CrossDomainEnabled.sol</code><br><code>contracts/optimism/L1ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/L1LidoTokensBridge.sol</code><br><code>contracts/optimism/L2ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/OpStackTokenRatePusher.sol</code><br><code>contracts/optimism/RebasableAndNonRebasableTokens.sol</code><br><code>contracts/optimism/TokenRateOracle.sol</code><br><code>contracts/token/ERC20Bridged.sol</code><br><code>contracts/token/ERC20BridgedPermit.sol</code><br><code>contracts/token/ERC20Core.sol</code><br><code>contracts/token/ERC20Metadata.sol</code><br><code>contracts/token/ERC20RebasableBridged.sol</code><br><code>contracts/token/ERC20RebasableBridgedPermit.sol</code><br><code>contracts/token/PermitExtension.sol</code><br><code>contracts/optimism/TokenRateAndUpdateTimestampProvider.sol</code> (explicitly not audited) |
| <a href="https://github.com/lidofinance/lido-l2-with-steth/commit/a31049ac8828d6d6a214b63279ff678101d55308"><code>a31049ac8828d6d6a214b63279ff678101d55308</code></a> | June 6, 2024 | <code>contracts/token/ERC20RebasableBridged.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2-with-steth/commit/8f19e1101a211c8f3d42af7ffcb87ab0ebcf750c"><code>8f19e1101a211c8f3d42af7ffcb87ab0ebcf750c</code></a> | June 18, 2024 | <code>contracts/lido/TokenRateNotifier.sol</code><br><code>contracts/optimism/CrossDomainEnabled.sol</code><br><code>contracts/optimism/L1ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/L1LidoTokensBridge.sol</code><br><code>contracts/optimism/L2ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/OpStackTokenRatePusher.sol</code><br><code>contracts/optimism/RebasableAndNonRebasableTokens.sol</code><br><code>contracts/optimism/TokenRateOracle.sol</code><br><code>contracts/token/ERC20Bridged.sol</code><br><code>contracts/token/ERC20BridgedPermit.sol</code><br><code>contracts/token/ERC20Core.sol</code><br><code>contracts/token/ERC20Metadata.sol</code><br><code>contracts/token/ERC20RebasableBridged.sol</code><br><code>contracts/token/ERC20RebasableBridgedPermit.sol</code><br><code>contracts/token/PermitExtension.sol</code><br><code>contracts/lib/DepositDataCodec.sol</code><br><code>contracts/lib/UnstructuredRefStorage.sol</code><br><code>contracts/lib/UnstructuredStorage.sol</code><br><code>contracts/optimism/TokenRateAndUpdateTimestampProvider.sol</code><br><code>contracts/proxy/OssifiableProxy.sol</code><br><code>contracts/utils/Versioned.sol</code><br><code>contracts/BridgingManager.sol</code> |

## Code Assessment of the LIP-23: Rebase Check Smart Contracts

- Report: [chainsecurity-lido-lip-23-negative-rebase-checks-2024-06.md](<reports/chainsecurity-lido-lip-23-negative-rebase-checks-2024-06.md>)
- Auditor: ChainSecurity
- Date: 2024-06-21
- Description: Review of the LIP-23 negative rebase sanity check changes to OracleReportSanityChecker and the new SafeCastExt library. Only the changes relative to the develop branch were assessed.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/694e7b10f5f8a00e3b7634e4e020539b3a67b20d"><code>694e7b10f5f8a00e3b7634e4e020539b3a67b20d</code></a> | May 19, 2024 | <code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/lib/SafeCastExt.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/efeff81c18f85451ebf98e8fd8bb78b8eb0095f6"><code>efeff81c18f85451ebf98e8fd8bb78b8eb0095f6</code></a> | June 18, 2024 | <code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.9/lib/SafeCastExt.sol</code> |

## Lido Simple Delegation

- Report: [ackee-lido-simple-delegation-2024-07.md](<reports/ackee-lido-simple-delegation-2024-07.md>)
- Auditor: Ackee Blockchain
- Date: 2024-07-05
- Description: Ackee Blockchain security review of the Lido DAO Aragon Voting contract with simple vote delegation, followed by a fix review, an incremental review of a refactoring and a second fix review. Only warnings and informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/aragon-apps"><code>lidofinance/aragon-apps</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/aragon-apps/blob/08d43e3287051db51049b5703d97ddd9b02afaff/apps/voting/contracts/Voting.sol"><code>08d43e3287051db51049b5703d97ddd9b02afaff</code></a> | March 15, 2024 | <code>apps/voting/contracts/Voting.sol</code> |
| <a href="https://github.com/lidofinance/aragon-apps/blob/e3cef8c8093a5cc93624739a98c3e5f77b14f122/apps/voting/contracts/Voting.sol"><code>e3cef8c8093a5cc93624739a98c3e5f77b14f122</code></a> | April 1, 2024 | <code>apps/voting/contracts/Voting.sol</code> |
| <a href="https://github.com/lidofinance/aragon-apps/blob/079dd88e1e6e55f223792d1becb3fe68427473e5/apps/voting/contracts/Voting.sol"><code>079dd88e1e6e55f223792d1becb3fe68427473e5</code></a> | June 25, 2024 | <code>apps/voting/contracts/Voting.sol</code> |
| <a href="https://github.com/lidofinance/aragon-apps/blob/50d9802f6e728388b80b275b7baea5d93b9b6b25/apps/voting/contracts/Voting.sol"><code>50d9802f6e728388b80b275b7baea5d93b9b6b25</code></a> | July 4, 2024 | <code>apps/voting/contracts/Voting.sol</code> |

## Lido Sanity Checker Security Audit Report

- Report: [mixbytes-lido-sanity-checker-2024-07.md](<reports/mixbytes-lido-sanity-checker-2024-07.md>)
- Auditor: MixBytes
- Date: 2024-07-31
- Description: Audit of the updated OracleReportSanityChecker contract and the SafeCastExt library at commit efeff81, with a re-audit of the fixes at commit f6deb4b.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/efeff81c18f85451ebf98e8fd8bb78b8eb0095f6"><code>efeff81c18f85451ebf98e8fd8bb78b8eb0095f6</code></a> | June 18, 2024 | <code>contracts/0.8.9/lib/SafeCastExt.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/f6deb4bcd4f1a05a7336111c0a139fcebcae6b68"><code>f6deb4bcd4f1a05a7336111c0a139fcebcae6b68</code></a> | July 19, 2024 | <code>contracts/0.8.9/lib/SafeCastExt.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |

## Lido Dual Governance Security Assessment &amp; Formal Verification Draft Report

- Report: [certora-lido-dual-governance-draft-2024-09.md](<reports/certora-lido-dual-governance-draft-2024-09.md>)
- Auditor: Certora
- Description: Certora manual audit and formal verification of the Lido Dual Governance contracts (Escrow, DualGovernance, EmergencyProtectedTimelock, committees, libraries and types) between a start and an end commit. Critical and High findings were reported on the initial code and fixed in follow-up pull requests.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/dual-governance"><code>lidofinance/dual-governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/DualGovernance.sol"><code>dfaf963deda5056b7bff495e53ce9d8779619a89</code></a> | August 12, 2024 | <code>contracts/DualGovernance.sol</code><br><code>contracts/DualGovernanceConfigProvider.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/Executor.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/committees/EmergencyActivationCommittee.sol</code><br><code>contracts/committees/EmergencyExecutionCommittee.sol</code><br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ProposalsList.sol</code><br><code>contracts/committees/ResealCommittee.sol</code><br><code>contracts/committees/TiebreakerCore.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/EmergencyProtection.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/EscrowState.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/ExternalCalls.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/SealableCalls.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code><br><code>contracts/libraries/TimelockState.sol</code><br><code>contracts/libraries/WithdrawalBatchesQueue.sol</code><br><code>contracts/types/Duration.sol</code><br><code>contracts/types/ETHValue.sol</code><br><code>contracts/types/IndexOneBased.sol</code><br><code>contracts/types/PercentD16.sol</code><br><code>contracts/types/SharesValue.sol</code><br><code>contracts/types/Timestamp.sol</code><br><code>contracts/utils/arrays.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/e8a7a9f6ef5e561dbdaacf64fc2897329d4d3e18/contracts/libraries/ExecutableProposals.sol"><code>e8a7a9f6ef5e561dbdaacf64fc2897329d4d3e18</code></a> | August 13, 2024 | <code>contracts/libraries/ExecutableProposals.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/a50a1a4bdf74255d4b303a0392c74ef7f5b82a4b/contracts/DualGovernance.sol"><code>a50a1a4bdf74255d4b303a0392c74ef7f5b82a4b</code></a> | August 14, 2024 | <code>contracts/DualGovernance.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/3c3faa86096764b8e0ce1197cda65125bfc32500/contracts/libraries/SealableCalls.sol"><code>3c3faa86096764b8e0ce1197cda65125bfc32500</code></a> | August 20, 2024 | <code>contracts/libraries/SealableCalls.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/44ce534597755dc52c09e43ed2a0e22741fc0c0d/contracts/Escrow.sol"><code>44ce534597755dc52c09e43ed2a0e22741fc0c0d</code></a> | August 21, 2024 | <code>contracts/Escrow.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/c7cebcba9f6e480ee4d95631736600e52f3deb18/contracts/Escrow.sol"><code>c7cebcba9f6e480ee4d95631736600e52f3deb18</code></a> | August 21, 2024 | <code>contracts/Escrow.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/3515294b66b379ce6e82fc6bbcf40b3278f1f9fb/contracts/Escrow.sol"><code>3515294b66b379ce6e82fc6bbcf40b3278f1f9fb</code></a> | August 22, 2024 | <code>contracts/Escrow.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/9dfcfbd38074a65f395e43d9d8ea52a5eb34fc90/contracts/libraries/Proposers.sol"><code>9dfcfbd38074a65f395e43d9d8ea52a5eb34fc90</code></a> | August 22, 2024 | <code>contracts/libraries/Proposers.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/dc75ebd6571e4134aa3e8f1e9b23bf69729836dc/contracts/committees/EmergencyActivationCommittee.sol"><code>dc75ebd6571e4134aa3e8f1e9b23bf69729836dc</code></a> | August 23, 2024 | <code>contracts/committees/EmergencyActivationCommittee.sol</code><br><code>contracts/committees/EmergencyExecutionCommittee.sol</code><br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ResealCommittee.sol</code><br><code>contracts/committees/TiebreakerCore.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/81e23ec85f69786a83f83f1287ee51835fc42f9d/contracts/DualGovernance.sol"><code>81e23ec85f69786a83f83f1287ee51835fc42f9d</code></a> | August 27, 2024 | <code>contracts/DualGovernance.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/dab02d6898c1403b0fd3350ad0aec4b75e0dbbdd/contracts/Escrow.sol"><code>dab02d6898c1403b0fd3350ad0aec4b75e0dbbdd</code></a> | August 27, 2024 | <code>contracts/Escrow.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/51ad0efe33a2fee1f0239295c5ed35d5ec0d9b5c/contracts/libraries/DualGovernanceStateMachine.sol"><code>51ad0efe33a2fee1f0239295c5ed35d5ec0d9b5c</code></a> | August 28, 2024 | <code>contracts/libraries/DualGovernanceStateMachine.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/c169036940525c541092669e1b4a80703e45e93f/contracts/libraries/Tiebreaker.sol"><code>c169036940525c541092669e1b4a80703e45e93f</code></a> | August 30, 2024 | <code>contracts/libraries/Tiebreaker.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/d14a5e7ef35f97116e5f99cd46909ee69e6c80c0/contracts/DualGovernance.sol"><code>d14a5e7ef35f97116e5f99cd46909ee69e6c80c0</code></a> | September 9, 2024 | <code>contracts/DualGovernance.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/3e4efbcf7c7a1c6e295b879e35feb277f1572120/contracts/committees/HashConsensus.sol"><code>3e4efbcf7c7a1c6e295b879e35feb277f1572120</code></a> | September 9, 2024 | <code>contracts/committees/HashConsensus.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/39ad1ff105e4c06cd9985e1b7fa530459a87f6df/contracts/Escrow.sol"><code>39ad1ff105e4c06cd9985e1b7fa530459a87f6df</code></a> | September 10, 2024 | <code>contracts/Escrow.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/20cee4884f44d91c1d50d777339cc7b8c7852ea2/contracts/committees/EmergencyExecutionCommittee.sol"><code>20cee4884f44d91c1d50d777339cc7b8c7852ea2</code></a> | September 10, 2024 | <code>contracts/committees/EmergencyExecutionCommittee.sol</code><br><code>contracts/committees/TiebreakerCore.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/8e9c36c6424fd573b6807b65f8861cdafa70d31a/contracts/committees/HashConsensus.sol"><code>8e9c36c6424fd573b6807b65f8861cdafa70d31a</code></a> | September 10, 2024 | <code>contracts/committees/HashConsensus.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/Proposers.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/a3e6a8eeffff6247051508e6d9823bdf8fbbc4e4/contracts/DualGovernance.sol"><code>a3e6a8eeffff6247051508e6d9823bdf8fbbc4e4</code></a> | September 27, 2024 | <code>contracts/DualGovernance.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/committees/EmergencyActivationCommittee.sol</code><br><code>contracts/committees/EmergencyExecutionCommittee.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/dda042999102d2739bc871b74b1e3331b7accfef/contracts/Escrow.sol"><code>dda042999102d2739bc871b74b1e3331b7accfef</code></a> | October 14, 2024 | <code>contracts/Escrow.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/071f0338c05f3809ac3ebf90b58f2c21d718177f/contracts/DualGovernance.sol"><code>071f0338c05f3809ac3ebf90b58f2c21d718177f</code></a> | November 1, 2024 | <code>contracts/DualGovernance.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/Executor.sol</code><br><code>contracts/ImmutableDualGovernanceConfigProvider.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/committees/EmergencyActivationCommittee.sol</code><br><code>contracts/committees/EmergencyExecutionCommittee.sol</code><br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ProposalsList.sol</code><br><code>contracts/committees/ResealCommittee.sol</code><br><code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/EmergencyProtection.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/EscrowState.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/ExternalCalls.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/SealableCalls.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code><br><code>contracts/libraries/TimelockState.sol</code><br><code>contracts/libraries/WithdrawalBatchesQueue.sol</code><br><code>contracts/types/Duration.sol</code><br><code>contracts/types/ETHValue.sol</code><br><code>contracts/types/IndexOneBased.sol</code><br><code>contracts/types/PercentD16.sol</code><br><code>contracts/types/SharesValue.sol</code><br><code>contracts/types/Timestamp.sol</code> |

## Lido Community Staking Module Audit

- Report: [ackee-lido-csm-2024-10.md](<reports/ackee-lido-csm-2024-10.md>)
- Auditor: Ackee Blockchain Security
- Date: 2024-10-14
- Description: Security review with fuzzing of the Lido Community Staking Module contracts (all of src except interfaces) and the CSMSettleELStealingPenalty Easy Track factory. A fix review of the changes at the final commit and a mainnet deployment verification followed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/8ce9441dce1001c93d75d065f051013ad5908976"><code>8ce9441dce1001c93d75d065f051013ad5908976</code></a> | July 16, 2024 | <code>src</code> (recursive directory)<br><code>src/interfaces</code> (recursive directory) (explicitly not audited) |
| <a href="https://github.com/lidofinance/staking-modules/commit/347496df916c3b987a7f3fe8b0bd85c9b62ad730"><code>347496df916c3b987a7f3fe8b0bd85c9b62ad730</code></a> | October 4, 2024 | <code>src</code> (recursive directory) |

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/13f78f1ec44436abfb1b2a55f640e2178f79d029"><code>13f78f1ec44436abfb1b2a55f640e2178f79d029</code></a> | July 22, 2024 | <code>contracts/EVMScriptFactories/CSMSettleELStealingPenalty.sol</code> |

## Lido Staking Router V2

- Report: [ackee-lido-staking-router-v2-2024-10.md](<reports/ackee-lido-staking-router-v2-2024-10.md>)
- Auditor: Ackee Blockchain Security
- Date: 2024-10-14
- Description: Security review and fuzzing of Lido Staking Router V2 (NodeOperatorsRegistry, DepositSecurityModule, StakingRouter, MinFirstAllocationStrategy, AccountingOracle, OracleReportSanityChecker) at commit fafa232, with a fix review and mainnet deployment verification at commit 1ffbb7e.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/fafa232a7b3522fdee5600c345b5186b4bcb7ada"><code>fafa232a7b3522fdee5600c345b5186b4bcb7ada</code></a> | July 19, 2024 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/1ffbb7e49e112fcac678f59bf63ba57a7e522874"><code>1ffbb7e49e112fcac678f59bf63ba57a7e522874</code></a> | September 25, 2024 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |

## Lido a.DI Security Audit Report

- Report: [mixbytes-lido-adi-2024-10.md](<reports/mixbytes-lido-adi-2024-10.md>)
- Auditor: MixBytes
- Date: 2024-10-14
- Description: Audit of the Lido fork of the Aave Delivery Infrastructure (a.DI): the cross-chain controller, forwarder, receiver, bridge adapters and the cross-chain executor used to deliver Lido governance decisions to other chains, plus two bgd-labs solidity-utils contracts.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/aave-delivery-infrastructure"><code>lidofinance/aave-delivery-infrastructure</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/aave-delivery-infrastructure/commit/41c81975c2ce5b430b283e6f4aab922c3bde1555"><code>41c81975c2ce5b430b283e6f4aab922c3bde1555</code></a> | March 28, 2024 | <code>src/Lido/contracts/BridgeExecutorBase.sol</code><br><code>src/Lido/contracts/CrossChainExecutor.sol</code><br><code>src/contracts/BaseCrossChainController.sol</code><br><code>src/contracts/CrossChainController.sol</code><br><code>src/contracts/CrossChainForwarder.sol</code><br><code>src/contracts/CrossChainReceiver.sol</code><br><code>src/contracts/adapters/BaseAdapter.sol</code><br><code>src/contracts/adapters/ccip/CCIPAdapter.sol</code><br><code>src/contracts/adapters/ccip/ICCIPAdapter.sol</code><br><code>src/contracts/adapters/ccip/lib/Client.sol</code><br><code>src/contracts/adapters/hyperLane/HyperLaneAdapter.sol</code><br><code>src/contracts/adapters/hyperLane/libs/StandardHookMetadata.sol</code><br><code>src/contracts/adapters/hyperLane/libs/TypeCasts.sol</code><br><code>src/contracts/adapters/layerZero/LayerZeroAdapter.sol</code><br><code>src/contracts/adapters/layerZero/libs/BytesLib.sol</code><br><code>src/contracts/adapters/layerZero/libs/ExecutorOptions.sol</code><br><code>src/contracts/adapters/layerZero/libs/OptionsBuilder.sol</code><br><code>src/contracts/adapters/polygon/PolygonAdapterBase.sol</code><br><code>src/contracts/adapters/polygon/PolygonAdapterEthereum.sol</code><br><code>src/contracts/adapters/polygon/PolygonAdapterPolygon.sol</code><br><code>src/contracts/adapters/polygon/tunnel/FxTunnelEthereum.sol</code><br><code>src/contracts/adapters/polygon/tunnel/FxTunnelPolygon.sol</code><br><code>src/contracts/adapters/wormhole/WormholeAdapter.sol</code><br><code>src/contracts/libs/ChainIds.sol</code><br><code>src/contracts/libs/EncodingUtils.sol</code><br><code>src/contracts/libs/Errors.sol</code> |

### Repository: <a href="https://github.com/bgd-labs/solidity-utils"><code>bgd-labs/solidity-utils</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/bgd-labs/solidity-utils/commit/56720adb8b751c3742a5f9b8c5bcb8a9446ba941"><code>56720adb8b751c3742a5f9b8c5bcb8a9446ba941</code></a> | August 10, 2023 | <code>src/contracts/access-control/OwnableWithGuardian.sol</code><br><code>src/contracts/utils/Rescuable.sol</code> |

## Lido CSM Security Audit Report

- Report: [mixbytes-lido-csm-2024-10.md](<reports/mixbytes-lido-csm-2024-10.md>)
- Auditor: MixBytes
- Date: 2024-10-15
- Description: Audit of the Lido Community Staking Module contracts together with the related Lido core contracts (Staking Router, Node Operators Registry, Deposit Security Module, oracles), two Easy Track factories and the DataBus contract. Fixes were re-audited over several follow-up commits up to the deployed version.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/a898d045b63303294752d1a60ad9dfe8d8ba69ca"><code>a898d045b63303294752d1a60ad9dfe8d8ba69ca</code></a> | August 7, 2024 | <code>src/CSFeeDistributor.sol</code><br><code>src/CSAccounting.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSEarlyAdoption.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/AssetRecoverer.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1"><code>0e4b33a2a0c8679319c4befd0c92c84107fa2bd1</code></a> | September 13, 2024 | <code>src/CSFeeDistributor.sol</code><br><code>src/CSAccounting.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSEarlyAdoption.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/AssetRecoverer.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/cdc6e335ae907a5ba1160091824ce2ebe2e0842f"><code>cdc6e335ae907a5ba1160091824ce2ebe2e0842f</code></a> | September 26, 2024 | <code>src/CSFeeDistributor.sol</code><br><code>src/CSAccounting.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSEarlyAdoption.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/AssetRecoverer.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/9c7d014844395b37a64b3ca4ed5dc27de0af23a5"><code>9c7d014844395b37a64b3ca4ed5dc27de0af23a5</code></a> | October 1, 2024 | <code>src/CSFeeDistributor.sol</code><br><code>src/CSAccounting.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSEarlyAdoption.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/AssetRecoverer.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/347496df916c3b987a7f3fe8b0bd85c9b62ad730"><code>347496df916c3b987a7f3fe8b0bd85c9b62ad730</code></a> | October 4, 2024 | <code>src/CSFeeDistributor.sol</code><br><code>src/CSAccounting.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSEarlyAdoption.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/AssetRecoverer.sol</code> |

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/fafa232a7b3522fdee5600c345b5186b4bcb7ada"><code>fafa232a7b3522fdee5600c345b5186b4bcb7ada</code></a> | July 19, 2024 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/1ffbb7e49e112fcac678f59bf63ba57a7e522874"><code>1ffbb7e49e112fcac678f59bf63ba57a7e522874</code></a> | September 25, 2024 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code> |

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/6d63d68f8d01668114dc46e170a24e400976d950"><code>6d63d68f8d01668114dc46e170a24e400976d950</code></a> | April 15, 2024 | <code>contracts/EVMScriptFactories/UpdateTargetValidatorLimits.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/13f78f1ec44436abfb1b2a55f640e2178f79d029"><code>13f78f1ec44436abfb1b2a55f640e2178f79d029</code></a> | July 22, 2024 | <code>contracts/EVMScriptFactories/CSMSettleELStealingPenalty.sol</code> |

### Repository: <a href="https://github.com/lidofinance/data-bus"><code>lidofinance/data-bus</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/data-bus/commit/638933f0e0740e049328b6e2dba616a4b93d1e64"><code>638933f0e0740e049328b6e2dba616a4b93d1e64</code></a> | August 14, 2024 | <code>contracts/DataBus.sol</code> |

## Lido stETH on Optimism Security Audit Report

- Report: [mixbytes-lido-steth-on-optimism-2024-10.md](<reports/mixbytes-lido-steth-on-optimism-2024-10.md>)
- Auditor: MixBytes
- Date: 2024-10-14
- Description: Audit of the Lido L2 contracts that bridge wstETH and rebasable stETH between Ethereum and OP Stack rollups, including the token bridges, token rate oracle and bridged token implementations, with a re-audit of the fixes and deployment verification.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/lido-l2-with-steth"><code>lidofinance/lido-l2-with-steth</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/lido-l2-with-steth/commit/3f2ef873244b83971208efb95da3cf672f16f4d8"><code>3f2ef873244b83971208efb95da3cf672f16f4d8</code></a> | April 22, 2024 | <code>contracts/BridgingManager.sol</code><br><code>contracts/lib/DepositDataCodec.sol</code><br><code>contracts/lib/ECDSA.sol</code><br><code>contracts/lib/SignatureChecker.sol</code><br><code>contracts/lib/UnstructuredRefStorage.sol</code><br><code>contracts/lib/UnstructuredStorage.sol</code><br><code>contracts/lido/TokenRateNotifier.sol</code><br><code>contracts/optimism/CrossDomainEnabled.sol</code><br><code>contracts/optimism/L1ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/L1LidoTokensBridge.sol</code><br><code>contracts/optimism/L2ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/OpStackTokenRatePusher.sol</code><br><code>contracts/optimism/RebasableAndNonRebasableTokens.sol</code><br><code>contracts/optimism/TokenRateOracle.sol</code><br><code>contracts/token/ERC20Bridged.sol</code><br><code>contracts/token/ERC20BridgedPermit.sol</code><br><code>contracts/token/ERC20Core.sol</code><br><code>contracts/token/ERC20Metadata.sol</code><br><code>contracts/token/ERC20RebasableBridged.sol</code><br><code>contracts/token/ERC20RebasableBridgedPermit.sol</code><br><code>contracts/token/PermitExtension.sol</code><br><code>contracts/utils/Versioned.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2-with-steth/commit/792071cdeaf61de927cc144e8c1c02d5f5996a01"><code>792071cdeaf61de927cc144e8c1c02d5f5996a01</code></a> | April 24, 2024 | <code>contracts/BridgingManager.sol</code><br><code>contracts/lib/DepositDataCodec.sol</code><br><code>contracts/lib/ECDSA.sol</code><br><code>contracts/lib/SignatureChecker.sol</code><br><code>contracts/lib/UnstructuredRefStorage.sol</code><br><code>contracts/lib/UnstructuredStorage.sol</code><br><code>contracts/lido/TokenRateNotifier.sol</code><br><code>contracts/optimism/L1ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/L1LidoTokensBridge.sol</code><br><code>contracts/optimism/L2ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/OpStackTokenRatePusher.sol</code><br><code>contracts/optimism/RebasableAndNonRebasableTokens.sol</code><br><code>contracts/optimism/TokenRateOracle.sol</code><br><code>contracts/token/ERC20Bridged.sol</code><br><code>contracts/token/ERC20BridgedPermit.sol</code><br><code>contracts/token/ERC20RebasableBridged.sol</code><br><code>contracts/token/ERC20RebasableBridgedPermit.sol</code><br><code>contracts/token/PermitExtension.sol</code><br><code>contracts/utils/Versioned.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2-with-steth/commit/a31049ac8828d6d6a214b63279ff678101d55308"><code>a31049ac8828d6d6a214b63279ff678101d55308</code></a> | June 6, 2024 | <code>contracts/BridgingManager.sol</code><br><code>contracts/lib/DepositDataCodec.sol</code><br><code>contracts/lido/TokenRateNotifier.sol</code><br><code>contracts/optimism/CrossDomainEnabled.sol</code><br><code>contracts/optimism/L1ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/L1LidoTokensBridge.sol</code><br><code>contracts/optimism/L2ERC20ExtendedTokensBridge.sol</code><br><code>contracts/optimism/OpStackTokenRatePusher.sol</code><br><code>contracts/optimism/RebasableAndNonRebasableTokens.sol</code><br><code>contracts/optimism/TokenRateOracle.sol</code><br><code>contracts/token/ERC20Bridged.sol</code><br><code>contracts/token/ERC20BridgedPermit.sol</code><br><code>contracts/token/ERC20Core.sol</code><br><code>contracts/token/ERC20Metadata.sol</code><br><code>contracts/token/ERC20RebasableBridged.sol</code><br><code>contracts/token/ERC20RebasableBridgedPermit.sol</code><br><code>contracts/token/PermitExtension.sol</code><br><code>contracts/utils/Versioned.sol</code><br><code>contracts/optimism/TokenRateAndUpdateTimestampProvider.sol</code> |
| <a href="https://github.com/lidofinance/lido-l2-with-steth/commit/8f19e1101a211c8f3d42af7ffcb87ab0ebcf750c"><code>8f19e1101a211c8f3d42af7ffcb87ab0ebcf750c</code></a> | June 18, 2024 | <code>contracts/lib/UnstructuredStorage.sol</code><br><code>contracts/lido/TokenRateNotifier.sol</code><br><code>contracts/optimism/TokenRateOracle.sol</code><br><code>contracts/token/ERC20RebasableBridged.sol</code> |

## Lido Dual Governance

- Report: [statemind-lido-dual-governance-2024-10.md](<reports/statemind-lido-dual-governance-2024-10.md>)
- Auditor: Statemind
- Date: 2025-02-05
- Description: Statemind audit of the Lido Dual Governance contracts, libraries and types at an initial commit, followed by a re-audit at the final commit. No Critical or High findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/dual-governance"><code>lidofinance/dual-governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol"><code>8296824213195dd5421222602cbeb3f5a25017b2</code></a> | September 12, 2024 | <code>contracts/DualGovernance.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/Executor.sol</code><br><code>contracts/ImmutableDualGovernanceConfigProvider.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ProposalsList.sol</code><br><code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/EmergencyProtection.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/EscrowState.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/ExternalCalls.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/SealableCalls.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code><br><code>contracts/libraries/TimelockState.sol</code><br><code>contracts/libraries/WithdrawalBatchesQueue.sol</code><br><code>contracts/types/Duration.sol</code><br><code>contracts/types/ETHValue.sol</code><br><code>contracts/types/IndexOneBased.sol</code><br><code>contracts/types/PercentD16.sol</code><br><code>contracts/types/SharesValue.sol</code><br><code>contracts/types/Timestamp.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/DualGovernance.sol"><code>3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75</code></a> | February 5, 2025 | <code>contracts/DualGovernance.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/Executor.sol</code><br><code>contracts/ImmutableDualGovernanceConfigProvider.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ProposalsList.sol</code><br><code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/DualGovernanceStateTransitions.sol</code><br><code>contracts/libraries/EmergencyProtection.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/EscrowState.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/ExternalCalls.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/Resealer.sol</code><br><code>contracts/libraries/SealableCalls.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code><br><code>contracts/libraries/TimelockState.sol</code><br><code>contracts/libraries/WithdrawalsBatchesQueue.sol</code><br><code>contracts/types/Duration.sol</code><br><code>contracts/types/ETHValue.sol</code><br><code>contracts/types/IndexOneBased.sol</code><br><code>contracts/types/PercentD16.sol</code><br><code>contracts/types/SharesValue.sol</code><br><code>contracts/types/Timestamp.sol</code> |

## Lido Dual Governance Audit

- Report: [openzeppelin-lido-dual-governance-2024-11.md](<reports/openzeppelin-lido-dual-governance-2024-11.md>)
- Auditor: OpenZeppelin
- Date: 2024-11-19
- Description: OpenZeppelin audit of the Lido Dual Governance contracts, interfaces, libraries and types at one commit, with the Emergency Activation, Emergency Execution and Reseal committee contracts removed from the scope. Fixes were reviewed in follow-up pull requests.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/dual-governance"><code>lidofinance/dual-governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol"><code>8296824213195dd5421222602cbeb3f5a25017b2</code></a> | September 12, 2024 | <code>contracts/DualGovernance.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/Executor.sol</code><br><code>contracts/ImmutableDualGovernanceConfigProvider.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/committees/EmergencyActivationCommittee.sol</code> (explicitly not audited)<br><code>contracts/committees/EmergencyExecutionCommittee.sol</code> (explicitly not audited)<br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ProposalsList.sol</code><br><code>contracts/committees/ResealCommittee.sol</code> (explicitly not audited)<br><code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code><br><code>contracts/interfaces/IDualGovernance.sol</code><br><code>contracts/interfaces/IDualGovernanceConfigProvider.sol</code><br><code>contracts/interfaces/IEmergencyProtectedTimelock.sol</code><br><code>contracts/interfaces/IEscrow.sol</code><br><code>contracts/interfaces/IExternalExecutor.sol</code><br><code>contracts/interfaces/IGateSeal.sol</code><br><code>contracts/interfaces/IGovernance.sol</code><br><code>contracts/interfaces/IOwnable.sol</code><br><code>contracts/interfaces/IResealManager.sol</code><br><code>contracts/interfaces/ISealable.sol</code><br><code>contracts/interfaces/IStETH.sol</code><br><code>contracts/interfaces/ITiebreaker.sol</code><br><code>contracts/interfaces/ITiebreakerCoreCommittee.sol</code><br><code>contracts/interfaces/ITimelock.sol</code><br><code>contracts/interfaces/IWithdrawalQueue.sol</code><br><code>contracts/interfaces/IWstETH.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/EmergencyProtection.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/EscrowState.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/ExternalCalls.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/SealableCalls.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code><br><code>contracts/libraries/TimelockState.sol</code><br><code>contracts/libraries/WithdrawalBatchesQueue.sol</code><br><code>contracts/types/Duration.sol</code><br><code>contracts/types/ETHValue.sol</code><br><code>contracts/types/IndexOneBased.sol</code><br><code>contracts/types/PercentD16.sol</code><br><code>contracts/types/SharesValue.sol</code><br><code>contracts/types/Timestamp.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/e27684591c82a94807c03a2db87cac7aefd4a805/contracts/EmergencyProtectedTimelock.sol"><code>e27684591c82a94807c03a2db87cac7aefd4a805</code></a> | September 30, 2024 | <code>contracts/EmergencyProtectedTimelock.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/17b55103a26b3a3950d29c54477f0df8e3e803d7/contracts/committees/TiebreakerSubCommittee.sol"><code>17b55103a26b3a3950d29c54477f0df8e3e803d7</code></a> | November 1, 2024 | <code>contracts/committees/TiebreakerSubCommittee.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/09ea8054b8b96412e363929fd597d8fdd8cabdd1/contracts/DualGovernance.sol"><code>09ea8054b8b96412e363929fd597d8fdd8cabdd1</code></a> | November 6, 2024 | <code>contracts/DualGovernance.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/fee6daebe3029d71dfdefb73bb1611c50c23a08c/contracts/TimelockedGovernance.sol"><code>fee6daebe3029d71dfdefb73bb1611c50c23a08c</code></a> | November 6, 2024 | <code>contracts/TimelockedGovernance.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/a475b952c80d3d9cdb861c37f61885d1bcd203fb/contracts/committees/HashConsensus.sol"><code>a475b952c80d3d9cdb861c37f61885d1bcd203fb</code></a> | November 6, 2024 | <code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/TiebreakerCoreCommittee.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/d734318d45afee79a1302dd3f842772fc70ecdad/contracts/interfaces/IDualGovernance.sol"><code>d734318d45afee79a1302dd3f842772fc70ecdad</code></a> | November 6, 2024 | <code>contracts/interfaces/IDualGovernance.sol</code><br><code>contracts/interfaces/IEscrow.sol</code><br><code>contracts/interfaces/IStETH.sol</code><br><code>contracts/interfaces/ITiebreakerCoreCommittee.sol</code><br><code>contracts/interfaces/ITimelock.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/1d70fa53a9d4f770141af23611c8d27f424d04f9/contracts/interfaces/ISealable.sol"><code>1d70fa53a9d4f770141af23611c8d27f424d04f9</code></a> | November 6, 2024 | <code>contracts/interfaces/ISealable.sol</code><br><code>contracts/libraries/SealableCalls.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/cc108d39c2301e3c194242702b0e7011258c859b/contracts/libraries/DualGovernanceConfig.sol"><code>cc108d39c2301e3c194242702b0e7011258c859b</code></a> | November 6, 2024 | <code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/types/Timestamp.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/7104c0d804457abcfe8d6f65074a4b3ebb6067ec/contracts/libraries/DualGovernanceStateMachine.sol"><code>7104c0d804457abcfe8d6f65074a4b3ebb6067ec</code></a> | November 6, 2024 | <code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/EscrowState.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/ac9e922d183e239ff43a6865540b27d6853a7b51/contracts/libraries/EmergencyProtection.sol"><code>ac9e922d183e239ff43a6865540b27d6853a7b51</code></a> | November 6, 2024 | <code>contracts/libraries/EmergencyProtection.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/fd8cd4de318775b2d63b1c14f63a9d2e0339ac96/contracts/ResealManager.sol"><code>fd8cd4de318775b2d63b1c14f63a9d2e0339ac96</code></a> | November 7, 2024 | <code>contracts/ResealManager.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/d157dfa9095686ae872b5975b431fd5eb0835dc1/contracts/Escrow.sol"><code>d157dfa9095686ae872b5975b431fd5eb0835dc1</code></a> | November 7, 2024 | <code>contracts/Escrow.sol</code><br><code>contracts/libraries/EscrowState.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/03396efca318c14d49edd8decdea24e370cb40da/contracts/libraries/DualGovernanceStateMachine.sol"><code>03396efca318c14d49edd8decdea24e370cb40da</code></a> | November 7, 2024 | <code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/DualGovernanceStateTransitions.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/d4f4695baa1eff4e45d3a5329792b1a1bfa8cbed/contracts/committees/HashConsensus.sol"><code>d4f4695baa1eff4e45d3a5329792b1a1bfa8cbed</code></a> | November 11, 2024 | <code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/3ed157c816c3476353abf28e8f9c749728a787a1/contracts/libraries/AssetsAccounting.sol"><code>3ed157c816c3476353abf28e8f9c749728a787a1</code></a> | November 11, 2024 | <code>contracts/libraries/AssetsAccounting.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/21f51b89b0ea0e4f8bc6547cf68fbe968562f5e7/contracts/Escrow.sol"><code>21f51b89b0ea0e4f8bc6547cf68fbe968562f5e7</code></a> | November 11, 2024 | <code>contracts/Escrow.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/ab3ee59f9283763d47bf9529b6e4d5ec318b1062/contracts/Escrow.sol"><code>ab3ee59f9283763d47bf9529b6e4d5ec318b1062</code></a> | November 11, 2024 | <code>contracts/Escrow.sol</code><br><code>contracts/libraries/WithdrawalsBatchesQueue.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/4fcea9f0036e459a1765b692188205047edece5a/contracts/Executor.sol"><code>4fcea9f0036e459a1765b692188205047edece5a</code></a> | November 11, 2024 | <code>contracts/Executor.sol</code><br><code>contracts/ImmutableDualGovernanceConfigProvider.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/EmergencyProtection.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/EscrowState.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/ExternalCalls.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code><br><code>contracts/libraries/TimelockState.sol</code><br><code>contracts/libraries/WithdrawalBatchesQueue.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/b5f735b4cb6715bbd7f42da59e6e3eca944f5bc2/contracts/EmergencyProtectedTimelock.sol"><code>b5f735b4cb6715bbd7f42da59e6e3eca944f5bc2</code></a> | November 11, 2024 | <code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ProposalsList.sol</code><br><code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/b5cfa95ad3cfb2e3f49f1b6dbbec22a7a1f1d8fa/contracts/libraries/AssetsAccounting.sol"><code>b5cfa95ad3cfb2e3f49f1b6dbbec22a7a1f1d8fa</code></a> | November 11, 2024 | <code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/types/Duration.sol</code><br><code>contracts/types/ETHValue.sol</code><br><code>contracts/types/IndexOneBased.sol</code><br><code>contracts/types/PercentD16.sol</code><br><code>contracts/types/SharesValue.sol</code><br><code>contracts/types/Timestamp.sol</code> |

## Lido Dual Governance Security Assessment &amp; Formal Verification Final Report

- Report: [certora-lido-dual-governance-2025-02.md](<reports/certora-lido-dual-governance-2025-02.md>)
- Auditor: Certora
- Description: Second Certora manual audit and formal verification of the revised Lido Dual Governance contracts, covering all contracts, interfaces, libraries and types under the contracts directory between a start and an end commit. No Critical or High findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/dual-governance"><code>lidofinance/dual-governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/DualGovernance.sol"><code>46d667ea83a461884365f8468bc48a25ca59217b</code></a> | December 25, 2024 | <code>contracts/DualGovernance.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/Executor.sol</code><br><code>contracts/ImmutableDualGovernanceConfigProvider.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ProposalsList.sol</code><br><code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code><br><code>contracts/interfaces/IDualGovernance.sol</code><br><code>contracts/interfaces/IDualGovernanceConfigProvider.sol</code><br><code>contracts/interfaces/IEmergencyProtectedTimelock.sol</code><br><code>contracts/interfaces/IEscrowBase.sol</code><br><code>contracts/interfaces/IExternalExecutor.sol</code><br><code>contracts/interfaces/IGovernance.sol</code><br><code>contracts/interfaces/IOwnable.sol</code><br><code>contracts/interfaces/IRageQuitEscrow.sol</code><br><code>contracts/interfaces/IResealManager.sol</code><br><code>contracts/interfaces/ISealable.sol</code><br><code>contracts/interfaces/ISignallingEscrow.sol</code><br><code>contracts/interfaces/IStETH.sol</code><br><code>contracts/interfaces/ITiebreaker.sol</code><br><code>contracts/interfaces/ITiebreakerCoreCommittee.sol</code><br><code>contracts/interfaces/ITimelock.sol</code><br><code>contracts/interfaces/IWithdrawalQueue.sol</code><br><code>contracts/interfaces/IWstETH.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/DualGovernanceStateTransitions.sol</code><br><code>contracts/libraries/EmergencyProtection.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/EscrowState.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/ExternalCalls.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/Resealer.sol</code><br><code>contracts/libraries/SealableCalls.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code><br><code>contracts/libraries/TimelockState.sol</code><br><code>contracts/libraries/WithdrawalsBatchesQueue.sol</code><br><code>contracts/types/Duration.sol</code><br><code>contracts/types/ETHValue.sol</code><br><code>contracts/types/IndexOneBased.sol</code><br><code>contracts/types/PercentD16.sol</code><br><code>contracts/types/SharesValue.sol</code><br><code>contracts/types/Timestamp.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/ab8c459b447f07282931baec7e77cc1942e33a99/contracts/EmergencyProtectedTimelock.sol"><code>ab8c459b447f07282931baec7e77cc1942e33a99</code></a> | February 4, 2025 | <code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/b45ef4ee18db8a781e5fbdf25dc0344f46e5d6ee/contracts/committees/TiebreakerCoreCommittee.sol"><code>b45ef4ee18db8a781e5fbdf25dc0344f46e5d6ee</code></a> | February 4, 2025 | <code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code><br><code>contracts/interfaces/ITiebreakerCoreCommittee.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/937699a109b41baa86094b319933b9c46587d037/contracts/libraries/DualGovernanceConfig.sol"><code>937699a109b41baa86094b319933b9c46587d037</code></a> | February 4, 2025 | <code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/types/Duration.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/DualGovernance.sol"><code>3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75</code></a> | February 5, 2025 | <code>contracts/DualGovernance.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/Executor.sol</code><br><code>contracts/ImmutableDualGovernanceConfigProvider.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ProposalsList.sol</code><br><code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code><br><code>contracts/interfaces/IDualGovernance.sol</code><br><code>contracts/interfaces/IDualGovernanceConfigProvider.sol</code><br><code>contracts/interfaces/IEmergencyProtectedTimelock.sol</code><br><code>contracts/interfaces/IEscrowBase.sol</code><br><code>contracts/interfaces/IExternalExecutor.sol</code><br><code>contracts/interfaces/IGovernance.sol</code><br><code>contracts/interfaces/IOwnable.sol</code><br><code>contracts/interfaces/IRageQuitEscrow.sol</code><br><code>contracts/interfaces/IResealManager.sol</code><br><code>contracts/interfaces/ISealable.sol</code><br><code>contracts/interfaces/ISignallingEscrow.sol</code><br><code>contracts/interfaces/IStETH.sol</code><br><code>contracts/interfaces/ITiebreaker.sol</code><br><code>contracts/interfaces/ITiebreakerCoreCommittee.sol</code><br><code>contracts/interfaces/ITimelock.sol</code><br><code>contracts/interfaces/IWithdrawalQueue.sol</code><br><code>contracts/interfaces/IWstETH.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/DualGovernanceStateTransitions.sol</code><br><code>contracts/libraries/EmergencyProtection.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/EscrowState.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/ExternalCalls.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/Resealer.sol</code><br><code>contracts/libraries/SealableCalls.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code><br><code>contracts/libraries/TimelockState.sol</code><br><code>contracts/libraries/WithdrawalsBatchesQueue.sol</code><br><code>contracts/types/Duration.sol</code><br><code>contracts/types/ETHValue.sol</code><br><code>contracts/types/IndexOneBased.sol</code><br><code>contracts/types/PercentD16.sol</code><br><code>contracts/types/SharesValue.sol</code><br><code>contracts/types/Timestamp.sol</code> |

## Lido Dual Governance Update Audit

- Report: [openzeppelin-lido-dual-governance-update-2025-02.md](<reports/openzeppelin-lido-dual-governance-update-2025-02.md>)
- Auditor: OpenZeppelin
- Date: 2025-02-18
- Description: OpenZeppelin diff audit of the Lido Dual Governance contracts at a HEAD commit against the previously audited BASE commit, covering all contracts, interfaces, libraries and types under the contracts directory. Fixes were reviewed in follow-up pull requests.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/dual-governance"><code>lidofinance/dual-governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/DualGovernance.sol"><code>46d667ea83a461884365f8468bc48a25ca59217b</code></a> | December 25, 2024 | <code>contracts/DualGovernance.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/Executor.sol</code><br><code>contracts/ImmutableDualGovernanceConfigProvider.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ProposalsList.sol</code><br><code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code><br><code>contracts/interfaces/IDualGovernance.sol</code><br><code>contracts/interfaces/IDualGovernanceConfigProvider.sol</code><br><code>contracts/interfaces/IEmergencyProtectedTimelock.sol</code><br><code>contracts/interfaces/IEscrowBase.sol</code><br><code>contracts/interfaces/IExternalExecutor.sol</code><br><code>contracts/interfaces/IGovernance.sol</code><br><code>contracts/interfaces/IOwnable.sol</code><br><code>contracts/interfaces/IRageQuitEscrow.sol</code><br><code>contracts/interfaces/IResealManager.sol</code><br><code>contracts/interfaces/ISealable.sol</code><br><code>contracts/interfaces/ISignallingEscrow.sol</code><br><code>contracts/interfaces/IStETH.sol</code><br><code>contracts/interfaces/ITiebreaker.sol</code><br><code>contracts/interfaces/ITiebreakerCoreCommittee.sol</code><br><code>contracts/interfaces/ITimelock.sol</code><br><code>contracts/interfaces/IWithdrawalQueue.sol</code><br><code>contracts/interfaces/IWstETH.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/DualGovernanceStateTransitions.sol</code><br><code>contracts/libraries/EmergencyProtection.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/EscrowState.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/ExternalCalls.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/Resealer.sol</code><br><code>contracts/libraries/SealableCalls.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code><br><code>contracts/libraries/TimelockState.sol</code><br><code>contracts/libraries/WithdrawalsBatchesQueue.sol</code><br><code>contracts/types/Duration.sol</code><br><code>contracts/types/ETHValue.sol</code><br><code>contracts/types/IndexOneBased.sol</code><br><code>contracts/types/PercentD16.sol</code><br><code>contracts/types/SharesValue.sol</code><br><code>contracts/types/Timestamp.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/d03d9d16b45656e155cea16bfea0097effff62dd/contracts/TimelockedGovernance.sol"><code>d03d9d16b45656e155cea16bfea0097effff62dd</code></a> | January 31, 2025 | <code>contracts/TimelockedGovernance.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/d4fde93714545f94e7fe3670fb6c9cd84b8b0a9d/contracts/interfaces/IDualGovernance.sol"><code>d4fde93714545f94e7fe3670fb6c9cd84b8b0a9d</code></a> | January 31, 2025 | <code>contracts/interfaces/IDualGovernance.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/ca3ea75c5947805043cb5eec5c568cfd5898fd6b/contracts/libraries/DualGovernanceConfig.sol"><code>ca3ea75c5947805043cb5eec5c568cfd5898fd6b</code></a> | January 31, 2025 | <code>contracts/libraries/DualGovernanceConfig.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/f721d2fcc9a9e82693643938b5d153866e69632f/contracts/DualGovernance.sol"><code>f721d2fcc9a9e82693643938b5d153866e69632f</code></a> | February 3, 2025 | <code>contracts/DualGovernance.sol</code><br><code>contracts/Escrow.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/c19a82b6da9d341bb7dab8f52a717d6611682a1c/contracts/DualGovernance.sol"><code>c19a82b6da9d341bb7dab8f52a717d6611682a1c</code></a> | February 4, 2025 | <code>contracts/DualGovernance.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/TimelockState.sol</code> |
| <a href="https://github.com/lidofinance/dual-governance/blob/30015d36e08c6388b297a12b864abc54c6b1d1f6/contracts/Escrow.sol"><code>30015d36e08c6388b297a12b864abc54c6b1d1f6</code></a> | February 4, 2025 | <code>contracts/Escrow.sol</code><br><code>contracts/libraries/EscrowState.sol</code> |

## Dual Governance Formal Verification Security Audit Report

- Report: [runtime-verification-lido-dual-governance-formal-verification-2025-02.md](<reports/runtime-verification-lido-dual-governance-formal-verification-2025-02.md>)
- Auditor: Runtime Verification
- Date: 2025-02-13
- Description: Runtime Verification formal verification, with the Kontrol symbolic execution tool, of correctness and safety properties of the Lido Dual Governance contracts at one commit. The verified properties concern the Escrow, DualGovernance, EmergencyProtectedTimelock and TimelockedGovernance contracts.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/dual-governance"><code>lidofinance/dual-governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/DualGovernance.sol"><code>3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75</code></a> | February 5, 2025 | <code>contracts/DualGovernance.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/TimelockedGovernance.sol</code> |

## Chainlink - Custom Senders and Receivers Security Assessment

- Report: [trail-of-bits-lido-chainlink-csr-direct-staking-2025-02.md](<reports/trail-of-bits-lido-chainlink-csr-direct-staking-2025-02.md>)
- Auditor: Trail of Bits
- Date: 2025-02-25
- Description: Security assessment of the Chainlink Custom Sender-Receiver (CSR) contracts used for L2 direct staking into Lido and other staking protocols over CCIP: senders, receivers, bridge adapters, oracle pool and price oracles. Includes a fix review and a limited review of a later pull request adding referral support to CustomSender.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Aphyla/chainlink-csr"><code>Aphyla/chainlink-csr</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Aphyla/chainlink-csr/commit/8e08c07ec55bbe32f447b450d915f6813eac6cc7"><code>8e08c07ec55bbe32f447b450d915f6813eac6cc7</code></a> | August 10, 2024 | <code>contracts</code> (recursive directory)<br><code>contracts/senders/CustomSender.sol</code><br><code>contracts/ccip/CCIPDefensiveReceiverUpgradeable.sol</code><br><code>contracts/utils/OraclePool.sol</code> |
| <a href="https://github.com/Aphyla/chainlink-csr/commit/bc29a7a46255df6b31866e0673dab5fd91825616"><code>bc29a7a46255df6b31866e0673dab5fd91825616</code></a> | September 4, 2024 | <code>contracts/senders/CustomSender.sol</code> |
| <a href="https://github.com/Aphyla/chainlink-csr/commit/5f28a1e20e2851ec5d442ab97c0bff9db62aacd3"><code>5f28a1e20e2851ec5d442ab97c0bff9db62aacd3</code></a> | September 4, 2024 | <code>contracts</code> (recursive directory)<br><code>contracts/senders/CustomSender.sol</code><br><code>contracts/ccip/CCIPDefensiveReceiverUpgradeable.sol</code><br><code>contracts/utils/OraclePool.sol</code> |
| <a href="https://github.com/Aphyla/chainlink-csr/commit/f26939ca5a9ee0e4642d45459d695fb1b32a3d39"><code>f26939ca5a9ee0e4642d45459d695fb1b32a3d39</code></a> | September 4, 2024 | <code>contracts/senders/CustomSender.sol</code><br><code>contracts/ccip/CCIPDefensiveReceiverUpgradeable.sol</code> |
| <a href="https://github.com/Aphyla/chainlink-csr/commit/9566cacf411d2f8324b84d152b82f5ec809abd01"><code>9566cacf411d2f8324b84d152b82f5ec809abd01</code></a> | September 10, 2024 | <code>contracts/utils/OraclePool.sol</code> |
| <a href="https://github.com/Aphyla/chainlink-csr/commit/eff98953158d96e54f7d8135df7786d08eb888e2"><code>eff98953158d96e54f7d8135df7786d08eb888e2</code></a> | March 12, 2025 | <code>contracts/senders/CustomSender.sol</code><br><code>contracts/senders/CustomSenderReferral.sol</code><br><code>contracts/interfaces/ICustomSenderReferral.sol</code> |

## Lido Community Staking Module Audit (Revision 3.0)

- Report: [ackee-lido-csm-2025-04.md](<reports/ackee-lido-csm-2025-04.md>)
- Auditor: Ackee Blockchain Security
- Date: 2025-04-08
- Description: Updated edition of the Community Staking Module security review that adds revision 3.0: a review of the removal of validator slashing reporting from CSVerifier ahead of Pectra, with deployment verification of the new CSVerifier. Earlier revisions cover all of src except interfaces and the CSMSettleELStealingPenalty Easy Track factory.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/8ce9441dce1001c93d75d065f051013ad5908976"><code>8ce9441dce1001c93d75d065f051013ad5908976</code></a> | July 16, 2024 | <code>src</code> (recursive directory)<br><code>src/interfaces</code> (recursive directory) (explicitly not audited) |
| <a href="https://github.com/lidofinance/staking-modules/commit/347496df916c3b987a7f3fe8b0bd85c9b62ad730"><code>347496df916c3b987a7f3fe8b0bd85c9b62ad730</code></a> | October 4, 2024 | <code>src</code> (recursive directory) |
| <a href="https://github.com/lidofinance/staking-modules/commit/3469910c0d29a54b37d0c4de3cf527a3e7be2099"><code>3469910c0d29a54b37d0c4de3cf527a3e7be2099</code></a> | January 17, 2025 | <code>src/CSVerifier.sol</code> |

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/13f78f1ec44436abfb1b2a55f640e2178f79d029"><code>13f78f1ec44436abfb1b2a55f640e2178f79d029</code></a> | July 22, 2024 | <code>contracts/EVMScriptFactories/CSMSettleELStealingPenalty.sol</code> |

## Lido EasyTrack Security Audit Report

- Report: [mixbytes-lido-easy-track-rmc-2025-05.md](<reports/mixbytes-lido-easy-track-rmc-2025-05.md>)
- Auditor: MixBytes
- Date: 2025-05-13
- Description: Audit of the Easy Track EVMScript factories for the MEV Boost Relay Allowed List (add, edit and remove relays) and their input-validation library in lidofinance/easy-track. No issues were found.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/96606b69371268e5e3db3175bd1004d55c033a31"><code>96606b69371268e5e3db3175bd1004d55c033a31</code></a> | March 21, 2025 | <code>contracts/EVMScriptFactories/AddMEVBoostRelays.sol</code><br><code>contracts/EVMScriptFactories/EditMEVBoostRelays.sol</code><br><code>contracts/EVMScriptFactories/RemoveMEVBoostRelays.sol</code><br><code>contracts/libraries/MEVBoostRelaysInputUtils.sol</code> |

## Lido CSM Security Audit Report (July 2025 update)

- Report: [mixbytes-lido-csm-2025-07.md](<reports/mixbytes-lido-csm-2025-07.md>)
- Auditor: MixBytes
- Date: 2025-07-18
- Description: Updated edition of the Community Staking Module audit covering the CSM contracts, related Lido core contracts, two Easy Track factories and DataBus. It adds the review of two later CSVerifier updates and of the vote script rotating the verifier.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/a898d045b63303294752d1a60ad9dfe8d8ba69ca"><code>a898d045b63303294752d1a60ad9dfe8d8ba69ca</code></a> | August 7, 2024 | <code>src/CSFeeDistributor.sol</code><br><code>src/CSAccounting.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSEarlyAdoption.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/AssetRecoverer.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/0e4b33a2a0c8679319c4befd0c92c84107fa2bd1"><code>0e4b33a2a0c8679319c4befd0c92c84107fa2bd1</code></a> | September 13, 2024 | <code>src/CSFeeDistributor.sol</code><br><code>src/CSAccounting.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSEarlyAdoption.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/AssetRecoverer.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/cdc6e335ae907a5ba1160091824ce2ebe2e0842f"><code>cdc6e335ae907a5ba1160091824ce2ebe2e0842f</code></a> | September 26, 2024 | <code>src/CSFeeDistributor.sol</code><br><code>src/CSAccounting.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSEarlyAdoption.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/AssetRecoverer.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/9c7d014844395b37a64b3ca4ed5dc27de0af23a5"><code>9c7d014844395b37a64b3ca4ed5dc27de0af23a5</code></a> | October 1, 2024 | <code>src/CSFeeDistributor.sol</code><br><code>src/CSAccounting.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSEarlyAdoption.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/AssetRecoverer.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/347496df916c3b987a7f3fe8b0bd85c9b62ad730"><code>347496df916c3b987a7f3fe8b0bd85c9b62ad730</code></a> | October 4, 2024 | <code>src/CSFeeDistributor.sol</code><br><code>src/CSAccounting.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSEarlyAdoption.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/AssetRecoverer.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/3469910c0d29a54b37d0c4de3cf527a3e7be2099"><code>3469910c0d29a54b37d0c4de3cf527a3e7be2099</code></a> | January 17, 2025 | <code>src/CSVerifier.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/d29a0bf4dac8d78550016beb82dbf16431db5ced"><code>d29a0bf4dac8d78550016beb82dbf16431db5ced</code></a> | June 30, 2025 | <code>src/CSVerifier.sol</code> |

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/fafa232a7b3522fdee5600c345b5186b4bcb7ada"><code>fafa232a7b3522fdee5600c345b5186b4bcb7ada</code></a> | July 19, 2024 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/1ffbb7e49e112fcac678f59bf63ba57a7e522874"><code>1ffbb7e49e112fcac678f59bf63ba57a7e522874</code></a> | September 25, 2024 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/common/lib/MinFirstAllocationStrategy.sol</code> |

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/6d63d68f8d01668114dc46e170a24e400976d950"><code>6d63d68f8d01668114dc46e170a24e400976d950</code></a> | April 15, 2024 | <code>contracts/EVMScriptFactories/UpdateTargetValidatorLimits.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/13f78f1ec44436abfb1b2a55f640e2178f79d029"><code>13f78f1ec44436abfb1b2a55f640e2178f79d029</code></a> | July 22, 2024 | <code>contracts/EVMScriptFactories/CSMSettleELStealingPenalty.sol</code> |

### Repository: <a href="https://github.com/lidofinance/data-bus"><code>lidofinance/data-bus</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/data-bus/commit/638933f0e0740e049328b6e2dba616a4b93d1e64"><code>638933f0e0740e049328b6e2dba616a4b93d1e64</code></a> | August 14, 2024 | <code>contracts/DataBus.sol</code> |

## Security Review Report NM-0530 - Lido Accounting Zk Oracle built on Succint SP1

- Report: [nethermind-lido-accounting-zk-oracle-nm-0530-2025-07.md](<reports/nethermind-lido-accounting-zk-oracle-nm-0530-2025-07.md>)
- Auditor: Nethermind Security
- Date: 2025-07-17
- Description: Nethermind Security review of the Lido Accounting SP1 zk oracle: the Sp1LidoAccountingReportContract Solidity contracts, the SP1 zkVM program and shared circuit logic in Rust, and the deployment scripts. One High under-constraint finding in the circuit logic was fixed before the final commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/sp1-lido-accounting-zk"><code>lidofinance/sp1-lido-accounting-zk</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/sp1-lido-accounting-zk/blob/303a0ef0484def3ab7c134f9a47e1ea353307008/contracts/src/ISecondOpinionOracle.sol"><code>303a0ef0484def3ab7c134f9a47e1ea353307008</code></a> | June 16, 2025 | <code>contracts/src/ISecondOpinionOracle.sol</code><br><code>contracts/src/PausableUntil.sol</code><br><code>contracts/src/Sp1LidoAccountingReportContract.sol</code><br><code>crates/program/src/bin/main.rs</code> (zk)<br><code>crates/shared/src/lib/circuit_logic/input_verification.rs</code> (zk)<br><code>crates/shared/src/lib/circuit_logic/io.rs</code> (zk)<br><code>crates/shared/src/lib/circuit_logic/report.rs</code> (zk)<br><code>crates/shared/src/lib/circuit_logic.rs</code> (zk)<br><code>crates/shared/src/lib/io/eth_io.rs</code> (zk)<br><code>crates/shared/src/lib/io/program_io.rs</code> (zk)<br><code>crates/shared/src/lib/io/serde_utils.rs</code> (zk)<br><code>crates/shared/src/lib/eth_consensus_layer.rs</code> (zk)<br><code>crates/shared/src/lib/eth_execution_layer.rs</code> (zk)<br><code>crates/shared/src/lib/eth_spec.rs</code> (zk)<br><code>crates/shared/src/lib/io.rs</code> (zk)<br><code>crates/shared/src/lib/lib.rs</code> (zk)<br><code>crates/shared/src/lib/lido.rs</code> (zk)<br><code>crates/shared/src/lib/merkle_proof.rs</code> (zk)<br><code>crates/shared/src/lib/util.rs</code> (zk)<br><code>justfile</code> (other)<br><code>contracts/script/Deploy.s.sol</code> (other)<br><code>crates/dev_script/src/bin/deploy.rs</code> (other)<br><code>crates/dev_script/src/lib/scripts/deploy.rs</code> (other)<br><code>crates/script/src/lib/deploy.rs</code> (other) |
| <a href="https://github.com/lidofinance/sp1-lido-accounting-zk/blob/06bb68acdc86b3722ccb4be726f271a7f26a3b59/contracts/src/Sp1LidoAccountingReportContract.sol"><code>06bb68acdc86b3722ccb4be726f271a7f26a3b59</code></a> | July 17, 2025 | <code>contracts/src/Sp1LidoAccountingReportContract.sol</code><br><code>crates/program/src/bin/main.rs</code> (zk)<br><code>crates/shared/src/lib/circuit_logic/input_verification.rs</code> (zk)<br><code>crates/shared/src/lib/circuit_logic/report.rs</code> (zk)<br><code>crates/shared/src/lib/io/eth_io.rs</code> (zk)<br><code>crates/shared/src/lib/io/program_io.rs</code> (zk)<br><code>crates/shared/src/lib/eth_consensus_layer.rs</code> (zk)<br><code>crates/shared/src/lib/eth_spec.rs</code> (zk)<br><code>crates/shared/src/lib/lido.rs</code> (zk)<br><code>crates/shared/src/lib/merkle_proof.rs</code> (zk)<br><code>crates/shared/src/lib/util.rs</code> (zk)<br><code>justfile</code> (other)<br><code>contracts/script/Deploy.s.sol</code> (other)<br><code>crates/dev_script/src/bin/deploy.rs</code> (other)<br><code>crates/dev_script/src/lib/scripts/deploy.rs</code> (other)<br><code>crates/script/src/lib/deploy.rs</code> (other) |

## Security Review For Mellow Protocol

- Report: [sherlock-lido-mellow-core-vaults-2025-07.md](<reports/sherlock-lido-mellow-core-vaults-2025-07.md>)
- Auditor: Sherlock
- Description: Public Sherlock audit contest of the Mellow flexible-vaults (Core Vaults) contracts: vaults, subvaults, queues, managers, hooks, oracle, verifiers and factories. Fixes were reviewed up to a final commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/c2d66f36333d9f29457399fa54ddc68079d7b0a9"><code>c2d66f36333d9f29457399fa54ddc68079d7b0a9</code></a> | July 14, 2025 | <code>src/factories/Factory.sol</code><br><code>src/hooks/BasicRedeemHook.sol</code><br><code>src/hooks/LidoDepositHook.sol</code><br><code>src/hooks/RedirectingDepositHook.sol</code><br><code>src/libraries/FenwickTreeLibrary.sol</code><br><code>src/libraries/ShareManagerFlagLibrary.sol</code><br><code>src/libraries/SlotLibrary.sol</code><br><code>src/libraries/TransferLibrary.sol</code><br><code>src/managers/BasicShareManager.sol</code><br><code>src/managers/FeeManager.sol</code><br><code>src/managers/RiskManager.sol</code><br><code>src/managers/ShareManager.sol</code><br><code>src/managers/TokenizedShareManager.sol</code><br><code>src/modules/ACLModule.sol</code><br><code>src/modules/BaseModule.sol</code><br><code>src/modules/CallModule.sol</code><br><code>src/modules/ShareModule.sol</code><br><code>src/modules/SubvaultModule.sol</code><br><code>src/modules/VaultModule.sol</code><br><code>src/modules/VerifierModule.sol</code><br><code>src/oracles/Oracle.sol</code><br><code>src/permissions/BitmaskVerifier.sol</code><br><code>src/permissions/Consensus.sol</code><br><code>src/permissions/MellowACL.sol</code><br><code>src/permissions/protocols/EigenLayerVerifier.sol</code><br><code>src/permissions/protocols/ERC20Verifier.sol</code><br><code>src/permissions/protocols/OwnedCustomVerifier.sol</code><br><code>src/permissions/protocols/SymbioticVerifier.sol</code><br><code>src/permissions/Verifier.sol</code><br><code>src/queues/DepositQueue.sol</code><br><code>src/queues/Queue.sol</code><br><code>src/queues/RedeemQueue.sol</code><br><code>src/queues/SignatureDepositQueue.sol</code><br><code>src/queues/SignatureQueue.sol</code><br><code>src/queues/SignatureRedeemQueue.sol</code><br><code>src/vaults/Subvault.sol</code><br><code>src/vaults/VaultConfigurator.sol</code><br><code>src/vaults/Vault.sol</code> |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/72f689f965e4ac1a4c2bcfb645a8b5416cf740c7"><code>72f689f965e4ac1a4c2bcfb645a8b5416cf740c7</code></a> | August 22, 2025 | <code>src/hooks/BasicRedeemHook.sol</code><br><code>src/libraries/ShareManagerFlagLibrary.sol</code><br><code>src/libraries/TransferLibrary.sol</code><br><code>src/managers/BasicShareManager.sol</code><br><code>src/managers/FeeManager.sol</code><br><code>src/managers/RiskManager.sol</code><br><code>src/managers/ShareManager.sol</code><br><code>src/managers/TokenizedShareManager.sol</code><br><code>src/modules/ShareModule.sol</code><br><code>src/oracles/Oracle.sol</code><br><code>src/permissions/Consensus.sol</code><br><code>src/permissions/Verifier.sol</code><br><code>src/queues/DepositQueue.sol</code><br><code>src/queues/RedeemQueue.sol</code><br><code>src/queues/SignatureDepositQueue.sol</code><br><code>src/queues/SignatureQueue.sol</code><br><code>src/queues/SignatureRedeemQueue.sol</code><br><code>src/vaults/Subvault.sol</code><br><code>src/vaults/Vault.sol</code> |

## Lido Dual Governance v1.0.1 Hotfix Security Assessment &amp; Formal Verification Report

- Report: [certora-lido-dual-governance-v1.0.1-hotfix-2025-08.md](<reports/certora-lido-dual-governance-v1.0.1-hotfix-2025-08.md>)
- Auditor: Certora
- Description: Certora review and formal verification of the Dual Governance v1.0.1 hotfix, which prevents Escrow.startRageQuitExtensionPeriod() from being called more than once. The scope is the smart contract changes of the hotfix commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/dual-governance"><code>lidofinance/dual-governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/dual-governance/blob/0d31f5b3dbe0a553887604a2d5755d14033b8e3d/contracts/Escrow.sol"><code>0d31f5b3dbe0a553887604a2d5755d14033b8e3d</code></a> | July 25, 2025 | <code>contracts/Escrow.sol</code><br><code>contracts/libraries/EscrowState.sol</code> |

## Lido Finance Smart Contract Security Assessment

- Report: [code4rena-lido-csm-v2-2025-08.md](<reports/code4rena-lido-csm-v2-2025-08.md>)
- Auditor: Code4rena
- Description: Competitive audit of the Lido Community Staking Module v2 Solidity contracts, taken from a pinned commit of the community-staking-module repository. It reported no High or Medium vulnerabilities.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/d63d123f24e2ed2fb2f039238e7562a3d61532b2"><code>d63d123f24e2ed2fb2f039238e7562a3d61532b2</code></a> | July 10, 2025 | <code>src/CSAccounting.sol</code><br><code>src/CSEjector.sol</code><br><code>src/CSExitPenalties.sol</code><br><code>src/CSFeeDistributor.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSParametersRegistry.sol</code><br><code>src/CSStrikes.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/PermissionlessGate.sol</code><br><code>src/VettedGate.sol</code><br><code>src/VettedGateFactory.sol</code><br><code>src/abstract/AssetRecoverer.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/ExitTypes.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/base-oracle/interfaces/IConsensusContract.sol</code><br><code>src/lib/base-oracle/interfaces/IReportAsyncProcessor.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code><br><code>src/interfaces</code> (recursive directory) (explicitly not audited) |

### Repository: <a href="https://github.com/code-423n4/2025-07-lido-finance"><code>code-423n4/2025-07-lido-finance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

## Lido V3

- Report: [consensys-diligence-lido-v3-2025-08.md](<reports/consensys-diligence-lido-v3-2025-08.md>)
- Auditor: Consensys Diligence
- Description: Security review of the Lido V3 stVaults contracts (StakingVault, VaultHub, OperatorGrid, LazyOracle, PredepositGuarantee, Dashboard) in lidofinance/core, with invariant fuzzing. A fix review and re-audit followed over a series of audit-fix pull requests up to the final commit.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/22cab0f0372015f2d2fce8bede64e98beae28571"><code>22cab0f0372015f2d2fce8bede64e98beae28571</code></a> | June 17, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.25/utils/AccessControlConfirmable.sol</code><br><code>contracts/0.8.25/utils/Confirmations.sol</code><br><code>contracts/0.8.25/utils/Confirmable2Addresses.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/88ce9647db982414133e5bab80aac399cb930106"><code>88ce9647db982414133e5bab80aac399cb930106</code></a> | October 7, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/25c2be321bae1b379ee477db96714ab9a3aebf90"><code>25c2be321bae1b379ee477db96714ab9a3aebf90</code></a> | October 19, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/b9839f5110bb7faf6e78892c2649c93b09c32883"><code>b9839f5110bb7faf6e78892c2649c93b09c32883</code></a> | October 24, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/79870b4809fb48d6f8dc4b72edf3670826928b2f"><code>79870b4809fb48d6f8dc4b72edf3670826928b2f</code></a> | October 29, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/ebf1a000ca75ab2926b3cb9a74549b361d37bedf"><code>ebf1a000ca75ab2926b3cb9a74549b361d37bedf</code></a> | November 2, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/6c7ee2c1d39f008fa7d2d7de5c983dcfe8d7718c"><code>6c7ee2c1d39f008fa7d2d7de5c983dcfe8d7718c</code></a> | November 7, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/fa220d9ea25a24c526419e846c7193124a58d768"><code>fa220d9ea25a24c526419e846c7193124a58d768</code></a> | November 10, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/83616971c3dedfa50b9775b6b9418c69a0320987"><code>83616971c3dedfa50b9775b6b9418c69a0320987</code></a> | November 11, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/17e854ac4315053fe6a9023c65009244d83872e3"><code>17e854ac4315053fe6a9023c65009244d83872e3</code></a> | November 18, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/b98371488eb9479cf072bd6c2b682a59c5dd71d8"><code>b98371488eb9479cf072bd6c2b682a59c5dd71d8</code></a> | November 26, 2025 | <code>contracts/0.8.25/vaults</code> (recursive directory) |
| <a href="https://github.com/lidofinance/core/commit/33f2f59156697aae93cdea2d0984de7be347e3af"><code>33f2f59156697aae93cdea2d0984de7be347e3af</code></a> | January 9, 2026 | <code>contracts/0.8.25/vaults</code> (recursive directory) |

## Dual Governance escrow fix review and deployment validation

- Report: [statemind-lido-dual-governance-escrow-fix-review-2025-08.md](<reports/statemind-lido-dual-governance-escrow-fix-review-2025-08.md>)
- Auditor: Statemind
- Date: 2025-08-19
- Description: Statemind review of the Dual Governance Escrow fix, of the upgrade omnibus and state verifier service contracts, and validation that the deployed contracts match the audited commit. The listed Dual Governance contracts, libraries and types and the two mainnet escrow-upgrade scripts are covered at one commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/dual-governance"><code>lidofinance/dual-governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/dual-governance/blob/8c77d57a4c415bb69c6873d174be7c30b1103907/contracts/DualGovernance.sol"><code>8c77d57a4c415bb69c6873d174be7c30b1103907</code></a> | August 11, 2025 | <code>contracts/DualGovernance.sol</code><br><code>contracts/EmergencyProtectedTimelock.sol</code><br><code>contracts/Escrow.sol</code><br><code>contracts/Executor.sol</code><br><code>contracts/ImmutableDualGovernanceConfigProvider.sol</code><br><code>contracts/ResealManager.sol</code><br><code>contracts/TimelockedGovernance.sol</code><br><code>contracts/committees/HashConsensus.sol</code><br><code>contracts/committees/ProposalsList.sol</code><br><code>contracts/committees/TiebreakerCoreCommittee.sol</code><br><code>contracts/committees/TiebreakerSubCommittee.sol</code><br><code>contracts/libraries/AssetsAccounting.sol</code><br><code>contracts/libraries/DualGovernanceConfig.sol</code><br><code>contracts/libraries/DualGovernanceStateMachine.sol</code><br><code>contracts/libraries/DualGovernanceStateTransitions.sol</code><br><code>contracts/libraries/EmergencyProtection.sol</code><br><code>contracts/libraries/EnumerableProposals.sol</code><br><code>contracts/libraries/EscrowState.sol</code><br><code>contracts/libraries/ExecutableProposals.sol</code><br><code>contracts/libraries/ExternalCalls.sol</code><br><code>contracts/libraries/Proposers.sol</code><br><code>contracts/libraries/Resealer.sol</code><br><code>contracts/libraries/SealableCalls.sol</code><br><code>contracts/libraries/Tiebreaker.sol</code><br><code>contracts/libraries/TimelockState.sol</code><br><code>contracts/libraries/WithdrawalsBatchesQueue.sol</code><br><code>contracts/types/Duration.sol</code><br><code>contracts/types/ETHValue.sol</code><br><code>contracts/types/IndexOneBased.sol</code><br><code>contracts/types/PercentD16.sol</code><br><code>contracts/types/SharesValue.sol</code><br><code>contracts/types/Timestamp.sol</code><br><code>scripts/escrow-upgrade/mainnet/DGUpgradeOmnibusMainnet.sol</code><br><code>scripts/escrow-upgrade/mainnet/DGUpgradeStateVerifierMainnet.sol</code> |

## Lido CSM v2 Audit

- Report: [ackee-lido-csm-v2-2025-09.md](<reports/ackee-lido-csm-v2-2025-09.md>)
- Auditor: Ackee Blockchain Security
- Date: 2025-09-22
- Description: Security review with fuzzing of Lido Community Staking Module v2 (all Solidity files in src except interfaces), followed by a fix review, a focused review of the CSVerifier proving logic, a review of later changes and a mainnet deployment verification. Two High findings in CSModule were fixed in the fix-review revision.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/59dc7845660bef7299bf8cc97f9c831f5588a8ba"><code>59dc7845660bef7299bf8cc97f9c831f5588a8ba</code></a> | May 26, 2025 | <code>src</code> (recursive directory)<br><code>src/CSModule.sol</code><br><code>src/interfaces</code> (recursive directory) (explicitly not audited) |
| <a href="https://github.com/lidofinance/staking-modules/commit/d63d123f24e2ed2fb2f039238e7562a3d61532b2"><code>d63d123f24e2ed2fb2f039238e7562a3d61532b2</code></a> | July 10, 2025 | <code>src</code> (recursive directory)<br><code>src/CSModule.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/0e4b562719cca51070c9cede5e5a8505eca18684"><code>0e4b562719cca51070c9cede5e5a8505eca18684</code></a> | September 8, 2025 | <code>src</code> (recursive directory)<br><code>src/CSModule.sol</code><br><code>src/interfaces</code> (recursive directory) (explicitly not audited) |

## Lido Triggerable Withdrawals Audit

- Report: [ackee-lido-triggerable-withdrawals-2025-09.md](<reports/ackee-lido-triggerable-withdrawals-2025-09.md>)
- Auditor: Ackee Blockchain Security
- Date: 2025-09-16
- Description: Security review with fuzzing of the Lido core Triggerable Withdrawals (EIP-7002) contracts, followed by a fix review and a review of later changes to ValidatorExitDelayVerifier. Findings ranged from Info to Low severity.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/8beee976ff15472e2ab01fb0247741989ca691ef"><code>8beee976ff15472e2ab01fb0247741989ca691ef</code></a> | June 5, 2025 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/ValidatorExitDelayVerifier.sol</code><br><code>contracts/0.8.25/lib/BeaconTypes.sol</code><br><code>contracts/0.8.25/lib/GIndex.sol</code><br><code>contracts/0.8.25/lib/SSZ.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/TriggerableWithdrawalsGateway.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7002.sol</code><br><code>contracts/0.8.9/lib/ExitLimitUtils.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/628c8736d12478fc9e9a7dcba7dc2e7e6ebb8715"><code>628c8736d12478fc9e9a7dcba7dc2e7e6ebb8715</code></a> | June 9, 2025 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/ValidatorExitDelayVerifier.sol</code><br><code>contracts/0.8.25/lib/BeaconTypes.sol</code><br><code>contracts/0.8.25/lib/GIndex.sol</code><br><code>contracts/0.8.25/lib/SSZ.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/TriggerableWithdrawalsGateway.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7002.sol</code><br><code>contracts/0.8.9/lib/ExitLimitUtils.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/cfa0c6a3605aabed41d0200d6a7c32d6b71e91b4"><code>cfa0c6a3605aabed41d0200d6a7c32d6b71e91b4</code></a> | July 17, 2025 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/ValidatorExitDelayVerifier.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/TriggerableWithdrawalsGateway.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7002.sol</code><br><code>contracts/0.8.9/lib/ExitLimitUtils.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/common/lib/BeaconTypes.sol</code><br><code>contracts/common/lib/GIndex.sol</code><br><code>contracts/common/lib/SSZ.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/acf3188c79e5616ef7594999f606473214e10f6b"><code>acf3188c79e5616ef7594999f606473214e10f6b</code></a> | August 27, 2025 | <code>contracts/0.8.25/ValidatorExitDelayVerifier.sol</code> |

## Lido Easy Track Security Audit Report

- Report: [mixbytes-lido-easy-track-2025-09.md](<reports/mixbytes-lido-easy-track-2025-09.md>)
- Auditor: MixBytes
- Date: 2025-09-16
- Description: Audit of the Easy Track EVMScript factories that submit validator exit request hashes for the Curated and Simple DVT modules, and their validation library, in lidofinance/easy-track. Only low-severity issues were found and fixed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/941c1dd6231b9bbb6ae42291b0696ecb1bc26a40"><code>941c1dd6231b9bbb6ae42291b0696ecb1bc26a40</code></a> | June 23, 2025 | <code>contracts/EVMScriptFactories/CuratedSubmitExitRequestHashes.sol</code><br><code>contracts/EVMScriptFactories/SDVTSubmitExitRequestHashes.sol</code><br><code>contracts/libraries/SubmitExitRequestHashesUtils.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/860a2f6a61288a237ac1912c70385660bb0ecefe"><code>860a2f6a61288a237ac1912c70385660bb0ecefe</code></a> | June 27, 2025 | <code>contracts/EVMScriptFactories/CuratedSubmitExitRequestHashes.sol</code><br><code>contracts/EVMScriptFactories/SDVTSubmitExitRequestHashes.sol</code><br><code>contracts/libraries/SubmitExitRequestHashesUtils.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/b1d96bd02ff3f0ad07602bc3dce0ab3eae4aacfd"><code>b1d96bd02ff3f0ad07602bc3dce0ab3eae4aacfd</code></a> | July 4, 2025 | <code>contracts/EVMScriptFactories/CuratedSubmitExitRequestHashes.sol</code><br><code>contracts/EVMScriptFactories/SDVTSubmitExitRequestHashes.sol</code><br><code>contracts/libraries/SubmitExitRequestHashesUtils.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/a4bbe78934bdec534c4b78871f0bdce57467eab1"><code>a4bbe78934bdec534c4b78871f0bdce57467eab1</code></a> | July 10, 2025 | <code>contracts/EVMScriptFactories/CuratedSubmitExitRequestHashes.sol</code><br><code>contracts/EVMScriptFactories/SDVTSubmitExitRequestHashes.sol</code><br><code>contracts/libraries/SubmitExitRequestHashesUtils.sol</code> |

## Lido Easy Track CSM v2 Security Audit Report

- Report: [mixbytes-lido-easy-track-csm-v2-2025-09.md](<reports/mixbytes-lido-easy-track-csm-v2-2025-09.md>)
- Auditor: MixBytes
- Date: 2025-09-19
- Description: Audit of the CSMSetVettedGateTree Easy Track EVMScript factory, which lets a trusted caller update the Merkle tree root and CID of the Community Staking Module v2 VettedGate contract.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/12cd20d95272a73338a084bb4a40a6fd8c3ec472"><code>12cd20d95272a73338a084bb4a40a6fd8c3ec472</code></a> | July 17, 2025 | <code>contracts/EVMScriptFactories/CSMSetVettedGateTree.sol</code> |

## Lido WstETH Staker Security Audit Report

- Report: [mixbytes-lido-wsteth-staker-2025-09.md](<reports/mixbytes-lido-wsteth-staker-2025-09.md>)
- Auditor: MixBytes
- Date: 2025-09-10
- Description: Audit of WstethStaker, a stateless immutable helper in lidofinance/si-lidity that stakes ETH into Lido with a referral and returns wstETH in one transaction. No findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/si-lidity"><code>lidofinance/si-lidity</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/si-lidity/commit/97e0f166baf638e082a2dcf72fe2ec3ba73e5ddb"><code>97e0f166baf638e082a2dcf72fe2ec3ba73e5ddb</code></a> | September 9, 2025 | <code>si-contracts/0.8.25/WstethStaker.sol</code> |

## Security Review Report NM-0587 Mellow Protocol

- Report: [nethermind-lido-mellow-core-vaults-nm-0587-2025-09.md](<reports/nethermind-lido-mellow-core-vaults-nm-0587-2025-09.md>)
- Auditor: Nethermind Security
- Date: 2025-09-03
- Description: End-to-end security review of the Mellow flexible-vaults core contracts (Vault, Subvault, queues, Oracle, Verifier, share, fee and risk managers), with fixes verified at a final commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/69413d545f788c0ad4ff7fe08085fb55589c5c61"><code>69413d545f788c0ad4ff7fe08085fb55589c5c61</code></a> | July 28, 2025 | <code>src/permissions/BitmaskVerifier.sol</code><br><code>src/permissions/Consensus.sol</code><br><code>src/permissions/Verifier.sol</code><br><code>src/permissions/MellowACL.sol</code><br><code>src/permissions/protocols/EigenLayerVerifier.sol</code><br><code>src/permissions/protocols/OwnedCustomVerifier.sol</code><br><code>src/permissions/protocols/ERC20Verifier.sol</code><br><code>src/permissions/protocols/SymbioticVerifier.sol</code><br><code>src/strategies/SymbioticStrategy.sol</code><br><code>src/queues/SignatureDepositQueue.sol</code><br><code>src/queues/RedeemQueue.sol</code><br><code>src/queues/SignatureQueue.sol</code><br><code>src/queues/Queue.sol</code><br><code>src/queues/DepositQueue.sol</code><br><code>src/queues/SignatureRedeemQueue.sol</code><br><code>src/managers/TokenizedShareManager.sol</code><br><code>src/managers/RiskManager.sol</code><br><code>src/managers/ShareManager.sol</code><br><code>src/managers/FeeManager.sol</code><br><code>src/managers/BasicShareManager.sol</code><br><code>src/hooks/LidoDepositHook.sol</code><br><code>src/hooks/RedirectingDepositHook.sol</code><br><code>src/hooks/BasicRedeemHook.sol</code><br><code>src/libraries/TransferLibrary.sol</code><br><code>src/libraries/ShareManagerFlagLibrary.sol</code><br><code>src/libraries/SlotLibrary.sol</code><br><code>src/libraries/FenwickTreeLibrary.sol</code><br><code>src/interfaces/permissions/IMellowACL.sol</code><br><code>src/interfaces/permissions/IConsensus.sol</code><br><code>src/interfaces/permissions/IVerifier.sol</code><br><code>src/interfaces/permissions/ICustomVerifier.sol</code><br><code>src/interfaces/queues/IQueue.sol</code><br><code>src/interfaces/queues/IRedeemQueue.sol</code><br><code>src/interfaces/queues/IDepositQueue.sol</code><br><code>src/interfaces/queues/ISignatureQueue.sol</code><br><code>src/interfaces/managers/IRiskManager.sol</code><br><code>src/interfaces/managers/ITokenizedShareManager.sol</code><br><code>src/interfaces/managers/IShareManager.sol</code><br><code>src/interfaces/managers/IFeeManager.sol</code><br><code>src/interfaces/hooks/IHook.sol</code><br><code>src/interfaces/hooks/IRedeemHook.sol</code><br><code>src/interfaces/factories/IFactory.sol</code><br><code>src/interfaces/factories/IFactoryEntity.sol</code><br><code>src/interfaces/oracles/IOracle.sol</code><br><code>src/interfaces/external/symbiotic/ISymbioticRegistry.sol</code><br><code>src/interfaces/external/symbiotic/ISymbioticVault.sol</code><br><code>src/interfaces/external/symbiotic/ISymbioticStakerRewards.sol</code><br><code>src/interfaces/external/eigen-layer/IRewardsCoordinator.sol</code><br><code>src/interfaces/external/eigen-layer/IDelegationManager.sol</code><br><code>src/interfaces/external/eigen-layer/IAllocationManager.sol</code><br><code>src/interfaces/external/eigen-layer/ISignatureUtils.sol</code><br><code>src/interfaces/external/eigen-layer/IStrategy.sol</code><br><code>src/interfaces/external/eigen-layer/IStrategyManager.sol</code><br><code>src/interfaces/external/tokens/IWSTETH.sol</code><br><code>src/interfaces/external/tokens/IWETH.sol</code><br><code>src/interfaces/modules/IVerifierModule.sol</code><br><code>src/interfaces/modules/IBaseModule.sol</code><br><code>src/interfaces/modules/IShareModule.sol</code><br><code>src/interfaces/modules/IACLModule.sol</code><br><code>src/interfaces/modules/IVaultModule.sol</code><br><code>src/interfaces/modules/ISubvaultModule.sol</code><br><code>src/interfaces/modules/ICallModule.sol</code><br><code>src/factories/Factory.sol</code><br><code>src/oracles/Oracle.sol</code><br><code>src/vaults/Subvault.sol</code><br><code>src/vaults/VaultConfigurator.sol</code><br><code>src/vaults/Vault.sol</code><br><code>src/modules/VerifierModule.sol</code><br><code>src/modules/SubvaultModule.sol</code><br><code>src/modules/ACLModule.sol</code><br><code>src/modules/CallModule.sol</code><br><code>src/modules/ShareModule.sol</code><br><code>src/modules/VaultModule.sol</code><br><code>src/modules/BaseModule.sol</code> |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/60c462d6b006b19790b07c009b7a48aa3bcb3e96"><code>60c462d6b006b19790b07c009b7a48aa3bcb3e96</code></a> | August 12, 2025 | <code>src/oracles/OracleHelper.sol</code> |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/72f689f965e4ac1a4c2bcfb645a8b5416cf740c7"><code>72f689f965e4ac1a4c2bcfb645a8b5416cf740c7</code></a> | August 22, 2025 | <code>src/queues/SignatureDepositQueue.sol</code><br><code>src/queues/RedeemQueue.sol</code><br><code>src/queues/SignatureRedeemQueue.sol</code><br><code>src/managers/TokenizedShareManager.sol</code><br><code>src/managers/ShareManager.sol</code><br><code>src/managers/FeeManager.sol</code><br><code>src/managers/BasicShareManager.sol</code><br><code>src/interfaces/permissions/IVerifier.sol</code><br><code>src/interfaces/queues/IDepositQueue.sol</code><br><code>src/interfaces/queues/ISignatureQueue.sol</code><br><code>src/interfaces/managers/IRiskManager.sol</code><br><code>src/interfaces/managers/IShareManager.sol</code><br><code>src/oracles/OracleHelper.sol</code><br><code>src/oracles/Oracle.sol</code><br><code>src/vaults/Subvault.sol</code><br><code>src/vaults/Vault.sol</code><br><code>src/modules/ShareModule.sol</code> |

## Lido Triggerable Withdrawals and CSM V2

- Report: [statemind-lido-triggerable-withdrawals-csm-v2-2025-09.md](<reports/statemind-lido-triggerable-withdrawals-csm-v2-2025-09.md>)
- Auditor: Statemind
- Description: Audit of the Lido core Triggerable Withdrawals (EIP-7002) contracts, the Community Staking Module v2 contracts and the CSMSetVettedGateTree Easy Track factory. No critical or high severity issues were found; fixes were re-audited at the final commits.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/e36fee12cf8dec32c552ed1131c61f53f1914636"><code>e36fee12cf8dec32c552ed1131c61f53f1914636</code></a> | June 13, 2025 | <code>contracts/EVMScriptFactories/CSMSetVettedGateTree.sol</code> |

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/d63d123f24e2ed2fb2f039238e7562a3d61532b2"><code>d63d123f24e2ed2fb2f039238e7562a3d61532b2</code></a> | July 10, 2025 | <code>src/CSAccounting.sol</code><br><code>src/CSEjector.sol</code><br><code>src/CSExitPenalties.sol</code><br><code>src/CSFeeDistributor.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSParametersRegistry.sol</code><br><code>src/CSStrikes.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/PermissionlessGate.sol</code><br><code>src/VettedGate.sol</code><br><code>src/VettedGateFactory.sol</code><br><code>src/abstract/AssetRecoverer.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/ExitTypes.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/0e4b562719cca51070c9cede5e5a8505eca18684"><code>0e4b562719cca51070c9cede5e5a8505eca18684</code></a> | September 8, 2025 | <code>src/CSAccounting.sol</code><br><code>src/CSEjector.sol</code><br><code>src/CSExitPenalties.sol</code><br><code>src/CSFeeDistributor.sol</code><br><code>src/CSFeeOracle.sol</code><br><code>src/CSModule.sol</code><br><code>src/CSParametersRegistry.sol</code><br><code>src/CSStrikes.sol</code><br><code>src/CSVerifier.sol</code><br><code>src/PermissionlessGate.sol</code><br><code>src/VettedGate.sol</code><br><code>src/VettedGateFactory.sol</code><br><code>src/abstract/AssetRecoverer.sol</code><br><code>src/abstract/CSBondCore.sol</code><br><code>src/abstract/CSBondCurve.sol</code><br><code>src/abstract/CSBondLock.sol</code><br><code>src/abstract/ExitTypes.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/QueueLib.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code><br><code>src/lib/utils/PausableUntil.sol</code><br><code>src/lib/utils/Versioned.sol</code> |

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/8beee976ff15472e2ab01fb0247741989ca691ef"><code>8beee976ff15472e2ab01fb0247741989ca691ef</code></a> | June 5, 2025 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/ValidatorExitDelayVerifier.sol</code><br><code>contracts/0.8.25/lib/BeaconTypes.sol</code><br><code>contracts/0.8.25/lib/GIndex.sol</code><br><code>contracts/0.8.25/lib/SSZ.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/TriggerableWithdrawalsGateway.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7002.sol</code><br><code>contracts/0.8.9/lib/ExitLimitUtils.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/628c8736d12478fc9e9a7dcba7dc2e7e6ebb8715"><code>628c8736d12478fc9e9a7dcba7dc2e7e6ebb8715</code></a> | June 9, 2025 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/ValidatorExitDelayVerifier.sol</code><br><code>contracts/0.8.25/lib/BeaconTypes.sol</code><br><code>contracts/0.8.25/lib/GIndex.sol</code><br><code>contracts/0.8.25/lib/SSZ.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/TriggerableWithdrawalsGateway.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7002.sol</code><br><code>contracts/0.8.9/lib/ExitLimitUtils.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/eb47249b786c816678490e981b5eebe91f524b49"><code>eb47249b786c816678490e981b5eebe91f524b49</code></a> | June 17, 2025 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/ValidatorExitDelayVerifier.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/TriggerableWithdrawalsGateway.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7002.sol</code><br><code>contracts/0.8.9/lib/ExitLimitUtils.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/common/lib/BeaconTypes.sol</code><br><code>contracts/common/lib/GIndex.sol</code><br><code>contracts/common/lib/SSZ.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/cfa0c6a3605aabed41d0200d6a7c32d6b71e91b4"><code>cfa0c6a3605aabed41d0200d6a7c32d6b71e91b4</code></a> | July 17, 2025 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/ValidatorExitDelayVerifier.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/TriggerableWithdrawalsGateway.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7002.sol</code><br><code>contracts/0.8.9/lib/ExitLimitUtils.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/common/lib/BeaconTypes.sol</code><br><code>contracts/common/lib/GIndex.sol</code><br><code>contracts/common/lib/SSZ.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/acf3188c79e5616ef7594999f606473214e10f6b"><code>acf3188c79e5616ef7594999f606473214e10f6b</code></a> | August 27, 2025 | <code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/ValidatorExitDelayVerifier.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/StakingRouter.sol</code><br><code>contracts/0.8.9/TriggerableWithdrawalsGateway.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7002.sol</code><br><code>contracts/0.8.9/lib/ExitLimitUtils.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/common/lib/BeaconTypes.sol</code><br><code>contracts/common/lib/GIndex.sol</code><br><code>contracts/common/lib/SSZ.sol</code> |

## Security Review Report NM-0703 Mellow Oracle Submitter

- Report: [nethermind-lido-mellow-oracle-submitter-nm-0703-2025-11.md](<reports/nethermind-lido-mellow-oracle-submitter-nm-0703-2025-11.md>)
- Auditor: Nethermind Security
- Date: 2025-11-17
- Description: Security review of the OracleSubmitter contract, a Chainlink-compatible price feed adapter that submits and accepts reports on the Mellow flexible-vaults Oracle.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/d3bf39373357f9f2049eddda951c0428ce305b6c"><code>d3bf39373357f9f2049eddda951c0428ce305b6c</code></a> | November 2, 2025 | <code>src/oracles/OracleSubmitter.sol</code> |

## Security Review Report NM-0735 Mellow Swap Module

- Report: [nethermind-lido-mellow-swap-module-nm-0735-2025-11.md](<reports/nethermind-lido-mellow-swap-module-nm-0735-2025-11.md>)
- Auditor: Nethermind Security
- Date: 2025-11-19
- Description: Security review of the SwapModule contract, which executes permissioned token swaps for Mellow subvaults through whitelisted routers and CoW Protocol limit orders.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/688382ebb8860cb4e0b9336f9f2349e159ac3d05"><code>688382ebb8860cb4e0b9336f9f2349e159ac3d05</code></a> | November 13, 2025 | <code>src/utils/SwapModule.sol</code> |

## Lido V3 Formal Verification Report

- Report: [certora-lido-v3-formal-verification-2025-12.md](<reports/certora-lido-v3-formal-verification-2025-12.md>)
- Auditor: Certora
- Description: Formal verification with the Certora Prover of Lido V3 properties for Accounting, Burner, Lido, NodeOperatorsRegistry, VaultHub, LazyOracle, PredepositGuarantee and OperatorGrid in lidofinance/core. The work followed the code through a series of audit-fix commits from June to December 2025.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/22cab0f0372015f2d2fce8bede64e98beae28571"><code>22cab0f0372015f2d2fce8bede64e98beae28571</code></a> | June 17, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/de33222eb3fccdd15239a28093cb8ac4a682353e"><code>de33222eb3fccdd15239a28093cb8ac4a682353e</code></a> | September 7, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/4af82f0d0851ec514b32c9ce40c7ac0cd2915d69"><code>4af82f0d0851ec514b32c9ce40c7ac0cd2915d69</code></a> | September 17, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/d50d46573ff0254ea7d3a576cb59e31b2b186437"><code>d50d46573ff0254ea7d3a576cb59e31b2b186437</code></a> | September 28, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/88ce9647db982414133e5bab80aac399cb930106"><code>88ce9647db982414133e5bab80aac399cb930106</code></a> | October 7, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/25c2be321bae1b379ee477db96714ab9a3aebf90"><code>25c2be321bae1b379ee477db96714ab9a3aebf90</code></a> | October 19, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/b9839f5110bb7faf6e78892c2649c93b09c32883"><code>b9839f5110bb7faf6e78892c2649c93b09c32883</code></a> | October 24, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/79870b4809fb48d6f8dc4b72edf3670826928b2f"><code>79870b4809fb48d6f8dc4b72edf3670826928b2f</code></a> | October 29, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/33006a9c68d880a608b7b537ffde9c7abae0d3c6"><code>33006a9c68d880a608b7b537ffde9c7abae0d3c6</code></a> | November 2, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/6c7ee2c1d39f008fa7d2d7de5c983dcfe8d7718c"><code>6c7ee2c1d39f008fa7d2d7de5c983dcfe8d7718c</code></a> | November 7, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/b98371488eb9479cf072bd6c2b682a59c5dd71d8"><code>b98371488eb9479cf072bd6c2b682a59c5dd71d8</code></a> | November 26, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/nos/NodeOperatorsRegistry.sol</code><br><code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/OperatorGrid.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code><br><code>contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/Burner.sol</code><br><code>contracts/0.4.24/StETH.sol</code> |

## Lido LDO Revesting Security Audit Report

- Report: [mixbytes-lido-ldo-revesting-2025-12.md](<reports/mixbytes-lido-ldo-revesting-2025-12.md>)
- Auditor: MixBytes
- Date: 2025-12-20
- Description: Audit of the LDORevesting contract, which re-issues LDO through the Aragon TokenManager and assigns a new vesting schedule with a 1-year cliff and 2-year vesting period.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/ldo-revesting"><code>lidofinance/ldo-revesting</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/ldo-revesting/commit/6d7e4cb9e971dc4006927ac9ba5447254f9db7a8"><code>6d7e4cb9e971dc4006927ac9ba5447254f9db7a8</code></a> | December 20, 2025 | <code>src/LDORevesting.sol</code> |

## Security Review Report NM-0758 Mellow SyncDepositQueue

- Report: [nethermind-lido-mellow-sync-deposit-queue-nm-0758-2025-12.md](<reports/nethermind-lido-mellow-sync-deposit-queue-nm-0758-2025-12.md>)
- Auditor: Nethermind Security
- Date: 2025-12-09
- Description: Security review of the SyncDepositQueue and SyncQueue contracts, a synchronous deposit queue for Mellow flexible vaults that settles deposits instantly at a penalized oracle price.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/f4c311b73c3b2eaae01e8e668f6df2fef6aee048"><code>f4c311b73c3b2eaae01e8e668f6df2fef6aee048</code></a> | December 3, 2025 | <code>src/queues/SyncDepositQueue.sol</code><br><code>src/queues/SyncQueue.sol</code> |

## Lido V3 Security Assessment Report

- Report: [certora-lido-v3-2026-01.md](<reports/certora-lido-v3-2026-01.md>)
- Auditor: Certora
- Description: Manual security assessment of the Lido V3 stVaults implementation and its integration with the Lido core protocol in lidofinance/core, plus the stVaults Easy Track factories. The review followed the code through a series of audit-fix commits from June 2025 to January 2026.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/22cab0f0372015f2d2fce8bede64e98beae28571"><code>22cab0f0372015f2d2fce8bede64e98beae28571</code></a> | June 17, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/de33222eb3fccdd15239a28093cb8ac4a682353e"><code>de33222eb3fccdd15239a28093cb8ac4a682353e</code></a> | September 7, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/4af82f0d0851ec514b32c9ce40c7ac0cd2915d69"><code>4af82f0d0851ec514b32c9ce40c7ac0cd2915d69</code></a> | September 17, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/d50d46573ff0254ea7d3a576cb59e31b2b186437"><code>d50d46573ff0254ea7d3a576cb59e31b2b186437</code></a> | September 28, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/88ce9647db982414133e5bab80aac399cb930106"><code>88ce9647db982414133e5bab80aac399cb930106</code></a> | October 7, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/25c2be321bae1b379ee477db96714ab9a3aebf90"><code>25c2be321bae1b379ee477db96714ab9a3aebf90</code></a> | October 19, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/b9839f5110bb7faf6e78892c2649c93b09c32883"><code>b9839f5110bb7faf6e78892c2649c93b09c32883</code></a> | October 24, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/79870b4809fb48d6f8dc4b72edf3670826928b2f"><code>79870b4809fb48d6f8dc4b72edf3670826928b2f</code></a> | October 29, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/33006a9c68d880a608b7b537ffde9c7abae0d3c6"><code>33006a9c68d880a608b7b537ffde9c7abae0d3c6</code></a> | November 2, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/6c7ee2c1d39f008fa7d2d7de5c983dcfe8d7718c"><code>6c7ee2c1d39f008fa7d2d7de5c983dcfe8d7718c</code></a> | November 7, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/b98371488eb9479cf072bd6c2b682a59c5dd71d8"><code>b98371488eb9479cf072bd6c2b682a59c5dd71d8</code></a> | November 26, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/33f2f59156697aae93cdea2d0984de7be347e3af"><code>33f2f59156697aae93cdea2d0984de7be347e3af</code></a> | January 9, 2026 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.4.24/StETH.sol</code><br><code>contracts/0.8.25/vaults</code> (recursive directory)<br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/WithdrawalQueue.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/577792736e25502e3c1f211bd6adcc0a7ef3aaf9"><code>577792736e25502e3c1f211bd6adcc0a7ef3aaf9</code></a> | July 7, 2025 | <code>contracts/EVMScriptFactories/vaultFactories</code> (recursive directory) |

## Lido EasyTrack stVaults Security Audit Report

- Report: [mixbytes-lido-easy-track-stvaults-2026-01.md](<reports/mixbytes-lido-easy-track-stvaults-2026-01.md>)
- Auditor: MixBytes
- Date: 2026-01-15
- Description: Audit of the Easy Track EVMScript factories and adapter contract for stVaults management through VaultHub and OperatorGrid (share limits, fees, validator exits, tiers and groups). Covers the initial commit, two re-audit commits and several update commits up to the deployed version.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/577792736e25502e3c1f211bd6adcc0a7ef3aaf9"><code>577792736e25502e3c1f211bd6adcc0a7ef3aaf9</code></a> | July 7, 2025 | <code>contracts/EVMScriptFactories/vaultFactories/AlterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/DecreaseShareLimitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/DecreaseVaultsFeesInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/ForceValidatorExitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterGroupsInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetVaultRedemptionsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SocializeBadDebtInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateGroupsShareLimitInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/VaultHubAdapter.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/df9c9d09c49bc2df84edafa9a52760d3997374a4"><code>df9c9d09c49bc2df84edafa9a52760d3997374a4</code></a> | July 31, 2025 | <code>contracts/EVMScriptFactories/vaultFactories/AlterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/DecreaseShareLimitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/DecreaseVaultsFeesInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/ForceValidatorExitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterGroupsInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetVaultRedemptionsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SocializeBadDebtInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateGroupsShareLimitInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/VaultHubAdapter.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/7055c7b87b9940a0d6a483aeb79b1b430e33bc4f"><code>7055c7b87b9940a0d6a483aeb79b1b430e33bc4f</code></a> | October 7, 2025 | <code>contracts/EVMScriptFactories/vaultFactories/AlterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/ForceValidatorExitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterGroupsInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SocializeBadDebtInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateGroupsShareLimitInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateVaultsFeesInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetJailStatusInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetLiabilitySharesTargetInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/VaultsAdapter.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/0dc9ba2befba405a8da37dc892a21dc1ac9498c6"><code>0dc9ba2befba405a8da37dc892a21dc1ac9498c6</code></a> | November 4, 2025 | <code>contracts/EVMScriptFactories/vaultFactories/AlterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/ForceValidatorExitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterGroupsInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SocializeBadDebtInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateGroupsShareLimitInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateVaultsFeesInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetJailStatusInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetLiabilitySharesTargetInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/VaultsAdapter.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/cad11be3e59309c0c992dc0b8ecd69043e9431de"><code>cad11be3e59309c0c992dc0b8ecd69043e9431de</code></a> | November 11, 2025 | <code>contracts/EVMScriptFactories/vaultFactories/AlterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/ForceValidatorExitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterGroupsInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SocializeBadDebtInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateGroupsShareLimitInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateVaultsFeesInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetJailStatusInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetLiabilitySharesTargetInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/VaultsAdapter.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/8612b190eef4314b1546483cde8fee5dedc2e8ab"><code>8612b190eef4314b1546483cde8fee5dedc2e8ab</code></a> | November 20, 2025 | <code>contracts/EVMScriptFactories/vaultFactories/AlterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/ForceValidatorExitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterGroupsInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SocializeBadDebtInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateGroupsShareLimitInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateVaultsFeesInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetJailStatusInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetLiabilitySharesTargetInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/VaultsAdapter.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/47698cf312efaf82e158193ca9b089843f598ee7"><code>47698cf312efaf82e158193ca9b089843f598ee7</code></a> | November 24, 2025 | <code>contracts/EVMScriptFactories/vaultFactories/AlterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/ForceValidatorExitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterGroupsInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SocializeBadDebtInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateGroupsShareLimitInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateVaultsFeesInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetJailStatusInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetLiabilitySharesTargetInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/VaultsAdapter.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/c64468ca5126237c33e17b71d9307a6aea0ee5cc"><code>c64468ca5126237c33e17b71d9307a6aea0ee5cc</code></a> | November 26, 2025 | <code>contracts/EVMScriptFactories/vaultFactories/AlterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/ForceValidatorExitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterGroupsInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SocializeBadDebtInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateGroupsShareLimitInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateVaultsFeesInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetJailStatusInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetLiabilitySharesTargetInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/VaultsAdapter.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/aa2f5456962dbd8f8599d1450fd8a576b84ade34"><code>aa2f5456962dbd8f8599d1450fd8a576b84ade34</code></a> | December 23, 2025 | <code>contracts/EVMScriptFactories/vaultFactories/AlterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/ForceValidatorExitsInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterGroupsInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SocializeBadDebtInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateGroupsShareLimitInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/UpdateVaultsFeesInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetJailStatusInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/SetLiabilitySharesTargetInVaultHub.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/VaultsAdapter.sol</code> |

## Lido v3 Security Audit Report

- Report: [mixbytes-lido-v3-2026-01.md](<reports/mixbytes-lido-v3-2026-01.md>)
- Auditor: MixBytes
- Date: 2026-01-15
- Description: Audit of the Lido and Accounting contracts of Lido V3 in lidofinance/core, checking that the external debt created by stVaults cannot harm the core protocol and that internal accounting is correct. Fixes were re-audited over a series of commits and the mainnet deployment was verified against the final commit.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/22cab0f0372015f2d2fce8bede64e98beae28571"><code>22cab0f0372015f2d2fce8bede64e98beae28571</code></a> | June 17, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/4af82f0d0851ec514b32c9ce40c7ac0cd2915d69"><code>4af82f0d0851ec514b32c9ce40c7ac0cd2915d69</code></a> | September 17, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/d50d46573ff0254ea7d3a576cb59e31b2b186437"><code>d50d46573ff0254ea7d3a576cb59e31b2b186437</code></a> | September 28, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/88ce9647db982414133e5bab80aac399cb930106"><code>88ce9647db982414133e5bab80aac399cb930106</code></a> | October 7, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/25c2be321bae1b379ee477db96714ab9a3aebf90"><code>25c2be321bae1b379ee477db96714ab9a3aebf90</code></a> | October 19, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/b9839f5110bb7faf6e78892c2649c93b09c32883"><code>b9839f5110bb7faf6e78892c2649c93b09c32883</code></a> | October 24, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/79870b4809fb48d6f8dc4b72edf3670826928b2f"><code>79870b4809fb48d6f8dc4b72edf3670826928b2f</code></a> | October 29, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/33006a9c68d880a608b7b537ffde9c7abae0d3c6"><code>33006a9c68d880a608b7b537ffde9c7abae0d3c6</code></a> | November 2, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/83616971c3dedfa50b9775b6b9418c69a0320987"><code>83616971c3dedfa50b9775b6b9418c69a0320987</code></a> | November 11, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/17e854ac4315053fe6a9023c65009244d83872e3"><code>17e854ac4315053fe6a9023c65009244d83872e3</code></a> | November 18, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/b98371488eb9479cf072bd6c2b682a59c5dd71d8"><code>b98371488eb9479cf072bd6c2b682a59c5dd71d8</code></a> | November 26, 2025 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/33f2f59156697aae93cdea2d0984de7be347e3af"><code>33f2f59156697aae93cdea2d0984de7be347e3af</code></a> | January 9, 2026 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/upgrade/V3Template.sol</code> (explicitly not audited)<br><code>contracts/upgrade/V3TemporaryAdmin.sol</code> (explicitly not audited)<br><code>contracts/upgrade/V3VoteScript.sol</code> (explicitly not audited) |

## Security Review Report NM-0798 Mellow BurnableTokenizedShareManager

- Report: [nethermind-lido-mellow-burnable-tokenized-share-manager-nm-0798-2026-01.md](<reports/nethermind-lido-mellow-burnable-tokenized-share-manager-nm-0798-2026-01.md>)
- Auditor: Nethermind Security
- Date: 2026-01-07
- Description: Security review of the BurnableTokenizedShareManager contract, which extends the Mellow TokenizedShareManager with public burn and burnFrom functions.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/09d81553d719f38ace8a646551d6b043c345df8a"><code>09d81553d719f38ace8a646551d6b043c345df8a</code></a> | January 5, 2026 | <code>src/managers/BurnableTokenizedShareManager.sol</code> |

## NM-0812 Mellow Redeem Queue Security Review

- Report: [nethermind-lido-mellow-redeem-queue-nm-0812-2026-01.md](<reports/nethermind-lido-mellow-redeem-queue-nm-0812-2026-01.md>)
- Auditor: Nethermind Security
- Date: 2026-01-21
- Description: Review of pull request #76 (fixed/redeem-fee-lock) of Mellow flexible-vaults, a two-line change that moves redeem fees from the ShareManager to the fee recipient via burn and mint.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/commit/685be8395aef17e41615cf0bfebfbfbd51c3b582"><code>685be8395aef17e41615cf0bfebfbfbd51c3b582</code></a> | January 19, 2026 | <code>src/queues/RedeemQueue.sol</code> |

## Lido Earn Smart Contracts Security Audit Report

- Report: [oxorio-lido-earn-2026-01.md](<reports/oxorio-lido-earn-2026-01.md>)
- Auditor: Oxorio
- Date: 2026-01-15
- Description: Audit of the Lido Earn vault contracts (Vault, EmergencyVault, RewardDistributor and the ERC4626Adapter), which wrap ERC-4626 target vaults with fee, reward-distribution and emergency-recovery logic. Covers the initial commit, the fix commits and the final re-audited commit.
- Code the report does not list: not mentioned by the report
- Third-party dependencies: the report says they were not reviewed

### Repository: <a href="https://github.com/lidofinance/defi-interface"><code>lidofinance/defi-interface</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/defi-interface/commit/831fb72cb3a5a9ec0ae6d5b19848ac4e15e0311a"><code>831fb72cb3a5a9ec0ae6d5b19848ac4e15e0311a</code></a> | December 2, 2025 | <code>src/adapters/ERC4626Adapter.sol</code><br><code>src/EmergencyVault.sol</code><br><code>src/RewardDistributor.sol</code><br><code>src/Vault.sol</code> |
| <a href="https://github.com/lidofinance/defi-interface/commit/3dbef1424817cba2877f831f3a40809e07334992"><code>3dbef1424817cba2877f831f3a40809e07334992</code></a> | December 4, 2025 | <code>src/Vault.sol</code> |
| <a href="https://github.com/lidofinance/defi-interface/commit/f4c398f877aca5fd0308b3a531efd560ecbd27b2"><code>f4c398f877aca5fd0308b3a531efd560ecbd27b2</code></a> | December 8, 2025 | <code>src/EmergencyVault.sol</code><br><code>src/RewardDistributor.sol</code> |
| <a href="https://github.com/lidofinance/defi-interface/commit/d6f7a6a2381da706b17c7f2164e297bf0e6fdf1d"><code>d6f7a6a2381da706b17c7f2164e297bf0e6fdf1d</code></a> | December 8, 2025 | <code>src/adapters/ERC4626Adapter.sol</code><br><code>src/RewardDistributor.sol</code> |
| <a href="https://github.com/lidofinance/defi-interface/commit/766eefdd6e1c5c9fd17e26aec01cf2ccd3b392f5"><code>766eefdd6e1c5c9fd17e26aec01cf2ccd3b392f5</code></a> | December 8, 2025 | <code>src/RewardDistributor.sol</code> |
| <a href="https://github.com/lidofinance/defi-interface/commit/d81dbdf61ec6002d87ad0fa51ec8ec2631770346"><code>d81dbdf61ec6002d87ad0fa51ec8ec2631770346</code></a> | December 11, 2025 | <code>src/adapters/ERC4626Adapter.sol</code> |
| <a href="https://github.com/lidofinance/defi-interface/commit/fc15b104d3859955ed341e2785059e2806c6aa36"><code>fc15b104d3859955ed341e2785059e2806c6aa36</code></a> | December 19, 2025 | <code>src/adapters/ERC4626Adapter.sol</code><br><code>src/EmergencyVault.sol</code><br><code>src/RewardDistributor.sol</code><br><code>src/Vault.sol</code> |

## Lido BLS Library Security Assessment Report

- Report: [sigma-prime-lido-bls-library-2026-01.md](<reports/sigma-prime-lido-bls-library-2026-01.md>)
- Auditor: Sigma Prime
- Description: Time-boxed security review of the BLS12-381 Solidity library (contracts/common/lib/BLS.sol and the functions it imports) in lidofinance/core, used for deposit message signature verification. One low and five informational issues were reported, all resolved and retested at a later commit.
- Code the report does not list: not mentioned by the report
- Third-party dependencies: the report says they were not reviewed

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/a70087d99ead7acc43bce1aaf9fb7ef108d01e3c"><code>a70087d99ead7acc43bce1aaf9fb7ef108d01e3c</code></a> | December 29, 2025 | <code>contracts/common/lib/BLS.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/33f2f59156697aae93cdea2d0984de7be347e3af"><code>33f2f59156697aae93cdea2d0984de7be347e3af</code></a> | January 9, 2026 | <code>contracts/common/lib/BLS.sol</code> |

## Lido Vault Wrapper Audit Report

- Report: [ackee-lido-vault-wrapper-2026-02.md](<reports/ackee-lido-vault-wrapper-2026-02.md>)
- Auditor: Ackee Blockchain Security
- Date: 2026-02-02
- Description: Security review of the Lido Vault Wrapper (stVaults DeFi wrapper) contracts in lidofinance/vaults-wrapper: pools, withdrawal queue, distributor, factories, proxy and GGV strategy. Only Low, Warning and Info findings were reported; a fix review and a mainnet deployment verification followed on a later commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/vaults-wrapper"><code>lidofinance/vaults-wrapper</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/vaults-wrapper/commit/ac004a859f1fb2c33b0e5767ffbffc78651130fe"><code>ac004a859f1fb2c33b0e5767ffbffc78651130fe</code></a> | November 14, 2025 | <code>src/factories</code> (recursive directory)<br><code>src/proxy</code> (recursive directory)<br><code>src/strategy</code> (recursive directory)<br><code>src/utils/FeaturePausable.sol</code><br><code>src/AllowList.sol</code><br><code>src/Distributor.sol</code><br><code>src/Factory.sol</code><br><code>src/StvPool.sol</code><br><code>src/StvStETHPool.sol</code><br><code>src/WithdrawalQueue.sol</code> |
| <a href="https://github.com/lidofinance/vaults-wrapper/commit/f35fe13ddca2084d7b848172b2698feb4fa88025"><code>f35fe13ddca2084d7b848172b2698feb4fa88025</code></a> | January 29, 2026 | <code>src/factories</code> (recursive directory)<br><code>src/proxy</code> (recursive directory)<br><code>src/strategy</code> (recursive directory)<br><code>src/utils/FeaturePausable.sol</code><br><code>src/AllowList.sol</code><br><code>src/Distributor.sol</code><br><code>src/Factory.sol</code><br><code>src/StvPool.sol</code><br><code>src/StvStETHPool.sol</code><br><code>src/WithdrawalQueue.sol</code> |

## Lido DeFi Wrapper Security Audit Report

- Report: [mixbytes-lido-defi-wrapper-2026-02.md](<reports/mixbytes-lido-defi-wrapper-2026-02.md>)
- Auditor: MixBytes
- Date: 2026-02-02
- Description: Audit of the Lido DeFi Wrapper contracts for stVaults in lidofinance/vaults-wrapper: StvPool, StvStETHPool, WithdrawalQueue, Distributor, factories, proxy and the GGV strategy. No critical or high issues were found; fixes and later updates were re-checked up to the deployed commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/vaults-wrapper"><code>lidofinance/vaults-wrapper</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/vaults-wrapper/commit/ac004a859f1fb2c33b0e5767ffbffc78651130fe"><code>ac004a859f1fb2c33b0e5767ffbffc78651130fe</code></a> | November 14, 2025 | <code>src/AllowList.sol</code><br><code>src/Distributor.sol</code><br><code>src/Factory.sol</code><br><code>src/StvPool.sol</code><br><code>src/StvStETHPool.sol</code><br><code>src/WithdrawalQueue.sol</code><br><code>src/factories/DistributorFactory.sol</code><br><code>src/factories/GGVStrategyFactory.sol</code><br><code>src/factories/StvPoolFactory.sol</code><br><code>src/factories/StvStETHPoolFactory.sol</code><br><code>src/factories/TimelockFactory.sol</code><br><code>src/factories/WithdrawalQueueFactory.sol</code><br><code>src/proxy/OssifiableProxy.sol</code><br><code>src/strategy/GGVStrategy.sol</code><br><code>src/strategy/StrategyCallForwarder.sol</code><br><code>src/strategy/StrategyCallForwarderRegistry.sol</code><br><code>src/utils/FeaturePausable.sol</code> |
| <a href="https://github.com/lidofinance/vaults-wrapper/commit/4f519289df0fcb553a0e97c20148f35149d7f516"><code>4f519289df0fcb553a0e97c20148f35149d7f516</code></a> | January 15, 2026 | <code>src/AllowList.sol</code><br><code>src/Distributor.sol</code><br><code>src/Factory.sol</code><br><code>src/StvPool.sol</code><br><code>src/StvStETHPool.sol</code><br><code>src/WithdrawalQueue.sol</code><br><code>src/factories/DistributorFactory.sol</code><br><code>src/factories/GGVStrategyFactory.sol</code><br><code>src/factories/StvPoolFactory.sol</code><br><code>src/factories/StvStETHPoolFactory.sol</code><br><code>src/factories/TimelockFactory.sol</code><br><code>src/factories/WithdrawalQueueFactory.sol</code><br><code>src/proxy/OssifiableProxy.sol</code><br><code>src/strategy/GGVStrategy.sol</code><br><code>src/strategy/StrategyCallForwarder.sol</code><br><code>src/strategy/StrategyCallForwarderRegistry.sol</code><br><code>src/utils/FeaturePausable.sol</code> |
| <a href="https://github.com/lidofinance/vaults-wrapper/commit/16b3b106a01f65caf4c24f76baf3db4f730e0e89"><code>16b3b106a01f65caf4c24f76baf3db4f730e0e89</code></a> | January 23, 2026 | <code>src/AllowList.sol</code><br><code>src/Distributor.sol</code><br><code>src/Factory.sol</code><br><code>src/StvPool.sol</code><br><code>src/StvStETHPool.sol</code><br><code>src/WithdrawalQueue.sol</code><br><code>src/factories/DistributorFactory.sol</code><br><code>src/factories/GGVStrategyFactory.sol</code><br><code>src/factories/StvPoolFactory.sol</code><br><code>src/factories/StvStETHPoolFactory.sol</code><br><code>src/factories/TimelockFactory.sol</code><br><code>src/factories/WithdrawalQueueFactory.sol</code><br><code>src/proxy/OssifiableProxy.sol</code><br><code>src/strategy/GGVStrategy.sol</code><br><code>src/strategy/StrategyCallForwarder.sol</code><br><code>src/strategy/StrategyCallForwarderRegistry.sol</code><br><code>src/utils/FeaturePausable.sol</code> |
| <a href="https://github.com/lidofinance/vaults-wrapper/commit/3c903b7f1b75ac12a81557a52973d6b367c1c62c"><code>3c903b7f1b75ac12a81557a52973d6b367c1c62c</code></a> | January 26, 2026 | <code>src/AllowList.sol</code><br><code>src/Distributor.sol</code><br><code>src/Factory.sol</code><br><code>src/StvPool.sol</code><br><code>src/StvStETHPool.sol</code><br><code>src/WithdrawalQueue.sol</code><br><code>src/factories/DistributorFactory.sol</code><br><code>src/factories/GGVStrategyFactory.sol</code><br><code>src/factories/StvPoolFactory.sol</code><br><code>src/factories/StvStETHPoolFactory.sol</code><br><code>src/factories/TimelockFactory.sol</code><br><code>src/factories/WithdrawalQueueFactory.sol</code><br><code>src/proxy/OssifiableProxy.sol</code><br><code>src/strategy/GGVStrategy.sol</code><br><code>src/strategy/StrategyCallForwarder.sol</code><br><code>src/strategy/StrategyCallForwarderRegistry.sol</code><br><code>src/utils/FeaturePausable.sol</code> |
| <a href="https://github.com/lidofinance/vaults-wrapper/commit/f35fe13ddca2084d7b848172b2698feb4fa88025"><code>f35fe13ddca2084d7b848172b2698feb4fa88025</code></a> | January 29, 2026 | <code>src/AllowList.sol</code><br><code>src/Distributor.sol</code><br><code>src/Factory.sol</code><br><code>src/StvPool.sol</code><br><code>src/StvStETHPool.sol</code><br><code>src/WithdrawalQueue.sol</code><br><code>src/factories/DistributorFactory.sol</code><br><code>src/factories/GGVStrategyFactory.sol</code><br><code>src/factories/StvPoolFactory.sol</code><br><code>src/factories/StvStETHPoolFactory.sol</code><br><code>src/factories/TimelockFactory.sol</code><br><code>src/factories/WithdrawalQueueFactory.sol</code><br><code>src/proxy/OssifiableProxy.sol</code><br><code>src/strategy/GGVStrategy.sol</code><br><code>src/strategy/StrategyCallForwarder.sol</code><br><code>src/strategy/StrategyCallForwarderRegistry.sol</code><br><code>src/utils/FeaturePausable.sol</code> |

## NM-0829 Mellow Finance Security Review

- Report: [nethermind-lido-mellow-account-v1-nm-0829-2026-02.md](<reports/nethermind-lido-mellow-account-v1-nm-0829-2026-02.md>)
- Auditor: Nethermind Security
- Date: 2026-02-09
- Description: Review of pull request #81 of Mellow flexible-vaults, which adds MellowAccountV1, a curator smart account that batches Subvault and Vault calls through multicall.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/commit/6ca2926e5cc2d5a17143c19ede2cb4fd5df58280"><code>6ca2926e5cc2d5a17143c19ede2cb4fd5df58280</code></a> | February 6, 2026 | <code>src/accounts/MellowAccountV1.sol</code> |

## Lido V3 Security Assessment Report (3.0.2 Fix Review)

- Report: [certora-lido-v3-fix-review-2026-03.md](<reports/certora-lido-v3-fix-review-2026-03.md>)
- Auditor: Certora
- Description: Review of the Lido V3 release 3.0.2 fixes (pull request 1730 of lidofinance/core), centred on VaultHub partial-withdrawal restrictions for vaults with an obligations shortfall or in jail. No issues above Low severity were found.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/6e36d1969788097b857ce8d15f28beccc3f8cfdc"><code>6e36d1969788097b857ce8d15f28beccc3f8cfdc</code></a> | March 25, 2026 | <code>contracts/0.8.25/vaults/VaultHub.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/702ef9da1bc067a996614de1e3c6a53b797fa4c2"><code>702ef9da1bc067a996614de1e3c6a53b797fa4c2</code></a> | March 31, 2026 | <code>contracts/0.8.25/vaults/VaultHub.sol</code> |

## DeFi Wrapper Mellow Strategy Security Audit Report

- Report: [mixbytes-lido-defi-wrapper-mellow-strategy-2026-03.md](<reports/mixbytes-lido-defi-wrapper-mellow-strategy-2026-03.md>)
- Auditor: MixBytes
- Date: 2026-03-19
- Description: Audit of the MellowStrategy adapter and its factory in lidofinance/vaults-wrapper, which route DeFi Wrapper pool funds into a Mellow vault. No critical or high issues were found, and the medium and low fixes were re-audited at a later commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/vaults-wrapper"><code>lidofinance/vaults-wrapper</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/vaults-wrapper/commit/2f474d2c61f0b904bba7782d68d9df8e8cdd8ec4"><code>2f474d2c61f0b904bba7782d68d9df8e8cdd8ec4</code></a> | February 17, 2026 | <code>src/factories/MellowStrategyFactory.sol</code><br><code>src/strategy/MellowStrategy.sol</code> |
| <a href="https://github.com/lidofinance/vaults-wrapper/commit/37b09995b8695becbaa6bcdbcfcdbc3838b8c926"><code>37b09995b8695becbaa6bcdbcfcdbc3838b8c926</code></a> | March 5, 2026 | <code>src/factories/MellowStrategyFactory.sol</code><br><code>src/strategy/MellowStrategy.sol</code> |

## Lido Easy Track Security Audit Report

- Report: [mixbytes-lido-easy-track-2026-03.md](<reports/mixbytes-lido-easy-track-2026-03.md>)
- Auditor: MixBytes
- Date: 2026-03-18
- Description: Audit of the Easy Track EVMScript factories for submitting validator exit request hashes for the Curated and sDVT modules and their shared validation library. Covers the initial commit, re-audit commits and a later fix adding a check that the signing key is used.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/941c1dd6231b9bbb6ae42291b0696ecb1bc26a40"><code>941c1dd6231b9bbb6ae42291b0696ecb1bc26a40</code></a> | June 23, 2025 | <code>contracts/EVMScriptFactories/CuratedSubmitExitRequestHashes.sol</code><br><code>contracts/EVMScriptFactories/SDVTSubmitExitRequestHashes.sol</code><br><code>contracts/libraries/SubmitExitRequestHashesUtils.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/860a2f6a61288a237ac1912c70385660bb0ecefe"><code>860a2f6a61288a237ac1912c70385660bb0ecefe</code></a> | June 27, 2025 | <code>contracts/EVMScriptFactories/CuratedSubmitExitRequestHashes.sol</code><br><code>contracts/EVMScriptFactories/SDVTSubmitExitRequestHashes.sol</code><br><code>contracts/libraries/SubmitExitRequestHashesUtils.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/b1d96bd02ff3f0ad07602bc3dce0ab3eae4aacfd"><code>b1d96bd02ff3f0ad07602bc3dce0ab3eae4aacfd</code></a> | July 4, 2025 | <code>contracts/EVMScriptFactories/CuratedSubmitExitRequestHashes.sol</code><br><code>contracts/EVMScriptFactories/SDVTSubmitExitRequestHashes.sol</code><br><code>contracts/libraries/SubmitExitRequestHashesUtils.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/a4bbe78934bdec534c4b78871f0bdce57467eab1"><code>a4bbe78934bdec534c4b78871f0bdce57467eab1</code></a> | July 10, 2025 | <code>contracts/EVMScriptFactories/CuratedSubmitExitRequestHashes.sol</code><br><code>contracts/EVMScriptFactories/SDVTSubmitExitRequestHashes.sol</code><br><code>contracts/libraries/SubmitExitRequestHashesUtils.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/bdd048352fe6719b0e1f998bffdc05c6607688e0"><code>bdd048352fe6719b0e1f998bffdc05c6607688e0</code></a> | March 16, 2026 | <code>contracts/EVMScriptFactories/CuratedSubmitExitRequestHashes.sol</code><br><code>contracts/EVMScriptFactories/SDVTSubmitExitRequestHashes.sol</code><br><code>contracts/libraries/SubmitExitRequestHashesUtils.sol</code> |

## Security Review Report NM-0758 Mellow SyncDepositQueue (updated)

- Report: [nethermind-lido-mellow-sync-deposit-queue-nm-0758-2026-03.md](<reports/nethermind-lido-mellow-sync-deposit-queue-nm-0758-2026-03.md>)
- Auditor: Nethermind Security
- Date: 2026-03-02
- Description: Updated security review of the SyncDepositQueue and SyncQueue contracts of Mellow flexible vaults, extended to a new commit that fixes an issue identified by the Mellow team.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/f4c311b73c3b2eaae01e8e668f6df2fef6aee048"><code>f4c311b73c3b2eaae01e8e668f6df2fef6aee048</code></a> | December 3, 2025 | <code>src/queues/SyncDepositQueue.sol</code><br><code>src/queues/SyncQueue.sol</code> |
| <a href="https://github.com/mellow-finance/flexible-vaults/tree/c9c71818f0a8bead183f9860db3b8bbceb7b8f37"><code>c9c71818f0a8bead183f9860db3b8bbceb7b8f37</code></a> | February 27, 2026 | <code>src/queues/SyncDepositQueue.sol</code> |

## Lido PR85 Security Review

- Report: [cantina-lido-zksync-bridge-pr85-2026-04.md](<reports/cantina-lido-zksync-bridge-pr85-2026-04.md>)
- Auditor: Cantina
- Date: 2026-04-03
- Description: Cantina Managed review of the fix in lidofinance/lido-l2 PR 85 (commit b5bbb12) that enforces token validation in claimFailedDeposit of the zkSync L1ERC20Bridge, a follow-up to the August 2023 zkSync bridge review. No additional vulnerabilities were identified.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/lido-l2"><code>lidofinance/lido-l2</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/lido-l2/blob/b5bbb12982cc5d3279243e271ae69de6e4e6725e/zksync/l1/contracts/L1ERC20Bridge.sol"><code>b5bbb12982cc5d3279243e271ae69de6e4e6725e</code></a> | March 4, 2026 | <code>zksync/l1/contracts/L1ERC20Bridge.sol</code> |

## Formal Verification Report: CircuitBreaker

- Report: [cyfrin-lido-circuit-breaker-formal-verification-2026-04.md](<reports/cyfrin-lido-circuit-breaker-formal-verification-2026-04.md>)
- Auditor: Cyfrin
- Date: 2026-04-06
- Description: Certora formal verification of 41 properties of the Lido CircuitBreaker contract and the registry state it keeps, run at the audit commit and at the mitigation commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/circuit-breaker"><code>lidofinance/circuit-breaker</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/circuit-breaker/commit/a9e4d1e30fafaaa4162029fe819833b35b21da0c"><code>a9e4d1e30fafaaa4162029fe819833b35b21da0c</code></a> | April 3, 2026 | <code>src/CircuitBreaker.sol</code><br><code>src/Registry.sol</code> |
| <a href="https://github.com/lidofinance/circuit-breaker/commit/30b01f13792e73b4dfc50e4aa093ab4dbf36802a"><code>30b01f13792e73b4dfc50e4aa093ab4dbf36802a</code></a> | April 8, 2026 | <code>src/CircuitBreaker.sol</code><br><code>src/Registry.sol</code> |

## Lido ATokenWstETHSwap Security Audit Report

- Report: [mixbytes-lido-atoken-wsteth-swap-2026-04.md](<reports/mixbytes-lido-atoken-wsteth-swap-2026-04.md>)
- Auditor: MixBytes
- Date: 2026-04-21
- Description: Audit of ATokenWstETHSwap, a one-way fixed-rate swap of Aave V3 aEthWETH into aEthwstETH supplied by a counterparty vault, including a re-audit commit and verification of the mainnet deployment.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/atoken-wsteth-swap"><code>lidofinance/atoken-wsteth-swap</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/atoken-wsteth-swap/commit/c63bbcaa60021a43c6d2fc30559c2159aa17dbae"><code>c63bbcaa60021a43c6d2fc30559c2159aa17dbae</code></a> | April 20, 2026 | <code>src/ATokenWstETHSwap.sol</code> |
| <a href="https://github.com/lidofinance/atoken-wsteth-swap/commit/00432c9a76049dfd9ab0804dfa892ff3ea4b89af"><code>00432c9a76049dfd9ab0804dfa892ff3ea4b89af</code></a> | April 20, 2026 | <code>src/ATokenWstETHSwap.sol</code> |

## Lido EasyTrack stVaults Security Audit Report

- Report: [mixbytes-lido-easy-track-stvaults-2026-04.md](<reports/mixbytes-lido-easy-track-stvaults-2026-04.md>)
- Auditor: MixBytes
- Date: 2026-04-21
- Description: Review of a change to three Easy Track OperatorGrid factories (AlterTiers, RegisterTiers, RegisterGroups) that validates tier share limits against a hardcoded maximum instead of the group&#x27;s share limit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/1330bcff9dec5d0c800af9b7f8347268e6743181"><code>1330bcff9dec5d0c800af9b7f8347268e6743181</code></a> | March 11, 2026 | <code>contracts/EVMScriptFactories/vaultFactories/AlterTiersInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterGroupsInOperatorGrid.sol</code><br><code>contracts/EVMScriptFactories/vaultFactories/RegisterTiersInOperatorGrid.sol</code> |

## Lido v3 Security Audit Report (VaultHub and LazyOracle Fixes)

- Report: [mixbytes-lido-v3-2026-04.md](<reports/mixbytes-lido-v3-2026-04.md>)
- Auditor: MixBytes
- Date: 2026-04-21
- Description: Audit of a diff with targeted fixes to LazyOracle sanity checks and VaultHub partial validator withdrawals in lidofinance/core, including the jail check added later. No issues were found and the deployed bytecode was verified against the final commit.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/ffd6c57fc1ae2d4193dd6e03757e1f95cd9b616d"><code>ffd6c57fc1ae2d4193dd6e03757e1f95cd9b616d</code></a> | March 18, 2026 | <code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/b0be4a06d238376842d624c73b4650caba1d4979"><code>b0be4a06d238376842d624c73b4650caba1d4979</code></a> | March 19, 2026 | <code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/6e36d1969788097b857ce8d15f28beccc3f8cfdc"><code>6e36d1969788097b857ce8d15f28beccc3f8cfdc</code></a> | March 25, 2026 | <code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/702ef9da1bc067a996614de1e3c6a53b797fa4c2"><code>702ef9da1bc067a996614de1e3c6a53b797fa4c2</code></a> | March 31, 2026 | <code>contracts/0.8.25/vaults/LazyOracle.sol</code><br><code>contracts/0.8.25/vaults/VaultHub.sol</code> |

## NM-0891 Mellow Finance Security Review

- Report: [nethermind-lido-mellow-permissioned-chainlink-oracle-nm-0891-2026-04.md](<reports/nethermind-lido-mellow-permissioned-chainlink-oracle-nm-0891-2026-04.md>)
- Auditor: Nethermind Security
- Date: 2026-04-13
- Description: Review of the PermissionedChainlinkOracle contract of Mellow flexible-vaults, an owner-updated price feed with a Chainlink-like interface for assets without a native Chainlink oracle.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/commit/bcf37aef95cefc45be9c4b8988126c5f7d3d6788"><code>bcf37aef95cefc45be9c4b8988126c5f7d3d6788</code></a> | April 7, 2026 | <code>src/oracles/PermissionedChainlinkOracle.sol</code> |

## Lido Circuit Breaker Audit Report

- Report: [cyfrin-lido-circuit-breaker-2026-05.md](<reports/cyfrin-lido-circuit-breaker-2026-05.md>)
- Auditor: Cyfrin
- Date: 2026-05-01
- Description: Security audit (manual review plus Certora formal verification) of the Lido CircuitBreaker emergency pause manager and its Registry library. A post-audit fix commit that clears the heartbeat of a pauser left with no contracts was also reviewed and matched against the mainnet deployment.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/lidofinance/circuit-breaker"><code>lidofinance/circuit-breaker</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/circuit-breaker/commit/a9e4d1e30fafaaa4162029fe819833b35b21da0c"><code>a9e4d1e30fafaaa4162029fe819833b35b21da0c</code></a> | April 3, 2026 | <code>src/CircuitBreaker.sol</code><br><code>src/Registry.sol</code> |
| <a href="https://github.com/lidofinance/circuit-breaker/commit/11aea853b83408c4f7902ee2289e77034aa87638"><code>11aea853b83408c4f7902ee2289e77034aa87638</code></a> | April 8, 2026 | <code>src/CircuitBreaker.sol</code> |
| <a href="https://github.com/lidofinance/circuit-breaker/commit/b4b2fbc921b3191560a3fc62d502d4bb98ad99e1"><code>b4b2fbc921b3191560a3fc62d502d4bb98ad99e1</code></a> | April 14, 2026 | <code>src/CircuitBreaker.sol</code><br><code>src/Registry.sol</code> |

## Lido CircuitBreaker Security Audit Report

- Report: [mixbytes-lido-circuit-breaker-2026-05.md](<reports/mixbytes-lido-circuit-breaker-2026-05.md>)
- Auditor: MixBytes
- Date: 2026-05-01
- Description: Security audit of the Lido CircuitBreaker emergency pause manager (LIP-34) and its Registry library, with a re-audit commit and verification of the mainnet deployment.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/circuit-breaker"><code>lidofinance/circuit-breaker</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/circuit-breaker/commit/30b01f13792e73b4dfc50e4aa093ab4dbf36802a"><code>30b01f13792e73b4dfc50e4aa093ab4dbf36802a</code></a> | April 8, 2026 | <code>src/CircuitBreaker.sol</code><br><code>src/Registry.sol</code> |
| <a href="https://github.com/lidofinance/circuit-breaker/commit/b4b2fbc921b3191560a3fc62d502d4bb98ad99e1"><code>b4b2fbc921b3191560a3fc62d502d4bb98ad99e1</code></a> | April 14, 2026 | <code>src/CircuitBreaker.sol</code> |

## Lido CSM v3 and CM v2 Security Assessment

- Report: [certora-lido-csm-v3-cm-v2-2026-06.md](<reports/certora-lido-csm-v3-cm-v2-2026-06.md>)
- Auditor: Certora
- Description: Manual security review of the Lido Community Staking Module v3 and Curated Module v2 contracts under src (excluding src/interfaces and src/utils), with a fix review and a mainnet deployment verification. Only Low and Informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/0e2f22936245e91a3a375d979e413a7a80e5d863"><code>0e2f22936245e91a3a375d979e413a7a80e5d863</code></a> | March 23, 2026 | <code>src</code> (recursive directory)<br><code>src/interfaces</code> (recursive directory) (explicitly not audited)<br><code>src/utils</code> (recursive directory) (explicitly not audited) |
| <a href="https://github.com/lidofinance/staking-modules/commit/4d3de6658499e1c1774951780a97d7ae25ca18b8"><code>4d3de6658499e1c1774951780a97d7ae25ca18b8</code></a> | June 30, 2026 | <code>src</code> (recursive directory)<br><code>src/interfaces</code> (recursive directory) (explicitly not audited)<br><code>src/utils</code> (recursive directory) (explicitly not audited) |

## Lido Staking Router Security Assessment

- Report: [certora-lido-staking-router-v3-2026-06.md](<reports/certora-lido-staking-router-v3-2026-06.md>)
- Auditor: Certora
- Description: Manual security review of the Lido Staking Router upgrade in lidofinance/core: balance-based accounting, 0x02 withdrawal-credential modules, validator top-ups, consolidations, triggerable withdrawals and the related oracle sanity checks. Includes a fix review of the reported issues.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/b0c3278d2cac9f9155e79dd8c57bf33a05c9b3ab"><code>b0c3278d2cac9f9155e79dd8c57bf33a05c9b3ab</code></a> | March 27, 2026 | <code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/TriggerableWithdrawalsGateway.sol</code><br><code>contracts/0.8.25/TopUpGateway.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationGateway.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/85be813abe8e55a2f151bf57830fec27d578acd3"><code>85be813abe8e55a2f151bf57830fec27d578acd3</code></a> | April 15, 2026 | <code>contracts/0.8.25/TopUpGateway.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/0a46caa79c58bb63ba75a55b27ea2d8c1f69b367"><code>0a46caa79c58bb63ba75a55b27ea2d8c1f69b367</code></a> | May 8, 2026 | <code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/c68d9aa37a8bad61659ba02eec8a7b7339470601"><code>c68d9aa37a8bad61659ba02eec8a7b7339470601</code></a> | May 27, 2026 | <code>contracts/0.4.24/Lido.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/1a6d00ccbe7a694ca53478668b1409a8a12dbf6b"><code>1a6d00ccbe7a694ca53478668b1409a8a12dbf6b</code></a> | June 4, 2026 | <code>contracts/0.8.9/DepositSecurityModule.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/c3af67d28911704d04c38d0245127d1cbe80a146"><code>c3af67d28911704d04c38d0245127d1cbe80a146</code></a> | June 29, 2026 | <code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.4.24/Lido.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/af095e48bbc1c3841c2c9936219c8461af01056b"><code>af095e48bbc1c3841c2c9936219c8461af01056b</code></a> | July 1, 2026 | <code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/TriggerableWithdrawalsGateway.sol</code><br><code>contracts/0.8.25/TopUpGateway.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationGateway.sol</code> |

## Lido CSM V3 and CM V2

- Report: [statemind-lido-csm-v3-cm-v2-2026-06.md](<reports/statemind-lido-csm-v3-cm-v2-2026-06.md>)
- Auditor: Statemind
- Description: Audit of the Lido Community Staking Module v3 and Curated Module v2 contracts (modules, accounting, gates, verifier, oracle and libraries). Only informational issues were found; fixes were re-audited at two later commits.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/c8cf8833a4c50d69e2e20271d3282a1d99f6948e"><code>c8cf8833a4c50d69e2e20271d3282a1d99f6948e</code></a> | April 2, 2026 | <code>src/Accounting.sol</code><br><code>src/CSModule.sol</code><br><code>src/CuratedGate.sol</code><br><code>src/CuratedModule.sol</code><br><code>src/Ejector.sol</code><br><code>src/ExitPenalties.sol</code><br><code>src/FeeDistributor.sol</code><br><code>src/FeeOracle.sol</code><br><code>src/MerkleGateFactory.sol</code><br><code>src/MetaRegistry.sol</code><br><code>src/ParametersRegistry.sol</code><br><code>src/PermissionlessGate.sol</code><br><code>src/ValidatorStrikes.sol</code><br><code>src/Verifier.sol</code><br><code>src/VettedGate.sol</code><br><code>src/abstract/AssetRecoverer.sol</code><br><code>src/abstract/BaseModule.sol</code><br><code>src/abstract/BondCore.sol</code><br><code>src/abstract/BondCurve.sol</code><br><code>src/abstract/BondLock.sol</code><br><code>src/abstract/ExitTypes.sol</code><br><code>src/abstract/FeeSplits.sol</code><br><code>src/abstract/MerkleGate.sol</code><br><code>src/abstract/ModuleLinearStorage.sol</code><br><code>src/abstract/PausableWithRoles.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/BondCurvesLib.sol</code><br><code>src/lib/DepositQueueLib.sol</code><br><code>src/lib/DepositQueueOps.sol</code><br><code>src/lib/ExternalOperatorLib.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/GeneralPenaltyLib.sol</code><br><code>src/lib/KeyPointerLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/NodeOperatorOps.sol</code><br><code>src/lib/OperatorTracker.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/StakeTracker.sol</code><br><code>src/lib/TopUpQueueLib.sol</code><br><code>src/lib/TopUpQueueOps.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/lib/ValidatorBalanceLimits.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/WithdrawnValidatorLib.sol</code><br><code>src/lib/allocator/CuratedDepositAllocator.sol</code><br><code>src/lib/allocator/DepositAllocatorGreedy.sol</code><br><code>src/lib/allocator/PackedSortKeyLib.sol</code><br><code>src/lib/allocator/PackedSortKeyMaxHeapLib.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/403c2bd7b6a8f94ade203e610cfd0e992b55c5c0"><code>403c2bd7b6a8f94ade203e610cfd0e992b55c5c0</code></a> | June 15, 2026 | <code>src/Accounting.sol</code><br><code>src/CSModule.sol</code><br><code>src/CuratedGate.sol</code><br><code>src/CuratedModule.sol</code><br><code>src/Ejector.sol</code><br><code>src/ExitPenalties.sol</code><br><code>src/FeeDistributor.sol</code><br><code>src/FeeOracle.sol</code><br><code>src/MerkleGateFactory.sol</code><br><code>src/MetaRegistry.sol</code><br><code>src/ParametersRegistry.sol</code><br><code>src/PermissionlessGate.sol</code><br><code>src/ValidatorStrikes.sol</code><br><code>src/Verifier.sol</code><br><code>src/VettedGate.sol</code><br><code>src/abstract/AssetRecoverer.sol</code><br><code>src/abstract/BaseModule.sol</code><br><code>src/abstract/BondCore.sol</code><br><code>src/abstract/BondCurve.sol</code><br><code>src/abstract/BondLock.sol</code><br><code>src/abstract/ExitTypes.sol</code><br><code>src/abstract/FeeSplits.sol</code><br><code>src/abstract/MerkleGate.sol</code><br><code>src/abstract/ModuleLinearStorage.sol</code><br><code>src/abstract/NamedUpgradeable.sol</code><br><code>src/abstract/PausableWithRoles.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/BondCurvesLib.sol</code><br><code>src/lib/DepositQueueLib.sol</code><br><code>src/lib/DepositQueueOps.sol</code><br><code>src/lib/ExternalOperatorLib.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/GeneralPenaltyLib.sol</code><br><code>src/lib/KeyPointerLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/NodeOperatorOps.sol</code><br><code>src/lib/OperatorTracker.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/StakeTracker.sol</code><br><code>src/lib/TopUpQueueLib.sol</code><br><code>src/lib/TopUpQueueOps.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/lib/ValidatorBalanceLimits.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/WithdrawnValidatorLib.sol</code><br><code>src/lib/allocator/CuratedDepositAllocator.sol</code><br><code>src/lib/allocator/DepositAllocatorGreedy.sol</code><br><code>src/lib/allocator/PackedSortKeyLib.sol</code><br><code>src/lib/allocator/PackedSortKeyMaxHeapLib.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code> |
| <a href="https://github.com/lidofinance/staking-modules/commit/4d3de6658499e1c1774951780a97d7ae25ca18b8"><code>4d3de6658499e1c1774951780a97d7ae25ca18b8</code></a> | June 30, 2026 | <code>src/Accounting.sol</code><br><code>src/CSModule.sol</code><br><code>src/CuratedGate.sol</code><br><code>src/CuratedModule.sol</code><br><code>src/Ejector.sol</code><br><code>src/ExitPenalties.sol</code><br><code>src/FeeDistributor.sol</code><br><code>src/FeeOracle.sol</code><br><code>src/MerkleGateFactory.sol</code><br><code>src/MetaRegistry.sol</code><br><code>src/ParametersRegistry.sol</code><br><code>src/PermissionlessGate.sol</code><br><code>src/ValidatorStrikes.sol</code><br><code>src/Verifier.sol</code><br><code>src/VettedGate.sol</code><br><code>src/abstract/AssetRecoverer.sol</code><br><code>src/abstract/BaseModule.sol</code><br><code>src/abstract/BondCore.sol</code><br><code>src/abstract/BondCurve.sol</code><br><code>src/abstract/BondLock.sol</code><br><code>src/abstract/ExitTypes.sol</code><br><code>src/abstract/FeeSplits.sol</code><br><code>src/abstract/MerkleGate.sol</code><br><code>src/abstract/ModuleLinearStorage.sol</code><br><code>src/abstract/NamedUpgradeable.sol</code><br><code>src/abstract/PausableWithRoles.sol</code><br><code>src/lib/AssetRecovererLib.sol</code><br><code>src/lib/BondCurvesLib.sol</code><br><code>src/lib/DepositQueueLib.sol</code><br><code>src/lib/DepositQueueOps.sol</code><br><code>src/lib/ExternalOperatorLib.sol</code><br><code>src/lib/GIndex.sol</code><br><code>src/lib/GeneralPenaltyLib.sol</code><br><code>src/lib/KeyPointerLib.sol</code><br><code>src/lib/NOAddresses.sol</code><br><code>src/lib/NodeOperatorOps.sol</code><br><code>src/lib/OperatorTracker.sol</code><br><code>src/lib/SSZ.sol</code><br><code>src/lib/SigningKeys.sol</code><br><code>src/lib/StakeTracker.sol</code><br><code>src/lib/TopUpQueueLib.sol</code><br><code>src/lib/TopUpQueueOps.sol</code><br><code>src/lib/TransientUintUintMapLib.sol</code><br><code>src/lib/Types.sol</code><br><code>src/lib/UnstructuredStorage.sol</code><br><code>src/lib/ValidatorBalanceLimits.sol</code><br><code>src/lib/ValidatorCountsReport.sol</code><br><code>src/lib/WithdrawnValidatorLib.sol</code><br><code>src/lib/allocator/CuratedDepositAllocator.sol</code><br><code>src/lib/allocator/DepositAllocatorGreedy.sol</code><br><code>src/lib/allocator/PackedSortKeyLib.sol</code><br><code>src/lib/allocator/PackedSortKeyMaxHeapLib.sol</code><br><code>src/lib/base-oracle/BaseOracle.sol</code><br><code>src/lib/base-oracle/HashConsensus.sol</code><br><code>src/lib/proxy/OssifiableProxy.sol</code> |

## Lido NEST

- Report: [ack3-lido-nest-2026-07.md](<reports/ack3-lido-nest-2026-07.md>)
- Auditor: ack3
- Date: 2026-07-24
- Description: Security review of the Lido NEST automated buyback system (BuybackExecutor, BuybackAllocator, revenue sources) in the stonks repository, plus the related changes to Stonks, Order, StonksFactory and to TokenRateNotifier in the core repository. Includes a fix review and deployment verification.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/stonks"><code>lidofinance/stonks</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/stonks/commit/2e70a1b64b951fd5ba627794c040aab1d37ed77e"><code>2e70a1b64b951fd5ba627794c040aab1d37ed77e</code></a> | June 22, 2026 | <code>contracts/automated-buybacks/BuybackExecutor.sol</code><br><code>contracts/automated-buybacks/BuybackAllocator.sol</code><br><code>contracts/automated-buybacks/revenue/StakingRevenueSource.sol</code><br><code>contracts/automated-buybacks/AssetRecovererACL.sol</code><br><code>contracts/automated-buybacks/revenue/RevenueSource.sol</code><br><code>contracts/lib/MathHelpers.sol</code><br><code>contracts/Stonks.sol</code><br><code>contracts/factories/StonksFactory.sol</code><br><code>contracts/Order.sol</code><br><code>contracts/routers/OracleRouter.sol</code> (explicitly not audited) |
| <a href="https://github.com/lidofinance/stonks/commit/10a249971099be1b36c27f43a3f0a520389fb62e"><code>10a249971099be1b36c27f43a3f0a520389fb62e</code></a> | July 15, 2026 | <code>contracts/automated-buybacks/BuybackExecutor.sol</code><br><code>contracts/automated-buybacks/BuybackAllocator.sol</code><br><code>contracts/automated-buybacks/revenue/StakingRevenueSource.sol</code><br><code>contracts/automated-buybacks/AssetRecovererACL.sol</code><br><code>contracts/automated-buybacks/revenue/RevenueSource.sol</code><br><code>contracts/lib/MathHelpers.sol</code><br><code>contracts/Stonks.sol</code><br><code>contracts/factories/StonksFactory.sol</code><br><code>contracts/Order.sol</code><br><code>contracts/routers/OracleRouter.sol</code> (explicitly not audited) |

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/18ea278ed485cc4c3b82fce3a41561acaa61005a"><code>18ea278ed485cc4c3b82fce3a41561acaa61005a</code></a> | June 19, 2026 | <code>contracts/0.8.9/TokenRateNotifier.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/dc9066b6f9b5c6c3b65f4a4aac338427198f0e98"><code>dc9066b6f9b5c6c3b65f4a4aac338427198f0e98</code></a> | July 10, 2026 | <code>contracts/0.8.9/TokenRateNotifier.sol</code> |

## Lido Stonks 2.0

- Report: [ackee-lido-stonks-2-2026-07.md](<reports/ackee-lido-stonks-2-2026-07.md>)
- Auditor: Ackee Blockchain Security
- Date: 2026-07-28
- Description: Security review of Lido Stonks 2.0 covering all Solidity contracts of the repository except stubs and tests, with a fix review and deployment verification. Revision 2.0 reviews the later changes that add an optional receiver to StonksFactory, Stonks and Order.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/stonks"><code>lidofinance/stonks</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/stonks/commit/0c17c1ddd4a8e67e6ecf0f4838c731c84cb0352b"><code>0c17c1ddd4a8e67e6ecf0f4838c731c84cb0352b</code></a> | November 17, 2025 | <code>contracts</code> (recursive directory)<br><code>contracts/stubs</code> (recursive directory) (explicitly not audited)<br><code>contracts/test</code> (recursive directory) (explicitly not audited) |
| <a href="https://github.com/lidofinance/stonks/commit/325bfa6b87d081ad4d1369bb92c0b6de8e0af89f"><code>325bfa6b87d081ad4d1369bb92c0b6de8e0af89f</code></a> | November 19, 2025 | <code>contracts</code> (recursive directory)<br><code>contracts/stubs</code> (recursive directory) (explicitly not audited)<br><code>contracts/test</code> (recursive directory) (explicitly not audited) |
| <a href="https://github.com/lidofinance/stonks/commit/0669c4a50660912785e18861d9ef8108a86a3552"><code>0669c4a50660912785e18861d9ef8108a86a3552</code></a> | December 12, 2025 | <code>contracts</code> (recursive directory)<br><code>contracts/stubs</code> (recursive directory) (explicitly not audited)<br><code>contracts/test</code> (recursive directory) (explicitly not audited) |
| <a href="https://github.com/lidofinance/stonks/compare/4c6d1955268b8c97df5fd93ea8912878e07a1252...10a249971099be1b36c27f43a3f0a520389fb62e"><code>4c6d1955268b8c97df5fd93ea8912878e07a1252…10a249971099be1b36c27f43a3f0a520389fb62e</code></a> (commit range) | January 26, 2026 – July 15, 2026 | <code>contracts/Stonks.sol</code><br><code>contracts/Order.sol</code><br><code>contracts/factories/StonksFactory.sol</code> |

## Lido Easy Track Factories Security Audit Report

- Report: [mixbytes-lido-easy-track-factories-srv3-cmv2-2026-07.md](<reports/mixbytes-lido-easy-track-factories-srv3-cmv2-2026-07.md>)
- Auditor: MixBytes
- Date: 2026-07-24
- Description: Audit of six Easy Track EVMScript factories supporting Staking Router v3, Curated Module v2 and CSM v3 (share limits, operator groups, consolidation pairs, slashed validator withdrawals, delayed penalties, Merkle gate trees). Covers the initial commit and a re-audit commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/9fedee6aede0898d2c924e4b99ce688a352dd11c"><code>9fedee6aede0898d2c924e4b99ce688a352dd11c</code></a> | May 26, 2026 | <code>contracts/EVMScriptFactories/AllowConsolidationPair.sol</code><br><code>contracts/EVMScriptFactories/CreateOrUpdateOperatorGroup.sol</code><br><code>contracts/EVMScriptFactories/ReportWithdrawalsForSlashedValidators.sol</code><br><code>contracts/EVMScriptFactories/SetMerkleGateTree.sol</code><br><code>contracts/EVMScriptFactories/SettleGeneralDelayedPenalty.sol</code><br><code>contracts/EVMScriptFactories/UpdateStakingModuleShareLimits.sol</code><br><code>contracts/EasyTrack.sol</code> (explicitly not audited)<br><code>contracts/EVMScriptExecutor.sol</code> (explicitly not audited)<br><code>contracts/EVMScriptFactoriesRegistry.sol</code> (explicitly not audited) |
| <a href="https://github.com/lidofinance/easy-track/commit/b5d74557448a7f65ea74abdc09ff954bd113c8c3"><code>b5d74557448a7f65ea74abdc09ff954bd113c8c3</code></a> | June 15, 2026 | <code>contracts/EVMScriptFactories/AllowConsolidationPair.sol</code><br><code>contracts/EVMScriptFactories/CreateOrUpdateOperatorGroup.sol</code><br><code>contracts/EVMScriptFactories/ReportWithdrawalsForSlashedValidators.sol</code><br><code>contracts/EVMScriptFactories/SetMerkleGateTree.sol</code><br><code>contracts/EVMScriptFactories/SettleGeneralDelayedPenalty.sol</code><br><code>contracts/EVMScriptFactories/UpdateStakingModuleShareLimits.sol</code> |

## Mellow Finance SyncRedeemQueue Security Audit

- Report: [mixbytes-lido-mellow-sync-redeem-queue-2026-07.md](<reports/mixbytes-lido-mellow-sync-redeem-queue-2026-07.md>)
- Auditor: MixBytes
- Date: 2026-07-15
- Description: Audit of SyncRedeemQueue, the synchronous redemption queue of Mellow Flexible Vaults, and its interface, with the contracts it calls into reviewed only at their integration points. Includes verification of the mainnet deployment.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/mellow-finance/flexible-vaults"><code>mellow-finance/flexible-vaults</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/mellow-finance/flexible-vaults/commit/69bbaf17530dc5127ecf9049cceaab141f516a1e"><code>69bbaf17530dc5127ecf9049cceaab141f516a1e</code></a> | July 6, 2026 | <code>src/queues/SyncRedeemQueue.sol</code><br><code>src/interfaces/queues/ISyncRedeemQueue.sol</code><br><code>src/oracles/Oracle.sol</code><br><code>src/managers/RiskManager.sol</code><br><code>src/managers/FeeManager.sol</code><br><code>src/managers/ShareManager.sol</code><br><code>src/modules/ShareModule.sol</code><br><code>src/hooks/BasicRedeemHook.sol</code><br><code>src/queues/RedeemQueue.sol</code> (explicitly not audited) |

## Lido Staking Router V3

- Report: [statemind-lido-staking-router-v3-2026-07.md](<reports/statemind-lido-staking-router-v3-2026-07.md>)
- Auditor: Statemind
- Description: Audit of the Staking Router V3 upgrade of Lido core: balance-based accounting in Lido, Accounting and StakingRouter, the TopUpGateway, consolidation contracts, oracle and validator-exit updates. Several re-audit commits were reviewed up to the final deployed commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/4920732c74010de7d4ba95cc950e78403d1d5442"><code>4920732c74010de7d4ba95cc950e78403d1d5442</code></a> | March 16, 2026 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7685.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.25/TopUpGateway.sol</code><br><code>contracts/0.8.25/lib/BeaconChainDepositor.sol</code><br><code>contracts/0.8.25/sr/SRLib.sol</code><br><code>contracts/0.8.25/sr/SRStorage.sol</code><br><code>contracts/0.8.25/sr/SRTypes.sol</code><br><code>contracts/0.8.25/sr/SRUtils.sol</code><br><code>contracts/0.8.25/sr/StakingRouter.sol</code><br><code>contracts/common/lib/RateLimit.sol</code><br><code>contracts/common/lib/WithdrawalCredentials.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/b0c3278d2cac9f9155e79dd8c57bf33a05c9b3ab"><code>b0c3278d2cac9f9155e79dd8c57bf33a05c9b3ab</code></a> | March 27, 2026 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7685.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.25/CLValidatorVerifier.sol</code><br><code>contracts/0.8.25/TopUpGateway.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationBus.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationGateway.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationMigrator.sol</code><br><code>contracts/0.8.25/lib/BeaconChainDepositor.sol</code><br><code>contracts/0.8.25/sr/SRLib.sol</code><br><code>contracts/0.8.25/sr/SRStorage.sol</code><br><code>contracts/0.8.25/sr/SRTypes.sol</code><br><code>contracts/0.8.25/sr/SRUtils.sol</code><br><code>contracts/0.8.25/sr/StakingRouter.sol</code><br><code>contracts/common/lib/RateLimit.sol</code><br><code>contracts/common/lib/WithdrawalCredentials.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/85be813abe8e55a2f151bf57830fec27d578acd3"><code>85be813abe8e55a2f151bf57830fec27d578acd3</code></a> | April 15, 2026 | <code>contracts/0.8.25/TopUpGateway.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/557a7b6bd2c72a5269fd581f9d23b1e92d84a894"><code>557a7b6bd2c72a5269fd581f9d23b1e92d84a894</code></a> | May 18, 2026 | <code>contracts/0.4.24/Lido.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/e4dcd4d3374e48c98aee18983daa0462e84e8ee6"><code>e4dcd4d3374e48c98aee18983daa0462e84e8ee6</code></a> | May 18, 2026 | <code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/61888797c588a2311cde87e6f1492bb8870fecdd"><code>61888797c588a2311cde87e6f1492bb8870fecdd</code></a> | May 18, 2026 | <code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/1a25ee4b0af2513e133aaf3b851c473ddbb867df"><code>1a25ee4b0af2513e133aaf3b851c473ddbb867df</code></a> | May 18, 2026 | <code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/91dd2da38648f02b9366856bd4a8cd4cd9845ac0"><code>91dd2da38648f02b9366856bd4a8cd4cd9845ac0</code></a> | May 18, 2026 | <code>contracts/0.8.25/consolidation/ConsolidationBus.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/92adbf304ba242b477e8859b7ebf580f0387fa19"><code>92adbf304ba242b477e8859b7ebf580f0387fa19</code></a> | May 18, 2026 | <code>contracts/0.8.25/consolidation/ConsolidationGateway.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/e4a0b44f8563a2de5f54eaf22775a515af9049d3"><code>e4a0b44f8563a2de5f54eaf22775a515af9049d3</code></a> | May 18, 2026 | <code>contracts/0.8.25/consolidation/ConsolidationMigrator.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/e260f05a2c1ebb231d2129ac6d8326af1c2ab6ae"><code>e260f05a2c1ebb231d2129ac6d8326af1c2ab6ae</code></a> | May 18, 2026 | <code>contracts/0.8.25/lib/BeaconChainDepositor.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/a388fdb64deb6e446955554186fd1b9129ceaff7"><code>a388fdb64deb6e446955554186fd1b9129ceaff7</code></a> | May 18, 2026 | <code>contracts/0.8.25/sr/SRLib.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/a2abba5c09e1b0688091225c9d15650a0302ae00"><code>a2abba5c09e1b0688091225c9d15650a0302ae00</code></a> | May 18, 2026 | <code>contracts/0.8.25/sr/SRLib.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/c44ca445f3f32b9a14a6247068f748e211917b60"><code>c44ca445f3f32b9a14a6247068f748e211917b60</code></a> | May 18, 2026 | <code>contracts/0.8.25/sr/SRLib.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/bfc40dfdf6019e612074bf400df3556a01d30340"><code>bfc40dfdf6019e612074bf400df3556a01d30340</code></a> | May 18, 2026 | <code>contracts/0.8.25/sr/SRLib.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/79f963621689f3a5b3e2ac9bbcbd80d2eff8c58f"><code>79f963621689f3a5b3e2ac9bbcbd80d2eff8c58f</code></a> | May 18, 2026 | <code>contracts/0.8.25/sr/StakingRouter.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/3d82cfafe621251edc6123e5c66e7866a1a63888"><code>3d82cfafe621251edc6123e5c66e7866a1a63888</code></a> | May 18, 2026 | <code>contracts/0.8.25/sr/StakingRouter.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/46102df8b4b2517cb0d9f668bb69227205428e61"><code>46102df8b4b2517cb0d9f668bb69227205428e61</code></a> | May 19, 2026 | <code>contracts/0.4.24/Lido.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/64e650aec7c87b00a8eec344213c1dbab8732b4f"><code>64e650aec7c87b00a8eec344213c1dbab8732b4f</code></a> | May 19, 2026 | <code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/f315b456ff3438de429d15d72d4e3da20a66b63c"><code>f315b456ff3438de429d15d72d4e3da20a66b63c</code></a> | May 19, 2026 | <code>contracts/0.8.9/DepositSecurityModule.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/eb00083bb5d315b946395453184fb68d3b33788f"><code>eb00083bb5d315b946395453184fb68d3b33788f</code></a> | May 19, 2026 | <code>contracts/0.8.25/consolidation/ConsolidationBus.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/59ba5eceb8ccf36a60db396c26d133636cd2b232"><code>59ba5eceb8ccf36a60db396c26d133636cd2b232</code></a> | May 19, 2026 | <code>contracts/0.8.25/sr/SRLib.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/8c4843c3cbcfca95c7f761fc101bfaee4e5307cc"><code>8c4843c3cbcfca95c7f761fc101bfaee4e5307cc</code></a> | May 19, 2026 | <code>contracts/0.8.25/sr/StakingRouter.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/da65aa89e9073bcb5fc1d3c096faa967e65b5016"><code>da65aa89e9073bcb5fc1d3c096faa967e65b5016</code></a> | May 19, 2026 | <code>contracts/0.8.25/sr/StakingRouter.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/dbba1305cd435988dcc0927a0f59a407619559f3"><code>dbba1305cd435988dcc0927a0f59a407619559f3</code></a> | May 20, 2026 | <code>contracts/0.8.9/DepositSecurityModule.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/b530934a7444a2430db07316210c9f15c4c79208"><code>b530934a7444a2430db07316210c9f15c4c79208</code></a> | May 20, 2026 | <code>contracts/0.8.25/TopUpGateway.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/2ace438304c47a10e058f7a93c5eb0773d346f3c"><code>2ace438304c47a10e058f7a93c5eb0773d346f3c</code></a> | May 20, 2026 | <code>contracts/0.8.25/TopUpGateway.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/26d2366f00415f417d7e5420a7f5b5e1ca8c4512"><code>26d2366f00415f417d7e5420a7f5b5e1ca8c4512</code></a> | May 20, 2026 | <code>contracts/0.8.25/sr/StakingRouter.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/076092d1b3395a69b4071c0390a1bd1d3b56734e"><code>076092d1b3395a69b4071c0390a1bd1d3b56734e</code></a> | May 20, 2026 | <code>contracts/0.8.25/sr/StakingRouter.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/23a77a61d78eb5a9df4fda8406ca02200619bca4"><code>23a77a61d78eb5a9df4fda8406ca02200619bca4</code></a> | May 21, 2026 | <code>contracts/0.4.24/Lido.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/7f2cbd9ac1df0c0531ac5c14d359f48d97f7b3de"><code>7f2cbd9ac1df0c0531ac5c14d359f48d97f7b3de</code></a> | May 21, 2026 | <code>contracts/0.8.9/Accounting.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/b368435d714fdc347871a5fe2beb1fcfb5db627f"><code>b368435d714fdc347871a5fe2beb1fcfb5db627f</code></a> | May 21, 2026 | <code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/7b199d1c57b0fc9c5d87d1ae3af82b6cc37daa54"><code>7b199d1c57b0fc9c5d87d1ae3af82b6cc37daa54</code></a> | June 11, 2026 | <code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.25/sr/StakingRouter.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/2d089ef353067ab4ff493c49c1612aca85a3fec2"><code>2d089ef353067ab4ff493c49c1612aca85a3fec2</code></a> | June 12, 2026 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7685.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.25/CLValidatorVerifier.sol</code><br><code>contracts/0.8.25/TopUpGateway.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationBus.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationGateway.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationMigrator.sol</code><br><code>contracts/0.8.25/lib/BeaconChainDepositor.sol</code><br><code>contracts/0.8.25/sr/SRLib.sol</code><br><code>contracts/0.8.25/sr/SRStorage.sol</code><br><code>contracts/0.8.25/sr/SRTypes.sol</code><br><code>contracts/0.8.25/sr/SRUtils.sol</code><br><code>contracts/0.8.25/sr/StakingRouter.sol</code><br><code>contracts/common/lib/RateLimit.sol</code><br><code>contracts/common/lib/WithdrawalCredentials.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/a47dc0bb67f7bc8431d92e60e2e312bc29403232"><code>a47dc0bb67f7bc8431d92e60e2e312bc29403232</code></a> | June 19, 2026 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7685.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.25/CLValidatorVerifier.sol</code><br><code>contracts/0.8.25/TopUpGateway.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationBus.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationGateway.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationMigrator.sol</code><br><code>contracts/0.8.25/lib/BeaconChainDepositor.sol</code><br><code>contracts/0.8.25/sr/SRLib.sol</code><br><code>contracts/0.8.25/sr/SRStorage.sol</code><br><code>contracts/0.8.25/sr/SRTypes.sol</code><br><code>contracts/0.8.25/sr/SRUtils.sol</code><br><code>contracts/0.8.25/sr/StakingRouter.sol</code><br><code>contracts/common/lib/RateLimit.sol</code><br><code>contracts/common/lib/WithdrawalCredentials.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/e21fe18fd9159f6c06e5d035168d18e6ba62b75e"><code>e21fe18fd9159f6c06e5d035168d18e6ba62b75e</code></a> | June 29, 2026 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7685.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.25/CLValidatorVerifier.sol</code><br><code>contracts/0.8.25/TopUpGateway.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationBus.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationGateway.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationMigrator.sol</code><br><code>contracts/0.8.25/lib/BeaconChainDepositor.sol</code><br><code>contracts/0.8.25/sr/SRLib.sol</code><br><code>contracts/0.8.25/sr/SRStorage.sol</code><br><code>contracts/0.8.25/sr/SRTypes.sol</code><br><code>contracts/0.8.25/sr/SRUtils.sol</code><br><code>contracts/0.8.25/sr/StakingRouter.sol</code><br><code>contracts/common/lib/RateLimit.sol</code><br><code>contracts/common/lib/WithdrawalCredentials.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/af095e48bbc1c3841c2c9936219c8461af01056b"><code>af095e48bbc1c3841c2c9936219c8461af01056b</code></a> | July 1, 2026 | <code>contracts/0.4.24/Lido.sol</code><br><code>contracts/0.8.9/Accounting.sol</code><br><code>contracts/0.8.9/DepositSecurityModule.sol</code><br><code>contracts/0.8.9/LidoLocator.sol</code><br><code>contracts/0.8.9/WithdrawalVault.sol</code><br><code>contracts/0.8.9/WithdrawalVaultEIP7685.sol</code><br><code>contracts/0.8.9/oracle/AccountingOracle.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBus.sol</code><br><code>contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol</code><br><code>contracts/0.8.9/sanity_checks/OracleReportSanityChecker.sol</code><br><code>contracts/0.8.25/CLValidatorVerifier.sol</code><br><code>contracts/0.8.25/TopUpGateway.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationBus.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationGateway.sol</code><br><code>contracts/0.8.25/consolidation/ConsolidationMigrator.sol</code><br><code>contracts/0.8.25/lib/BeaconChainDepositor.sol</code><br><code>contracts/0.8.25/sr/SRLib.sol</code><br><code>contracts/0.8.25/sr/SRStorage.sol</code><br><code>contracts/0.8.25/sr/SRTypes.sol</code><br><code>contracts/0.8.25/sr/SRUtils.sol</code><br><code>contracts/0.8.25/sr/StakingRouter.sol</code><br><code>contracts/common/lib/RateLimit.sol</code><br><code>contracts/common/lib/WithdrawalCredentials.sol</code> |

## Smart Contract Security Review for Lido: Execution Delegation Framework and DSM v5

- Report: [composable-security-lido-edf-dsm-v5-2026-08.md](<reports/composable-security-lido-edf-dsm-v5-2026-08.md>)
- Auditor: Composable Security
- Date: 2026-08-26
- Description: Security review and retest of the Execution Delegation Framework (DelegationContract and DelegationFactory) and of the DepositSecurityModule v5 changes in Lido core that put guardians behind delegation contracts.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/execution-delegation-framework"><code>lidofinance/execution-delegation-framework</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/execution-delegation-framework/commit/557299104ad3eb1a74198933bd016328c490e276"><code>557299104ad3eb1a74198933bd016328c490e276</code></a> | August 10, 2026 | <code>src/DelegationContract.sol</code><br><code>src/DelegationFactory.sol</code> |

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/8c4cee2be76a4ed8067026e30b5bdc64a4e3cb29"><code>8c4cee2be76a4ed8067026e30b5bdc64a4e3cb29</code></a> | August 11, 2026 | <code>contracts/0.8.9/DepositSecurityModule.sol</code> |

## Lido L2 Direct Staking (Linea Adapter) Security Audit Report

- Report: [mixbytes-lido-l2-direct-staking-linea-adapter-2026-08.md](<reports/mixbytes-lido-l2-direct-staking-linea-adapter-2026-08.md>)
- Auditor: MixBytes
- Date: 2026-08-04
- Description: Audit of the Linea L1-to-L2 bridge adapter and fee codec of the Chainlink CSR-based Lido L2 direct-staking system, later extended to the L2 pricing subsystem (PriceOracle, PriceConverterOracle, their interfaces and OraclePool), with mainnet deployment verification.
- Code the report does not list: not mentioned by the report
- Third-party dependencies: the report says they were not reviewed

### Repository: <a href="https://github.com/Aphyla/chainlink-csr"><code>Aphyla/chainlink-csr</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Aphyla/chainlink-csr/commit/62108f7b6cc664e36dbc8100c4b48974d59f572e"><code>62108f7b6cc664e36dbc8100c4b48974d59f572e</code></a> | October 23, 2025 | <code>contracts/adapters/LineaAdapterL1toL2.sol</code><br><code>contracts/libraries/FeeCodec.sol</code><br><code>contracts/receivers/CustomReceiver.sol</code> (explicitly not audited) |
| <a href="https://github.com/Aphyla/chainlink-csr/commit/34344f5b247de110c74c18df6b445ab1cb238f5e"><code>34344f5b247de110c74c18df6b445ab1cb238f5e</code></a> | March 28, 2026 | <code>contracts/utils/PriceOracle.sol</code><br><code>contracts/utils/PriceConverterOracle.sol</code><br><code>contracts/interfaces/IPriceOracle.sol</code><br><code>contracts/interfaces/IPriceConverterOracle.sol</code><br><code>contracts/interfaces/IOracle.sol</code><br><code>contracts/utils/OraclePool.sol</code> |

## Lido TokenRateNotifier Security Audit Report

- Report: [mixbytes-lido-token-rate-notifier-2026-08.md](<reports/mixbytes-lido-token-rate-notifier-2026-08.md>)
- Auditor: MixBytes
- Date: 2026-08-04
- Description: Audit of the TokenRateNotifier contract in Lido core, extended with a second observer flavor (WithArgs) that receives the full per-rebase payload, and of its two pusher interfaces. Includes a re-audit commit and mainnet deployment verification.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/1572a1a4d9ff0efb9ff9aa2500facc67b7310dfc"><code>1572a1a4d9ff0efb9ff9aa2500facc67b7310dfc</code></a> | June 25, 2026 | <code>contracts/0.8.9/TokenRateNotifier.sol</code><br><code>contracts/0.8.9/interfaces/ITokenRatePusherWithArgs.sol</code><br><code>contracts/0.8.9/interfaces/ITokenRatePusher.sol</code> |
| <a href="https://github.com/lidofinance/core/commit/dc9066b6f9b5c6c3b65f4a4aac338427198f0e98"><code>dc9066b6f9b5c6c3b65f4a4aac338427198f0e98</code></a> | July 10, 2026 | <code>contracts/0.8.9/TokenRateNotifier.sol</code><br><code>contracts/0.8.9/interfaces/ITokenRatePusherWithArgs.sol</code><br><code>contracts/0.8.9/interfaces/ITokenRatePusher.sol</code> |

## Lido Easy Track factory for Deposit Reserve Target management Security Audit Report

- Report: [mixbytes-lido-easy-track-deposit-reserve-target-2026-09.md](<reports/mixbytes-lido-easy-track-deposit-reserve-target-2026-09.md>)
- Auditor: MixBytes
- Date: 2026-09-02
- Description: Audit of the SetDepositsReserveTarget Easy Track EVMScript factory, which lets the Curated Module Committee adjust Lido&#x27;s deposits reserve target up to an immutable cap.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/99bd7322ed10cc81f82aa5904e0e62827ccadea5"><code>99bd7322ed10cc81f82aa5904e0e62827ccadea5</code></a> | August 28, 2026 | <code>contracts/EVMScriptFactories/SetDepositsReserveTarget.sol</code> |

## Lido Execution Delegation Framework Security Audit Report

- Report: [mixbytes-lido-edf-2026-09.md](<reports/mixbytes-lido-edf-2026-09.md>)
- Auditor: MixBytes
- Date: 2026-09-11
- Description: Audit of the Execution Delegation Framework (DelegationContract, DelegationFactory and their interfaces) together with its first consumer, DepositSecurityModule v5 in Lido core, including mainnet deployment verification.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/execution-delegation-framework"><code>lidofinance/execution-delegation-framework</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/execution-delegation-framework/commit/557299104ad3eb1a74198933bd016328c490e276"><code>557299104ad3eb1a74198933bd016328c490e276</code></a> | August 10, 2026 | <code>src/DelegationContract.sol</code><br><code>src/DelegationFactory.sol</code><br><code>src/interfaces/IDelegationContract.sol</code><br><code>src/interfaces/IDelegationFactory.sol</code> |

### Repository: <a href="https://github.com/lidofinance/core"><code>lidofinance/core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/core/commit/8c4cee2be76a4ed8067026e30b5bdc64a4e3cb29"><code>8c4cee2be76a4ed8067026e30b5bdc64a4e3cb29</code></a> | August 11, 2026 | <code>contracts/0.8.9/DepositSecurityModule.sol</code> |

## Lido L2 Direct Staking Security Audit Report

- Report: [mixbytes-lido-l2-direct-staking-2026-09.md](<reports/mixbytes-lido-l2-direct-staking-2026-09.md>)
- Auditor: MixBytes
- Date: 2026-09-03
- Description: Audit of the Lido L2 direct-staking automation layer: CREReceiver, the entry point for Chainlink CRE forwarder reports, and SyncTrigger, the rate-limited contract that triggers CCIP syncs of pooled WETH to L1, with a re-audit and mainnet deployment verification.
- Code the report does not list: not mentioned by the report
- Third-party dependencies: the report says they were not reviewed

### Repository: <a href="https://github.com/lidofinance/l2-direct-staking"><code>lidofinance/l2-direct-staking</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/l2-direct-staking/commit/1838eb5fb177ec775b268812ae4a9ee5b5d7a62c"><code>1838eb5fb177ec775b268812ae4a9ee5b5d7a62c</code></a> | June 11, 2026 | <code>src/cre/CREReceiver.sol</code><br><code>src/SyncTrigger.sol</code> |
| <a href="https://github.com/lidofinance/l2-direct-staking/commit/27dead7488961fa74f47da2687b2d94dd4f83976"><code>27dead7488961fa74f47da2687b2d94dd4f83976</code></a> | June 19, 2026 | <code>src/cre/CREReceiver.sol</code><br><code>src/SyncTrigger.sol</code> |
| <a href="https://github.com/lidofinance/l2-direct-staking/commit/3d1d484c31d39881cdbe8423614e3043e89e027f"><code>3d1d484c31d39881cdbe8423614e3043e89e027f</code></a> | July 28, 2026 | <code>src/SyncTrigger.sol</code> |

## Lido Lend Audit Report

- Report: [cyfrin-lido-lend-2026-10.md](<reports/cyfrin-lido-lend-2026-10.md>)
- Auditor: Cyfrin
- Date: 2026-10-26
- Description: Two-phase audit with formal verification of the Lido Lend protocol: the Morpho-derived lending core, its interest rate models, and the markets layer (market controller, ERC-4626 vault, guardian signals, exit books, factory and adapters). Covers the initial review, a follow-up review of changes and fixes, and checksum verification of the published repositories.
- Code the report does not list: excluded by the report
- Third-party dependencies: the report says they were not reviewed

### Repository: <a href="https://github.com/lidofinance/lend-markets"><code>lidofinance/lend-markets</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/lend-markets/commit/23416c43c4038ea3c00a13d6203949c8f88905cc"><code>23416c43c4038ea3c00a13d6203949c8f88905cc</code></a> | October 26, 2026 | <code>src/controllers/LidoLendMarketController.sol</code><br><code>src/LidoLendERC4626.sol</code><br><code>src/GuardianSignals.sol</code><br><code>src/oracle/WstEthRateOracle.sol</code><br><code>src/oracle/UsdyStableOracle.sol</code><br><code>src/libs/CollateralActivationLib.sol</code><br><code>src/libs/SettlementQueueLib.sol</code><br><code>src/libs/ExitBookLib.sol</code><br><code>src/libs/MaxHeapLib.sol</code><br><code>src/libs/Constants.sol</code><br><code>src/types/SettlementTypes.sol</code><br><code>src/types/CollateralActivationTypes.sol</code><br><code>src/types/ExitBookTypes.sol</code><br><code>src/types/GuardianSignalsTypes.sol</code><br><code>src/periphery/ExitBookBase.sol</code><br><code>src/periphery/Erc4626ExitBook.sol</code><br><code>src/periphery/LidoLendOwner.sol</code><br><code>src/periphery/MorphoExitBook.sol</code><br><code>src/periphery/RiskStewardDashboard.sol</code><br><code>src/utils/PausableUntil.sol</code><br><code>src/utils/AssetRecoverer.sol</code><br><code>src/proxy/OssifiableProxy.sol</code><br><code>src/adapters/EthereumGeneralAdapter1.sol</code><br><code>src/adapters/LidoLendVaultAdapter.sol</code><br><code>src/periphery/LidoLendMarketFactory.sol</code> |

### Repository: <a href="https://github.com/lidofinance/lend"><code>lidofinance/lend</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/lend/commit/ec7171654bdb7211e07bf696a813f2e7a290a1e2"><code>ec7171654bdb7211e07bf696a813f2e7a290a1e2</code></a> | July 3, 2026 | <code>src/LidoLend.sol</code><br><code>src/libraries/MarketParamsLib.sol</code><br><code>src/libraries/MathLib.sol</code><br><code>src/libraries/SharesMathLib.sol</code><br><code>src/libraries/ConstantsLib.sol</code><br><code>src/libraries/ErrorsLib.sol</code><br><code>src/libraries/UtilsLib.sol</code><br><code>src/libraries/EventsLib.sol</code><br><code>src/libraries/SafeTransferLib.sol</code><br><code>src/libraries/periphery/MorphoStorageLib.sol</code><br><code>src/libraries/periphery/MorphoBalancesLib.sol</code><br><code>src/libraries/periphery/MorphoLib.sol</code> |
| <a href="https://github.com/lidofinance/lend/commit/490f9d7b3aba2edde9403f90ffa6a69628fdd44f"><code>490f9d7b3aba2edde9403f90ffa6a69628fdd44f</code></a> | August 10, 2026 | <code>src/LidoLend.sol</code><br><code>src/libraries/ErrorsLib.sol</code> |
| <a href="https://github.com/lidofinance/lend/commit/422d589f9d098124249b54b55306884165833207"><code>422d589f9d098124249b54b55306884165833207</code></a> | September 3, 2026 | <code>src/libraries/ErrorsLib.sol</code><br><code>src/libraries/EventsLib.sol</code> |

### Repository: <a href="https://github.com/lidofinance/lend-irm"><code>lidofinance/lend-irm</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/lend-irm/commit/ce459215fd045dfd4c6a84f5460904d24650f8bf"><code>ce459215fd045dfd4c6a84f5460904d24650f8bf</code></a> | July 6, 2026 | <code>src/adaptive-curve-irm/AdaptiveCurveIrm.sol</code><br><code>src/adaptive-curve-irm/AdaptiveCurveConfig.sol</code><br><code>src/adaptive-curve-irm/libraries/periphery/AdaptiveCurveIrmLib.sol</code><br><code>src/adaptive-curve-irm/libraries/ExpLib.sol</code><br><code>src/adaptive-curve-irm/libraries/MathLib.sol</code><br><code>src/adaptive-curve-irm/libraries/ErrorsLib.sol</code><br><code>src/adaptive-curve-irm/libraries/UtilsLib.sol</code><br><code>src/common/OwnerManagerBase.sol</code><br><code>src/common/OwnerManagerErrors.sol</code><br><code>src/irm-router/IrmRouter.sol</code><br><code>src/irm-router/libraries/ErrorsLib.sol</code><br><code>src/linear-kink-irm/LinearKinkIrm.sol</code><br><code>src/linear-kink-irm/libraries/ErrorsLib.sol</code> |
| <a href="https://github.com/lidofinance/lend-irm/commit/ad62ada691bd9cf729bb65f21f1800ad45439065"><code>ad62ada691bd9cf729bb65f21f1800ad45439065</code></a> | July 29, 2026 | <code>src/adaptive-curve-irm/AdaptiveCurveIrm.sol</code><br><code>src/adaptive-curve-irm/libraries/periphery/AdaptiveCurveIrmLib.sol</code> |
| <a href="https://github.com/lidofinance/lend-irm/commit/998de75d94702eee47e37a12b96b7a449052f87c"><code>998de75d94702eee47e37a12b96b7a449052f87c</code></a> | August 10, 2026 | <code>src/adaptive-curve-irm/AdaptiveCurveIrm.sol</code><br><code>src/adaptive-curve-irm/libraries/periphery/AdaptiveCurveIrmLib.sol</code><br><code>src/linear-kink-irm/LinearKinkIrm.sol</code><br><code>src/adaptive-curve-irm/libraries/AdaptiveCurveMathLib.sol</code><br><code>src/irm-config-factory/IrmConfigFactory.sol</code><br><code>src/linear-kink-irm/LinearKinkConfig.sol</code> |
| <a href="https://github.com/lidofinance/lend-irm/commit/566d31f7dfdf83d07a6593f641f7474c263a7f89"><code>566d31f7dfdf83d07a6593f641f7474c263a7f89</code></a> | September 3, 2026 | <code>src/adaptive-curve-irm/AdaptiveCurveConfig.sol</code><br><code>src/common/OwnerManagerBase.sol</code><br><code>src/irm-router/IrmRouter.sol</code><br><code>src/linear-kink-irm/libraries/ErrorsLib.sol</code> |

## Lido CuratedVerifier (CMv2) Security Audit

- Report: [mixbytes-lido-cmv2-curated-verifier-2026-11.md](<reports/mixbytes-lido-cmv2-curated-verifier-2026-11.md>)
- Auditor: MixBytes
- Description: Review of CuratedVerifier, the Curated Module v2 beacon-proof verifier, as a diff against the existing Verifier contract (new processWithdrawnProof path), plus mainnet deployment verification. No critical, high or medium severity findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/88456343a59d4cd98d19b75e5fe74ea0fb684595"><code>88456343a59d4cd98d19b75e5fe74ea0fb684595</code></a> | November 11, 2026 | <code>src/CuratedVerifier.sol</code><br><code>src/CuratedModule.sol</code> (explicitly not audited)<br><code>src/lib/WithdrawnValidatorLib.sol</code> (explicitly not audited)<br><code>src/Accounting.sol</code> (explicitly not audited)<br><code>src/ExitPenalties.sol</code> (explicitly not audited)<br><code>src/lib/SSZ.sol</code> (explicitly not audited)<br><code>src/lib/GIndex.sol</code> (explicitly not audited) |

## Lido CMv2 Top-Up Control Security Audit

- Report: [mixbytes-lido-cmv2-top-up-control-2026-11.md](<reports/mixbytes-lido-cmv2-top-up-control-2026-11.md>)
- Auditor: MixBytes
- Description: Review of the Curated Module v2 top-up control change: TopUpAllocationLib in full and the diffs of CuratedModule, ICuratedModule and CuratedDepositAllocator against the previous audit commit, plus mainnet deployment verification. No critical, high or medium severity findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/staking-modules"><code>lidofinance/staking-modules</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/staking-modules/commit/7bdcfb631b13d24e8fae3b5ba0e11d4be07b84f9"><code>7bdcfb631b13d24e8fae3b5ba0e11d4be07b84f9</code></a> | October 28, 2026 | <code>src/lib/TopUpAllocationLib.sol</code><br><code>src/CuratedModule.sol</code><br><code>src/interfaces/ICuratedModule.sol</code><br><code>src/lib/allocator/CuratedDepositAllocator.sol</code><br><code>src/MetaRegistry.sol</code> (explicitly not audited)<br><code>src/Accounting.sol</code> (explicitly not audited)<br><code>src/Verifier.sol</code> (explicitly not audited)<br><code>script</code> (recursive directory) (other) (explicitly not audited) |

## Lido Lend Easy Track Factories Security Audit Report

- Report: [mixbytes-lido-lend-easy-track-factories-2026-11.md](<reports/mixbytes-lido-lend-easy-track-factories-2026-11.md>)
- Auditor: MixBytes
- Date: 2026-11-16
- Description: Audit of the Easy Track EVMScript factories, their base contracts, the preseeder and the ILidoLend interface that give a trusted committee delayed governance paths over Lido Lend markets. Covers the initial commit and a re-audit commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/lidofinance/easy-track"><code>lidofinance/easy-track</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/lidofinance/easy-track/commit/81476a8f0e419d0eeefd17c38be875512aa6ed74"><code>81476a8f0e419d0eeefd17c38be875512aa6ed74</code></a> | September 7, 2026 | <code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendActivateMarket.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendCircuitBreakerActions.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendGuardianActions.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendMarketManagerActions.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendRiskStewardActions.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendApplyIrmConfig.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendExitBookActions.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendFactoryBase.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendOwnerFactoryBase.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendPreseeder.sol</code><br><code>contracts/interfaces/ILidoLend.sol</code> |
| <a href="https://github.com/lidofinance/easy-track/commit/4caa9117435631ef352d263c901fa9e26cfccfb4"><code>4caa9117435631ef352d263c901fa9e26cfccfb4</code></a> | September 16, 2026 | <code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendActivateMarket.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendCircuitBreakerActions.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendGuardianActions.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendMarketManagerActions.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendRiskStewardActions.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendApplyIrmConfig.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendExitBookActions.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendFactoryBase.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendOwnerFactoryBase.sol</code><br><code>contracts/EVMScriptFactories/lidoLendFactories/LidoLendPreseeder.sol</code><br><code>contracts/interfaces/ILidoLend.sol</code> |

## Irrelevant reports

### Security consultation for Lido: Lido Oracle 8.3.0

- Report: [irrelevant/composable-security-lido-oracle-v8.3.0-consultation-2026-11.md](<reports/irrelevant/composable-security-lido-oracle-v8.3.0-consultation-2026-11.md>)
- Auditor: Composable Security
- Date: 2026-11-19
- Description: One-day consultation on the changes in version 8.3.0 of the offchain Lido Oracle daemon (lido-oracle, 8.2.0 to commit 7d772da), which exclude pending deposits with builder withdrawal credentials from the balances credited to Lido and staking vault validators. Irrelevant because the whole scope is offchain oracle software.
