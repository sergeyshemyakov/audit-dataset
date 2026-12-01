### | security

# **v35 Upgrades** **Mechanism** **Redesign Audit**

#### **November 11, 2026**

_This document has been prepared solely for the named client and it may not be relied upon by any_
_third parties. The content in this document is provided for informational purposes only and does not_
_constitute professional advice of any kind. Security assessments are limited by factors such as scope,_
_time, and techniques used and therefore this document does not constitute a certification, guarantee,_
_or warranty regarding the proper functioning of any system or the absence of security vulnerabilities._


Copyright © 2026 Zeppelin Group Ltd.


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  4


Scope ____________________________________________________________________________  5


System Overview __________________________________________________________________  8

The problem 8

Objects 8

Executors and authority 9

The ChainTypeManager's role 10

Execution on a chain 10

The bootstrap edge 11


Security Model and Trust Assumptions _____________________________________________ 11

Privileged Roles 12


Low Severity ____________________________________________________________________ 14

L-01 L1-Only Transitions Are Rejected After an L2EcosystemContract Enum Append 14

L-02 A Release Can Pin L2WrappedBaseToken, Making Every Chain's L2 Upgrade Revert 15

L-03 Idempotence Skip in applyRows Silently Drops a Row's Reinitializer 16

L-04 Wrapped Base Token Implementation Diverges Between Existing and New Chains 17

L-05 Upgrades With a Single-Proof Verifier Can Block Multi-Proof Chains 18

L-06 Permissionless Reinitializers Become Callable After an Implementation Swap 19

L-07 Constructor-Only Changes Can Be Silently Skipped During Upgrade Preparation 21

L-08 CTM-Domain ProxyAdmin Can Become Permanently Trapped in an Unexecutable Bootstrap Migration 23


Notes & Additional Information ____________________________________________________ 24

N-01 Misleading Error and Missing @inheritdoc Tags in CTMRelease 24

N-02 applyTransition Decodes the Transition Manifest Twice and Re-Derives the Rows 25

N-03 ObjectAnchorLib.requireCode Accepts EIP-7702-Delegated Accounts 26

N-04 Inventory Slot Labels and Slot Order Are Not Enforced 27

N-05 Pinned Departing Deadlines Are Not Checked Against the Clock at Commit 28

N-06 Bootstrap Migration Does Not Validate the Core Transition 29

N-07 Release Protocol Major Version Number Is Only Checked on Edges 30

N-08 Zero Facet Rows Are Not Rejected at Release Construction 30

N-09 A Re-Pointed ServerNotifier Escapes the CTM Executor's Domain Check 31

N-10 CTM Proxy-Admin Holder Check Can Be Satisfied After the Proxy Is Moved 32

N-11 Engine Hooks Share a Mutable Reference to the Inventory Applied by applyRows 33

N-12 GenesisFacet Rows Also Drive Upgrades 34

N-13 The Upgrade Documentation Overstates What the Executors Enforce After an Engine Runs 34

N-14 Forwarded Calls to Targets Without Code Succeed Silently 35


v35 Upgrades Mechanism Redesign Audit − Table of Contents − 2


N-15 BytecodeInfo Length Is Enforced on Only One Upgrade Plan Derivation Path 36

N-16 Executor Interfaces Do Not Declare the Executors' Bindings 37

N-17 ValidatorTimelock Owner Methods Missing From the Upgrade Authority Matrix 37


Conclusion ______________________________________________________________________ 39


Appendix _______________________________________________________________________ 40

Issue Classification 40


v35 Upgrades Mechanism Redesign Audit − Table of Contents − 3


## **Summary**

**Type** Layer 2 & Rollups


**Timeline** From 2026-10-19
To 2026-11-02


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



0 (0 resolved)


0 (0 resolved)


0 (0 resolved)



**Total Issues** 25 (14 resolved, 1 partially resolved)



**Low Severity Issues** 8 (2 resolved, 1 partially resolved)



**Notes & Additional**
**Information**


**Client Reported**
**Issues**



17 (12 resolved)


0 (0 resolved)



v35 Upgrades Mechanism Redesign Audit − Summary − 4


## **Scope**

