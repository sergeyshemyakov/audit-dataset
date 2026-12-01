### | security

# **v.34 Multi-Proof** **Verification Audit**

#### **November 13, 2026**

_This document has been prepared solely for the named client and it may not be relied upon by any_
_third parties. The content in this document is provided for informational purposes only and does not_
_constitute professional advice of any kind. Security assessments are limited by factors such as scope,_
_time, and techniques used and therefore this document does not constitute a certification, guarantee,_
_or warranty regarding the proper functioning of any system or the absence of security vulnerabilities._


Copyright © 2026 Zeppelin Group Ltd.


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  3


Scope ____________________________________________________________________________  4


System Overview __________________________________________________________________  6

Multi-Proof Verification 6

Other Changes 7


Security Model and Trust Assumptions _______________________________________________  8


Notes & Additional Information ____________________________________________________ 10

N-01 Upgrade Initializer Is Not Bound to the Chain Type Manager It Was Prepared For 10

N-02 Unused INTEROP_CENTER Immutable in ChainTypeManager 11

N-03 verificationKeyHash Does Not Reflect the ZiSK Verification Keys 11

N-04 Two Active ZKsync OS Chains Remain on the Legacy Ecosystem 12

N-05 Proofs Are Copied Into Memory Before External Calls 12


Conclusion ______________________________________________________________________ 13


Appendix _______________________________________________________________________ 14

Issue Classification 14


v.34 Multi-Proof Verification Audit − Table of Contents − 2


## **Summary**

**Type** Layer 2 & Rollups


**Timeline** From 2026-10-08
To 2026-10-16


**Languages** Solidity
Rust



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



0 (0 resolved)


0 (0 resolved)


0 (0 resolved)



**Total Issues** 5 (1 resolved)



**Low Severity Issues** 0 (0 resolved)



**Notes & Additional**
**Information**


**Client Reported**
**Issues**



5 (1 resolved)


0 (0 resolved)



v.34 Multi-Proof Verification Audit − Summary − 3


## **Scope**

