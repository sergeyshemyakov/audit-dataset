### ​
#### **Formal Verification Report**

## **Lido V3**
##### `December 2025`

```
          Prepared for Lido

```

​ ​ ​ ​ ​ ​ ​

###### **Table of Contents**


Project Scope..................................................................................................................................................4
Project Overview............................................................................................................................................. 5

Protocol Overview..................................................................................................................................... 6
Findings Summary.......................................................................................................................................... 8
Severity Matrix.................................................................................................................................................8
**Detailed Findings................................................................................................................................................ 9**

Critical Severity Issues..................................................................................................................................10
C-01 - Locked Value Not Updated on Tier Change.......................................................................................10
Medium Severity Issues................................................................................................................................ 12
M-01 - Redemptions can increase due to rounding in settlement.................................................................12
M-02 - Shortfall rebalance insufficient for vault health.................................................................................. 13
M-03 - Staking limits bypass via external ether rebalancing......................................................................... 15
Low Severity Issues...................................................................................................................................... 17
L-01 - Zero external shares despite non-zero vault liabilities due to rounding..............................................17
L-02 - If shares rate is less than 1 anyone can transfer shares from anyone else........................................18
L-03 - Missing connection check allows operations on disconnected vaults.................................................20
L-04 - Solidity 0.4.24 allocates more memory than needed..........................................................................21
L-05 - Default tier params not validated during initialization..........................................................................22
Informational Issues...................................................................................................................................... 24
I-01 - The value of fee shares may be too low.............................................................................................. 24
**Formal Verification............................................................................................................................................24**

Verification Methodology............................................................................................................................... 24
Verification Notations.....................................................................................................................................26
General Assumptions and Simplifications.....................................................................................................26

Code Modifications (Munging).................................................................................................................26
Library and External Call Summarizations.............................................................................................. 27
BLS Cryptography (BLS12_381 Library).................................................................................................27
SSZ and Consensus Layer Proofs.......................................................................................................... 27
MerkleProof Library................................................................................................................................. 27
Share-ETH Conversion Functions...........................................................................................................27
Accounting Fee Calculations...................................................................................................................27
Staking Router Assumptions................................................................................................................... 28
Access Control and Governance.............................................................................................................28
Dispatcher Summaries............................................................................................................................ 28
Oracle and Timestamp Assumptions.......................................................................................................28
Optimistic Assumptions for Tractability....................................................................................................28
VaultHub and Staking Vaults................................................................................................................... 29
Lido and StETH....................................................................................................................................... 29
LazyOracle.............................................................................................................................................. 29

​ 2


​ ​ ​ ​ ​ ​ ​


Compilation Configuration....................................................................................................................... 29
Formal Verification Properties Overview....................................................................................................... 30
Detailed Properties........................................................................................................................................34
Accounting...........................................................................................................................................................34

P-AC-01. Accounting Fee Computation........................................................................................................ 34
P-AC-02. Oracle Report Handling Integrity................................................................................................... 35
Burner..................................................................................................................................................................36

P-BU-01. Burner shares can only be burnt, never transferred.....................................................................36
P-BU-02. Burner Integrity............................................................................................................................. 37
**Lido Core............................................................................................................................................................38**

P-LI-01. Buffered ETH Backed by Balance.................................................................................................. 38
P-LI-02. Shares Transition............................................................................................................................39
P-LI-03. Staking Limits Integrity....................................................................................................................39
P-LI-04. Staking Limits Enforcement............................................................................................................40
P-LI-05. Deposited Validators Monotonicity...................................................................................................40
P-LI-06. Shares Conversion Summaries......................................................................................................41
P-LI-07. Accounting access control..............................................................................................................41
P-LI-08. Shares and Buffered ETH Changes............................................................................................... 42
**Node Operator................................................................................................................................................... 43**

P-NO-01. Node Operator Monotonicity........................................................................................................ 43
**VaultHub.............................................................................................................................................................44**

P-VH-01. Vault Array is Set.......................................................................................................................... 44
P-VH-02. Vault Connection State Consistency............................................................................................ 45
P-VH-03. Reserve Ratio Bounds..................................................................................................................46
P-VH-04. Liability Accounting.......................................................................................................................46
P-VH-05. Total Value And Redemption Monotonicity................................................................................... 47
P-VH-06. Vault Health Preservation............................................................................................................. 47
Lazy Oracle......................................................................................................................................................... 49

P–LO-01. Sanity Check Revert Conditions................................................................................................... 49
P-LO-02. Quarantine Soundness..................................................................................................................50
**Predeposit Guarantee.......................................................................................................................................51**

P-PG-01. Validator Status State Machine..................................................................................................... 51
**Operator Grid.....................................................................................................................................................52**

P-OG-01. Immutable Ratio Health Invariant..................................................................................................52
**Testing and Fuzzing..........................................................................................................................................53**

F-01. Locked Value Covers Liability and Reserve.........................................................................................54
F-02. Healthy Vault Preservation...................................................................................................................55
F-03. Shortfall Calculation Sufficiency...........................................................................................................56
**Disclaimer.......................................................................................................................................................... 57**
**About Certora.................................................................................................................................................... 57**


​ 3


​ ​ ​ ​ ​ ​ ​


**Project Summary**


**Project Scope**


Project
Repository Link Branch/PR/Commit Hash Platform
Name



Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u>



