### | security

# **Lido Dual** **Governance** **Audit**

#### **November 19, 2024**


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  4


Scope ____________________________________________________________________________  5


System Overview __________________________________________________________________  7


Security Model And Trust Assumptions _______________________________________________  8

Privileged Roles 8


Medium Severity ___________________________________________________________________  9

M-01 MAX_EMERGENCY_PROTECTION_DURATION set to Incorrect Value 9


Low Severity ______________________________________________________________________  9

L-01 Undocumented Parameter 9

L-02 Incorrect Encoding of Sealable Resume Proposal 9

L-03 Ability to Vote Multiple Times on the Same Proposal in Tiebreaker Contracts 10

L-04 The Parameters Passed Into The InvalidClaimableAmount Error Are Swapped 10

L-05 Missing Zero-Address Checks 11

L-06 Missing Docstrings 11

L-07 Incorrect Comparison Used for Tiebreaker Voting 12

L-08 Escrow.requestNextWithdrawalsBatch Might Be Executed While the Batch Queue Is in a Closed State 13

L-09 Missing Check in Escrow.requestNextWithdrawalsBatch 13


Notes & Additional Information ____________________________________________________ 14

N-01 Lack of Security Contact 14

N-02 Unnecessary Cast 14

N-03 Unused Errors 14

N-04 Duplicate Event Emissions 15

N-05 Missing Named Parameters in Mappings 15

N-06 File and Library Name Mismatch 16

N-07 Discrepancies Between Interfaces and Implementation Contracts 16

N-08 Missing Underflow Check in SharesValue 16

N-09 Lack of Indexed Event Parameters for State Changes 17

N-10 Function Visibility Overly Permissive 17

N-11 Multiple Library Declarations Per File 18

N-12 Inconsistent Order Within Contracts 18

N-13 Incorrect Event Parameter Name 19

N-14 Confusing Variable Names 19

N-15 Discrepancies Between Documentation and Implementation 19

N-16 Gas Optimizations 20


Lido Dual Governance Audit − Table of Contents − 2


Conclusion ______________________________________________________________________ 22

Monitoring Recommendations 22


Lido Dual Governance Audit − Table of Contents − 3


## **Summary**

**Type** DeFi


**Timeline** From 2024-09-16
To 2024-10-25


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



0 (0 resolved)


0 (0 resolved)


1 (1 resolved)



**Total Issues** 26 (18 resolved, 2 partially resolved)



**Low Severity Issues** 9 (5 resolved, 1 partially resolved)



**Notes & Additional**
**Information**



16 (12 resolved, 1 partially resolved)



Lido Dual Governance Audit − Summary − 4


## **Scope**

