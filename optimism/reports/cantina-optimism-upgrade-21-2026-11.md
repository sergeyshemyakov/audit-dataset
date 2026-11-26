# Security Review

## Cantina Managed OPTIMISM: UPGRADE 21

#### Cantina Managed review by: R0bert, Lead Security Researcher Sujith S, Lead Security Researcher

### November 16, 2026


#### **Contents**

**1** **Introduction** **2**
1.1 About Cantina . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
1.2 Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
1.3 Risk assessment . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
1.3.1 Severity Classification . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2


**2** **Security Review Summary** **3**
2.1 Scope . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3


**3** **Findings** **4**
3.1 Low Risk . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4
3.1.1 A post-migration upgrade() can register an output-root game type on the shared


DisputeGameFactory . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4
3.1.2 StandardValidator does not detect a pause recorded against the retired portal
identifier . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4
3.1.3 Deployed L2 messengers retains the old relay budget and can no longer guarantee
an L1 relay . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
3.1.4 Withdrawals can commit gas limits exceeding L1 finalization capacity . . . . . . . . 5
3.1.5 Migration shortens legacy safety delays . . . . . . . . . . . . . . . . . . . . . . . . . . 6
3.1.6 OPCM patch releases cannot upgrade chains . . . . . . . . . . . . . . . . . . . . . . . . 7
3.1.7 Stale portal authorization exposes pooled ETH . . . . . . . . . . . . . . . . . . . . . . 7
3.1.8 Zero proposer makes permissioned games unusable . . . . . . . . . . . . . . . . . . . 8
3.1.9 Standard upgrades shorten withdrawal reviews . . . . . . . . . . . . . . . . . . . . . . 9
3.1.10 State gas reserve lowers withdrawal ceiling . . . . . . . . . . . . . . . . . . . . . . . . . 9
3.1.11 Migration strands equal version replacements . . . . . . . . . . . . . . . . . . . . . . . 10
3.1.12 Legacy lockbox batches exceed the gas cap . . . . . . . . . . . . . . . . . . . . . . . 11
3.1.13 Migration accepts incompatible finality delays . . . . . . . . . . . . . . . . . . . . . . 11
3.1.14 L2 precompile calls can strand relayed ETH . . . . . . . . . . . . . . . . . . . . . . . . . 12
3.1.15 Shared games inherit a shorter bond delay . . . . . . . . . . . . . . . . . . . . . . . . . 13
3.1.16 L2 proxy haircut defeats baseGas guarantee . . . . . . . . . . . . . . . . . . . . . . . 13
3.1.17 Validators miss an unregistered respected type . . . . . . . . . . . . . . . . . . . . . . 14
3.1.18 Migration validator does not bind chain IDs . . . . . . . . . . . . . . . . . . . . . . . . . 15
3.1.19 Migration accepts placeholder or future anchors . . . . . . . . . . . . . . . . . . . . . 16
3.2 Informational . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17
3.2.1 deleteProvenWithdrawal leaves proofSubmitters stale . . . . . . . . . . . . . . . 17
3.2.2 MigrationValidator balance assertions can be failed by anyone . . . . . . . . . . . . 17
3.2.3 clearedGameTypes omits several registrable game types . . . . . . . . . . . . . . . 18
3.2.4 Stale documentation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18
3.2.5 Migration validator omits legacy checks . . . . . . . . . . . . . . . . . . . . . . . . . . . 19
3.2.6 Retired game types fail late in migration . . . . . . . . . . . . . . . . . . . . . . . . . . . 19
3.2.7 Portal patch version masks bytecode changes . . . . . . . . . . . . . . . . . . . . . . 20
3.2.8 SafeCall invariant silently discards failures . . . . . . . . . . . . . . . . . . . . . . . 20
3.2.9 Large sets cannot complete migration . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20
3.2.10 A manually admitted interop member can reuse an existing L2 chain ID and doublefinalize a withdrawal . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21
3.2.11 A far-future permissioned super-root game can become a permanent anchor that
blacklisting cannot undo . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22
3.2.12 A full-width batcher hash blocks OPCM upgrades . . . . . . . . . . . . . . . . . . . . . 22
3.2.13 Renouncing SystemConfig ownership blocks OPCM upgrades . . . . . . . . . . . . 23
3.2.14 StandardValidator does not report an active lockbox-scoped pause . . . . . . . . . 23
3.2.15 The legacy validator overload cannot pass on any standard U21 chain . . . . . . . . 24


Cantina Managed 1 November 16, 2026


#### **1 Introduction**

**1.1** **About Cantina**