[OpenZeppelin performed an audit of the matter-labs/era-contracts](https://github.com/matter-labs/era-contracts) repository at the <u>[2d08bda](https://github.com/matter-labs/era-contracts/tree/2d08bdaba67707a9349afabb97c4bb4b53549315)</u>

commit, covering the changes introduced by PR <u>[#2525](https://github.com/matter-labs/era-contracts/pull/2525)</u> into <mark>`draft/v0.35.0`</mark> <mark>.</mark>


In scope were the following files:

```
l1-contracts/contracts
├── upgrades
│  ├── BaseZkSyncUpgrade.sol
│  ├── BootstrapUpgrade.sol
│  ├── DefaultUpgrade.sol
│  ├── IBootstrapUpgrade.sol
│  ├── IDefaultUpgrade.sol
│  ├── IL1GenesisUpgrade.sol
│  ├── L1GenesisUpgrade.sol
│  ├── L2DefaultDelegateCalldataComposer.sol
│  ├── ZKChainSpecificForceDeploymentsLib.sol
│  ├── ZkSyncUpgradeErrors.sol
│  └── registry
│    ├── IUpgradeInit.sol
│    ├── RegistryTypes.sol
│    ├── bootstrap
│    │  ├── IRegistryBootstrapMigration.sol
│    │  ├── IRegistryBootstrapSequence.sol
│    │  ├── RegistryBootstrapMigration.sol
│    │  └── RegistryBootstrapSequence.sol
│    ├── executors
│    │  ├── CTMUpgradeExecutor.sol
│    │  ├── CoreUpgradeExecutor.sol
│    │  ├── ICTMUpgradeExecutor.sol
│    │  └── ICoreUpgradeExecutor.sol
│    ├── libraries
│    │  ├── CTMUpgradeComposer.sol
│    │  ├── ContractIdentifiers.sol
│    │  ├── L2InventoryLib.sol
│    │  ├── L2PlanLib.sol
│    │  ├── LiveRoutingReader.sol
│    │  ├── ObjectAnchorLib.sol
│    │  ├── ProxyUpgradeRowLib.sol
│    │  ├── RegistryAuthorityLib.sol
│    │  ├── ReleaseFacetReader.sol
│    │  ├── TransitionDerivationLib.sol
│    │  └── VersionEdgeLib.sol
│    └── objects
│      ├── CTMRelease.sol
│      ├── CTMTransition.sol
│      ├── ICTMRelease.sol
│      ├── ICTMTransition.sol

```

v35 Upgrades Mechanism Redesign Audit − Scope − 5


```
│      ├── ICommittedUpgrade.sol
│      ├── IL2DelegateCalldataComposer.sol
│      ├── IManifestHash.sol
│      ├── IProxyUpgradeTransition.sol
│      ├── ManifestStorage.sol
│      └── ProxyUpgradeTransition.sol
├── governance
│  ├── IUpgradeExecutorBase.sol
│  ├── ServerNotifier.sol
│  └── UpgradeExecutorBase.sol
├── state-transition
│  ├── ChainTypeManager.sol
│  ├── IChainTypeManager.sol
│  ├── ILegacyChainTypeManager.sol
│  ├── L1StateTransitionErrors.sol
│  ├── chain-deps
│  │  ├── DiamondInit.sol
│  │  └── facets
│  │    ├── Admin.sol
│  │    ├── Committer.sol
│  │    ├── Executor.sol
│  │    ├── Getters.sol
│  │    ├── Mailbox.sol
│  │    └── Migrator.sol
│  ├── chain-interfaces
│  │  ├── IAdmin.sol
│  │  ├── IAdminWithCut.sol
│  │  ├── IChainUpgrader.sol
│  │  ├── IDiamondInit.sol
│  │  └── ISelfDescribingFacet.sol
│  ├── libraries
│  │  └── L2CanonicalTransactionLib.sol
│  └── validators
│    ├── ValidatorTimelock.sol
│    └── interfaces
│      └── IValidatorTimelock.sol
├── core
│  ├── bridgehub
│  │  ├── IL1Bridgehub.sol
│  │  └── L1Bridgehub.sol
│  └── chain-asset-handler
│    ├── ChainAssetHandlerBase.sol
│    └── IChainAssetHandler.sol
└── common
├── L1ContractErrors.sol
└── StateTransitionTypes.sol

```

The <mark>`upgrades/`</mark> subtree, which the pull request introduces almost entirely, was the focus of

the review. The remaining files are pre-existing contracts the pull request modifies; they were

reviewed to the extent that the audited upgrade path depends on them, and findings are

reported against them only where they determine its behaviour. The files in <mark>`upgrades/`</mark> that

the pull request leaves untouched <mark>(</mark> <mark>`BaseZkSyncUpgradeGenesis.sol`</mark> <mark>,</mark>


v35 Upgrades Mechanism Redesign Audit − Scope − 6


<mark>`BytecodesSupplier.sol`</mark> <mark>,</mark> <mark>`IL2DefaultUpgrade.sol`</mark> <mark>,</mark>

<mark>`IUpgradePreconditionChecker.sol`</mark> <mark>)</mark> were read as part of the audited subtree.


Beyond the contracts, the following were consulted as context because the in-scope code

depends on them: <mark>`state-transition/libraries/Diamond.sol`</mark> <mark>,</mark> <mark>`governance/`</mark>

<mark>`Governance.sol`</mark> <mark>,</mark> the L2 consumers <mark>`l2-upgrades/`</mark>

<mark>`L2GenesisForceDeploymentsHelper.sol`</mark> and <mark>`L2ComplexUpgrader`</mark> <mark>,</mark> the v35 prepare

scripts under <mark>`deploy-scripts/upgrade`</mark> and <mark>`deploy-scripts/ctm`</mark> <mark>,</mark> the genesis image

tool <mark>`tools/zksync-os-genesis-gen`</mark> <mark>,</mark> the <mark>`protocol-ops`</mark> package verifier, and the

design documents under <mark>`docs/`</mark> and <mark>`protocol-docs/`</mark> <mark>.</mark>


In line with the repository's own guidance, consequences for the Gateway settlement layer and

for the Era (EraVM) line, which receives nothing from v34 on, were out of scope; the <mark>`gateway-`</mark>

<mark>`ctm-deployer`</mark> and <mark>`Migrator`</mark> changes were accordingly not reviewed beyond compilation
level consistency. Tests were used to confirm behaviour and were not audited. Where a finding

depended on the state of deployed proxies, that state was read from the stage and testnet

deployments on Sepolia and from Ethereum mainnet during the review.


In addition, two pull requests merged into the <mark>`draft/v0.35.0`</mark> branch after the start of the

audit were reviewed:








<u>[PR #2654, which introduces the pinned proxy upgrade engine, at commit](https://github.com/matter-labs/era-contracts/pull/2654)</u> <u>[26cad3f, and](https://github.com/matter-labs/era-contracts/commit/26cad3f415694df6bed3faee7475d8c2ba4acb96)</u>

<u>[PR #2653, which removes the CBOR metadata from the build and contains no Solidity](https://github.com/matter-labs/era-contracts/pull/2653)</u>

[contract changes, at commit 89a8451.](https://github.com/matter-labs/era-contracts/commit/89a845129)



These two pull requests were merged as commits <u>[95b5c46](https://github.com/matter-labs/era-contracts/commit/95b5c469d)</u> [and d9f6789, respectively, and the](https://github.com/matter-labs/era-contracts/commit/d9f678900e1bc8286412b78f56d4a9f443983c29)

files added by PR #2654 ( <mark>`engines/DefaultProxyUpgradeEngine.sol`</mark> <mark>,</mark> <mark>`engines/`</mark>

<mark>`IProxyUpgradeEngine.sol`</mark> and <mark>`executors/ProxyUpgradeExecutorBase.sol`</mark> <mark>)</mark> are

part of the scope.


v35 Upgrades Mechanism Redesign Audit − Scope − 7


## **System Overview**

### **The problem**

Until v34, a protocol upgrade was a governance proposal of hand-assembled calls. The

diamond cut and the L1 to L2 upgrade transaction were composed off chain and passed as

bytes; proxy implementation swaps were individual <mark>`ProxyAdmin`</mark> calls; the new protocol

version, the departing version's deadline and the upgrade timestamp were parameters

supplied next to them. Nothing on chain tied these pieces to one another, so the correctness of

an upgrade rested on reviewers reading calldata, and a new chain's genesis state was

composed by a different path from the state an existing chain reached by upgrading.


The pull request replaces this with a registry of write-once objects from which the contracts

derive what chains execute. The model has four kinds of participants: objects, executors, the

<mark>`ChainTypeManager`</mark> and the chains.

### **Objects**


Every object stores an ABI-encoded manifest at construction <mark>(</mark> <mark>`ManifestStorage`</mark> <mark>)</mark>, exposes

it through typed getters and a <mark>`manifestHash()`</mark> <mark>,</mark> and has no state-mutating function. The

object a reviewer inspects before a vote is therefore byte for byte the object the chain reads at

execution.


A **<mark>`CTMRelease`</mark>** describes the complete state a chain of one protocol version runs: the

diamond facets with their freezability, the <mark>`DiamondInit`</mark> <mark>,</mark> the verifier, the genesis parameters a

new chain starts from (genesis upgrade, batch-zero hash and index), the fixed force
deployment data, and an L2 table indexed by <mark>`L2EcosystemContract`</mark> holding the ZKsync

OS bytecode of each system contract's implementation together with the one

<mark>`SystemContractProxy`</mark> shell they all sit behind. Its constructor checks the manifest's

shape; its <mark>`validate()`</mark> requires code at every address it names, reads each facet's self
described <mark>`selectors()`</mark> and refuses duplicate selectors. A fresh CTM is initialised on a

release, and the CTM's <mark>`currentRelease`</mark> is what new chains are created from.


A **<mark>`CTMTransition`</mark>** names a departing and an arriving release and derives, at construction,

everything a chain needs to cross between them: the facet cuts, computed by

<mark>`TransitionDerivationLib`</mark> from the two releases' facet rows and live self-descriptions


v35 Upgrades Mechanism Redesign Audit − System Overview − 8


and frozen in storage; the L2 plan, computed by <mark>`L2PlanLib`</mark> from the changed rows of the

two L2 tables plus an authored delegate and extras; the version edge, read off the two

releases' versions and held by <mark>`VersionEdgeLib`</mark> to forward-only, bounded-minor-delta, zero
major rules; the departing version's deadline; and the earliest time chains may cross. An edge

without an L2 side must leave the release's L2 description unchanged, so a patch or L1-only

minor edge cannot silently alter what new chains are born with. The transition also names its

upgrade engine and, when there is an L2 side, the delegate composer that builds the

delegate's calldata from live state at execution.


A **<mark>`ProxyUpgradeTransition`</mark>** carries the implementation swaps of one domain's

transparent proxies as an inventory of rows indexed by that domain's contract enum

( <mark>`L1EcosystemContract`</mark> or <mark>`CTMContract`</mark> <mark>)</mark> . A row is a source-checked edge: proxy,

expected old implementation, new implementation, and whether to call the fixed, argument
less <mark>`initializeUpgrade()`</mark> on the freshly upgraded proxy. <mark>`ProxyUpgradeRowLib`</mark>

applies rows through the executor's bound <mark>`ProxyAdmin`</mark> <mark>,</mark> skipping proxies already at the new

implementation, reverting on any other unexpected source, and verifying every proxy

afterwards.

### **Executors and authority**


Governance holds no protocol authority directly. Each domain has an executor that holds it

and that governance owns. The **<mark>`CoreUpgradeExecutor`</mark>** is bound at construction to the

ecosystem <mark>`ProxyAdmin`</mark> <mark>,</mark> which administers the shared singletons (Bridgehub, asset router,

native token vault, nullifier, message root, chain asset handler, interop handler, CTM

deployment tracker, chain registration sender). The **<mark>`CTMUpgradeExecutor`</mark>** is bound to one

<mark>`ChainTypeManager`</mark> <mark>,</mark> the CTM-domain <mark>`ProxyAdmin`</mark> that administers the CTM, the

<mark>`ValidatorTimelock`</mark> <mark>,</mark> the <mark>`BytecodesSupplier`</mark> <mark>,</mark> the <mark>`ServerNotifier`</mark> and related

proxies, and owns the CTM and the notifier themselves. <mark>`RegistryAuthorityLib`</mark> defines

this "authority shape" and checks it: both executors owned by one governance with no

pending nominations, each bound to what the manifest names, every authority of both

domains held by its executor.


Governance drives an upgrade through a handful of fixed entrypoints, each accepting a single

object and reading everything else from it. <mark>`applyL1Upgrade(coreTransition)`</mark> and

<mark>`applyInfrastructureUpgrade(ctmProxyTransition)`</mark> apply proxy rows in their

domain. <mark>`applyCTMUpgrade(transition)`</mark> commits a transition on the CTM.

<mark>`upgradeChain(transition, chainId)`</mark> <mark>,</mark> callable by governance or by the chain's own

admin, executes the committed cut on one chain. <mark>`acceptCTMOwnership()`</mark> completes a

two-step handover of the CTM. Everything else goes through an owner-only <mark>`forward`</mark> of raw


v35 Upgrades Mechanism Redesign Audit − System Overview − 9


calls, which exists for operations without a fixed entrypoint, for executor succession and for

recovery, and which carries none of the registry's checks.

### **The ChainTypeManager's role**


The CTM is the commitment point. <mark>`setNewVersionUpgradeFromTransition`</mark> requires the

transition's departing release to be the CTM's current release, validates the transition and the

publication of every L2 bytecode it depends on, moves the CTM's version across the edge,

records the transition against the departing version and installs the arriving release as current.

From then on the CTM composes each chain's diamond cut from the committed object

( <mark>`upgradeCutForVersion`</mark> <mark>)</mark>, resolves the departing version's deadline from the object

( <mark>`protocolVersionDeadline`</mark> <mark>)</mark>, and chains receive no bytes from anyone: the v35 <mark>`Admin`</mark>

facet's <mark>`upgradeChainFromVersion`</mark> takes only the departing version. A committed

transition can be repaired through <mark>`replaceUpgradeTransition`</mark> <mark>,</mark> a compare-and-replace

that keeps the departure, the deadline and a destination chains can continue from, without

moving the CTM. The CTM keeps the legacy cut-taking commit and chain entrypoints for one

purpose: the bootstrap edge, whose departing version has no release to derive from.

### **Execution on a chain**


When a chain crosses an edge, the cut's init target is the transition's upgrade engine,

delegatecalled into the diamond with the object's address.

<mark>`DefaultUpgrade.upgradeFromTransition`</mark> reads the transition's facet cuts, version

edge and timestamp, applies the cuts, checks the chain's live routing is still exactly the

departing release's <mark>(</mark> <mark>`LiveRoutingReader`</mark> <mark>)</mark>, sets the verifier and <mark>`DiamondInit`</mark> from the

arriving release, and composes the L1 to L2 upgrade transaction through

<mark>`CTMUpgradeComposer`</mark> <mark>:</mark> a call to the <mark>`L2ComplexUpgrader`</mark> that force-deploys the derived

system-contract implementations behind their proxies, deploys the authored delegate at a

bytecode-derived address and delegatecalls it with calldata the composer built from the

release, the Bridgehub and the chain identifier.

<mark>`BootstrapUpgrade.upgradeFromBootstrap`</mark> does the same for the bootstrap edge, with

the remove side of the facet cuts taken from the chain's live routing, since pre-v35 facets do

not self-describe, and the add side from the genesis release. The genesis path for new chains

( <mark>`L1GenesisUpgrade`</mark> <mark>)</mark> resolves to the same release, so a chain that upgrades and a chain

that is created arrive at the same state.


v35 Upgrades Mechanism Redesign Audit − System Overview − 10


### **The bootstrap edge**

The crossing from the pre-registry ecosystem into this model happens once per ecosystem,

through the **<mark>`RegistryBootstrapMigration`</mark>** <mark>.</mark> Its manifest pins the CTM, the CTM-domain

<mark>`ProxyAdmin`</mark> <mark>,</mark> the genesis release, both executors, the governance address, the upgrade

engine, the CTM-domain proxy rows, the authored L2 plan, the expected departing version, its

deadline and the upgrade timestamp. Governance's bundle, rendered by the

**<mark>`RegistryBootstrapSequence`</mark>** from the deployed objects, accepts the ServerNotifier

ownership the ChainAdmin nominated the CTM executor for, hands the ecosystem

<mark>`ProxyAdmin`</mark> to the core executor and applies the core transition, nominates the migration as

CTM owner and hands it the CTM-domain <mark>`ProxyAdmin`</mark> <mark>,</mark> then calls <mark>`migrate()`</mark> and finally

<mark>`validateApplied()`</mark> <mark>.</mark> <mark>`migrate()`</mark> is permissionless and state-gated: it accepts the CTM,

runs <mark>`validate()`</mark> against the live ecosystem, swaps the CTM-domain implementations (the

<mark>`ChainTypeManager`</mark> first, because the registry setters exist only on the new implementation),

commits the genesis release through the legacy <mark>`setNewVersionUpgrade`</mark> <mark>,</mark> and hands the

CTM and the <mark>`ProxyAdmin`</mark> on to the bound executor before returning, so that authority never

rests on the one-shot object outside the call.


The v35 release is this edge for the ZKsync OS ChainTypeManager. It swaps nine ecosystem

singletons on the core side, with the native token vault's <mark>`initializeUpgrade`</mark> as the only

reinitializer, and the <mark>`ChainTypeManager`</mark> <mark>,</mark> <mark>`ServerNotifier`</mark> and <mark>`ValidatorTimelock`</mark>

(to <mark>`MultisigCommitter`</mark> <mark>)</mark> on the CTM side, installs the first <mark>`CTMRelease`</mark> <mark>,</mark> and leaves every

later upgrade to be a <mark>`CTMTransition`</mark> <mark>.</mark>

## **Security Model and Trust** **Assumptions**


The registry's guarantee is that what governance approved is what chains execute, and that

guarantee has a precise shape. On chain, the contracts check the structure of an object

(version edges, row discipline, unique selectors, published bytecodes, authority bindings) and

bind execution to the exact object committed. What they do not and cannot check is that the

addresses an object names are the audited contracts: <mark>`validate()`</mark> requires code at each

address and nothing more. The design document states this explicitly as "Provenance and

validation": construction is verified off chain, by the package verifier and by review, before the

vote.


v35 Upgrades Mechanism Redesign Audit − Security Model and Trust

Assumptions − 11


The review therefore proceeded under the following assumptions, which the report records as

trust assumptions rather than findings:













**Named addresses are what review established them to be.** A facet, verifier, engine,

delegate composer or implementation an object names is the audited contract and is not

a proxy or other indirection that could later change behaviour. A delegated account

under EIP-7702 is the one exception the contracts could detect and currently do not.

**Facets self-describe consistently.** Every facet's <mark>`selectors()`</mark> returns the same list on

every call, since the derivation reads it once at construction and the chains apply the

result later.

**Storage layouts are reviewed off chain.** Nothing on chain can compare the layout of a

new implementation with the state a proxy already holds, for the twelve swaps of the v35

edge or for any later <mark>`ProxyUpgradeTransition`</mark> <mark>.</mark>

**Governance uses the fixed entrypoints.** <mark>`forward`</mark> reaches every owner function of

both domains with none of the registry's checks, including the legacy commit path the

CTM keeps for the bootstrap. The registry narrows the routine path; it does not reduce

what governance can do, and a proposal containing a <mark>`forward`</mark> call must be reviewed

as a legacy upgrade.


### **Privileged Roles**

Within the trust assumptions above, the following actors were considered trusted:









**Governance** . At the time of the audit the ZKsync OS CTM on mainnet is owned by a

legacy Governance under a Safe, while the ecosystem contracts and the CTM-domain

ProxyAdmin are owned by the <mark>`ProtocolUpgradeHandler`</mark> <mark>;</mark> the bootstrap

consolidates both under one governance. Through their fixed entrypoints it applies proxy

transitions, commits transitions on the ChainTypeManager and upgrades chains; through

<mark>`forward`</mark> it can make either executor issue any call, reaching every owner function of

both domains without the registry's checks, including the legacy commit path, per-chain

cuts, deadline changes, freezing and every ownership transfer. In the audited

deployments governance also owns the <mark>`ValidatorTimelock`</mark> <mark>,</mark> which sets the

validator set and execution delay of the CTM's chains, and the Bridgehub, and the

Bridgehub, whose owner can also freeze and unfreeze the CTM's chains and pause the

Bridgehub. Its proposals are assumed to be reviewed as the design document

prescribes.

**Chain admins**, who decide when their chain crosses a committed edge once its

<mark>`upgradeTimestamp`</mark> has passed, but not what it upgrades to.


v35 Upgrades Mechanism Redesign Audit − Security Model and Trust

Assumptions − 12


**The ChainAdmin of the pre-v35 ServerNotifier**, who performs the one-time handover of

the notifier into the CTM domain, which governance cannot do itself.

**Operators of the prepare and verification tooling**, who build the objects, publish L2

bytecodes and run the package verifier before a vote. The contracts assume an object

that reaches a proposal has passed this step.


v35 Upgrades Mechanism Redesign Audit − Security Model and Trust

Assumptions − 13


## **Low Severity**

### **L-01 L1-Only Transitions Are Rejected After an** **L2EcosystemContract Enum Append**

A <mark>`CTMTransition`</mark> without an L2 side must leave the release's L2 description unchanged.

This ensures that chains created after the edge and chains that crossed it describe the same

L2 state. The <u><mark>`[CTMTransition](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMTransition.sol#L101-L109)`</mark></u> <u>constructor</u> enforces this through <u><mark>`[_requireL2StateKept](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMTransition.sol#L127-L135)`</mark></u> <mark>,</mark>

which compares the two releases' L2 bytecode tables as

<mark>`keccak256(abi.encode(table))`</mark> <mark>.</mark> Two arrays of different lengths never encode to the

same bytes, so the comparison is sensitive to the table length, not only to its contents.


A release's table length, however, is pinned to <u><mark>`[L2_ECOSYSTEM_CONTRACT_COUNT](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ContractIdentifiers.sol#L129)`</mark></u> as

compiled into that release <mark>(</mark> <u><mark>`[CTMRelease](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L59-L61)`</mark></u> <u>constructor). The</u> <u><mark>`[RegistryTypes](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/RegistryTypes.sol#L68-L71)`</mark></u> documentation

states that "a release built before an enum append keeps its shorter table, so consumers index

by member, never assume the current count". After a member is appended to the

<u><mark>`[L2EcosystemContract](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ContractIdentifiers.sol#L11-L48)`</mark></u> enum, the first transition departing a release built before the append

always compares tables of different lengths. The two consumers disagree on what that means:









<u><mark>`[TransitionDerivationLib.changedL2Rows](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/TransitionDerivationLib.sol#L110-L134)`</mark></u> follows the documented rule: it

iterates over the longer table and treats an appended member whose row is empty as

unchanged. Thus, an edge that changes no member derives no deployment and has no

L2 side.

<mark>`_requireL2StateKept`</mark> then runs, because the edge has no L2 side, and reverts with

<mark>`L1OnlyEdgeChangesL2State`</mark> <mark>,</mark> although the L2 description is unchanged member by

member. If the edge is a patch, it cannot sidestep the check by carrying an L2 side. This

is because <u><mark>`[VersionEdgeLib](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/VersionEdgeLib.sol#L85-L90)`</mark></u> refuses an L2 upgrade transaction on a patch.



<u><mark>`[releaseDiff](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMTransition.sol#L158-L159)`</mark></u> uses the same hash comparison and reports <mark>`l2BytecodeInfos`</mark> as changed

in the same situation.


The enum is imported only by the registry's L1 code, so appending a member changes no L2

bytecode. The first post-append edge can therefore legitimately be L1-only. In that situation,

[however, it cannot be a patch or an L1-only minor edge such as the verifier rotation](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/docs/registry-driven-upgrades.md#L783-L786) the design

document describes. It must be a minor edge carrying an authored L2 delegate that does

nothing. This contradicts the documented rule that tables are indexed by member rather than


v35 Upgrades Mechanism Redesign Audit − Low Severity − 14


by the current count. No chain state is affected, and the restriction surfaces as a construction

revert.


Consider comparing the two tables member by member over the longer table in both

<mark>`_requireL2StateKept`</mark> and <mark>`releaseDiff`</mark> <mark>.</mark> Treat a row beyond the shorter table's length

as empty. The comparison <mark>`changedL2Rows`</mark> already performs, with "no row derived" meaning

unchanged, could be reused so that the two consumers of the table cannot disagree.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit a135665. The team stated:](https://github.com/matter-labs/era-contracts/commit/a1356650383241a2fcc5df850f7609bdd1f964ea)_


_<mark>`_requireL2StateKept`</mark>_ _and_ _<mark>`releaseDiff`</mark>_ _now compare the tables member by_

_member, while rows past the shorter table count as empty._

### **L-02 A Release Can Pin L2WrappedBaseToken,** **Making Every Chain's L2 Upgrade Revert**


A <mark>`CTMRelease`</mark> carries an L2 bytecode table indexed by <mark>`L2EcosystemContract`</mark> <mark>,</mark> and

transitions derive their L2 force deployments from it.

<u><mark>`[TransitionDerivationLib.deriveL2DeploymentsFromTable](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/TransitionDerivationLib.sol#L145-L169)`</mark></u> turns every non-empty

row into a <mark>`ZKsyncOSSystemProxyUpgrade`</mark> targeting the member's fixed address, as

resolved by <u><mark>`[L2InventoryLib.fixedAddress](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/L2InventoryLib.sol#L36-L110)`</mark></u> <mark>.</mark> That function is documented to revert for

members that do not sit behind a system proxy, making a release table row for them

unexecutable. The documented revert surfaces at transition construction, before anything is

committed. For <u><mark>`[L2WrappedBaseToken](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/L2InventoryLib.sol#L79-L81)`</mark></u> it instead returns

<mark>`L2_WRAPPED_BASE_TOKEN_IMPL_ADDR`</mark> <mark>,</mark> and the <u><mark>`[CTMRelease](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L59-L61)`</mark></u> <u>constructor</u> checks only the

table's length, not which members may be filled.


<mark>`L2_WRAPPED_BASE_TOKEN_IMPL_ADDR`</mark> does not hold a <mark>`SystemContractProxy`</mark> <mark>.</mark> It holds

the plain <mark>`L2WrappedBaseToken`</mark> implementation, and each chain's wrapped base token is a

<u><mark>`[TransparentUpgradeableProxy](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/l2-upgrades/L2GenesisForceDeploymentsHelper.sol#L431-L436)`</mark></u> <u>that references this address directly. When the L2 side</u>

processes a system-proxy upgrade, <u><mark>`[upgradeSystemContractProxy](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/l2-upgrades/L2GenesisForceDeploymentsHelper.sol#L113-L154)`</mark></u> finds code at the

target and skips deploying a proxy. It then calls

<mark>`SystemContractProxyAdmin.upgrade(target, implementation)`</mark> <mark>,</mark> which issues

<mark>`upgradeTo`</mark> on the target. <u><mark>`[L2WrappedBaseToken](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/bridge/L2WrappedBaseToken.sol#L18-L48)`</mark></u> has no <mark>`upgradeTo`</mark> function and no

fallback, so the call reverts and the whole L2 protocol upgrade transaction fails.


The deploy tooling already knows this. <u><mark>`[SystemContractsProcessing](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/deploy-scripts/upgrade/SystemContractsProcessing.s.sol#L68-L69)`</mark></u> leaves the row

empty because "upgrades must not touch the impl (since v31)", and

<u><mark>`[CoreOnGatewayHelper._resolveUpgradeType](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/deploy-scripts/ecosystem/CoreOnGatewayHelper.sol#L161-L163)`</mark></u> classifies the member as <mark>`Unsafe`</mark> <mark>.</mark> The


v35 Upgrades Mechanism Redesign Audit − Low Severity − 15


on-chain library is documented as the single source both the derivation and the tooling rely on

so that they cannot disagree. It is the one place where the rule is not enforced.


If a governance-approved release fills this row, every transition whose row differs from the

departing release's derives the deployment. The bootstrap edge, which installs the full table,

derives it unconditionally. The CTM's protocol version is bumped when the edge is committed.

After that, the L2 upgrade transaction reverts on every chain that crosses the edge. This leaves

the fleet unable to complete the upgrade until governance replaces the transition. The

registry's construction-time checks, whose purpose is to make such an unexecutable plan

impossible to build, do not catch it; only manual review of the manifest does.


Consider making <mark>`L2InventoryLib.fixedAddress`</mark> revert for <mark>`L2WrappedBaseToken`</mark> <mark>,</mark> as

it does for the other members without a system proxy. A filled row would then fail at release or

transition construction. Alternatively, have the <mark>`CTMRelease`</mark> constructor require that row to be

empty. Either change aligns the on-chain rule with the one the tooling already applies.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit cfeef94. The team stated:](https://github.com/matter-labs/era-contracts/commit/cfeef948736c3c040c98fe5e6dcdd657346f69d6)_


_<mark>`CTMRelease`</mark>_ _now refuses a non-empty_ _<mark>`L2WrappedBaseToken`</mark>_ _row._

_<mark>`fixedAddress`</mark>_ _is unchanged since the deploy tooling resolves the member’s address_

_through it._

### **L-03 Idempotence Skip in applyRows Silently** **Drops a Row's Reinitializer**


<u><mark>`[ProxyUpgradeRowLib.applyRows](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L121-L148)`</mark></u> applies the proxy rows of a

<mark>`ProxyUpgradeTransition`</mark> or of the bootstrap migration with source-checked semantics. A

proxy at <mark>`expectedOldImpl`</mark> is upgraded, a proxy at anything else reverts, and a proxy

already at <mark>`implNew`</mark> is <u>[skipped](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L128-L130)</u> so that a transition can be replayed. The skip is evaluated

before the row's <u><mark>`[callInitializeUpgrade](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/RegistryTypes.sol#L168-L173)`</mark></u> flag is consulted, so a row that requires

<mark>`initializeUpgrade`</mark> [to run is skipped exactly like one that does not. The verification pass](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L142-L147)

that follows compares implementation addresses only. It therefore passes, and the apply

completes without any indication that a reinitializer was not executed.


The situation in which a proxy already sits at <mark>`implNew`</mark> before its row is applied is not

hypothetical. Governance can move any proxy of either domain with a plain

<mark>`ProxyAdmin.upgrade`</mark> through the executors' owner-gated <u><mark>`[forward](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/governance/UpgradeExecutorBase.sol#L32-L46)`</mark></u> <mark>,</mark> for instance during

an incident or a partially executed earlier proposal. If that swap omits the reinitializer and the

approved transition is then applied, the proxy runs the new implementation over state that

<u><mark>`[initializeUpgrade](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/IUpgradeInit.sol#L8-L20)`</mark></u> was meant to migrate. The transition, its event and the post-apply


v35 Upgrades Mechanism Redesign Audit − Low Severity − 16


verification all report success. The <u>[library's documented contract](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L24-L29)</u> describes the skip as

protection against downgrades, not as permission to leave a required initializer unexecuted.


Consider not treating "already at <mark>`implNew`</mark> <mark>"</mark> as done when the row carries a reinitializer. This

could be achieved by reverting instead of skipping in that case. Alternatively, perform the

<mark>`upgradeAndCall`</mark> to the unchanged implementation anyway and rely on the reinitializer

guard that <u><mark>`[IUpgradeInit](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/IUpgradeInit.sol#L16-L18)`</mark></u> already requires to reject a replay. Either way, the skip would no

longer be able to hide a required state migration.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_Acknowledged, won’t fix. The skip is what allows re-applying a transition, and both_

_[suggested options would break that. We documented that a manual swap through](https://github.com/matter-labs/era-contracts/commit/51fc12ef8c287b200699b3c7bc3ec16da2484457)_

_<mark>`forward`</mark>_ _must run the reinitializer in the same call._

### **L-04 Wrapped Base Token Implementation** **Diverges Between Existing and New Chains**


Every chain's wrapped base token is a <mark>`TransparentUpgradeableProxy`</mark> whose

implementation is the fixed address <u><mark>`[L2_WRAPPED_BASE_TOKEN_IMPL_ADDR](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/common/l2-helpers/L2ContractAddresses.sol#L98)`</mark></u> <mark>,</mark> as set when

the proxy is <u>[created at chain genesis. The two paths that put code at that address disagree](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/l2-upgrades/L2GenesisForceDeploymentsHelper.sol#L431-L435)</u>

about which code it is:









New chains receive the <mark>`L2WrappedBaseToken`</mark> bytecode of the current build. The

ZKsync OS genesis image deploys it <u>[directly at the address](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/tools/zksync-os-genesis-gen/src/consts.rs#L155-L158)</u> from the compiled artifact,

so every genesis regeneration ships whatever the tree compiles to at that time.

Existing chains never receive it. The release table leaves the <mark>`L2WrappedBaseToken`</mark>

row empty on purpose, since <u>[upgrades must not touch the implementation, so no](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/deploy-scripts/upgrade/SystemContractsProcessing.s.sol#L67-L69)</u>

transition derives a deployment for it.



The registry has no derived path that could bring existing chains to the new code. Filling the

table row would derive a system-proxy upgrade, which reverts on L2 against the plain

implementation sitting at that address. Authored extras are placed by <u><mark>`[L2PlanLib](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/L2PlanLib.sol#L99-L112)`</mark></u> at

bytecode-derived addresses and can never target a fixed one. Only an authored delegate,

running in the <mark>`L2ComplexUpgrader`</mark> <mark>'</mark> s context, could force-deploy there, outside the derived

and checked part of the plan. Outside the registry altogether, each chain's proxy admin is the

aliased L1 governance, which could repoint individual proxies to a freshly deployed

implementation. However, that is a manual per-chain action unrelated to releases, and it leaves

the implementation address itself differing from new chains. <mark>`CTMRelease`</mark> does not cross
check this member against the genesis data either.


v35 Upgrades Mechanism Redesign Audit − Low Severity − 17


As a result, any change to <mark>`L2WrappedBaseToken`</mark> or to a source in its import closure,

including one that only alters compiler metadata, makes chains created afterwards run different

wrapped-base-token code from chains created before, at the same address and protocol

[version, with no mechanism to converge them. The contract is documented as still](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/protocol-docs/bridging.md#L250-L253)

<u>[upgradeable](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/protocol-docs/bridging.md#L250-L253)</u> and has gained functionality over time, so such divergence can be behavioural,

not only cosmetic. This contradicts the registry's premise that an upgraded chain and a freshly

created one describe the same L2 state, which <u><mark>`[CTMTransition](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMTransition.sol#L24-L31)`</mark></u> enforces for every other

table member. Whether the bytecodes already differ on live ecosystems depends on

deployment history outside the audited commit.


Consider choosing one rule and enforcing it. One option is to freeze the genesis copy so the

image deploys the exact bytecode existing chains run, with a check guarding against drift.

Alternatively, give the registry an explicit, derived way to upgrade a member that sits directly at

a fixed address. This would let a release change it on existing and new chains alike. In both

cases, documenting the rule next to the table-building tooling and in the bridging

documentation would make the intended behaviour reviewable.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_Acknowledged, this is intended: upgrades haven’t touched the wrapped base token_

_[implementation since v31. Documented the rule next to the table tooling and in the](https://github.com/matter-labs/era-contracts/commit/c87b434e58ca2ec97dc21f386ef5355733e84d82)_

_bridging docs._

### **L-05 Upgrades With a Single-Proof Verifier Can** **Block Multi-Proof Chains**


A chain admin can call <mark>`Admin.permanentlyRequireSecondProofSystem`</mark> [to lock the](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/chain-deps/facets/Admin.sol#L454-L465)

<u>[chain into multi-proof verifcationi](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/chain-deps/facets/Admin.sol#L454-L465)</u> <u>, which governance requires before enabling interop for the</u>

chain. The lock is one-way and lives in the chain's own storage. From then on,

<mark>`BaseZkSyncUpgrade._setVerifier`</mark> <u>[refuses any veriferi](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/BaseZkSyncUpgrade.sol#L141-L146)</u> that does not report multi-proof

mode. The <mark>`Admin._executeDiamondCut`</mark> [function repeats the check after every cut. Thus,](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/chain-deps/facets/Admin.sol#L117-L127)

no upgrade route can install another type of verifier on such a chain.


The verifier a chain installs on an upgrade is the one of the transition's target release, chosen

per CTM. Nothing upstream of the chain knows about the lock: neither the <mark>`CTMRelease`</mark>

constructor nor the <mark>`CTMTransition`</mark> constructor inspects the verifier's proof mode, and

<mark>`ChainTypeManager._requireExecutable`</mark> <u>[checks only that the transition's code exists](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L449-L452)</u>

<u>[and its factory dependencies are published. A transition whose target release ships a single-](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L449-L452)</u>

proof verifier is therefore accepted at every L1 step and moves the chain type manager to the


v35 Upgrades Mechanism Redesign Audit − Low Severity − 18


new version and release, after which every chain which is locked at a multi-proof verifier reverts

when it tries to upgrade. Once the transition's <mark>`oldProtocolVersionDeadline`</mark> passes,

[those chains can no longer commit batches. Since the chains locked at a multi-proof verifier](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/chain-deps/facets/Committer.sol#L85-L87)

are the interop-enabled ones, the chains that halt are exactly those other chains interact with.


Recovery is costly. A replacement transition cannot redirect the locked chains to a corrected

release at the same version. This is because <mark>`_requireOnwardDestination`</mark> <u>[only accepts](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L498-L518)</u>

<u>[the current release or the source of a later committed edge](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L498-L518)</u> as a destination. Governance must

first commit a further transition to a release with a compliant verifier, moving every chain one

more version. Only then can it replace the original transition. Alternatively, governance can fall

back to hand-authored <mark>`executeUpgrade`</mark> cuts per chain. The design thus carries an implicit

invariant: a CTM with at least one chain locked at a multi-proof verifier may only ever ship

multi-proof verifiers. A chain admin creates this invariant, but it is enforced nowhere

governance can see it.


Consider making the invariant explicit and enforcing it where releases are installed. Have a

chain notify its chain type manager when it locks the requirement, and keep a one-way flag

there. Once the flag is set, refuse in <mark>`ChainTypeManager._setCurrentRelease`</mark> any

release whose verifier does not report <mark>`ZKSYNC_OS_MULTI_PROOF_VERIFICATION_TYPE`</mark> <mark>.</mark>

Additionally, consider documenting the invariant in the interop-gating documentation and

checking it in the package verification tooling against the live chains.


**_Update:_** _[Partially Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit 725506e. The team stated:](https://github.com/matter-labs/era-contracts/commit/725506e56f82c99071921cc1a2c93dfdce749739)_


_The requirement is introduced in v35, so the first release it can affect is v36. We enforce_

_the invariant in package verification, which is mandatory before every vote: protocol-ops_

_refuses an edge whose target verifier isn’t multi-proof when the departing one is._

_Documented in_ _<mark>`interop-gating.md`</mark>_ _<mark>.</mark>_ _We prefer this over a chain-to-CTM notification_

_path._

### **L-06 Permissionless Reinitializers Become** **Callable After an Implementation Swap**


The registry upgrades a proxy by implementation address alone. <u><mark>`[applyRows](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L121-L148)`</mark></u> checks the

current implementation, replaces it, and checks the new address afterwards. The only

initialization it can run is a call to the fixed selector <u><mark>`[initializeUpgrade](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/IUpgradeInit.sol#L16-L18)`</mark></u> <mark>,</mark> and it never reads

the proxy's initializer version.


v35 Upgrades Mechanism Redesign Audit − Low Severity − 19


Two of the implementations installed in v35 contain a <mark>`reinitializer(2)`</mark> function that

anyone can call:









<u><mark>`[MultisigCommitter.initializeV2](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/validators/MultisigCommitter.sol#L58-L72)`</mark></u> <u>and</u> <u><mark>`[reinitializeV2](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/validators/MultisigCommitter.sol#L58-L72)`</mark></u> <mark>.</mark> <mark>`initializeV2`</mark>

calls <u><mark>`[_validatorTimelockInit](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/validators/ValidatorTimelock.sol#L106-L112)`</mark></u> <mark>,</mark> which hands ownership of the timelock to whatever

address the caller passes.

<u><mark>`[L1MessageRoot.initialize](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/core/message-root/L1MessageRoot.sol#L63-L69)`</mark></u> <mark>,</mark> which resets the shared message tree and re-adds the

L1 chain. Its only guard is a final check, written for local deployments, that the Bridgehub

lists no chains.



If one of these implementations is placed behind a proxy still at initializer version 1, its

reinitializer is open to anyone until someone calls it. The upgrade cannot close that window.

[The v35 timelock upgrade is defnedi](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/deploy-scripts/upgrade/v35/CTMUpgrade_v35.s.sol#L328-L333) with <mark>`MultisigCommitter`</mark> as the new implementation

and no initialization call. <mark>`MultisigCommitter`</mark> has no <mark>`initializeUpgrade`</mark> for the registry

to call in its place.


Whether this matters depends on the initializer version each proxy holds today:











The stage environment on Sepolia is the first to receive v35. Its timelock proxy is

<mark>`0x7E38a259C353e72eEd3F5136c6E6534eb15C7199`</mark> <mark>,</mark> belonging to the

<mark>`ChainTypeManager`</mark> at <mark>`0x8b448ac7cd0f18F3d8464E2645575772a26A3b6b`</mark> <mark>.</mark> It is

at version 1 behind a plain <mark>`ValidatorTimelock`</mark> because it was deployed before the

<u><mark>`[MultisigCommitter](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/deploy-scripts/ctm/DeployCTM.s.sol#L167-L170)`</mark></u> <u>deployment path</u> existed. Once v35 is applied there, anyone can

call <mark>`initializeV2`</mark> and take ownership of the timelock from the stage

<mark>`ProtocolUpgradeHandler`</mark> <mark>.</mark> The new owner can add itself as a shared validator and

set the shared signing threshold to 1. After that, no chain without a custom signing set

can commit batches.

On testnet and mainnet the timelock proxies are already at version 2, so nothing changes

for them.

On mainnet the <mark>`L1MessageRoot`</mark> proxy at

<mark>`0x5Ce9257755391D1509cD4eC1899d3F88A57BB4aD`</mark> is at version 1, while stage and

testnet are at 2. After v35, anyone can call its <mark>`initialize`</mark> <mark>.</mark> The call reverts only

because the final check fails, since 22 chains are registered. A check written for local

deployments is the sole reason a public call cannot reset the shared message tree.



No funds are at risk, and governance can recover through the respective <mark>`ProxyAdmin`</mark> in both

cases. The other ten implementations installed in v35 are safe. They carry either a plain

version-1 initializer, which an initialized proxy cannot reach, or a reinitializer restricted to the

proxy admin, as <u><mark>`[L1NativeTokenVault.initializeUpgrade](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/bridge/ntv/L1NativeTokenVault.sol#L291-L292)`</mark></u> is.


v35 Upgrades Mechanism Redesign Audit − Low Severity − 20


Consider restricting <mark>`reinitializeV2`</mark> and <mark>`L1MessageRoot.initialize`</mark> to the proxy

admin, so that they can only run inside an <mark>`upgradeAndCall`</mark> <mark>.</mark> <mark>`initializeV2`</mark> runs from the

proxy constructor on a fresh deployment and should keep its current access, but it must never

be left reachable. Where a timelock is still at version 1, as on stage, the v35 governance

transaction should call <mark>`reinitializeV2`</mark> on it right after the migration. This moves the

version to 2 before anyone else can act. Finally, consider having the upgrade tooling read each

proxy's initializer version before an upgrade and refuse a mismatch with what the new

implementation expects.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_Doesn’t apply to v35. v35 upgrades ZKsync OS CTMs, whose timelocks are already_

_MultisigCommitter at initializer version 2 (zksync-os mainnet, Atlas, testnet, stage)._

_<mark>`0x7E38…`</mark>_ _belongs to the Era stage CTM, which v35 doesn’t upgrade. Mainnet_

_<mark>`L1MessageRoot`</mark>_ _moved to version 2 with v33, and its_ _<mark>`initialize`</mark>_ _can’t pass_

_anyway once any chain is registered, since the Bridgehub never removes chains._

### **L-07 Constructor-Only Changes Can Be Silently** **Skipped During Upgrade Preparation**


Commit <u><mark>`[d9f6789](https://github.com/matter-labs/era-contracts/commit/d9f678900e1bc8286412b78f56d4a9f443983c29)`</mark></u> <u>[(PR #2653) disables CBOR metadata for the whole](https://github.com/matter-labs/era-contracts/pull/2653)</u> <mark>`l1-contracts`</mark> build

by setting <u><mark>`[cbor_metadata = false](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/foundry.toml#L45-L49)`</mark></u> <u>[and](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/foundry.toml#L45-L49)</u> <u><mark>`[bytecode_hash = "none"](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/foundry.toml#L45-L49)`</mark></u> in the default

Foundry profile. Previously, these settings applied only to the <mark>`anvil-interop`</mark> profile. The

goal is builds that are byte-identical across machines, where a contract's bytecode changes

only when its own code changes.


When preparing an upgrade, the scripts decide whether each implementation must be

redeployed or whether the live one can be kept. In <mark>`DefaultCoreUpgrade`</mark> <mark>,</mark>

<u><mark>`[_deployEcosystemImplementation](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/deploy-scripts/upgrade/default-upgrade/DefaultCoreUpgrade.s.sol#L370-L382)`</mark></u> reuses the live implementation whenever

<u><mark>`[_canReuseEcosystemImplementation](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/deploy-scripts/upgrade/default-upgrade/DefaultCoreUpgrade.s.sol#L391-L400)`</mark></u> returns <mark>`true`</mark> <mark>.</mark> That function returns <mark>`true`</mark> when

two conditions hold: the contract is not listed in <mark>`changedEcosystemImplementations()`</mark> <mark>,</mark>

and the live contract's runtime <mark>`codehash`</mark> equals the codehash of a local probe deployment

built from the current sources. <u><mark>`[_canReuseReleaseMember](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/deploy-scripts/upgrade/default-upgrade/DefaultCTMUpgrade.s.sol#L714-L723)`</mark></u> in <mark>`DefaultCTMUpgrade`</mark>

applies the same logic to release members, using <mark>`changedReleaseMembers()`</mark> <mark>.</mark> Only when

this check fails do <u><mark>`[_requireDeclaredEcosystemChange](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/deploy-scripts/upgrade/default-upgrade/DefaultCoreUpgrade.s.sol#L404-L420)`</mark></u> and

<u><mark>`[_requireDeclaredReleaseMemberChange](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/deploy-scripts/upgrade/default-upgrade/DefaultCTMUpgrade.s.sol#L683-L702)`</mark></u> revert with an "undeclared change" error that

forces the author to declare the contract.


v35 Upgrades Mechanism Redesign Audit − Low Severity − 21


With CBOR metadata enabled, any source change, including one confined to the constructor,

altered the metadata hash embedded in the runtime bytecode. The codehash comparison then

failed, and an undeclared modification caused the preparation to revert. With metadata

disabled, the runtime bytecode no longer depends on constructor logic. A change such as

adding or removing <mark>`_disableInitializers`</mark> in the <u><mark>`[L1MessageRoot](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/contracts/core/message-root/L1MessageRoot.sol#L54-L60)`</mark></u> <u>constructor</u>

produces identical runtime code. If the author does not add such a contract to the declared

lists, the comparison succeeds and the script reuses the outdated live implementation. No

error or warning is raised, so the upgrade ships without the intended fix.


The commit acknowledges this behavior in the NatSpec of both functions ("the build has no

CBOR metadata, so a constructor-only change leaves the runtime codehash as it was"). It

makes every declared contract redeploy unconditionally. That only helps when the author

remembers to declare the change. The one other safeguard is a note in the <u><mark>`[ai-review](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/.claude/skills/ai-review/SKILL.md#L97-L99)`</mark></u> <u>skill</u>

<u>[instructions, which neither the scripts nor CI enforce. Constructor-only changes often matter](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/.claude/skills/ai-review/SKILL.md#L97-L99)</u>

for security (for example, initializer locking), so silently omitting them from an upgrade could

leave known issues in production.


Consider detecting constructor-only changes with the creation bytecode hash, which

<mark>`AllContractsHashes.json`</mark> already records for every contract as <mark>`evmBytecodeHash`</mark> <mark>.</mark>

Creation bytecode contains the constructor, so it changes whenever the constructor changes,

while the runtime bytecode does not. Before reusing an undeclared implementation, the

preparation scripts could compare the contract's current <mark>`evmBytecodeHash`</mark> with its value at

the commit of the release being upgraded from. They could revert when the two differ.

Alternatively, a CI check could compare <mark>`evmBytecodeHash`</mark> between the two release

commits and fail when a contract whose hash changed is missing from

<mark>`changedEcosystemImplementations`</mark> or <mark>`changedReleaseMembers`</mark> <mark>.</mark> Either way, a

forgotten declaration would stop the preparation instead of silently keeping the live

implementation.


**_Update:_** _Acknowledged, will resolve. The team stated:_


_This is a known issue. We found its declared case while reviewing_ _<mark>`matter-labs/era-`</mark>_

_<mark>`contracts#2653`</mark>_ _<mark>,</mark>_ _which drops CBOR metadata: since_ _<mark>`[d9f678900](https://github.com/matter-labs/era-contracts/pull/2621/changes/d9f678900e1bc8286412b78f56d4a9f443983c29)`</mark>_ _(#2653), a_

_declared change always redeploys. The undeclared constructor-only case you describe_

_is what remained. It is latent in v35. v35 declares every ecosystem implementation and_

_release member_ _<mark>(</mark>_ _<mark>`CoreUpgrade_v35.s.sol:34`</mark>_ _<mark>,</mark>_ _<mark>`CTMUpgrade_v35.s.sol:88`</mark>_ _<mark>)</mark>_ _, so_

_no v35 preparation can keep a live contract. The first edge where an undeclared_

_contract can be reused is v35_ **_→_** _v36, so the fix goes to the v36 release branch, in the_

_open_ _<mark>`[matter-labs/era-contracts#2645](https://github.com/matter-labs/era-contracts/pull/2645)`</mark>_ _(which is the v36 release start). There,_

_the release test compares the creation code_ _<mark>(</mark>_ _<mark>`evmBytecodeHash`</mark>_ _<mark>)</mark>_ _of every contract the_


v35 Upgrades Mechanism Redesign Audit − Low Severity − 22


_prepare can reuse with the previous release’s frozen_ _<mark>`AllContractsHashes.json`</mark>_ _<mark>.</mark>_ _It_

_fails when a changed contract is not declared, and when no frozen file exists (commits_

_<mark>`d626a7d77`</mark>_ _<mark>,</mark>_ _<mark>`846e03732`</mark>_ _<mark>)</mark>_ _._

### **L-08 CTM-Domain ProxyAdmin Can Become** **Permanently Trapped in an Unexecutable** **Bootstrap Migration**


The bootstrap bundle hands <mark>`RegistryBootstrapMigration`</mark> two authorities before

<mark>`migrate()`</mark> [runs. It nominates the migration as CTM owner, which is two-step, so the CTM](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapSequence.sol#L111-L114)

stays with governance until <mark>`migrate()`</mark> accepts, and it <u>[transfers the CTM-domain](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapSequence.sol#L115-L123)</u>

<u><mark>`[ProxyAdmin](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapSequence.sol#L115-L123)`</mark></u> <mark>,</mark> which is OpenZeppelin v4 <mark>`Ownable`</mark> and therefore one-step, so the admin

lands on the migration immediately. The migration has exactly one way to move that

<mark>`ProxyAdmin`</mark> [on: the transfer to the executor at the end of a successful](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapMigration.sol#L299-L301) <u><mark>`[migrate()](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapMigration.sol#L299-L301)`</mark></u> <mark>.</mark> There is

no passthrough, no governance-only return and no generic call surface.


Executed as one atomic bundle this cannot cause harm, because a reverting <mark>`migrate()`</mark>

reverts the handover with it. The object's own design, however, anticipates the handovers and

the trigger being separate transactions: <mark>`migrate()`</mark> is <u>[deliberately permissionless](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapMigration.sol#L257-L261)</u> so that "the

edge cannot be left half-applied because one privileged account failed to send the final

transaction", and the sequence labels the trigger "permissionless, state-gated". In that mode, if

<mark>`migrate()`</mark> can never pass, the <mark>`ProxyAdmin`</mark> is stuck. This happens whenever a value the

manifest fixed at construction can no longer match the ecosystem: an <mark>`expectedOldImpl`</mark> in

a <mark>`ctmProxyUpgrades`</mark> row that is not the proxy's live implementation, or an

<mark>`expectedProtocolVersion`</mark> the CTM has moved past. From then on, no proxy under that

admin can be upgraded again: the CTM, the <mark>`ValidatorTimelock`</mark> <mark>,</mark> and the

<mark>`ServerNotifier`</mark> once the handover has moved it there. The CTM itself does not share the

problem, since it is only nominated and governance can nominate someone else at any time.


The design's only rehearsal is off chain: the package verification <u>[replays the whole bundle on a](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/protocol-ops/src/upgrade_verification/registry/bootstrap.rs#L10-L16)</u>

<u>[fork](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/protocol-ops/src/upgrade_verification/registry/bootstrap.rs#L10-L16)</u> [and expects governance to execute it as one proposal. On chain there is no rehearsal at](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/protocol-docs/ecosystem-upgrade-coordination.md#L103-L105)

all, since <u><mark>`[validate()](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapMigration.sol#L149-L160)`</mark></u> requires both authorities to rest on the migration before it checks

anything else, so the irreversible handover has to happen before the first check that could

reveal an unexecutable manifest. The one-proposal assumption also only holds while the CTM

and its <mark>`ProxyAdmin`</mark> answer to the same owner. Wherever they do not, for instance an

ecosystem whose CTM is still owned by a legacy <mark>`Governance`</mark> while its <mark>`ProxyAdmin`</mark> has

already moved to the <mark>`ProtocolUpgradeHandler`</mark> <mark>,</mark> the CTM nomination and the

<mark>`ProxyAdmin`</mark> transfer necessarily come from two signers in two transactions, and if the


v35 Upgrades Mechanism Redesign Audit − Low Severity − 23


<mark>`ProxyAdmin`</mark> transfer is sent on its own ahead of <mark>`migrate()`</mark> <mark>,</mark> a flawed manifest leaves the

CTM-domain proxies permanently without an upgrade path.


Consider giving the migration a governance-only path, usable until the edge has executed, that

returns the <mark>`ProxyAdmin`</mark> to the manifest's <mark>`governance`</mark> <mark>.</mark> Independently, document the

execution order for ecosystems whose CTM and <mark>`ProxyAdmin`</mark> have different owners. The

CTM nomination, which is reversible, goes first, and the <mark>`ProxyAdmin`</mark> transfer travels in the

same transaction as <mark>`migrate`</mark> <mark>.</mark>


**_Update:_** _Acknowledged, not resolved. The team stated:_


_Acknowledged, won’t fix in code for now. The bootstrap bundle is always one_

_governance proposal executed in a single transaction, and protocol-ops refuses a_

_bundle whose bootstrap calls aren’t one contiguous run. On every target ecosystem the_

_CTM and its ProxyAdmin share an owner, so the split-signer case doesn’t arise. We_

_documented that the ProxyAdmin handover must never be split from_ _<mark>`migrate()`</mark>_ _<mark>:</mark>_

_https://github.com/matter-labs/era-contracts/commit/_

_0e8c9e5acf2f2d8c7f23aa85d45fdff52f1501fa._

## **Notes & Additional** **Information**

### **N-01 Misleading Error and Missing @inheritdoc** **Tags in CTMRelease**


Two documentation-level inconsistencies were found in <mark>`CTMRelease`</mark> <mark>:</mark>









[The constructor](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L49-L53) rejects a manifest with no facets by reverting with

<mark>`RegistryEmptySelectors(address(0))`</mark> <mark>.</mark> That error is declared as

<u><mark>`[RegistryEmptySelectors(address facet)](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/common/L1ContractErrors.sol#L412)`</mark></u> and is otherwise raised by

<u><mark>`[validate](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L119-L123)`</mark></u> for a deployed facet that self-describes zero selectors. Reusing it for an

empty facet set conflates two different manifest mistakes, and the zero address it carries

identifies nothing. A reviewer decoding the revert therefore cannot tell which check failed

without reading the source.

The getters <u><mark>`[diamondInit](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L75-L102)`</mark></u> <u><mark>,</mark></u> <u><mark>`[verifier](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L75-L102)`</mark></u> <u><mark>,</mark></u> <u><mark>`[genesisFacets](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L75-L102)`</mark></u> <u><mark>,</mark></u>

<u><mark>`[fixedForceDeploymentsData](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L75-L102)`</mark></u> <u><mark>,</mark></u> <u><mark>`[l2BytecodeInfos](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L75-L102)`</mark></u> <u><mark>,</mark></u>


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                             - 24


<u><mark>`[l2SystemProxyBytecodeInfo](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L75-L102)`</mark></u> <u>and</u> <u><mark>`[genesisParams](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L75-L102)`</mark></u> implement <u><mark>`[ICTMRelease](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/ICTMRelease.sol#L16-L38)`</mark></u>

but carry no <mark>`/// @inheritdoc ICTMRelease`</mark> tag, unlike <mark>`protocolVersion`</mark> and

<mark>`validate`</mark> in the same contract. The repository's own <u><mark>`[AGENTS.md](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/AGENTS.md)`</mark></u> requires the tag on

every inherited function. Without it, the interface documentation of these members is not

carried into the generated docs of the implementation.


Consider introducing a dedicated error for an empty facet set, for example

<mark>`RegistryEmptyFacetSet`</mark> <mark>.</mark> Consider adding the missing <mark>`@inheritdoc ICTMRelease`</mark>

tags so that the implementation's documentation matches the interface and the repository's

conventions.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit 5e6b809. The team stated:](https://github.com/matter-labs/era-contracts/commit/5e6b809a9c86612f7b35e0ffa0a31d7f7bb27cd7)_


_Added_ _<mark>`RegistryEmptyFacetSet`</mark>_ _and the missing_ _<mark>`inheritdoc`</mark>_ _NatSpec tags._

### **N-02 applyTransition Decodes the Transition** **Manifest Twice and Re-Derives the Rows**


<u><mark>`[ProxyUpgradeRowLib.applyTransition](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L102-L113)`</mark></u> is reached from both

<u><mark>`[CoreUpgradeExecutor.applyL1Upgrade](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/executors/CoreUpgradeExecutor.sol#L34)`</mark></u> and

<u><mark>`[CTMUpgradeExecutor.applyInfrastructureUpgrade](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/executors/CTMUpgradeExecutor.sol#L65)`</mark></u> <mark>.</mark> It reads the transition in two

separate external calls: first <mark>`_transition.domain`</mark> to check the domain, then

<mark>`_transition.rows`</mark> to obtain the rows to apply.


In <u><mark>`[ProxyUpgradeTransition](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/ProxyUpgradeTransition.sol#L39-L57)`</mark></u> both getters start from <mark>`getManifest`</mark> <mark>,</mark> which loads the ABI
encoded <u><mark>`[ProxyUpgradeTransitionManifest](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/RegistryTypes.sol#L200-L203)`</mark></u> from storage and decodes it in full. The

<mark>`domain`</mark> is a single enum value, yet obtaining it decodes the entire row inventory as well. One

call later, <mark>`rows`</mark> reads the inventory from storage and decodes it a second time. <mark>`rows`</mark> then

runs <u><mark>`[toRows](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L55-L63)`</mark></u> again: the inventory length check against the domain's enum count and the two
[pass filtering of inert slots. The constructor](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/ProxyUpgradeTransition.sol#L26-L37) already performed both operations on the same

immutable data.


The work is redundant rather than incorrect: the manifest cannot change after construction, so

the second decode and the repeated derivation always produce the values the first ones did.

The cost is paid once per executor leg of every upgrade.


Consider reading the manifest once in <mark>`applyTransition`</mark> through <mark>`getManifest`</mark> and

taking both the domain and the inventory from that single decode. Alternatively, consider

exposing a getter on the object that returns the domain together with the rows in one call. If the


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 25


derived rows are to be reused across reads, the constructor's <mark>`toRows`</mark> result could be stored

alongside the manifest, trading deployment gas for cheaper reads.


**_Update:_** _[Resolved in pull request #2654](https://github.com/matter-labs/era-contracts/pull/2654)_ _[at commit 95b5c46. The team stated:](https://github.com/matter-labs/era-contracts/commit/95b5c469d)_


_Fixed in PR#2654:_ _<mark>`_applyProxyUpgradeTransition`</mark>_ _decodes the manifest once._

### **N-03 ObjectAnchorLib.requireCode Accepts** **EIP-7702-Delegated Accounts**


<u><mark>`[ObjectAnchorLib.requireCode](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ObjectAnchorLib.sol#L21-L25)`</mark></u> is, by design, the one check the registry runs against the

live addresses an object names. It reverts when the target has no code and accepts anything

else. It guards every path that commits or applies an object. These include the facets,

<mark>`diamondInit`</mark> <mark>,</mark> verifier and genesis upgrade of a <u><mark>`[CTMRelease](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L105-L118)`</mark></u> <mark>.</mark> They also include the

upgrade engine and delegate composer of a <u><mark>`[CTMTransition](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMTransition.sol#L227-L233)`</mark></u> [and of the bootstrap migration.](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapMigration.sol#L173-L178)

The check also guards the new implementation of every <u>[proxy row, and the executors](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L90-L95)</u>

themselves.


Since EIP-7702, an externally owned account can carry a delegation designator. Its code

becomes a 23-byte sequence: <mark>`0xef0100`</mark> followed by a delegate address. Calls to the

account execute the delegate's code. The account's key holder can repoint or clear the

delegation at any time with a new authorization. Such an account has non-empty code and

therefore passes <mark>`requireCode`</mark> <mark>.</mark> Unlike a general proxy, which cannot be told apart from an

ordinary contract on chain, a delegated account is recognisable by the fixed length and prefix

of its code.


If an object names a delegated account, whether through a review mistake or a substituted

address, every on-chain check passes. The account's behaviour remains under the control of a

single key after governance has approved the object. The consequences depend on the role.

For the roles the chain delegatecalls into, an upgrade engine, <mark>`diamondInit`</mark> or genesis

upgrade, the delegate runs with the storage of every chain diamond that executes the edge. As

a proxy row's <mark>`implNew`</mark> <mark>,</mark> it becomes the logic of a core or CTM-domain proxy. As a verifier, it

decides which proofs are accepted. Exploitation requires governance to approve an object

naming such an account. The off-chain package verification is meant to prevent this approval.

The on-chain refusal is cheap.


Consider having <mark>`requireCode`</mark> also reject targets whose code is an EIP-7702 delegation

designator, so that a delegated account can never be installed in any role the registry checks.

Proxies and other indirections remain a matter for off-chain review.


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 26


**_Update:_** _Acknowledged, not resolved. The team stated:_


_Acknowledged. Package verification compares every member’s code with the reviewed_

_build, which a delegation designator can’t match, so on chain we keep only the code-_

_existence check._

### **N-04 Inventory Slot Labels and Slot Order Are** **Not Enforced**


Proxy upgrade manifests carry their rows as <u>[inventories indexed by a domain's contract enum,](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/RegistryTypes.sol#L193-L202)</u>

and the documentation of <u><mark>`[CTMContract](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ContractIdentifiers.sol#L50-L60)`</mark></u> states that "a row in a facet or verifier slot can never

apply". On chain, however, the slot index is only a label: <u><mark>`[toRows](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L55-L63)`</mark></u> checks the inventory length

and drops the index, and <u><mark>`[applyRows](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L121-L148)`</mark></u> upgrades whatever address a row's <mark>`proxy`</mark> field

names, provided the bound <mark>`ProxyAdmin`</mark> administers it. A row placed in the

<mark>`TestnetVerifier`</mark> slot that names the <mark>`ChainTypeManager`</mark> proxy applies exactly as if it

sat in the <mark>`ChainTypeManager`</mark> slot, and the duplicate-row check compares addresses, not

slots. A reviewer who reads a manifest by slot name can therefore misjudge which contract a

row upgrades.


The slot's meaning is enforced off chain instead. The package verifier <u>[resolves each slot's](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/protocol-ops/src/upgrade_verification/registry/rows.rs#L7-L11)</u>

<u>[expected proxy from live state](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/protocol-ops/src/upgrade_verification/registry/rows.rs#L7-L11)</u> through the Bridgehub for the ecosystem domain and through

the CTM for the CTM domain. It refuses a row whose proxy is another contract. The on-chain

code and the identifier documentation, however, present the slot as binding, and neither says

where the check actually lives.


The slot index also silently fixes the application order: rows are applied in enum order. Thus, a

row's <mark>`initializeUpgrade`</mark> runs with lower-indexed proxies already upgraded and higher
indexed ones not yet. This holds for the v35 bundle, whose only reinitializer,

<u><mark>`[L1NativeTokenVault.initializeUpgrade](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/bridge/ntv/L1NativeTokenVault.sol#L291-L298)`</mark></u> <mark>,</mark> reads from the Bridgehub at index 0 and is

itself at index 5. However, nothing documents the constraint, and the append-only enum

leaves no way to reorder it.


Consider documenting both properties where a manifest author and a reviewer will meet them.

In the identifier documentation and the registry design document, state that the slot index is a

label the chain does not bind to an address. State that the package verifier establishes slot

identity against live state. This distinction helps prevent reviewers from mistaking a review of

the on-chain checks alone for a review of slot correctness. Alongside the row semantics, state

that rows apply in enum order and that a reinitializer may only depend on lower-indexed slots.

This makes the ordering constraint part of the review of every new <mark>`initializeUpgrade`</mark> <mark>.</mark>


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 27


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit 8919b24. The team stated:](https://github.com/matter-labs/era-contracts/commit/8919b24a6bff99d044a13b6db7ca15eb04eaf76d)_


_Documented: slot identity is enforced by package verification, and rows apply in enum_

_order, so a reinitializer may only depend on lower-numbered slots._

### **N-05 Pinned Departing Deadlines Are Not** **Checked Against the Clock at Commit**


A <mark>`CTMTransition`</mark> and the bootstrap migration pin the deadline after which their departing

protocol version stops being usable. <u><mark>`[VersionEdgeLib.requireValidEdge](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/VersionEdgeLib.sol#L55-L62)`</mark></u> holds that

deadline to two rules, nonzero and not earlier than the edge's <mark>`upgradeTimestamp`</mark> <mark>,</mark> and

nothing later compares it with the clock: neither the CTM's <u>[transition commit](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L403-L417)</u> nor its <u>[legacy](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L794-L812)</u>

<u>[commit, nor the bootstrap's](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L794-L812)</u> <u><mark>`[validate()](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapMigration.sol#L149-L186)`</mark></u> <mark>.</mark> The deadline is what

<u><mark>`[protocolVersionIsActive](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L545-L572)`</mark></u> reads for a departed version, and <u><mark>`[Committer](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/chain-deps/facets/Committer.sol#L85-L87)`</mark></u> refuses every

batch commit from a chain whose version is no longer active.


An object is built, reviewed and voted on over days or weeks. If it pinned a finite deadline and

that deadline elapsed before the proposal executed, the edge would still commit. In the same

transaction, every chain on the departing version would stop being able to commit batches.

Each chain would remain blocked until its operator upgraded it, a step gated by each chain's

node and prover being ready. The intended way to end a version early is a deliberate

<mark>`setProtocolVersionDeadline`</mark> <mark>;</mark> an elapsed pinned deadline would reach the same state

through scheduling alone.


In the current tooling this cannot happen by accident: every prepare pins

<u><mark>`[type(uint256).max](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/deploy-scripts/upgrade/default-upgrade/UpgradeHelperLib.sol#L29-L31)`</mark></u> as the departing deadline. Replacements copy the deadline they

replace, and finite deadlines are applied afterwards through

<mark>`setProtocolVersionDeadline`</mark> <mark>.</mark> The objects and the CTM nevertheless accept any finite

value, so the guarantee rests on a tooling convention that the contracts do not know about.


Consider rejecting a departing deadline that is already in the past where the edge is

committed. This would let the schedule rule the objects enforce hold on its own rather than by

convention. If an immediate expiry must remain expressible in a single proposal, a

<mark>`setProtocolVersionDeadline`</mark> call following the commit keeps it an explicit decision.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_By design:_ _<mark>`VersionEdgeLib`</mark>_ _allows a past non-zero deadline on purpose for incidents_

_and only refuses zero as a likely defaulted field. Prepares always pin_

_<mark>`type(uint256).max`</mark>_ _<mark>.</mark>_


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 28


### **N-06 Bootstrap Migration Does Not Validate the** **Core Transition**

<mark>`RegistryBootstrapMigration.migrate`</mark> is <u>[deliberately permissionless. The gate is the](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapMigration.sol#L257-L261)</u>

live state, which <u><mark>`[validate](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapMigration.sol#L142-L186)`</mark></u> holds against the manifest. Its documentation states that "the

preconditions are enforced by the object itself, not by call order in a bundle". That holds for

everything inside the CTM domain: both authorities resting on the migration, the executors

governed and bound, and the live protocol version. It also covers the <mark>`ServerNotifier`</mark>

handover, the published L2 bytecodes and the genesis release.


The bootstrap edge, however, also has a core leg. The bundle's second call,

<u><mark>`[CoreUpgradeExecutor.applyL1Upgrade](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapSequence.sol#L102-L110)`</mark></u> <mark>,</mark> swaps the ecosystem singletons before

<mark>`migrate`</mark> runs. The new CTM-domain code and the L2 leg are built against those new

implementations. The migration has no view of this: the <mark>`BootstrapManifest`</mark> carries no core

rows and no reference to the core transition. Only the <u>[sequence contract](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapSequence.sol#L50-L63)</u> pins the core

transition. The <mark>`validate`</mark> function checks only that the ecosystem <mark>`ProxyAdmin`</mark> has

reached the core executor. The <mark>`migrate`</mark> function therefore runs equally well against an

ecosystem whose core leg was skipped, omitted from the bundle or applied from a different

transition. The <mark>`validateApplied`</mark> function does not read the core proxies either. The one

precondition that spans the two domains is enforced by bundle order and off-chain package

verification alone. Every precondition inside the CTM domain is enforced by the object. In the

split-transaction mode the permissionless design allows, there is no core-leg check at all.


Consider pinning the core transition in the <mark>`BootstrapManifest`</mark> <mark>,</mark> as the sequence already

does. Require <mark>`validate`</mark> to check that every row of that transition already sits at its new

implementation, read through the core executor's <mark>`ProxyAdmin`</mark> <mark>.</mark> The core leg then becomes a

state precondition like the rest. The <mark>`validateApplied`</mark> function can confirm the whole edge,

and the sequence contract stops being the only holder of the core transition's address. If the

manifest is meant to stay core-agnostic, consider narrowing the documentation to the CTM

domain. Stating that the core leg is ordered by the bundle would make the division explicit.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit 14ad81d. The team stated:](https://github.com/matter-labs/era-contracts/commit/14ad81d2e0795d9167620f1e6fde4c308b4b6122)_


_Documented:_ _<mark>`validate()`</mark>_ _covers the CTM domain; the core leg is ordered by the_

_single-transaction bundle and verified off-chain._


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 29


### **N-07 Release Protocol Major Version Number Is** **Only Checked on Edges**

The protocol version a chain type manager and its chains run must have a zero major

component: <mark>`VersionEdgeLib.requireValidEdge`</mark> <u>[refuses a non-zero major](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/VersionEdgeLib.sol#L69-L77)</u> on both ends

[of a transition or bootstrap edge, and the genesis upgrade of every chain applies the same](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/BaseZkSyncUpgradeGenesis.sol#L41-L49)

<u>[rule. A genesis release, however, reaches a chain type manager without an edge:](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/BaseZkSyncUpgradeGenesis.sol#L41-L49)</u>

<mark>`ChainTypeManager.initialize`</mark> <u>[copies the release's version](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L288-L292)</u> into <mark>`protocolVersion`</mark> <mark>,</mark>

and neither it nor the <mark>`CTMRelease`</mark> constructor checks the version's shape. A chain type

manager initialised with a release whose version carries a non-zero major therefore deploys

successfully, after which every chain creation reverts inside the genesis upgrade and no

transition departing from it can be constructed. Since any zero-major target compares as

smaller than the stored version, the legacy <mark>`setNewVersionUpgrade`</mark> path cannot move it

forward either, and the only recovery is redeploying the chain type manager.


Consider validating the version's shape in the <mark>`CTMRelease`</mark> constructor, for instance through

a dedicated helper function in <mark>`VersionEdgeLib`</mark> that <mark>`requireValidEdge`</mark> may also use.

This would ensure that a malformed release fails at deployment and the major-version rule lives

in one place.


**_Update:_** _Acknowledged, will resolve. The team stated:_


_Acknowledged. It only affects a fresh CTM deployment and surfaces on its first chain_

_creation. We’ll consolidate the major-version checks when ZKsync OS moves to major_

_1._

### **N-08 Zero Facet Rows Are Not Rejected at** **Release Construction**


The <mark>`CTMRelease`</mark> [constructor rejects a zero address](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L32-L38) for the <mark>`diamondInit`</mark> <mark>,</mark>

<mark>`genesisUpgrade`</mark> and <mark>`verifier`</mark> members of the manifest. The facet rows are not held to

the same rule: <mark>`_requireUniqueFacetRows`</mark> <u>[skips a zero facet address](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L170-L183)</u> instead of refusing it.

A release carrying such a row therefore deploys successfully and is only refused later by

<mark>`validate`</mark> <mark>,</mark> [which requires code at every facet address, when a transition, the bootstrap](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L117)

migration or the chain type manager tries to consume it. The deferral of code checks to

<mark>`validate`</mark> is justified for members that may be deployed in the same transaction as the

release, but the zero address can never acquire code, so a zero facet row is a certain defect at

construction time.


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 30


Consider reverting on a zero facet row in the <mark>`CTMRelease`</mark> constructor, so that the manifest's

member checks are uniform. A defective release would then fail at deployment rather than at

first use.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit 65622a1. The team stated:](https://github.com/matter-labs/era-contracts/commit/65622a1378c54b83abbd1a656b0b3ba3fc63be54)_


_Fixed: the constructor now refuses a zero facet address._

### **N-09 A Re-Pointed ServerNotifier Escapes the** **CTM Executor's Domain Check**


After the engine pinned by a <mark>`ProxyUpgradeTransition`</mark> has run, the

<mark>`CTMUpgradeExecutor`</mark> requires its domain holders to remain unchanged. These are the

owner of its <mark>`ProxyAdmin`</mark> and the owner, pending owner, and proxy admin of both the

<mark>`ChainTypeManager`</mark> and its <mark>`ServerNotifier`</mark> <mark>.</mark> The <mark>`ServerNotifier`</mark> it checks is <u>[the](https://github.com/matter-labs/era-contracts/blob/95b5c469d/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L71-L73)</u>

<u>one the</u> <u><mark>`[ChainTypeManager](https://github.com/matter-labs/era-contracts/blob/95b5c469d/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L71-L73)`</mark></u> <u>[pointed at before the engine ran.](https://github.com/matter-labs/era-contracts/blob/95b5c469d/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L71-L73)</u>


An engine runs as the <mark>`ChainTypeManager`</mark> <mark>'</mark> s owner and can therefore call

<u><mark>`[setServerNotifier](https://github.com/matter-labs/era-contracts/blob/95b5c469d/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L387)`</mark></u> <mark>.</mark> When it points the <mark>`ChainTypeManager`</mark> at a new

<mark>`ServerNotifier`</mark> <mark>,</mark> the check passes as long as the old one is untouched. The check never

reads the new <mark>`ServerNotifier`</mark> <mark>'</mark> s owner, its proxy admin, or the <mark>`ChainTypeManager`</mark> it is

configured with. Wiring a new <mark>`ServerNotifier`</mark> is one of the stated purposes of a release

engine, so this is the case the check is most likely to meet. The only verification left on chain is

the release's own <mark>`_checkPostconditions`</mark> <mark>,</mark> whose content is not prescribed.


Elsewhere the codebase treats this binding as an invariant. The bootstrap migration refuses to

proceed unless <u><mark>`[requireNotifierHandedOver](https://github.com/matter-labs/era-contracts/blob/95b5c469d/l1-contracts/contracts/upgrades/registry/libraries/RegistryAuthorityLib.sol#L91)`</mark></u> holds: the ChainTypeManager points at the

ServerNotifier, the ServerNotifier is configured with that ChainTypeManager, its owner is the

CTM executor, and no ownership nomination is pending. The migration runs the check both

before and after it applies. The <u>[documentation](https://github.com/matter-labs/era-contracts/blob/95b5c469d/docs/registry-driven-upgrades.md#L263-L266)</u> acknowledges this and leaves re-pointing the

ChainTypeManager at another ServerNotifier to the release review. As a result, the check

covers the ServerNotifier only when the engine does not replace it. When the engine does

replace it, the check verifies nothing about the new ServerNotifier, although the same

conditions are enforced on chain during the bootstrap.


Consider reading <mark>`serverNotifierAddress`</mark> again after the engine returns. If it differs from

the address read before, apply <mark>`requireNotifierHandedOver`</mark> and the proxy-admin check

to the new <mark>`ServerNotifier`</mark> <mark>.</mark> The check already exists, and the cost is a few reads on the

one path that replaces the <mark>`ServerNotifier`</mark> <mark>.</mark> The executor would then hold a newly wired


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 31


<mark>`ServerNotifier`</mark> to the same standard the bootstrap applies, instead of leaving it to each

release's <mark>`_checkPostconditions`</mark> <mark>.</mark>


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit ce4836c](https://github.com/matter-labs/era-contracts/commit/ce4836c542dd269479b82189b9250f401b9e0843)_ _[and at commit a3bddcc. The team](https://github.com/matter-labs/era-contracts/commit/a3bddcc7202360ef9bf82616b8eb42b584b736bb)_

_stated:_


_The executor now compares the CTM’s_ _<mark>`serverNotifierAddress()`</mark>_ _and the_

_ServerNotifier’s own_ _<mark>`chainTypeManager()`</mark>_ _as holders. So an engine can no longer_

_point the CTM at another ServerNotifier, or the ServerNotifier at another CTM. Both are_

_governance_ _<mark>`forward`</mark>_ _<mark>s</mark>_ _, as the authority matrix states. We chose this over the re-check_

_you suggest because an upgrade leg has no reason to re-point either. Refusing it also_

_rules out a new notifier with an unreviewed implementation._

### **N-10 CTM Proxy-Admin Holder Check Can Be** **Satisfied After the Proxy Is Moved**


<u><mark>`[ProxyUpgradeExecutorBase._domainHolders](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L117-L125)`</mark></u> reads the CTM proxy's admin through

<u><mark>`[ProxyAdmin.getProxyAdmin](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/dc44c9f1a4c3b10af99492eed84f83ed244203f6/contracts/proxy/transparent/ProxyAdmin.sol#L36-L42)`</mark></u> <mark>.</mark> Once the <mark>`ProxyAdmin`</mark> no longer administers the proxy,

this call is <u>[forwarded to the implementation](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/dc44c9f1a4c3b10af99492eed84f83ed244203f6/contracts/proxy/transparent/TransparentUpgradeableProxy.sol#L84-L106)</u> and returns <mark>`ChainTypeManager`</mark> <mark>'</mark> s own <u><mark>`[admin](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L113)`</mark></u>

role. An engine can therefore set the CTM's <mark>`admin`</mark> role to the <mark>`ProxyAdmin`</mark>

( <u><mark>`[setPendingAdmin](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L354)`</mark></u> <mark>,</mark> then <mark>`upgradeAndCall`</mark> with <u><mark>`[acceptAdmin()](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L363)`</mark></u> <mark>)</mark> and then move the

proxy with <mark>`changeProxyAdmin`</mark> <mark>,</mark> without changing the holders hash.


[This limitation is acknowledged in the design documentation, which leaves calls into the CTM](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/docs/registry-driven-upgrades.md#L262-L266)

and the ServerNotifier to release review. However, the <u>[inline documentation](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L106-L108)</u> states without

qualification that a moved CTM fails the comparison.


Consider including <mark>`IChainTypeManager(_chainTypeManager).admin()`</mark> in the holders

hash, or reverting when it equals the <mark>`ProxyAdmin`</mark> <mark>,</mark> to close this route at the cost of one

external call. In addition, consider updating the inline documentation to reflect this limitation.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit fbd6d32](https://github.com/matter-labs/era-contracts/commit/fbd6d32f0a4c8197eac765065e63660a74d9696c)_ _[and at commit 6a7f899. The team](https://github.com/matter-labs/era-contracts/commit/6a7f89987d7f82d60bf68e2aa6fa39a22ff8ceae)_

_stated:_


_The holders hash now includes the CTM’s_ _<mark>`admin()`</mark>_ _<mark>.</mark>_ _The route you describe, making_

_the ProxyAdmin the CTM’s admin and then moving the proxy, changes the hash, so the_

_leg reverts. A CTM whose admin already is the ProxyAdmin when the leg starts is_

_refused before the engine runs, with its own error_

_(_ _<mark>`ProxyUpgradeCTMAdminIsProxyAdmin`</mark>_ _<mark>)</mark>_ _._ _<mark>`pendingAdmin`</mark>_ _is private, so an_

_engine’s nomination is not seen. In the current contracts the admin role gates only its_


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 32


_own succession, so a nomination grants nothing else; a_ _<mark>`TODO(v36)`</mark>_ _records making it_

_readable or dropping the role. An engine can still change what a proxy under the_

_ProxyAdmin returns, by swapping its implementation or through_ _<mark>`upgradeAndCall`</mark>_

_(rows, the CTM and the ServerNotifier included). That stays with the engine’s review, as_

_N-15 states._

### **N-11 Engine Hooks Share a Mutable Reference to** **the Inventory Applied by applyRows**


In <u><mark>`[DefaultProxyUpgradeEngine.executeUpgrade](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/contracts/upgrades/registry/engines/DefaultProxyUpgradeEngine.sol#L38-L45)`</mark></u> <mark>,</mark> the calldata inventory is copied once

into memory and passed to <mark>`_beforeSwaps`</mark> before being used to build rows for

<u><mark>`[ProxyUpgradeRowLib.applyRows](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L101-L123)`</mark></u> <mark>.</mark> The same memory array is then passed to

<mark>`_afterSwaps`</mark> and <mark>`_checkPostconditions`</mark> <mark>.</mark> Because memory arrays are passed by

reference, any write a release engine's <mark>`_beforeSwaps`</mark> makes to its <mark>`_inventory`</mark> parameter

changes the rows that are subsequently applied.


<mark>`applyRows`</mark> validates the rows it receives, not the rows pinned in the transition. If

<mark>`expectedOldImpl`</mark> is altered, the source check is performed against the altered value. If

<mark>`callInitializeUpgrade`</mark> is cleared, the proxy is upgraded through <mark>`upgrade`</mark> instead of

<mark>`upgradeAndCall`</mark> <mark>,</mark> skipping its <u><mark>`[initializeUpgrade](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/contracts/upgrades/registry/libraries/ProxyUpgradeRowLib.sol#L114-L119)`</mark></u> <u>reinitializer. The final</u>

<mark>`requireRowsApplied`</mark> inside <mark>`applyRows`</mark> also operates on the altered rows. Only the

[executor's own re-check](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L93-L97) compares against the pinned manifest, and it verifies only that each

proxy ends at <mark>`implNew`</mark> <mark>.</mark> As a result, changes to <mark>`implNew`</mark> are detected, but changes to

<mark>`expectedOldImpl`</mark> or <mark>`callInitializeUpgrade`</mark> are not. For example, a hook that reuses

the array as scratch space could leave a proxy upgraded without its reinitializer, and the leg

would still complete.


[Neither the contract nor the design documentation](https://github.com/matter-labs/era-contracts/blob/d9f678900e1bc8286412b78f56d4a9f443983c29/docs/registry-driven-upgrades.md#L236-L241) states whether hooks may modify the

inventory. No production engine currently overrides the hooks, but the contract is explicitly

designed to be inherited by future release engines.


Consider whether modifying the inventory is an intended capability of the hooks. If it is not,

consider passing each hook its own copy of the inventory, or documenting in the hook natspec

that <mark>`_inventory`</mark> must be treated as read-only. If it is intended, consider documenting which

fields a hook may change. Consider also noting that the executor only re-validates <mark>`implNew`</mark> <mark>,</mark>

so changes to <mark>`expectedOldImpl`</mark> and <mark>`callInitializeUpgrade`</mark> must be covered by the

release review.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit 4fdb958](https://github.com/matter-labs/era-contracts/commit/4fdb9589e8c4aaebc178743822dc3551cef94646)_ _[and at commit eee1da9.](https://github.com/matter-labs/era-contracts/commit/eee1da95198aeeb6c0f9881811fa55064ab24dec)_


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 33


### **N-12 GenesisFacet Rows Also Drive Upgrades**

In <mark>`RegistryTypes`</mark> <mark>,</mark> the <mark>`GenesisFacet`</mark> struct <u>[names one facet row of a release, and](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/RegistryTypes.sol#L17-L25)</u>

ReleaseManifest holds these rows as <mark>`genesisFacets`</mark> <mark>.</mark> At chain creation,

<mark>`ReleaseFacetReader.newChainInstallations`</mark> <u>[turns the rows into the genesis](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ReleaseFacetReader.sol#L14-L26)</u>

<u>[diamond cut. The same rows, however, are the only source of facet routing for upgrades:](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/ReleaseFacetReader.sol#L14-L26)</u>

<mark>`TransitionDerivationLib`</mark> <u>[loads the rows of both releases](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/TransitionDerivationLib.sol#L171-L183)</u> of a transition and derives the

diamond cut as their difference, and <mark>`CTMTransition`</mark> <u>[compares the rows](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMTransition.sol#L157)</u> to decide whether

a transition changes routing at all. The "genesis" prefix suggests the rows matter only to newly

created chains, which may lead a reader of a transition to look elsewhere for the facets an

upgraded chain ends up with.


Consider renaming the struct and field to <mark>`ReleaseFacet`</mark> and <mark>`releaseFacets`</mark> <mark>.</mark> This would

reflect that the rows define the facet set of every chain on that release, whether created on it or

upgraded to it.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_Acknowledged. We keep the name to avoid churn across manifests and tooling, and_

_[documented that the rows define the facet set of upgraded chains too.](https://github.com/matter-labs/era-contracts/commit/dd14111b00ae10e9e7c056a913079df1f7af6771)_

### **N-13 The Upgrade Documentation Overstates** **What the Executors Enforce After an Engine Runs**


A domain executor applies a <mark>`ProxyUpgradeTransition`</mark> by <u>[delegatecalling the engine the](https://github.com/matter-labs/era-contracts/blob/95b5c469d/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L76)</u>

<u>[transition pins. The engine runs with the executor's authority, in particular the ownership of the](https://github.com/matter-labs/era-contracts/blob/95b5c469d/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L76)</u>

bound <mark>`ProxyAdmin`</mark> <mark>.</mark> [After the engine returns, the executor requires its own owner and](https://github.com/matter-labs/era-contracts/blob/95b5c469d/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L87)

<u>[pending owner unchanged, the holders of the domain unchanged, and every row at its new](https://github.com/matter-labs/era-contracts/blob/95b5c469d/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L87)</u>

<u>[implementation.](https://github.com/matter-labs/era-contracts/blob/95b5c469d/l1-contracts/contracts/upgrades/registry/executors/ProxyUpgradeExecutorBase.sol#L97)</u>


The registry documentation describes this as a boundary on what an engine can do, stating

[that owner methods of governance-owned ecosystem contracts such as the Bridgehub and](https://github.com/matter-labs/era-contracts/blob/95b5c469d/docs/registry-driven-upgrades.md#L245-L246)

<u>[the asset router are not reachable](https://github.com/matter-labs/era-contracts/blob/95b5c469d/docs/registry-driven-upgrades.md#L245-L246)</u> from an engine. The statement holds for direct calls, since

the executor does not own those contracts. It does not hold for their effect. An engine running

as the core executor can call <mark>`upgradeAndCall`</mark> on the ecosystem <mark>`ProxyAdmin`</mark> for any

proxy under it, with a temporary implementation that writes the proxy's storage, including its

owner slot, and then swap the original implementation back. The checks above pass: the

<mark>`ProxyAdmin`</mark> and the executor keep their owners, and the proxy is not a row. The same

applies to the ChainTypeManager and the ServerNotifier in the CTM domain, whose getters the


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 34


holder check compares while the rest of their storage stays writable. The documentation itself

<u>[acknowledges this](https://github.com/matter-labs/era-contracts/blob/95b5c469d/docs/registry-driven-upgrades.md#L263-L266)</u> a few lines later, which leaves the two statements in contradiction.


No privilege is granted by this. Governance approves the engine as part of the transition, and

could reach the same state through <mark>`forward`</mark> <mark>.</mark> A reviewer of a future release engine may rely

on the first statement and believe the executor would refuse a hook that touches a core proxy.

The risk is that the reviewer gives such a hook less scrutiny than it needs.


Consider replacing the "not reachable" statement with an accurate description of the

boundary. The post-checks catch a hook that hands a governance seat away or leaves a row

at the wrong implementation. Everything else an engine does through the <mark>`ProxyAdmin`</mark> <mark>,</mark>

including changes to the storage of proxies that are not rows, rests on the review of the

engine's code. Consider also noting this in the engine interface, so that it is in front of whoever

writes a release engine.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit 16984d2, 80d3869](https://github.com/matter-labs/era-contracts/commit/16984d28f747bb04ade30007ce2b6aa44ad58837)_ _[and at commit 570892a.](https://github.com/matter-labs/era-contracts/commit/570892add8a5d8789c91e68337eb32ff81c276d4)_

_The team stated:_


_The paragraph now says what the post-checks cover: a hook that hands away a holder_

_or leaves a row off its_ _<mark>`implNew`</mark>_ _<mark>.</mark>_ _Everything else an engine does through the_

_ProxyAdmin rests on the review of the engine’s code. That covers any proxy under the_

_ProxyAdmin: rows, the CTM and the ServerNotifier included. The same note is in_

_<mark>`IProxyUpgradeEngine`</mark>_ _<mark>.</mark>_

### **N-14 Forwarded Calls to Targets Without Code** **Succeed Silently**


<mark>`UpgradeExecutorBase`</mark> is the base of both domain upgrade executors,

<mark>`CoreUpgradeExecutor`</mark> and <mark>`CTMUpgradeExecutor`</mark> <mark>,</mark> which hold the ecosystem's upgrade

permission on behalf of governance. Besides their fixed entrypoints, both expose the

<mark>`forward`</mark> [function, which relays an arbitrary list of calls](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/governance/UpgradeExecutorBase.sol#L32-L46) from the executor to any target. It is

the only route to every owner method the fixed entrypoints do not cover, such as <u>[ownership](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/docs/registry-driven-upgrades.md?plain=1#L413)</u>

<u>[succession,](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/docs/registry-driven-upgrades.md?plain=1#L413)</u> <u><mark>`[ChainTypeManager.replaceUpgradeTransition](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L424-L427)`</mark></u> <mark>,</mark>

<u><mark>`[ChainTypeManager.setProtocolVersionDeadline](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L563)`</mark></u> and the legacy cut-taking functions

<u><mark>`[ChainTypeManager.setNewVersionUpgrade](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L794-L799)`</mark></u> <mark>,</mark>

<u><mark>`[ChainTypeManager.upgradeChainFromVersion](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L821-L825)`</mark></u> and

<u><mark>`[ChainTypeManager.setUpgradeDiamondCut](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L837-L840)`</mark></u> <mark>.</mark> The function performs each call with a raw

call and emits <mark>`CallForwarded`</mark> <mark>.</mark> It does not While the fixed entrypoints check whether each

target holds code, <mark>`UpgradeExecutorBase.forward`</mark> does not.


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 35


The governance contract that owns the executors applies the same rule to its own calls:

<mark>`ProtocolUpgradeHandler._execute`</mark> <u>[refuses a call with non-empty calldata to a target](https://github.com/zksync-association/zk-governance/blob/41ad762d7478c80e1e8c3a2c8cabbdfca9f7ffce/l1-contracts/src/ProtocolUpgradeHandler.sol#L347-L358)</u>

<u>[without code. When a proposal routes a call through](https://github.com/zksync-association/zk-governance/blob/41ad762d7478c80e1e8c3a2c8cabbdfca9f7ffce/l1-contracts/src/ProtocolUpgradeHandler.sol#L347-L358)</u> <mark>`forward`</mark> <mark>,</mark> that check covers only the

executor's own address. The target the executor then calls is checked by nobody.


A forwarded call may target an address that holds no code, such as a <mark>`CREATE2`</mark> address

whose deployment was never sent or a mistyped address. Such a call completes as a

successful proposal step and has no effect. The only trace is the <mark>`CallForwarded`</mark> event.

Since <mark>`forward`</mark> is the path for ownership succession and for repairing a committed transition,

such a silent no-op may surface only when a later operation that depends on it fails.


Consider rejecting, in <mark>`UpgradeExecutorBase.forward`</mark> <mark>,</mark> any call with non-empty calldata

whose target holds no code, mirroring the check in <mark>`ProtocolUpgradeHandler._execute`</mark> <mark>.</mark>

Calls that carry only value to an externally owned account would remain allowed, as they are

today.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit 471f80b. The team stated:](https://github.com/matter-labs/era-contracts/commit/471f80b463529c1764abeb9a316f59c7f9664185)_


_Fixed:_ _<mark>`UpgradeExecutorBase.forward`</mark>_ _now reverts on a call with calldata to a_

_target without code, same as_ _<mark>`ProtocolUpgradeHandler._execute`</mark>_ _<mark>.</mark>_ _Value-only_

_calls are unchanged._

### **N-15 BytecodeInfo Length Is Enforced on Only** **One Upgrade Plan Derivation Path**


Every ZKsync OS force deployment ends in

<mark>`L2GenesisForceDeploymentsHelper.unsafeForceDeploy`</mark> <mark>,</mark> [which requires a bytecode](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/l2-upgrades/L2GenesisForceDeploymentsHelper.sol#L74-L76)

<u>[info of exactly 96 bytes. On L1,](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/l2-upgrades/L2GenesisForceDeploymentsHelper.sol#L74-L76)</u> <u><mark>`[L2PlanLib](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/L2PlanLib.sol)`</mark></u> applies that rule unevenly. The authored delegate

and extras pass through <mark>`_unsafeDeployment`</mark> <mark>,</mark> [which refuses any other length, whereas the](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/L2PlanLib.sol#L100-L105)

release's table rows and system-proxy shell pass through <mark>`_observableHash`</mark> <mark>,</mark> [which only](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/L2PlanLib.sol#L165-L167)

<u>[decodes the triple](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/L2PlanLib.sol#L165-L167)</u> and therefore accepts trailing bytes. The <mark>`CTMRelease`</mark> constructor, which

<u>[checks the table's length](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/objects/CTMRelease.sol#L59-L61)</u> and compares the rows with the force-deployment blob, does not

check the length of a row or of the shell. A table row or shell with trailing bytes is thus

accepted at release construction, at transition or bootstrap construction and at the chain type

manager's commit, and reverts only in the L2 upgrade transaction of every chain crossing an

edge that installs the release. The deploy tooling always encodes the canonical 96 bytes and

the off-chain verification asserts it, so this is a consistency gap rather than a likely failure.


Consider enforcing <mark>`BYTECODE_INFO_LENGTH`</mark> on every non-empty table row and on the shell

in the <mark>`CTMRelease`</mark> constructor, where a defective release can fail at deployment.


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 36


Alternatively, consider enforcing it at least in <mark>`_observableHash`</mark> <mark>,</mark> so that both derivation

paths of <mark>`L2PlanLib`</mark> hold the data to the rule L2 enforces.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit d48ac2a. The team stated:](https://github.com/matter-labs/era-contracts/commit/d48ac2a82937f6720bf25b560e69b36ec6246adf)_


_Fixed:_ _<mark>`CTMRelease`</mark>_ _now requires every non-empty table row and the shell to be_

_exactly_ _<mark>`BYTECODE_INFO_LENGTH`</mark>_ _bytes._

### **N-16 Executor Interfaces Do Not Declare the** **Executors' Bindings**


Each upgrade executor is bound at construction to the contracts whose authority it holds.

Verification reads those bindings from an executor to confirm it acts on the intended domain.

<mark>`CoreUpgradeExecutor`</mark> holds <u>the</u> <u><mark>`[PROXY_ADMIN](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/executors/CoreUpgradeExecutor.sol#L23)`</mark></u> <u>immutable, and</u> <mark>`CTMUpgradeExecutor`</mark>

holds the <u><mark>`[CHAIN_TYPE_MANAGER](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/executors/CTMUpgradeExecutor.sol#L36-L40)`</mark></u> <u>[and](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/executors/CTMUpgradeExecutor.sol#L36-L40)</u> <u><mark>`[CTM_PROXY_ADMIN](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/executors/CTMUpgradeExecutor.sol#L36-L40)`</mark></u> <u>immutables.</u>


The interfaces expose these unevenly. <mark>`ICTMUpgradeExecutor`</mark> <u>[declares](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/executors/ICTMUpgradeExecutor.sol#L25)</u>

<u><mark>`[CHAIN_TYPE_MANAGER](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/executors/ICTMUpgradeExecutor.sol#L25)`</mark></u> but not <mark>`CTM_PROXY_ADMIN`</mark> <mark>,</mark> and <mark>`ICoreUpgradeExecutor`</mark>

declares no binding at all. Every reader of a binding that the interface omits therefore casts to

the concrete contract: <mark>`RegistryAuthorityLib.requireExecutorAuthorities`</mark> <u>[casts](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/RegistryAuthorityLib.sol#L76-L80)</u>

<u>[both executors](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/libraries/RegistryAuthorityLib.sol#L76-L80)</u> to read <mark>`CTM_PROXY_ADMIN`</mark> and <mark>`PROXY_ADMIN`</mark> <mark>,</mark>

<mark>`RegistryBootstrapSequence.actions`</mark> <u>[casts the core executor](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/contracts/upgrades/registry/bootstrap/RegistryBootstrapSequence.sol#L70)</u> for the same reason, and

the deploy scripts do the same in <u><mark>`[DefaultCoreUpgrade.getCoreUpgradeExecutor](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/deploy-scripts/upgrade/default-upgrade/DefaultCoreUpgrade.s.sol#L428-L431)`</mark></u> <mark>,</mark>

<u><mark>`[DeployCTM](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/deploy-scripts/ctm/DeployCTM.s.sol#L415)`</mark></u> and <u><mark>`[AdminFunctions](https://github.com/matter-labs/era-contracts/blob/2d08bdaba67707a9349afabb97c4bb4b53549315/l1-contracts/deploy-scripts/AdminFunctions.s.sol#L141)`</mark></u> <mark>.</mark> The casts tie these readers to the implementation rather

than to the surface the executors publish.


Consider declaring <mark>`PROXY_ADMIN`</mark> in <mark>`ICoreUpgradeExecutor`</mark> and <mark>`CTM_PROXY_ADMIN`</mark> in

<mark>`ICTMUpgradeExecutor`</mark> <mark>,</mark> so that each interface exposes every binding of its executor, and

reading the bindings through the interfaces.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_Acknowledged._

### **N-17 ValidatorTimelock Owner Methods** **Missing From the Upgrade Authority Matrix**


The registry-driven upgrade documentation includes an <u>[authority matrix](https://github.com/matter-labs/era-contracts/blob/48dc76ea3628f82ab80d6c44865737db4dc616fe/docs/registry-driven-upgrades.md#L245-L268)</u> describing how

governance reaches each privileged method once the executors own the CTM domain. It


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 37


covers the ChainTypeManager, the CTM and ecosystem ProxyAdmins, and ServerNotifier.

However, it does not cover the owner methods of the ValidatorTimelock, including the

execution-delay setters <u>[setExecutionDelay](https://github.com/matter-labs/era-contracts/blob/48dc76ea3628f82ab80d6c44865737db4dc616fe/l1-contracts/contracts/state-transition/validators/ValidatorTimelock.sol#L126)</u> [and setChainExecutionDelay. The latter is the only](https://github.com/matter-labs/era-contracts/blob/48dc76ea3628f82ab80d6c44865737db4dc616fe/l1-contracts/contracts/state-transition/validators/ValidatorTimelock.sol#L150)

way to lower a delay that a chain admin has raised through increaseChainExecutionDelay. As a

result, it is unclear whether these methods remain directly callable by governance or must be

reached through an executor's forward after the bootstrap, and what that path means for how

quickly a mistaken delay can be corrected.


Consider stating who owns the <mark>`ValidatorTimelock`</mark> after the bootstrap, and adding its

owner methods to the authority matrix.


**_Update:_** _[Resolved in pull request #2669](https://github.com/matter-labs/era-contracts/pull/2669)_ _[at commit 99c501a. The team stated:](https://github.com/matter-labs/era-contracts/commit/99c501ac1489bfc8f3f25419691e16e0051298f8)_


_Documented: the ValidatorTimelock keeps its own owner (governance), which calls its_

_owner methods directly._


v35 Upgrades Mechanism Redesign Audit − Notes & Additional Information

                                                - 38


## **Conclusion**

The audited changes replace the hand-assembled upgrade proposals of previous releases with

a registry of write-once objects: releases that describe the full state of a protocol version,

transitions that derive the facet cuts and L2 deployments between two releases at

construction, and proxy upgrade inventories applied by executors bound to one domain each.

A one-time bootstrap migration moves an existing ecosystem into this model, and v35 is that

bootstrap for the ZKsync OS <mark>`ChainTypeManager`</mark> <mark>.</mark>


No critical or high severity issues were found. The design is a clear improvement over the

calldata-driven upgrades it replaces: what governance approves is an object whose contents

are fixed and readable, derivation replaces authored bytes wherever a value can be computed

from the two releases, and the executors confine routine governance to a handful of fixed

entrypoints. The design documents are extensive and were, in most cases, accurate to the

code.


We thank the Matter Labs team for the support and responsiveness throughout the

engagement.


v35 Upgrades Mechanism Redesign Audit − Conclusion − 39


## **Appendix**

### **Issue Classification**

OpenZeppelin classifies smart contract vulnerabilities on a 5-level scale:











Critical

High

Medium

Low

Note/Information



**Critical Severity**


This classification is applied when the issue’s impact is catastrophic, threatening extensive

damage to the client's reputation and/or causing severe financial loss to the client or users.

The likelihood of exploitation can be high, warranting a swift response. Critical issues typically

involve significant risks such as the permanent loss or locking of a large volume of users'

sensitive assets or the failure of core system functionalities without viable mitigations. These

issues demand immediate attention due to their potential to compromise system integrity or

user trust significantly.


**High Severity**


These issues are characterized by the potential to substantially impact the client’s reputation

and/or result in considerable financial losses. The likelihood of exploitation is significant,

warranting a swift response. Such issues might include temporary loss or locking of a

significant number of users' sensitive assets or disruptions to critical system functionalities,

albeit with potential, yet limited, mitigations available. The emphasis is on the significant but

not always catastrophic effects on system operation or asset security, necessitating prompt

and effective remediation.


**Medium Severity**


Issues classified as being of medium severity can lead to a noticeable negative impact on the

client's reputation and/or moderate financial losses. Such issues, if left unattended, have a

moderate likelihood of being exploited or may cause unwanted side effects in the system.


v35 Upgrades Mechanism Redesign Audit − Appendix − 40


These issues are typically confined to a smaller subset of users' sensitive assets or might

involve deviations from the specified system design that, while not directly financial in nature,

compromise system integrity or user experience. The focus here is on issues that pose a real

but contained risk, warranting timely attention to prevent escalation.


**Low Severity**


Low-severity issues are those that have a low impact on the client's operations and/or

reputation. These issues may represent minor risks or inefficiencies to the client's specific

business model. They are identified as areas for improvement that, while not urgent, could

enhance the security and quality of the codebase if addressed.


**Notes & Additional Information Severity**


This category is reserved for issues that, despite having a minimal impact, are still important to

resolve. Addressing these issues contributes to the overall security posture and code quality

improvement but does not require immediate action. It reflects a commitment to maintaining

high standards and continuous improvement, even in areas that do not pose immediate risks.


v35 Upgrades Mechanism Redesign Audit − Appendix − 41