<u>[Branch: #PR84 On-Chain,, commit](https://github.com/lidofinance/core/tree/22cab0f0372015f2d2fce8bede64e98beae28571)</u>
<u>[28571](https://github.com/lidofinance/core/tree/22cab0f0372015f2d2fce8bede64e98beae28571)</u> On-Chain



<u>Branch: #P</u> <u>[R1287, Commit 2353e](https://github.com/lidofinance/core/pull/1287/commits/de33222eb3fccdd15239a28093cb8ac4a682353e)</u>
Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u> On-Chain


<u>Branch: #PR</u> <u>[1287, Commit 15d69](https://github.com/lidofinance/core/tree/4af82f0d0851ec514b32c9ce40c7ac0cd2915d69)</u>
Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u> On-Chain


<u>Branch: #PR</u> <u>[1467, Commit 86437](https://github.com/lidofinance/core/tree/d50d46573ff0254ea7d3a576cb59e31b2b186437)</u>
Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u> On-Chain


<u>Branch: #PR</u> <u>[1491, Commit 30106](https://github.com/lidofinance/core/tree/88ce9647db982414133e5bab80aac399cb930106)</u>
Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u> On-Chain


<u>Branch: #PR</u> <u>[1512, Commit ebf90](https://github.com/lidofinance/core/tree/25c2be321bae1b379ee477db96714ab9a3aebf90)</u>
Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u> On-Chain


<u>Branch: #PR</u> <u>[1528, Commit 32883](https://github.com/lidofinance/core/tree/b9839f5110bb7faf6e78892c2649c93b09c32883)</u>
Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u> On-Chain


<u>Branch: #PR</u> <u>[1533, Commit 28b2f](https://github.com/lidofinance/core/tree/79870b4809fb48d6f8dc4b72edf3670826928b2f)</u>
Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u> On-Chain


<u>[Branch: #PR1541, Commit 0d3c6](https://github.com/lidofinance/core/pull/1541)</u>
Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u> On-Chain


<u>[Branch: #PR1549, Commit 7718c](https://github.com/lidofinance/core/pull/1549)</u>
Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u> On-Chain


<u>[Branch : #PR1568, Commit b983](https://github.com/lidofinance/core/tree/b98371488eb9479cf072bd6c2b682a59c5dd71d8)</u>
Core <u>[lidofinance/core/](https://github.com/lidofinance/core)</u> On-Chain


​ 4


​ ​ ​ ​ ​ ​ ​


**Project Overview**


This document describes the specification and verification of **Lido v3** using the Certora Prover. The work was
undertaken from **June 20, 2025** to **December 4th, 2025** .


Last audited commit: b98371488eb9479cf072bd6c2b682a59c5dd71d8


The Certora Prover demonstrated that the implementation of the **Solidity** contracts above is correct with
respect to the formal rules written by the Certora team. During the verification process, the Certora team
discovered bugs in the Solidity contracts code, as listed on the following page.


​ 5


​ ​ ​ ​ ​ ​ ​


**Protocol Overview**


Lido V3 introduces _Staking Vaults_ (stVaults) as a modular extension to Lido's liquid staking

protocol. The upgrade enables users to stake ETH with specific node operators while still minting
stETH, preserving liquidity through an overcollateralization model.


Previously, stETH was minted only against ETH in the Lido Core pool. Lido V3 extends this to
support external ETH backing through _StakingVault_ contracts. Users deposit ETH into vaults and
receive stETH based on a reserve ratio, e.g., 100 ETH deposits might mint 90 stETH at a 90%
reserve ratio. The _VaultHub_ contracts enforces that all stETH remains fully redeemable and
maintains system-wide solvency.


Each **_StakingVault_** represents an isolated staking position controlled by a single owner and
serviced by one node operator. Owners can deposit ETH to activate validators, connect to Lido
via _VaultHub_ to mint stETH against locked collateral, receive staking rewards, manage fee
distribution, and trigger validator exits. Operators manage validators but cannot access
deposited ETH.


The **_VaultHub_** is the central coordination layer of the protocol. It manages stETH minting and
burning, enforces reserve ratio requirements based on each vault’s _risk tier_ . Vault owners can
transfer ownership of the _StakingVaults_ to the _VaultHub_, enabling them to mint stETH using
explained reserve ratio mechanism. The _VaultHub_ continuously monitors vault health through
oracle reports. When vaults underperform or become undercollateralized, VaultHub can initiate
rebalancing, forced disconnection, or bad debt socialization. Beyond this, the _VaultHub_ is also
responsible for coordinating redemption settlements, distributing fees to the protocol treasury,
and tracking total locked value across all vaults to maintain protocol-wide invariants.


Individual vaults’ _risk tiers_ are managed by the **_OperatorGrid_** . The contract organizes node
operators into tiered groups, assigning distinct reserve ratios, share limits, forced rebalance
thresholds, and fee structures. By default, a newly connected vault is assigned a default tier, but
can transition to an operator-specific tier, provided a confirmation from both vault owner and
the node operator.


The **_Predeposit Guarantee (PDG)_** mechanism protects against deposit frontrunning. Before
executing a full validator deposit, the node operator precommits by calling the PDG contract
with a 1 ETH bond, submitting the validator pubkey and BLS signature. The EIP-2537 BLS
precompile verifies the signature on-chain, and withdrawal credentials are proven correct via

​ 6


​ ​ ​ ​ ​ ​ ​


EIP-4788 beacon root proofs. After successful precommitment, the vault can deposit the
remaining ETH (31 ETH for a standard validator, more for consolidation, top-ups). Only the
precommitted pubkey can be used, preventing operators from frontrunning deposits. The
guarantor receives their bond back after successful deposit execution.


​ 7


​ ​ ​ ​ ​ ​ ​


**Findings Summary**


The table below summarizes the findings of the review, including type and severity details.


**Severity** **Discovered** **Confirmed** **Fixed**


Critical 1 1 1


Medium 3 3 2


Low 5 5 3


Informational 1 1 0


**Total** **10** **10** **6**


**Severity Matrix**


High Medium High Critical



**Impact**



Medium Low Medium High


Low Low Low Medium


Low Medium High


**Likelihood**



​ 8


​ ​ ​ ​ ​ ​ ​


**<u>Detailed Findings</u>**


**ID** **Title** **Severity** **Status**



<u>C-01</u> Locked value not updated when
tier changes reserve
requirements


<u>M-01</u> Redemptions can increase due
to rounding in settlement


<u>M-02</u> Shortfall rebalance insufficient
for vault health


<u>M-03</u> Staking limits bypass via
external ether rebalancing


<u>L-01</u> Zero external shares despite
non-zero vault liabilities due to
rounding


<u>L-02</u> If shares rate is less than 1
anyone can transfer shares
from anyone else


<u>L-03</u> Missing connection check
allows operations on
disconnected vaults


<u>L-04</u> Solidity 0.4.24 allocates more
memory than needed


<u>L-05</u> Default tier params not
validated during initialization


<u>I-01</u> The value of fee shares may be
too low



Critical Fixed


Medium Fixed


Medium Fixed


Medium Acknowledged


Low Fixed


Low Acknowledged


Low Fixed


Low Acknowledged


Low Fixed


Informational Acknowledged



​ 9


​ ​ ​ ​ ​ ​ ​


**Critical Severity Issues**


**C-01 - Locked Value Not Updated on Tier Change**


Severity: **Critical** Impact: **High** Likelihood: **High**



Files: VaultHub.sol,
OperatorGrid.sol


**Description:**



Status: Fixed Violated Property:
<u>[vaultLockedCoversLiabilityAndRes](https://prover.certora.com/output/98279/40c4fc5f187247cba06b6abd826c09e9?anonymousKey=71145caba9b2339b693f12baccbff43e5bd9f416&params=%7B%2227%22%3A%7B%22index%22%3A0%2C%22ruleCounterExamples%22%3A%5B%7B%22name%22%3A%22rule_output_22.json%22%2C%22selectedRepresentation%22%3A%7B%22label%22%3A%22PRETTY%22%2C%22value%22%3A0%7D%2C%22callResolutionSingleFilter%22%3A%22%22%2C%22variablesFilter%22%3A%22%22%2C%22callTraceFilter%22%3A%22%22%2C%22variablesOpenItems%22%3A%5Btrue%2Ctrue%5D%2C%22callTraceCollapsed%22%3Atrue%2C%22rightSidePanelCollapsed%22%3Afalse%2C%22rightSideTab%22%3A%22%22%2C%22callResolutionSingleCollapsed%22%3Atrue%2C%22viewStorage%22%3Atrue%2C%22variablesExpandedArray%22%3A%22%22%2C%22expandedArray%22%3A%22%22%2C%22orderVars%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22orderParams%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22scrollNode%22%3A0%2C%22currentPoint%22%3A0%2C%22trackingChildren%22%3A%5B%5D%2C%22trackingParents%22%3A%5B%5D%2C%22trackingOnly%22%3Afalse%2C%22highlightOnly%22%3Afalse%2C%22filterPosition%22%3A0%2C%22singleCallResolutionOpen%22%3A%5B%5D%2C%22snap_drop_1%22%3Anull%2C%22snap_drop_2%22%3Anull%2C%22snap_filter%22%3A%22%22%7D%5D%7D%7D&generalState=%7B%22fileViewOpen%22%3Atrue%2C%22fileViewCollapsed%22%3Atrue%2C%22mainTreeViewCollapsed%22%3Afalse%2C%22callTraceClosed%22%3Afalse%2C%22mainSideNavItem%22%3A%22rules%22%2C%22globalResSelected%22%3Afalse%2C%22isSideBarCollapsed%22%3Afalse%2C%22isRightSideBarCollapsed%22%3Afalse%2C%22selectedFile%22%3A%7B%22uiID%22%3A%224ca3b2%22%2C%22output%22%3A%22.certora_sources%2Fcertora%2Fspecs%2Fvaults%2FVaultHub.spec%22%2C%22name%22%3A%22VaultHub.spec%22%7D%2C%22fileViewFilter%22%3A%22%22%2C%22mainTreeViewFilter%22%3A%22changeTier%22%2C%22contractsFilter%22%3A%22%22%2C%22globalCallResolutionFilter%22%3A%22%22%2C%22currentRuleUiId%22%3A27%2C%22counterExamplePos%22%3A1%2C%22expandedKeysState%22%3A%5B%5D%2C%22expandedFilesState%22%3A%5B%5D%2C%22outlinedfilterShared%22%3A%22000000000%22%7D)</u>
<u>[erve](https://prover.certora.com/output/98279/40c4fc5f187247cba06b6abd826c09e9?anonymousKey=71145caba9b2339b693f12baccbff43e5bd9f416&params=%7B%2227%22%3A%7B%22index%22%3A0%2C%22ruleCounterExamples%22%3A%5B%7B%22name%22%3A%22rule_output_22.json%22%2C%22selectedRepresentation%22%3A%7B%22label%22%3A%22PRETTY%22%2C%22value%22%3A0%7D%2C%22callResolutionSingleFilter%22%3A%22%22%2C%22variablesFilter%22%3A%22%22%2C%22callTraceFilter%22%3A%22%22%2C%22variablesOpenItems%22%3A%5Btrue%2Ctrue%5D%2C%22callTraceCollapsed%22%3Atrue%2C%22rightSidePanelCollapsed%22%3Afalse%2C%22rightSideTab%22%3A%22%22%2C%22callResolutionSingleCollapsed%22%3Atrue%2C%22viewStorage%22%3Atrue%2C%22variablesExpandedArray%22%3A%22%22%2C%22expandedArray%22%3A%22%22%2C%22orderVars%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22orderParams%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22scrollNode%22%3A0%2C%22currentPoint%22%3A0%2C%22trackingChildren%22%3A%5B%5D%2C%22trackingParents%22%3A%5B%5D%2C%22trackingOnly%22%3Afalse%2C%22highlightOnly%22%3Afalse%2C%22filterPosition%22%3A0%2C%22singleCallResolutionOpen%22%3A%5B%5D%2C%22snap_drop_1%22%3Anull%2C%22snap_drop_2%22%3Anull%2C%22snap_filter%22%3A%22%22%7D%5D%7D%7D&generalState=%7B%22fileViewOpen%22%3Atrue%2C%22fileViewCollapsed%22%3Atrue%2C%22mainTreeViewCollapsed%22%3Afalse%2C%22callTraceClosed%22%3Afalse%2C%22mainSideNavItem%22%3A%22rules%22%2C%22globalResSelected%22%3Afalse%2C%22isSideBarCollapsed%22%3Afalse%2C%22isRightSideBarCollapsed%22%3Afalse%2C%22selectedFile%22%3A%7B%22uiID%22%3A%224ca3b2%22%2C%22output%22%3A%22.certora_sources%2Fcertora%2Fspecs%2Fvaults%2FVaultHub.spec%22%2C%22name%22%3A%22VaultHub.spec%22%7D%2C%22fileViewFilter%22%3A%22%22%2C%22mainTreeViewFilter%22%3A%22changeTier%22%2C%22contractsFilter%22%3A%22%22%2C%22globalCallResolutionFilter%22%3A%22%22%2C%22currentRuleUiId%22%3A27%2C%22counterExamplePos%22%3A1%2C%22expandedKeysState%22%3A%5B%5D%2C%22expandedFilesState%22%3A%5B%5D%2C%22outlinedfilterShared%22%3A%22000000000%22%7D)</u>



VaultHub.updateConnection() fails to recalculate the vault's locked value when

OperatorGrid.changeTier() modifies reserve ratio parameters. This allows vault owners to withdraw
funds that should remain locked, violating health requirements and enabling undercollateralization.


VaultHub.sol (lines 474-479):


Python

function updateConnection(address _vault, uint256 _shareLimit, uint256 _reserveRatioBP,

uint256 _forcedRebalanceThresholdBP, uint256 _infraFeeBP, uint256 _liquidityFeeBP, uint256

_reservationFeeBP ) external onlyRole(CHANGE_CONNECTION_ROLE)

{

_//_ _..._ _validation_ _checks_ _..._

connection.shareLimit = uint96(_shareLimit);

connection.reserveRatioBP = uint16(_reserveRatioBP);


_//_ _Updated_

connection.forcedRebalanceThresholdBP = uint16(_forcedRebalanceThresholdBP);

_//_ _Updated_

connection.infraFeeBP = uint16(_infraFeeBP);

connection.liquidityFeeBP = uint16(_liquidityFeeBP);

connection.reservationFeeBP = uint16(_reservationFeeBP);


_//_ _Missing:_ _record.locked_ _recalculation_

}


​ 10


​ ​ ​ ​ ​ ​ ​


Attack scenario:


1.​ Vault has totalValue=1000 ETH, liabilityShares worth 369 ETH, locked=451 ETH, reserveRatioBP=10%
2.​ Vault is healthy under current parameters
3.​ OperatorGrid.changeTier() increases reserveRatioBP to 63.1% and forcedRebalanceThresholdBP to
20%
4.​ locked value remains 451 ETH despite higher reserve requirements
5.​ Owner immediately calls withdraw() for 548 ETH (totalValue - locked = 549 ETH available)
6.​ Withdrawal succeeds because locked value wasn't updated
7.​ Vault now unhealthy with insufficient collateral for new reserve ratio


The invariant "vault's locked value covers liability + reserve ratio" breaks immediately after tier changes.

**Recommendations :** Recalculate locked value in updateConnection() using the same formula as
applyVaultReport(): locked = max(liability - TOTAL_BASIS_POINTS / (TOTAL_BASIS_POINTS reserveRatioBP), CONNECT_DEPOSIT).


**Lido's response:** <u>[Fixed in #PR1425](https://github.com/lidofinance/core/pull/1425)</u>


**Fix Review:** updateConnection() now recalculates locked value when reserve parameters change.


​ 11


​ ​ ​ ​ ​ ​ ​


**Medium Severity Issues**


**M-01 - Redemptions can increase due to rounding in settlement**


Severity: **Medium** Impact: **High** Likelihood: **Low**


Files: VaultHub.sol Status: Fixed Violated Property:
<u>[redemptionIncreaseViolation](https://prover.certora.com/output/98279/d49bf8aceeaf4dceacb884df2a7e68f0?anonymousKey=7b0635e7ccf31f21cb690349585a7566efd1c11f&params=%7B%2233%22%3A%7B%22index%22%3A0%2C%22ruleCounterExamples%22%3A%5B%7B%22name%22%3A%22rule_output_25.json%22%2C%22selectedRepresentation%22%3A%7B%22label%22%3A%22PRETTY%22%2C%22value%22%3A0%7D%2C%22callResolutionSingleFilter%22%3A%22%22%2C%22variablesFilter%22%3A%22%22%2C%22callTraceFilter%22%3A%22%22%2C%22variablesOpenItems%22%3A%5Btrue%2Ctrue%5D%2C%22callTraceCollapsed%22%3Atrue%2C%22rightSidePanelCollapsed%22%3Afalse%2C%22rightSideTab%22%3A%22%22%2C%22callResolutionSingleCollapsed%22%3Atrue%2C%22viewStorage%22%3Afalse%2C%22variablesExpandedArray%22%3A%22%22%2C%22expandedArray%22%3A%222022-10-1-1-1-1-1-1-1-1-11785_1786-12019_2020_2021%22%2C%22orderVars%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22orderParams%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22scrollNode%22%3A%221891%22%2C%22currentPoint%22%3A0%2C%22trackingChildren%22%3A%5B2022%2C2080%2C2151%2C2156%2C2360%2C2952%2C2954%5D%2C%22trackingParents%22%3A%5B1785%2C1786%2C2019%2C2020%2C2021%2C1785%2C1786%2C2019%2C2020%2C2021%2C1785%2C1786%2C2019%2C2020%2C2021%2C1785%2C1786%2C2019%2C2020%2C2021%2C1785%2C1786%2C2019%2C1785%2C1786%2C2019%2C2020%2C2021%2C1785%2C1786%2C2019%5D%2C%22trackingOnly%22%3Afalse%2C%22highlightOnly%22%3Afalse%2C%22filterPosition%22%3A0%2C%22singleCallResolutionOpen%22%3A%5Btrue%2Cfalse%2Cfalse%2Cfalse%2Cfalse%2Cfalse%2Cfalse%2Cfalse%5D%2C%22snap_drop_1%22%3Anull%2C%22snap_drop_2%22%3Anull%2C%22snap_filter%22%3A%22%22%2C%22selected%22%3Anull%7D%5D%7D%7D&generalState=%7B%22fileViewOpen%22%3Atrue%2C%22fileViewCollapsed%22%3Atrue%2C%22mainTreeViewCollapsed%22%3Atrue%2C%22callTraceClosed%22%3Afalse%2C%22mainSideNavItem%22%3A%22rules%22%2C%22globalResSelected%22%3Afalse%2C%22isSideBarCollapsed%22%3Afalse%2C%22isRightSideBarCollapsed%22%3Afalse%2C%22selectedFile%22%3A%7B%22path%22%3A%22.certora_sources%2Fcertora%2Fspecs%2Fvaults%2FVaultHub.spec%22%2C%22name%22%3A%22VaultHub.spec%22%2C%22uiID%22%3A%229c1dda%22%7D%2C%22fileViewFilter%22%3A%22%22%2C%22mainTreeViewFilter%22%3A%22%22%2C%22contractsFilter%22%3A%22%22%2C%22globalCallResolutionFilter%22%3A%22%22%2C%22currentRuleUiId%22%3A33%2C%22counterExamplePos%22%3A1%2C%22expandedKeysState%22%3A%2229-10-12-1-1-1-1-1-1-1-1-128%22%2C%22expandedFilesState%22%3A%5B%5D%2C%22outlinedfilterShared%22%3A%22000000000%22%7D)</u>


**Description:**


In VaultHub's rebalancing mechanism, share-to-ETH conversion rounding causes redemption values to
unintentionally increase during settlement operations. The issue occurs in the rebalancing calculation flow
where shares are converted to ETH and back.


VaultHub.sol (lines 1324-1338):


Python

function _planRebalance( address _vault, VaultRecord storage _record, VaultObligations

storage _obligations ) internal view returns (uint256 valueToRebalance, uint256

sharesToRebalance)

{

uint256 redemptionShares = _getSharesByPooledEth(_obligations.redemptions);

uint256 maxRedemptionsValue = _getPooledEthBySharesRoundUp(redemptionShares);

if (maxRedemptionsValue < _obligations.redemptions) redemptionShares += 1;


uint256 cappedRedemptionsShares =

Math256.min(_record.liabilityShares, redemptionShares);

sharesToRebalance = Math256.min(cappedRedemptionsShares, _getSharesByPooledEth(balance));

valueToRebalance = _getPooledEthBySharesRoundUp(sharesToRebalance);


}


The vulnerability chain:


​ 12


​ ​ ​ ​ ​ ​ ​


1.​ redemptionShares calculated by converting ETH to shares (rounds down)

2.​ maxRedemptionsValue converts back to ETH using _getPooledEthBySharesRoundUp (rounds

up)

3.​ If maxRedemptionsValue < _obligations.redemptions, an extra share is added

4.​ This process can cause small incremental increases in redemption values

5.​ Affected functions: applyVaultReport(), resumeBeaconChainDeposits(), and

settleVaultObligations()


The rounding errors accumulate over multiple reports, gradually inflating redemption obligations beyond what

should be settable only via setVaultRedemptions() .


**Recommendations:** Use consistent rounding direction (round down for both conversions) or explicitly cap

redemption increases to prevent inflation outside of setVaultRedemptions() .


**Lido's response:** <u>[Fixed in PR #1350.](https://github.com/lidofinance/core/issues/1350)</u> The fix refactored the redemption calculation logic to use consistent
rounding and prevent unintended increases.


**Fix Review:** T he refactoring ensures redemptions can only increase through explicit setVaultRedemptions()
calls by eliminating the rounding inconsistency in the conversion chain. The new implementation maintains
redemption invariants across all settlement operations.


**M-02 - Shortfall rebalance insufficient for vault health**


Severity: **Medium** Impact: **High** Likelihood: **Low**


Files: VaultHub.sol Status: Fixed Violated Property:
<u>[shortfallValueIsSufficient](https://prover.certora.com/output/98279/1fa6d38cb387406389b4b6586a90e9bc?anonymousKey=02e315975ed24b256fcb0b6179e60cdf48e248ed&params=%7B%2229%22%3A%7B%22index%22%3A0%2C%22ruleCounterExamples%22%3A%5B%7B%22name%22%3A%22rule_output_24.json%22%2C%22selectedRepresentation%22%3A%7B%22label%22%3A%22PRETTY%22%2C%22value%22%3A0%2C%22icon%22%3A%22PRETTY%22%2C%22example%22%3A%22MAX_UINT8%22%7D%2C%22callResolutionSingleFilter%22%3A%22%22%2C%22variablesFilter%22%3A%22%22%2C%22callTraceFilter%22%3A%22%22%2C%22variablesOpenItems%22%3A%5Btrue%2Ctrue%5D%2C%22callTraceCollapsed%22%3Atrue%2C%22rightSidePanelCollapsed%22%3Afalse%2C%22rightSideTab%22%3A%22Global%20state%20diff%22%2C%22callResolutionSingleCollapsed%22%3Atrue%2C%22viewStorage%22%3Atrue%2C%22variablesExpandedArray%22%3A%22%22%2C%22expandedArray%22%3A%22%22%2C%22orderVars%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22orderParams%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22scrollNode%22%3A%221%22%2C%22currentPoint%22%3A0%2C%22trackingChildren%22%3A%5B%5D%2C%22trackingParents%22%3A%5B%5D%2C%22trackingOnly%22%3Afalse%2C%22highlightOnly%22%3Afalse%2C%22filterPosition%22%3A0%2C%22singleCallResolutionOpen%22%3A%5Btrue%2Cfalse%2Cfalse%2Cfalse%2Cfalse%2Cfalse%5D%2C%22snap_drop_1%22%3A0%2C%22snap_drop_2%22%3A85%2C%22snap_filter%22%3A%22%22%7D%5D%7D%7D&generalState=%7B%22fileViewOpen%22%3Afalse%2C%22fileViewCollapsed%22%3Atrue%2C%22mainTreeViewCollapsed%22%3Atrue%2C%22callTraceClosed%22%3Afalse%2C%22mainSideNavItem%22%3A%22rules%22%2C%22globalResSelected%22%3Afalse%2C%22isSideBarCollapsed%22%3Afalse%2C%22isRightSideBarCollapsed%22%3Afalse%2C%22selectedFile%22%3A%22%22%2C%22fileViewFilter%22%3A%22%22%2C%22mainTreeViewFilter%22%3A%22%22%2C%22contractsFilter%22%3A%22%22%2C%22globalCallResolutionFilter%22%3A%22%22%2C%22currentRuleUiId%22%3A29%2C%22counterExamplePos%22%3A1%2C%22expandedKeysState%22%3A%224-10-1-02-1-04-1-1-1-1-1-1%22%2C%22expandedFilesState%22%3A%5B%5D%2C%22outlinedfilterShared%22%3A%22000000000%22%7D)</u>


**Description:**


​ 13


​ ​ ​ ​ ​ ​ ​


VaultHub.rebalanceShortfall() may leave a vault unhealthy due to rounding, especially when

reserveRatioBP == forcedRebalanceThresholdBP .


Example: Vault has 1000 ETH totalValue, liability of 689 shares (801 ETH at current rate), RR=20%, and

shortfall calculates as 5 shares. After rebalancing 5 shares (6 ETH worth), vault totalValue becomes 994 ETH,

liability becomes 796 ETH, but threshold remains at 795 ETH. The vault is still unhealthy and requires multiple

rebalance calls to achieve health.


**Recommendations:** Calculate the exact shortfall including a rounding buffer to ensure a single rebalance

call is sufficient to restore vault health. Add Math.ceilDiv() for share-to-ETH conversions in shortfall
calculations.


**Lido's response:** Fixed


**Fix Review:** <u>[Fixed in PR1549.](https://github.com/lidofinance/core/pull/1549)</u>


​ 14


​ ​ ​ ​ ​ ​ ​


**M-03 - Staking limits bypass via external ether rebalancing**


Severity: **Medium** Impact: **High** Likelihood: **Low**



Files: Lido.sol,
VaultHub.sol


**Description:**



Status: Acknowledged Violated Property:
<u>[stakingLimitsAreKept](https://prover.certora.com/output/98279/fa1a7415ae8546a38117fb489a88a72b?anonymousKey=b2dbc9df124a178b91965b4fd4a32acfb3fa1a6d&params=%7B%2275%22%3A%7B%22index%22%3A0%2C%22ruleCounterExamples%22%3A%5B%7B%22name%22%3A%22rule_output_23.json%22%2C%22selectedRepresentation%22%3A%7B%22label%22%3A%22PRETTY%22%2C%22value%22%3A0%7D%2C%22callResolutionSingleFilter%22%3A%22%22%2C%22variablesFilter%22%3A%22%22%2C%22callTraceFilter%22%3A%22%22%2C%22variablesOpenItems%22%3A%5Btrue%2Ctrue%5D%2C%22callTraceCollapsed%22%3Atrue%2C%22rightSidePanelCollapsed%22%3Afalse%2C%22rightSideTab%22%3A%22%22%2C%22callResolutionSingleCollapsed%22%3Atrue%2C%22viewStorage%22%3Atrue%2C%22variablesExpandedArray%22%3A%22%22%2C%22expandedArray%22%3A%22%22%2C%22orderVars%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22orderParams%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22scrollNode%22%3A0%2C%22currentPoint%22%3A0%2C%22trackingChildren%22%3A%5B%5D%2C%22trackingParents%22%3A%5B%5D%2C%22trackingOnly%22%3Afalse%2C%22highlightOnly%22%3Afalse%2C%22filterPosition%22%3A0%2C%22singleCallResolutionOpen%22%3A%5Btrue%2Cfalse%5D%2C%22snap_drop_1%22%3Anull%2C%22snap_drop_2%22%3Anull%2C%22snap_filter%22%3A%22%22%7D%5D%7D%7D&generalState=%7B%22fileViewOpen%22%3Afalse%2C%22fileViewCollapsed%22%3Atrue%2C%22mainTreeViewCollapsed%22%3Atrue%2C%22callTraceClosed%22%3Afalse%2C%22mainSideNavItem%22%3A%22rules%22%2C%22globalResSelected%22%3Afalse%2C%22isSideBarCollapsed%22%3Afalse%2C%22isRightSideBarCollapsed%22%3Afalse%2C%22selectedFile%22%3A%22%22%2C%22fileViewFilter%22%3A%22%22%2C%22mainTreeViewFilter%22%3A%22%22%2C%22contractsFilter%22%3A%22%22%2C%22globalCallResolutionFilter%22%3A%22%22%2C%22currentRuleUiId%22%3A75%2C%22counterExamplePos%22%3A1%2C%22expandedKeysState%22%3A%2227-10-12-1-1-1-1-1-1-1-126-1%22%2C%22expandedFilesState%22%3A%5B%5D%2C%22outlinedfilterShared%22%3A%22001000000%22%7D)</u>



Lido.rebalanceExternalEtherToInternal() completely ignores staking limit mechanisms. This allows

unlimited deposits via external rebalancing, circumventing STAKING_CONTROL and rate limiting. This breaks a
fundamental protocol safeguard against excessive deposits.


Lido.sol


Python

function rebalanceExternalEtherToInternal(uint256 _amountOfShares) external

{

_auth(_vaultHub()); _whenNotStopped();

_//_ _Missing_ _staking_ _limit_ _checks_

uint256 etherAmount = getPooledEthByShares(_amountOfShares);

_burnShares(msg.sender, _amountOfShares);

_setExternalShares(getExternalShares()  - _amountOfShares);

_submit(address(0));

}


**Recommendations:** Apply staking limit checks in the rebalance function, or exempt only amounts up to the
current available limit. Ensure rebalancing operations respect global deposit limits.


**Lido's response:** Rebalancing bypasses the limits, but minting and burning external shares now takes the
limits into account. Rebalancing does not affect the total issuance of a token (just internalizes shares) so it is
safe from Lido perspective. It may also affect a simulatedShareRate check in OracleReportSanityChecker, but
the parameter can be modified to avoid any interruption.


​ 15


​ ​ ​ ​ ​ ​ ​


**Fix Review:** Acceptable on Certora side as rebalancing just internalizes shares.



​ 16


​ ​ ​ ​ ​ ​ ​


**Low Severity Issues**


**L-01 - Zero external shares despite non-zero vault liabilities due to rounding**


Severity: **Low** Impact: **Low** Likelihood: **Low**



Files: VaultHub.sol,
Lido.sol


**Description:**



Status: Fixed Violated Property:
<u>[strictlyTooManyLiabilityShares](https://prover.certora.com/output/98279/191ba8e557a949ad80f333bdd63593b7?anonymousKey=a737553e95bb3292e3adec8d56770d7621cd7910&params=%7B%2228%22%3A%7B%22index%22%3A0%2C%22ruleCounterExamples%22%3A%5B%7B%22name%22%3A%22rule_output_20.json%22%2C%22selectedRepresentation%22%3A%7B%22label%22%3A%22PRETTY%22%2C%22value%22%3A0%7D%2C%22callResolutionSingleFilter%22%3A%22%22%2C%22variablesFilter%22%3A%22%22%2C%22callTraceFilter%22%3A%22%22%2C%22variablesOpenItems%22%3A%5Btrue%2Ctrue%5D%2C%22callTraceCollapsed%22%3Atrue%2C%22rightSidePanelCollapsed%22%3Afalse%2C%22rightSideTab%22%3A%22%22%2C%22callResolutionSingleCollapsed%22%3Atrue%2C%22viewStorage%22%3Atrue%2C%22variablesExpandedArray%22%3A%22%22%2C%22expandedArray%22%3A%22789-10-1-1-1-1-1-1-1-1-1656-1788%22%2C%22orderVars%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22orderParams%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22scrollNode%22%3A0%2C%22currentPoint%22%3A2%2C%22trackingChildren%22%3A%5B48%2C787%2C3258%5D%2C%22trackingParents%22%3A%5B%5D%2C%22trackingOnly%22%3Afalse%2C%22highlightOnly%22%3Afalse%2C%22filterPosition%22%3A0%2C%22singleCallResolutionOpen%22%3A%5Btrue%2Cfalse%2Cfalse%2Cfalse%5D%2C%22snap_drop_1%22%3Anull%2C%22snap_drop_2%22%3Anull%2C%22snap_filter%22%3A%22%22%2C%22selected%22%3A3258%7D%5D%7D%7D&generalState=%7B%22fileViewOpen%22%3Atrue%2C%22fileViewCollapsed%22%3Atrue%2C%22mainTreeViewCollapsed%22%3Afalse%2C%22callTraceClosed%22%3Afalse%2C%22mainSideNavItem%22%3A%22rules%22%2C%22globalResSelected%22%3Afalse%2C%22isSideBarCollapsed%22%3Afalse%2C%22isRightSideBarCollapsed%22%3Afalse%2C%22selectedFile%22%3A%7B%22uiID%22%3A%22ee9388%22%2C%22output%22%3A%22.certora_sources%2Fcertora%2Fspecs%2Fcore%2FLido_and_VaultHub.spec%22%2C%22name%22%3A%22Lido_and_VaultHub.spec%22%7D%2C%22fileViewFilter%22%3A%22%22%2C%22mainTreeViewFilter%22%3A%22%22%2C%22contractsFilter%22%3A%22%22%2C%22globalCallResolutionFilter%22%3A%22%22%2C%22currentRuleUiId%22%3A28%2C%22counterExamplePos%22%3A1%2C%22expandedKeysState%22%3A%2231-10-00_2_3_4-1-1-1-1-020_21_24-027_28-029_31-1-1%22%2C%22expandedFilesState%22%3A%5B%5D%2C%22outlinedfilterShared%22%3A%22000000000%22%7D)</u>



When the internal ETH:shares ratio falls below 1, repeated small rebalances can burn more
external shares than liability shares due to rounding up in share value calculations.


vaultHub.sol


Python

function _rebalance(address _vault, VaultRecord storage _record, uint256 _shares) internal

{

_//_ _Rounds_ _up_ _when_ _converting_ _shares_ _to_ _ETH_ _value_

uint256 valueToRebalance = _getPooledEthBySharesRoundUp(_shares);

_//_ _Burns_ _external_ _shares_ _based_ _on_ _rounded-up_ _value_

}


Vulnerability scenario (when ratio is 35 ETH : 36 shares):


1.​ Vault has liabilities: 35 liability shares
2.​ Initial external shares: 36
3.​ Rebalance 35 shares: _getPooledEthBySharesRoundUp(35) = 36 ETH equivalent
4.​ Burns 36 external shares (all of them)
5.​ Liability shares still 35 (non-zero)
6.​ Result: externalShares = 0, liabilityShares = 35


This creates an accounting mismatch where the last vaults disconnecting could have non-zero liabilities but
zero external shares backing them. The vault becomes unable to disconnect unless VaultHub manually
internalizes the debt.


​ 17


​ ​ ​ ​ ​ ​ ​


**Recommendations:** Use consistent rounding direction (round down for both share burns and liability
calculations), or track and periodically reconcile rounding errors to prevent accumulation.

**Lido's response:** <u>[Fixed in #PR1419.](https://github.com/lidofinance/core/pull/1419)</u>


**Fix Review:** Fixed.


**L-02 - If shares rate is less than 1 anyone can transfer shares from anyone else**


Severity: **Low** Impact: **Low** Likelihood: **Low**


Files: StETH.sol Status: Acknowledged Violated Property:
<u>[burnerDoesNotAffectThirdParty](https://prover.certora.com/output/98279/f92d29c7a03d4de882a76e1c862c5e7f?anonymousKey=f4b694a5459e46232177db125e7773d4a0bf5e4f&params=%7B%2221%22%3A%7B%22index%22%3A0%2C%22ruleCounterExamples%22%3A%5B%7B%22name%22%3A%22rule_output_39.json%22%2C%22selectedRepresentation%22%3A%7B%22label%22%3A%22PRETTY%22%2C%22value%22%3A0%2C%22icon%22%3A%22PRETTY%22%2C%22example%22%3A%22MAX_UINT8%22%7D%2C%22callResolutionSingleFilter%22%3A%22%22%2C%22variablesFilter%22%3A%22%22%2C%22callTraceFilter%22%3A%22%22%2C%22variablesOpenItems%22%3A%5Btrue%2Ctrue%5D%2C%22callTraceCollapsed%22%3Atrue%2C%22rightSidePanelCollapsed%22%3Afalse%2C%22rightSideTab%22%3A%22Variables%22%2C%22callResolutionSingleCollapsed%22%3Atrue%2C%22viewStorage%22%3Atrue%2C%22variablesExpandedArray%22%3A%22%22%2C%22expandedArray%22%3A%22417-10-131-149_69_70-1-1132-1-1244-1-1-1-1397_415_416%22%2C%22orderVars%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22orderParams%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22scrollNode%22%3A%221%22%2C%22currentPoint%22%3A0%2C%22trackingChildren%22%3A%5B%5D%2C%22trackingParents%22%3A%5B%5D%2C%22trackingOnly%22%3Afalse%2C%22highlightOnly%22%3Afalse%2C%22filterPosition%22%3A0%2C%22singleCallResolutionOpen%22%3A%5Btrue%2Cfalse%2Cfalse%5D%2C%22snap_drop_1%22%3Anull%2C%22snap_drop_2%22%3Anull%2C%22snap_filter%22%3A%22%22%7D%5D%7D%7D&generalState=%7B%22fileViewOpen%22%3Atrue%2C%22fileViewCollapsed%22%3Atrue%2C%22mainTreeViewCollapsed%22%3Atrue%2C%22callTraceClosed%22%3Afalse%2C%22mainSideNavItem%22%3A%22rules%22%2C%22globalResSelected%22%3Afalse%2C%22isSideBarCollapsed%22%3Afalse%2C%22isRightSideBarCollapsed%22%3Afalse%2C%22selectedFile%22%3A%7B%22uiID%22%3A%22bf1409%22%2C%22output%22%3A%22.certora_sources%2Fcertora%2Fspecs%2Fmisc%2Fburner.spec%22%2C%22name%22%3A%22burner.spec%22%7D%2C%22fileViewFilter%22%3A%22%22%2C%22mainTreeViewFilter%22%3A%22%22%2C%22contractsFilter%22%3A%22%22%2C%22globalCallResolutionFilter%22%3A%22%22%2C%22currentRuleUiId%22%3A21%2C%22counterExamplePos%22%3A1%2C%22expandedKeysState%22%3A%223-10-1-1-03-1-1-1-1-1-1-1%22%2C%22expandedFilesState%22%3A%5B%5D%2C%22outlinedfilterShared%22%3A%22000000000%22%7D)</u>
<u>[Shares](https://prover.certora.com/output/98279/f92d29c7a03d4de882a76e1c862c5e7f?anonymousKey=f4b694a5459e46232177db125e7773d4a0bf5e4f&params=%7B%2221%22%3A%7B%22index%22%3A0%2C%22ruleCounterExamples%22%3A%5B%7B%22name%22%3A%22rule_output_39.json%22%2C%22selectedRepresentation%22%3A%7B%22label%22%3A%22PRETTY%22%2C%22value%22%3A0%2C%22icon%22%3A%22PRETTY%22%2C%22example%22%3A%22MAX_UINT8%22%7D%2C%22callResolutionSingleFilter%22%3A%22%22%2C%22variablesFilter%22%3A%22%22%2C%22callTraceFilter%22%3A%22%22%2C%22variablesOpenItems%22%3A%5Btrue%2Ctrue%5D%2C%22callTraceCollapsed%22%3Atrue%2C%22rightSidePanelCollapsed%22%3Afalse%2C%22rightSideTab%22%3A%22Variables%22%2C%22callResolutionSingleCollapsed%22%3Atrue%2C%22viewStorage%22%3Atrue%2C%22variablesExpandedArray%22%3A%22%22%2C%22expandedArray%22%3A%22417-10-131-149_69_70-1-1132-1-1244-1-1-1-1397_415_416%22%2C%22orderVars%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22orderParams%22%3A%5B%22%22%2C%22%22%2C0%5D%2C%22scrollNode%22%3A%221%22%2C%22currentPoint%22%3A0%2C%22trackingChildren%22%3A%5B%5D%2C%22trackingParents%22%3A%5B%5D%2C%22trackingOnly%22%3Afalse%2C%22highlightOnly%22%3Afalse%2C%22filterPosition%22%3A0%2C%22singleCallResolutionOpen%22%3A%5Btrue%2Cfalse%2Cfalse%5D%2C%22snap_drop_1%22%3Anull%2C%22snap_drop_2%22%3Anull%2C%22snap_filter%22%3A%22%22%7D%5D%7D%7D&generalState=%7B%22fileViewOpen%22%3Atrue%2C%22fileViewCollapsed%22%3Atrue%2C%22mainTreeViewCollapsed%22%3Atrue%2C%22callTraceClosed%22%3Afalse%2C%22mainSideNavItem%22%3A%22rules%22%2C%22globalResSelected%22%3Afalse%2C%22isSideBarCollapsed%22%3Afalse%2C%22isRightSideBarCollapsed%22%3Afalse%2C%22selectedFile%22%3A%7B%22uiID%22%3A%22bf1409%22%2C%22output%22%3A%22.certora_sources%2Fcertora%2Fspecs%2Fmisc%2Fburner.spec%22%2C%22name%22%3A%22burner.spec%22%7D%2C%22fileViewFilter%22%3A%22%22%2C%22mainTreeViewFilter%22%3A%22%22%2C%22contractsFilter%22%3A%22%22%2C%22globalCallResolutionFilter%22%3A%22%22%2C%22currentRuleUiId%22%3A21%2C%22counterExamplePos%22%3A1%2C%22expandedKeysState%22%3A%223-10-1-1-03-1-1-1-1-1-1-1%22%2C%22expandedFilesState%22%3A%5B%5D%2C%22outlinedfilterShared%22%3A%22000000000%22%7D)</u>


**Description:**


When the share rate falls below 1 ETH per share, anyone can call transferSharesFrom() without proper
allowance if the ETH value of the shares being transferred rounds to zero.


StETH.sol (lines 388-396):


Python

function transferSharesFrom(

address _sender, address _recipient, uint256 _sharesAmount

) external returns (uint256) {

uint256 tokensAmount = getPooledEthByShares(_sharesAmount);

// If tokensAmount rounds to 0, allowance check passes with 0

_spendAllowance(_sender, msg.sender, tokensAmount);

_transferShares(_sender, _recipient, _sharesAmount);

return tokensAmount;

}


​ 18


​ ​ ​ ​ ​ ​ ​


StETH.sol (lines 462-468):


Python

function _spendAllowance(address _owner, address _spender, uint256 _amount) internal {

uint256 currentAllowance = allowances[_owner][_spender];

if (currentAllowance != INFINITE_ALLOWANCE) {

// If _amount is 0, this check passes with any allowance

require(currentAllowance >= _amount, "ALLOWANCE_EXCEEDED");

_approve(_owner, _spender, currentAllowance      - _amount);

}

}


Attack scenario (when share rate < 1):


1.​ Share rate: 0.9 ETH per share
2. ​ Attacker calls transferSharesFrom(victim, attacker, 1) with 1 share
3. ​ getPooledEthByShares(1) = 0 (rounds down)
4. ​ _spendAllowance(victim, attacker, 0) passes (0 <= any allowance)
5.​ 1 share transferred without proper authorization


While this requires the extremely unlikely scenario of share rate < 1, it represents a logical flaw in access
control.


**Recommendations :** Add explicit zero-value checks in both transferSharesFrom() and _spendAllowance()
to prevent transfers when the token amount is zero.
**Lido's response:** <u>[Marked as duplicate of existing issue #796. While theoretically possible, the scenario of](https://github.com/lidofinance/core/issues/796)</u>
share rate < 1 is extremely unlikely in practice would require burning thousands of wei i gas to steal 1 wei of
stETH this way.


**Fix Review:** Acknowledged.


​ 19


​ ​ ​ ​ ​ ​ ​


**L-03 - Missing connection check allows operations on disconnected vaults**


Severity: **Low** Impact: **Low** Likelihood: **Low**


Files: VaultHub.sol Status: Fixed Violated Property:
updateOnlyConnected


**Description:**


The settleVaultObligations() function can be executed on disconnected vaults, allowing state
modifications on vaults that are no longer tracked by VaultHub.


VaultHub.sol (line 911):


Python

function settleVaultObligations(address _vault) external

{

_//_ _Missing:_ __requireConnected()_ _check_

_//_ _Function_ _proceeds_ _to_ _settle_ _obligations_ _even_ _if_ _vault_ _disconnected_

VaultRecord storage record = _vaultRecord(_vault);

VaultObligations storage obligations = _vaultObligations(_vault);

_settleObligations(_vault, record, obligations, NO_UNSETTLED_ALLOWANCE);

}


Impact:


1.​ Disconnected vaults can have their obligations settled
2.​ State changes occur on vaults not actively managed by VaultHub
3.​ Creates inconsistent accounting between connected and disconnected vaults
4.​ Obligations updated for vaults that shouldn't be participating in protocol


This breaks the invariant that only connected vaults should have their obligations actively managed by the
protocol.


​ 20


​ ​ ​ ​ ​ ​ ​


**Recommendation:** Add _requireConnected(_vault) check at the beginning of

settleVaultObligations() to ensure operations only affect active vaults.


**Lido's response:** Fixed by adding connection requirement check to the function.


**Fix Review:** The fix ensures obligation settlement only occurs for vaults actively connected to VaultHub,
maintaining proper accounting boundaries..


**L-04 - Solidity 0.4.24 allocates more memory than needed**


Severity: **Low** Impact: **Low** Likelihood: **Low**


Files: deposit_contract.sol Status: Acknowledged Violated Property: N/A


**Description:**


A compiler bug in Solidity 0.4.24 causes excessive memory allocation for constant-size byte arrays. When
creating new bytes(48), the compiler allocates 32 * 48 = 1536 bytes instead of the intended 48 bytes.


SigningKeys.sol:


Python

function saveKeysSigs( uint256 _nodeOperatorId, uint256 _startIndex, uint256 _keysCount,

bytes _pubkeys, bytes _signatures ) external

{

_//_ _Each_ _signature_ _is_ _96_ _bytes_ _(BLS_ _signature)_

_//_ _Code_ _uses:_ _new_ _bytes(48)_ _for_ _pubkey_ _allocation_

_//_ _Compiler_ _bug:_ _allocates_ _1536_ _bytes_ _instead_ _of_ _48_

bytes memory pubkey = new bytes(48);

_//_ _..._ _signature_ _processing_

}


Impact:


●​ Every call to saveKeysSigs wastes approximately 1488 bytes of memory per key

●​ For batch operations with multiple keys, waste multiplies significantly


​ 21


​ ​ ​ ​ ​ ​ ​


●​ Increased gas costs for all key signature save operations

●​ Affects all deployed contracts using Solidity 0.4.24


The bug occurs because Solidity 0.4.24 misinterprets constant array size declarations, treating the size as a

multiplier rather than the total byte count.


**Recommendations:** Upgrade to a more recent solidity version.All subsequent key management operations
will use correct memory allocation.


**Lido's response:** Acknowledged. The found problem is a optimization, although a tricky one and does not
have any security impact, also, the mentioned library is used in NodeOperatorRegistry that is not touched by
V3 update .The bug is noted and a fix is planned to be delivered with the next NodeOperatorRegistry update.


**Fix Review:** For existing deployed contracts, the inefficiency remains but is tolerable given the contract's
limited usage patterns.


**L-05 - Default tier params not validated during initialization**


Severity: **Low** Impact: **Low** Likelihood: **Low**


Files: OperatorGrid.sol Status: Fixed Violated Property:
<u>tierReserveRatioGeThreshold</u>


**Description:**


OperatorGrid.initialize() doesn't call _validateParams() for the default tier unlike

registerTiers() . This means the default tier could have invalid parameters, such as

forcedRebalanceThresholdBP > reserveRatioBP . This creates systemic risk since all new vaults start
with potentially invalid parameters.

**Recommendations:** Add _validateParams() call for the default tier during initialization to ensure tier
parameter validity from deployment.


​ 22


​ ​ ​ ​ ​ ​ ​


**Lido's response:** <u>[Fixed in PR #1317.](https://github.com/lidofinance/core/pull/1317)</u> Default tier parameters now undergo validation during OperatorGrid
initialization.


**Fix Review:** Fixed. Initialization now validates default tier parameters using the same validation logic applied
to custom tiers, preventing invalid configurations.


​ 23


​ ​ ​ ​ ​ ​ ​


**Informational Issues**


**I-01 - The value of fee shares may be too low**


**Description:**


Fee calculation logic may compute fee share values that are too low in certain edge cases, particularly when
dealing with small liability amounts or specific rounding scenarios. The issue arises from the order of
operations in fee calculations and share-to-ETH conversions.


When fees are calculated on small liability amounts or when multiple rounding operations compound, the
resulting fee shares may round down more aggressively than intended, slightly shortchanging fee recipients.
While individually small, over many operations this could accumulate to non-trivial amounts.


**Recommendations:** Review fee calculation order of operations to minimize precision loss.


**Lido's response:** Acknowledged. Fee calculations use conservative rounding that slightly favors the protocol
over fee recipients.


**Fix review:** The behavior is acceptable.


**Formal Verification**


**Verification Methodology**


We performed verification of the **Lido** protocol using the Certora verification tool which is based
on Satisfiability Modulo Theories (SMT). In short, the Certora verification tool works by compiling
[formal specifications written in the Certora Verification Language (CVL) and](https://docs.certora.com/en/latest/docs/cvl/index.html) **Lido** ’s
implementation source code written in Solidity. ​
More information about Certora’s tooling can be found in the <u>[Certora Technology Whitepaper.](https://docs.certora.com/en/latest/docs/whitepaper/index.html)</u>


​ 24


​ ​ ​ ​ ​ ​ ​


If a property is verified with this methodology it means the specification in CVL holds for all
possible inputs. However specifications must introduce assumptions to rule out situations which
are impossible in realistic scenarios (e.g. to specify the valid range for an input parameter).
Additionally, SMT-based verification is notoriously computationally difficult. As a result, we
introduce overapproximations (replacing real computations with broader ranges of values) and
underapproximations (replacing real computations with fewer values) to make verification
feasible.


**Rules:** A rule is a verification task possibly containing assumptions, calls to the relevant
functionality that is symbolically executed and assertions that are verified on any resulting states
from the computation.


**Inductive Invariants:** Inductive invariants are proved by induction on the structure of a smart
contract. We use constructors as a base case, and consider all other (relevant) externally callable
functions that can change the storage as step cases. ​
Specifically, to prove the base case, we show that a property holds in any resulting state after a
symbolic call to the respective constructor. For proving step cases, we generally assume a state
where the invariant holds (induction hypothesis), symbolically execute the functionality under
investigation, and prove that after this computation any resulting state satisfies the invariant.


​ 25


​ ​ ​ ​ ​ ​ ​


**Verification Notations**



Formally Verified


Formally Verified After Fix



The rule is verified for every state of the
contract(s), under the assumptions of the
scope/requirements in the rule.


The rule was violated due to an issue in the
code and was successfully verified after
fixing the issue



A counter-example exists that violates one
Violated
of the assertions of the rule.



Manually audited and
tested



In case of verification intractability, the rule
is battle-tested with fuzz test and manual
audit.



**General Assumptions and Simplifications**


**Code Modifications (Munging)**


The verification required targeted code modifications stored as git patches to enable tractable analysis. These
modifications do not alter contract semantics:


●​ **munge-total-shares-access.patch** : Refactored internal access to total shares in StETH.sol by

introducing a _setTotalShares() internal function. This enables the Prover to reason about share

modifications without altering the contract's behavior.

●​ **munge-strategy-lib.patch** : Changed visibility of MinFirstAllocationStrategy.allocate() from

public to internal to improve verification performance without affecting contract functionality.

●​ **munge-IStakingVault-path-safe-assembly.patch** : Modified safe assembly operations in staking vault

interfaces to support static analysis.


​ 26


​ ​ ​ ​ ​ ​ ​


**Library and External Call Summarizations**


Due to computational complexity and cryptographic operations that exceed SMT solver capabilities, the following
libraries and external functions are summarized:


**BLS Cryptography (BLS12_381 Library)**


●​ verifyDepositMessage(), sha256Pair(), and pubkeyRoot() are summarized as NONDET

(non-deterministic). The Prover cannot model BLS12-381 pairing operations and EIP-2537 precompiles, but
assumes these cryptographic operations behave correctly when called.


**SSZ and Consensus Layer Proofs**


●​ SSZ.hashTreeRoot() and SSZ.verifyProof() summarized as NONDET

●​ CLProofVerifier._validatePubKeyWCProof() summarized as NONDET

●​ These summaries overapproximate beacon chain proof verification while maintaining soundness for the
protocol logic being verified.


**MerkleProof Library**


●​ MerkleProof.verify() is summarized to always return true in LazyOracle properties, assuming Merkle

proofs are correctly constructed when provided.


**Share-ETH Conversion Functions**


The following conversions between shares and ETH (implemented in StETH.sol) are summarized with simplified

implementations:


●​ getSharesByPooledEth(uint256)

●​ getPooledEthByShares(uint256)

●​ getPooledEthBySharesRoundUp(uint256)


These summaries are functionally equivalent modulo arithmetic under/overflows and division by zero. In particular,
conversions assume the denominator (total shares or total pooled ether) is non-zero, and all intermediate and final

results fit within uint256.


**Accounting Fee Calculations**


●​ Accounting._calculateTotalProtocolFeeShares() is summarized with an equivalent implementation

that simplifies arithmetic while assuming no overflows or division by zero occur. This enables tractable
reasoning about fee distribution.


​ 27


​ ​ ​ ​ ​ ​ ​


●​ PositiveTokenRebaseLimiter.getSharesToBurnLimit() is similarly summarized to avoid complex

nested arithmetic.


**Staking Router Assumptions**


●​ The StakingRouter is assumed to have at most two staking modules with constant parameters throughout
verification.

●​ Calls to WithdrawalQueueBase.prefinalize() are summarized assuming at least one share per batch

and that maximum share rates are not exceeded.

●​ StakingRouter.reportRewardsMinted() and StakingRouter.deposit() are summarized as NONDET,

which is not fully sound but acceptable for the properties verified.


**Access Control and Governance**


●​ OpenZeppelin's AccessManager framework permissions are summarized via NONDET for hasPermission()

checks. The concrete access control configuration is post-deployment and outside verification scope.

●​ AragonOS IKernel.hasPermission() similarly summarized as NONDET.

●​ Recovery vault operations (getRecoveryVault()) are treated as non-deterministic.


**Dispatcher Summaries**


Several external interfaces use DISPATCHER(true) to allow the Prover to dispatch calls to their implementations

when linking is available:


●​ StakingVault operations: withdraw(), fund(), acceptOwnership(), requestValidatorExit(), etc.

●​ PredepositGuarantee: proveUnknownValidator()

●​ Burner: commitSharesToBurn(), requestBurnShares()

●​ Vault operations: withdrawRewards(), withdrawWithdrawals()


**Oracle and Timestamp Assumptions**


●​ LazyOracle's latestReportTimestamp() is assumed constant (summarized as CONSTANT or NONDET) for

properties that don't focus on timestamp progression.

●​ AccountingOracle's getLastProcessingRefSlot() is treated as constant, which is acceptable for the

verified properties.

●​ Sanity checker functions (checkAccountingOracleReport, checkWithdrawalQueueOracleReport,

etc.) use DISPATCHER(true).


**Optimistic Assumptions for Tractability**


●​ **Optimistic Fallback** : Enabled to allow verification to proceed when certain operations cannot be fully
resolved

​ 28


​ ​ ​ ​ ​ ​ ​


●​ **Optimistic Hashing** : Hash operations use simplified modeling with hashing_length_bound of 98 bytes

●​ **Optimistic Loop** : Loop unrolling limited to 2 iterations (loop_iter: 2)


**VaultHub and Staking Vaults**


●​ Withdrawal credential proofs via EIP-4788 beacon roots are assumed correct (beacon block header

validation summarized as NONDET)

●​ Triggerable withdrawals to the beacon chain withdrawal request contract are not fully modeled (DISPATCH

[] default NONDET)


**Lido and StETH**

The following conversions between shares and ETH (implemented in StETH.sol) are summarized with simplified

implementations:

●​ getSharesByPooledEth(uint256)

●​ getPooledEthByShares(uint256)

●​ getPooledEthBySharesRoundUp(uint256)
These summaries are functionally equivalent modulo arithmetic under- and overflows and division by zero errors. In
particular, on any conversion from shares to ETH, or vice versa, assumes that the respective denominator or the
conversion rate is non-zero, and the final result (as well as all intermediate calculations) fit into the desired type

(uint256).


**LazyOracle**


●​ Properties assume no operations occur at block timestamp 0
●​ Quarantine state consistency rules rely on the assumption that quarantine periods and thresholds remain
within reasonable bounds


**Compilation Configuration**


●​ Multiple Solidity versions are used: 0.4.24 (Lido core), 0.8.9 (Accounting, Burner), 0.8.25 (Vaults,
OperatorGrid, PredepositGuarantee)

●​ EVM versions: constantinople for 0.4.24 contracts, istanbul for 0.8.9 contracts, cancun for 0.8.25

contracts

●​ Most contracts compiled without via-ir, except vault-related contracts (VaultHub, StakingVault, etc.)

which use via-ir for optimization


All properties verified under these assumptions demonstrate correctness for the specified behavior, with explicit
documentation where soundness is intentionally relaxed for tractability.


​ 29


​ ​ ​ ​ ​ ​ ​


**Formal Verification Properties Overview**


**ID** **Title** **Impact** **Status**



<u>P-AC-01</u> Accounting Fee
Computation


<u>P-AC-02</u> Oracle Report
Handling Integrity


<u>P-BU-01</u> Burner Shares Can
Only Be Burnt



Ensures shares minted as fees represent
their designated fraction of total rewards, and
that fee shares are owned by the treasury,
preventing fee miscalculation or misdirection.


Ensures oracle reports can only be submitted
by authorized oracle, with valid timestamps
and validator counts, preventing
unauthorized or malformed reports.


Ensures shares transferred to Burner can only
be burned, never transferred to other
accounts (except excess recovery),
maintaining burn-only semantics.



<u>P-BU-02</u> Burner Integrity Ensures Burner operations do not affect
unrelated parties' shares and that burn
requests correctly move shares from sender
to Burner, preserving isolation.



<u>P-LI-01</u> Buffered ETH
Backed by
Balance



Ensures buffered ETH storage value is backed
by actual native ETH balance of Lido
contract, preventing accounting mismatches.



Verified


Verified


Verified


Verified


Verified


Verified


Verified


​ 30



<u>P-LI-02</u> Shares Transition Verifies relations between external shares,
internal shares, and total shares remain
consistent, ensuring proper share
accounting.



<u>P-LI-03</u> Staking Limits
Integrity



Ensures previous stake limit never exceeds
maximum, block numbers are monotonically
increasing, and staking limits remain


​ ​ ​ ​ ​ ​ ​


unchanged during staking operations.



<u>P-LI-04</u> Staking Limits
Enforcement


<u>P-LI-05</u> Deposited
Validators
Monotonicity


<u>P-LI-06</u> Share Conversion
Summaries


<u>P-LI-07</u> Staking Module
Specific
Operations


<u>P-LI-08</u> Shares and
Buffered ETH
Changes


<u>P-NO-01</u> Node Operator
Registry Integrity



Verifies staking rate limits are enforced for all
staking operations. Violated by
```
rebalanceExternalEtherToInternal()

```

Ensures deposited validator count is weakly
monotonically increasing, preventing validator
count manipulation.


Verifies summary implementations of

`getSharesByPooledEth` and

`getPooledEthBySharesRoundUp` match expected
behavior.


Ensures certain functions can only be called
by Accounting and that rebalancing correctly
adjusts internal/external ether accounting.


Shares transferred to the burner shall only be
burned and never be transferred to another
account.


Ensures the count of registered node
operators only increases monotonically,
preventing operator removal or registry
corruption.



Verified


Verified


Verified


Verified


Verified


Verified


Verified


Verified


​ 31



<u>P-VH-01</u> Vault Array is Set Ensures the `vaults` array in VaultHub contains
no duplicate vault addresses, maintaining
registry consistency.



<u>P-VH-02</u> Vault Connection
State Consistency



Verifies invariants relating vault connection
status to liability shares and locked values:
obligated vaults must be connected,
disconnected vaults have zero
liability/locked.


​ ​ ​ ​ ​ ​ ​



<u>P-VH-03</u> Reserve Ratio
Bounds


<u>P-VH-04</u> Liability
Accounting


<u>P-VH-05</u> Total Value and
Redemption
Monotonicity


<u>P-VH-06</u> Vault Health
Preservation


<u>P-LO-01</u> Sanity Check
Revert Conditions


<u>P-LO-02</u> Quarantine
Soundness


<u>P-PG-01</u> Validator Status
State Machine



Ensures tier and vault reserve ratios never
exceed 100% (≤ TOTAL_BASIS_POINTS) and
that reserve ratios are greater than or equal
to forced rebalance thresholds.


Verifies that max liability shares are always ≥
current liability shares, redemption shares ≤
liability shares, and pending vaults have zero
shares.


Ensures vault total value can only increase
through specific authorized functions, and
that redemptions can only increase via
setVaultRedemptions (catching Issue <u>[#1321).](https://github.com/lidofinance/core/issues/1321)</u>


Verifies that healthy vaults remain healthy
until oracle reports are applied, ensuring
health is preserved between reports under
normal operations.


Verifies revert conditions for

`_handleSanityChecks`, ensuring sanity of
incoming vault reports before updates are
applied.


Ensures quarantine state consistency: active
quarantines have non-zero timestamps and
pending values, quarantines cannot be
reused after expiry, and funds are only
released when quarantine ends.


Ensures validator precommitment status
follows valid state transitions (unknown →
precommitted → deposited → proven),
preventing reuse or invalid state changes.



Verified


Verified


Verified
after fix


Verified


Verified


Verified
after Fix


Verified



<u>P-OG-01</u> Immutable Ratio Verifies that when reserve ratios are Verified


​ 32


​ ​ ​ ​ ​ ​ ​


Health Invariant immutable (not modified), vault locked values
consistently cover liabilities and reserves,
demonstrating that ratio changes are the
cause of health violations.



Manually
audited
and tested


Manually
audited
and tested


Manually
audited
and tested


​ 33



Validates that vault locked values consistently
cover liabilities and reserves across all
state-changing operations including share
rate changes, tier updates, rebalancing, and
fee settlements, preventing
undercollateralization under realistic
conditions.


Ensures healthy vaults remain healthy through
arbitrary operation sequences until oracle
reports are applied (with explicit exception
for settleLidoFees), maintaining system
stability between oracle updates.


Verifies that rebalancing by

`healthShortfallShares()` amount is sufficient
to restore vault health across varying share
rates and funding scenarios, ensuring the
shortfall calculation is correct despite
[rounding (related to Issue #1305).](https://github.com/lidofinance/core/issues/1305)



<u>F-01</u>



Locked Value
Covers Liability
and Reserve



Healthy Vault
<u>F-02</u>
Preservation



<u>F-03</u>



Shortfall
Calculation
Sufficiency


​ ​ ​ ​ ​ ​ ​


**Detailed Properties**


**Accounting**


<u>Module General Assumptions</u>

●​ To ensure feasibility of formal verification, the following functions were summarized with
respective functionally equivalent versions, that allow for simpler reasoning and
additionally assume that neither arithmetic over- or underflows, nor divisions by zero
occur:

○​ Accounting._calculateTotalProtocolFeeShares

○​ PositiveTokenRebaseLimiter.getSharesToBurnLimit

●​ We assume that the _StakingRouter_ has at most two staking modules and the parameters
of these modules are constant.

●​ Calls to WithdrawalQueueBase.prefinalize are simplified with a summary that only

assumes that there is at least one share to burn per batch and that the maximal share
rate is not surpassed.

<u>Module Properties</u>


**P-AC-01.** **Accounting Fee Computation.**


Status: Verified Integrity rules of the Accounting contract.


Rule Name Status Description Link to rule report



**<mark>feesAreFraction</mark>** Verified The value of the shares minted as fees is roughly

their designated fraction

_(toMintAsFees * update.postInternalEther) /_

_postInternalShares)_


of the total rewards. In particular

1. _​_ fee shares are not worth more than the

designated fraction rounded down, and

2. _​_ fee shares value rounded up are not worth

less than half designated fraction.



<u>[Report](https://prover.certora.com/output/1000000000/53516c2058b043cf803789b6ce83412d/?anonymousKey=cf0f91e7db56eb265a6cbbfc33d17792ea906ab4)</u>



​ 34


​ ​ ​ ​ ​ ​ ​


[Note that it was acknowledged (#1457) that fee](https://github.com/lidofinance/core/issues/1457)

shares value rounded up is indeed allowed to be

worth less than designated fraction.


**<mark>feesMintShares</mark>** Verified When shares are minted as fees, then balance

increase does not exceed the rewards from the

oracle report and the recipient of the shares is the

treasury.


**P-AC-02.** **Oracle Report Handling Integrity.**


Integrity of handleOracleReport
Status: Verified



<u>[Report](https://prover.certora.com/output/1000000000/7e5af5cb0dc3403cb4e11e277e39996f/?anonymousKey=f0c4a52c18d65fe98fa5da7414ab890b9e74af1a)</u>



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/7e5af5cb0dc3403cb4e11e277e39996f/?anonymousKey=f0c4a52c18d65fe98fa5da7414ab890b9e74af1a)</u>



**<mark>handleOracleRe</mark>**
**<mark>portRevertCondi</mark>**
**<mark>tions</mark>**



Verified A call to _handleOracleReport_ reverts if either

_●​_ the sender is not the AccountingOracle

_●​_ the report timestamp larger than or equal

to the current block’s timestamp,

_●​_ the report’s number validators is less than

the current number of consensus layer

validators, or

_●​_ the report’s number of validators is larger

than then current number of deposited

validators.



​ 35


​ ​ ​ ​ ​ ​ ​


**Burner**


<u>Module General Assumptions</u>

●​ Share Rate ≥ 1: Assumes one share is worth at least one ETH to avoid known edge case
violations when share rate drops below 1 (Issues #1399 and #796).

●​ Summarized Share Conversions: Uses simplified CVL implementations of Lido's

share-to-ETH conversion functions (CVLgetPooledEthByShares,

CVLgetSharesByPooledEth) for tractable verification.

●​ Filtered Functions: Excludes recoverERC20() and recoverERC721() from verification as

they interact with external contracts via safeTransfer, which is outside the core Burner
security model.


<u>Module Properties</u>


**P-BU-01.** **Burner shares can only be burnt, never transferred.**



Status: Verified



Shares transferred to the burner shall only be burned and never be
transferred to another account.



Rule Name Status Description Link to rule report



**<mark>burnerDoesNotApprove</mark>** Verified The _Burner_ contract gives no allowance to any

address.


**<mark>burnerSharesOnlyBurnt</mark>** Verified If the number of shares owned by the _Burner_

contract decreases, then only because they were

burned. The only exception to this is recovering

excessive stETH by calling _recoverExcessStETH()._



<u>[Report](https://prover.certora.com/output/1000000000/a52d679431eb40edae7b849746d925e1/?anonymousKey=2c383b6e6f229fb341b09a70cb28338a4f214421)</u>


<u>[Report](https://prover.certora.com/output/1000000000/a52d679431eb40edae7b849746d925e1/?anonymousKey=2c383b6e6f229fb341b09a70cb28338a4f214421)</u>



​ 36


​ ​ ​ ​ ​ ​ ​


**P-BU-02.** **Burner Integrity.**



Status: Verified



Ensures Burner operations do not affect unrelated parties' shares and
that burn requests correctly move shares from sender to Burner,
preserving isolation.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/a52d679431eb40edae7b849746d925e1/?anonymousKey=2c383b6e6f229fb341b09a70cb28338a4f214421)</u>


<u>[Report](https://prover.certora.com/output/1000000000/a52d679431eb40edae7b849746d925e1/?anonymousKey=2c383b6e6f229fb341b09a70cb28338a4f214421)</u>


<u>[Report](https://prover.certora.com/output/1000000000/a52d679431eb40edae7b849746d925e1/?anonymousKey=2c383b6e6f229fb341b09a70cb28338a4f214421)</u>



**<mark>burnerDoesNotAffectTh</mark>**
**<mark>irdPartyShares</mark>**



Verified Burner does not affect unrelated parties’ shares. In

particular, if a function on the _Burner_ contract is


called, then only the shares of either the contract

itself or the share of the caller can change.


Note: We assume that one share is worth at least one

ETH. Otherwise the property does not hold due to an

acknowledged issue requiring catastrophic

[conditions (see #1399and #796) .](https://github.com/lidofinance/core/issues/1399)



**<mark>burnRequestsIntegrity</mark>** Verified Calling either of the five burn functions increases

the _Burner_ shares, decreases the caller’s shares, and


leaves the shares of any other address untouched.

This assumes that the _Burner_ contract does not


invoke the burn functions itself.


**<mark>commitBurnIntergrity</mark>** Verified Ensures commitSharesToBurn() burns precisely the

requested share amount from total supply and

exclusively from the Burner's own balance,

preventing burns from affecting other accounts.



​ 37


​ ​ ​ ​ ​ ​ ​


**Lido Core**


<u>Module General Assumptions</u>


●​ Share-to-ETH Conversion Summaries: The functions getSharesByPooledEth() and

getPooledEthBySharesRoundUp() are replaced with CVL summary implementations

(lines 128-172) that simplify multiplication/division operations while assuming: (1)
numerator/denominator are non-zero to avoid division by zero, (2) values fit within uint128
bounds to prevent overflows, and (3) no overflow in intermediate calculations.

●​ External Contract Summaries: StakingRouter, WithdrawalQueue, Burner, Accounting,

and VaultHub operations are summarized as NONDET or DISPATCHER(true). This

includes deposit(), reportRewardsMinted(), finalize(), and burn operations,

which are not fully modeled but assumed to behave correctly.

●​ Reasonable Value Bounds: Rules assume _maxReasonableValue() = 2^100_ for shares, buffered
ETH, and ETH transfer values to prevent arithmetic overflows during verification while
maintaining realistic bounds.


<u>Module Properties</u>


**P-LI-01.** **Buffered ETH Backed by Balance.**



Status: Verified



Ensures buffered ETH storage value is backed by actual native ETH
balance of Lido contract, preventing accounting mismatches.



Rule Name Status Description Link to rule report



_Ensures_ _`bufferedEther`_ _storage value ≤ native_


_ETH balance of Lido contract_



**<mark>bufferedEthBackedByBal</mark>**
**<mark>ance</mark>**



Verified



<u>[Report](https://prover.certora.com/output/1000000000/ce5565cc0a414842a192d98959faf266/?anonymousKey=ff6e948774b9440c0195241678fc3d4b6e78fe8b)</u>



​ 38


​ ​ ​ ​ ​ ​ ​


**P-LI-02.** **Shares Transition.**



Status: Verified



Verifies relations between external shares, internal shares, and total
shares remain consistent, ensuring proper share accounting.



Rule Name Status Description Link to rule report



**<mark>sharesTransition</mark>** Verified Ensures consistent share accounting by
verifying the relationship between external,
internal, and total shares.


**P-LI-03.** **Staking Limits Integrity.**



<u>[Report](https://prover.certora.com/output/1000000000/02a44960b5b54cef80762c26afd77bb2/?anonymousKey=d255ff6c205dc3641ecae78632691acb3b2c973b)</u>



Status: Verified



Ensures previous stake limit never exceeds maximum, block numbers
are monotonically increasing, and staking limits remain unchanged
during staking operations.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/033f632b81d9439a98b7cab0f5b4b783/?anonymousKey=24861ea8199149b79c651227d72c2635230f8653)</u>


<u>[Report](https://prover.certora.com/output/1000000000/033f632b81d9439a98b7cab0f5b4b783/?anonymousKey=24861ea8199149b79c651227d72c2635230f8653)</u>



**<mark>prevStakingBlockNumb</mark>**
**<mark>erIncreasing</mark>**


**<mark>stakingLimitsUnchange</mark>**
**<mark>dIfStaking</mark>**



Verified _Ensures previous staking block number is_


_weakly monotonically increasing_


Verified _Ensures max stake limit and growth blocks_


_remain unchanged during staking operations_



​ 39


​ ​ ​ ​ ​ ​ ​


**P-LI-04.** **Staking Limits Enforcement.**


Verifies staking rate limits are enforced for all staking operations.
Status: Verified


Rule Name Status Description Link to rule report



**<mark>StakingLimitsAreKept</mark>** Verified Verifies staking rate limits are enforced, specific

scenario for rebalancing external shares

acknowledged by Lido’s team that won’t be fixed

violated the issue.


**P-LI-05.** **Deposited Validators Monotonicity.**



<u>[Report](https://prover.certora.com/output/1000000000/033f632b81d9439a98b7cab0f5b4b783/?anonymousKey=24861ea8199149b79c651227d72c2635230f8653)</u>



Status: Verified



Ensures deposited validator count is weakly monotonically increasing,
preventing validator count manipulation.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/ce5565cc0a414842a192d98959faf266/?anonymousKey=ff6e948774b9440c0195241678fc3d4b6e78fe8b)</u>



**<mark>depositedValidatorsOnl</mark>**
**<mark>yIncreasing</mark>**



Verified Ensures deposited validator count is weakly

monotonically increasing



​ 40


​ ​ ​ ​ ​ ​ ​


**P-LI-06.** **Shares Conversion Summaries**


Ensures summary of CVL function matches expected behavior.
Status: Verified


Rule Name Status Description Link to rule report



**<mark>verifygetSharesByPool</mark>**
**<mark>edEthSummary</mark>**


**<mark>verifygetPooledEthByS</mark>**
**<mark>haresRoundUp</mark>**



Verified Verifies CVL summary of getSharesByPooledEth <u>[Report](https://prover.certora.com/output/1000000000/ba66f0647b1449b88d0a89272b06e0c1/?anonymousKey=4714ac26afdf2a094ec9faf9c534c46dd1b0571a)</u>



Verified Verifies CVL summary of

getPooledEthBySharesRoundUp matches

implementation



<u>[Report](https://prover.certora.com/output/1000000000/ba66f0647b1449b88d0a89272b06e0c1/?anonymousKey=4714ac26afdf2a094ec9faf9c534c46dd1b0571a)</u>



**P-LI-07.** **Accounting access control**



Status: Verified



Ensures certain functions can only be called by Accounting and that
rebalancing correctly adjusts internal/external ether accounting.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/faa03bd30ac04d8ab64907d90d6c6595/?anonymousKey=7065608e3e4ba9f3886d1c32dbd267c4b74104f2)</u>



**<mark>canOnlyBeCalledByAcc</mark>**
**<mark>ounting</mark>**



Verified Ensures collectRewardsAndProcessWithdrawals()

can only be called by the Accounting contract



​ 41


​ ​ ​ ​ ​ ​ ​


**P-LI-08.** **Shares and Buffered ETH Changes.**



Status: Verified



Ensure shares and buffered ETH can only be changed by known
functions.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/02a44960b5b54cef80762c26afd77bb2/?anonymousKey=d255ff6c205dc3641ecae78632691acb3b2c973b)</u>


<u>[Report](https://prover.certora.com/output/1000000000/ce5565cc0a414842a192d98959faf266/?anonymousKey=ff6e948774b9440c0195241678fc3d4b6e78fe8b)</u>



**<mark>totalSharesCanOnlyBe</mark>**
**<mark>ChangedBy</mark>**


**<mark>bufferedEthCanOnlyBe</mark>**
**<mark>ChangedBy</mark>**



Verified When total shares increase, must be via: submit(),

mintShares(),mintExternalShares(),fallback,initialize(

),or Accounting contractWhen total shares

decrease, must be via: burnShares(),

burnExternalShares(), or Accounting contractFilters

out: deprecated functions, view functions, upgrade

functions


Verified When buffered ETH changes, must be via : deposit(),

submit(),mintShares(),rebalanceExternalEtherToInte

rnal(),collectRewardsAndProcessWithdrawals(),

initialize(), fallback, or Accounting contractFilters

out: deprecated functions, view functions, upgrade

functions



​ 42


​ ​ ​ ​ ​ ​ ​


**Node Operator**


<u>Module General Assumptions</u>


●​ SigningKeys Library Summarization: The SigningKeys library functions

( initKeysSigsBuf() and loadKeysSigs() ) are summarized as NONDET or simplified
implementations to avoid pointer analysis failures and complex memory operations, while
maintaining correct buffer length constraints (PUBKEY_LENGTH = 48 bytes).

●​ AragonOS Access Control: IKernel.hasPermission() and

ConversionHelpers.dangerouslyCastUintArrayToBytes() from AragonOS are

summarized as NONDET, as access control configuration is post-deployment and the
conversion helper only feeds into the non-deterministic permission check.

●​ Code Modification Required: Verification requires the munge-strategy-lib.patch to

change MinFirstAllocationStrategy.allocate() visibility from public to

internal, preventing the function from havocing the main contract state during symbolic
execution.


<u>Module Properties</u>


**P-NO-01.** **Node Operator Monotonicity**



Status: Verified



Ensures the count of registered node operators only increases
monotonically, preventing operator removal or registry corruption.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/03a1f67c11df42cb9c4643e12c7c0276/?anonymousKey=7ddb912f197026e14f5e56fa2d25456ff4e95af3)</u>



**<mark>OperatorsCountIsIncrea</mark>**
**<mark>sing</mark>**



Verified Ensures node operator count is weakly

monotonically increasing and increases by at most 1

per transaction, preventing bulk operator removal or

registry corruption.



​ 43


​ ​ ​ ​ ​ ​ ​


**VaultHub**


<u>Module General Assumptions</u>


●​ **Share-to-ETH Conversion Summaries** : Uses CVL implementations of

getPooledEthBySharesRoundUp() and getSharesByPooledEth() that assume

non-zero denominators, values within uint128 bounds, and no intermediate overflows,
matching the Lido base assumptions.

●​ **External Contract Interactions** : BLS cryptography (verifyDepositMessage, pubkeyRoot),
SSZ proofs (hashTreeRoot, verifyProof), and beacon chain proof verification
(_validatePubKeyWCProof) are all summarized as NONDET, as cryptographic verification
exceeds SMT solver capabilities.

●​ **Reasonable Value Bounds** : Assumes maxReasonableValue() = 2^100 for vault total

values, deltas, and share amounts to prevent arithmetic overflows while maintaining
realistic bounds for verification tractability.

●​ **Initialization Assumption** : All invariants assume VaultHub.initialize() is called

immediately after the constructor, ensuring the vaults array is properly initialized with
address(0) at index 0.


<u>Module Properties</u>


**P-VH-01.** **Vault Array is Set**



Status: Verified



Ensures the `vaults` array in VaultHub contains no duplicate vault
addresses, maintaining registry consistency.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/7508195/48623ddfb8af4e6481887510bb926b9d/?anonymousKey=7ffb3d26a6c1e553d554297d741964891d4e8959)</u>



**<mark>disconnectedVaultIsNot</mark>**
**<mark>Pending</mark>**



Verified Ensures a vault pending disconnect still has

non-zero index (remains connected), preventing

premature state corruption.



​ 44


​ ​ ​ ​ ​ ​ ​


**<mark>indexToVaultIsCorrect</mark>** Verified Verifies _connections[vaults[i]].vaultIndex == i_

for all valid indices, ensuring forward mapping

correctness.


**<mark>vaultToIndexIsCorrect</mark>** Verified Verifies vaults[connections[v].vaultIndex] == v for all

vaults, ensuring reverse mapping correctness and

that vaults array forms a proper set.


**P-VH-02.** **Vault Connection State Consistency**



<u>[Report](https://prover.certora.com/output/7508195/96b9d59d2c1048b69222d2f9a258df1c/?anonymousKey=de8e1a6b5dbffe92b10111d9b955f99c62d8959c)</u>


<u>[Report](https://prover.certora.com/output/7508195/cccee82bb812412ca68e7a769d96c96c/?anonymousKey=c8dfa9455fca3266e5725e9fcee26adbc493b901)</u>



Status: Verified



Verifies invariants relating vault connection status to liability shares
and locked values: obligated vaults must be connected, disconnected
vaults have zero liability/locked.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/eea67c7190044383a52aae59a13e5c28/?anonymousKey=925e3a46649124d73a86373ba99f9aa0ee877eaa)</u>


<u>[Report](https://prover.certora.com/output/1000000000/02ca8b276ae54c79a6ab67a261bc719c/?anonymousKey=ba7822a5a78c8fb00e216111feb91a590e450e6e)</u>


<u>[Report](https://prover.certora.com/output/1000000000/d91fc995ea0f40cfa719673eb73a1751/?anonymousKey=dbd8434009c474f279070c6484af544254432516)</u>



**<mark>obligatedVaultIsConnec</mark>**
**<mark>ted</mark>**


**<mark>disconnectedVaultHasN</mark>**
**<mark>oLiability</mark>**


**<mark>disconnectedVaultHasN</mark>**
**<mark>oLocked</mark>**



Verified Ensures vaults with obligation shares or unsettled

Lido fees must be connected, preventing orphaned

obligations.


Verified Ensures disconnected vaults have zero liability

shares, maintaining clean state separation.


Verified Ensures disconnected vaults have zero locked value,

preventing locked funds in disconnected vaults.



​ 45


​ ​ ​ ​ ​ ​ ​


**P-VH-03.** **Reserve Ratio Bounds**



Status: Verified



Ensures tier and vault reserve ratios never exceed 100% (≤
TOTAL_BASIS_POINTS) and that reserve ratios are greater than or
equal to forced rebalance thresholds.



Rule Name Status Description Link to rule report



**<mark>tierReserveRatioLeqOn</mark>**
**<mark>e</mark>**



Verified Ensures each tier's reserve ratio ≤

MAX_RESERVE_RATIO_BP (9999), preventing invalid

tier configurations.



**<mark>reserveRatioNotBig</mark>** Verified Ensures vault reserve ratios ≤ TOTAL_BASIS_POINTS

(10000), preventing ratios exceeding 100%.



<u>[Report](https://prover.certora.com/output/1000000000/c09cdc0a41584edaa1cbc70b07b94a62/?anonymousKey=65954796abaece74c34bd2d6bd37c62a46fb73fb)</u>


<u>[Report](https://prover.certora.com/output/1000000000/8e0193a8b4a343f49bbdcc1bfe007416/?anonymousKey=c4d968e875b75c987cfb44cdad4cfff13b903956)</u>


<u>[Report](https://prover.certora.com/output/1000000000/d297f151b4d246bf9d1cf18637d5941a/?anonymousKey=a7c9cd7887abda100a94cccce190d3db3774defc)</u>


<u>[Report](https://prover.certora.com/output/1000000000/da6b0e0901334968afc6400968c39f9c/?anonymousKey=452468dd1db3ec7824249c86d8833139e8e93cce)</u>



**<mark>tierReserveRatioGeThre</mark>**
**<mark>shold</mark>**


**<mark>vaultReserveRatioGeTh</mark>**
**<mark>reshold</mark>**



Verified Ensures tier reserve ratio > forced rebalance

[threshold, catching Issue #1291.](https://github.com/lidofinance/core/issues/1291)


Verified Ensures vault reserve ratio > forced rebalance

threshold for all connected vaults, preventing invalid

health calculations.



**P-VH-04.** **Liability Accounting**


Status: Verified



Verifies that max liability shares are always ≥ current liability shares,
redemption shares ≤ liability shares, and pending vaults have zero
shares.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/48704cb9f1314adc9236584b95d0b8d3/?anonymousKey=185bfb97858117f30ed2fb589ad175c5e0c648d5)</u>



**<mark>maxLiabilitySharesGeq</mark>**
**<mark>LiabilityShares</mark>**



Verified Ensures max liability shares ≥ current liability shares

for all vaults, preventing accounting inconsistencies.



​ 46


<u>[Report](https://prover.certora.com/output/1000000000/c8faad164698438396e4dc14846ba87a/?anonymousKey=c0cbfb57f603c1226233932a80e5bbc956910fe9)</u>


<u>[Report](https://prover.certora.com/output/1000000000/5a83d6d504474bb082c97e29cade9d49/?anonymousKey=c1a9b0552a184d1d475bd3bb9674f46fc8996c71)</u>



**<mark>redemptionSharesLeqLi</mark>**
**<mark>abilityShares</mark>**



​ ​ ​ ​ ​ ​ ​


Verified Ensures redemption shares ≤ liability shares,

preventing over-redemption.



**<mark>pendingHasNoShares</mark>** Verified Ensures vaults pending disconnect have zero liability

and obligation shares, maintaining clean disconnect

state.


**P-VH-05.** **Total Value And Redemption Monotonicity**



Status: Verified After Fix



Ensures vault total value can only increase through specific authorized
functions, and that redemptions can only increase via
`setLiabilitySharesTarget` .



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/e54017c04f324c49929cc5fafd24deb7/?anonymousKey=690aee6d3827b18efed23a5b06740e3370c61dac)</u>


<u>[Report](https://prover.certora.com/output/1000000000/cf1917c5bf73487ebbfbb37825a927b7/?anonymousKey=6eacf77e0532fd2d540596502f9110ddf76e8c00)</u>



**<mark>canIncreaseTotalValue</mark>** Verified
after fix


**<mark>redemptionsIncrease</mark>** Verified
after fix



Ensures vault total value only increases via fund(),

applyVaultReport(), or connectVault()


Ensures unsettled Lido redemptions only increase

via applyVaultReport()



**P-VH-06.** **Vault Health Preservation**



Status: Verified



Verifies that healthy vaults remain healthy until oracle reports are
applied, ensuring health is preserved between reports under normal
operations.



Rule Name Status Description Link to rule report


​ 47


<u>[Report](https://prover.certora.com/output/1000000000/389bd76e5ed749b48e6993eabe360ff4/?anonymousKey=b57bb5867abf461ddb1207a69412d8b52ca73644)</u>


<u>[Report](https://prover.certora.com/output/1000000000/389bd76e5ed749b48e6993eabe360ff4/?anonymousKey=b57bb5867abf461ddb1207a69412d8b52ca73644)</u>



**<mark>vaultIsHealthyUntilRep</mark>**
**<mark>ort</mark>**



​ ​ ​ ​ ​ ​ ​


Verified Ensures healthy vaults remain healthy until

applyVaultReport() is called (excluding settle fees),

assuming share rate ≥ 1, previously violated by

rounding in rebalance functions.



**<mark>summaryCorrect</mark>** Verified Verifies CVL summary implementation of

_withdrawableValueFeesIncluded matches expected

behavior.



​ 48


​ ​ ​ ​ ​ ​ ​


**Lazy Oracle**


<u>Module General Assumptions</u>


●​ **MerkleProof Always Valid** : MerkleProof.verify() is summarized to always return

true, assuming Merkle proofs for vault data are correctly constructed when submitted.

●​ **Reasonable Value Bounds** : Uses maxReasonableValue() = 2^100 for quarantine

pending values and vault deltas to prevent arithmetic overflows while maintaining
realistic bounds.

●​ **No Operations at Timestamp Zero** : All quarantine-related properties assume no
operations occur at block timestamp 0, which is a reasonable assumption for mainnet.


<u>Module Properties</u>


**P–LO-01.** **Sanity Check Revert Conditions**



Status: Verified



Verifies the revert conditions for _handleSanityChecks, which
ensure the sanity of incoming reports before a vault is updated.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/8905107645ef47a3aba91356cf7278e9/?anonymousKey=667b106430c6d0366d46133db2c1d212e0a64e50)</u>



**<mark>handleSanityCheck</mark>**
**<mark>sRevertConditions</mark>**



Verified Verifies all revert conditions for

_handleSanityChecks including: underflow checks

when deltas are applied, total value exceeding

uint96, onchain value calculation overflows,

cumulative Lido fees validation (must not decrease

and rate must not exceed max), and max liability

shares validation (must be ≥ liability shares and not

exceed previous max).



​ 49


​ ​ ​ ​ ​ ​ ​


**P-LO-02.** **Quarantine Soundness**



Status: Verified



Ensures quarantine state consistency: active quarantines have
non-zero timestamps and pending values, quarantines cannot be
reused after expiry, and funds are only released when quarantine ends.



Rule Name Status Description Link to rule report



**<mark>quarantineIntegrity</mark>** Verified Ensures quarantine remains active until end time,

funds are not released while quarantine is active,

funds are released after quarantine ends, and total

value never exceeds reported value.



**<mark>quarantineStateCon</mark>**
**<mark>sistency</mark>**



Verified Ensures active quarantines have non-zero start

timestamp and pending value increase (with valid

end time > start time if period is non-zero), and

inactive quarantines have all fields zeroed.



<u>[Report](https://prover.certora.com/output/1000000000/8905107645ef47a3aba91356cf7278e9/?anonymousKey=667b106430c6d0366d46133db2c1d212e0a64e50)</u>


<u>[Report](https://prover.certora.com/output/1000000000/8905107645ef47a3aba91356cf7278e9/?anonymousKey=667b106430c6d0366d46133db2c1d212e0a64e50)</u>


<u>[Report](https://prover.certora.com/output/1000000000/8905107645ef47a3aba91356cf7278e9/?anonymousKey=667b106430c6d0366d46133db2c1d212e0a64e50)</u>



**<mark>quarantineExpiry</mark>** Verified after
Fix



Ensures expired quarantines cannot be reused

(current quarantine must expire or a new one with

current timestamp must be created), previously

[violated - Issue #1304.](https://github.com/lidofinance/core/issues/1304)



​ 50


​ ​ ​ ​ ​ ​ ​


**Predeposit Guarantee**

<u>Module General Assumptions</u>


●​ **BLS and Cryptographic Summaries** : BLS12-381 operations (verifyDepositMessage,

sha256Pair, pubkeyRoot) and SSZ operations (hashTreeRoot, verifyProof) are

summarized as NONDET, as EIP-2537 BLS precompile verification and Merkle proof
verification exceed SMT solver capabilities.

●​ **Beacon Chain Proof Verification** : CLProofVerifier._validatePubKeyWCProof()

summarized as NONDET, assuming EIP-4788 beacon root proofs for validator withdrawal
credentials are correctly validated when provided.

●​ **Deposit Root Calculation** : _depositDataRootWithZeroSig() summarized as NONDET

to avoid sanity problems, assuming deposit data root computation is correct.

●​ **Beacon Chain Deposit** : depositToBeaconChain() summarized as NONDET (not fully

sound), as interaction with the actual beacon chain deposit contract is external to the
protocol logic being verified.


<u>Module Properties</u>


**P-PG-01.** **Validator Status State Machine**



Status: Verified



Ensures validator precommitment status follows valid state transitions
(none → predeposited → proven → activated), preventing reuse or
invalid state changes.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/9fa1a01ae12641c9a5db6cd005b8e242/?anonymousKey=c3e0e3cb8658d37a293e606aa0b3a4e08f2ae6b6)</u>



**<mark>validatorStatusT</mark>**
**<mark>ransitions</mark>**



Verified Ensures validator status follows valid state machine

transitions



​ 51


​ ​ ​ ​ ​ ​ ​


**Operator Grid**

<u>Module General Assumptions</u>


●​ **Reserve Ratios Remain Constant:** The

vaultLockedCoversLiabilityAndReserveImmutableRatio invariant filters to only

rebalance(), forceRebalance(), and resumeBeaconChainDeposits(). It

excludes OperatorGrid functions that modify reserve ratios (changeTier(),

syncTier(), updateConnection()), assuming ratios do not change during verification.

●​ **Pre-existing Ratio Validity:** The invariant's preserved block requires
vaultReserveRatioNotGreaterThanThreshold(vault), assuming the vault's reserve ratio ≥
forced rebalance threshold before the rebalancing operations. This assumes OperatorGrid
has already configured valid ratios.
●​ **Tier Configuration Stability:** The spec uses numTiers() and tier(tierId) from OperatorGrid
as envfree (read-only), assuming tier configurations are stable and not modified during
the verification of rebalancing operations.


<u>Module Properties</u>


**P-OG-01.** **Immutable Ratio Health Invariant**



Status: Verified



Verifies that when reserve ratios are immutable (not modified), vault
locked values consistently cover liabilities and reserves,
demonstrating that ratio changes are the cause of health violations.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/1000000000/b4cfd3a79b5449c2a923ae75b78470dc/?anonymousKey=568d1bd9a08a581f5f7a6f844aab7c4efc07316a)</u>



**<mark>vaultLockedCov</mark>**
**<mark>ersLiabilityAndR</mark>**
**<mark>eserveImmutabl</mark>**
**<mark>eRatio</mark>**



Verified Proves that when share-to-ETH conversion rate is

immutable (constant), locked value consistently

covers liability + reserve, demonstrating that

violations of the standard health invariant are

caused by conversion rate changes rather than

rebalancing logic.



​ 52


​ ​ ​ ​ ​ ​ ​


**Testing and Fuzzing**


<u>Module General Assumptions</u>


●​ **Mock StETH Share Rate Control** : Uses MockStETH.setShareRateBP() and

simulateRebalanceRateIncrease() to simulate share rate changes, assuming the

mock accurately reflects Lido's share-to-ETH conversion behavior including rounding

(round-up for getPooledEthBySharesRoundUp).

●​ **Oracle Report Simulation** : Assumes _applyReport() and _applyReportForVault()

correctly simulate LazyOracle's applyVaultReport() behavior, including timestamp

progression, vault record synchronization, and inOutDelta tracking, without requiring actual
oracle consensus or Merkle proofs.

●​ **Health-Preserving Tier Changes** : Tests for changeTier() and updateConnection()

only proceed when the vault would remain healthy with new parameters (via

_isThresholdBreached() check), assuming operators won't intentionally break health,

focusing verification on parameter changes that preserve health.
●​ **Handler-Based Invariant Testing:** Uses HealthHandler contract as the target for
Foundry's invariant testing framework, assuming the handler's operations (fund,
mintShares, rebalance, etc.) accurately represent all possible state transitions that should
preserve vault health

●​ **Unhealthy Initial State:** Tests assume the vault starts unhealthy (created in setUp() by

minting shares and increasing share rate to 1.15x), allowing verification of shortfall
calculation and recovery mechanisms.

●​ **Oracle Report Application:** Assumes _applyReport() correctly simulates LazyOracle's

applyVaultReport() behavior, including timestamp updates and vault record

synchronization, without requiring actual oracle consensus.


​ 53


​ ​ ​ ​ ​ ​ ​


**F-01. Locked Value Covers Liability and Reserve**



Status: Manually audited and tested



Validates that vault locked values consistently cover liabilities and
reserves across all state-changing operations including share rate
changes, tier updates, rebalancing, and fee settlements, preventing
undercollateralization under realistic conditions.



Rule Name Status Description



Verifies the invariant locked (TOTAL_BASIS_POINTS - reserveRatioBP) >=

liabilityEth - TOTAL_BASIS_POINTS holds after

fund(),mintshares(),withdraw(),rebalance(),burnShares(),shareIncrease(),update

Connection(),new liability target, settleFees()


​ 54



**<mark>invariant_lockedCovers</mark>**
**<mark>LiabilityAndReserve</mark>**



Manually
audited
and
tested


​ ​ ​ ​ ​ ​ ​


**F-02. Healthy Vault Preservation**



Status: Manually audited and tested



Ensures healthy vaults remain healthy through arbitrary operation
sequences until oracle reports are applied (with explicit exception for
settleLidoFees), maintaining system stability between oracle updates.



Rule Name Status Description



A healthy vault remains healthy after any operation, verifying health preservation

across all state transitions.


Fuzz test verifying the invariant through randomized operations (fund, mint,

withdraw, rebalance, forceRebalance, burn, pause/resume, updateConnection,

setLiabilityTarget), ensuring health preservation across operation sequences.


​ 55



**<mark>invariant_healthyVaultR</mark>**
**<mark>emainsHealthy</mark>**


**<mark>testFuzz_healthyVaultR</mark>**
**<mark>emainsHealthy</mark>**



Manually
audited
and
tested


Manually
audited
and
tested


​ ​ ​ ​ ​ ​ ​


**F-03. Shortfall Calculation Sufficiency**



Status: Manually audited and tested



Verifies that rebalancing by `healthShortfallShares()` amount is
sufficient to restore vault health across varying share rates and
funding scenarios, ensuring the shortfall calculation is correct despite
rounding.



Rule Name Status Description Link to rule report



N/A


N/A



Verifies that rebalancing by healthShortfallShares()

restores vault health when starting from an

unhealthy state, across varying extra funding

amounts.


Verifies that shortfall calculation and rebalancing

restore vault health across share rate variations (1.1x

to 1.3x) and additional funding scenarios.



**<mark>testFuzz_shortfallOnInit</mark>**
**<mark>ialUnhealthyState</mark>**


**<mark>testFuzz_shortfallWithS</mark>**
**<mark>hareRateVariation</mark>**



Manually
audited
and
tested


Manually
audited
and
tested



​ 56


​ ​ ​ ​ ​ ​ ​


**Disclaimer**


Even though we hope this information is helpful, we provide no warranty of any kind, explicit or
implied. The contents of this report should not be construed as a complete guarantee that the
contract is secure in all dimensions. In no event shall Certora or any of its employees be liable for
any claim, damages, or other liability, whether in an action of contract, tort, or otherwise, arising
from, out of, or in connection with the results reported here.

**About Certora**


Certora is a Web3 security company that provides industry-leading formal verification tools and
smart contract audits. Certora’s flagship security product, Certora Prover, is a unique SaaS
product that automatically locates even the most rare & hard-to-find bugs on your smart
contracts or mathematically proves their absence. The Certora Prover plugs into your standard
deployment pipeline. It is helpful for smart contract developers and security researchers during
auditing and bug bounties.

Certora also provides services such as auditing, formal verification projects, and incident
response.


​ 57