Cantina is a security platform that pairs a world-class network of security researchers with agentic AI
to help teams building onchain find and fix real risk. Through managed reviews, competitions, and
bounties, Cantina secures protocols before vulnerabilities can be exploited.
[Learn more at cantina.security](https://cantina.security)


**1.2** **Disclaimer**


Cantina Managed provides a detailed evaluation of the security posture of the code at a particular
moment based on the information available at the time of the review. While Cantina Managed endeavors
to identify and disclose all potential security issues, it cannot guarantee that every vulnerability will
be detected or that the code will be entirely secure against all possible attacks. The assessment
is conducted based on the specific commit and version of the code provided. Any subsequent
modifications to the code may introduce new vulnerabilities that were absent during the initial review.
Therefore, any changes made to the code require a new security review to ensure that the code
remains secure. Please be advised that the Cantina Managed security review is not a replacement for
continuous security measures such as penetration testing, vulnerability scanning, and regular code
reviews.


**1.3** **Risk assessment**


**<u>Severity level</u>** **<u>Impact:</u>** **<u>High</u>** **<u>Impact:</u>** **<u>Medium</u>** **<u>Impact:</u>** **<u>Low</u>**

**<u>Likelihood:</u>** **<u>high</u>** <u>Critical</u> <u>High</u> <u>Medium</u>

**<u>Likelihood:</u>** **<u>medium</u>** <u>High</u> <u>Medium</u> <u>Low</u>

**<u>Likelihood:</u>** **<u>low</u>** <u>Medium</u> <u>Low</u> <u>Low</u>


**1.3.1** **Severity Classification**


The severity of security issues found during the security review is categorized based on the above
table. Critical findings have a high likelihood of being exploited and must be addressed immediately.
High findings are almost certain to occur, easy to perform, or not easy but highly incentivized thus
must be fixed as soon as possible.


Medium findings are conditionally possible or incentivized but are still relatively likely to occur and
should be addressed. Low findings are a rare combination of circumstances to exploit, or offer little to
no incentive to exploit but are recommended to be addressed.


Lastly, some findings might represent objective improvements that should be addressed but do not
impact the project’s overall security (Gas and Informational findings).


Cantina Managed 2 November 16, 2026


#### **2 Security Review Summary**

Optimism is a fast, stable, and scalable L2 blockchain built by Ethereum developers, for Ethereum
developers. Built as a minimal extension to existing Ethereum software, Optimism's EVM-equivalent
architecture scales your Ethereum apps without surprises. If it works on Ethereum, it works on Optimism
at a fraction of the cost.


[From Oct 14th to Oct 27th the Cantina team conducted a review of optimism-private on commit hash](https://github.com/ethereum-optimism/optimism-private)
[8fdb2775. The team identified a total of](https://github.com/ethereum-optimism/optimism-private/tree/8fdb2775612f23a7d51bde6c1f4961faf7e0dd7b/) **34** issues:


**Issues Found**


**<u>Severity</u>** **<u>Count</u>** **<u>Fixed</u>** **<u>Acknowledged</u>**

<u>Critical Risk</u> <u>0</u> <u>0</u> <u>0</u>

<u>High Risk</u> <u>0</u> <u>0</u> <u>0</u>

<u>Medium Risk</u> <u>0</u> <u>0</u> <u>0</u>

<u>Low Risk</u> <u>19</u> <u>0</u> <u>19</u>

<u>Gas Optimizations</u> <u>0</u> <u>0</u> <u>0</u>

<u>Informational</u> <u>15</u> <u>2</u> <u>13</u>

**<u>Total</u>** **<u>34</u>** **<u>2</u>** **<u>32</u>**


**2.1** **Scope**


[The security review had the following components in scope for optimism-private on commit hash](https://github.com/ethereum-optimism/optimism-private)
[8fdb2775:](https://github.com/ethereum-optimism/optimism-private/tree/8fdb2775612f23a7d51bde6c1f4961faf7e0dd7b/)


packages/contracts-bedrock
├── interfaces
│ ├── dispute
│ │ ├── IAnchorStateRegistry.sol
│ │ └── IDelayedWETH.sol
│ ├── L1
│ │ ├── IETHLockbox.sol
│ │ ├── IL1CrossDomainMessenger.sol
│ │ ├── IOptimismPortal2.sol
│ │ ├── ISuperchainConfig.sol
│ │ └── opcm
│ │ ├── IOPContractsManagerMigrationValidator.sol
│ │ ├── IOPContractsManagerMigrator.sol
│ │ ├── IOPContractsManagerUtils.sol
│ │ └── IOPContractsManagerV2.sol
│ └── universal
│ └── ICrossDomainMessenger.sol
└── src

├── dispute
│ ├── AnchorStateRegistry.sol
│ ├── DelayedWETH.sol
│ └── lib
│ └── Types.sol
├── L1
│ ├── ETHLockbox.sol
│ ├── L1CrossDomainMessenger.sol
│ ├── OPContractsManagerStandardValidator.sol
│ ├── OptimismPortal2.sol
│ ├── SuperchainConfig.sol
│ ├── SystemConfig.sol
│ └── opcm
│ ├── OPContractsManagerMigrationValidator.sol


Cantina Managed 3 November 16, 2026


│ ├── OPContractsManagerMigrator.sol
│ ├── OPContractsManagerUtils.sol
│ ├── OPContractsManagerUtilsCaller.sol
│ ├── OPContractsManagerV2.sol
│ └── StandardValidatorUtils.sol
└── universal

└── CrossDomainMessenger.sol


Cantina Managed 4 November 16, 2026


#### **3 Findings**

**3.1** **Low Risk**


**3.1.1** **A** **post-migration** **upgrade()** **can** **register** **an** **output-root** **game** **type** **on** **the** **shared**


**DisputeGameFactory**


**Severity:** Low Risk.


**Context:** [OPContractsManagerV2.sol#L687-L691.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L687-L691)


**Description:** After migration, every chain in an interop set shares one dispute game factory. A later
routine upgrade of any member chain still writes that chain's game configuration into the shared
factory.


_assertValidFullConfig checks ordering, bonds and prestates, but never checks whether the chain
is in an interop set (first snippet shows the only mode check, and it applies to fresh deployments
only). The migrator does refuse non-super game types on its own path (second snippet); the upgrade
path does not.


An operator mistake in one member's upgrade input can register a single-chain game type ( CANNON,


PERMISSIONED_CANNON or CANNON_KONA ) on the shared factory, carrying that one chain's ID.


Every portal in the set trusts that factory. If the guardian later marks that game type as respected, a
game whose root claim is valid for chain A can be used to prove and finalize withdrawals on chain B's
portal, and the shared lockbox pays.


Two separate privileged mistakes are needed and the standard validator would report PLDG-SHAPE,
so the likelihood for this issue is very low.


**Recommendation:** In _assertValidFullConfig, revert on any enabled non-super game config when

the chain has INTEROP enabled.


**OP Labs:** Acknowledged. Although the issue is not strictly needed for U21 and requires an operational
error, the interop game check is considered worth fixing: it is simple and cheap to implement, and
the information is already available through the INTEROP feature and the existing validForInitial


Deploy .


**Cantina Managed:** Acknowledged.


**3.1.2** **StandardValidator does not detect a pause recorded against the retired portal identifier**


**Severity:** Low Risk.


**Context:** [OPContractsManagerMigrationValidator.sol#L569-L571, StandardValidatorUtils.sol#L144.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L569-L571)


**Description:** As of U21, OptimismPortal2, SystemConfig, L1CrossDomainMessenger, the L1

bridges, AnchorStateRegistry and DelayedWETH all resolve their pause state through ETHLockbox.


paused(), which queries SuperchainConfig.isLocalOrGlobalPaused(address(lockbox)) .


The portal address is no longer consulted by any contract. SuperchainConfig.pause(address) accepts an arbitrary identifier, so a call with the portal address succeeds, records a timestamp and emits

Paused, without affecting any contract.


OPContractsManagerStandardValidator asserts only the global pause state ( SPRCFG-10, Standard


ValidatorUtils.sol:144 ). OPContractsManagerMigrationValidator asserts that the portal identi
fier is not paused ( MIG-CHAIN-i-170 ), but that validator is executed only after an interop migration,
which U21 does not perform.


Operational tooling that was written against the pre-U21 pause model will continue to execute successfully while producing no effect. op-deployer/pkg/deployer/continue_verify.go:662 still evaluates
pause state against the portal address, which indicates the previous model persists in tooling. A
guardian relying on such tooling during an incident would observe a successful pause transaction
while withdrawals remain enabled. The post-upgrade validation step does not detect this condition.


Cantina Managed 5 November 16, 2026


**Recommendation:** Extend OPContractsManagerStandardValidator with an assertion that superc


hainConfig.paused(address(portal)) is false, consistent with MIG-CHAIN-i-170 in the migration
validator, so that a pause recorded against the retired identifier is reported as a validation error.


**OP** **Labs:** The behaviour is the intended pause model. The portal identifier is retired on purpose
and the lockbox is the source of truth for pausing. continue_verify in op deployer compares


SystemConfig.paused() with OptimismPortal.paused(), both of which read the lockbox.


If a guardian calls pause with a stale address, it is an operational issue rather than a contract or
validator issue, doesnt pause the chain but emits the Paused event.


**Cantina Managed:** Acknowledged.


**3.1.3** **Deployed L2 messengers retains the old relay budget and can no longer guarantee an L1 relay**


**Severity:** Low Risk.


**Context:** [GasConstants.sol#L39-L42, GasConstants.sol#L60, GasConstants.sol#L75.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/libraries/GasConstants.sol#L39-L42)


**Description:** The gas limit attached to an L2-to-L1 withdrawal is computed on L2 by L2CrossDomain


Messenger.baseGas, using constants that describe the L1 messenger's relay costs.


U21 raises L1_RELAY_RESERVED_GAS from 40,000 to 135,000 and L1_RELAY_GAS_CHECK_BUFFER from
5,000 to 15,000.


L2CrossDomainMessenger is a predeploy and can only be updated through an L2 hard fork; U21 does

not include one. Deployed L2 messengers therefore continue to compute baseGas with the previous
constants.


Withdrawal gas limits are understated by approximately 105,000 gas relative to the L1 messenger's
requirements under Glamsterdam pricing.


For an empty message carrying value to a previously empty account, GasConstants.sol:39-41

records a required 391,338 gas against a baseGas of 415,160 under the new constants; the deployed
L2 messenger assigns approximately 310,160.


Because OptimismPortal2 now reverts when the messenger relay fails, under-provisioned finalizations revert and can be retried, so no withdrawal becomes unrecoverable. However, relayers that derive
the L1 transaction gas from the withdrawal's gasLimit rather than from eth_estimateGas will fail

with OptimismPortal_L1CDMCallFailed .


The documented guarantee of CrossDomainMessenger.baseGas ( CrossDomainMessenger.sol:


354-357 ), that the computed gas is sufficient for the message to be recorded on the destination
chain, does not hold for L2-to-L1 messages until the predeploy is upgraded.


**Recommendation:** Document in the release notes and SDK guidance that L1 finalization of messenger
withdrawals must size gas via eth_estimateGas . Annotate GasConstants.sol to state that the

deployed L2 predeploy lags the L1 constants until the next L2 hard fork. Schedule the L2CrossDomain


Messenger upgrade as a required follow-up to U21.


**OP Labs:** We accept that we cannot address this without a hardfork, and feel that the portal's new
revert is a sufficient stop gap fix.


**Cantina Managed:** Acknowledged.


**3.1.4** **Withdrawals can commit gas limits exceeding L1 finalization capacity**


**Severity:** Low Risk.


**Context:** [OptimismPortal2.sol#L628, SafeCall.sol#L101-L102.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/OptimismPortal2.sol#L628)


**Description:** OptimismPortal2.finalizeWithdrawalTransactionExternalProof forwards with
drawals through SafeCall.callWithMinGas . Before calling the target, this helper requires:


Cantina Managed 6 November 16, 2026


gasleft() ≥ ceil(withdrawal.gasLimit × 64 / 63) + 40,000


[EIP-7825 introduced a per-transaction gas-limit cap of 2 ^ 24 (16,777,216) with Fusaka, rather than Glam-](https://eips.ethereum.org/EIPS/eip-7825)
sterdam. Intrinsic gas and portal execution consume part of this budget, so the maximum satisfiable
withdrawal gasLimit is lower than the transaction cap.


L2ToL1MessagePasser.initiateWithdrawal() accepts withdrawal gas limits without checking

whether L1 can satisfy them. The messenger path likewise permits _minGasLimit values whose

resulting baseGas() exceed L1 finalization capacity.


Such withdrawals cannot pass the portal’s minimum-gas check, even when the target’s actual execution would be inexpensive. Retrying with a lower withdrawal gasLimit is not possible because that
field is included in the withdrawal hash.


**Recommendation:** Document the effective withdrawal gas ceiling and inspect pending withdrawals
for unsatisfiable gas commitments.


In the next L2 messenger upgrade, reject _minGasLimit values whose resulting withdrawal gas requirement cannot fit within L1’s execution budget, accounting for intrinsic gas, portal execution, and
EIP-150 forwarding overhead. Apply equivalent validation or explicit warnings to direct message-passer
integrations.


Validate the boundary against the deployed implementations and relevant L1 fork rules before publishing numerical thresholds.


**OP Labs:** We'd rather not hardcode this boundaries into an L2 contract as it represents an extreme
edge cases for withdrawals which we don't observe in practice. There is no good reason to make a
2**24 gas withdrawal.


**Cantina Managed:** Acknowledged.


**3.1.5** **Migration shortens legacy safety delays**


**Severity:** Low Risk.


**Context:** [OPContractsManagerMigrator.sol#L425-L437, OPContractsManagerMigrator.sol#L555-L563,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L425-L437)
[OPContractsManagerUtils.sol#L571-L582.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerUtils.sol#L571-L582)


**Description:** Legacy dispute games remain active after migrate() and continue using their original


DelayedWETH and AnchorStateRegistry proxies. Migration must update these proxies so they re
solve pause state through the shared lockbox. Both _updateDelayedWETHLockbox() and _migrate


Portal() also replace their implementations with the versions from the migration OPCM.


The withdrawal delay and dispute game finality delay are immutable values on those implementations.
The migration does not compare the live values with the replacement values. Its sequence check also
accepts a chain last configured by a different OPCM from the same release. A replacement OPCM can
therefore have longer constructor configured delays while still passing the migration prerequisite.


When the migration OPCM uses shorter delays, installing its implementations immediately reduces the
protection periods for every live legacy game on the affected chain. A resolved game can become
final before its original finality window ends. Its bond recipient can then fix the distribution mode,
unlock the credit and withdraw the ETH after the shorter DelayedWETH interval. This removes the
response time that the source configuration reserved for pausing or invalidating the game and can
release a bond before operators can intervene.


**Recommendation:** Record each legacy proxy's delay() and disputeGameFinalityDelaySeconds()
before upgrading it and require the values to remain equal after the replacement implementations are
installed. Revert the entire migration on a mismatch. Supply implementations constructed with the
source values when a chain does not match the migration OPCM's defaults.


**OP Labs:** Acknowledged. All current chains use uniform delays as immutables, and no other upgrade
will change this before deployment. The issue is also fixed in develop through the U22 per-chain
delays.


Cantina Managed 7 November 16, 2026


**Cantina Managed:** Acknowledged.


**3.1.6** **OPCM patch releases cannot upgrade chains**


**Severity:** Low Risk.


**Context:** [OPContractsManagerUtils.sol#L552-L563, OPContractsManagerV2.sol#L822-L829.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerUtils.sol#L552-L563)


**Description:** Each official contracts release deploys a new OPContractsManagerV2 contract. The
new contract contains the implementations and upgrade procedure for that release. It does not
replace the previous manager contract at the same address. A chain records the address of the
manager that last upgraded it in SystemConfig.lastUsedOPCM() .


Before applying another release, OPContractsManagerV2._apply() asks isPermittedUpgrade


Sequence() whether the new manager may follow the recorded manager. The predicate parses

the complete Semver values but its comparison ignores patch :


**bool** isNextMajor = thisSemver.major == lastUsedSemver.major + 1;
**bool** isSameMajorHigherMinor =

thisSemver.major == lastUsedSemver.major && thisSemver.minor    
_�→_ lastUsedSemver.minor;


**return** isSameOPCM || isSameMajorHigherMinor || isNextMajor;


For example, consider a chain last upgraded by manager contract A whose version() is 9.0.2 .

The team deploys manager contract B with version() equal to 9.0.3 for the next patch and the

authorized ProxyAdmin owner attempts to use B:


1. isSameOPCM is false because A and B are different contracts.


2. isNextMajor is false because both versions have major version 9.


3. isSameMajorHigherMinor is false because the comparison is 0  - 0 .


4. The fact that patch 3 is greater than patch 2 is never considered.


The predicate therefore returns false and _apply() reverts before installing any implementation:


**if** (!_isInitialDeployment && !isPermittedUpgradeSequence(_cts.systemConfig)) {

revert OPContractsManagerV2_InvalidUpgradeSequence(_cts.systemConfig.lastUsedOP _⌋_

_�→_ CMVersion(), _version());
}


The identical manager exception permits rerunning contract A but cannot authorize contract B. Consequently, a chain cannot consume a later patch through the intended OPCM path. This does not
let an unprivileged caller block an upgrade. The failure occurs when the authorized owner performs
the normal patch upgrade. It can delay an emergency security correction until operators publish a
falsely elevated minor release or bypass OPCM with lower level ProxyAdmin operations that lack its
configuration loading and validation guarantees.


**Recommendation:** Treat a same major version as later when its minor is greater or when its minor is
equal and its patch is greater. Retain the existing identical manager and next major cases.


**OP Labs:** Acknowledged. Per the semver policy documentation, deploying a new OPCM requires at
least a minor version bump.


**Cantina Managed:** Acknowledged.


**3.1.7** **Stale portal authorization exposes pooled ETH**


**Severity:** Low Risk.


Cantina Managed 8 November 16, 2026


**Context:** [ETHLockbox.sol#L157-L174, ETHLockbox.sol#L218-L234, OPContractsManagerMigrationVal-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/ETHLockbox.sol#L157-L174)
[idator.sol#L459-L533.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L459-L533)


**Description:** A shared ETHLockbox pools the liquidity of every migrated member. All member Proxy


Admin contracts must have the same owner so a separate chain administrator cannot replace an
authorized portal and act against the other members' ETH.


ETHLockbox._authorizePortal() enforces equal ownership only when it sets authorizedPortals


[_portal] = true . The authorization cannot be revoked. Later calls to unlockETH() check only

this boolean and a l2Sender() value supplied by the authorized portal. They do not verify that

the portal's recorded ProxyAdmin is still owned by the lockbox administrator. assertValidPerChain


Migration() compounds this issue by requiring the permanent authorization flag to remain true

without checking the current owner of each member ProxyAdmin .


The following sequence can therefore occur:


1. The common L1 PAO transfers one member's ProxyAdmin to a chain specific administrator.


2. validateMigratedChain() still returns an empty error string because every checked contract
relationship is unchanged.


3. The new administrator upgrades its portal to an implementation whose l2Sender() returns


DEFAULT_L2_SENDER and whose donateETH() accepts ETH.


4. The replacement implementation calls unlockETH() for the lockbox balance. The lockbox recognizes the proxy address as authorized, sends the ETH back to that proxy and the replacement
implementation forwards it to the administrator.


The ordinary per chain StandardValidator can report PROXYA-10 before the portal is replaced. However, the dedicated post migration validator returns a clean result and the lockbox does not enforce
the common ownership invariant at runtime. Once a member's upgrade authority is separated, its new
administrator can withdraw the complete pooled balance without a withdrawal proof, including ETH
deposited through other member portals.


**Recommendation:** Bind each portal authorization to the ProxyAdmin address recorded when the

portal is admitted. Before unlockETH() releases value, require the recorded ProxyAdmin.owner() to

equal the current owner of the lockbox ProxyAdmin . Read the saved ProxyAdmin directly because a

replacement portal implementation can spoof portal getters. Also require every _chainSystemConfigs


[i].proxyAdmin().owner() to equal _cfg.l1PAOMultisig in assertValidPerChainMigration() so
the post migration validator reports the same invariant violation.


**OP Labs:** Acknowledged. There are no plans to change the proxy admins.


**Cantina Managed:** Acknowledged.


**3.1.8** **Zero proposer makes permissioned games unusable**


**Severity:** Low Risk.


**Context:** [OPContractsManagerMigrator.sol#L371-L418.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L371-L418)


**Description:** The shared migration validates each supplied dispute game configuration before it
replaces the dispute system for the participating chains. _assertValidDisputeGameConfig() rejects disabled games, invalid bonds and a zero permissionless prestate. However, it does not decode

SuperPermissionedDisputeGameConfig or reject address(0) as its proposer.


migrate() stores this address in the shared factory's game arguments. Every SuperPermissioned


DisputeGame then requires tx.origin to equal the configured proposer during initialization. Because

no transaction can originate from the zero address, the registered SUPER_PERMISSIONED implementation cannot create a game.


The documented migration registers both type 5 and type 9 and starts by respecting the permissionless type 9. In that configuration, a zero type 5 proposer does not block ordinary withdrawal proofs,


Cantina Managed 9 November 16, 2026


but it leaves the permissioned fallback unusable. If the shared ProxyAdmin owner instead selects

type 5 as the starting respected game type, which migrate() explicitly permits, no respected game
can be created and users cannot submit new valid withdrawal proofs until the factory owner corrects
the game arguments or the Guardian selects a usable registered game type.


Triggering this condition requires the shared ProxyAdmin owner to execute the single migration with
a zero proposer. The factory owner can repair the proposer after migration. The migration validator also
accepts the state when the independently supplied expected proposer is zero, but this is consistent
with its documented role of comparing deployed state with the migration plan rather than assessing
whether the plan is safe.


U21 does not invoke migrate(), so the issue affects the later shared dispute game migration. The
reviewed migrator comes from the public migration substitution. The same behavior applies to the
named private target if its migration source matches this candidate.


**Recommendation:** Decode SuperPermissionedDisputeGameConfig in _assertValidDisputeGame


Config() and revert when its proposer is address(0) .


**OP Labs:** Acknowledged. This is an operational mistake, and the superchain-ops migrate task already
checks for a non-zero proposer.


**Cantina Managed:** Acknowledged.


**3.1.9** **Standard upgrades shorten withdrawal reviews**


**Severity:** Low Risk.


**Context:** [OPContractsManagerV2.sol#L542-L681, OPContractsManagerV2.sol#L873-L879, Optimism-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L542-L681)
[Portal2.sol#L47-L48, OptimismPortal2.sol#L265-L268, OptimismPortal2.sol#L697-L700.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/OptimismPortal2.sol#L47-L48)


**Description:** The Portal is intended to hold each proven withdrawal for the configured proof maturity period before it can be finalized. OptimismPortal2 stores this period in the implementation

immutable PROOF_MATURITY_DELAY_SECONDS and applies the current implementation's value to every

record in provenWithdrawals .


The v9 upgrade path preserves those proof records but does not preserve the delay. _loadFull


Config() never reads proofMaturityDelaySeconds() from the live Portal. _apply() then replaces
the Portal implementation and calls an initializer that has no delay argument. Consequently, every
pending proof immediately uses the value embedded in the replacement implementation.


This affects a chain whose existing Portal has a longer proof maturity period than the implementation supplied by the U21 manager. A proof that was still immature before the standard upgrade can
become finalizable as soon as the upgrade completes. If an invalid output reaches DEFENDER_WINS,
its withdrawal can therefore be finalized during the removed portion of the response window, before
the chain's configured deadline for the Guardian to pause or invalidate the game. The value is then
released from the Portal or its ETHLockbox .


**Recommendation:** Store the proof maturity period in Portal proxy storage. Before replacing the
implementation, read the live proofMaturityDelaySeconds() value and pass it through the initializer
unchanged so pending and future proofs retain the chain's configured review period.


**OP Labs:** Acknowledged. All current chains use uniform delays as immutables, and no other upgrade
will change this before deployment. The issue is also fixed in the U22 per-chain delays.


**Cantina Managed:** Acknowledged.


**3.1.10** **State gas reserve lowers withdrawal ceiling**


**Severity:** Low Risk.


**Context:** [OptimismPortal2.sol#L621-L653,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/OptimismPortal2.sol#L621-L653) [L2CrossDomainMessenger.sol#L80-L96,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L2/L2CrossDomainMessenger.sol#L80-L96) [L2ToL1Mes-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L2/L2ToL1MessagePasser.sol#L74-L97)
[sagePasser.sol#L74-L97,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L2/L2ToL1MessagePasser.sol#L74-L97) [SafeCall.sol#L105-L108,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/libraries/SafeCall.sol#L105-L108) [SafeCall.sol#L119-L134,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/libraries/SafeCall.sol#L119-L134) [CrossDomainMessen-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/universal/CrossDomainMessenger.sol#L171-L198)
[ger.sol#L171-L198, CrossDomainMessenger.sol#L354-L419.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/universal/CrossDomainMessenger.sol#L171-L198)


Cantina Managed 10 November 16, 2026


**Description:** L2 withdrawal initiation must reject transactions that cannot be finalized within the
L1 execution gas ceiling. L2ToL1MessagePasser.initiateWithdrawal() instead records the caller

supplied gas limit and data without checking the complete cost of the L1 finalization path. L2Cross


DomainMessenger reaches the same sink after CrossDomainMessenger.baseGas() estimates relay
overhead. The estimate does not enforce that Portal processing, messenger processing and the target
call together fit within the maximum L1 transaction gas.


This missing feasibility check has two demonstrated manifestations. First, SafeCall.callWithMin


Gas() reserves an additional NEW_ACCOUNT_STATE_GAS when a positive value withdrawal targets an
address with no code or balance. Under EIP-8037, gas above the EIP-7825 execution limit enters the
state gas reservoir and is not visible to the GAS opcode. hasMinGas() nevertheless requires the
complete 183,600 unit reserve from execution gas. A direct withdrawal whose selected gas limit is near
the ceiling therefore cannot pass the check even when the state gas reservoir can pay the account
creation charge.


Second, the L2 messenger accepts a 360,000 byte message with an automatically calculated withdrawal gas limit of 14,431,400. Finalization cannot process this message even when the Portal receives
100,000 more execution gas than the EIP-7825 limit permits. Reducing the committed withdrawal
gas limit to 1,000,000 does not make the same payload fit within the ceiling, while giving the call
30,000,000 gas succeeds. This shows that the complete payload processing cost can independently
make an accepted message unfinalizable.


Portal finalization reverts when the L1 messenger call fails, so neither failedMessages nor


successfulMessages records the large message and the withdrawal remains pending. Its hash commits to the gas limit and data, which prevents the sender from repairing the original withdrawal. A direct
value withdrawal affected by the new account reserve may become finalizable after the recipient
account is funded. A large messenger payload has no equivalent recovery path under the current
contracts. Any ETH attached to such a message remains unavailable unless the protocol changes.


**Recommendation:** Enforce a conservative finalizability limit before L2ToL1MessagePasser records a

withdrawal. The limit should account for the maximum Portal and proxy overhead, SafeCall reserves,
the complete encoded calldata cost, nested messenger decoding and relay work and the requested
target gas. Reject a direct withdrawal or cross domain message when this complete bound exceeds
the L1 execution gas ceiling. Do not rely only on reducing baseGas, because a sufficiently large
payload remains unprocessable even with a low committed minimum.


**OP Labs:** Acknowledged. OP Labs prefers not to hardcode these boundaries into L2 contracts, since
both cases (a roughly 15 million gas withdrawal and a roughly 300 KB message withdrawal) are extreme
edge cases that are not observed in practice. Similar limitations already exist, and their exact bounds
only shift slightly with these changes.


**Cantina Managed:** Acknowledged.


**3.1.11** **Migration strands equal version replacements**


**Severity:** Low Risk.


**Context:** [OPContractsManagerMigrator.sol#L452-L454, OPContractsManagerUtils.sol#L571-L582.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L452-L454)


**Description:** The migration sequence check is intended to accept the OPCM that last upgraded a
chain or a replacement OPCM for the same release. isPermittedMigrateSequence() accepts any
different OPCM whose major version matches and whose minor version is greater than or equal to the
recorded minor version. The equality case means that two different OPCM addresses reporting the
same full version pass the check.


Migration then reinitializes each SystemConfig with addrs.opcm set to its existing lastUsedOPCM


() . It does not record the replacement that performed the migration. A later standard upgrade


applies the stricter isPermittedUpgradeSequence() predicate, which accepts the recorded address,
a strictly greater minor version or the next major version. The equal version replacement satisfies none
of these cases.


Consequently, the shared ProxyAdmin owner can complete the irreversible interop migration through
OPCM B while every migrated chain continues to record OPCM A. A valid standard upgrade through B


Cantina Managed 11 November 16, 2026


then reverts with OPContractsManagerV2_InvalidUpgradeSequence, while the identical call through A
succeeds. This affects the explicit replacement branch rather than an arbitrary manager because both
OPCMs report the same release version. Operators must return to the replaced manager or publish a
manager with a higher minor version before they can perform another standard management action
through the replacement. The migration runbook avoids this state by prescribing the exact OPCM used
for the prerequisite upgrade, but the onchain predicate and its current test permit the inconsistent
replacement path.


**Recommendation:** For a different OPCM address, require a strictly greater minor version in is


PermittedMigrateSequence() . Retain the equality case only when _opcm equals lastUsedOPCM .
This makes every manager accepted for migration remain eligible under the standard upgrade sequence
predicate.


**OP** **Labs:** Acknowledged. Two identical OPCM deployments cannot exist without at least a minor
version bump, following the same reasoning as finding 12.


**Cantina Managed:** Acknowledged.


**3.1.12** **Legacy lockbox batches exceed the gas cap**


**Severity:** Low Risk.


**Context:** [OPContractsManagerV2.sol#L360-L364,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L360-L364) [OPContractsManagerV2.sol#L459-L468,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L459-L468) [OPCon-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L860-L897)
[tractsManagerV2.sol#L860-L897.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L860-L897)


**Description:** The v9 release is intended to upgrade ten chains in one transaction under the EIP-7825
gas cap. This limit is encoded by the Amsterdam batch upgrade path. However, that path measures
chains which were deployed by the current OPCM and therefore already have an active ETHLockbox .


Legacy chains without this feature take the new path in OPContractsManagerV2 . _isPermitted


Instruction() permits a new ETHLockbox proxy, _loadChainContracts() deploys it then _apply


() enables the feature, upgrades and initializes the proxy and migrates the portal's ETH. Performing

this mandatory work for ten chains consumes 17,718,947 execution gas before Safe overhead and
transaction intrinsic gas. This exceeds the EIP-7825 limit of 16,777,216 gas.


Consequently, the intended ten chain v9 upgrade cannot be submitted for legacy chains that need
lockboxes. The transaction reverts atomically and operators must discover a smaller batch size then
perform an unplanned split rollout.


**Recommendation:** Set the release batch size from the worst case v9 path where every chain needs
a new ETHLockbox . The authorized executor should partition legacy upgrades so each transaction
remains below the EIP-7825 cap with enough allowance for intrinsic gas and Safe execution.


**OP Labs:** Acknowledged.


**Cantina Managed:** Acknowledged.


**3.1.13** **Migration accepts incompatible finality delays**


**Severity:** Low Risk.


**Context:** [AnchorStateRegistry.sol#L313-L325, OPContractsManagerMigrator.sol#L160-L174, OPCon-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/dispute/AnchorStateRegistry.sol#L313-L325)
[tractsManagerMigrator.sol#L262-L280, OPContractsManagerMigrator.sol#L295-L335, OPContracts-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L262-L280)
[ManagerV2.sol#L293-L307.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L293-L307)


**Description:** Migration turns independent chains into one interop set whose Portals rely on a single
shared AnchorStateRegistry to approve withdrawals from pooled ETH. Every member must therefore
agree on the dispute game finality period that this registry enforces.


OPContractsManagerV2.migrate() admits each member after only checking isPermittedMigrate


Sequence() . A distinct OPCM with the same release version passes this gate even though its selected implementations can carry different immutable security parameters. After the delegatecall,

_validateChainSystemConfigs() checks each member's ProxyAdmin owner, SuperchainConfig,


Cantina Managed 12 November 16, 2026


INTEROP state and chain ID but does not compare the finality period reported by its current registry.
The migrator then creates the shared registry with the implementation supplied by the executing
OPCM and points every member's Portal at that registry. At this release the period is an immutable
value in the registry implementation, so the executing OPCM's value applies to every new shared game.


This mismatch is reachable through the supported deployment workflow. OPContractsManagerV2
accepts a replacement OPCM for the same release even though different OPCM deployments can
construct their registry implementations with different periods. Two chains can therefore share one
administrator and SuperchainConfig, pass every migration preflight and still enter migration with
incompatible review periods. This does not require an abnormal reinitialization or a manual source
contract mutation. The differing value is not present in the migration input where the operator could
readily compare it.


If the selected OPCM carries the shorter period, a shared game containing an invalid output for the
longer period member can become final after the shorter window once it resolves in favor of the
defender. A withdrawal proven against that output can then pass checkWithdrawal() and remove
ETH from the shared lockbox while the affected member's configured Guardian response window is still
open. Because the lockbox pools every member's liquidity, the premature withdrawal can consume
ETH contributed by other chains in the set.


**Recommendation:** Store the dispute game finality period in AnchorStateRegistry proxy state. Dur
ing OPContractsManagerV2.migrate() preflight and before the delegatecall performs any write, read
the period from every member's current registry and revert if the values differ. Initialize the shared
registry with the agreed member value instead of inheriting the executing OPCM implementation's
immutable value.


**OP Labs:** Acknowledged. Delays are uniform across chains, and changing them would require a different
OPCM. The issue is also fixed by the U22 per-chain delays, and the Proofs team has also acknowledged
it.


**Cantina Managed:** Acknowledged.


**3.1.14** **L2 precompile calls can strand relayed ETH**


**Severity:** Low Risk.


**Context:** [CrossDomainMessenger.sol#L285.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/universal/CrossDomainMessenger.sol#L285)


**Description:** The messenger is meant to retain enough gas after every target call to write either
successfulMessages or failedMessages . This makes a failed L1 to L2 message replayable instead
of losing its attached ETH.


relayMessage() instead offers gasleft() - _localRelayReservedGas() to the target. The L2 re
serve is 40,000 gas. The EVM deducts the dynamic CALL charges before it allocates the requested

gas. When a value bearing call targets an active precompile with no ordinary state account, the CALL
pays 9,000 gas for the value transfer and 25,000 gas for the state empty target. These charges
consume 34,000 gas from the intended post call reserve.


A precompile that exhausts the remaining target gas therefore leaves about 6,000 gas in the messenger. This is insufficient to reset the sender context, write a fresh failure slot and emit FailedRelayed


Message . The complete relay frame runs out of gas, so neither result mapping is updated.


The L1 transaction has already incremented the source messenger nonce and locked the ETH. A failed
deposit preserves its mint at the aliased L1 messenger because the L2 deposit state transition snapshots after minting. Permissionless replay is then rejected because failedMessages is false, while a
new source message uses a different nonce. Consequently, the attached ETH remains unavailable at
the aliased messenger address under the current message path.


**Recommendation:** Compute the target gas with a helper that preserves _localRelayReservedGas()

after every supported dynamic CALL charge has been paid. On L2, hold back the worst case value

transfer and state empty account charge in addition to the post call reserve. Keep the remote _base


Gas() CALL overhead consistent with this forwarding rule so the target still receives _minGasLimit .


Cantina Managed 13 November 16, 2026


**OP Labs:** [Acknowledged. This can only occur when sending to precompiles, which the genesis script](https://github.com/ethereum-optimism/optimism-private/blob/8fdb277561/packages/contracts-bedrock/scripts/L2Genesis.s.sol#L207-L212)
[prefunds.](https://github.com/ethereum-optimism/optimism-private/blob/8fdb277561/packages/contracts-bedrock/scripts/L2Genesis.s.sol#L207-L212) The one exception is P256VERIFY at 0x100 (RIP-7212), which has zero balance on OP
Mainnet and is therefore EIP-161-empty, so the 25,000 gas charge would apply. It still cannot trigger
the issue: malformed input returns no error, so the precompile only consumes its fixed cost of 3,450
gas (6,900 post-Osaka upstream), and the only way for it to burn all forwarded gas is an out-of-gas,
which cannot happen because the messenger always forwards at least about 40,000 gas. The relay
frame therefore keeps its reserve and records the failure normally.


**Cantina Managed:** Acknowledged.


**3.1.15** **Shared games inherit a shorter bond delay**


**Severity:** Low Risk.


**Context:** [DelayedWETH.sol#L40, DelayedWETH.sol#L58-L63, DelayedWETH.sol#L101-L108, OPContracts-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/dispute/DelayedWETH.sol#L40)
[ManagerMigrator.sol#L232-L237, OPContractsManagerMigrator.sol#L273-L289, OPContractsManager-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L232-L237)
[Migrator.sol#L425-L437.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L425-L437)


**Description:** U21 makes a DelayedWETH proxy usable by a shared dispute system by replacing its

per chain SystemConfig authority with an ETHLockbox . The changed initialize() function can
record only the lockbox. It cannot record or preserve the proxy's withdrawal delay because that value
remains an immutable of whichever implementation the proxy currently uses. withdraw() combines
this implementation wide delay with the newly selected shared lockbox's pause state.


The interop migration reinitializes every member's old WETH with the shared lockbox, then chooses the
first member's WETH for all newly created shared games. It does not compare the live delays selected
by the members. A replacement OPCM for the same release is explicitly eligible for migration. Separate
OPCM deployments can contain different DelayedWETH implementations with validators that match
their respective delays. Two internally consistent chains can therefore pass all migration checks while
carrying different bond recovery periods. After migration, every new shared game uses only the first
member's period.


If the first member has the shorter delay, bonds from a game that covers a longer period member
become withdrawable during the part of that member's configured recovery window that migration
removed. The SystemOwner or Guardian can pause the lockbox or hold WETH while the request remains
pending, but those controls cannot recover a bond from an ordinary recipient after the shorter delay
has paid it. This can prematurely release root claim and move bonds following an incorrect game
outcome.


**Recommendation:** Store the withdrawal delay in DelayedWETH proxy storage and pass the live value
through initialization and every upgrade. Before migration performs any write, compare the live delay
of every member's WETH and revert if the values differ. Initialize the shared WETH with the agreed
member value. Preserve the same value when old WETH proxies are repointed to the shared lockbox.


**OP Labs:** Acknowledged. Delays are uniform across chains, and changing them would require a different
OPCM. The issue is also fixed by the U22 per-chain delays, and the Proofs team has also acknowledged
it.


**Cantina Managed:** Acknowledged.


**3.1.16** **L2 proxy haircut defeats** **baseGas** **guarantee**


**Severity:** Low Risk.


**Context:** [L1CrossDomainMessenger.sol#L117-L125.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/L1CrossDomainMessenger.sol#L117-L125)


**Description:** L1CrossDomainMessenger.baseGas() is meant to purchase enough L2 gas for relay


Message() to reach its target with at least _minGasLimit . The new override passes _minGasLimit

directly to _baseGas(), whose execution term applies one 64 / 63 multiplier for the target call's
EIP-150 limit.


A deposited message does not enter the L2 implementation directly. It first calls the L2 messenger
proxy, whose delegatecall applies another EIP-150 limit before the implementation performs the target


Cantina Managed 14 November 16, 2026


call. The fixed relay overhead hides this omission for smaller minimums, but the missing margin grows
in proportion to _minGasLimit .


For example, an empty message with a 15,000,000 gas minimum receives a baseGas quote of
15,548,255. After intrinsic gas, the deposit supplies 15,525,767 gas to the concrete L2 messenger
proxy. The proxy haircut leaves too little gas for the implementation's hasMinGas() check, so the
valid target is never called. The messenger records the message as failed and retains its ETH until
someone submits a separate L2 replay with more gas.


**Recommendation:** Include the receiving messenger proxy in the L1 to L2 gas calculation. Apply a
proxy aware EIP-150 margin to the complete remote relay execution requirement, including the proxy's
fixed work, so the implementation still receives the amount that _baseGas() currently assumes.


**OP Labs:** Acknowledged. Because the issue only occurs for impractically large gas amounts, OP Labs
accepts that the message must be retried.


**Cantina Managed:** Acknowledged.


**3.1.17** **Validators miss an unregistered respected type**


**Severity:** Low Risk.


**Context:** [OPContractsManagerMigrationValidator.sol#L125-L129, OPContractsManagerStandardValida-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L125-L129)
[tor.sol#L866-L890, OPContractsManagerStandardValidator.sol#L958-L963.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/OPContractsManagerStandardValidator.sol#L866-L890)


**Description:** A withdrawal can only be proven against a game whose type was respected when the
game was created. The respected type stored in the AnchorStateRegistry must therefore be a type

that the DisputeGameFactory can create. AnchorStateRegistry.setRespectedGameType() accepts
any value from the Guardian without consulting the factory. U21 adds a respected type check to both
validators to catch this state, but neither check verifies that the type is registered.


In the StandardValidator, ASR-RGT calls isRespectedGameTypeValidated() . For PERMISSIONED_


CANNON and CANNON_KONA in the output root branch and for SUPER_PERMISSIONED and SUPER_


CANNON_KONA in the super root branch, the function only checks that the type belongs to the selected

branch. It reads gameImpls() for ZK_DISPUTE_GAME alone. Registration of the other types is left to

the -10 and shape codes of each game branch, which do not identify the respected type. A chain
that registers only its permissioned game already reports those codes for the missing permissionless
game. The v9 upgrade produces SCKDG-SHAPE,SCKDG-10 on Soneium and CKDG-NOSHAPE,CKDG-10
on permissioned output root chains such as Zora and Worldchain.


Such a chain moves to permissionless proofs through an upgrade by the ProxyAdmin owner that
registers the permissionless game and a separate Guardian call that changes the respected type.
If the Guardian call executes first, ASR-RGT passes and the validator returns the same string as

before the switch. DisputeGameFactory.create() then reverts with NoImplementation for the respected type. Permissioned games created afterwards record that they were not respected, so

proveWithdrawalTransaction() rejects them with OptimismPortal_InvalidDisputeGame .


The MigrationValidator applies MIG-SASR-RGT to the shared registry after an interop migration. It

accepts every type for which GameTypes.isSuperGame() returns true. That set includes the retired


SUPER_CANNON and the unsupported SUPER_ASTERISC_KONA, although the same validator requires the


SUPER_CANNON implementation to be absent from the shared factory ( MIG-DGF-60 ). MIG-SASR-30
only compares the live value with the respected type in the validation input. A batch that selects

SUPER_CANNON in both the registry and the input therefore receives an empty result from validate


Migration() and from validateMigratedChain() . A separate validate() call on each member

would report ASR-RGT for these two types, but the migration task runs only the MigrationValidator.


In each state, no newly created game can support a withdrawal proof until the Guardian restores a
registered respected type. Withdrawals initiated in the meantime then wait for a new respected game
to pass the dispute finality and proof maturity delays.


Cantina Managed 15 November 16, 2026


**Recommendation:** In isRespectedGameTypeValidated(), require IDisputeGameFactory(_sysCfg.


disputeGameFactory()).gameImpls(_gameType) to be nonzero for every accepted type rather than

only for ZK_DISPUTE_GAME . Replace GameTypes.isSuperGame() in MIG-SASR-RGT with the same

predicate. It should accept SUPER_PERMISSIONED and SUPER_CANNON_KONA when the shared fac
tory registers them and accept ZK_DISPUTE_GAME only when its feature is enabled and the factory
registers an implementation for it.


**OP Labs:** Acknowledged. The fix is considered cheap and worth taking: require gameImpls(_gameType)


!= 0 for every accepted type in isRespectedGameTypeValidated, which duplicates the -10 code

but makes ASR-RGT fire on exactly the dangerous state, and replace isSuperGame in MIG-SASR-RGT
with the same predicate, restricted to the two types the migrator accepts. This aligns the validator
with the migrator's own check, since MIG-DGF-60 already requires SUPER_CANNON to be absent. Tests

are to be added next to the existing ASR-RGT cases, and the MIG-SASR-RGT documentation table is
to be updated.


**Cantina Managed:** Acknowledged.


**3.1.18** **Migration validator does not bind chain IDs**


**Severity:** Low Risk.


**Context:** [IOPContractsManagerMigrationValidator.sol#L39-L54, OPContractsManagerMigrationValida-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/interfaces/L1/opcm/IOPContractsManagerMigrationValidator.sol#L39-L54)
[tor.sol#L461-L534.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L461-L534)


**Description:** After an interop migration, every member proves withdrawals against its own output root inside a shared super root game. OptimismPortal2.proveWithdrawalTransaction() se
lects that root with rootClaimByChainId(systemConfig.l2ChainId()) . Each portal keeps separate


provenWithdrawals and finalizedWithdrawals mappings, while all of them pay from the shared


ETHLockbox . The chain ID stored in each member's SystemConfig therefore decides which with
drawals its portal accepts. OPContractsManagerMigrator rejects a zero, duplicate or unsorted ID for
this reason. Its comment notes that a duplicate ”would let the same withdrawal be finalized through
multiple portals”.


The migration task runs OPContractsManagerMigrationValidator over the resulting state. validate


MigratedChain() exposes the same checks after migration. However, assertValidPerChain


Migration() checks the shared registry and lockbox, portal authorization, feature flags, the shared

WETH and the SuperchainConfig without reading l2ChainId() . MigrationValidationInput also
carries no expected chain IDs that the live values could be compared with. The U20 review reported
the same gap in the StandardValidator, which now reports SYSCON-140 when SystemConfig.l2Chain


Id() differs from the expected value. The migration validator has no equivalent check.


Consequently, the validator returns an empty result after an authorized reinitialization writes one
member's chain ID into another member's SystemConfig . Both portals then select the same output
root from one super game. The holder of one valid value withdrawal can prove and finalize it through
both portals. The shared lockbox then releases the value once for each portal. Reaching this state
requires an authorized configuration error, which is the class of mistake that SYSCON-140 was added
to catch in the StandardValidator. Once the state exists, the second finalization needs no privilege
and draws on liquidity deposited by every member.


The same function also omits the other member bindings that the StandardValidator checks. It
reads each portal from SystemConfig.optimismPortal() but never checks portal.systemConfig


() ( PORTAL-40 ). It also never reads the member's L1CrossDomainMessenger ( L1xDM-70 ) or L1


StandardBridge ( L1SB-30 and L1SB-40 ). Two of these gaps have concrete consequences after
the same kind of reinitialization error:


1. A portal whose systemConfig points to another member's SystemConfig selects that

member's output root, even though both SystemConfig contracts still name their own portals. One withdrawal then finalizes through both portals, as with a duplicated chain ID.


2. L1CrossDomainMessenger.paused() returns systemConfig.paused() . A messenger that points

to a SystemConfig outside the set does not observe a local pause of the shared lockbox. While


Cantina Managed 16 November 16, 2026


the Guardian holds that pause, anyone can replay a previously failed message through that
messenger.


**Recommendation:** Add the expected L2 chain ID of every member to MigrationValidationInput
and require callers to source it independently of the migrated state, for example from the chain's registry entry. In assertValidPerChainMigration(), report an error when a member's l2ChainId() is
zero or differs from its expected value. Also report an error when the live IDs are not strictly ascending
in the order of chainSystemConfigs, which is the order the migrator enforces.


In the same function, also require portal.systemConfig() and messenger.systemConfig() to equal

the member's SystemConfig . Require both bridge messenger getters to equal SystemConfig.l1Cross


DomainMessenger() . These are the existing StandardValidator assertions applied to contracts that
migration does not replace.


**OP Labs:** Acknowledged. This is a gap only in the migration validator, and no supported flow can reach
it: migrate already rejects zero, duplicate and unsorted chain IDs and keeps the live value, and the
chain ID cannot change afterwards except through a manual, privileged reinitialization, which is not a
supported path.


**Cantina Managed:** Acknowledged.


**3.1.19** **Migration accepts placeholder or future anchors**


**Severity:** Low Risk.


**Context:** [OPContractsManagerMigrationValidator.sol#L678-L686,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L678-L686) [OPContractsManagerMigra-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L153-L158)
[tor.sol#L153-L158.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L153-L158)


**Description:** Every game on the shared factory starts from the anchor that migrate() installs in

the shared AnchorStateRegistry . A permissionless SUPER_CANNON_KONA game copies that anchor
into its starting proposal. The standard challenger plays the game only when the starting root equals
the super root that its supernode returns for the same timestamp. Both registered game types also
reject a proposal whose timestamp is not greater than the current anchor. The starting anchor must
therefore be the real super root at a past timestamp.


OPContractsManagerMigrator.migrate() only rejects a zero root or a sequence at type(uint64).


max . assertValidAnchorStateIntent() in the migration validator only compares the installed root,
sequence and respected type with the values in the validation input, which come from the same
migration plan. Neither control rejects two values that are invalid on their face:


1. Constants.PLACEHOLDER_STARTING_ANCHOR_ROOT ( 0xdead00...00 ) is the anchor that op-dep


loyer installs by default for permissioned chains. The MigrateInterop() generator in op-c


hain-ops pairs it with SUPER_CANNON_KONA for super game testing. OPContractsManagerV2
rejects this placeholder when an initial deployment enables a permissionless game, but migration
accepts it. Every type 9 game then starts from the placeholder, so the challenger reports

ErrInvalidPrestate and does not create a player. Any account can create a respected game

with an arbitrary super root. Without a counter, the game resolves DEFENDER_WINS and satisfies


isGameClaimValid() after the finality delay. Its output roots can then support withdrawal
proofs that release ETH from the shared lockbox for withdrawals that never occurred on L2.


2. The anchor sequence is a Unix timestamp. A value entered in milliseconds, such as 1_800_000_


000_000 instead of 1_800_000_000, stays far below the type(uint64).max bound. Proposals

at current timestamps then revert with BadExtraData for type 5 and UnexpectedRootClaim
for type 9. No new output can support withdrawal proofs for any member until governance
repairs the registry.


Both states require the shared ProxyAdmin owner to sign a migration plan containing the wrong
value. The runbook asks a second person to recompute the anchor before signing because nothing
onchain can confirm that a root is correct. The v9 release task also rejects a future anchor before
execution. Direct calls to migrate() and integrations that do not apply those checks still reach
these states. The validator that runs after migration reports neither of them.


Cantina Managed 17 November 16, 2026


**Recommendation:** Before migrate() performs any write, revert when the starting root equals


PLACEHOLDER_STARTING_ANCHOR_ROOT while a permissionless game type is registered and revert when

the starting sequence is greater than block.timestamp . Apply the same two checks in assertValid


AnchorStateIntent() and read getAnchorRoot() there as well, so that matching the plan cannot
produce a clean result for either value.


**OP** **Labs:** Acknowledged. The anchor state can never be fully validated onchain. The only way to
prevent an incorrect anchor state from being set is off-chain validation, which is already included in
the processes and systems for calling migrate .


**Cantina Managed:** Acknowledged.


**3.2** **Informational**


**3.2.1** **deleteProvenWithdrawal** **leaves** **proofSubmitters** **stale**


**Severity:** Informational.


**Context:** [OptimismPortal2.sol#L719-L728.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/OptimismPortal2.sol#L719-L728)


**Description:** OptimismPortal2.deleteProvenWithdrawal removes provenWithdrawals[hash][subm


itter] when the associated dispute game resolved CHALLENGER_WINS or is blacklisted in the portal's

current anchorStateRegistry .


It does not modify proofSubmitters[hash], the array appended to by proveWithdrawal


Transaction and exposed through numProofSubmitters for off-chain enumeration of candidate
proofs.


After a deletion, proofSubmitters[hash] contains an address with no corresponding proof. Off-chain

finalizers that enumerate the array and call checkWithdrawal receive OptimismPortal_Unproven

for that entry rather than OptimismPortal_InvalidRootClaim .


If the same submitter re-proves, a duplicate entry is appended. Additionally, because the blacklist
check reads the portal's current registry, after migrateToSharedDisputeGame a proof against a game

blacklisted in the chain's previous registry is deletable only if that game also resolved CHALLENGER_


WINS . No funds are affected.


**Recommendation:** Remove the submitter from proofSubmitters[hash] on deletion, or document
that the array is append-only and may reference submitters without a live proof. Consider treating

!anchorStateRegistry.isGameRegistered(game) as an additional permanent invalidation condition,

since a game absent from the portal's current factory cannot satisfy isGameProper .


**OP Labs:** Proofs team already acknowledged this. “The deleteProvenWithdrawal finding is how it was
deliberately designed and our monitoring is set up to expect that behaviour.Allowing deletion of
withdrawals that are not registered games probably makes sense but isn't an issue.”.


**Cantina Managed:** Acknowledged.


**3.2.2** **MigrationValidator balance assertions can be failed by anyone**


**Severity:** Informational.


**Context:** [OPContractsManagerMigrationValidator.sol#L559,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L559) [OPContractsManagerMigrationValida-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L565-L567)
[tor.sol#L565-L567.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L565-L567)


**Description:** OPContractsManagerMigrationValidator.assertRetiredContractsClean requires a


ddress(portal).balance == 0 ( MIG-CHAIN-i-150 ) and, where a legacy lockbox exists, address


(legacyLockbox).balance == 0 ( MIG-CHAIN-i-160 ). OptimismPortal2.donateETH ( Optimism


Portal2.sol:382 ) is a public payable function with no access control.


Any account can transfer ETH to a migrated portal after migrate completes, causing


MIG-CHAIN-i-150 to fail. When the validator is invoked with _allowFailure = false as part of


Cantina Managed 18 November 16, 2026


the post-migration transaction, this blocks verification until the ProxyAdmin owner sweeps the

balance with OptimismPortal2.migrateLiquidity .


**Recommendation:** Remove the strict equality or replace it with an upper bound that tolerates dust.
OPContractsManagerStandardValidator does not assert portal balance; aligning the migration validator with it is sufficient.


**OP Labs:** The validation is not part of the transaction, so the issue only affects a later standalone
re-run, and even then nothing is blocked: the PAO sweeps the dust with one migrateLiquidity call and
the check passes.


Having the validator revert due to the existence of dust is part of the design, as it should be treated
as an anomaly from a donation of ETH.


Additionally, it does not change the fact that the migration succeeded.


**Cantina Managed:** Acknowledged.


**3.2.3** **clearedGameTypes** **omits several registrable game types**


**Severity:** Informational.


**Context:** [Types.sol#L101-L110.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/dispute/lib/Types.sol#L101-L110)


**Description:** OPContractsManagerMigrator._migratePortal clears the game implementations on

each chain's pre-migration DisputeGameFactory for the types returned by GameTypes.cleared


GameTypes ( Types.sol:101-110 ): CANNON, PERMISSIONED_CANNON, CANNON_KONA, SUPER_CANNON,


SUPER_PERMISSIONED, SUPER_CANNON_KONA and ZK_DISPUTE_GAME . ASTERISC, ASTERISC_KONA,


OP_SUCCINCT, SUPER_ASTERISC_KONA, FAST, ALPHABET and KAILUA are defined in GameTypes
but not cleared.


OPContractsManagerMigrationValidator.assertLegacyGamesCleared checks the same list.


**Recommendation:** Extend clearedGameTypes to every type defined in GameTypes, or document
the rationale for the omitted types in the function's comment.


**OP Labs:** These are the same games that also the OPCM checks and cover the games that are supported.


**Cantina Managed:** Acknowledged.


**3.2.4** **Stale documentation**


**Severity:** Informational.


**Context:** [OptimismPortal2.sol#L125-L129, GasConstants.sol#L23-L25.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/OptimismPortal2.sol#L125-L129)


**Description:** Two NatSpec comments are inconsistent with the implementation.


   - The comment on OptimismPortal2.ethLockbox states that the value cannot be set in storage

and is populated only for chains upgraded through v4.0.0; initialize sets it and _assert


ValidLockboxState rejects a zero value.


   - The comment on L1_RELAY_CONSTANT_OVERHEAD states that it was set empirically for preGlamsterdam L1, whereas the adjacent constants cite Glamsterdam measurements.


**Recommendation:** Update the outdated documentation mentioned above.


**OP Labs:** [Two NatSpec comments described behaviour that no longer existed. Fixed in commit 378ee24](https://github.com/ethereum-optimism/optimism/commit/378ee24c9c)
[and commit 49ad51a:](https://github.com/ethereum-optimism/optimism/commit/49ad51a)


OptimismPortal2.ethLockbox now states that it is set by initialize when given a nonzero lockbox

and by migrateToSharedDisputeGame, and must be nonzero while the lockbox feature is enabled.


Cantina Managed 19 November 16, 2026


GasConstants.L1_RELAY_CONSTANT_OVERHEAD now says it was set empirically before Glamsterdam,

and that the Amsterdam measurement under RELAY_CALL_OVERHEAD shows its slack also absorbs
EIP-8037 state gas for value sent to a new account.


**Cantina Managed:** Verified fix.


**3.2.5** **Migration validator omits legacy checks**


**Severity:** Informational.


**Context:** [OPContractsManagerMigrationValidator.sol#L622-L660.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L622-L660)


**Description:** Migration leaves each chain's former DelayedWETH and AnchorStateRegistry reach
able because pending bond withdrawals and existing dispute games continue using them. assert


LegacyPauseRouting() verifies the relationship with the ProxyAdmin as well as the shared lockbox
and dispute game factory relationships. It does not query either proxy's implementation or compare

delay() and disputeGameFinalityDelaySeconds() with independently supplied expectations.


The standard migrator installs the release implementations from its contracts container. Reaching a
different implementation therefore requires the trusted ProxyAdmin owner to perform an additional

upgrade outside migrate() . That owner already has authority to replace critical contract logic, so
the missing assertions do not provide a new capability or an independent attack path.


If an authorized governance batch accidentally performs such an additional upgrade before validation,
the validator can still return an empty result. A release shaped implementation with a zero delay can
make an existing bond withdrawal mature early or make an existing resolved game final immediately.
The omitted checks are therefore useful as a defense in depth safeguard against an operational
configuration mistake.


**Recommendation:** Extend MigrationValidationInput with independently sourced expected im
plementations and configured delays for each legacy DelayedWETH and AnchorStateRegistry .

Compare each proxy's implementation through its chain ProxyAdmin and require both delay getters
to match those expectations before returning a clean result.


**OP Labs:** Acknowledged. The scenario assumes unrealistic operational handling: batching together
two unrelated operations, a migration and a legacy proxy upgrade.


**Cantina Managed:** Acknowledged.


**3.2.6** **Retired game types fail late in migration**


**Severity:** Informational.


**Context:** [Types.sol#L113-L116,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/dispute/lib/Types.sol#L113-L116) [OPContractsManagerMigrator.sol#L375-L417,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L375-L417) [OPContractsMan-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerUtils.sol#L420-L436)
[agerUtils.sol#L420-L436.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerUtils.sol#L420-L436)


**Description:** Migration is meant to reject a dispute game configuration that it cannot install before it mutates the member chains. _assertValidDisputeGameConfig() instead accepts every type

for which GameTypes.isSuperGame() returns true. That set includes the retired SUPER_CANNON and

unsupported SUPER_ASTERISC_KONA types.


After the migrator deploys and initializes the shared proxies and processes every member chain, it
asks OPContractsManagerUtils.getGameImpl() to install each supplied game. The utility supports


SUPER_PERMISSIONED and SUPER_CANNON_KONA as well as the feature gated ZK type, but it reverts

with OPContractsManagerUtils_UnsupportedGameType for types 4 and 7. An authorized migration
containing either type therefore passes the migrator's validation and fails only during final game
setup. The revert rolls back all state changes, but the operator pays for the late failure and must
reschedule the one time migration with corrected input.


Cantina Managed 20 November 16, 2026


**Recommendation:** Replace the broad GameTypes.isSuperGame() condition with an exact allowlist

that matches the game types supported by getGameImpl() and makeGameArgs() for the enabled

feature set. Reject retired or unsupported super game types with OPContractsManagerMigrator_


InvalidGameType before deploying or upgrading any contract.


**OP Labs:** Acknowledged. isSuperGame deliberately leaves out legacy games, and the ops task only
allows types 5 and 9.


**Cantina Managed:** Acknowledged.


**3.2.7** **Portal patch version masks bytecode changes**


**Severity:** Informational.


**Context:** [OptimismPortal2.sol#L259-L262.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/OptimismPortal2.sol#L259-L262)


**Description:** The contract versioning policy reserves patch releases for changes that do not modify
contract bytecode. Changes that modify bytecode without breaking the interface require a minor
release.


SafeCall is inlined into OptimismPortal2 . The new account gas constant and the updated call


WithMinGas() path therefore change the portal bytecode and its withdrawal behavior. The accompa
nying semver lock entry records new init code and source code hashes. However, OptimismPortal2.


version() only changes from 6.0.0 to 6.0.1 .


Consequently, the contract version classifies a behavioral bytecode change as a patch release despite
the documented meaning of that version component. Release metadata and operator review based
on the contract version can therefore misclassify this portal implementation change.


**Recommendation:** Change the OptimismPortal2 version to 6.1.0 and regenerate semver-lock.


json from the resulting build artifacts.


**OP Labs:** [commit 378ee24c9c moves OptimismPortal2 to 6.1.0 and regenerates semver-lock.json, so](https://github.com/ethereum-optimism/optimism/commit/378ee24c9c)
the OPCM upgrade path sees a new implementation rather than a masked one.


**Cantina Managed:** Verified fix.


**3.2.8** **SafeCall** **invariant silently discards failures**


**Severity:** Informational.


**Context:** [SafeCall.t.sol#L96-L100, SafeCall.t.sol#L103-L109.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/test/invariants/SafeCall.t.sol#L96-L100)


**Description:** The success invariant is intended to show that callWithMinGas() forwards at least


minGas whenever the actor supplies its adequate gas budget. SafeCaller_Actor.performSafeCall


MinGas() still calculates that budget as (minGas - 64) / 63 + 40_000 + 1_000 . The production

helper now reserves an additional NEW_ACCOUNT_STATE_GAS when a positive value call targets an
address with no code or balance. For such an address, the actor can label a budget sufficient even
though the wrapper correctly reverts before reaching the target.


The actor installs vm.expectCallMinGas() before making the wrapper call. When the wrapper reverts,
the expected child call does not occur and Foundry reverts the complete handler action. This rollback
also restores numCalls even though the actor increments it after the unsuccessful wrapper call.

The invariant runner discards the reverted action, so invariant_callWithMinGas_alwaysForwardsMin


Gas_succeeds() continues to observe zero failed calls. Consequently, the invariant can pass while
inputs that exercise the new empty account reserve are rejected before the minimum gas property is
evaluated.


Cantina Managed 21 November 16, 2026


**Recommendation:** Calculate the success actor's lower gas bound with the same empty account
condition and include NEW_ACCOUNT_STATE_GAS when it applies. Replace vm.expectCallMinGas()
with a target that records the gas observed in its own call frame so a rejected wrapper call can be
recorded without reverting and rolling back the handler action.


**OP Labs:** Acknowledged.


**Cantina Managed:** Acknowledged.


**3.2.9** **Large sets cannot complete migration**


**Severity:** Informational.


**Context:** [OPContractsManagerMigrator.sol#L120-L126, OPContractsManagerMigrator.sol#L273-L280,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L120-L126)
[OPContractsManagerMigrator.sol#L295-L335.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L295-L335)


**Description:** The migrate() function merges N independent pre interop chains into one shared

dispute system in a single transaction. It does not support partial migration. _validateChainSystem


Configs() also rejects every chain whose INTEROP feature is already enabled. A set therefore cannot
be extended after it has been migrated.


_validateChainSystemConfigs() places no limit on the number of members. For every member,


migrate() performs three implementation updates. The portal update also moves the portal and

legacy lockbox liquidity into the shared ETHLockbox, clears seven legacy game types and connects

the portal to the shared lockbox and AnchorStateRegistry . Execution gas grows by about 661,000
for each member.


With the optimizer settings that OPCM is built with and under the Amsterdam gas schedule, a migration
of standard members that share one ProxyAdmin owner and hold some live state (portal and lockbox
ETH, a pending withdrawal proof, a pending WETH withdrawal and an active legacy game) uses the
following execution gas:


<mark>Members</mark> <mark>Execution gas</mark>


<mark>2</mark> <mark>2,510,109</mark>
<mark>20</mark> <mark>14,391,262</mark>
<mark>23</mark> <mark>16,375,450</mark>
<mark>24</mark> <mark>17,037,098</mark>


EIP-7825 caps execution gas at 16,777,216. EIP-8037 state gas is outside this cap. A set of 23 members
fits with about 400,000 gas left for intrinsic gas and the Safe execution that wraps the call. A set of
24 or more members exceeds the cap, so migrate() cannot complete and the transaction reverts
without changing state or moving funds. Because a migrated subset cannot be migrated again, such
a set also cannot be merged in smaller steps and would need new migration code.


No documented plan reaches this limit. The current runbook merges two chains. In addition, migrate


() is only available when OPCM is deployed with the OPTIMISM_PORTAL_INTEROP dev feature. Its
NatSpec describes it as a temporary function that will likely be removed once interop support moves
into OPCM.


**Recommendation:** Document in the migrate() NatSpec and in the merge runbook that one migration supports about 23 standard members under the EIP-7825 cap and that a migrated set cannot be
extended later. If a future interop set needs more members, replace the single transaction loop with a
staged migration that prepares members in separate transactions and activates the shared contracts
only after every member is ready.


**OP Labs:** Acknowledged. Only two chains, OP and Unichain, will be migrated.


**Cantina Managed:** Acknowledged.


Cantina Managed 22 November 16, 2026


**3.2.10** **A manually admitted interop member can reuse an existing L2 chain ID and double-finalize a**
**withdrawal**


**Severity:** Informational.


**Context:** [ETHLockbox.sol#L220.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/ETHLockbox.sol#L220)


**Description:** Super-root games expose one output root per L2 chain ID, and OptimismPortal2.


proveWithdrawalTransaction selects it by systemConfig.l2ChainId() . Replay protection ( proven


Withdrawals, finalizedWithdrawals ) is per portal. Two portals authorized on the same ETHLockbox
with the same chain ID can therefore each prove and finalize the same withdrawal, paying it twice
from pooled custody.


OPContractsManagerMigrator rejects zero and duplicate chain IDs, but only within one migrate


() call. A later member can only be admitted manually by the ProxyAdmin owner via set


Feature(INTEROP), ETHLockbox.authorizePortal, and migrateToSharedDisputeGame, none of
which checks the chain ID against the set.


The precondition is an admin error or compromise, and the owner already has more direct ways to
drain the lockbox. Once admitted, the double finalization is permissionless and the loss falls on every
chain in the set.


**Recommendation:** Enforce uniqueness where portals join shared custody. In ETHLockbox._authorize


Portal, read l2ChainId() from the portal's SystemConfig (already loaded for the Superchain


Config check), reject zero, and keep a chain-ID-to-portal mapping that rejects a second portal for
the same ID. This extends the migrator's invariant to the lifetime of the set at low cost.


**OP Labs:** Acknowledged.


**Cantina Managed:** Acknowledged.


**3.2.11** **A far-future permissioned super-root game can become a permanent anchor that blacklisting**
**cannot undo**


**Severity:** Informational.


**Context:** (No context files were provided by the reviewer).


**Description:** SuperPermissionedDisputeGame.initialize and SuperFaultDisputeGame.initializ


e only require l2SequenceNumber() to exceed the current anchor.


Neither bounds it against block.timestamp, even though a super-root timestamp is an L2 block
timestamp and can never be in the future. A permissioned game at a far-future timestamp resolves

DEFENDER_WINS at creation, and if it were ever anchored, every later game would revert and blacklisting

would not undo it, since getAnchorRoot ignores the blacklist.


This is unreachable under the trust model: the guardian has the full finality delay to blacklist, and

op-dispute-mon flags the game as an invalid proposal because no super root exists at that timestamp.

The migrator and OPCMv2 already reject admin-supplied starting anchors at >= type(uint64).max,
so proposer input is the only path without a bound.


**Recommendation:** Revert in both super games' initialize when l2SequenceNumber() >= block.


timestamp . This makes the invariant explicit at no cost and removes the class rather than relying on
the guardian window.


**OP Labs:** Acknowledged, this is accepted within the permissioned dispute model as it would require
the proposer to submit an invalid proposal and the guardian must miss the intervention.


**Cantina Managed:** Acknowledged.


Cantina Managed 23 November 16, 2026


**3.2.12** **A full-width batcher hash blocks OPCM upgrades**


**Severity:** Informational.


**Context:** [SystemConfig.sol#L357.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/SystemConfig.sol#L357)


**Description:** SystemConfig.setBatcherHash(bytes32) stores any 256-bit word, although the field

is documented as a zero-padded address and both the address overload and op-node enforce that
format.


OPContractsManagerV2._loadFullConfig ABI-decodes batcherHash() as address, which reverts
on non-zero upper bits.


A SystemConfig owner (the chain operator) who stores such a value therefore makes every upgrade


() call by the ProxyAdmin owner revert. No overrides.cfg.batcher instruction is permitted, so

the PAO's only repair is a separate StorageSetter task, and a multi-chain upgrade bundle containing
the chain fails as a whole.


The bad value has no operational cost: op-node discards the malformed update and keeps the old
batcher, so the chain runs normally and the problem surfaces only at upgrade time. The realistic
trigger is an operator tooling mistake.


**Recommendation:** Revert in setBatcherHash(bytes32) when uint256(_batcherHash) >> 160 !=


0, matching op-node. Optionally decode the field as bytes32 in _loadFullConfig and convert
with a named error so a future format change fails clearly.


**OP** **Labs:** Acknowledged, this is a trusted operator mistake that should not happen and it doesnt
produce any issues other than the upgrade failing and the owner can undo this if needed.


**Cantina Managed:** Acknowledged.


**3.2.13** **Renouncing** **SystemConfig** **ownership blocks OPCM upgrades**


**Severity:** Informational.


**Context:** [SystemConfig.sol#L24.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/SystemConfig.sol#L24)


**Description:** SystemConfig inherits OpenZeppelin's public renounceOwnership, which sets the

owner to address(0) .


OPContractsManagerV2.upgrade() and OPContractsManagerMigrator.migrate() both read the live


owner() and pass it to SystemConfig.initialize, which calls transferOwnership(_owner) and
reverts on zero.


A SystemConfig owner (the chain operator) who renounces therefore makes every upgrade and

migration of that chain revert. overrides.cfg.systemConfigOwner is loaded but not a permitted

instruction, so the ProxyAdmin owner's only repair is a separate StorageSetter task to restore the
owner slot before re-running the upgrade.


The trigger is self-destructive, since renouncing also removes the operator's ability to rotate the
batcher or signer, so the realistic case is a mistaken call rather than a veto. This is the same pattern as
the batcher-hash finding: a state reachable through SystemConfig's public API that the canonical
upgrade path cannot preserve.


**Recommendation:** Override renounceOwnership in SystemConfig to revert. Optionally permit


overrides.cfg.systemConfigOwner so the PAO can correct the owner within the upgrade transaction.


**OP Labs:** Acknowledged, this is an operator mistake that should not happen and in the PAO can recover
the owner if needed.


**Cantina Managed:** Acknowledged.


Cantina Managed 24 November 16, 2026


**3.2.14** **StandardValidator does not report an active lockbox-scoped pause**


**Severity:** Informational.


**Context:** [StandardValidatorUtils.sol#L144.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/opcm/StandardValidatorUtils.sol#L144)


**Description:** As of U21, OptimismPortal2, SystemConfig, AnchorStateRegistry, and Delayed


WETH resolve pause state through ETHLockbox.paused(), which returns SuperchainConfig.isLocal


OrGlobalPaused(address(lockbox)) . A pause on either the global identifier or the chain's lockbox
identifier halts withdrawals.


StandardValidatorUtils.assertValidSuperchainConfig asserts only !paused(address(0)) ( SPR


CFG-10 ). It never checks the lockbox identifier, so a chain under an active, effective scoped pause
validates with an empty error string.


**Recommendation:** In the per-chain lockbox checks, assert !_sysCfg.paused() (equivalently !_


lockbox.paused() ), which reads the same composite as the runtime and subsumes SPRCFG-10. If

pause state is instead considered out of the validator's scope, remove SPRCFG-10 .


**OP Labs:** Acknowledged.


**Cantina Managed:** Acknowledged.


**3.2.15** **The legacy validator overload cannot pass on any standard U21 chain**


**Severity:** Informational.


**Context:** [OPContractsManagerStandardValidator.sol#L893,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/OPContractsManagerStandardValidator.sol#L893) [OPContractsManagerStandardValida-](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/OPContractsManagerStandardValidator.sol#L907)
[tor.sol#L907.](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L1/OPContractsManagerStandardValidator.sol#L907)


**Description:** OPContractsManagerStandardValidator keeps validate and validateWithOverrid


es overloads that accept the legacy ValidationInput with a single absolutePrestate .


The adapter _toValidationInputDev copies that value into cannonPrestate and sets cannonKona


Prestate to zero. Both validation branches always assert the Kona game, so the legacy overload

reports CKDG-40 or SCKDG-40 on every otherwise-valid chain, or CKDG-10 if no Kona game is regis
tered, and reverts when allowFailure is false .


**Recommendation:** Remove the legacy overloads as a flagged breaking change, or make the adapter
revert with a descriptive error rather than substituting a zero prestate. Update op-deployer to

always send ValidationInputDev .


**OP Labs:** Acknowledged. The old overload is not being used, op-deployer uses the new interface so
this is not reachable, we might want to remove this as a follow up cleanup in the future though.


**Cantina Managed:** Acknowledged.


Cantina Managed 25 November 16, 2026


