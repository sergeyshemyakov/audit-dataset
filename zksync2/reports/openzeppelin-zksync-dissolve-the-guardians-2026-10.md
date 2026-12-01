### | security

# **Dissolve The** **Guardians Audit**

#### **October 27, 2026**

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


System Overview __________________________________________________________________  5


Security Model and Privileged Roles _________________________________________________  6


Low Severity ______________________________________________________________________  7

L-01 Timelock Role Migration Strands Proposals In Flight On The Current Governor 7

L-02 Security Council Rotation Can Remove Guardians From The Emergency Path Before The Guardians Removal 7

L-03 Governance Signing Application Is Incompatible With the Upgraded Handler and Board 8

L-04 Proposals Created on Redeployed Governors Before Migration Escape the Veto 8

L-05 Superseded Upgrade Messages Remain Executable and Can Reopen the Initializer 9

L-06 Tests and CI Report Coverage the Guardians Removal Does Not Have 9

L-07 Two Interchangeable Redeployed Governor Pairs Are Live and None Is Pinned 10


Notes & Additional Information ____________________________________________________ 11

N-01 Pre-v31 Guardians Retain the L2 Veto Until the Governor Migration Executes 11


Conclusion ______________________________________________________________________ 12


Appendix _______________________________________________________________________ 13

Issue Classification 13


Dissolve The Guardians Audit − Table of Contents − 2


## **Summary**

**Type** Governance


**Timeline** From 2026-10-22
To 2026-10-23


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



**Total Issues** 8 (3 resolved)



**Low Severity Issues** 7 (3 resolved)



**Notes & Additional**
**Information**


**Client Reported**
**Issues**



1 (0 resolved)


0 (0 resolved)



Dissolve The Guardians Audit − Summary − 3


## **Scope**

