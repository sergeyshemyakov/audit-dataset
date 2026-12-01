### | security

# **Protocol** **Upgrade Council** **Governors Audit**

#### **November 11, 2026**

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

Council Governor 5

Veto Governor 5


Security Model and Trust Assumptions _______________________________________________  6

Privileged Roles 7


Notes & Additional Information ______________________________________________________  9

N-01 Misleading Canceled State For Revivable Council Proposals 9

N-02 Stale Council ETA After Veto Period Extension 10

N-03 Council Queuing Blocked By Veto Proposal Threshold 10


Conclusion ______________________________________________________________________ 12


Appendix _______________________________________________________________________ 13

Issue Classification 13


Protocol Upgrade Council Governors Audit − Table of Contents − 2


## **Summary**

**Type** Governance


**Timeline** From 2026-11-06
To 2026-11-06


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



**Total Issues** 3 (3 resolved)



**Low Severity Issues** 0 (0 resolved)



**Notes & Additional**
**Information**


**Client Reported**
**Issues**



3 (3 resolved)


0 (0 resolved)



Protocol Upgrade Council Governors Audit − Summary − 3


## **Scope**

[OpenZeppelin audited the zksync-association/zk-governance](https://github.com/zksync-association/zk-governance) repository at commit <u><mark>`[9767a12](https://github.com/zksync-association/zk-governance/tree/9767a12671abcfbffe0aa3767ceefb61db3c11c7)`</mark></u> <mark>.</mark>


In scope were the following files:

```
l2-contracts/council
└── src
├── ZkProtocolUpgradeCouncilGovernor.sol
└── ZkProtocolUpgradeVetoGovernor.sol

```

[Both contracts extend the ScopeLift council-governance](https://github.com/ScopeLift/council-governance/tree/6c6cb36e834958a0cf3bb925087a04074b12c6f0) library, pinned as a submodule at

commit <mark>`6c6cb36`</mark> <mark>,</mark> which in turn builds on OpenZeppelin Contracts v5.4. The library was read

for context and treated as audited and correct. The deployment and migration scripts, the tests

and the rest of the repository were not in scope.


Protocol Upgrade Council Governors Audit − Scope − 4


## **System Overview**

The two contracts form the L2 half of the ZKsync protocol upgrade process. A protocol

upgrade starts as a proposal on ZKsync Era, passes a council approval stage and a token

holder veto stage, and ends as a message to the <mark>`ProtocolUpgradeHandler`</mark> on L1, which

applies its own legal veto period, approvals and execution delay before the upgrade runs. Both

contracts are thin: each overrides a handful of virtual functions of its ScopeLift base and leaves

the proposal lifecycle, vote counting and timelock integration to the library.

### **Council Governor**


<mark>`ZkProtocolUpgradeCouncilGovernor`</mark> is the entry point. Its voting token is a non
transferable seat token whose per-member balance is capped at one seat, and the number of

seats needed to create a proposal is a deployment parameter of the inherited settings. The

[contract fixes the quorum and the super-quorum at one seat, read from the seat token's cap at](https://github.com/zksync-association/zk-governance/blob/9767a12671abcfbffe0aa3767ceefb61db3c11c7/l2-contracts/council/src/ZkProtocolUpgradeCouncilGovernor.sol#L60)

<u>[construction,](https://github.com/zksync-association/zk-governance/blob/9767a12671abcfbffe0aa3767ceefb61db3c11c7/l2-contracts/council/src/ZkProtocolUpgradeCouncilGovernor.sol#L60)</u> [and makes every proposal count as succeeded, so the first FOR vote from any](https://github.com/zksync-association/zk-governance/blob/9767a12671abcfbffe0aa3767ceefb61db3c11c7/l2-contracts/council/src/ZkProtocolUpgradeCouncilGovernor.sol#L88)

member moves a proposal to the succeeded state and closes voting. AGAINST and ABSTAIN

votes are recorded but have no effect. The inherited fraction-of-supply quorum setters are

<u>[overridden to accept only zero. The proposer may cancel while the proposal is pending. Once](https://github.com/zksync-association/zk-governance/blob/9767a12671abcfbffe0aa3767ceefb61db3c11c7/l2-contracts/council/src/ZkProtocolUpgradeCouncilGovernor.sol#L95)</u>

[succeeded, anyone may queue it, which creates the same proposal on the veto governor, and](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L138)

[once the veto stage has passed, anyone may execute it, which forwards execution to the veto](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L159)

<u>[governor. The council governor reports a forwarded proposal's state by reading the veto](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L159)</u>

governor.

### **Veto Governor**


<mark>`ZkProtocolUpgradeVetoGovernor`</mark> runs the second stage. Only the council governor can

<u>[propose](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/BasicCouncilVetoGovernor.sol#L207)</u> [and execute](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/BasicCouncilVetoGovernor.sol#L216) [on it. Its voting token is the ZK token and it accepts only AGAINST votes.](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorVetoCountingSimple.sol#L96)

A proposal passes at the end of its voting period unless the AGAINST votes at its snapshot

reach the veto threshold. The contract replaces the library's fraction-of-supply threshold with


Protocol Upgrade Council Governors Audit − System Overview − 5


[an absolute number of votes, stored as checkpoints so that a](https://github.com/zksync-association/zk-governance/blob/9767a12671abcfbffe0aa3767ceefb61db3c11c7/l2-contracts/council/src/ZkProtocolUpgradeVetoGovernor.sol#L53) <u>[threshold change](https://github.com/zksync-association/zk-governance/blob/9767a12671abcfbffe0aa3767ceefb61db3c11c7/l2-contracts/council/src/ZkProtocolUpgradeVetoGovernor.sol#L60)</u> applies only to

proposals whose snapshot comes after it. The library adds three controls around the vote:










A <u>[one-time extension](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorExtendVetoPeriod.sol#L152)</u> of the voting period once AGAINST votes reach a configured share

of the threshold.

A veto guardian that can <u>[defeat a proposal](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorVetoGuardian.sol#L53)</u> while it is pending or active.

A veto override role that can <u>[revive a defeated proposal](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorVetoOverride.sol#L93)</u> for a configured window after the

voting deadline, including one defeated by the guardian.



A proposal that passes is queued into the timelock controller set at construction and executed

from there. The timelock, its delay and the role grants that let the veto governor use it are set at

deployment and are outside the audited contracts.

## **Security Model and Trust** **Assumptions**


The two contracts decide nothing on their own. They order a fixed set of powers, each able to

act only in its own window, and hand the result to a timelock whose payload is beyond their

control. The hierarchy, from weakest to strongest, is:



1.


2.


3.


4.


5.



**A council seat** gets a proposal in. One FOR vote passes it, nothing inside the council

can stop it, and the only exit is the proposer's own cancellation while the proposal is still

pending.

**ZK token holders** can keep it out. They vote AGAINST only, and the proposal passes by

default unless the AGAINST votes at its snapshot reach the veto threshold.

**The veto guardian** can keep it out earlier. It defeats a proposal at any point while the

proposal is pending or active, before the holders' vote has concluded.

**The veto override role** has the last word on L2. Within a window after the voting deadline

it turns a defeated proposal into a succeeded one, whether the holders or the guardian

defeated it, and nothing in the contracts reverses an override.

**The governance admin** sets every parameter and every role above, but takes no part in

any proposal.



Nothing in the contracts cancels or expires a proposal after its veto period has ended below

the threshold. From then on anyone may queue and execute it at any later time, and whatever


Protocol Upgrade Council Governors Audit − Security Model and Trust

Assumptions − 6


safeguards exist live in the timelock and in the systems that consume its payload. This is

accepted as the designed division of responsibility.


The following assumptions were made during the audit:













The ScopeLift council-governance library and the OpenZeppelin contracts beneath it are

audited and behave as documented. The library was read for how the two in-scope

contracts compose with it, and where that composition produces a behavior the in
scope contracts could correct with an override, it was reported with that override as the

recommendation.

The ZK token and the seat token report voting power correctly. Token holders hold no

privilege beyond their votes.

Every privileged role below acts honestly and competently. Whether a privileged

operation is implemented correctly stayed in scope.

The deployment satisfies the requirements the contracts place on it: the veto governor's

proposal threshold is zero, since its only permitted proposer holds no ZK votes, and the

timelock grants the veto governor the roles it needs to queue, execute and cancel.


### **Privileged Roles**

**Governance admin** : Both governors route every <mark>`onlyGovernance`</mark> [function to the owner of](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorAdmin.sol#L22)

<u>[the contract, and the seat token has its own owner. Who holds these is set at deployment and](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorAdmin.sol#L22)</u>

is outside the audited contracts, so whoever it is holds the full surface described here. On the

council governor the admin can change the voting delay, the voting period and the proposal

threshold, <u>[replace the veto governor, and relay arbitrary calls from the governor. On the veto](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L106)</u>

[governor it can additionally set the veto threshold, the voting period extension and its trigger](https://github.com/zksync-association/zk-governance/blob/9767a12671abcfbffe0aa3767ceefb61db3c11c7/l2-contracts/council/src/ZkProtocolUpgradeVetoGovernor.sol#L60)

share, the veto guardian, the veto override role and its window, and the timelock. The fraction
of-supply setters inherited from the library remain callable but <u>[accept only zero. On the seat](https://github.com/zksync-association/zk-governance/blob/9767a12671abcfbffe0aa3767ceefb61db3c11c7/l2-contracts/council/src/ZkProtocolUpgradeVetoGovernor.sol#L77)</u>

[token the admin mints and burns seats, which is how council membership changes, since](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/CouncilERC20.sol#L69)

seats cannot be transferred.


**Council members** : The holders of seats, one seat each. A member whose seat meets the

configured proposal threshold can propose, any member can vote, and a proposer can cancel

their own proposal while it is pending. One member's FOR vote passes a proposal.


**ZK token holders** : Vote AGAINST on the veto governor. Reaching the configured share of the

veto threshold <u>[extends the vote once, and reaching the threshold at the snapshot](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorExtendVetoPeriod.sol#L152)</u> <u>[defeats the](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorVetoCountingSimple.sol#L85)</u>

<u>[proposal.](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorVetoCountingSimple.sol#L85)</u>


Protocol Upgrade Council Governors Audit − Security Model and Trust

Assumptions − 7


**Veto guardian** : A single address that can <u>[defeat a proposal](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorVetoGuardian.sol#L53)</u> while it is pending or active, and

nothing else. It cannot revive a proposal, cannot act once voting has closed, and its veto can

be overridden.


**Veto override role** : A single address that can <u>[revive a defeated proposal](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorVetoOverride.sol#L93)</u> within the override

window after the voting deadline. It cannot defeat a passing proposal. It outranks the guardian

and the token holders.


**Council governor as a role** [: The veto governor accepts proposals](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/BasicCouncilVetoGovernor.sol#L207) [and execution](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/BasicCouncilVetoGovernor.sol#L216) only from the

council governor address fixed at construction, so the council governor is the veto governor's

sole client.


Protocol Upgrade Council Governors Audit − Security Model and Trust

Assumptions − 8


## **Notes & Additional** **Information**

### **N-01 Misleading Canceled State For Revivable** **Council Proposals**

Once a council proposal has been forwarded to the veto governor, the council's <u><mark>`[state](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L44)`</mark></u>

<u>[function](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L44)</u> derives its answer from the veto governor's state, and <u>[maps a veto-side](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L59)</u> <u><mark>`[Defeated](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L59)`</mark></u>

<u>to</u> <u><mark>`[Canceled](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L59)`</mark></u> <mark>.</mark> The two are not equivalent. <mark>`Canceled`</mark> is terminal in the OpenZeppelin

Governor model, while a veto-side <mark>`Defeated`</mark> can still be reversed, since the veto override

role can call <u><mark>`[overrideVeto](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorVetoOverride.sol#L93)`</mark></u> for <mark>`vetoOverrideDuration`</mark> after the veto deadline (14 days

in the Era mainnet configuration) and the proposal then proceeds to execution. No on-chain

consumer is affected, since <mark>`queue`</mark> <mark>,</mark> <mark>`execute`</mark> and <mark>`cancel`</mark> all check the live state. Off-chain

readers that treat <mark>`Canceled`</mark> as final, such as indexers and voting interfaces, drop a proposal

that can still execute, and after the override window they show <mark>`Canceled`</mark> for a proposal that

was in fact defeated.


Consider overriding <mark>`state`</mark> in <mark>`ZkProtocolUpgradeCouncilGovernor`</mark> so that, when the

inherited result is <mark>`Canceled`</mark> for a proposal that was forwarded (its ETA is non-zero) and the

veto governor reports <mark>`Defeated`</mark> <mark>,</mark> the council returns <mark>`Defeated`</mark> instead, leaving <mark>`Canceled`</mark>

for a veto-side <mark>`Canceled`</mark> or <mark>`Expired`</mark> <mark>.</mark> The same change could be made in the inherited

extension if it is updated.


**_Update:_** _[Resolved in pull request #75. The team stated:](https://github.com/ScopeLift/zk-governance/pull/75)_


_<mark>`ZkProtocolUpgradeCouncilGovernor`</mark>_ _now overrides_ _<mark>`state`</mark>_ _<mark>:</mark>_ _when the inherited_

_result is_ _<mark>`Canceled`</mark>_ _<mark>,</mark>_ _the proposal has a stored ETA (it was forwarded), and the veto_

_governor reports_ _<mark>`Defeated`</mark>_ _<mark>,</mark>_ _it returns_ _<mark>`Defeated`</mark>_ _<mark>.</mark>_ _A veto-side_ _<mark>`Canceled`</mark>_ _or_

_<mark>`Expired`</mark>_ _still reports_ _<mark>`Canceled`</mark>_ _<mark>.</mark>_ _The council can only cancel a proposal while it is_

_<mark>`Pending`</mark>_ _<mark>,</mark>_ _so a forwarded proposal is never canceled on the council side._


Protocol Upgrade Council Governors Audit − Notes & Additional Information

                                                  - 9


### **N-02 Stale Council ETA After Veto Period** **Extension**

When a council proposal is queued, <u><mark>`[_queueOperations](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L138)`</mark></u> forwards it to the veto governor

[and returns the veto governor's deadline, which the OpenZeppelin](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L150) <mark>`Governor`</mark> <u>[stores as the](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/c64a1edb67b6e3f4a15cca8909c9482ad33a02b0/contracts/governance/Governor.sol#L354)</u>

<u>[proposal's ETA](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/c64a1edb67b6e3f4a15cca8909c9482ad33a02b0/contracts/governance/Governor.sol#L354)</u> and emits in the <mark>`ProposalQueued`</mark> event. The veto governor's deadline is not

fixed. When AGAINST votes reach the extension threshold (50% of the veto threshold in the

[Era mainnet configuration), the vote tally hook](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorExtendVetoPeriod.sol#L152) records an extended deadline and

<u><mark>`[proposalDeadline](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorExtendVetoPeriod.sol#L60)`</mark></u> <u>returns the later value</u> from then on. The council's stored ETA is never

updated. Until the veto proposal enters the Protocol Timelock, the council's <u><mark>`[proposalEta](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L73)`</mark></u>

returns the stored value, which is up to <mark>`votingPeriodExtension`</mark> (2 days on mainnet)

earlier than the live veto deadline, although its documentation promises the veto governor's

deadline. No on-chain logic reads the value beyond checking that it is non-zero. A keeper that

calls the veto governor's <mark>`queue`</mark> at the council's ETA reverts because voting is still active, and

interfaces show the veto window closing early.


Consider overriding <mark>`proposalEta`</mark> in <mark>`ZkProtocolUpgradeCouncilGovernor`</mark> so that,

while the inherited ETA is non-zero and the veto governor's own ETA is still zero, it returns the

veto governor's live <mark>`proposalDeadline`</mark> instead of the value stored at queue time. The result

stays non-zero, so the council's state logic is unchanged. The same change could be made in

the inherited extension if it is updated.


**_Update:_** _[Resolved in pull request #75. The team stated:](https://github.com/ScopeLift/zk-governance/pull/75)_


_<mark>`ZkProtocolUpgradeCouncilGovernor`</mark>_ _now overrides_ _<mark>`proposalEta`</mark>_ _<mark>:</mark>_ _while the_

_inherited ETA is non-zero and the veto governor's own ETA is still zero, it returns the_

_veto governor's live_ _<mark>`proposalDeadline`</mark>_ _<mark>.</mark>_ _The value stays non-zero, so the council's_

_state logic is unchanged._

### **N-03 Council Queuing Blocked By Veto Proposal** **Threshold**


The veto governor inherits a <mark>`proposalThreshold`</mark> setting that has exactly one working value

and no guard. Its <mark>`propose`</mark> [function accepts calls only from the council governor, which holds](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/BasicCouncilVetoGovernor.sol#L212)

[no voting power in the ZK token the veto governor counts votes from, and every council](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/BasicCouncilVetoGovernor.sol#L107)

<u><mark>`[queue](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L146)`</mark></u> <u>[call forwards the proposal through it. There the OpenZeppelin](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/extensions/GovernorCouncilQueuing.sol#L146)</u> <mark>`Governor`</mark> <u>[compares](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/c64a1edb67b6e3f4a15cca8909c9482ad33a02b0/contracts/governance/Governor.sol#L288)</u>

<u>[the proposer's votes against the threshold](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/c64a1edb67b6e3f4a15cca8909c9482ad33a02b0/contracts/governance/Governor.sol#L288)</u> whenever it is non-zero, so any non-zero value

makes every council queue revert with <mark>`GovernorInsufficientProposerVotes`</mark> until the

threshold is set back to zero through a governance upgrade. Nothing prevents that. The


Protocol Upgrade Council Governors Audit − Notes & Additional Information

                                                - 10


<u>[constructor](https://github.com/zksync-association/zk-governance/blob/9767a12671abcfbffe0aa3767ceefb61db3c11c7/l2-contracts/council/src/ZkProtocolUpgradeVetoGovernor.sol#L46)</u> of <mark>`ZkProtocolUpgradeVetoGovernor`</mark> passes the value to the <u>[base](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/BasicCouncilVetoGovernor.sol#L109)</u>

<u>[constructor](https://github.com/ScopeLift/council-governance/blob/6c6cb36e834958a0cf3bb925087a04074b12c6f0/src/BasicCouncilVetoGovernor.sol#L109)</u> unchecked, and the governance admin can later call the inherited

<u><mark>`[setProposalThreshold](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/c64a1edb67b6e3f4a15cca8909c9482ad33a02b0/contracts/governance/extensions/GovernorSettings.sol#L70)`</mark></u> [with any value. The Era mainnet configuration sets it to zero, so](https://github.com/zksync-association/zk-governance/blob/9767a12671abcfbffe0aa3767ceefb61db3c11c7/l2-contracts/council/script/configs/ZkProtocolUpgradeEraMainnetConfig.sol#L52)

the current deployment is unaffected.


Consider overriding <mark>`_setProposalThreshold`</mark> in <mark>`ZkProtocolUpgradeVetoGovernor`</mark> to

revert on any non-zero value, so that both the constructor and the admin setter are covered.

Alternatively, consider overriding <mark>`proposalThreshold`</mark> to always return zero.


**_Update:_** _[Resolved in pull request #75. The team stated:](https://github.com/ScopeLift/zk-governance/pull/75)_


_<mark>`ZkProtocolUpgradeVetoGovernor`</mark>_ _now overrides_ _<mark>`_setProposalThreshold`</mark>_ _to_

_revert with_ _<mark>`ZkProtocolUpgradeVetoGovernor__ProposalThresholdNotZero`</mark>_

_for any non-zero value. This covers both the constructor and the admin's_

_<mark>`setProposalThreshold`</mark>_ _<mark>.</mark>_ _A zero value still goes through_ _<mark>`GovernorSettings`</mark>_ _<mark>,</mark>_ _so it_

_emits_ _<mark>`ProposalThresholdSet`</mark>_ _<mark>.</mark>_


Protocol Upgrade Council Governors Audit − Notes & Additional Information

                                                - 11


## **Conclusion**

The audited contracts add a two-stage path for ZKsync protocol upgrades on L2. A council

seat sponsors a proposal and ZK token holders have a veto period before it reaches the

timelock. Both contracts are thin overrides of the ScopeLift council-governance library.


Three notes were reported, concerning the state and timing the council governor reports for a

forwarded proposal and an unguarded inherited parameter. The design choices observed, a

single seat passing a proposal and no L2 cancellation once the veto period has ended, are

consistent with the stated split of responsibility between the L2 governors and the L1 upgrade

handler.


The Matter Labs team was responsive throughout the engagement.


Protocol Upgrade Council Governors Audit − Conclusion − 12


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


Protocol Upgrade Council Governors Audit − Appendix − 13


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


Protocol Upgrade Council Governors Audit − Appendix − 14