We audited the <u>[lidofinance/dual-governance](https://github.com/lidofinance/dual-governance)</u> repository at commit <u>[8296824.](https://github.com/lidofinance/dual-governance/tree/8296824213195dd5421222602cbeb3f5a25017b2)</u>


In scope were the following files:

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
│  ├── IEscrow.sol
│  ├── IExternalExecutor.sol
│  ├── IGateSeal.sol
│  ├── IGovernance.sol
│  ├── IOwnable.sol
│  ├── IResealManager.sol
│  ├── ISealable.sol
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
│  ├── EmergencyProtection.sol
│  ├── EnumerableProposals.sol
│  ├── EscrowState.sol
│  ├── ExecutableProposals.sol
│  ├── ExternalCalls.sol
│  ├── Proposers.sol
│  ├── SealableCalls.sol
│  ├── Tiebreaker.sol
│  ├── TimelockState.sol

```

Lido Dual Governance Audit − Scope − 5


```
│  └── WithdrawalBatchesQueue.sol
└── types
├── Duration.sol
├── ETHValue.sol
├── IndexOneBased.sol
├── PercentD16.sol
├── SharesValue.sol
└── Timestamp.sol

```

During this audit, the Lido team indicated plans to replace the committee contracts with an

alternative system. Consequently, the audit placed less emphasis on securing the existing

committee contracts. Effectively, three contracts where removed from the scope:

```
contracts
└── committees
├── EmergencyActivationCommittee.sol
├── EmergencyExecutionCommittee.sol
└── ResealCommittee.sol

```

Lido Dual Governance Audit − Scope − 6


## **System Overview**

The Dual Governance contracts have been designed to address situations where Lido stakers

disagree with governance proposals that have been approved by LDO holders. Previously, Lido

stakers could only vote on governance proposals, that would then be executed after a

predetermined timelock period. However, the previous approach could lead to conflicts

between Lido stakers and LDO holders, as there was no mechanism to adequately resolve

disputes or manage conflicting interests. The newly introduced dual governance contracts

empower Lido stakers to delay the implementation of proposals and exit the system before any

governance changes are enacted.


Lido stakers who oppose a pending governance proposal can deposit StEth, wstEth, and Lido

Withdrawal NFT's into an <mark>`Escrow`</mark> contract. These assets contribute towards the _Rage Quit_

threshold, in proportion to the underlying ETH value. Assets deposited in the _Rage Quit_ escrow

have withdrawals restricted by a delay before they can be withdrawn, ensuring that stakers

cannot repeatedly deposit and initiate _Rage Quit_ . This allows stakers to delay proposals but

not permanently block them.


At the smart contract level, transitions between different states in the <mark>`DualGovernance`</mark>

contracts enforce this logic. The states include _Normal_, _Veto Signalling_, _VetoSignalling_

_Deactivation_, _Veto Cooldown_, and _Rage Quit_ . State transitions involve time delays and are

primarily triggered by changes in _Rage Quit_ thresholds. When the dual governance contract is

initialized or when the state transitions to _Rage Quit_, a new <mark>`Escrow`</mark> contract is deployed. The

_Veto Cooldown_ state exists to prevent repeated shifts between _Rage Quit_ and _Veto Signalling_

states.


The gate seal and reseal functionality in the Lido contracts means that the key Lido functions

such as withdrawals can be paused. However, this would also prevent the usual functioning of

the Dual Governance system as users would not be able to deposit and withdraw from the

<mark>`Escrow`</mark> contracts. Tiebreaker logic has been implemented to handle these emergency

pauses. In the event of a tie, the tiebreaker committee can execute any pending proposal and

unpause any of the paused protocol contracts.


Lido Dual Governance Audit − System Overview − 7


## **Security Model And Trust** **Assumptions**

### **Privileged Roles**

The Dual Governance system relies on the integrity of both the committees and the admin

executor to prevent misuse of their privileged access. The impact of committee actions is

constrained by the admin executor’s authority to revoke committee roles and the fact that

committee privileges have been designed to only be executable once.


**Committees:**


The committee multisigs have certain privileged functionality.


    - **Gate Seal Emergency Committee** can pause certain protocol functionality. After pausing

once, the **Gate Seal Emergency Committee** loses its power.

   - The **Tiebreakers Committee** can push proposals after a tie.

   - The **Reseal Committee** can turn a temporary pause into a permanent pause.


**Admin Executor**


The Admin Executor of the <mark>`DualGovernance`</mark> contract can:


   - configure dual governance settings.

   - register and unregister proposers.

   - add and remove tiebreaker-sealed withdrawal blockers.

   - set the tiebreaker committee and activation timeout.

   - set the reseal committee.


The Admin Executor of the <mark>`EmergencyProtectedTimelock`</mark> can:


  - set the governance and emergency governance addresses.

   - define the submission and scheduling delays.

   - establish the emergency protection activation committee, execution committee,

protection end date, and mode duration.

   - transfer executor ownership to any address.


Lido Dual Governance Audit − Security Model And Trust Assumptions − 8


## **Medium Severity**

### **M-01 MAX_EMERGENCY_PROTECTION_DURATION set** **to Incorrect Value**

An incorrect value is being assigned to <u><mark>`[MAX_EMERGENCY_PROTECTION_DURATION](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L63)`</mark></u> in the

constructor of the <mark>`EmergencyProtectedTimelock`</mark> contract.


In the constructor of the <mark>`EmergencyProtectedTimelock`</mark> contract, consider changing

<mark>`sanityCheckParams.maxEmergencyModeDuration`</mark> to

<mark>`sanityCheckParams.maxEmergencyProtectionDuration`</mark> <mark>.</mark>


**_Update:_** _Resolved in_ _<u>[pull request #156.](https://github.com/lidofinance/dual-governance/pull/156)</u>_

## **Low Severity**

### **L-01 Undocumented Parameter**


Within <mark>`TimelockedGovernance.sol`</mark> <mark>,</mark> inside the <u><mark>`[submitProposal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/TimelockedGovernance.sol#L28-L34)`</mark></u> function, the

<mark>`metadata`</mark> parameter is undocumented.


Consider thoroughly documenting all functions/events (and their parameters or return values)

that are part of a contract's public API.


**_Update:_** _Resolved in_ _<u>[pull request #157.](https://github.com/lidofinance/dual-governance/pull/157)</u>_

### **L-02 Incorrect Encoding of Sealable Resume** **Proposal**


The <u><mark>`[_encodeSealableResume](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L143)`</mark></u> function in the <mark>`TiebreakerSubCommittee`</mark> contract

incorrectly encodes the sealable resume proposal data by omitting the

<mark>`ProposalType.ResumeSealable`</mark> value. Currently, it only encodes the <mark>`sealable`</mark> address


Lido Dual Governance Audit − Medium Severity − 9


and <mark>`nonce`</mark> <mark>,</mark> whereas it should also include a prefix <mark>`ProposalType.ResumeSealable`</mark> <mark>,</mark>

similar to the encoding in the <u><mark>`[TiebreakerCoreCommittee](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L159)`</mark></u> contract.


This could lead to a collision with the <u>[encoded schedule proposal. For a schedule proposal, the](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L84-L87)</u>

encoding consists of <u><mark>`[ProposalType.ScheduleProposal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L15)`</mark></u> (which is represented by value

`0` ) and the <mark>`proposalId`</mark> <mark>.</mark> In the case of a resume sealable, using a zero address for the

<mark>`sealable`</mark> parameter along with the <mark>`nonce`</mark> equal to the <mark>`proposalId`</mark> could potentially end

up with the same encoding.


Consider adding the <mark>`ProposalType.ResumeSealable`</mark> to the encoding within the

<mark>`_encodeSealableResume`</mark> function.


**_Update:_** _Resolved in_ _<u>[pull request #158.](https://github.com/lidofinance/dual-governance/pull/158)</u>_

### **L-03 Ability to Vote Multiple Times on the Same** **Proposal in Tiebreaker Contracts**


It is possible to vote for the same proposal multiple times using the <mark>`scheduleProposal`</mark>

function in both the <u><mark>`[TiebreakerSubCommittee](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L43-L49)`</mark></u> and <u><mark>`[TiebreakerCoreCommittee](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L44-L50)`</mark></u>

contracts. This results in the emission of multiple <u><mark>`[Vote](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L62)`</mark></u> events which could cause issues for

off-chain applications that rely on the <mark>`Vote`</mark> event for monitoring.


Consider adding a check in the <mark>`scheduleProposal`</mark> function to ensure that a proposal

cannot be voted on more than once.


**_Update:_** _Acknowledged, not resolved. The Lido team stated:_


_Acknowledged. Off-chain services that rely on the Vote event for monitoring should be_

_prepared to handle multiple votes on the same proposal to ensure accurate tracking and_

_representation of the voting activity._

### **L-04 The Parameters Passed Into The** **InvalidClaimableAmount Error Are Swapped**


The parameters passed to the <u><mark>`[InvalidClaimableAmount](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L392)`</mark></u> error are in the wrong order. The

<mark>`claimableAmount`</mark> is passed as the expected value, while

<mark>`unstETHRecord.claimableAmount`</mark> is passed as the actual value. This should be reversed.


Lido Dual Governance Audit − Low Severity − 10


Consider switching the order of the parameters in the <mark>`InvalidClaimableAmount`</mark> error.

Alternatively, change the order of the <mark>`expected`</mark> and <mark>`actual`</mark> parameters within <u>[the error](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L127)</u>

<u>[definition.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L127)</u>


**_Update:_** _Resolved in_ _<u>[pull request #159.](https://github.com/lidofinance/dual-governance/pull/159)</u>_

### **L-05 Missing Zero-Address Checks**


When assigning an address from a user-provided parameter, it is crucial to ensure the supplied

address is not zero. Accidentally setting storage variables, such as member addresses, or

using the zero address for sealable addresses may lead to incorrect behavior or

misconfiguration of the protocol.


Throughout the codebase, multiple instances of missing zero-address checks were identified:


  - The addition of new members through the <u><mark>`[newMembers](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L118)`</mark></u> function within

<mark>`HashConsensus.sol`</mark> should not allow a zero address to be added as a member.

   - The address of <mark>`sealable`</mark> used by the <u><mark>`[voteReseal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ResealCommittee.sol#L38-L43)`</mark></u> function within

<mark>`ResealCommittee.sol`</mark> should not be a zero address.

   - The address of <mark>`sealable`</mark> used by the <u><mark>`[sealableResume](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L111-L119)`</mark></u> function within

<mark>`TiebreakerCoreCommittee.sol`</mark> should not be a zero address.

   - The address of <mark>`sealable`</mark> used by the <u><mark>`[sealableResume](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L96-L101)`</mark></u> function within

<mark>`TiebreakerSubCommittee.sol`</mark> should not be a zero address.


Consider adding zero-address checks to the instances listed above.


**_Update:_** _Resolved in_ _<u>[pull request #160.](https://github.com/lidofinance/dual-governance/pull/160)</u>_

### **L-06 Missing Docstrings**


Throughout the codebase, multiple instances of missing docstrings were identified:


   - The entire <u><mark>`[DualGovernance](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L23-L339)`</mark></u> <mark>,</mark> <u><mark>`[Escrow](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L43-L491)`</mark></u> <mark>,</mark> <u><mark>`[Executor](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Executor.sol#L9-L22)`</mark></u> contracts.

   - Within libraries <u><mark>`[AssetsAccounting](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L85-L422)`</mark></u> <mark>,</mark> <u><mark>`[DualGovernanceConfig](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceConfig.sol#L8-L139)`</mark></u> <mark>,</mark>

<u><mark>`[DualGovernanceStateMachine](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceStateMachine.sol#L25-L180)`</mark></u> <mark>,</mark> <u><mark>`[DualGovernanceStateTransitions](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceStateMachine.sol#L182-L277)`</mark></u> <mark>,</mark>

<u><mark>`[ExecutableProposals](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExecutableProposals.sol#L32-L227)`</mark></u> <mark>,</mark> <u><mark>`[ExternalCalls](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExternalCalls.sol#L12-L23)`</mark></u> <mark>.</mark>

   - Within types libraries <u><mark>`[Durations](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/Duration.sol#L100-L117)`</mark></u> <mark>,</mark> <u><mark>`[ETHValues](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/ETHValue.sol#L50-L63)`</mark></u> <mark>,</mark> <u><mark>`[IndicesOneBased](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/IndexOneBased.sol#L32-L39)`</mark></u> <mark>,</mark> <u><mark>`[PercentsD16](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/PercentD16.sol#L39-L47)`</mark></u> <mark>,</mark>

<u><mark>`[SharesValues](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/SharesValue.sol#L33-L50)`</mark></u> <mark>,</mark> and <u><mark>`[Timestamps](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/Timestamp.sol#L68-L88)`</mark></u> <mark>.</mark>

   - Within <mark>`EmergencyProtectedTimelock.sol`</mark> <mark>,</mark> the <u><mark>`[MAX_AFTER_SUBMIT_DELAY](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L37)`</mark></u> <mark>,</mark>

<u><mark>`[MAX_AFTER_SCHEDULE_DELAY](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L38)`</mark></u> <mark>,</mark> <u><mark>`[MAX_EMERGENCY_MODE_DURATION](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L40)`</mark></u> <mark>,</mark>


Lido Dual Governance Audit − Low Severity − 11


<u><mark>`[MAX_EMERGENCY_PROTECTION_DURATION](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L41)`</mark></u> states variables and the

<u><mark>`[setGovernance](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L112-L115)`</mark></u> <mark>,</mark> <u><mark>`[setupDelays](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L117-L121)`</mark></u> <mark>,</mark> <u><mark>`[getGovernance](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L252-L254)`</mark></u> <mark>,</mark> <u><mark>`[getAdminExecutor](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L256-L258)`</mark></u> <mark>,</mark>

<u><mark>`[getAfterSubmitDelay](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L260-L262)`</mark></u> and <u><mark>`[getAfterScheduleDelay](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L264-L266)`</mark></u> functions.

- All <u>[the interfaces.](https://github.com/lidofinance/dual-governance/tree/8296824213195dd5421222602cbeb3f5a25017b2/contracts/interfaces)</u>




- In <mark>`ResealCommittee.sol`</mark> <mark>,</mark> the <u><mark>`[DUAL_GOVERNANCE](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ResealCommittee.sol#L18)`</mark></u> state variable.




- In <mark>`ResealManager.sol`</mark> <mark>,</mark> the <u><mark>`[PAUSE_INFINITELY](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/ResealManager.sol#L16)`</mark></u> and the

<u><mark>`[EMERGENCY_PROTECTED_TIMELOCK](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/ResealManager.sol#L17)`</mark></u> state variables.




- In <mark>`TiebreakerCoreCommittee.sol`</mark> <mark>,</mark> the <u><mark>`[DUAL_GOVERNANCE](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L29)`</mark></u> state variable and the

<u><mark>`[sealableResume](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L111-L119)`</mark></u> function.




- In <mark>`TiebreakerSubCommittee.sol`</mark> <mark>,</mark> the <u><mark>`[TIEBREAKER_CORE_COMMITTEE](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L23)`</mark></u> state



variable


Consider thoroughly documenting all functions (and their parameters) that are part of any

contract's public API. Functions implementing sensitive functionality, even if not public, should

be clearly documented as well. When writing docstrings, consider following the <u>[Ethereum](https://solidity.readthedocs.io/en/latest/natspec-format.html)</u>

<u>[Natural Specification Format](https://solidity.readthedocs.io/en/latest/natspec-format.html)</u> (NatSpec).


**_Update:_** _Partially resolved in_ _<u>[pull request #161. The Lido team stated:](https://github.com/lidofinance/dual-governance/pull/161)</u>_


_To address the issue of missing docstrings, documentation has been added to the main_

_[libraries and contracts, as outlined in PR #161. Types and interfaces were not covered in](https://github.com/lidofinance/dual-governance/pull/161)_

_this update._

### **L-07 Incorrect Comparison Used for Tiebreaker** **Voting**


The <u>[quorum check](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L64)</u> should use <mark>`>=`</mark> instead of <mark>`==`</mark> <mark>.</mark> If the owner changes the <u><mark>`[quorum](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L197)`</mark></u> via

<mark>`setQuorum`</mark> <mark>,</mark> some proposals may require scheduling through the <mark>`schedule`</mark> function if the

current support value is greater than or equal to the new quorum, as the code within <u><mark>`[_vote](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L64-L67)`</mark></u>

will not execute.


Consider replacing <mark>`==`</mark> with <mark>`>=`</mark> <mark>.</mark>


**_Update:_** _Acknowledged, not resolved. The Lido team stated:_


_Acknowledged. This scenario is expected to be very rare. However, to address it, the_

_public method_ _<mark>`HashConsensus.schedule`</mark>_ _is intentionally provided to allow anyone_

_to schedule proposals that meet or exceed the quorum without requiring committee_

_members to use the_ _<mark>`vote`</mark>_ _method. This ensures proposals are properly processed_

_even if the quorum has changed._


Lido Dual Governance Audit − Low Severity − 12


### **L-08 Escrow.requestNextWithdrawalsBatch** **Might Be Executed While the Batch Queue Is in a** **Closed State**

The <u><mark>`[requestNextWithdrawalsBatch](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L260-L290)`</mark></u> function may be invoked multiple times until all

stETH is converted into withdrawal NFTs. Upon each execution, the function tracks the IDs of

the withdrawal requests generated by these invocations. When the remaining stETH balance of

the contract falls below <mark>`WITHDRAWAL_QUEUE.MIN_STETH_WITHDRAWAL_AMOUNT()`</mark> <mark>,</mark> the

generation of withdrawal batches concludes, and subsequent function calls will <u>[revert.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L299-L303)</u>

However, it is possible to transfer stETH to the contract, causing the balance to exceed

<mark>`minStETHWithdrawalRequestAmount`</mark> <mark>.</mark> In this scenario, <u><mark>`[_batchesQueue.close()](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L273-L275)`</mark></u> is

skipped, meaning that the verification that <mark>`_batchesQueue`</mark> is in the open state is also

bypassed.


To prevent the issue described above, consider adding the <mark>`_checkInOpenedState`</mark> check to

the <mark>`requestNextWithdrawalsBatch`</mark> function. This will ensure that

<mark>`requestNextWithdrawalsBatch`</mark> can only be executed when the queue is in the open

state.


**_Update:_** _Acknowledged, not resolved. The Lido team stated:_


_Acknowledged. In the described scenario, the_ _<mark>`_checkInOpenedState`</mark>_ _check will not_

_be skipped because it is invoked within the_ _<mark>`_batchesQueue.addUnstETHIds()`</mark>_

_method. This ensures that after the queue is closed, any attempt to call the_

_<mark>`requestNextWithdrawalsBatch`</mark>_ _method will be prevented by the state_ _<mark>`check`</mark>_ _<mark>.</mark>_

### **L-09 Missing Check in** **`Escrow.requestNextWithdrawalsBatch`**


The <u><mark>`[requestNextWithdrawalsBatch](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L260-L290)`</mark></u> function of the <mark>`Escrow`</mark> contract begins by

<u>[checking if the remaining](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L273-L275)</u> amount of stETH is smaller than either

<mark>`_MIN_TRANSFERRABLE_ST_ETH_AMOUNT`</mark> or <mark>`minStETHWithdrawalRequestAmount`</mark> <mark>.</mark> If

this condition is met, it closes the batch. At the end of the execution, a <u>[similar check](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L287-L289)</u> is

performed, but it only verifies against <mark>`minStETHWithdrawalRequestAmount`</mark> <mark>.</mark>


Consider including <mark>`_MIN_TRANSFERRABLE_ST_ETH_AMOUNT`</mark> in a <u>[check](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L287)</u> to verify if the

<mark>`_batchesQueue`</mark> should be closed.


**_Update:_** _Resolved in_ _<u>[pull request #173.](https://github.com/lidofinance/dual-governance/pull/173)</u>_


Lido Dual Governance Audit − Low Severity − 13


## **Notes & Additional** **Information**

### **N-01 Lack of Security Contact**

Providing a specific security contact (such as an email or ENS name) within a smart contract

significantly simplifies the process for individuals to communicate if they identify a vulnerability

in the code. This practice is quite beneficial as it permits the code owners to dictate the

communication channel for vulnerability disclosure, eliminating the risk of miscommunication

or failure to report due to a lack of knowledge on how to do so. In addition, if the contract

incorporates third-party libraries and a bug surfaces in those, it becomes easier for their

maintainers to contact the appropriate person about the problem and provide mitigation

instructions.


Consider adding a NatSpec comment containing a security contact above each contract

definition. Using the <mark>`@custom:security-contact`</mark> convention is recommended as it has

been adopted by the <u>[OpenZeppelin Wizard](https://wizard.openzeppelin.com/)</u> and the <u>[ethereum-lists.](https://github.com/ethereum-lists/contracts#tracking-new-deployments)</u>


**_Update:_** _Acknowledged, not resolved._

### **N-02 Unnecessary Cast**


Within the <mark>`ResealManager`</mark> contract, the <u><mark>`[ITimelock(emergencyProtectedTimelock)](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/ResealManager.sol#L22)`</mark></u>

cast is unnecessary.


To improve the overall clarity and intent of the codebase, consider removing any unnecessary

casts.


**_Update:_** _Resolved in_ _<u>[pull request #174.](https://github.com/lidofinance/dual-governance/pull/174)</u>_

### **N-03 Unused Errors**


Throughout the codebase, multiple instances of unused errors were identified:


   - The <u><mark>`[InvalidSecondSealRageSupport](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceConfig.sol#L13)`</mark></u> <u>error</u> in <mark>`DualGovernanceConfig.sol`</mark>

   - The <u><mark>`[TimestampUnderflow](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/Timestamp.sol#L7)`</mark></u> <u>error</u> in <mark>`Timestamp.sol`</mark>


Lido Dual Governance Audit − Notes & Additional Information − 14


To improve the overall clarity, intentionality, and readability of the codebase, consider either

using or removing any currently unused errors.


**_Update:_** _Resolved in_ _<u>[pull request #162.](https://github.com/lidofinance/dual-governance/pull/162)</u>_

### **N-04 Duplicate Event Emissions**


If a setter function does not verify whether the value has changed, it opens up the possibility

for event spamming, incorrectly signaling that the value has changed when it has not.

Repeatedly emitting identical values can confuse off-chain clients. The

<u><mark>`[setResealCommittee](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L313-L318)`</mark></u> function sets <mark>`_resealCommittee`</mark> and emits an event without

checking if the value has changed.


Consider adding a check statement to revert the transaction if the value remains unchanged.


**_Update:_** _Resolved in_ _<u>[pull request #163.](https://github.com/lidofinance/dual-governance/pull/163)</u>_

### **N-05 Missing Named Parameters in Mappings**


Since <u>[Solidity 0.8.18, developers can utilize named parameters in mappings. This means](https://github.com/ethereum/solidity/releases/tag/v0.8.18)</u>

mappings can take the form of <mark>`mapping(KeyType KeyName? => ValueType`</mark>

<mark>`ValueName?)`</mark> <mark>.</mark> This updated syntax provides a more transparent representation of a

mapping's purpose.


Throughout the codebase, multiple instances of mappings without named parameters were

identified:


   - The <u><mark>`[_hashStates](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L43)`</mark></u> <u>state variable</u> in the <mark>`HashConsensus`</mark> contract

   - The <u><mark>`[approves](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L45)`</mark></u> <u>[state variable](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L45)</u> in the <mark>`HashConsensus`</mark> contract

   - The <u><mark>`[_resealNonces](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ResealCommittee.sol#L20)`</mark></u> <u>state variable</u> in the <mark>`ResealCommittee`</mark> contract

   - The <u><mark>`[_sealableResumeNonces](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L31)`</mark></u> <u>state variable</u> in the <mark>`TiebreakerCoreCommittee`</mark>

contract


Consider adding named parameters to mappings in order to improve the readability and

maintainability of the codebase.


**_Update:_** _Resolved in_ _<u>[pull request #164.](https://github.com/lidofinance/dual-governance/pull/164)</u>_


Lido Dual Governance Audit − Notes & Additional Information − 15


### **N-06 File and Library Name Mismatch**

The file name of <u><mark>`[WithdrawalBatchesQueue.sol](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol)`</mark></u> does not match the

<mark>`WithdrawalsBatchesQueue`</mark> library name.


To make the codebase easier to understand for developers and reviewers, consider renaming

the <mark>`WithdrawalBatchesQueue.sol`</mark> file to match the library name.


**_Update:_** _Resolved in_ _<u>[pull request #165.](https://github.com/lidofinance/dual-governance/pull/165)</u>_

### **N-07 Discrepancies Between Interfaces and** **Implementation Contracts**


Throughout the codebase, multiple instances of discrepancies between the interfaces and

implementation contracts were identified:


   - The <u><mark>`[resealSealable](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L303)`</mark></u> function uses <mark>`sealable`</mark> as the parameter name, whereas the

interface uses <u><mark>`[sealables](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/interfaces/IDualGovernance.sol#L23)`</mark></u> <mark>.</mark>

   - The <u><mark>`[startRageQuit](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L250)`</mark></u> function implementation uses the

<mark>`rageQuitExtensionPeriodDuration`</mark> and <mark>`rageQuitEthWithdrawalsDelay`</mark>

parameters, whereas <u>[the interface uses](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/interfaces/IEscrow.sol#L10)</u> <mark>`rageQuitExtraTimelock`</mark> and

<mark>`rageQuitWithdrawalsTimelock`</mark> <mark>.</mark>

   - The <u><mark>`[scheduleProposal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L44)`</mark></u> function uses the <mark>`proposalId`</mark> parameter, whereas the

interface uses <u><mark>`[_proposalId](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/interfaces/ITiebreakerCoreCommittee.sol#L6)`</mark></u> <mark>.</mark>

   - The <u><mark>`[transferShares](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/interfaces/IStETH.sol#L11)`</mark></u> function should return a value of type <mark>`uint256`</mark> <mark>.</mark>

   - The interface function <u><mark>`[getProposal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/interfaces/ITimelock.sol#L32-L35)`</mark></u> returns the parameter <mark>`proposal`</mark> <mark>,</mark> whereas the

implementation returns <u><mark>`[proposalDetails](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L272-L275)`</mark></u> <mark>.</mark>

   - The interface function <u><mark>`[setGovernance](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/interfaces/ITimelock.sol#L39)`</mark></u> uses the <mark>`governance`</mark> parameter, whereas the

implementation uses <u><mark>`[newGovernance](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L112)`</mark></u> <mark>.</mark>


To ensure consistency and clarity, consider aligning the parameter names across interfaces

and implementation contracts.


**_Update:_** _Resolved in_ _<u>[pull request #166.](https://github.com/lidofinance/dual-governance/pull/166)</u>_

### **N-08 Missing Underflow Check in SharesValue**


The <u><mark>`[minus](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/SharesValue.sol#L17-L19)`</mark></u> function does not include any check to ensure that the value of the <mark>`v1`</mark> parameter

is greater than or equal to the value of the <mark>`v2`</mark> parameter.


Lido Dual Governance Audit − Notes & Additional Information − 16


Consider adding a check that reverts with an error message if the value of <mark>`v2`</mark> exceeds the

value of <mark>`v1`</mark> <mark>.</mark>


**_Update:_** _Resolved in_ _<u>[pull request #167.](https://github.com/lidofinance/dual-governance/pull/167)</u>_

### **N-09 Lack of Indexed Event Parameters for State** **Changes**


Throughout the codebase, there are state-change events that do not have indexed parameters:


   - The <u><mark>`[DualGovernanceStateChanged](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceStateMachine.sol#L66)`</mark></u> <u>event</u> in
```
   DualGovernanceStateMachine.sol
```

   - The <u><mark>`[EscrowStateChanged](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EscrowState.sol#L38)`</mark></u> <u>event</u> in <mark>`EscrowState.sol`</mark>


To improve the ability of off-chain services to search and filter for specific events, consider

<u>[indexing event parameters.](https://solidity.readthedocs.io/en/latest/contracts.html#events)</u>


**_Update:_** _Resolved in_ _<u>[pull request #168.](https://github.com/lidofinance/dual-governance/pull/168)</u>_

### **N-10 Function Visibility Overly Permissive**


Throughout the codebase, multiple instances of functions with unnecessarily permissive

visibility were identified:


   - The <u><mark>`[canSubmitProposal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L170-L172)`</mark></u> function in <mark>`DualGovernance.sol`</mark> with <mark>`public`</mark> visibility

could be limited to <mark>`external`</mark> <mark>.</mark>

   - The <u><mark>`[isEmergencyProtectionEnabled](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L214-L216)`</mark></u> <mark>,</mark> <u><mark>`[isEmergencyModeActive](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L220-L222)`</mark></u> <mark>,</mark> and

<u><mark>`[getEmergencyProtectionDetails](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L226-L228)`</mark></u> functions in

<mark>`EmergencyProtectedTimelock.sol`</mark> with <mark>`public`</mark> visibility could be limited to

<mark>`external`</mark> <mark>.</mark>

   - The <u><mark>`[addMembers](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L115-L119)`</mark></u> <mark>,</mark> <u><mark>`[removeMembers](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L128-L132)`</mark></u> <mark>,</mark> <u><mark>`[getMembers](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L137-L139)`</mark></u> <mark>,</mark> <u><mark>`[isMember](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L145-L147)`</mark></u>

<u><mark>`[setTimelockDuration](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L152-L159)`</mark></u> <mark>,</mark> <u><mark>`[setQuorum](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L164-L170)`</mark></u> <mark>,</mark> and <u><mark>`[schedule](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L177-L188)`</mark></u> functions in

<mark>`HashConsensus.sol`</mark> with <mark>`public`</mark> visibility could be limited to <mark>`external`</mark> .

   - The <u><mark>`[getProposals](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ProposalsList.sol#L19-L28)`</mark></u> <mark>,</mark> <u><mark>`[getProposalAt](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ProposalsList.sol#L34-L36)`</mark></u> <mark>,</mark> <u><mark>`[getProposal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ProposalsList.sol#L42-L44)`</mark></u> <mark>,</mark> <u><mark>`[getProposalsLength](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ProposalsList.sol#L49-L51)`</mark></u> <mark>,</mark>

and <u><mark>`[getOrderedKeys](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ProposalsList.sol#L58-L60)`</mark></u> functions in <mark>`ProposalsList.sol`</mark> with <mark>`public`</mark> visibility

could be limited to <mark>`external`</mark> <mark>.</mark>

   - The <u><mark>`[voteReseal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ResealCommittee.sol#L38-L43)`</mark></u> and <u><mark>`[getResealState](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ResealCommittee.sol#L51-L58)`</mark></u> functions in <mark>`ResealCommittee.sol`</mark> with

<mark>`public`</mark> visibility could be limited to <mark>`external`</mark> <mark>.</mark>


Lido Dual Governance Audit − Notes & Additional Information − 17


   - The <u><mark>`[reseal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/ResealManager.sol#L32-L41)`</mark></u> and <u><mark>`[resume](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/ResealManager.sol#L49-L57)`</mark></u> functions in <mark>`ResealManager.sol`</mark> with <mark>`public`</mark> visibility

could be limited to <mark>`external`</mark> <mark>.</mark>

   - The <u><mark>`[scheduleProposal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L44-L50)`</mark></u> <mark>,</mark> <u><mark>`[getScheduleProposalState](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L59-L66)`</mark></u> <mark>,</mark>

<u><mark>`[executeScheduleProposal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L71-L77)`</mark></u> <mark>,</mark> <u><mark>`[getSealableResumeNonce](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L107-L109)`</mark></u> <mark>,</mark> <u><mark>`[sealableResume](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L111-L119)`</mark></u>,

and <u><mark>`[getSealableResumeState](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L129-L135)`</mark></u> functions in <mark>`TiebreakerCoreCommittee.sol`</mark>

with <mark>`public`</mark> visibility could be limited to <mark>`external`</mark> <mark>.</mark>

   - The <u><mark>`[scheduleProposal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L43-L49)`</mark></u> <mark>,</mark> <u><mark>`[getScheduleProposalState](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L58-L65)`</mark></u> <mark>,</mark>

<u><mark>`[executeScheduleProposal](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L70-L77)`</mark></u> <mark>,</mark> <u><mark>`[sealableResume](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L96-L101)`</mark></u> <mark>,</mark> <u><mark>`[getSealableResumeState](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L110-L117)`</mark></u> <mark>,</mark>

and <u><mark>`[executeSealableResume](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L122-L129)`</mark></u> functions in <mark>`TiebreakerSubCommittee.sol`</mark> with

<mark>`public`</mark> visibility could be limited to <mark>`external`</mark> <mark>.</mark>


To better convey the intended use of functions and to potentially accrue additional gas savings,

consider changing a function's visibility to be only as permissive as required.


**_Update:_** _Resolved in_ _<u>[pull request #169.](https://github.com/lidofinance/dual-governance/pull/169)</u>_

### **N-11 Multiple Library Declarations Per File**


The <u><mark>`[DualGovernanceStateMachine.sol](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceStateMachine.sol)`</mark></u> file currently contains definitions of two libraries:

<u><mark>`[DualGovernanceStateMachine](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceStateMachine.sol#L25)`</mark></u> and <u><mark>`[DualGovernanceStateTransitions](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceStateMachine.sol#L182)`</mark></u> <mark>.</mark>


Consider separating the aforementioned two libraries into their own files to make the codebase

easier to understand for developers and reviewers.


**_Update:_** _Resolved in_ _<u>[pull request #172.](https://github.com/lidofinance/dual-governance/pull/172)</u>_

### **N-12 Inconsistent Order Within Contracts**


Throughout the codebase, there are multiple contracts that deviate from the Solidity Style

Guide due to having inconsistent ordering of functions. Functions should be grouped and

ordered based on permissiveness, and within a grouping the <mark>`view`</mark> and <mark>`pure`</mark> functions

should come last.


To improve the project's overall legibility, consider standardizing ordering throughout the

codebase as recommended by the <u>[Solidity Style Guide (Order of Functions).](https://docs.soliditylang.org/en/latest/style-guide.html#order-of-layout)</u>


**_Update:_** _Acknowledged, not resolved. The Lido team stated:_


_Acknowledged. The function ordering in the contracts deviates from the Solidity Style_

_Guide due to the project's size and complexity. The code is organized to generalize_


Lido Dual Governance Audit − Notes & Additional Information − 18


_functionality and assist external researchers and auditors in understanding the system_

_by grouping related functionalities together, even if it does not strictly adhere to_

_standard ordering guidelines._

### **N-13 Incorrect Event Parameter Name**


The parameter name used in the <u><mark>`[EmergencyExecutionCommitteeSet](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EmergencyProtection.sol#L27)`</mark></u> event should be

<mark>`newExecutionCommittee`</mark> <mark>,</mark> not <mark>`newActivationCommittee`</mark> <mark>.</mark>


Consider correcting the aforementioned parameter name.


**_Update:_** _Resolved in_ _<u>[pull request #170.](https://github.com/lidofinance/dual-governance/pull/170)</u>_

### **N-14 Confusing Variable Names**


Throughout the codebase, multiple instances of confusing variable and parameter names were

identified:


   - In the <u><mark>`[unlockWstETH](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L179-L180)`</mark></u> function, the result of the <mark>`accountStETHSharesUnlock`</mark>

function is called <mark>`wstETHUnlocked`</mark> <mark>,</mark> which should be renamed to

<mark>`unlockedStETHShares`</mark> <mark>.</mark> Conversely, the result of <mark>`WST_ETH.wrap`</mark> is called

<mark>`unlockedStETHShares`</mark> <mark>,</mark> but it should be named <mark>`wstETHUnlocked`</mark> <mark>.</mark>

   - The <u><mark>`[RageQuitStarted](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EscrowState.sol#L41)`</mark></u> event uses <mark>`rageQuitExtensionDuration`</mark> as the

parameter name, while <mark>`rageQuitExtensionPeriodDuration`</mark> is used consistently

elsewhere. Consider changing the parameter name to

<mark>`rageQuitExtensionPeriodDuration`</mark> for consistency.


**_Update:_** _Resolved in_ _<u>[pull request #175.](https://github.com/lidofinance/dual-governance/pull/175)</u>_

### **N-15 Discrepancies Between Documentation and** **Implementation**


Certain contract behaviors differ from the provided documentation:


   - The <u><mark>`[3_Key_Properties_of_Dual_Governance](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/docs/RV%20Design%20Review%20Report/3_Key_Properties_of_Dual_Governance.md)`</mark></u> markdown file states that:


Proposals cannot be executed in the Veto Signalling (both parent state and

Deactivation sub-state) and Rage Quit states.


Lido Dual Governance Audit − Notes & Additional Information − 19


However, the dual governance state is not verified in the <u><mark>`[execute](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L96-L99)`</mark></u> function.


   - The <u><mark>`[isTie](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/Tiebreaker.sol#L163-L175)`</mark></u> function returns <mark>`true`</mark> when the state is <mark>`RageQuit`</mark> and a sealable

contract is blocked. This does not match the <u>[specifcationsi](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/docs/mechanism.md)</u> <u>, which also require the pause</u>

duration to exceed <mark>`TiebreakerActivationTimeout`</mark> <mark>:</mark>


_Tiebreaker Condition A_ *: (governance state is Rage Quit) $\land$ (protocol

withdrawals are paused for a duration exceeding

<mark>`TiebreakerActivationTimeout`</mark> <mark>)</mark> .


Consider updating the documentation to align with the new specification.


**_Update:_** _Partially resolved in_ _<u>[pull request #171. The Lido team stated:](https://github.com/lidofinance/dual-governance/pull/171)</u>_


_First Point:_ _<mark>`3_Key_Properties_of_Dual_Governance`</mark>_ _markdown file is authored_

_by an external research team and is not within the scope of our current work. Second_

_[Point: Fixed in pull request #171.](https://github.com/lidofinance/dual-governance/pull/171)_

### **N-16 Gas Optimizations**


Throughout the codebase, multiple opportunities for gas optimization and code quality

improvement were identified:


   - There are multiple instances where a value is read from storage within an <mark>`if`</mark> statement

and then either assigned to another variable or used within the <mark>`if`</mark> block. This results in

increased gas usage due to two storage reads being performed. Consider caching the

value from storage before the <mark>`if`</mark> statement to optimize gas consumption. Some of the

examples include:

     - Use of <u><mark>`[status](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L407-L408)`</mark></u>

     - Use of <u><mark>`[lockedBy](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L341-L342)`</mark></u> in <mark>`AssetsAccounting.sol`</mark>

     - Use of <u><mark>`[emergencyProtectionEndsAfter](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EmergencyProtection.sol#L55-L56)`</mark></u> in <mark>`EmergencyProtection.sol`</mark>




- In the EVM, it is more gas-efficient to read values from stack than from memory or state.

As in a <mark>`for`</mark> loop, where a value is read repeatedly, it is more efficient to write the length

of an array to stack and reuse the stack variable. Consider writing the array length to

stack like <mark>`uint256 arrayLength = array.length;`</mark> and then using the

<mark>`arrayLength`</mark> variable to save gas. There are various instances where this optimization

could be applied:

   - In <u>line 207 of</u> <u><mark>`[HashConsensus.sol](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L207)`</mark></u>

   - In <u>line 224 of</u> <u><mark>`[HashConsensus.sol](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L224)`</mark></u>

   - In <u>line 239 of</u> <u><mark>`[HashConsensus.sol](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L239)`</mark></u>


Lido Dual Governance Audit − Notes & Additional Information − 20


   - In <u>line 138 of</u> <u><mark>`[Proposers.sol](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/Proposers.sol#L138)`</mark></u>

- The difference between <mark>`map._orderedKeys.length`</mark> and <mark>`offset`</mark> is <u>[calculated](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EnumerableProposals.sol#L112-L113)</u>



<u>[twice. Once within the if statement and once when assigning the result to the](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EnumerableProposals.sol#L112-L113)</u>

<mark>`keysLength`</mark> <mark>.</mark> Consider calculating the difference once.


**_Update:_** _Acknowledged, not resolved._


Lido Dual Governance Audit − Notes & Additional Information − 21


## **Conclusion**

Lido's Dual Governance codebase is a work in progress that, during the audit, was undergoing

multiple code and design-level changes. While the codebase benefits from formal verification

tests which help strengthen the invariants, it lacks sufficient unit test coverage.


Communication with the team was smooth, and they openly expressed their considerations

regarding the design. Furthermore, they promptly initiated the implementation of the suggested

solutions to address the vulnerabilities disclosed early in the audit.

### **Monitoring Recommendations**


While the audit helped identify code-level issues in the current implementation, the Lido team

is encouraged to implement monitoring operations for deployed contracts. Specifically, it is

recommended to monitor the Escrow contract and the generated rage threshold. In addition,

monitoring the changes in the balances of StETH and Withdrawal NFTs within the Escrow

contract throughout the stages of Signalling Escrow and Rage Quit Escrow could help detect

any issues early.


Lido Dual Governance Audit − Conclusion − 22