OpenZeppelin performed a diff audit of <u>[pull request #51](https://github.com/zksync-association/zk-governance/pull/51)</u> [in the zksync-association/zk-](https://github.com/zksync-association/zk-governance)

<u>[governance](https://github.com/zksync-association/zk-governance)</u> repository, covering the changes between base commit <u><mark>`[84c50f5](https://github.com/zksync-association/zk-governance/tree/84c50f54a96515b923c2bec955a107a402ace8bc)`</mark></u> and head

commit <u><mark>`[fdbb05e](https://github.com/zksync-association/zk-governance/tree/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61)`</mark></u>


In scope were the following added or modified files:

```
l1-contracts
└── src
├── interfaces
│  └── IProtocolUpgradeHandler.sol
├── EmergencyUpgradeBoard.sol
├── ProtocolUpgradeHandler.sol
├── ProtocolUpgradeHandlerStateCheck.sol
└── TestnetProtocolUpgradeHandler.sol

```

The diff also deletes the <mark>`Guardians`</mark> contract and its <mark>`IGuardians`</mark> and <mark>`IL2Governor`</mark>

interfaces. The L1 deployment scripts, the L2 governor redeployment scripts and the test files

were not in scope, although some issues in this report concern them.


Dissolve The Guardians Audit − Scope − 4


## **System Overview**

The <mark>`ProtocolUpgradeHandler`</mark> executes ZKsync protocol upgrades on L1. It moves each

proposal from the L2 protocol governor through a legal veto period, an approval stage and an

execution delay. Before this change, the Guardians multisig could extend the legal veto period

and approve an upgrade without the Security Council. The Guardians also co-signed

emergency upgrades with the Security Council and the ZK Foundation, and could propose or

cancel proposals on the L2 governors through an L1 transaction.


The pull request dissolves the Guardians. Their role in the handler passes to the ZK

Foundation, and their L1 path to propose or cancel L2 proposals is deleted without a

replacement. Outside the scope, the pull request also adds scripts that redeploy the

<mark>`ZkTokenGovernor`</mark> and <mark>`ZkGovOpsGovernor`</mark> with the ZK Foundation's Safe on Era as their

veto guardian.


The in-scope changes are:











**Protocol upgrade handler** ( <mark>`ProtocolUpgradeHandler`</mark> <mark>)</mark> : the <mark>`guardians`</mark> role

becomes <mark>`zkFoundation`</mark> <mark>,</mark> together with its modifier, its approval function, its setter, its

events and the fields of the upgrade status. The renamed variables keep their storage

slots. The upgrade state machine and its periods are unchanged.

**Emergency Upgrade Board** ( <mark>`EmergencyUpgradeBoard`</mark> <mark>)</mark> : an emergency upgrade now

requires signatures from the Security Council and the ZK Foundation only.

**State check** ( <mark>`ProtocolUpgradeHandlerStateCheck`</mark> <mark>)</mark> : a new stateless helper meant

to be the first call of an upgrade proposal. It reverts unless the handler's Security Council

and Emergency Upgrade Board match the expected addresses. A reverted execution

leaves the proposal unexecuted, so a proposal can wait for a preceding upgrade that

rotates these roles. The helper does not check the <mark>`zkFoundation`</mark> address.


Dissolve The Guardians Audit − System Overview − 5


## **Security Model and** **Privileged Roles**

**ZK Foundation** ( <mark>`zkFoundation`</mark> <mark>)</mark> : The address is set by <mark>`initialize`</mark> or by

<u><mark>`[updateZkFoundation](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L501)`</mark></u> <mark>,</mark> which only the handler itself can call as part of an executed upgrade.

The ZK Foundation can extend the legal veto period of an upgrade once through

<u><mark>`[extendLegalVeto](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L269)`</mark></u> <mark>.</mark> It can also approve a waiting upgrade through

<u><mark>`[approveUpgradeZkFoundation](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L294)`</mark></u> <mark>.</mark> An upgrade approved this way becomes executable only

after the 30-day wait period and the execution delay. The legal veto itself happens off-chain:

the handler has no function to cancel an upgrade.


**Security Council** ( <mark>`securityCouncil`</mark> <mark>)</mark> : Its powers are unchanged. It can approve an upgrade

without the 30-day wait period and can freeze and unfreeze the protocol.


**Emergency Upgrade Board** ( <mark>`emergencyUpgradeBoard`</mark> <mark>)</mark> : Through

<u><mark>`[executeEmergencyUpgrade](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/EmergencyUpgradeBoard.sol#L54)`</mark></u> <mark>,</mark> it executes an upgrade at once, skipping the veto, approval

and delay stages, and lifts any active freeze. After this change, the signatures of the Security

Council and the ZK Foundation are enough to trigger it. If both are compromised or collude,

they can execute any upgrade without delay. The board stores both signers as immutable

values set at deployment. Rotating either role in the handler does not change who signs

emergency upgrades; that takes a new board and a call to

<mark>`updateEmergencyUpgradeBoard`</mark> <mark>.</mark>


The handler's <mark>`initialize`</mark> function is gated by <mark>`reinitializer(2)`</mark> <mark>,</mark> and on a proxy below

that version any caller can invoke it. Its docstring states that the mainnet and testnet proxies

are already initialized at this version, so their upgrades rotate roles through the <mark>`update*`</mark>

functions instead. The ZK Foundation and the Security Council are assumed to act in the best

interest of the protocol and its users.


Dissolve The Guardians Audit − Security Model and Privileged Roles − 6


## **Low Severity**

### **L-01 Timelock Role Migration Strands Proposals** **In Flight On The Current Governor**

[The token governor migration](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/script/RedeployZkTokenGovernor.ts#L159-L166) [and the GovOps governor migration](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/script/RedeployZkGovOpsGovernor.ts#L133-L140) revoke the proposer,

canceller, and executor roles from the current governor without handling proposals in flight.

Once the batch executes, an operation the current governor already queued cannot be

[executed, cannot be vetoed because the veto covers only pending and active proposals, and](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/src/extensions/GovernorGuardianVeto.sol#L43-L47)

is unknown to the new governor. Proposals still pending, active, or succeeded on the current

governor revert at queue. Passed proposals can therefore be lost, and a re-proposal with the

same description collides with the stranded timelock operation until a further proposal cancels

it.


Consider cancelling outstanding operations within the migration batch, or freezing proposals

on the current governor and asserting at execution that the timelock holds no pending

operations.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_We are acknowledging the issue. We will select a time for this protocol upgrade when_

_the pending proposals queue is empty._

### **L-02 Security Council Rotation Can Remove** **Guardians From The Emergency Path Before The** **Guardians Removal**


The <u><mark>`[RedeploySecurityCouncil](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/scripts/RedeploySecurityCouncil.s.sol#L52-L62)`</mark></u> script reads only the Security Council, the Emergency

Upgrade Board and the ZK Foundation Safe from the handler, and always <u>[deploys an](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/scripts/RedeploySecurityCouncil.s.sol#L107-L114)</u>

<u><mark>`[EmergencyUpgradeBoard](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/scripts/RedeploySecurityCouncil.s.sol#L107-L114)`</mark></u> [that checks only Security Council and ZK Foundation signatures.](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/EmergencyUpgradeBoard.sol#L54-L79)

[Unlike the removal script, it never checks that the handler has already dropped the Guardians.](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/scripts/RemoveGuardians.s.sol#L217-L227)

If a rotation built against a v31 handler is approved, emergency upgrades would no longer

require Guardians signatures while the handler still relies on Guardians for standard upgrades.

Such a rotation would also make a pending removal proposal revert at its <u>[Security Council](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandlerStateCheck.sol#L30)</u>

<u>[check.](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandlerStateCheck.sol#L30)</u>


Dissolve The Guardians Audit − Low Severity − 7


Consider requiring the post-removal handler, for example by requiring <mark>`zkFoundation`</mark> to

succeed, before deploying the two-party board.


**_Update:_** _[Resolved in pull request #54](https://github.com/zksync-association/zk-governance/pull/54/)_ _[at commit 40e7a81.](https://github.com/zksync-association/zk-governance/commit/40e7a811452204f3af9c7183b2428e3db85f0709)_

### **L-03 Governance Signing Application Is** **Incompatible With the Upgraded Handler and** **Board**


The signing application used by the Security Council and the ZK Foundation ( <mark>`zksync-`</mark>

<mark>`upgrade-verification-tool`</mark> <mark>)</mark> still reads <mark>`guardians`</mark> from the handler, a getter the

<u>[upgraded handler no longer exposes. Role resolution fetches the Guardians member list](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L95-L102)</u>

alongside the other roles, so the revert can break sign-in for every visitor. The application also

encodes the five-argument <mark>`executeEmergencyUpgrade`</mark> call, while the <u>[new board](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/EmergencyUpgradeBoard.sol#L54-L59)</u> accepts

four, and it offers no flow for the Foundation Safe to call <u><mark>`[extendLegalVeto](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L269)`</mark></u> or

<u><mark>`[approveUpgradeZkFoundation](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L294)`</mark></u> directly. Until a compatible release ships, emergency

upgrades and approvals cannot be assembled through the tool and require hand-built

signatures and transactions.


Consider releasing an application update with the new handler and board interfaces and Safe
based Foundation flows before the upgrade executes.


**_Update:_** _Acknowledged, will resolve. The team stated:_


_The new governance frontend will support the new signing format._

### **L-04 Proposals Created on Redeployed** **Governors Before Migration Escape the Veto**


The redeployed governors are <u>[deployed standalone](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/script/RedeployZkTokenGovernor.ts#L126-L131)</u> and accept proposals before <u>[the migration](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/script/RedeployZkTokenGovernor.ts#L159-L166)</u>

<u>[grants them timelock roles. Any holder above the 21M ZK threshold can therefore propose on](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/script/RedeployZkTokenGovernor.ts#L159-L166)</u>

them now, and the vote can conclude while the migration proposal is still pending. Since <u>[the](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/src/extensions/GovernorGuardianVeto.sol#L43-L47)</u>

<u>[guardian veto](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/src/extensions/GovernorGuardianVeto.sol#L43-L47)</u> applies only to Pending and Active proposals, a proposal that has already

Succeeded can be queued and executed as soon as the migration executes, and nobody can

cancel it. Because the new governors hold no assets yet, the Foundation and monitoring

tooling are unlikely to be watching them. The <u>[migration tests](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/test/GuardiansRemovalGovernorMigration.t.sol#L108-L165)</u> only create proposals after

migrating.


Dissolve The Guardians Audit − Low Severity − 8


Consider monitoring the redeployed governors from deployment onward and confirming before

the migration executes that the chosen governor has no open or succeeded proposals.

Alternatively, consider deploying the token governor with proposals guarded until the migration

completes.


**_Update:_** _Acknowledged, will resolve. The team stated:_


_Acknowledged. We will monitor the redeployed governors from the moment they are_

_deployed, and before executing the migration we will confirm that the selected governor_

_has no pending, active, or succeeded proposals._

### **L-05 Superseded Upgrade Messages Remain** **Executable and Can Reopen the Initializer**


The <mark>`startUpgrade`</mark> [function accepts any proven message from any caller, and an unstarted](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L244-L265)

message <u>[never expires, so the superseded ZIP-16 messages remain executable. ZIP-16 stage](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L203-L206)</u>

0 upgrades the handler without initializing it. If approved and executed before ZIP-18, it leaves

<u><mark>`[initialize](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L526-L538)`</mark></u> callable by anyone, who can then assign all three roles. After the removal, the

[ZK Foundation alone can approve](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L294-L302) the stale message, which may reinstall the Guardians once

its pending ownerships are restored. The <u>[state check](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandlerStateCheck.sol#L25-L35)</u> does not guard against prior proposals.


Consider starting each superseded message once ZIP-18 stage 0 has executed so that it

expires unapproved, publishing superseded identifiers as do-not-sign to every approving party,

and making this a standard step of each resubmission.


**_Update:_** _Acknowledged, will resolve. The team stated:_


_We agree. We will start the ZIP-16 upgrade only after ZIP-18 has been executed. ZIP-16_

_will expire without signatures._

### **L-06 Tests and CI Report Coverage the** **Guardians Removal Does Not Have**


Several tests pass without checking what they claim.

<u><mark>`[test_RevertWhen_UpdateZkFoundationOnlySelf](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/test/ProtocolUpgradeHandler.t.sol#L617-L620)`</mark></u> calls <mark>`updateSecurityCouncil`</mark> <mark>,</mark>

so the access control of <mark>`updateZkFoundation`</mark> has no negative test. Both mainnet fork

suites use an <u><mark>`[onlyMainnet](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/test/RemoveGuardiansForkTest.t.sol#L59-L65)`</mark></u> <u>modiferi</u> that returns instead of skipping, so they report passes

[with no fork attached, and the ordering tests](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/test/RemoveGuardiansForkTest.t.sol#L185-L208) [return silently once mainnet runs v31. The CI](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/.github/workflows/ci.yml#L1-L8)

<u>[workflow](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/.github/workflows/ci.yml#L1-L8)</u> runs no L1 tests and its push trigger names <mark>`main`</mark> while the default branch is


Dissolve The Guardians Audit − Low Severity − 9


<mark>`master`</mark> <mark>.</mark> [The "already extended"](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L270) [and "already approved"](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/ProtocolUpgradeHandler.sol#L295) reverts are untested, and the scripts

README asks for 12 council members while <mark>`SecurityCouncil`</mark> <u>[requires exactly 8.](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/src/SecurityCouncil.sol#L81)</u>


Consider skipping explicitly with <mark>`vm.skip`</mark> when the fork precondition is absent, correcting

the mislabeled test, adding an L1 test job to CI, and covering the untested revert paths and

script outputs.


**_Update:_** _[Resolved in pull request #54](https://github.com/zksync-association/zk-governance/pull/54)_ _[at commit c49c11e.](https://github.com/zksync-association/zk-governance/commit/c49c11e0eae19421ee6edf24553ca59aac7d04ee)_

### **L-07 Two Interchangeable Redeployed Governor** **Pairs Are Live and None Is Pinned**


Two <mark>`ZkTokenGovernor`</mark> and <mark>`ZkGovOpsGovernor`</mark> pairs are deployed on ZKsync Era with

identical settings. Only the second pair ( <mark>`0x1c52…caff`</mark> <mark>,</mark> <mark>`0xb998…3a8c`</mark> <mark>)</mark> is source-verified,

[and none of the four matches the governor hashes recorded in the repository, which come](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/AllContractsHashes.json#L673-L705)

from a different <mark>`zksolc`</mark> version than the <u><mark>`[governors-deploy](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/foundry.toml#L40-L45)`</mark></u> <u>profile. The token governor's</u>

<u><mark>`[NEW_GOVERNOR](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/script/RedeployZkTokenGovernor.ts#L119-L148)`</mark></u> <u>resume path</u> [and its GovOps counterpart](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/script/RedeployZkGovOpsGovernor.ts#L97-L122) compare only getter values, never

the bytecode, and the GovOps script does not check the type of <mark>`CURRENT_GOVERNOR`</mark> <mark>.</mark>


If the timelock role migration names the unverified pair, the token timelock and its treasury may

be handed to a build that cannot be attested.


Consider recording the intended addresses in the repository, checking the deployed bytecode

hash against the <mark>`governors-deploy`</mark> artifact, asserting the current governor's type, pinning

one compiler version across build, hash file and deployment, and stating that the first pair is

abandoned.


**_Update:_** _[Resolved in pull request #54](https://github.com/zksync-association/zk-governance/pull/54)_ _[at commit 685bf6f](https://github.com/zksync-association/zk-governance/commit/685bf6fde734f4fae95d2a0f6e9bf9da86b69643)_ _[and at commit 649e825. The team](https://github.com/zksync-association/zk-governance/commit/649e8258b6ba3ce19da2a89d339212dd2bbb6851)_

_stated:_


_The latest deployment was built with zksolc 1.5.17, which is the reason for the_

_<mark>`AllContractsHashes.json`</mark>_ _mismatch. Updated the hashes using zksolc 1.5.17._


Dissolve The Guardians Audit − Low Severity − 10


## **Notes & Additional** **Information**

### **N-01 Pre-v31 Guardians Retain the L2 Veto Until** **the Governor Migration Executes**

The Era <mark>`ZkTokenGovernor`</mark> and <mark>`ZkGovOpsGovernor`</mark> hold the alias of the pre-v31

<mark>`Guardians`</mark> contract as their immutable <u><mark>`[VETO_GUARDIAN](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l2-contracts/src/extensions/GovernorGuardianVeto.sol#L13-L48)`</mark></u> <mark>,</mark> although v31 replaces that

contract on L1. It can therefore cancel the <u>[TPP and GAP that move the veto seat](https://github.com/zksync-association/zk-governance/blob/fdbb05e8c7824a80a94bbaf9a09ee283ba556b61/l1-contracts/scripts/README.md#L63-L66)</u> while they are

Pending or Active, leaving the L2 removal dependent on signers without any L1 role.


Consider documenting this residual power in the removal runbook and coordinating with the

pre-v31 Guardians signers before proposing the migration.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_Acknowledged. We are aware that the pre-v31 Guardians alias remains the immutable_

_<mark>`VETO_GUARDIAN`</mark>_ _on the Era governors and can cancel the TPP and GAP while they_

_are Pending or Active._


Dissolve The Guardians Audit − Notes & Additional Information − 11


## **Conclusion**

Pull request #51 dissolves the ZKsync Guardians and hands their role in the

<mark>`ProtocolUpgradeHandler`</mark> to the ZK Foundation. Emergency upgrades now need the

Security Council and the ZK Foundation only. OpenZeppelin audited the L1 contract changes

of the pull request up to commit <mark>`fdbb05e`</mark> <mark>.</mark>


No critical, high or medium severity issues were identified. The contract changes are small.

They rename the Guardians role in the handler, drop the Guardians signature from emergency

upgrades, delete the Guardians contract and add a helper that checks the handler's roles. The

handler's storage layout is preserved. Most of the reported issues concern the migration

around these contracts, such as the order of its steps and the state that exists while it is in

progress.


The Matter Labs team was responsive throughout the engagement.


Dissolve The Guardians Audit − Conclusion − 12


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


Dissolve The Guardians Audit − Appendix − 13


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


Dissolve The Guardians Audit − Appendix − 14


