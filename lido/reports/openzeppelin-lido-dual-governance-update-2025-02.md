### | security

# **Lido Dual** **Governance** **Update Audit**

#### **February 18, 2025**


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  3


Scope ____________________________________________________________________________  4


System Overview __________________________________________________________________  6


Security Model and Privileged Roles _________________________________________________  6


Low Severity ______________________________________________________________________  8

L-01 Incomplete Minimum Asset Lock Duration Validation 8

L-02 Inconsistent Use of Zero-Address Checks 8

L-03 ResealManager Could Make Use of SealableCalls Library 9


Notes & Additional Information ______________________________________________________  9

N-01 Code Quality Improvements 9

N-02 Misleading Documentation 10

N-03 Incomplete Docstrings 10

N-04 Incorrect Interfaces 10

N-05 Use calldata Instead of memory 11

N-06 Typographical Errors 12


Conclusion ______________________________________________________________________ 13


Lido Dual Governance Update Audit − Table of Contents − 2


## **Summary**

**Type** Governance


**Timeline** From 2025-01-06
To 2025-01-15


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



**Total Issues** 9 (4 resolved, 2 partially resolved)



**Low Severity Issues** 3 (1 resolved)



**Notes & Additional**
**Information**



6 (3 resolved, 2 partially resolved)



Lido Dual Governance Update Audit − Summary − 3


## **Scope**