[OpenZeppelin performed an audit of the matter-labs/era-contracts](https://github.com/matter-labs/era-contracts) repository, covering the

changes introduced by:











<u>[PR #2431, the](https://github.com/matter-labs/era-contracts/pull/2431)</u> <mark>`draft/v0.34.0`</mark> tracking pull request, from base commit <u><mark>`[d2ba106](https://github.com/matter-labs/era-contracts/tree/d2ba106b09389490068afc814b5656fb22af03b5)`</mark></u> to

head commit <u><mark>`[441c1d8](https://github.com/matter-labs/era-contracts/tree/441c1d82a1f6ba0f9c234e8ac23c9d1a252ccf20)`</mark></u> <mark>;</mark>


<u>[PR #2593, merged into](https://github.com/matter-labs/era-contracts/pull/2593)</u> <mark>`draft/v0.34.0`</mark> and reviewed at commit <u><mark>`[fc75ad1](https://github.com/matter-labs/era-contracts/tree/fc75ad197690a7cd7ff63a109822ee7c175c95aa)`</mark></u> <mark>.</mark>


<u>[PR #2598, merged into](https://github.com/matter-labs/era-contracts/pull/2598)</u> <mark>`draft/v0.34.0`</mark> and reviewed at commit <u><mark>`[54a5a42](https://github.com/matter-labs/era-contracts/pull/2598/changes/54a5a42865a9a56892eb4f78fd0cdc68c6820558)`</mark></u> <mark>.</mark>



In scope were the following files:

```
l1-contracts/contracts/
├── state-transition/
│  ├── verifiers/
│  │  ├── MultiProofVerifier.sol
│  │  ├── ZiskVerifier.sol
│  │  └── ZKsyncOSVerifier.sol
│  ├── chain-interfaces/
│  │  ├── IZiskVerifier.sol
│  │  ├── IZiskSnarkPlonkVerifier.sol
│  │  ├── IZKsyncOSVerifier.sol
│  │  ├── IAdmin.sol
│  │  ├── IGetters.sol
│  │  ├── ICommitter.sol
│  │  └── IExecutor.sol
│  ├── chain-deps/
│  │  ├── ZKChainStorage.sol
│  │  ├── DiamondInit.sol
│  │  └── facets/
│  │    ├── Admin.sol
│  │    ├── Getters.sol
│  │    ├── Committer.sol
│  │    ├── Executor.sol
│  │    ├── Mailbox.sol
│  │    └── ZKChainBase.sol
│  ├── libraries/
│  │  ├── BatchDecoder.sol
│  │  └── TransactionValidator.sol
│  └── ChainTypeManager.sol
├── upgrades/
│  ├── BaseZkSyncUpgrade.sol
│  ├── DefaultUpgradeZKsyncOS.sol
│  ├── L1GenesisUpgrade.sol
│  └── V34UpgradeZKsyncOS.sol

```


v.34 Multi-Proof Verification Audit − Scope − 4


```
├── governance/ServerNotifier.sol
├── bridge/ntv/L2NativeTokenVault.sol
├── core/bridgehub/BridgehubBase.sol
└── common/
├── Config.sol
└── L1ContractErrors.sol

```

After the audit ended, the Matter Labs team asked us to review three more changes, merged in

sequence into the <mark>`draft/v0.34.0`</mark> [branch of the matter-labs/era-contracts](https://github.com/matter-labs/era-contracts) repository:









<u>[Pull request #2670, merged at commit](https://github.com/matter-labs/era-contracts/pull/2670)</u> <u><mark>`[42a5c41](https://github.com/matter-labs/era-contracts/commit/42a5c41a7bf2add7941c2e1bfdf28c9548509e87)`</mark></u>

<u>[Pull request #2676, merged at commit](https://github.com/matter-labs/era-contracts/pull/2676)</u> <u><mark>`[70a0573](https://github.com/matter-labs/era-contracts/commit/70a057312883b31cdf051dcaf9493268e041d695)`</mark></u>

<u>[Pull request #2678, merged at commit](https://github.com/matter-labs/era-contracts/pull/2678)</u> <u><mark>`[f94270b](https://github.com/matter-labs/era-contracts/commit/f94270bb302a0efc1b0b35a8f398727ba08562de)`</mark></u>



v.34 Multi-Proof Verification Audit − Scope − 5


## **System Overview**

Protocol version v34 adds a second, independent proof system to the ZKsync OS settlement

contracts. It also completes the removal of EraVM support from the L1 contracts and adds

several chain-configuration and priority-mode changes.

### **Multi-Proof Verification**


Up to and including v33, ZKsync OS batches were verified with a single proof system,

Airbender, through <mark>`ZKsyncOSVerifier`</mark> and its PLONK backend. v34 adds ZiSK as a

second, independent prover. A batch range can now be required to carry two proofs of the

same state transition, so that a soundness bug in one proof system alone is not enough to

settle an invalid batch.











**<mark>`MultiProofVerifier`</mark>** is the verifier installed for a protocol version that uses multi
proof verification. It wraps two immutable sub-verifiers: the Airbender verifier (a

<mark>`ZKsyncOSVerifier`</mark> <mark>)</mark> and the ZiSK range verifier. For each call, it reads the calling

chain's <mark>`disabledProofSystems`</mark> mask and derives the required proof format:

**type 5** (Airbender and ZiSK) by default, encoded as <mark>`[5, 0, N,`</mark>

<mark>`airbenderProof(N), ziskProof(24)]`</mark> <mark>;</mark>

**type 2** (Airbender only) when the chain admin has disabled ZiSK.



A proof in the other format is rejected, so a submitted ZiSK component is never silently

ignored.









**<mark>`ZKsyncOSVerifier`</mark>** remains the Airbender verifier. It folds the batch public inputs into

a single value, checks the reserved carried-hash slot, and forwards the PLONK proof to

its backend. It now also implements <mark>`getProofMode`</mark> (always type 2) and

<mark>`isTestnetVerifier`</mark> <mark>.</mark>


**<mark>`ZiskVerifier`</mark>** verifies one aggregated ZiSK proof for the whole batch range. It does

not read any public values from the proof. Instead it **reconstructs** the 576-byte public
values preimage from three pinned constants and the batch public inputs:


  - the inner program's verification key, combined in a binding digest with the self
contained hash chain of the batch commitments;


v.34 Multi-Proof Verification Audit − System Overview − 6


  - the aggregator program's verification key;

  - the <mark>`rootCVadcopFinal`</mark> root.


It then checks the proof against the single public signal <mark>`sha256(publicValues) mod`</mark>

`r` using an external snarkJS PLONK verifier. Since both proofs are checked against the

same batch commitments, they are bound to the same state transition.


**Configuration.** Chain admins switch ZiSK on and off through

<mark>`Admin.setProofSystemStatus`</mark> <mark>;</mark> Airbender cannot be disabled. The change takes

effect immediately, including for batches that are committed but not yet proven.

<mark>`Getters.getProofMode`</mark> reports the proof format the chain currently accepts. The

<mark>`ZiskVerifier`</mark> contract is generated from the pinned values by the Rust <mark>`verifier-`</mark>

<mark>`gen`</mark> tool.


### **Other Changes**

















**Batch commitment.** The stored batch commitment is now the full proof public input,
```
keccak256(previousState ‖ newState ‖ chainConfigHash ‖
```

<mark>`batchOutputHash)`</mark> <mark>,</mark> computed at commit time and passed directly to the verifier. Each

committed batch is therefore tied to the chain configuration that was in force when it was

committed.

**Chain configuration.** Two new chain-config options, L1 transaction filtering and large

contracts, are included in the chain config hash and can be set by the chain admin.

**Priority transactions.** The priority transaction gas limit is capped at 2^24.

<mark>`V34UpgradeZKsyncOS`</mark> lowers existing chains' limits to this value, and upgrade

transactions are validated against a separate constant.

**Priority mode.** <mark>`permanentlyAllowPriorityMode`</mark> is now incompatible with L1

transaction filtering and with paused deposits (PR #2593), and these conflicts are

checked in both orders.

**EraVM removal.** The EraVM-specific paths are removed throughout: the Era commit

logic, precommitments, transaction overhead and minimum-gas rules, factory

dependencies in L1 **_→_** L2 requests, the Era verifiers, and the Era fields in <mark>`DiamondInit`</mark> /

<mark>`InitializeData`</mark> <mark>.</mark> The separate ZKsync OS variants of <mark>`ChainTypeManager`</mark> and

<mark>`L2NativeTokenVault`</mark> are merged into single contracts.

**Upgrade scheduling.** <mark>`ServerNotifier`</mark> can consult an optional per-version

precondition checker before a chain admin schedules an upgrade.


v.34 Multi-Proof Verification Audit − System Overview − 7


## **Security Model and Trust** **Assumptions**

The following privileged roles and operational procedures are assumed to behave correctly.

Several issues in this report describe what happens when these assumptions do not hold.


**Privileged roles**











**Governance** (the CTM owner and ecosystem owner) is trusted to install correct verifiers,

chain-creation parameters and upgrades. On the v33 mainnet ecosystem deployed on

2026-09-03, governance has no timelock ( <mark>`minDelay = 0`</mark> <mark>)</mark>, and its owner and security

council are the same multisig.


**Chain admins** are trusted not to disable ZiSK in order to settle batches that only

Airbender would accept. The two-proof guarantee only holds as long as the chain admin

keeps ZiSK enabled, including while batches are pending and while priority mode is

active.


**Chain operators** are trusted to use a server, prover and runtime that match the on-chain

proof mode and chain configuration.



**Verifier configuration**











The pinned ZiSK verification keys and the deployed snarkJS PLONK backend are

assumed to correspond to the same ZiSK release, setup and hash family. Nothing on
chain links the backend to the pinned keys.


<mark>`ZiSK_vk.json`</mark> is assumed to contain canonical field elements in the expected byte

order, and not the stand-in aggregator key.


The ZiSK prover is assumed to be able to prove every pending batch whenever ZiSK is

re-enabled.



**Upgrade procedure**







Before each chain's v34 upgrade, all of its committed batches must be executed, since

batches committed in the old format cannot be proven under the new commitment.


v.34 Multi-Proof Verification Audit − Security Model and Trust Assumptions −

8


Chains with a pending genesis upgrade transaction (such as Cari, chain ID 20250714)

must commit and execute their first batch before any v33 deadline is enforced.


The CTM implementation and the new chain-creation parameters <mark>(</mark> <mark>`DiamondInit`</mark> and

genesis) must be updated in the same governance operation.


The <mark>`ServerNotifier`</mark> upgrade must be performed through its own owner, the

ChainAdmin, separately from the governance bundle.


Upgrade precondition checkers must be registered before scheduling for the affected

version opens.


After the upgrade, chain admins must set the new configuration fields to their intended

values before the first v34 commit, namely the proof mode and L1 transaction filtering.

These fields default to zero on existing chains.


Integrators must be informed of the lower priority transaction gas limit and of the change

in meaning of <mark>`commitment`</mark> in events and relayed messages.



**Deployment scope**











Multi-proof verification is deployed on L1 only. Chain migrations to Gateway are

assumed to remain disabled; otherwise a chain would lose the ZiSK check and its proof
mode setting.


Legacy EraVM chains are assumed never to receive these facets, since the EraVM
specific checks have been removed.


The <mark>`BeaconProxy`</mark> creation code embedded in <mark>`L2NativeTokenVault`</mark> is assumed to

stay the same across builds. Bridged-token addresses depend on it.


v.34 Multi-Proof Verification Audit − Security Model and Trust Assumptions −

9


## **Notes & Additional** **Information**

### **N-01 Upgrade Initializer Is Not Bound to the Chain** **Type Manager It Was Prepared For**

The upgrade function of <mark>`DefaultUpgradeZKsyncOS`</mark> which <mark>`V34UpgradeZKsyncOS`</mark>

<u>[extends and sets as the init target of the upgrade cut, previously](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/deploy-scripts/upgrade/v34/CTMUpgrade_v34.s.sol#L64)</u> <u>[passed the chain's](https://github.com/matter-labs/era-contracts/blob/0efa1dd07c556fe9dc43923a7c856167c0d3a558/l1-contracts/contracts/upgrades/DefaultUpgradeZKsyncOS.sol#L34)</u>

<u><mark>`[zksyncOS](https://github.com/matter-labs/era-contracts/blob/0efa1dd07c556fe9dc43923a7c856167c0d3a558/l1-contracts/contracts/upgrades/DefaultUpgradeZKsyncOS.sol#L34)`</mark></u> <u>flag</u> [to L2UpgradeTxLib, which reverted unless the flag was set. This prevented a](https://github.com/matter-labs/era-contracts/blob/0efa1dd07c556fe9dc43923a7c856167c0d3a558/l1-contracts/contracts/upgrades/L2UpgradeTxLib.sol#L79)

ZKsync OS upgrade from being executed by a chain of a different type. The <u>[current upgrade](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/upgrades/DefaultUpgradeZKsyncOS.sol#L21-L40)</u>

<u>[function](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/upgrades/DefaultUpgradeZKsyncOS.sol#L21-L40)</u> no longer performs any check on the chain it runs on. The only remaining safeguard is

[the isZKsyncOS check in the preparation script, which runs off-chain.](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/deploy-scripts/upgrade/v34/CTMUpgrade_v34.s.sol#L26)


[On-chain, nothing else inspects the cut. The Era chain type manager stores whatever cut its](https://github.com/matter-labs/era-contracts/blob/84fd49636ac5c5c08c825e6aa8023bc84753e181/l1-contracts/contracts/state-transition/ChainTypeManagerBase.sol#L432-L454)

<u>[owner commits, and Era chains only check that the executed cut matches the committed](https://github.com/matter-labs/era-contracts/blob/84fd49636ac5c5c08c825e6aa8023bc84753e181/l1-contracts/contracts/state-transition/ChainTypeManagerBase.sol#L432-L454)</u>

<u>[hash. Both the ZKsync OS and the Era upgrade lines move their chain type managers from v33](https://github.com/matter-labs/era-contracts/blob/84fd49636ac5c5c08c825e6aa8023bc84753e181/l1-contracts/contracts/state-transition/chain-deps/facets/Admin.sol#L538-L569)</u>

to v34, and the same governance prepares and signs both packages. If the ZKsync OS cut

were committed on the Era chain type manager, Era chains would install the ZKsync OS facets,

verifier and upgrade transaction. They would stop being able to commit batches until

governance restored their facets. The same applies between the two ZKsync OS chain type

managers registered on separate Bridgehubs on mainnet.


Consider binding each upgrade initializer to the chain type manager it was prepared for. For

example, store the expected chain type manager address as an immutable and require

<u><mark>`[s.chainTypeManager](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/chain-deps/ZKChainStorage.sol#L187)`</mark></u> to match it in <mark>`upgrade`</mark> <mark>.</mark> This would enforce on-chain that a cut

prepared for one chain type manager cannot be executed by the chains of another, without

relying on chain-type-specific state.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_Acknowledged. From v35,_ _<mark>`RegistryBootstrapMigration.migrate`</mark>_ _commits the_

_bootstrap cut on its own manifest's CTM; governance never hands that cut to a CTM._

_Also, for new ecosystem (the only one running v34+) we only have one CTM so far, but it_

_seems not relevant even for defence-in-depth, having the upcoming new upgrade_

_system in mind._


v.34 Multi-Proof Verification Audit − Notes & Additional Information − 10


### **N-02 Unused INTEROP_CENTER Immutable in** **`ChainTypeManager`**

The <mark>`ChainTypeManager`</mark> contract declares the <u><mark>`[INTEROP_CENTER](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L61)`</mark></u> <u>immutable</u> [and sets it](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L136-L143)

<u>from the</u> <u><mark>`[_interopCenter](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L136-L143)`</mark></u> <u>constructor parameter. Its only consumer was the chain-</u>

initialization data built in <mark>`createNewChain`</mark> <mark>,</mark> [and that data no longer includes the interop](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L621-L634)

<u>[center. The immutable is not read anywhere else in the codebase. Deployers nevertheless still](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/ChainTypeManager.sol#L621-L634)</u>

supply a value, for example the <u>[Gateway CTM deployer passes](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/chain-deps/gateway-ctm-deployer/GatewayCTMDeployerCTM.sol#L77)</u> <u><mark>`[L2_INTEROP_CENTER_ADDR](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/chain-deps/gateway-ctm-deployer/GatewayCTMDeployerCTM.sol#L77)`</mark></u> <mark>.</mark>

This keeps a constructor input and a public getter that no longer affect behavior.


Consider removing the <mark>`INTEROP_CENTER`</mark> immutable and its constructor parameter, or

documenting why it is retained.


**_Update:_** _Acknowledged, will resolve. The team stated:_


_Acknowledged. Will be addressed within the v35 version._

### **N-03 verificationKeyHash Does Not Reflect** **the ZiSK Verification Keys**


The <u><mark>`[verificationKeyHash](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/verifiers/MultiProofVerifier.sol#L111-L114)`</mark></u> function of <mark>`MultiProofVerifier`</mark> only returns the hash of

the Airbender key from <mark>`AIRBENDER_VERIFIER`</mark> <mark>,</mark> even though <u><mark>`[IVerifier](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/chain-interfaces/IVerifier.sol#L21-L23)`</mark></u> documents it as a

hash of "the runtime loaded verification keys". As a result, replacing <mark>`ZISK_RANGE_VERIFIER`</mark>

or rotating its pinned program keys does not change the returned value. Moreover, a

<mark>`MultiProofVerifier`</mark> cannot be distinguished from a plain <u><mark>`[ZKsyncOSVerifier](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifier.sol#L86-L88)`</mark></u> using the

same Airbender key.


Consider documenting that <mark>`verificationKeyHash`</mark> only covers the Airbender key, and

exposing a getter that also covers the ZiSK side, such as a combined hash including

<u><mark>`[ZiskVerifier.verificationKeyHash](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/verifiers/ZiskVerifier.sol#L186-L189)`</mark></u> <mark>.</mark>


**_Update:_** _Acknowledged, not resolved. The team stated:_


_The_ _<mark>`verificationKeyHash`</mark>_ _function can just return the Airbender key. The ZiSK side_

_can already be read through the public_ _<mark>`ZISK_RANGE_VERIFIER()`</mark>_ _getter, whose_

_<mark>`verificationKeyHash()`</mark>_ _covers its pinned program keys, and our server reads it_

_that way._


v.34 Multi-Proof Verification Audit − Notes & Additional Information − 11


### **N-04 Two Active ZKsync OS Chains Remain on** **the Legacy Ecosystem**

ZKsync OS chains 1942323 and 88629869 are still registered on the legacy Bridgehub

<u>[0x303a…5213. The Era chains also live on this ecosystem. Both chains are at protocol version](https://etherscan.io/address/0x303a465B659cBB0ab36eE643eA362c509EEb5213)</u>

v0.30.1. They have been neither upgraded to v0.33.0 nor moved to the new ecosystem behind

[Bridgehub 0xee29…3027. Both chains are still in active use. As of L1 block 26182492, chain](https://etherscan.io/address/0xee293fd09348e22cde4cfc7c1dde82953fc33027)

1942323 executed 240 batches in the preceding 30 days, about eight per day, and receives

priority requests roughly every hour. Chain 88629869 executed 81 batches over the same

period, about twelve per week. These chains will therefore keep running on the legacy

contracts shared with Era.


Consider documenting whether these chains are expected to be upgraded, migrated to the

new ecosystem, or retired.


**_Update:_** _Acknowledged, will resolve. The team stated:_


_Acknowledged. That is expected, these chains are under the process of being moved to_

_a new ecosystem via regenesis._

### **N-05 Proofs Are Copied Into Memory Before** **External Calls**


<u>[MultiProofVerifier._verifyMultiProof](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/verifiers/MultiProofVerifier.sol#L126)</u> copies the <u>[Airbender](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/verifiers/MultiProofVerifier.sol#L154-L157)</u> [and ZiSK](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/verifiers/MultiProofVerifier.sol#L172-L175) sub-proofs from calldata into

new memory arrays, element by element. The Airbender sub-proof is then copied again by

<u>[ZKsyncOSVerifier._extractZKsyncOSProof](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifier.sol#L108-L118)</u> before it reaches the PLONK verifier. These arrays

are only passed to external calls whose <u>[verify parameters are calldata. The arguments are ABI-](https://github.com/matter-labs/era-contracts/blob/fc75ad197690a7cd7ff63a109822ee7c175c95aa/l1-contracts/contracts/state-transition/chain-interfaces/IVerifier.sol#L19)</u>

encoded in either case, so the copies only add gas: about 22,000 gas per multi-proof

verification in MultiProofVerifier alone for a standard Airbender proof.


Consider passing calldata slices directly to the sub-verifiers.


**_Update:_** _[Resolved in pull request #2620.](https://github.com/matter-labs/era-contracts/pull/2620)_


v.34 Multi-Proof Verification Audit − Notes & Additional Information − 12


## **Conclusion**

The audited changes make up the v34 release of the ZKsync OS contracts. They remove the

remaining EraVM support from the ZKsync OS codebase, and commit each chain's runtime

configuration to the batch proof through a chain-configuration hash. They also introduce multi
proof verification, which requires every batch to be proven by both Airbender and ZiSK unless

a chain switches ZiSK off. Other changes include a cap on the gas limit of L1 **_→_** L2 transactions

together with the upgrade step that clamps existing limits, a reusable default L2 upgrade,

additional preconditions for the <mark>`ServerNotifier`</mark> and Priority Mode, and updated

verification keys.


No critical, high, medium or low severity issues were identified. The reported notes cover a

missing on-chain binding between an upgrade initializer and the chain type manager it was

prepared for, the information exposed by <mark>`verificationKeyHash`</mark> for multi-proof verifiers,

unnecessary gas costs in proof handling, an unused immutable, and two active ZKsync OS

chains that remain on the legacy ecosystem.


The changes were well structured and accompanied by thorough protocol documentation and

tests. The Matter Labs team is appreciated for their responsiveness and for the detailed

answers provided throughout the review.


v.34 Multi-Proof Verification Audit − Conclusion − 13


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


v.34 Multi-Proof Verification Audit − Appendix − 14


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


v.34 Multi-Proof Verification Audit − Appendix − 15


