# Security Review

## Cantina Managed OPTIMISM: UPGRADE 22

#### Cantina Managed review by: Alireza Arjmand, Lead Security Researcher R0bert, Lead Security Researcher

### November 26, 2026


#### **Contents**

**1** **Introduction** **2**
1.1 About Cantina . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
1.2 Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
1.3 Risk assessment . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
1.3.1 Severity Classification . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2


**2** **Security Review Summary** **3**
2.1 Scope . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3
2.2 Overview . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4
2.3 Trust assumptions . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
2.4 Cantina Managed Team Statement . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5


**3** **Findings** **6**
3.1 Low Risk . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6
3.1.1 Migration validator misses portal delay . . . . . . . . . . . . . . . . . . . . . . . . . . . 6
3.1.2 Migration validator ignores ZK dispute games . . . . . . . . . . . . . . . . . . . . . . . 6
3.1.3 Portal blocks withdrawals to L1StandardBridge . . . . . . . . . . . . . . . . . . . . . 7
3.1.4 Stale pause syncs apply after Lagoon activation . . . . . . . . . . . . . . . . . . . . . 7
3.1.5 Older OPCM run on one interop-set member rewrites the shared
DisputeGameFactory for every member . . . . . . . . . . . . . . . . . . . . . . . . . . 8
3.2 Informational . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9
3.2.1 Bridge hook stubs claim access control they lack . . . . . . . . . . . . . . . . . . . . . 9
3.2.2 Expiry period has no enforced lower bound . . . . . . . . . . . . . . . . . . . . . . . . . 9
3.2.3 L2 gas check buffer omits a cold storage read . . . . . . . . . . . . . . . . . . . . . . . 10
3.2.4 L2DevFeatureFlags NatSpec names a removed reader . . . . . . . . . . . . . . . . . 10
3.2.5 Document Sepolia fork selectors . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11
3.2.6 ZK game windows allow any positive duration . . . . . . . . . . . . . . . . . . . . . . . 11
3.2.7 Interop deploys on custom gas token chains . . . . . . . . . . . . . . . . . . . . . . . . 12
3.2.8 Code quality improvements in U22 changes . . . . . . . . . . . . . . . . . . . . . . . . 12
3.2.9 Shared incident levers do not reach pre-migration games after migrate . . . . . 14

3.2.10 migrate silently keeps the last of duplicate game configs . . . . . . . . . . . . . . 14

3.2.11 migrate registers game implementations on the shared factory without a zero
or code check . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14
3.2.12 migrate accepts a single-chain interop set . . . . . . . . . . . . . . . . . . . . . . . 15
3.2.13 NatSpec and documentation gaps in the U22 changes . . . . . . . . . . . . . . . . . 15
3.2.14 Out-of-bounds legacy delays fail upgrade() with a generic proxy error . . . . . . 16

3.2.15 L2ContractsManager expiryPeriod() try/catch does not catch a decode failure 16

3.2.16 ExecuteNUTBundle.executeWrapper gives value calls a gas stipend that deposits
do not get . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


**4** **Appendix** **18**
4.1 Known Issues . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18
4.1.1 1. Expiry does not recover every unrelayed message . . . . . . . . . . . . . . . . . . . 18
4.1.2 2. OP Private: nothing keeps a private chain's gas limit at or above the deposit gas 19
4.1.3 3. The migration validator does not check a ZK dispute game . . . . . . . . . . . . . 19
4.1.4 4. The StandardValidator only sanity-checks the ZK game's durations and challenger bond . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19
4.1.5 5. Expiry is safe only while the expiry period exceeds the message window . . . . 19
4.1.6 6. The ETHLiquidity pause copy can go stale . . . . . . . . . . . . . . . . . . . . . . . . 20
4.1.7 7. CrossL2Inbox detects access-list entries by measuring gas . . . . . . . . . . . . . 20
4.1.8 8. CrossL2Inbox does not record validated identifiers . . . . . . . . . . . . . . . . . . 20
4.1.9 9. Lagoon activation is not atomic . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20
4.1.10 10. ETHLiquidity balance limits . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21
4.1.11 11. Documented upgrade constraints . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21
4.1.12 12. TODOs that point at follow-up trackers . . . . . . . . . . . . . . . . . . . . . . . . . 21


Cantina Managed 1 November 26, 2026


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


Cantina Managed 2 November 26, 2026


#### **2 Security Review Summary**

Optimism is a fast, stable, and scalable L2 blockchain built by Ethereum developers, for Ethereum
developers. Built as a minimal extension to existing Ethereum software, Optimism's EVM-equivalent
architecture scales your Ethereum apps without surprises. If it works on Ethereum, it works on Optimism
at a fraction of the cost.