We diff-audited the <u>[lidofinance/dual-governance](https://github.com/lidofinance/dual-governance)</u> repository at the HEAD commit <u>[46d667e](https://github.com/lidofinance/dual-governance/commit/46d667ea83a461884365f8468bc48a25ca59217b)</u>

[against the BASE commit 08e622a.](https://github.com/lidofinance/dual-governance/commit/08e622ac94c8873d89c83e97d102a5e91e85cccd)


The following files were in scope:

```
contracts
├── DualGovernance.sol
├── EmergencyProtectedTimelock.sol
├── Escrow.sol
├── Executor.sol
├── ImmutableDualGovernanceConfigProvider.sol
├── ResealManager.sol
├── TimelockedGovernance.sol
├── committees
│  ├── HashConsensus.sol
│  ├── ProposalsList.sol
│  ├── TiebreakerCoreCommittee.sol
│  └── TiebreakerSubCommittee.sol
├── interfaces
│  ├── IDualGovernance.sol
│  ├── IDualGovernanceConfigProvider.sol
│  ├── IEmergencyProtectedTimelock.sol
│  ├── IEscrowBase.sol
│  ├── IExternalExecutor.sol
│  ├── IGovernance.sol
│  ├── IOwnable.sol
│  ├── IRageQuitEscrow.sol
│  ├── IResealManager.sol
│  ├── ISealable.sol
│  ├── ISignallingEscrow.sol
│  ├── IStETH.sol
│  ├── ITiebreaker.sol
│  ├── ITiebreakerCoreCommittee.sol
│  ├── ITimelock.sol
│  ├── IWithdrawalQueue.sol
│  └── IWstETH.sol
├── libraries
│  ├── AssetsAccounting.sol
│  ├── DualGovernanceConfig.sol
│  ├── DualGovernanceStateMachine.sol
│  ├── DualGovernanceStateTransitions.sol
│  ├── EmergencyProtection.sol
│  ├── EnumerableProposals.sol
│  ├── EscrowState.sol
│  ├── ExecutableProposals.sol
│  ├── ExternalCalls.sol
│  ├── Proposers.sol

```

Lido Dual Governance Update Audit − Scope − 4


```
│  ├── Resealer.sol
│  ├── SealableCalls.sol
│  ├── Tiebreaker.sol
│  ├── TimelockState.sol
│  └── WithdrawalsBatchesQueue.sol
└── types
├── Duration.sol
├── ETHValue.sol
├── IndexOneBased.sol
├── PercentD16.sol
├── SharesValue.sol
└── Timestamp.sol

```

**_Update:_** _The fix review for this audit has been completed, and all pull requests addressing the_

_reported issues have been merged at_ _<u>[commit 3e0f1ae.](https://github.com/lidofinance/dual-governance/commit/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75)</u>_


Lido Dual Governance Update Audit − Scope − 5


## **System Overview**

The Dual Governance system enables Lido stakers to veto the governance proposals passed

by LDO holders. By depositing stETH, wstETH, or Lido Withdrawal NFTs into an Escrow,

stakers can delay proposals while retaining the option to exit the protocol. The system

transitions between Normal, Veto Signalling, Veto Cooldown, and Rage Quit states which, in

turn, determines whether proposal submission and execution are allowed. Tiebreaker logic

handles emergency pauses, allowing a special committee to unpause protocol contracts and

finalize pending proposals if a deadlock arises.


The Dual Governance contracts were previously audited by OpenZeppelin. This audit focused

on changes implemented since the initial review, including:










Additional checks and validation of input parameters.

Updated variable names and inline comments to better reflect the code’s intention.

Refactoring of logic and improvements to code quality.

Removal of the <mark>`EmergencyExecutionCommittee`</mark> and

<mark>`EmergencyActivationCommittee`</mark> contracts.


## **Security Model and** **Privileged Roles**

The admin executor is an instance of the <mark>`Executor`</mark> contract, which is set up with special

privileges. Previously, this contract had the following capabilities:














Configure Dual Governance parameters

Register or remove proposers

Set a proposal executor

Add or remove tiebreaker withdrawal blockers

Set and revoke committee rights

Set the <mark>`ResealManager`</mark> address

Set the proposal canceller role address

Control the <mark>`EmergencyProtectedTimelock`</mark> contract


Lido Dual Governance Update Audit − System Overview − 6


With this update, the following changes to privileged roles were made:











A proposal canceller role was added. This role is in charge of calling the

<mark>`cancelAllPendingProposals`</mark> function. Previously, this function was only callable by

a proposer that was associated with the admin executor.

The <mark>`ResealManager`</mark> address was previously immutable in the <mark>`DualGovernance`</mark>

contract. Now, this address can be set by the admin executor.

The emergency activation, emergency execution, and reseal committees are no longer

part of the Dual Governance system.



It is assumed that all parties who operate and manage the roles of the system act in the best

interest of the protocol, follow best practices to protect their access, and are trained to follow

security procedures in the event of an emergency.


Details of the roles involved can be found in the system <u>[specifcationi](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/docs/specification.md)</u> <u>.</u>


Lido Dual Governance Update Audit − Security Model and Privileged Roles −

7


## **Low Severity**

### **L-01 Incomplete Minimum Asset Lock Duration** **Validation**

The <u><mark>`[setMinAssetsLockDuration](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/EscrowState.sol#L108)`</mark></u> function sets the minimum lock duration of the <u><mark>`[Escrow](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/Escrow.sol)`</mark></u>

contract. This function performs a check to ensure that the new lock duration does not exceed

the maximum lock duration, which is passed to the function as the

<u><mark>`[MAX_MIN_ASSETS_LOCK_DURATION](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/Escrow.sol#L66)`</mark></u> constant.


[However, this maximum duration check is not performed during the initialization](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/Escrow.sol#L143) of the

<mark>`Escrow`</mark> contract. Thus, the lock duration only depends on the <u><mark>`[DualGovernance](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/ImmutableDualGovernanceConfigProvider.sol#L102)`</mark></u>

<u>[configuration, which the](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/ImmutableDualGovernanceConfigProvider.sol#L102)</u> <mark>`Escrow`</mark> contract is <u>[set up with](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/DualGovernanceStateMachine.sol#L328)</u> as a minimum lock duration.


Consider passing down the maximum lock duration value to the <mark>`initialize`</mark> function and

calling the <mark>`internal`</mark> <mark>`setMinAssetsLockDuration`</mark> function.


**_Update:_** _[Resolved in pull request #256](https://github.com/lidofinance/dual-governance/pull/256)_ _[at commit 30015d3.](https://github.com/lidofinance/dual-governance/pull/256/commits/30015d36e08c6388b297a12b864abc54c6b1d1f6)_

### **L-02 Inconsistent Use of Zero-Address Checks**


In <u><mark>`[Resealer.sol](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/Resealer.sol)`</mark></u> <mark>,</mark> the <u><mark>`[setResealManager](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/Resealer.sol#L39)`</mark></u> <u>function</u> prevents the new manager from being

set to the zero address, whereas the <u><mark>`[setResealCommittee](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/Resealer.sol#L50)`</mark></u> function does not have this

check.


Consider adding a check to the <u><mark>`[setResealCommittee](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/Resealer.sol#L50)`</mark></u> function to ensure that the

committee is not set to the zero address.


**_Update:_** _Acknowledged, not resolved. The Lido team stated:_


_Acknowledged. This is the expected behavior._


_In the future, there is a chance that the use of_ _<mark>`ISealable`</mark>_ _contracts will be_

_abandoned, so it is necessary to have the ability to disable the reseal functionality._

_<mark>`ResealManager`</mark>_ _is an essential part of_ _<mark>`DualGovernance`</mark>_ _<mark>,</mark>_ _so if it is set to the zero_

_address, it may cause reverts in the system's functioning. Therefore, it was decided that_

_the reseal functionality can be disabled by setting the committee to the zero address._


Lido Dual Governance Update Audit − Low Severity − 8


### **L-03 ResealManager Could Make Use of** **SealableCalls Library**

The <u><mark>`[Tiebreaker](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/Tiebreaker.sol#L213-L218)`</mark></u> contract uses the <u><mark>`[SealableCalls](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/SealableCalls.sol)`</mark></u> library function

<mark>`callGetResumeSinceTimestamp`</mark> to catch potential reverts and return a boolean indicating

whether the call succeeded. In contrast, the <u><mark>`[ResealManager](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/ResealManager.sol)`</mark></u> contract calls the <mark>`ISealable`</mark>

interface directly, which could cause a generic revert.


Consider using the <mark>`SealableCalls`</mark> library in <mark>`ResealManager`</mark> to revert more specifically.


**_Update:_** _Acknowledged, not resolved. The Lido team stated:_


_Acknowledged. This is the expected behavior._


_For the Tiebreaker functionality, it is critically important to handle reverts of_

_<mark>`ISealable`</mark>_ _<mark>,</mark>_ _for example, in cases where the contract implementation has been_

_updated and no longer conforms to the_ _<mark>`ISealable`</mark>_ _interface. For_ _<mark>`ResealManager`</mark>_ _<mark>,</mark>_

_it is necessary to explicitly determine whether a transaction has reverted or not._

## **Notes & Additional** **Information**

### **N-01 Code Quality Improvements**


Throughout the codebase, multiple opportunities for code quality improvement were identified:











The calldata for contract calls is encoded using <mark>`abi.encodeWithSelector`</mark> which is

not type-safe. Instead, consider using <mark>`abi.encodeCall`</mark> <mark>.</mark>

In <mark>`Escrow.sol`</mark> <mark>,</mark> the <u><mark>`[lockUnstETH](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/Escrow.sol#L230)`</mark></u> <mark>,</mark> <u><mark>`[unlockUnstETH](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/Escrow.sol#L250)`</mark></u> <mark>,</mark> and

<u><mark>`[markUnstETHFinalized](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/Escrow.sol#L277)`</mark></u> functions perform actions on the <mark>`unstETHIds`</mark> input array.

However, <mark>`markUnstETHFinalized`</mark> does not revert given an empty input array, unlike

the other functions. For consistency, consider implementing the same check in

<mark>`markUnstETHFinalized`</mark> as well.

The <u><mark>`[setProposerExecutor](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/DualGovernance.sol#L395)`</mark></u> and <u><mark>`[unregisterProposer](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/DualGovernance.sol#L407)`</mark></u> functions of

<mark>`DualGovernance.sol`</mark> ensure that they can only be called by the admin executor and

that the admin executor remains with a valid proposer afterwards. This is done by

querying the admin executor address once from the timelock and then once by using


Lido Dual Governance Update Audit − Notes & Additional Information − 9


<mark>`msg.sender`</mark> <mark>.</mark> Consider using <mark>`msg.sender`</mark> instead of querying the timelock in

<mark>`setProposerExecutor`</mark> to save some gas.


Consider applying the above suggestions to improve the quality of the codebase.


**_Update:_** _Partially resolved in_ _<u>[pull request #258](https://github.com/lidofinance/dual-governance/pull/258)</u>_ _[at commit f721d2f. The Lido team stated:](https://github.com/lidofinance/dual-governance/pull/258/commits/f721d2fcc9a9e82693643938b5d153866e69632f)_


_We decided to not change everything related to_ _<mark>`abi.encodeWithSelector`</mark>_ _<mark>.</mark>_

### **N-02 Misleading Documentation**


In the <mark>`DualGovernanceConfig`</mark> library, the <u><mark>`[firstSealRageQuitSupport](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/DualGovernanceConfig.sol#L28)`</mark></u> field of the

<mark>`Context`</mark> struct is described as the following:


The percentage of the total stETH supply that must be reached in the Signalling Escrow

to transition Dual Governance from the Normal state to the VetoSignalling state


However, the VetoSignalling state can also be accessed from the Veto Cooldown and Rage

Quit states.


Consider updating the documentation to reflect the specification.


**_Update:_** _[Resolved in pull request #260](https://github.com/lidofinance/dual-governance/pull/260)_ _[at commit ca3ea75.](https://github.com/lidofinance/dual-governance/pull/260/commits/ca3ea75c5947805043cb5eec5c568cfd5898fd6b)_

### **N-03 Incomplete Docstrings**


The <u><mark>`[cancelAllPendingProposals](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/TimelockedGovernance.sol#L73)`</mark></u> function of the <mark>`TimelockedGovernance`</mark> contract

does not describe the purpose of its boolean return value. This value indicates the success of

the function.


For improved code clarity, consider documenting the return value of

<mark>`cancelAllPendingProposals`</mark> <mark>.</mark>


**_Update:_** _[Resolved in pull request #261](https://github.com/lidofinance/dual-governance/pull/261)_ _[at commit d03d9d1.](https://github.com/lidofinance/dual-governance/pull/261/commits/d03d9d16b45656e155cea16bfea0097effff62dd)_

### **N-04 Incorrect Interfaces**


Some of the publicly declared constants and function signatures in the provided interfaces do

not align with their respective implementation contracts.


Lido Dual Governance Update Audit − Notes & Additional Information − 10


For the <u><mark>`[IDualGovernance](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/interfaces/IDualGovernance.sol)`</mark></u> interface:










In the <u><mark>`[registerProposer](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/interfaces/IDualGovernance.sol#L41)`</mark></u> <mark>,</mark> <u><mark>`[unregisterProposer](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/interfaces/IDualGovernance.sol#L43)`</mark></u> <mark>,</mark> <u><mark>`[isProposer](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/interfaces/IDualGovernance.sol#L44)`</mark></u> <mark>,</mark> and

<u><mark>`[getProposer](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/interfaces/IDualGovernance.sol#L45)`</mark></u> functions, the parameter <mark>`account`</mark> should be <mark>`proposerAccount`</mark> .

In the <u><mark>`[isExecutor](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/interfaces/IDualGovernance.sol#L47)`</mark></u> function, the <mark>`address`</mark> parameter should be <mark>`executor`</mark> .

The <u><mark>`[setProposalsCanceller](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/DualGovernance.sol#L312)`</mark></u> and <u><mark>`[getProposalsCanceller](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/DualGovernance.sol#L325)`</mark></u> functions are not

defined.



Additionally:









The <u><mark>`[DUAL_GOVERNANCE](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/Escrow.sol#L92)`</mark></u> <mark>`public`</mark> constant is not defined in the <u><mark>`[IEscrowBase](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/interfaces/IEscrowBase.sol#L9)`</mark></u>

interface.

The <u><mark>`[MIN_EXECUTION_DELAY](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/EmergencyProtectedTimelock.sol#L60)`</mark></u> <mark>`public`</mark> constant is not defined in the

<u><mark>`[IEmergencyProtectedTimelock](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/interfaces/IEmergencyProtectedTimelock.sol#L9)`</mark></u> interface.



To avoid any unexpected behavior, ensure that all contracts correctly implement their public

interfaces.


**_Update:_** _Partially resolved in_ _<u>[pull request #262](https://github.com/lidofinance/dual-governance/pull/262)</u>_ _[at commit d4fde93. The Lido team stated:](https://github.com/lidofinance/dual-governance/pull/262/commits/d4fde93714545f94e7fe3670fb6c9cd84b8b0a9d)_


_We decided to not add constants to interfaces._

### **N-05 Use calldata Instead of memory**


When working with <mark>`external`</mark> function parameters, reading arguments directly from

<mark>`calldata`</mark> is more gas-efficient than storing them in <mark>`memory`</mark> <mark>.</mark> As a read-only region

containing the arguments of incoming <mark>`external`</mark> calls, <mark>`calldata`</mark> is cheaper and more gas
efficient for these parameters.


Throughout the codebase, multiple instances where function parameters could use <mark>`calldata`</mark>

instead of <mark>`memory`</mark> were identified:








In <mark>`Escrow.sol`</mark> <mark>,</mark> the <mark>`unstETHIds`</mark> [parameters [1, 2, 3].](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/Escrow.sol#L230)

In <mark>`HashConsensus.sol`</mark> <mark>,</mark> the <u><mark>`[membersToRemove](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/committees/HashConsensus.sol#L87)`</mark></u> parameter.



Consider using <mark>`calldata`</mark> as the data location for the parameters of <mark>`external`</mark> functions to

optimize gas usage.


**_Update:_** _Acknowledged, not resolved._


Lido Dual Governance Update Audit − Notes & Additional Information − 11


### **N-06 Typographical Errors**

Throughout the codebase, multiple instances of typographical errors were identified:











The codebase mostly refers to proposals as "cancelled", but sometimes writes

"canceled". Consider sticking to one.

[In line 8](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/TimelockState.sol#L8) of <mark>`TimelockState.sol`</mark> <mark>,</mark> "configuration related the state" should be

"configuration related to the state".

[In line 166](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/Proposers.sol#L166) of <mark>`Proposers.sol`</mark> <mark>,</mark> "Checks if an <mark>`proposerAccount`</mark> <mark>"</mark> should be "Checks

if a <mark>`proposerAccount`</mark> <mark>"</mark> .



Consider correcting the above-listed typographical errors to improve the clarity and readability

of the codebase.


**_Update:_** _[Resolved in pull request #265](https://github.com/lidofinance/dual-governance/pull/265)_ _[at commit c19a82b.](https://github.com/lidofinance/dual-governance/pull/265/commits/c19a82b6da9d341bb7dab8f52a717d6611682a1c)_


Lido Dual Governance Update Audit − Notes & Additional Information − 12


## **Conclusion**

After conducting a thorough review of the modifications made to the Dual Governance

contracts, we identified several opportunities for minor enhancements to the codebase.

However, due to the complexity of the system we recommend applying further testing methods

like Formal Verification and Fuzzing. Throughout the audit, the Lido team was highly

responsive, promptly addressing our inquiries and providing us with comprehensive

documentation and detailed explanations about the system’s design and functionality.


Lido Dual Governance Update Audit − Conclusion − 13