[From Nov 5th to Nov 16th the Cantina team conducted a review of optimism on commit hash a0938e6c.](https://github.com/ethereum-optimism/optimism)
The team identified a total of **21** issues:


**Issues Found**


**<u>Severity</u>** **<u>Count</u>** **<u>Fixed</u>** **<u>Acknowledged</u>**

<u>Critical Risk</u> <u>0</u> <u>0</u> <u>0</u>

<u>High Risk</u> <u>0</u> <u>0</u> <u>0</u>

<u>Medium Risk</u> <u>0</u> <u>0</u> <u>0</u>

<u>Low Risk</u> <u>5</u> <u>1</u> <u>4</u>

<u>Gas Optimizations</u> <u>0</u> <u>0</u> <u>0</u>

<u>Informational</u> <u>16</u> <u>5</u> <u>11</u>

**<u>Total</u>** **<u>21</u>** **<u>6</u>** **<u>15</u>**


**2.1** **Scope**


[The security review had the following components in scope for optimism on commit hash a0938e6c:](https://github.com/ethereum-optimism/optimism)


├── op-core
│ └── nuts
│ ├── bundles.go
│ ├── fork_lock.toml
│ ├── lock.go
│ └── state
│ └── state.go
└── packages

└── contracts-bedrock

├── scripts
│ ├── libraries
│ │ └── UpgradeUtils.sol
│ └── upgrade
│ ├── ExecuteNUTBundle.s.sol
│ └── GenerateNUTBundle.s.sol
└── src

├── dispute
│ ├── AnchorStateRegistry.sol
│ ├── DelayedWETH.sol
│ └── SuperFaultDisputeGame.sol
├── L1
│ ├── L1CrossDomainMessenger.sol
│ ├── L1StandardBridge.sol
│ ├── OPContractsManagerStandardValidator.sol
│ ├── OptimismPortal2.sol
│ ├── SystemConfig.sol
│ └── opcm
│ ├── OPContractsManagerMigrationValidator.sol
│ ├── OPContractsManagerMigrator.sol
│ ├── OPContractsManagerV2.sol
│ └── StandardValidatorUtils.sol
├── L2
│ ├── BaseFeeVault.sol


Cantina Managed 3 November 26, 2026


│ ├── ChainConfig.sol
│ ├── CrossL2Inbox.sol
│ ├── ETHLiquidity.sol
│ ├── FeeVault.sol
│ ├── L1FeeVault.sol
│ ├── L2ContractsManager.sol
│ ├── L2DevFeatureFlags.sol
│ ├── L2ERC721Bridge.sol
│ ├── L2ProxyAdmin.sol
│ ├── L2StandardBridge.sol
│ ├── L2ToL2CrossDomainMessenger.sol
│ ├── OperatorFeeVault.sol
│ ├── OptimismMintableERC721.sol
│ ├── OptimismMintableERC721Factory.sol
│ ├── SequencerFeeVault.sol
│ ├── SuperchainETHBridge.sol
│ └── UndeliveredMessageExporter.sol
├── libraries
│ ├── BridgeHookDecoder.sol
│ ├── BridgeHookHashing.sol
│ ├── BridgeHookTypes.sol
│ ├── Constants.sol
│ ├── DevFeatures.sol
│ ├── Features.sol
│ ├── GasPayingToken.sol
│ ├── L2ContractsManagerTypes.sol
│ ├── L2ContractsManagerUtils.sol
│ ├── Predeploys.sol
│ ├── SafeCall.sol
│ └── rlp
│ └── RLPReader.sol
└── universal

├── CrossDomainMessenger.sol
├── ProxyAdmin.sol
├── ProxyAdminOwnedBase.sol
└── SafeSend.sol


**2.2** **Overview**


U22 ”Lagoon” turns on interop between OP Stack chains, so chains in the same interop set can send
messages and ETH directly to each other. It also introduces configurable 1-day withdrawals. The
release ships as a new op-contracts version on L1 and as the Lagoon hard fork on L2.


**L1.**


   - **Withdrawal delays.** The three delays that govern withdrawals move from fixed values to bounded,
owner-settable storage: the portal's proof maturity, the AnchorStateRegistry 's finality delay

and the DelayedWETH bond delay.


   - **Messenger.** L1CrossDomainMessenger can now prove that a cross-chain message expired undelivered, and can copy the L1 pause state to L2.


   - **Bridge hook.** The portal gains a hook surface that stays inert in this release.


   - **Migration.** OPCM.migrate merges standalone chains into an interop set with one shared E


THLockbox, AnchorStateRegistry, DisputeGameFactory and DelayedWETH . U22 is its first
production run.


**L2.**


   - **Activation.** Lagoon activates through a NUT bundle, which upgrades the predeploys through
the rewritten L2ContractsManager . On chains in a multi-chain dependency set, the consensus

client also enables interop and funds ETHLiquidity .


Cantina Managed 4 November 26, 2026


   - **Interop features.** New are message expiry with ETH refunds, a mirrored pause for ETHLiquidity,

and a CrossL2Inbox rule that rejects deposits.


   - **Other changes.** The L2 messenger's relay gas budgets change (the L2 side of the Glamsterdam
defense), the ERC-721 interface IDs are fixed, and FeeVault.setWithdrawalRoute is added.


**2.3** **Trust assumptions**


The review assumes the parties below behave as described. Issues that require one of these assumptions to fail are out of scope, unless the standard tooling (OPCM, L2ContractsManager, the NUT
bundle or the validators) creates the faulty state or fails to detect it.


**Trusted.** The L1 and L2 ProxyAdmin owners control upgrades, OPCM.migrate, game implementations, bonds and the withdrawal delays. The Guardian can pause, blacklist or retire games, and set
the respected game type. The SystemConfig owner sets each chain's parameters. All of them are
assumed to act honestly and follow OP Labs' runbooks.


**Semi-trusted.** Sequencers can order transactions and choose timestamps within the allowed drift,
but cannot get an invalid state past the proof system. Chains in an interop set share one ETHLockbox
and one proof system, so each member trusts the others. Membership is a governance decision.


**Untrusted.** Users, relayers, message targets, and callers of permissionless functions.


**Off-chain.** The consensus and interop clients, proposers, challengers and the FMA monitoring are
assumed to follow the specification. This includes adding the Lagoon activation deposits and enforcing
the 7-day message window.


**Not exercised.** The bridge hook stays unset and the OP Private setters are unused. ZK proving was
audited separately.


**2.4** **Cantina Managed Team Statement**


We found no critical or high severity issues in the U22 scope. The reported findings either need a
trusted operator's action or are hardening and documentation points, and none lets an unprivileged
party take funds. The interop, 1-day-withdrawal and activation paths behave as intended, and we
consider U22 ready to ship once the reported items are fixed or acknowledged.


We thank the Optimism team for their support throughout the review, especially their detailed documentation and quick, thorough answers to our questions.


Cantina Managed 5 November 26, 2026


#### **3 Findings**

**3.1** **Low Risk**


**3.1.1** **Migration validator misses portal delay**


**Severity:** Low Risk.


**Context:** [OPContractsManagerMigrationValidator.sol#L488-L529.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L488-L529)


**Description:** validateMigratedChain() delegates the validation of every migrated chain to


OPContractsManagerMigrationValidator . Its per chain loop checks each portal's shared registry

and lockbox but never reads proofMaturityDelaySeconds() . The ordinary validator checks that the

live delay is between 86,400 and 604,800 seconds, but validateMigratedChain() does not call that
check.


After an authorized configuration or proxy change leaves a migrated portal with a zero delay, the
migration validator returns no error even though checkWithdrawal() then rejects every withdrawal
proof on that chain. It also accepts a delay above the standard maximum, which extends the wait
for withdrawals without reporting the nonstandard state. The supported migrate() path initializes
portals with bounded delays, so this affects validation of a chain that becomes misconfigured after
migration.


**Recommendation:** In assertValidPerChainMigration(), check each portal's live proofMaturity


DelaySeconds() against the same inclusive 86,400 to 604,800 second range as PORTAL-100 and
report a chain indexed error when it falls outside that range.


**OP Labs:** Acknowledged. migrate keeps each portal's existing delay, which is always within bounds
because the bounds are checked when it is set. Only a non-standard upgrade by the ProxyAdmin
owner that changes the implementation and its bounds could break this, which the validator would
catch, and that is not a supported path.


**Cantina Managed:** Acknowledged. We agree that a supported upgrade can't leave the delay out of
bounds.


**3.1.2** **Migration validator ignores ZK dispute games**


**Severity:** Low Risk.


**Context:** [OPContractsManagerMigrationValidator.sol#L209-L231, OPContractsManagerMigrationValida-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L209-L231)
[tor.sol#L302-L307, OPContractsManagerMigrator.sol#L359-L421.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L302-L307)


**Description:** U22 removes the ZK_DISPUTE_GAME dev feature gate from OPContractsManager


Migrator . _assertValidDisputeGameConfig() now accepts a ZK_DISPUTE_GAME config whenever


_isValidZKDisputeGameConfig() passes. _validateDisputeGameConfigs() only requires that the
starting respected game type is among the supplied configs. A migration can therefore register

SUPER_PERMISSIONED with ZK_DISPUTE_GAME and no SUPER_CANNON_KONA . The per chain validator

already reflects this, because DF-60 in StandardValidatorUtils accepts either permissionless
super game.


OPContractsManagerMigrationValidator was not updated. assertValidSharedDGFShape() still re
quires SUPER_CANNON_KONA through MIG-DGF-20 . The only permissionless game it validates is the

one read by assertValidSharedSuperPermissionlessGame(), which looks up SUPER_CANNON_KONA
alone and returns early when it is absent. This has two consequences for the post migration check
that governance relies on:


1. A valid migration that registers only SUPER_PERMISSIONED and ZK_DISPUTE_GAME fails MIG-DGF


-20 and is reported as nonstandard.


2. A migration that registers both permissionless games passes without any check of the ZK game.
The validator does not check the ZK game's implementation or arguments, nor whether it uses
the shared AnchorStateRegistry and DelayedWETH .


Cantina Managed 6 November 26, 2026


**Recommendation:** Mirror DF-60 in assertValidSharedDGFShape() by requiring SUPER_CANNON_


KONA or ZK_DISPUTE_GAME . Validate every registered permissionless super game in the shared fac
tory, including its implementation, its arguments and its binding to the shared AnchorStateRegistry

and DelayedWETH .


**OP** **Labs:** Acknowledged. This is a known issue tracked in Issue 22731, to be addressed after U22.
The validator is simplified for how ZK and interop are deployed in U22: migrate() runs with SUPER_


CANNON_KONA as the respected game type, and the respected game type is switched to ZK_DISPUTE_


GAME later on the shared DisputeGameFactory. A migration that registers ZK_DISPUTE_GAME during


migrate() is not tested or supported yet, but will be in the future.


**Cantina Managed:** Acknowledged. We agree this can wait until a ZK migration is supported.


**3.1.3** **Portal blocks withdrawals to** **L1StandardBridge**


**Severity:** Low Risk.


**Context:** [L1StandardBridge.sol#L159-L161,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/L1StandardBridge.sol#L159-L161) [L1StandardBridge.sol#L259-L264,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/L1StandardBridge.sol#L259-L264) [OptimismPor-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/OptimismPortal2.sol#L481-L483)
[tal2.sol#L481-L483, OptimismPortal2.sol#L677-L679, OptimismPortal2.sol#L1017-L1024.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/OptimismPortal2.sol#L481-L483)


**Description:** OptimismPortal2._isUnsafeTarget() lists the addresses a withdrawal may not call.

Both proveWithdrawalTransaction() and finalizeWithdrawalTransactionExternalProof() re
vert with OptimismPortal_BadTarget when the target is one of them. Before U22 the list held only the

portal and its ETHLockbox . U22 adds the address returned by systemConfig.l1StandardBridge()

with no condition. The bridge hook check that follows it is gated on _isUsingBridgeHook(), but the
bridge check is not.


**if** (_target == **address** ( **this** ) || _target == **address** (ethLockbox)) **return** **true** ;
**if** (_target == **address** (_l1StandardBridge())) **return** **true** ;
**return** _isUsingBridgeHook() && _target == **address** (bridgeHook);


Several L1StandardBridge entry points have no onlyEOA modifier, such as depositETHTo() and


bridgeETHTo() . Before U22 a raw L2ToL1MessagePasser withdrawal could call them with value. The

portal then acted as msg.sender and bridged the ETH back to an L2 recipient. After the upgrade
such a withdrawal can no longer be proven or finalized. This includes withdrawals that were initiated
or proven before the upgrade. The ETH was already burned on L2, so it stays locked in the lockbox
with no way to recover it.


The restriction applies to every chain, including chains that never set a bridge hook. This contradicts
the expectation that the bridge hook feature does nothing while no hook is set. It also protects
nothing in U22, because holdERC20() and restoreERC20() are empty stubs and the bridge grants
the portal no privilege yet.


**Recommendation:** Remove the unconditional L1StandardBridge check from _isUnsafeTarget()

in U22. Add it in the release whose L1StandardBridge first trusts the portal in holdERC20() and


restoreERC20() . Its release notes should state that withdrawals targeting the bridge can no longer
be proven or finalized.


**OP** **Labs:** Fixed in PR [24011](https://github.com/ethereum-optimism/optimism/pull/24011) (develop, commit [3d82d5b](https://github.com/ethereum-optimism/optimism/commit/3d82d5bcfaf67744c5be71cb22344e64d07ba984) ) and PR [24234](https://github.com/ethereum-optimism/optimism/pull/24234) (proposal branch, commit


[a80a36b](https://github.com/ethereum-optimism/optimism/commit/a80a36b5dcec6cd022aac6d60d9059dc5c594050) ). Although an edge case, the L1StandardBridge should only be blocked while a hook is set.


**Cantina** **Managed:** Fix verified. _isUnsafeTarget now blocks the L1StandardBridge only while a
bridge hook is set, so withdrawals to the bridge can be proven and finalized again.


**3.1.4** **Stale pause syncs apply after Lagoon activation**


**Severity:** Low Risk.


**Context:** [L1CrossDomainMessenger.sol#L184-L192,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/L1CrossDomainMessenger.sol#L184-L192) [OPContractsManagerMigrator.sol#L533-L534,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L533-L534)
[ETHLiquidity.sol#L92-L106.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/ETHLiquidity.sol#L92-L106)


Cantina Managed 7 November 26, 2026


**Description:** ETHLiquidity.setPaused() mirrors the chain's L1 pause state. It ignores an up
date whose nonce is not greater than pausedMessageNonce, so a replayed older message cannot

undo a newer one. However, pausedMessageNonce is zero when the Lagoon upgrade installs the


ETHLiquidity implementation. The first update applied after activation can therefore be arbitrarily
old.


L1CrossDomainMessenger.syncETHLiquidityPause() can be called by anyone and only checks the

INTEROP feature of the L1 SystemConfig . OPContractsManagerMigrator.migrate() sets that feature on L1. Nothing ties it to the L2 activation of interop. When a chain is migrated on L1 before its L2
activates interop, every sync in between reaches an ETHLiquidity proxy that has no implementation.

The L2 messenger records each such message in failedMessages . Anyone can replay it later.


1. During that window the guardian pauses the chain and a caller syncs. setPaused(true, n1)
fails on L2.


2. After the unpause another sync sends setPaused(false, n2), which also fails.


3. Lagoon activates. ETHLiquidity starts unpaused with pausedMessageNonce equal to zero.


4. A caller replays the message with nonce n1 . ETHLiquidity becomes paused while L1 is not.


From this point burn() and mint() revert. Consequently the SuperchainETHBridge cannot send,

relay or refund ETH on that chain until someone replays n2 or calls syncETHLiquidityPause() again.
The scenario requires a pause between the L1 migration and the L2 activation.


**Recommendation:** Make the first pause state applied after activation a current one. Have each chain's
Lagoon activation runbook call syncETHLiquidityPause() right after the activation block. A current

update then raises pausedMessageNonce above every message sent before activation. Document in


ETHLiquidity that messages sent before activation stay replayable until that sync lands.


**OP Labs:** Acknowledged. This can only happen if withdrawals are paused between the L1 contracts
upgrade and Lagoon activation on L2. Anyone can resolve it by calling syncETHLiquidityPause again,
and monitoring already checks that the L1 and L2 pause states match, so the contract and operating
procedure are not worth complicating for this corner case.


**Cantina Managed:** Acknowledged. We agree this corner case doesn't justify extra contract complexity.


**3.1.5** **Older OPCM run on one interop-set member rewrites the shared** **DisputeGameFactory** **for every**
**member**


**Severity:** Low Risk.


**Context:** [merge-shared-dispute-game.mdx#L548-L550,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/docs/public-docs/chain-operators/tutorials/merge-shared-dispute-game.mdx#L548-L550) [OPContractsManagerMigrator.sol#L461,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L461)
[OPContractsManagerUtils.sol#L536-L583,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerUtils.sol#L536-L583) [OPContractsManagerV2.sol#L883,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L883) [OPContractsMan-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L1009-L1035)
[agerV2.sol#L1009-L1035.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L1009-L1035)


**Description:** The sequence check runs per chain, against that chain's SystemConfig.lastUsedOPCM .


upgrade() records its OPCM only on the chain it upgrades, and migrate keeps each member's old

value. So after member A takes a hotfix OPCM 10.1, or 10.1 runs migrate, member B still records 10.0. A

routine 10.0 run on B, such as a prestate update or a vkey rotation, passes B's check. _apply then
writes 10.0's game implementations, MIPS VM and SP1 adapter to the shared factory for every member.


Proxies have a downgrade check; factory entries do not. Unless 10.1 also raised the version of one of
the shared proxies, the fix is silently undone across the set, and the 10.0 validator reports nothing.
The client's merge runbook says an older OPCM run fails with OPContractsManagerUtils_Downgrade


NotAllowed, which holds only in that case. No malicious actor is involved: the owner runs the OPCM
that the chain itself records.


**Recommendation:** Make the sequence check set-wide: have upgrade() and migrate record the
running OPCM for the whole set, on every member or on a contract the set shares. Or version-check
factory entries, including the VM and SP1 adapter in their gameArgs . Also correct the runbook.


Cantina Managed 8 November 26, 2026


**OP Labs:** Acknowledged. This needs the owner to run an older OPCM on one member after a newer one
was used on the set, so it is an operator footgun. The runbook already requires upgrading all members
together and running migrate with the same OPCM used for the upgrade. Its DowngradeNotAllowed

[sentence holds only for proxies and is corrected in PR 24319, commit](https://github.com/ethereum-optimism/optimism/pull/24319) [587e30d](https://github.com/ethereum-optimism/optimism/commit/587e30d47187ca001d3d2829fe346113bb213a4c), to say both members
must be upgraded with the same OPCM. A set-wide record or version checks on factory entries would
cost storage or OPCM size to guard a step the runbook already forbids, so there is no code change.


**Cantina Managed:** Acknowledged. The runbook now says both members must be upgraded with the
same OPCM, so the shared factory is only rolled back if an operator goes against it.


**3.2** **Informational**


**3.2.1** **Bridge hook stubs claim access control they lack**


**Severity:** Informational.


**Context:** [L1StandardBridge.sol#L255-L264.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/L1StandardBridge.sol#L255-L264)


**Description:** U22 adds holdERC20() and restoreERC20() to the L1StandardBridge as stubs for
the U23 bridge hook. The NatSpec of both functions says they are ”Only callable by the Portal”. In
fact both are external with empty bodies. They check nothing about the caller, so any account can
call them. Calling them changes no state in U22. Even so, the comment describes an authorization rule
the code does not implement. A later change could fill in a body while relying on that documented
restriction. An integrator could also assume the restriction already holds.


**Recommendation:** Change the NatSpec to state that the functions are unrestricted placeholders
with no effect. Note that the portal restriction arrives with their implementation.


**OP Labs:** Acknowledged, won't fix. A slight error in the NatSpec of these stubs is acceptable.


**Cantina Managed:** Acknowledged. Anyone can call the stubs, but they change no state, so only the
NatSpec is inaccurate.


**3.2.2** **Expiry period has no enforced lower bound**


**Severity:** Informational.


**Context:** [L2ContractsManager.sol#L242-L254,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/L2ContractsManager.sol#L242-L254) [L2ToL2CrossDomainMessenger.sol#L152-L158,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol#L152-L158)
[L2ToL2CrossDomainMessenger.sol#L299-L318.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol#L299-L318)


**Description:** The destination can attest that it had not relayed a message at a given time. The source's
expireMessage() compares that attested time with the send time plus its current expiryPeriod .

Once the message is marked expired, an application can undo the send. SuperchainETHBridge.refund


ETH() is one such path. The period must be at least the destination's executing message window,

which is capped at seven days in op-core/interop/depset/static_depset.go .


initialize() accepts any period from one second through MAX_EXPIRY_PERIOD without enforc
ing that relationship. L2ContractsManager._loadFullConfig() carries any nonzero period into an
upgrade and uses the eight day production value only when the getter reads zero or fails. Standard
deployment tooling sets eight days and rejects shorter overrides for standard intents and chains on
public L1 networks. A chain with a shorter configured period can therefore mark a message expired
while the destination can still relay it.


The risk also reaches messages sent while the period was eight days. The destination can export
an honest early attestation and then relay the message within its execution window. If the source's

ProxyAdmin owner later resets and reinitializes the messenger with a shorter period, expireMessage


() evaluates the old attestation against the new period and can mark the already delivered message


expired. The standard L2ContractsManager upgrade preserves the existing period, so this reduction
requires an authorized reinitialization outside that path. A refund after such an expiry would pay the
sender even though the destination received the message.


Cantina Managed 9 November 26, 2026


**Recommendation:** State in the NatSpec of initialize() and at the carry site in L2Contracts


Manager that expiryPeriod must never be shorter than the executing message expiry window

of any dependency set the chain joins. Require a fresh initialize() with Constants.L2_TO_L2_


MESSAGE_EXPIRY_PERIOD as an explicit step before a chain configured for testing joins a production
cluster.


**OP** **Labs:** Acknowledged. A reinitialization has to be done by the ProxyAdmin owner and requires
replacing the implementation to clear the initialized flag, so it could bypass any check in the contract.
An extra check would only prevent an operator mistake, and the L2ContractsManager and genesis
generation paths already validate the period. A chain configured for testing has no safe path into
a production cluster anyway, even without interop, since test accounts in its genesis may leave its
standard bridges under-collateralized.


**Cantina Managed:** Acknowledged. We agree an on-chain bound would only guard against operator
error here.


**3.2.3** **L2 gas check buffer omits a cold storage read**


**Severity:** Informational.


**Context:** [GasConstants.sol#L69-L78, CrossDomainMessenger.sol#L265-L268, CrossDomainMessen-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/libraries/GasConstants.sol#L69-L78)
[ger.sol#L284-L285.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/universal/CrossDomainMessenger.sol#L284-L285)


**Description:** L2_RELAY_GAS_CHECK_BUFFER is documented as the cost of the work between the has


MinGas() check and the CALL in relayMessage() . The comment lists only the xDomainMsgSender
write, described as warm, plus argument preparation. It sizes the L2 value at 5,000 gas for a 2,900 gas
write.


The window also contains the first read of xDomainMsgSender . The condition evaluates hasMinGas()

first and only then compares xDomainMsgSender with DEFAULT_L2_SENDER . On L2, nothing earlier in


relayMessage() touches slot 204, so this read is a cold SLOAD costing 2,100 gas. Together with the
2,900 gas write and the stack work, the window exceeds the 5,000 gas budget by a few hundred gas.


This does not reduce the gas a target receives today. hasMinGas() also demands a 40,000 gas

allowance plus minGasLimit - 64 / 63 . Both cover the overrun. However, the documented method
for sizing the buffer misses the read. Future measurements that follow the comment will keep sizing
the budget too low.


**Recommendation:** Include the cold SLOAD of xDomainMsgSender in the GasConstants comment

and size L2_RELAY_GAS_CHECK_BUFFER from the measured cost of the whole window.


**OP** **Labs:** Fixed in PR [24012](https://github.com/ethereum-optimism/optimism/pull/24012) (develop, commit [58edae7](https://github.com/ethereum-optimism/optimism/commit/58edae7b494a85b303660c16873ec556be41f644) ) and PR [24233](https://github.com/ethereum-optimism/optimism/pull/24233) (proposal branch, commit


[d6855b7](https://github.com/ethereum-optimism/optimism/commit/d6855b7c7ba191651271e12595b6f40eafa74d37) ).


**Cantina Managed:** Fix verified. The L2 buffer is raised from 5,000 to 7,500 gas, above the measured
5,238 gas of the window including the cold xDomainMsgSender read, and a new test measures the
window on both messengers.


**3.2.4** **L2DevFeatureFlags** **NatSpec names a removed reader**


**Severity:** Informational.


**Context:** [L2ContractsManager.sol#L190-L192, L2DevFeatureFlags.sol#L8-L10.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/L2ContractsManager.sol#L190-L192)


**Description:** The contract NatSpec of L2DevFeatureFlags says the bitmap is ”read by the L2


ContractsManager during upgrades”. That was true at the Karst base. There L2ContractsManager
checked the bitmap to decide whether to activate the interop predeploys. U22 removed that read.

_loadFullConfig() now decides interop activation from the INTEROP feature in L1Block alone.
No L2 contract reads the bitmap any more. The stale comment suggests that a chain can still steer
predeploy upgrades through this predeploy. Operators who rely on it misjudge what controls interop
activation.


Cantina Managed 10 November 26, 2026


**Recommendation:** Update the NatSpec to state that no L2 contract reads the bitmap. Point to the
INTEROP feature in L1Block as the input that controls interop activation.


**OP Labs:** Acknowledged. The comment says nothing about interop, so it is unlikely to mislead. L2ContractsManager has no feature-toggled functionality today, so it doesn't read the flags. When it does
again, it will read them from L2DevFeatureFlags.


**Cantina Managed:** Acknowledged.


**3.2.5** **Document Sepolia fork selectors**


**Severity:** Informational.


**Context:** [contract-dev.md#L452-L455.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/docs/ai/contract-dev.md#L452-L455)


**Description:** The contract development guide says just test-upgrade can fork Sepolia but does

not explain how to select the matching registry network and chain. The fixture defaults FORK_BASE_


CHAIN to mainnet and FORK_OP_CHAIN to op independently of ETH_RPC_URL . A developer who
supplies a Sepolia RPC without changing the base selector loads mainnet registry addresses on a
Sepolia fork, so setup can fail before the intended upgrade test runs.


**Recommendation:** Add a Sepolia command example without credentials that sets FORK_BASE_


CHAIN=sepolia and shows how to set FORK_OP_CHAIN for a nondefault target such as Unichain
Sepolia.


**OP Labs:** [Fixed in PR 24319, commit](https://github.com/ethereum-optimism/optimism/pull/24319) [af44df8](https://github.com/ethereum-optimism/optimism/commit/af44df8257badf267ff669003b591bd7f0318539) .


**Cantina Managed:** Fix verified. contract-dev.md and the prepare-upgrade-env recipe comment

now document FORK_BASE_CHAIN and FORK_OP_CHAIN, and the guide includes a Sepolia example.


**3.2.6** **ZK game windows allow any positive duration**


**Severity:** Informational.


**Context:** [OPContractsManagerUtilsCaller.sol#L70-L83,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerUtilsCaller.sol#L70-L83) [OPContractsManagerStandardValida-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/OPContractsManagerStandardValidator.sol#L1100-L1111)
[tor.sol#L1100-L1111.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/OPContractsManagerStandardValidator.sol#L1100-L1111)


**Description:** OPCM and the standard validator read the ZK game's challenge and prove durations from
the DisputeGameFactory 's gameArgs . Both checks accept every positive value up to uint32.max .
Sixty seconds is one example. A value of 59 seconds passes the same checks.


An authorized configuration with a very short maxChallengeDuration can leave too little time for a
challenger to react to a false proposal. If no one challenges before the deadline and the parent game
permits resolution, the proposal can resolve with DEFENDER_WINS . A very short maxProveDuration
can cause a challenged honest proposer to lose if it cannot provide a proof before that deadline. The

AnchorStateRegistry finality and portal proof maturity checks do not reopen either window.


The deployment defaults are seven days for challenges and three days for proofs, but no requirement
identifies those values as minimums. Validation therefore gives no warning when an owner chooses
windows shorter than its monitoring or proving time.


**Recommendation:** Specify the minimum challenge and prove windows supported by standard deployments. Require maxChallengeDuration >= MIN_ZK_CHALLENGE_DURATION and maxProve


Duration >= MIN_ZK_PROVE_DURATION in _isValidZKDisputeGameConfig and _assertValidZKGame


Args .


**OP Labs:** Acknowledged. This is a known issue tracked in proofs-team#50.


**Cantina Managed:** Acknowledged. We agree this can be handled in the tracked follow-up.


Cantina Managed 11 November 26, 2026


**3.2.7** **Interop deploys on custom gas token chains**


**Severity:** Informational.


**Context:** [L2Genesis.s.sol#L401-L402, OPContractsManagerMigrator.sol#L498-L501, L2ContractsMan-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/scripts/L2Genesis.s.sol#L401-L402)
[ager.sol#L179, L2ContractsManager.sol#L185-L188, L2ContractsManager.sol#L415, L2ContractsMan-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/L2ContractsManager.sol#L179)
[ager.sol#L445, Predeploys.sol#L637-L676.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/L2ContractsManager.sol#L445)


**Description:** The L1 and L2 sides of U22 disagree on whether a custom gas token (CGT) chain may run
interop.


On L1, OPContractsManagerMigrator._migratePortal() refuses a chain whose SystemConfig re
ports isCustomGasToken() to prevent it from pooling into a shared ETHLockbox . A CGT chain therefore cannot join a shared lockbox through the Migrator.


On L2, L2ContractsManager._loadFullConfig() reads isCustomGasToken and INTEROP from L1


Block independently. _apply() installs the five interop predeploys whenever isInterop is true,

including on a CGT chain. Predeploys.isSupportedPredeploy() and L2Genesis also accept this
combination.


The activation logic emits setFeature(INTEROP) and ETHLiquidity.fund() deposits when the
chain passes its interop activation time and joins a dependency set with more than one chain without
checking CGT status. If an operator configures a CGT chain this way, Lagoon installs the five interop
predeploys. The funding deposit mints type(uint128).max units of the chain's native custom token

into ETHLiquidity . SuperchainETHBridge.sendETH() can then burn that custom token as ETH while
a receiving ETH chain mints ETH on relay without a corresponding deposit in its L1 lockbox.


This requires an operator to put a CGT chain into a dependency set with another chain. The L2 contracts
accept a configuration that the L1 Migrator explicitly rejects.


**Recommendation:** Decide whether interop on a custom gas token chain is a supported configuration
and make L1 and L2 agree.


If it is unsupported, have L2ContractsManager._loadFullConfig() treat isCustomGasToken && is


Interop as unsupported. Skipping the interop predeploys with an event is safer than reverting be
cause a revert in the Lagoon bundle would leave the chain with INTEROP set in L1Block and the

Karst predeploys. Apply the same rule in Predeploys.isSupportedPredeploy() and L2Genesis .


If it is supported, document how a CGT chain's SuperchainETHBridge and ETHLiquidity are meant

to interact with ETH chains in the same dependency set. Then remove the CustomGasTokenNot


Supported rejection from the Migrator or explain why the L1 and L2 rules differ.


**OP Labs:** Acknowledged. The L2 contracts can't decide on their own whether interop is safe to deploy,
because the consensus client adds the funding deposit that mints the extra ETH at Lagoon activation
when the chain is in a dependency set of more than one chain. This only matters if a CGT chain is added
to an interop set, which is a significant governance decision and not something done by accident.


**Cantina Managed:** Acknowledged. We agree this is a governance decision rather than a contract-level
check.


**3.2.8** **Code quality improvements in U22 changes**


**Severity:** Informational.


**Context:** [UpgradeUtils.sol#L33,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/scripts/libraries/UpgradeUtils.sol#L33) [OPContractsManagerMigrator.sol#L265-L266,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L265-L266) [OPContractsMan-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L605-L618)
[agerMigrator.sol#L605-L618,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L605-L618) [OPContractsManagerUtilsCaller.sol#L150-L163,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerUtilsCaller.sol#L150-L163) [OPContractsMan-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L362-L369)
[agerV2.sol#L362-L369,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L362-L369) [ETHLiquidity.sol#L92-L99,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/ETHLiquidity.sol#L92-L99) [L2ToL2CrossDomainMessenger.sol#L150-L158,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol#L150-L158)
[L2ToL2CrossDomainMessenger.sol#L299-L306.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol#L299-L306)


**Description:** The U22 changes leave five small inconsistencies in code that otherwise works as
intended. None of them affects funds or authorization, but each makes the code harder to maintain or
review.


Cantina Managed 12 November 26, 2026


1. At the U21 base, OPContractsManagerV2._isPermittedInstruction() allowed an ETHLockbox
proxy deployment only while the OPCM major version was 9. U22 removed that allowance. The
developer note above the function still says the restriction is kept ”by checking that the version
is less than the NEXT release version”, although no version check remains. A developer who adds
the next allowance here can therefore assume it expires on its own when it does not. The same removal deleted the only caller of OPContractsManagerUtilsCaller._isMatchingInstruction(),

which is now dead code in the shared base of OPContractsManagerV2 and OPContractsManager


Migrator .


2. OPContractsManagerMigrator._validateSharedDelays() compares every chain with the first

chain in chainSystemConfigs . Each loop iteration reads the first chain's finality delay through


_disputeGameFinalityDelay() with three external calls and its DelayedWETH delay with two

more, although neither value can change inside the loop. migrate() then reads the first chain's
finality delay again at line 266. No portal or registry has been changed between the validation
and that read, so the second read always returns the value that was already validated.


3. UpgradeUtils.gasLimits() points readers to _buildImplementationDeploymentConfigs in


GenerateNUTBundle.s.sol for calibration. At the Karst base, that function documented how

each deployment gas limit was derived. U22 rewrote it to read the limits from Predeploys.get


AllRecords() and dropped that note. The calibration rule now lives in UpgradeUtils.compute


RecommendedGasLimit(), so the comment sends readers to a function that no longer describes
it.


4. L2ToL2CrossDomainMessenger.initialize() writes expiryPeriod without emitting an event.
This value decides when a sent message can be marked expired and its ETH refunded. The delay
setters that U22 adds to OptimismPortal2, to AnchorStateRegistry and to DelayedWETH all
emit an event. The repository's contract guidelines also require every state change to emit
one. Without it, monitoring tools cannot see from logs which period a chain received at Lagoon
activation or carried through a later L2ContractsManager upgrade.


5. ETHLiquidity.setPaused() and L2ToL2CrossDomainMessenger.expireMessage() authenti
cate this chain's L1CrossDomainMessenger with the same predicate. The caller must be the L2


CrossDomainMessenger and that messenger's xDomainMessageSender() must equal its other


Messenger() . Both functions guard state that only the L1 messenger may change. Because the
check is written out twice, a later change to one copy can miss the other.


**Recommendation:**


1. Rewrite the developer note in _isPermittedInstruction() so that it tells developers to guard

each new allowance with an explicit release check, as the removed v9 block did. Delete _is


MatchingInstruction() from OPContractsManagerUtilsCaller .


2. Read the first chain's finality and DelayedWETH delays once before the loop in _validateShared


Delays() . Return the finality delay from that function and pass it to the AnchorStateRegistry

initialization in migrate() instead of reading it again.


3. Point the gasLimits() comment to computeRecommendedGasLimit() in the same file.


4. Emit an event such as ExpiryPeriodSet(uint256) from initialize() . The L2Contracts


Manager runs this initializer again on every upgrade of an interop chain, so state in its @notice

that the event is emitted again with an unchanged value, as DelayedWETH.initialize() already
does.


5. Move the predicate into one internal library function that both contracts call. The library
needs a floating pragma because ETHLiquidity compiles with 0.8.15 and L2ToL2CrossDomain


Messenger compiles with 0.8.25.


**OP Labs:** Acknowledged. [Items 1 and 3 are fixed in PR 24319, commit](https://github.com/ethereum-optimism/optimism/pull/24319) [af44df8](https://github.com/ethereum-optimism/optimism/commit/af44df8257badf267ff669003b591bd7f0318539) . Item 2 is acceptable as
is. Item 4: the value is set once and carried forward, so it doesn't need an event. Item 5: a new library
for these checks is not worth it.


Cantina Managed 13 November 26, 2026


**Cantina Managed:** Fix verified for items 1 and 3: the _isPermittedInstruction note now requires

an explicit release check for one-off allowances, _isMatchingInstruction is removed, and the gas


Limits() comment points to computeRecommendedGasLimit . Items 2, 4 and 5 are acknowledged;
none of them affects funds or authorization.


**3.2.9** **Shared incident levers do not reach pre-migration games after** **migrate**


**Severity:** Informational.


**Context:** (No context files were provided by the reviewer).


**Description:** Games created before migrate stay bound to their chain's original AnchorState


Registry and DelayedWETH, which migrate keeps live with their own delays. The new setDispute


GameFinalityDelaySeconds and setDelay setters, like blacklistDisputeGame, act only on the contract they are called on. Using them on the shared contracts during an incident does not affect
pre-migration games, so their bonds can still be paid out on the legacy delays. Only the pause reaches
both sets of contracts.


**Recommendation:** Emit the legacy contract addresses in migrate . Document that incident actions
must also target the legacy contracts until all pre-migration games are closed.


**OP Labs:** Acknowledged.


**Cantina Managed:** Acknowledged. This does not cause a security issue if not fixed.


**3.2.10** **migrate** **silently keeps the last of duplicate game configs**


**Severity:** Informational.


**Context:** [OPContractsManagerMigrator.sol#L297-L304, OPContractsManagerMigrator.sol#L359-L378.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L297-L304)


**Description:** _validateDisputeGameConfigs checks each config on its own. Two entries for the

same game type, for example two SUPER_CANNON_KONA configs with different prestates or bonds,
both pass. The registration loop then overwrites the first with the second on the shared factory, with
no revert. A reviewer approving the first entry may not be looking at what gets installed.


**Recommendation:** Reject duplicate game types in _validateDisputeGameConfigs .


**OP Labs:** Acknowledged. The migrate input is built by the operational task template, which con
structs exactly one SUPER_PERMISSIONED and one SUPER_CANNON_KONA config in code, so it can't
repeat a game type. The task also runs the MigrationValidator on the post-migration state, which
checks the init bonds, absolute prestate and game arguments on the shared factory, so an overwritten
entry would fail validation before signing.


**Cantina Managed:** Acknowledged. We agree the task template and the MigrationValidator cover this.


**3.2.11** **migrate** **registers game implementations on the shared factory without a zero or code check**


**Severity:** Informational.


**Context:** [OPContractsManagerMigrator.sol#L297-L304, OPContractsManagerV2.sol#L1019-L1023.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L297-L304)


**Description:** OPContractsManagerV2._apply reverts when an enabled game's implementation is

zero or has no code. migrate has no such check for any game type it registers. Its validation is


pure, so it sees only the caller's configs, and the registration loop passes _getGameImpl(gameType)

from the container straight to setImplementation .


The factory is shared, so a bad entry affects every member. For the respected game type, a zero
implementation makes every create revert, and re-running upgrade() with the same OPCM cannot

fix it because _apply reverts on the same address. A codeless implementation is worse: create
succeeds, but the game never resolves and keeps the creator's bond.


Cantina Managed 14 November 26, 2026


The standard deploy script checks that implementations have code, so this needs a container built
some other way. The recent diff removed the ZK dev-feature check from this validation, which was the
last check on this path that read the container.


**Recommendation:** Make _validateDisputeGameConfigs view and revert when _getGameImpl


(gameType) is zero or has no code, as _apply does.


**OP Labs:** Acknowledged. When the OPCM is deployed, DeployImplementations checks that every

game implementation migrate can register is non-zero and has code, and the container stores them
immutably. An OPCM from the standard release process can't reach this state; only a hand-built
container can, and its Migrator would be non-standard too. The check may be added later for parity
with OPContractsManagerV2._apply .


**Cantina Managed:** Acknowledged. We agree the standard release process already covers this.


**3.2.12** **migrate** **accepts a single-chain interop set**


**Severity:** Informational.


**Context:** (No context files were provided by the reviewer).


**Description:** migrate rejects only an empty chainSystemConfigs . A one-element input passes

every check ( _validateSharedDelays loops from i = 1 ) and completes. It enables INTEROP, which


SystemConfig does not allow to be cleared, and moves the chain onto a shared lockbox, ASR and fac
tory with one member. The MigrationValidator reports no errors for this set, and a later migrate

of the intended pair reverts with ChainAlreadyMigrated . An interop set of one is not supported, but
the NatSpec describes the input as ”one or more” chains.


**Recommendation:** Revert when chainSystemConfigs.length < 2, or state in the NatSpec and docs
that a one-chain set is allowed.


**OP Labs:** [Fixed in PR 24318, commits](https://github.com/ethereum-optimism/optimism/pull/24318) [373954d](https://github.com/ethereum-optimism/optimism/commit/373954d483bd2dd3cf0b4eccc50fe826642afc67) and [4330131](https://github.com/ethereum-optimism/optimism/commit/43301317ad320837d3fb62b3ef3983ad359e2841) . Interop sets are meant to have at least

two chains, so migrate now reverts when fewer than two are given, and the NatSpec is updated.


**Cantina Managed:** Fix verified. migrate now reverts with OPContractsManagerMigrator_NotEnough


Chains for fewer than two chains, and the MigrationValidator reports MIG-CHAIN-SINGLE for a
single-chain set.


**3.2.13** **NatSpec and documentation gaps in the U22 changes**


**Severity:** Informational.


**Context:** [L1CrossDomainMessenger.sol#L142, L1CrossDomainMessenger.sol#L182-L183, OPContracts-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/L1CrossDomainMessenger.sol#L142)
[ManagerMigrator.sol#L235-L239,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L235-L239) [OPContractsManagerMigrator.sol#L537-L539,](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrator.sol#L537-L539) [OPContractsMan-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L102-L104)
[agerV2.sol#L102-L104, L1Block.sol#L251.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L102-L104)


**Description:**


1. **Equal proof maturity delays.** A Migrator comment says all chains are assumed to have the same

proof maturity delay. Nothing enforces it: _validateSharedDelays compares only the finality

and DelayedWETH delays, and per-portal delays are the specified design. After migrate, the
shared lockbox is protected by the smallest member delay.


2. **Shared SystemConfig.** A Migrator comment says ”The migrated chains share a SystemConfig”.
Each chain keeps its own SystemConfig ; migrate repoints each one to chain 0's Delayed


WETH .


3. **FullConfig** **delays.** The FullConfig NatSpec says the three delays are stored per chain.

After migrate, the AnchorStateRegistry and DelayedWETH are shared, so the finality and


DelayedWETH delays apply to the whole set.


Cantina Managed 15 November 26, 2026


4. **L1 INTEROP flag.** The L1CrossDomainMessenger NatSpec says relayUndeliveredMessage and


syncETHLiquidityPause revert unless ”this chain runs interop”. They check the L1 INTEROP

feature, which migrate sets. L2 interop starts separately at Lagoon, so between the two the
functions do not revert although the chain does not run interop.


5. **L1Block** **feature setter.** _assertSetFeatureAuthorized says the ProxyAdmin path lets the


L2ContractsManager set features. U22 removed the L2ContractsManager 's only setFeature
call, so the path has no user.


**Recommendation:**


1. Replace the comment with the actual policy: each portal keeps its own delay, and the shared
lockbox is protected by the smallest one.


2. Say that each chain keeps its own SystemConfig and is repointed to the shared DelayedWETH .


3. Say that the finality and DelayedWETH delays are shared after migrate .


4. Say that the functions revert unless Features.INTEROP is enabled on the chain's L1 System


Config, which migrate sets.


5. Remove the L2ContractsManager reference, or remove the ProxyAdmin branch if nothing
needs it.


**OP Labs:** [Items 2 and 3 are fixed in PR 24319, commit](https://github.com/ethereum-optimism/optimism/pull/24319) [552940c](https://github.com/ethereum-optimism/optimism/commit/552940c6b90d6c39bee75f02277495f414ec4f0c) . Item 1 is intended: chains are expected
to share the same delays at migration, so the comment stays. Item 4 is acknowledged: ”runs interop”
refers to the flag. Item 5 won't be fixed now: the stale reference will be updated the next time L1Block
changes, so the bundle doesn't change just for this.


**Cantina Managed:** Fix verified for items 2 and 3: the Migrator and FullConfig comments now say
each chain keeps its own SystemConfig and that the finality and DelayedWETH delays are shared after

migrate . Items 1, 4 and 5 are acknowledged; they are documentation only.


**3.2.14** **Out-of-bounds legacy delays fail** **upgrade()** **with a generic proxy error**


**Severity:** Informational.


**Context:** [OPContractsManagerV2.sol#L738-L745, Proxy.sol#L79-L80.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L738-L745)


**Description:** upgrade() carries the live delays forward and checks only for zero. The bounds are
enforced inside the initializers, and no override can set a new value. A chain whose legacy delay is
[outside the new implementations' bounds therefore cannot be upgraded, which PR 23215 and PR 23252](https://github.com/ethereum-optimism/optimism/pull/23215)
document as a breaking change (every production chain is within the bounds). But the initializer's
error is replaced by the generic "Proxy: delegatecall to new implementation contract failed",
so the revert data does not say which delay failed.


**Recommendation:** Check the bounds in _assertValidFullConfig, or in the upgrade tooling, with a

specific error, as DeployOPChain._assertDelaysWithinBounds does on the deploy path.


**OP Labs:** Acknowledged. The bounds are checked only in the initializers on purpose, so they live in one
place, and duplicating them in OPCM would cost contract size it has little of. Every production chain is
within the bounds, and simulating the upgrade shows which initializer reverts.


**Cantina Managed:** Acknowledged. We agree keeping the bounds only in the initializers is reasonable
given the OPCM size limit.


**3.2.15** **L2ContractsManager** **expiryPeriod()** **try/catch does not catch a decode failure**


**Severity:** Informational.


**Context:** [L2ContractsManager.sol#L242-L255.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/src/L2/L2ContractsManager.sol#L242-L255)


Cantina Managed 16 November 26, 2026


**Description:** The try/catch handles a messenger proxy with no implementation. It does not handle
an implementation slot that points to a codeless address: the call succeeds with empty return data,
the decode reverts, and the whole upgrade aborts. The read runs on every chain, not only interop
chains. No standard genesis or upgrade path gives the messenger a codeless implementation. On
the chains we checked (OP Mainnet, Base, Unichain, Ink, Soneium and OP Sepolia), its proxy has no
implementation, so none is affected today.


**Recommendation:** Read the period with a low-level staticcall and use it only if the call succeeds
and returns 32 bytes.


**OP Labs:** Acknowledged. No standard path gives the messenger proxy a codeless implementation:
genesis either sets no implementation, which the catch handles, or one with code. The fix would
change the L2ContractsManager bytecode and the U22 NUT bundle, so it may be applied in a future
upgrade.


**Cantina Managed:** Acknowledged. We agree deferring the fix to a later upgrade is reasonable.


**3.2.16** **ExecuteNUTBundle.executeWrapper** **gives value calls a gas stipend that deposits do not get**


**Severity:** Informational.


**Context:** [ExecuteNUTBundle.s.sol#L60-L78.](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/packages/contracts-bedrock/scripts/upgrade/ExecuteNUTBundle.s.sol#L60-L78)


**Description:** executeWrapper executes a wrapper with .call{gas: g, value: v} . When v - 0,

the callee also receives the 2,300-gas CALL stipend, which a deposit's top frame does not get, so
a value wrapper whose gas limit is up to 2,300 too low passes the simulation but runs out of gas on
chain.


**Recommendation:** Subtract the stipend from the forwarded gas when value - 0 .


**OP Labs:** [Fixed on develop in PR 24380, commit](https://github.com/ethereum-optimism/optimism/pull/24380) [682e4d7](https://github.com/ethereum-optimism/optimism/commit/682e4d7f57a593e5319a03a6192fc2f8fc5a0aa6) . A fix is not needed in the release.


**Cantina Managed:** Fix verified. executeWrapper now subtracts the 2,300 gas stipend for value wrappers and rejects ones whose body gas is below it, so the callee gets the same gas as a deposit's top
frame. We agree a release fix isn't needed, since the script only runs in simulation.


Cantina Managed 17 November 26, 2026


#### **4 Appendix**

**4.1** **Known Issues**


OP Labs knew about the issues below before or during the review. Each one is recorded in the
[scope document, the Combined Lagoon Interop FMA, the public docs, a code comment or a GitHub](https://app.notion.com/p/oplabs/U22-Lagoon-Audit-Scope-for-Spearbit-408f153ee16281d48e4ac10948161b22)
tracker. We list them for completeness. They are not findings. A few overlap with findings that
the client acknowledged as known, and those are linked. We checked each issue against a0938e6
(op-contracts/v10.0.0-rc.1). Tracker states are as of November 21, 2026.


<mark>#</mark> <mark>Known issue</mark> <mark>Area</mark> <mark>New in U22</mark>



1 Expiry does not recover every unrelayed
message



1 Expiry does not recover every unrelayed Interop Expiry and refunds: yes.
message Destination check: no

<mark>2</mark> <mark>Nothing bounds a private chain’s gas limit</mark> <mark>OP Private</mark> <mark>Yes (feature of</mark> f <mark>)</mark>
3 The migration validator does not check a Interop, ZK The dropped dev gate:
ZK game



Interop, ZK The dropped dev gate: yes



4 The ZK game’s durations and bond are
only sanity-checked

5 Expiry is safe only while the period
exceeds the message window



ZK The removed dev flag: yes


Interop Yes



<mark>6</mark> <mark>The ETHLiquidity pause copy can go stale</mark> <mark>Interop</mark> <mark>Yes</mark>
7 CrossL2Inbox detects access-list entries Interop,
by measuring gas Glamsterdam



Interop,
Glamsterdam



Gas check: no. Burn TODO: yes



8 CrossL2Inbox does not record validated
identifiers



Interop No



<mark>9</mark> <mark>Lagoon activation is not atomic</mark> <mark>Interop</mark> <mark>Yes</mark>
<mark>10</mark> <mark>ETHLiquidity balance limits</mark> <mark>Interop</mark> <mark>Lagoon funding:</mark> <mark>yes</mark>
<mark>11</mark> <mark>Documented upgrade constraints</mark> <mark>1DW, Interop</mark> <mark>Yes</mark>
<mark>12</mark> <mark>TODOs that point at follow-up trackers</mark> <mark>Several</mark> <mark>One of four</mark>


**4.1.1** **1.** **Expiry does not recover every unrelayed message**


Expiry only marks a message in expiredMessages on the source chain. It returns no assets. The
assets that a send burned or locked can be lost in these cases:


   - **(a)** **The** **destination** **is** **outside** **the** **interop** **set.** [sendMessage](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol#L197-L224) and [sendETH](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/SuperchainETHBridge.sol#L69-L83) reject only the
current chain as a destination. A message to a chain outside the set can't be relayed and can't
be expired.


   - **(b) The sending application does not support expiry.** The application must undo the send itself.
SuperchainTokenBridge and SuperchainERC20 sends get no refund. Neither ships in Lagoon.


   - **(c) Only the** **sendETH** **caller can claim.** [refundETH](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/SuperchainETHBridge.sol#L113-L137) pays the address that called sendETH, not
the recipient or the user a contract sent for. A contract that sends for users must claim and
forward the ETH itself.


   - **(d) The sender can't spend the refund.** refundETH pays through SafeSend, so a contract with
no way to spend or forward ETH keeps it.


   - **(e) The send came from L1 through** **L2CrossDomainMessenger** **.** The messenger is then the sender,
and it can't spend the refund.


   - **(f) The send came from a relayed interop message.** sendETH rejects [L2ToL2CrossDomainMessen](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/SuperchainETHBridge.sol#L71)


[ger](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/SuperchainETHBridge.sol#L71) as a sender, so the relay reverts and the sending application must undo its send.


   - **(g) The target has no code when the message is relayed.** [relayMessage](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol#L275-L279) marks the message

relayed and the call succeeds. The message is used up and can't be expired. Superchain


ETHBridge sends always target the bridge, so this case does not apply to them.


**Where it is known.**


   - [Scope document, ”Known issues (not findings)”:](https://app.notion.com/p/oplabs/U22-Lagoon-Audit-Scope-for-Spearbit-408f153ee16281d48e4ac10948161b22#6c4d575cd6274622b3cf751ed7c27a07) a, b, c and e, and in part d.


Cantina Managed 18 November 26, 2026


   - [FMA FM1 and FM11:](https://app.notion.com/p/oplabs/Combined-Lagoon-Interop-Failure-Modes-and-Recovery-Path-Analysis-40ef153ee16281ac99c8c9035ba35157#a3b5f4c09d594e44b27bf0c6ff2e41ec) a. [FMA FM12:](https://app.notion.com/p/oplabs/Combined-Lagoon-Interop-Failure-Modes-and-Recovery-Path-Analysis-40ef153ee16281ac99c8c9035ba35157#30ce0c3d7bf2437ebc9507a541988255) c to f.


   - The [relayMessage](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol#L229-L231) NatSpec: g.


   - [superchain-eth-bridge.mdx](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/docs/public-docs/op-stack/interop/superchain-eth-bridge.mdx?plain=1#L108) [, added in PR 23278:](https://github.com/ethereum-optimism/optimism/pull/23278) c, e and f.


   - [The ”Known limitations” of](https://github.com/ethereum-optimism/optimism/blob/a640ef1d4a1c78067e0f86061090845abc5895aa/docs/public-docs/app-developers/guides/interoperability/message-expiration.mdx?plain=1#L31-L61) message-expiration.mdx : all seven. [PR 24081 added this section on](https://github.com/ethereum-optimism/optimism/pull/24081)


develop after a0938e6 [, as part of the FM1 docs action item Issue 23806 (closed November 13).](https://github.com/ethereum-optimism/optimism/issues/23806)


   - An Immunefi private known issue and the OP Stack Known Issues Tracker (solutions#1865, private).


**Scope.** Expiry and refundETH are new in U22. The destination check predates U22.


**4.1.2** **2.** **OP Private:** **nothing keeps a private chain's gas limit at or above the deposit gas**


[SystemConfig.setPrivateConfig](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/SystemConfig.sol#L493-L506) stores _data without validating _chainId, _updateType or _


data . Its NatSpec leaves that to the private chain's nodes. On this chain, [_setGasLimit](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/SystemConfig.sol#L420-L422) requires at

least [minimumGasLimit()](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/SystemConfig.sol#L270-L272), which is the deposit resource limit plus the system transaction gas. No
contract applies the same bound to a private chain's gas limit.


**Where it is known.** The scope document, ”Areas of concern”, OP Private: ”Known issue: nothing enforces
that a private chain's gas limit stays above the maximum deposit gas.”


**Scope.** New in U22. OP Private is behind a flag and is not enabled on any U22 chain.


**4.1.3** **3. The migration validator does not check a ZK dispute game**


OPContractsManagerMigrationValidator requires SUPER_CANNON_KONA [on the shared factory (MIG-](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L222-L225)
[DGF-20) and checks the arguments of that game only.](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L222-L225) [MIG-SASR-RGT accepts any super game type as](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerMigrationValidator.sol#L126)
the respected game type. U22 removed the ZK_DISPUTE_GAME dev gate from OPContractsManager


Migrator, so migrate can now register a ZK game that the validator never checks.


**Where it is known.** [Finding #7, which the client acknowledged as a known issue. For U22 the client plans](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/findings/7#comment-6a4bd566-e7e4-4309-83de-0154dc5ac395)
to migrate with SUPER_CANNON_KONA as the respected game type and switch to ZK_DISPUTE_GAME
later. [It tracks the fix after U22 in Issue 22731 (open).](https://github.com/ethereum-optimism/optimism/issues/22731) Related: [Issue 21529 (open) and its TODO in the](https://github.com/ethereum-optimism/optimism/issues/21529)
[StandardValidator.](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/OPContractsManagerStandardValidator.sol#L1149)


**Scope.** The dropped dev gate is new in U22. MIG-DGF-20 and the single-game argument check predate
it.


**4.1.4** **4. The StandardValidator only sanity-checks the ZK game's durations and challenger bond**


[ZKDG-90 and ZKDG-100 accept any challenge or prove duration above zero and up to](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/OPContractsManagerStandardValidator.sol#L1100-L1112) type(uint32).


max . ZKDG-110 accepts any non-zero challenger bond. By contrast, the validator pins the fault games'

clock extension and maximum clock duration to exact values. [PR 23868 removed the](https://github.com/ethereum-optimism/optimism/pull/23868) ZK_DISPUTE_


GAME dev flag, so upgrade can now set these values on a standard chain.


**Where it is known.** [Finding #11, which the client acknowledged as a known issue tracked in proofs-](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/findings/11#comment-8b87e389-f8f9-462a-9967-81f3205cc359)
team#50 (private). [Issue 23872 (open) tracks the same gap publicly.](https://github.com/ethereum-optimism/optimism/issues/23872)


**Scope.** These checks predate U22 behind the dev flag. U22 removes the flag. The validator and OPCM
side is in scope. The ZK game itself is not.


**4.1.5** **5.** **Expiry is safe only while the expiry period exceeds the message window**


[initialize](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol#L152-L158) [accepts any period from one second to 365 days, and](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol#L82) L2ContractsManager keeps the
value on upgrade. Expiry is safe only while the source chain's period is longer than the destination's
7-day executing message window. Otherwise the destination can relay a message that the source
already refunded. Only off-chain controls enforce this rule:


   - [Production uses 8 days.](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/libraries/Constants.sol#L59)


   - [Nodes reject a window override above 7 days (PR 23276, merged).](https://github.com/ethereum-optimism/optimism/pull/23276)


   - [An op-core test checks that the period is longer than the window (Issue 23935, closed).](https://github.com/ethereum-optimism/optimism/issues/23935)


Cantina Managed 19 November 26, 2026


   - op-interop-mon alerts when a chain's period is 7 days or less (optimism-premium#476, private,
blocks launch).


**Where it is known.** [FMA FM10.](https://app.notion.com/p/oplabs/Combined-Lagoon-Interop-Failure-Modes-and-Recovery-Path-Analysis-40ef153ee16281ac99c8c9035ba35157#e8e58093f1bc4cbba9601e26ffcf865c) [Finding #4, where the client answered that an on-chain check would](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/findings/4#comment-5217817a-f027-4625-971d-6794b38a1425)
only catch an operator mistake, which the L2CM and genesis paths already validate.


**Scope.** New in U22.


**4.1.6** **6. The ETHLiquidity pause copy can go stale**


[ETHLiquidity.setPaused](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/ETHLiquidity.sol#L92-L106) changes the L2 copy only when someone calls [L1CrossDomainMessenger.](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/L1CrossDomainMessenger.sol#L179-L192)


[syncETHLiquidityPause](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/L1CrossDomainMessenger.sol#L179-L192) . The copy is stale after every pause, unpause or pause expiry on L1 until the
next sync. A sync that fails on L2 between the L1 upgrade and Lagoon activation can be replayed
after activation and set an old pause state (finding #9). Anyone can fix the copy by calling the sync
again. An L2 gas repricing that pushes setPaused above its 200k gas limit would also make every
sync fail on L2 until someone replays it with more gas.


**Where** **it** **is** **known.** [FMA FM15.](https://app.notion.com/p/oplabs/Combined-Lagoon-Interop-Failure-Modes-and-Recovery-Path-Analysis-40ef153ee16281ac99c8c9035ba35157#95372d78af154e3cba9fac054fd02a65) Finding #9, where the client [answered](https://cantina.xyz/code/caa49960-324d-44a1-8c8a-c1feddee088c/findings/9#comment-7037d4d7-92f6-4bb2-9ef0-8a202251835b) that a new sync fixes it and
monitoring compares the two states. The eth-liquidity-pause [status command landed in PR 23349](https://github.com/ethereum-optimism/optimism/pull/23349)
[(merged). Adding the sync to the pause runbooks, the weekly drill and on-call training is Issue 23805](https://github.com/ethereum-optimism/optimism/issues/23805)
(open). FM10 lists that item as blocking launch.


**Scope.** New in U22.


**4.1.7** **7.** **CrossL2Inbox detects access-list entries by measuring gas**


[_isWarm](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/CrossL2Inbox.sol#L126-L135) measures the gas of one SLOAD [and treats a cost of at most 1000 gas](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/CrossL2Inbox.sol#L64) as warm. A gas
repricing such as Glamsterdam on L2, a compiler or optimizer change, or a change in how slots get
warmed can make validation reject every message or accept invalid ones.


A related item is new in U22. [Burner](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/libraries/Burn.sol#L29-L30) carries TODO(#22948) : after Amsterdam, selfdestruct no

longer destroys ETH. [L2ToL1MessagePasser.burn](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/L2ToL1MessagePasser.sol#L68-L72) would then strand the ETH in the Burner instead of
removing it from supply. [Issue 22948 itself only describes the CrossL2Inbox check.](https://github.com/ethereum-optimism/optimism/issues/22948)


**Where it is known.** [FMA FM7 (gas schedule and compiler) and FM9 (warming semantics).](https://app.notion.com/p/oplabs/Combined-Lagoon-Interop-Failure-Modes-and-Recovery-Path-Analysis-40ef153ee16281ac99c8c9035ba35157#e8c6d46f1f414e849a46646415af8e60) [Issue 22948](https://github.com/ethereum-optimism/optimism/issues/22948)
[and Issue 19374 (both open).](https://github.com/ethereum-optimism/optimism/issues/19374) Related tracker: [the Glamsterdam Defense umbrella Issue 20151.](https://github.com/ethereum-optimism/optimism/issues/20151)


**Scope.** The gas check predates U22. The Burn TODO is new in the U22 L2 diff. No L2 fork up to Lagoon
applies the Amsterdam gas changes.


**4.1.8** **8.** **CrossL2Inbox does not record validated identifiers**


[validateMessage](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/CrossL2Inbox.sol#L79-L88) checks the access list and emits ExecutingMessage, but stores nothing. A con
tract that calls it directly must add its own replay protection. L2ToL2CrossDomainMessenger does

this through successfulMessages .


**Where it is known.** [FMA FM5, which marks it as intended.](https://app.notion.com/p/oplabs/Combined-Lagoon-Interop-Failure-Modes-and-Recovery-Path-Analysis-40ef153ee16281ac99c8c9035ba35157#ae96d9963b9045bc83062a53ecdcf810)


**Scope.** Predates U22.


**4.1.9** **9.** **Lagoon activation is not atomic**


Each NUT transaction is a separate deposit, so one can revert while the others still apply. If [L2Proxy](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/L2ProxyAdmin.sol#L46-L58)


[Admin.upgradePredeploys](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/L2ProxyAdmin.sol#L46-L58) reverts, every predeploy stays on its old implementation until a follow-up
upgrade or hard fork. The predeploy upgrades themselves are all-or-none. If the ETHLiquidity funding
deposit fails, the bridge can't relay ETH. If the INTEROP feature is not set before the bundle runs,
L2CM skips the interop predeploys and activation still succeeds.


**Where it is known.** [FMA FM16 (activation without the interop predeploys) and FM17 (a failed activation](https://app.notion.com/p/oplabs/Combined-Lagoon-Interop-Failure-Modes-and-Recovery-Path-Analysis-40ef153ee16281ac99c8c9035ba35157#401c3a9d7b1541228eb886e850befefb)
[deposit). Activation used to fail on chains whose genesis was newer than the bundle (Issue 23097,](https://github.com/ethereum-optimism/optimism/issues/23097)
[Issue 23314). The re-snapshot in PR 23649 fixed that.](https://github.com/ethereum-optimism/optimism/issues/23314) Finding #26 describes another way the L2CM
upgrade can revert at activation.


**Scope.** New in U22.


Cantina Managed 20 November 26, 2026


**4.1.10** **10.** **ETHLiquidity balance limits**


[mint](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L2/ETHLiquidity.sol#L71-L76) forwards ETH with SafeSend and reverts if the balance is short. relayETH and refundETH

then fail until the balance is refilled. The FMA also covers a balance close to type(uint256).max .

Lagoon funds ETHLiquidity with type(uint128).max, which keeps both cases out of reach in practice.
Either one would need an L2 hard fork to fix.


**Where it is known.** [FMA FM13 and FM14, both rated very low likelihood.](https://app.notion.com/p/oplabs/Combined-Lagoon-Interop-Failure-Modes-and-Recovery-Path-Analysis-40ef153ee16281ac99c8c9035ba35157#c69d00d00bab422492860e07e7c9c8d8) op-interop-mon alerts on a low
[balance (Issue 23936, closed).](https://github.com/ethereum-optimism/optimism/issues/23936)


**Scope.** mint and burn predate U22. The Lagoon funding is new.


**4.1.11** **11.** **Documented upgrade constraints**


   - **Legacy** **delays** **outside** **the** **new** **bounds** **block** **upgrade** **.** upgrade passes each chain's live

withdrawal delays to initialize, which enforces the new bounds. [OPCM itself only rejects](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L738-L745)
[zero.](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L738-L745) It has no override for the delays because of the OPCM size limit. A chain whose live delay
is outside the bounds can't upgrade until it redeploys. The client states that every production
chain is within bounds (7 d proof maturity, 3.5 d finality, 7 d DelayedWETH). Known from the PR
[descriptions of PR 23215 (Additional context) and PR 23252 (](https://github.com/ethereum-optimism/optimism/pull/23215) BREAKING CHANGE ). Finding #25
covers the error this produces.


   - **Interop** **set** **members** **upgrade** **as** **a** **pair.** upgrade on one member re-registers every game

type on the shared DisputeGameFactory, so it reconfigures every member. Known from the
[merge-shared-dispute-game](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/docs/public-docs/chain-operators/tutorials/merge-shared-dispute-game.mdx?plain=1#L548-L556) runbook. The runbook also says that an older OPCM fails with

DowngradeNotAllowed once the shared contracts are newer. Finding #23 shows a case where it
does not.


**Scope.** New in U22.


**4.1.12** **12. TODOs that point at follow-up trackers**


<mark>Code</mark> <mark>What is left</mark> <mark>Tracker</mark> <mark>New in U22</mark>




- Yes



[StandardValidatorUtils.](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/opcm/StandardValidatorUtils.sol#L326)


[sol#L326](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/opcm/StandardValidatorUtils.sol#L326), [OPContractsManager](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L905-L906)


[V2.sol#L905](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/opcm/OPContractsManagerV2.sol#L905-L906)



The validator does not assert the
portal’s bridge hook, and OPCM
keeps the current hook. No chain
sets a hook in U22.



[OptimismPortal2.sol#L518](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/OptimismPortal2.sol#L518) Remove the legacy rootClaim()
path after interop.


[SystemConfig.sol#L254](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/L1/SystemConfig.sol#L254) Remove the legacy batch inbox
slot and overhead writes. The
TODO says ”after U20”.

[DevFeatures.sol#L59](https://github.com/ethereum-optimism/optimism/blob/a0938e6c8ab1b0f96b85c626cdcfc606c7e17018/packages/contracts-bedrock/src/libraries/DevFeatures.sol#L59) SUPER_ROOT_GAMES_MIGRATION is
always on. Remove the flag.



[Issue](https://github.com/ethereum-optimism/optimism/issues/19816)
[19816](https://github.com/ethereum-optimism/optimism/issues/19816)
(open)

[Issue](https://github.com/ethereum-optimism/optimism/issues/22141)
[22141](https://github.com/ethereum-optimism/optimism/issues/22141)
(open)

[Issue](https://github.com/ethereum-optimism/optimism/issues/21662)
[21662](https://github.com/ethereum-optimism/optimism/issues/21662)
(open)



No


No


No



Cantina Managed 21 November 26, 2026


