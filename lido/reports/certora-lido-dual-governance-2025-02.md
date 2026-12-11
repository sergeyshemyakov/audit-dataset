## ​
#### **Security Assessment &** **Formal Verification**
### Final Report

# **Lido Dual Governance**
##### `February 2025`

```
Prepared for Lido

```

​ ​ ​ ​ ​ ​ ​

###### **Table of contents**


**Project Summary.................................................................................................................................................5**

Project Scope..................................................................................................................................................5
Note.................................................................................................................................................................5
Project Overview............................................................................................................................................. 5

Protocol Overview..................................................................................................................................... 8
Findings Summary.......................................................................................................................................... 9
Severity Matrix.................................................................................................................................................9
**Detailed Findings.............................................................................................................................................. 10**

Medium Severity Issues................................................................................................................................ 11
M-01 - sanity checks missing........................................................................................................................ 11
M-02 - No check that the new adminExecutor is an executor.......................................................................12
M-03 - Possible overflow than can cause the DG to get stuck in the vetoSignalling state............................13
M-04 - It is possible to execute without waiting the MIN_EXECUTION_DELAY...........................................15
Low Severity Issues...................................................................................................................................... 17
L-01 - VetoSignal the escrow for twice the time user should be able to........................................................17
L-02 - Tiebreaker can vote to resume a contract even when it is not paused...............................................18
**Formal Verification............................................................................................................................................20**

Verification Notations.....................................................................................................................................20
General Assumptions and Simplifications.....................................................................................................20
Formal Verification Properties....................................................................................................................... 21
DualGovernance........................................................................................................................................... 21
P-01. Proposer indexes match their index in the array and are always < the array length........................... 21
P-02. Dual Governance Key Property 1........................................................................................................22
P-03. Dual Governance Key Property 2........................................................................................................22
P-04. Dual Governance Key Property 3........................................................................................................23
P-05. Dual Governance Key Property 4........................................................................................................23
P-06. Dual Governance Key Property 4 Addendum......................................................................................24
P-07. Protocol Key Property 1.......................................................................................................................24
P-08. Protocol Key Property 2.......................................................................................................................25
P-09. Protocol Key Property 3.......................................................................................................................25
P-10. Protocol Key Property 4.......................................................................................................................26
P-11. Proposal Submission States................................................................................................................ 26
P-12. Proposal Scheduling States.................................................................................................................27
P-13. Only legal transitions are possible.......................................................................................................27
P-14. Ragequit Round Resets in Veto Cooldown..........................................................................................28
P-15. Cancel All Pending Proposals Caller...................................................................................................28


​ 2


​ ​ ​ ​ ​ ​ ​


P-16. Only legal transitions are possible.......................................................................................................29
Emergency Protected Timelock.....................................................................................................................30
P-17. Executed is a terminal state for a proposal..........................................................................................30
P-18. Nonzero Proposals are within bounds.................................................................................................30
P-19. Emergency Protected Timelock Key Property 1.................................................................................. 30
P-20. Emergency Protected Timelock Key Property 2.................................................................................. 31
P-21. Emergency Protection Configuration Guarded....................................................................................31
P-22. Only Governance Can Schedule......................................................................................................... 32
P-23. Only Governance Can Submit Proposals............................................................................................32
P-24. Emergency Mode Restriction...............................................................................................................33
P-25. Emergency Mode Liveness................................................................................................................. 33
P-26 .ProposalTimestampConsistency......................................................................................................... 33
P-27. Terminality of Canceled....................................................................................................................... 34
P-28. Governance changes cancels all proposals........................................................................................ 34
P-29. Combined delay is above the min execution delay.............................................................................35
P-30. Proposals with the SCHEDULED status must have been submitted getAfterSubmitDelay in the past...
35
P-31. Proposals with the EXECUTED status must have been submitted getAfterScheduleDelay in the past..
35
P-32. Proposals must wait at least MIN_EXECUTION_TIME between submission and execution..............36
P-33. No submitted proposals have a submittedAt time in the future........................................................... 36
Escrow...........................................................................................................................................................37
P-34. Batches Queue Close Front Running Resistance............................................................................... 38
P-35. Batches Queue Close Final State........................................................................................................38
P-36. Escrow Key Property 1....................................................................................................................... 39
P-37. Escrow Key Property 3........................................................................................................................ 39
P-38. Escrow Key Property 4........................................................................................................................ 40
P-39. Escrow Key Property 5........................................................................................................................ 40
P-40. Escrow Rage Quit State Final..............................................................................................................41
P-41. Valid State Rules – Escrow Data Structures stay in a safe subset of their types................................ 41
P-42. Escrow Key Property 2: Solvency........................................................................................................43
Admin Executor Rule.....................................................................................................................................44
P-43. The AdminExecutor must be an executor............................................................................................45
EPT Cancelling Rules................................................................................................................................... 45
P-44. Only governance can cancel............................................................................................................... 46
P-45. Can’t schedule after cancelling............................................................................................................46
P-46. Can’t execute or emergency execute after cancelling.........................................................................46
EPT Emergency Activation Rules................................................................................................................. 47
P-47. Emergency execute is not callable in normal mode............................................................................ 47
P-48. Emergency mode may only be activated by the proper committee address....................................... 47
P-49. activateEmergencyMode cannot be called in emergency mode......................................................... 48

​ 3


​ ​ ​ ​ ​ ​ ​


P-50. activateEmergencyMode changes mode from normal mode to emergency mode..............................48
P-51. activateEmergencyMode cannot be called after the end date.............................................................49
P-52. Proposals cannot be emergency executed other than by the proper committee.................................49
P-53. A scheduled proposal can be emergency executed before the delay elapses....................................50
EPT Emergency Config Rules.......................................................................................................................51
P-54. Only specific functions can enter or exit.............................................................................................. 51
P-55. Emergency activation committee address change scoping.................................................................51
P-56. Emergency execution committee address change scoping.................................................................52
P-57. Emergency governance address change scoping...............................................................................52
P-58. Emergency mode duration change scoping........................................................................................ 53
P-59. Emergency protection end date change scoping.................................................................................53
P-60. Admin Executor privilege required for several calls.............................................................................54
EPT Emergency Deactivation Rules............................................................................................................. 54
P-61 Deactivation and reset only possible in emergency mode....................................................................54
P-62 Anyone can deactivate after timeout.................................................................................................... 55
P-63 Only admin can deactivate before timeout........................................................................................... 55
P-64 Emergency reset caller.........................................................................................................................56
P-65 Deactivate and emergency reset both deactivate emergency mode....................................................56
P-66 Deactivate and reset both zero out the context.................................................................................... 57
P-67 Reset changes governance address.................................................................................................... 57
P-68 No proposals can be executed after emergency mode deactivation....................................................58
EPT General Config State.............................................................................................................................58
P-69 Admin Executor address change scoping............................................................................................ 58
P-70 Governance address scoping...............................................................................................................59
P-71 After submit delay change scoping.......................................................................................................59
P-72 After schedule delay change scoping...................................................................................................60
P-73 Admin Executor function call privilege..................................................................................................60
EPT General Mechanics............................................................................................................................... 61
P-74 Only governance can call submit..........................................................................................................61
P-75 Only governance can call schedule......................................................................................................61
P-76 A non-scheduled proposal cannot be executed....................................................................................62
P-77 Re-execution is not possible.................................................................................................................62
P-78 Proposal post-submit delay enforced................................................................................................... 62
P-79 Proposal post-schedule delay enforced................................................................................................63
Timelocked Governance................................................................................................................................63
P-80 Only governance can call submitProposal............................................................................................63
P-81 Only governance can call cancelAllPendingProposals.........................................................................64
**Disclaimer.......................................................................................................................................................... 65**
**About Certora.................................................................................................................................................... 65**


​ 4


​ ​ ​ ​ ​ ​ ​
## **Project Summary**


**Project Scope**


Latest Commit
Project Name Repository (link) Platform
Hash



<u>[Start: 46d667e​](https://github.com/lidofinance/dual-governance/commit/46d667ea83a461884365f8468bc48a25ca59217b)</u>
<u>[End : 3e0f1ae](https://github.com/lidofinance/dual-governance/commit/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75)</u> EVM



Lido Dual
Governance


**Note**



<u>[https://github.com/lidofinance](https://github.com/lidofinance/dual-governance)</u>
<u>[/dual-governance](https://github.com/lidofinance/dual-governance)</u>



This document describes Certora’s second audit and formal verification of Lido Dual Governance
after the Dual Governance source code underwent revisions. Details about our earlier audit and
[verification on the earlier version of Dual Governance can be found in Certora’s earlier report.](https://certora.cdn.prismic.io/certora/Z6NBsZbqstJ9-Pql_Certora_Report_Lido_DualGov_Sep2024.pdf)


**Project Overview**


This document describes the specification and verification of **Lido Dual Governance** using the Certora Prover
and manual code review findings. The work was undertaken from **January 10 2025** to **February 7 2025**


The following contract list is included in our scope (all under the `contracts` directory):


●​ `Escrow.sol`
●​ `DualGovernance.sol`
●​ `EmergencyProtectedTimelock.sol`
●​ `Escrow.sol`
●​ `Executor.sol`
●​ `ImmutableDualGovernanceConfigProvider.sol`
●​ `ResealManager.sol`
●​ `TimelockedGovernance.sol`
●​ `committees/HashConsensus.sol`
●​ `committees/ProposalsList.sol`
●​ `committees/TiebreakerCoreCommittee.sol`
●​ `committees/TiebreakerSubCommittee.sol`
●​ `interfaces/IDualGovernance.sol`

​ 5


​ ​ ​ ​ ​ ​ ​

●​ `interfaces/IDualGovernanceConfigProvider.sol`
●​ `interfaces/IEmergencyProtectedTimelock.sol`
●​ `interfaces/IEscrowBase.sol`
●​ `interfaces/IExternalExecutor.sol`
●​ `interfaces/IGovernance.sol`
●​ `interfaces/IOwnable.sol`
●​ `interfaces/IRageQuitEscrow.sol`
●​ `interfaces/IResealManager.sol`
●​ `interfaces/ISealable.sol`
●​ `interfaces/ISignallingEscrow.sol`
●​ `interfaces/IStETH.sol`
●​ `interfaces/ITiebreaker.sol`
●​ `interfaces/ITiebreakerCoreCommittee.sol`
●​ `interfaces/ITimelock.sol`
●​ `interfaces/IWithdrawalQueue.sol`
●​ `interfaces/IWstETH.sol`
●​ `libraries/AssetsAccounting.sol`
●​ `libraries/DualGovernanceConfig.sol`
●​ `libraries/DualGovernanceStateMachine.sol`
●​ `libraries/DualGovernanceStateTransitions.sol`
●​ `libraries/EmergencyProtection.sol`
●​ `libraries/EnumerableProposals.sol`
●​ `libraries/EscrowState.sol`
●​ `libraries/ExecutableProposals.sol`
●​ `libraries/ExternalCalls.sol`
●​ `libraries/Proposers.sol`
●​ `libraries/Resealer.sol`
●​ `libraries/SealableCalls.sol`
●​ `libraries/Tiebreaker.sol`
●​ `libraries/TimelockState.sol`
●​ `libraries/WithdrawalsBatchesQueue.sol`
●​ `types/Duration.sol`
●​ `types/ETHValue.sol`
●​ `types/IndexOneBased.sol`
●​ `types/PercentD16.sol`
●​ `types/SharesValue.sol`
●​ `types/Timestamp.sol`



​ 6


​ ​ ​ ​ ​ ​ ​

The Certora Prover demonstrated that the implementation of the **Solidity** contracts above is correct with
respect to the formal rules written by the Certora team. In addition, the team performed a manual audit of all
the Solidity contracts listed above **.** During the verification process and the manual audit, the Certora team
discovered bugs in the Solidity contracts code, as listed on the following page.


​ 7


​ ​ ​ ​ ​ ​ ​
**Protocol Overview**


Currently, the Lido protocol governance consists of the Lido DAO that uses LDO voting to
approve DAO proposals, along with an optimistic voting subsystem called Easy Tracks that is
used for routine changes of low-impact parameters and falls back to LDO voting given any
objection from LDO holders.


Additionally, there is a Gate Seal emergency committee that allows pausing certain protocol
functionality (e.g. withdrawals) for a pre-configured amount of time sufficient for the DAO to vote
on and execute a proposal. The Gate Seal committee can only enact a pause once before losing
its power (so it has to be re-elected by the DAO after that).


The Dual governance mechanism (DG) is an iteration on the protocol governance that gives
stakers a say by allowing them to block DAO decisions and providing a negotiation device
between stakers and the DAO.


Another way of looking at dual governance is that it implements 1) a dynamic user-extensible
timelock on DAO decisions and 2) a rage quit mechanism for stakers taking into account the
specifics of how Ethereum withdrawals work.


​ 8


​ ​ ​ ​ ​ ​ ​
**Findings Summary**


The table below summarizes the findings of the review, including type and severity details.


**Severity** **Discovered** **Confirmed** **Fixed**


Critical 0 0 0


High 0 0 0


Medium 4 4 3


Low 2 2 1


**Total** **6** **6** **4**


**Severity Matrix**


High Medium High Critical



**Impact**



Medium Low Medium High


Low Low Low Medium


Low Medium High


**Likelihood**



​ 9


​ ​ ​ ​ ​ ​ ​
## **Detailed Findings**


**ID** **Title** **Severity** **Status**


M-01 Medium Partially Fixed
sanity checks missing



M-02
No check that the new
adminExecutor is an executor


M-03
Possible overflow than can
cause the DG to get stuck in
the vetoSignalling state


M-04
It is possible to execute
without waiting the
MIN_EXECUTION_DELAY


L-01
VetoSignal the escrow for twice
the time user should be able to


L-02
Tiebreaker can vote to resume
a contract even when it is not
paused



Medium Acknowledged


Medium Fixed


Medium Fixed


Low Acknowledged


Low Fixed



​ 10


​ ​ ​ ​ ​ ​ ​
**Medium Severity Issues**


**M-01 - sanity checks missing**


Severity: **Medium** Impact: **High** Likelihood: **Low**



Files:
<u>[DualGovernanceConfig](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/DualGovernanceConfig.sol#L74)</u>
<u>[.sol, Escrow.sol](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/DualGovernanceConfig.sol#L74)</u>


**Description:**



Status: Partially Fixed



Should add sanity checks that the parameters are in the valid range. ​
<mark>`secondSealRageQuitSupport`</mark> should not be more than 100% ​
<mark>`firstSealRageQuitSupport`</mark> should not be 0%
<mark>`vetoSignallingMinDuration`</mark> should not be 0
<mark>`rageQuitEthWithdrawalsMaxDelay`</mark> should not be max_uint32
Also in the escrow in the <mark>`initialize`</mark> <mark>‎</mark> <mark>,</mark> <mark>`minAssetsLockDuration`</mark> is not checked etc

**Recommendation:**
Add checks accordingly.

**Lido's response:** Fixed in <u>[PR-257](https://github.com/lidofinance/dual-governance/pull/257)</u>



​ 11


​ ​ ​ ​ ​ ​ ​


**M-02 - No check that the new adminExecutor is an executor**


Severity: **Medium** Impact: **High** Likelihood: **Low**



Files:
<u>[EmergencyProtectedTi](https://github.com/lidofinance/dual-governance/blob/main/contracts/EmergencyProtectedTimelock.sol#L397)</u>
<u>[melock.sol](https://github.com/lidofinance/dual-governance/blob/main/contracts/EmergencyProtectedTimelock.sol#L397)</u>



Status: Acknowledged



**Description:** if the admin executor set a non executor to the adminExecutor the DG cannot
work. This can be very bad, the whole system is stuck without an adminExcutor and the only
recovery will be the emergency reset of the governance.


`File:` EmergencyProtectedTimelock.sol

```
 function setAdminExecutor(address newAdminExecutor) external {
 _timelockState.checkCallerIsAdminExecutor();
 _timelockState.setAdminExecutor(newAdminExecutor);
 }

```

**Recommendation:**
Add a 2 step transfer of the adminExecutor role and in that 2 step add a check that the new
adminExecutor is indeed an executor.


**Lido's response:** The update of the admin executor is performed by the DAO through a Dual
Governance proposal, and the probability of misconfiguration is considered very low. To eliminate
this risk completely, any proposal updating the admin executor must include a final action that
validates the new admin executor is properly registered in Dual Governance and reverts
execution if the validation fails.


​ 12


​ ​ ​ ​ ​ ​ ​


**M-03 - Possible overflow than can cause the DG to get stuck in the vetoSignalling**
**state**


Severity: **Medium** Impact: **High** Likelihood: **Low**



Files:
<u>[DualGovernanceConfig](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/DualGovernanceConfig.sol#L208)</u>
<u>[.sol](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/DualGovernanceConfig.sol#L208)</u>


**Description:**



Status: Fixed



if there is an overflow for some configuration of <mark>`rageQuitEthWithdrawalsDelayGrowth`</mark> for
example <mark>`max_uint32`</mark> <mark>,</mark> with <mark>`rageQuitRound * rageQuitEthWithdrawalsDelayGrowth`</mark> can
overflow in the <mark>`plusSeconds`</mark> function which will DOS the DG and the escrow when a RageQuit
should happen and the only way out is the Tiebreaker committee after the tiebreakerTimeout will
pass.


`File:` DualGovernanceConfig.sol #Old

```
 function calcRageQuitWithdrawalsDelay(
 Context memory self,
 uint256 rageQuitRound
 ) internal pure returns (Duration) {
 -    return Durations.min(
 -      self.rageQuitEthWithdrawalsMinDelay.plusSeconds(
 -        rageQuitRound *
 -self.rageQuitEthWithdrawalsDelayGrowth.toSeconds()
 -      ),
 -      self.rageQuitEthWithdrawalsMaxDelay
 -    );
 }

```

`File:` DualGovernanceConfig.sol #New

```
 function calcRageQuitWithdrawalsDelay(
 Context memory self,
 uint256 rageQuitRound
 ) internal pure returns (Duration) {

```

​ 13


​ ​ ​ ​ ​ ​ ​

```
 +    uint256 rageQuitWithdrawalsDelayInSeconds =
 +self.rageQuitEthWithdrawalsMinDelay.toSeconds()
 +      + rageQuitRound *
 +self.rageQuitEthWithdrawalsDelayGrowth.toSeconds();
 +
 +    return rageQuitWithdrawalsDelayInSeconds >
 +self.rageQuitEthWithdrawalsMaxDelay.toSeconds()
 +      ? self.rageQuitEthWithdrawalsMaxDelay
 +      : Durations.from(rageQuitWithdrawalsDelayInSeconds);
 }

```

**Recommendation:**
Rewrite this in a way where even if this overflow you will get the intended behavior, like not using
the <mark>`plusSeconds`</mark> function or have some if for a case of overflow and just take the other option.


**Lido's response:** Fixed in <u>[PR-257](https://github.com/lidofinance/dual-governance/pull/257)</u>


​ 14


​ ​ ​ ​ ​ ​ ​


**M-04 - It is possible to execute without waiting the** **<mark>`MIN_EXECUTION_DELAY`</mark>**


Severity: **Medium** Impact: **High** Likelihood: **Low**



Files:
<u>[ExecutableProposals.s](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/ExecutableProposals.sol#L170)</u>
<u>[ol](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/libraries/ExecutableProposals.sol#L170)</u>



Status: Fixed



**Description:** If after submit delay is 0 and after schedule delay is non-zero in the case that we
want to make the submit delay longer and the schedule delay 0 we will get a short time in which
we can submit and execute the delay changes proposal, then we can execute immediately.


`File:` ExecutableProposals.sol #Old

```
 function execute(Context storage self, uint256 proposalId, Duration
 afterScheduleDelay) internal {
 Proposal memory proposal = self.proposals[proposalId];

 _checkProposalNotCancelled(self, proposalId, proposal.data);

 if (proposal.data.status != Status.Scheduled) {
 revert UnexpectedProposalStatus(proposalId, proposal.data.status);
 }

 if ( afterScheduleDelay.addTo(proposal.data.scheduledAt) >
 Timestamps.now() ) {
 revert AfterScheduleDelayNotPassed(proposalId);
 }

 self.proposals[proposalId].data.status = Status.Executed;

 ExternalCalls.execute(IExternalExecutor(proposal.data.executor),
 proposal.calls);
 emit ProposalExecuted(proposalId);
 }

```

`File:` ExecutableProposals.sol #New

```
 function execute(
 Context storage self,

```

​ 15


​ ​ ​ ​ ​ ​ ​

```
 uint256 proposalId,
 Duration afterScheduleDelay,
 Duration minExecutionDelay
 ) internal {
 Proposal memory proposal = self.proposals[proposalId];

 _checkProposalNotCancelled(self, proposalId, proposal.data);

 if (proposal.data.status != Status.Scheduled) {
 revert UnexpectedProposalStatus(proposalId, proposal.data.status);
 }

 if ( afterScheduleDelay.addTo(proposal.data.scheduledAt) >
 Timestamps.now() ) {
 revert AfterScheduleDelayNotPassed(proposalId);
 }

 +    if ( minExecutionDelay.addTo(proposal.data.submittedAt) >
 Timestamps.now() ) {
 +      revert MinExecutionDelayNotPassed(proposalId);
 +    }

 self.proposals[proposalId].data.status = Status.Executed;

 ExternalCalls.execute(IExternalExecutor(proposal.data.executor),
 proposal.calls);
 emit ProposalExecuted(proposalId);
 }

```

**Recommendation:**
Add a check in the execute that verifies that the time passed from the submit till the execute is
at least the <mark>`MIN_EXECUTION_DELAY`</mark>

**Lido's response:** Fixed in <u>[PR-266](https://github.com/lidofinance/dual-governance/pull/266)</u>


​ 16


​ ​ ​ ​ ​ ​ ​
**Low Severity Issues**


**L-01 - VetoSignal the escrow for twice the time user should be able to**


Severity: **Low** Impact: **Low** Likelihood: **Medium**



Files:
<u>[Escrow.sol](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/Escrow.sol#L180)</u>


**Description:**



Status: Acknowledged



Even with the minimum lock time we can use flashloans to reduce the total stEth needed to
block the system (only by vetoSignalling not rageQuit) by half by locking the flashloan and
unlocking from a different account.


Now we can lock <mark>`secondSealRageQuitSupport/2`</mark> of stEth and wait the minimum lock time after
that pass. We can just flashloan <mark>`secondSealRageQuitSupport/2`</mark> of stEth and unlock the second
half. This way we can make the system operate as if there is <mark>`secondSealRageQuitSupport`</mark> of
stEth locked when there is only half of that locked.


**Recommendation:**
Maybe add a check that the total funds that are inside the escrow (for reactivating/continuing
the VetoSignalling) are there for more than a single block, by doing so we avoid the flashloan
tricks.

**Lido's response:** The impact of the described behavior remains strictly limited to delaying DAO
proposals execution, as initiating a Rage Quit still requires locking the full

`secondSealRageQuitSupport` amount in the signalling escrow. At the same time, the feasibility

of this remains constrained by significant token amount requirements, including the initial capital

needed to enter the `VetoSignalling` state and the ongoing flash loan fees for each attempt to

prolong `VetoSignalling` beyond the `VetoSignallingDeactivation` duration.


​ 17


​ ​ ​ ​ ​ ​ ​


**L-02 - Tiebreaker can vote to resume a contract even when it is not paused**


Severity: **Low** Impact: **Low** Likelihood: **Low**



Files:
<u>[TiebreakerCoreCommi](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/committees/TiebreakerCoreCommittee.sol#L118)</u>
<u>[ttee.sol](https://github.com/lidofinance/dual-governance/blob/46d667ea83a461884365f8468bc48a25ca59217b/contracts/committees/TiebreakerCoreCommittee.sol#L118)</u>



Status: Fixed



**Description:** if there is a vote that gets approved to resume an address but that address is not
paused then the resume from the Tiebreaker will just wait until this address will be paused and
then anyone can just unpause it immediately.


`File:` TiebreakerCoreCommittee.sol #Old

```
 function sealableResume(address sealable, uint256 nonce) external {
 _checkCallerIsMember();

 if (sealable == address(0)) {
 revert InvalidSealable(sealable);
 }

 if (nonce != _sealableResumeNonces[sealable]) {
 revert ResumeSealableNonceMismatch();
 }

 (bytes memory proposalData, bytes32 key) =
 _encodeSealableResume(sealable, nonce);
 _vote(key, true);
 _pushProposal(key, uint256(ProposalType.ResumeSealable),
 proposalData);
 }

```

`File:` TiebreakerCoreCommittee.sol #New

```
 function sealableResume(address sealable, uint256 nonce) external {
 _checkCallerIsMember();
 +    checkSealableIsPaused(sealable);

 if (nonce != _sealableResumeNonces[sealable]) {

```

​ 18


​ ​ ​ ​ ​ ​ ​

```
 revert ResumeSealableNonceMismatch();
 }
 (bytes memory proposalData, bytes32 key) =
 _encodeSealableResume(sealable, nonce);
 _vote(key, true);
 _pushProposal(key, uint256(ProposalType.ResumeSealable),
 proposalData);
 }

```

**Recommendation:**
Add a check that address is paused and also inside the blockers list


**Lido's response:** Fixed in <u>[PR-264](https://github.com/lidofinance/dual-governance/pull/264)</u>



​ 19


​ ​ ​ ​ ​ ​ ​
## **Formal Verification**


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


**General Assumptions and Simplifications**


For each of the contracts under verification, we rely on “mock” contracts that give artificial and
simplified implementations of a few related contracts we do not have implementations of. We
designed these to avoid any simplifications that overly limit the scope of verification. These are
as follows:

●​ IStETH – we model this `DummyStETH.sol` as a simple ERC20 with a fixed exchange ratio of

ETH * 5 / 3 = shares amount
●​ ERC20s – DummyERC20A / DummyERC20B implement relatively standard ERC20
contracts that are identical but allow the prover to choose different addresses for various
ERC20 contracts
●​ DummyWstEth – implements a relatively standard ERC20 extended with wrap/unwrap
functions
●​ IWithdrawalQueue – we implemented a simplified version of the real withdrawal queue
that was designed to adequately capture the behavior of the real withdrawal queue
●​ We model the following functions as returning an arbitrary value on each invocation and
assume they have no side-effects on the DualGovernance contract:
Address.functionCallWithValue, ISealable.getResumeSinceTimestamp,
IOwnable.transferOwnership, Executor.execute.


​ 20


​ ​ ​ ​ ​ ​ ​

○​ Additionally, we assume functionCallWithValue, callGetResumeSinceTimestamp
behave like math functions (i.e. it will return the same value on distinct invocations
with the same parameters).


**Formal Verification Properties**


**DualGovernance**


<u>Spec General Assumptions</u>

●​ We assume the rage quit first seal threshold is greater than zero and the ragequit second seal
is greater than the first seal

<u>Spec Properties</u>


**P-01.** **Proposer indexes match their index in the array and are always < the array length**


Assumption: we assume the proposer array is less than 5 to allow us to bound the



Status: Formally Verified After Fix



iterations of loops.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



for any registered proposer, his index should be ≤

the length of the array of proposers” and “for each

entry in the struct in the array, show that the index

inside is the same as the real array index

**NOTE:** This originally caught a bug during which

there was a counterexample. It now passes after Lido

acknowledged and fixed the bug.

<u>[Report with counterxample before bug fix.](https://prover.certora.com/output/950033/49e883e03cb744548fb1d0452ece65f0?anonymousKey=a533bd9285c9352a75159262631f358df853c3da)</u>



**<mark>w2_1a_indexes</mark>**
**<mark>_match</mark>**



Formally Verified
after Fix



**Note: we ran this rule against both the code before the fix attempt was implemented and after the fix attempt**
**[was implemented (fx attempt commit linki](https://github.com/lidofinance/dual-governance/commit/cb0f532c5889af382a607ffcfbbd87cd52d1ccb5)** **[) This refers to finding C-01 from our earlier report.](https://certora.cdn.prismic.io/certora/Z6NBsZbqstJ9-Pql_Certora_Report_Lido_DualGov_Sep2024.pdf)**


​ 21


​ ​ ​ ​ ​ ​ ​


**P-02.** **Dual Governance Key Property 1**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>dg_kp_1_propo</mark>**
**<mark>sal_execution</mark>**



Verified Proposals cannot be executed in the Veto
Signaling (both parent state and Deactivation
sub-state) and Rage Quit states.



**Note: this property is meant to verify a rule from** **<u>[Lido's Key Properties documentation](https://github.com/lidofinance/dual-governance/blob/develop/docs/RV%20Design%20Review%20Report/3_Key_Properties_of_Dual_Governance.md)</u>**


**P-03. Dual Governance Key Property 2**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>dg_kp_2_propo</mark>**
**<mark>sal_submission</mark>**



Verified Proposals cannot be submitted in the Veto Signaling

Deactivation sub-state or in the Veto Cooldown

state.



​ 22


​ ​ ​ ​ ​ ​ ​


**P-04. Dual Governance Key Property 3**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>dg_kp_3_coold</mark>**
**<mark>own_execution</mark>**



Verified If a proposal was submitted after the last time the

Veto Signaling state was activated, then it cannot

be executed in the Veto Cooldown state.



**P-05. Dual Governance Key Property 4**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>dg_kp_4_single</mark>**
**<mark>_ragequit</mark>**



Verified One rage quit cannot start until the previous rage

quit has been finalized. In other words, there can

only be at most one active rage quit escrow at a

time.



​ 23


​ ​ ​ ​ ​ ​ ​


**P-06. Dual Governance Key Property 4 Addendum**



Status: Verified



Note: this only checks the state of the Veto Signaling Escrow after functions have
completed and it does not check temporary changes part-way through function
execution.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>dg_kp_4_single</mark>**
**<mark>_ragequit_aden</mark>**
**<mark>dum</mark>**



Verified The vetoSignalling Escrow is never in the RageQuit

state.



**P-07. Protocol Key Property 1**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>pp_kp_1_rageq</mark>**
**<mark>uit_extends</mark>**



Verified Regardless of the state in which a proposal is

submitted, if the stakers are able to amass and

maintain a certain amount of rage quit support

before the ProposalExecutionMinTimelock expires,

they can extend the timelock for a proportional

time, according to the dynamic timelock

calculation



​ 24


​ ​ ​ ​ ​ ​ ​


**P-08. Protocol Key Property 2**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>pp_kp_2_rageq</mark>**
**<mark>uit_trigger</mark>**



Verified PP-2: It's not possible to prevent a proposal from

being executed indefinitely without triggering a

rage quit.



**P-09. Protocol Key Property 3**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>pp_kp_3_no_in</mark>**
**<mark>definite_propos</mark>**
**<mark>al_submission_</mark>**
**<mark>block</mark>**



Verified PP-3: It's not possible to block proposal submission

indefinitely.



​ 25


​ ​ ​ ​ ​ ​ ​


**P-10. Protocol Key Property 4**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>pp_kp_4_veto_</mark>**
**<mark>signalling_deac</mark>**
**<mark>tivation_cancell</mark>**
**<mark>able</mark>**



Verified PP-4: Until the Veto Signaling Deactivation

sub-state transitions to Veto Cooldown, there is

always a possibility (given enough rage quit support)

of canceling Deactivation and returning to the

parent state (possibly triggering a rage quit

immediately afterwards).



**P-11. Proposal Submission States**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>dg_states_1_pr</mark>**
**<mark>oposal_submis</mark>**
**<mark>sion_states</mark>**



Verified If proposal submission succeeds, the system was in

one of these states: Normal, Veto Signalling, Rage

Quit



​ 26


​ ​ ​ ​ ​ ​ ​


**P-12. Proposal Scheduling States**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>dg_states_2_pr</mark>**
**<mark>oposal_schedul</mark>**
**<mark>ing_states</mark>**



Verified If proposal scheduling succeeds, the system was in

one of these states: Normal, Veto Cooldown



**P-13. Only legal transitions are possible**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>dg_transitions_</mark>**
**<mark>1_only_legal_tr</mark>**
**<mark>ansitions</mark>**



Verified If proposal scheduling succeeds, the system was in

one of these states: Normal, Veto Cooldown



​ 27


​ ​ ​ ​ ​ ​ ​


**P-14. Ragequit Round Resets in Veto Cooldown**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>ragequit_round</mark>**
**<mark>_resets_in_veto</mark>**
**<mark>cooldown</mark>**



Verified Whenever the state transitions into VetoCooldown

(with a change of state) the ragequit round becomes

0.



**P-15. Cancel All Pending Proposals Caller**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>cancel_all_pen</mark>**
**<mark>ding_proposals</mark>**



Verified Calls to cancelAllPendingProposals will fail unless

the caller is _proposalsCanceller.



​ 28


​ ​ ​ ​ ​ ​ ​


**P-16. Only legal transitions are possible**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/d183e08eeb074a449d24fe03b7d23808/?anonymousKey=dab6cff1a6ee6d6a7be42d988def12569b609109)</u>



**<mark>only_set_propo</mark>**
**<mark>sals_canceller_</mark>**
**<mark>change_cancell</mark>**
**<mark>er</mark>**



Verified No method other than setProposalsCanceller can

change the address of _proposalsCanceller



​ 29


​ ​ ​ ​ ​ ​ ​
**Emergency Protected Timelock**


<u>Spec General Assumptions</u>

<u>Spec Properties</u>


**P-17.** Executed is a terminal state for a proposal


Status: Formally Verified After Fix


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



Executed is a terminal state for a proposal, once

executed it cannot transition to any other state

NOTE: this was initially violated before a fix from

[Lido. Violated report prior to fix.](https://prover.certora.com/output/950033/f3d54807f9454c368a5f1bef1198578a?anonymousKey=c4339dd5e5ba0b5038ca4ce7767f653f25615acc) _<u>​</u>_

<u>[Link to PR with fix](https://github.com/lidofinance/dual-governance/pull/94/files)</u>



**<mark>W1_4_Terminality</mark>**
**<mark>OfExecuted</mark>**



Formally
Verified After
Fix



**[This refers to a finding from our earlier report.](https://certora.cdn.prismic.io/certora/Z6NBsZbqstJ9-Pql_Certora_Report_Lido_DualGov_Sep2024.pdf)**


**P-18.** Nonzero Proposals are within bounds


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>outOfBoundsProp</mark>**
**<mark>osalDoesNotExist</mark>**



Verified Proposals with nonzero Ids must either have an ID in

the range (0,proposalsCount] or have the NotExist

status



**P-19.** Emergency Protected Timelock Key Property 1



​ 30


​ ​ ​ ​ ​ ​ ​


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>EPT_KP_1_Submi</mark>**
**<mark>ssionToSchedulin</mark>**
**<mark>gDelay</mark>**



Verified A proposal cannot be scheduled for execution

before at least ProposalExecutionMinTimelock has

passed since its submission.



**P-20.** Emergency Protected Timelock Key Property 2


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>EPT_KP_2_Sched</mark>**
**<mark>ulingToExecution</mark>**
**<mark>Delay</mark>**



Verified A proposal cannot be executed until the emergency

protection timelock has passed since it was

scheduled.



**P-21.** Emergency Protection Configuration Guarded


Status: Verified



​ 31


​ ​ ​ ​ ​ ​ ​


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>EPT_1_Emergenc</mark>**
**<mark>yProtectionConfig</mark>**
**<mark>urationGuarded</mark>**



Verified Emergency protection configuration changes are

guarded by committees or admin executors. We

check here that the part of the state that should only

be alterable by the respective emergency

committees or through an admin proposal is indeed

not changed on any method call other than ones

correctly authorized .



**P-22.** Only Governance Can Schedule


Status: Verified


Rule Name Status Description Link to rule report



**<mark>EPT_2a_Scheduling</mark>**
**<mark>GovernanceOnly</mark>**



Verified Only governance can schedule proposals. <u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**P-23.** Only Governance Can Submit Proposals


Status: Verified


Rule Name Status Description Link to rule report



**<mark>EPT_2b_Submission</mark>**
**<mark>GovernanceOnly</mark>**



Verified Only governance can submit proposals. <u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



​ 32


​ ​ ​ ​ ​ ​ ​


**P-24.** Emergency Mode Restriction


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>EPT_3_Emergenc</mark>**
**<mark>yModeExecutionR</mark>**
**<mark>estriction</mark>**



Verified If emergency mode is active, only emergency

execution committee can execute proposals



**P-25.** Emergency Mode Liveness


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>EPT_9_Emergenc</mark>**
**<mark>yModeLiveness</mark>**



Verified When emergency mode is active, the emergency

execution committee can execute proposals

successfully



**P-26 .** ProposalTimestampConsistency



​ 33


​ ​ ​ ​ ​ ​ ​


Status: Verified


Rule Name Status Description Link to rule report



**<mark>EPT_10_Proposal</mark>**
**<mark>TimestampConsist</mark>**
**<mark>ency</mark>**



Verified Proposal timestamps reflect timelock actions <u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**P-27.** Terminality of Canceled


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>EPT_11_Terminalit</mark>**
**<mark>yOfCancelled</mark>**



Verified Canceled is a terminal state for a proposal, once

canceled it cannot transition to any other state



**P-28.** Governance changes cancels all proposals


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>EPT_12_GovChan</mark>**
**<mark>geCancelsAll</mark>**



Verified All proposals are canceled after a governance

change. This is specified by showing that it is not

possible to schedule any proposal after a call to

setGovernance.



​ 34


​ ​ ​ ​ ​ ​ ​


**P-29.** Combined delay is above the min execution delay


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>combined_delay_</mark>**
**<mark>above_min_execu</mark>**
**<mark>tion_delay</mark>**



Verified The combined afterScheduleDelay and

afterSubmitDelay is greater than or equal to

MIN_EXECUTION_DELAY



**P-30.** Proposals with the SCHEDULED status must have been submitted
getAfterSubmitDelay in the past



Status: Verified



Exception: This will not hold if setAfterSubmitDelay
is called while there are scheduled proposals
in-flight. However,



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>scheduled_propos</mark>**
**<mark>als_above_schedu</mark>**
**<mark>le_delay</mark>**



Verified A proposal cannot have status Scheduled before at

least getAfterSubmitDelay passes since the time it is

submitted _​_


_​_

This invariant does not hold because it is possible

for the delay to be changed by calling

setAfterSubmitDelay while proposals are already in

flight



**P-31.** Proposals with the EXECUTED status must have been submitted
getAfterScheduleDelay in the past



​ 35


Status: Verified



​ ​ ​ ​ ​ ​ ​


Exceptions: ​

        - This will not hold if a proposal is emergency executed (which is
expected behavior).

        - This will not hold for a proposal that was already executed if
setAfterScheduleDelay is called after execution. However executed
proposals cannot be re-executed, so this is harmless.



Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>executed_proposa</mark>**
**<mark>ls_above_schedul</mark>**
**<mark>e_delay</mark>**



Verified A proposal cannot have status Executed before at

least getAfterScheduleDelay passes since the time it

is scheduled unless it is emergency executed.


This invariant does not hold because it is possible

for the delay to be changed by calling

setAfterScheduleDelay while proposals are already

in flight



**P-32. Proposals must wait at least MIN_EXECUTION_TIME between submission and**
**execution.**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>execute_waits_</mark>**
**<mark>min_delay</mark>**



Verified A proposal can only be successfully executed if at

least MIN_EXECUTION_TIME has passed since it was

submitted.



**P-33. No submitted proposals have a submittedAt time in the future**


Status: Verified



​ 36


​ ​ ​ ​ ​ ​ ​


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/a66bbdf90c14438baeb17d0414b95667/?anonymousKey=1d916ffe2e22697a4a9d793e87a07e4b7ac193c7)</u>



**<mark>noProposalsSu</mark>**
**<mark>bmittedInFuture</mark>**


**Escrow**



Verified All existing proposals (those with status other than

NotExist) have a submittedAt time which is before or

equal to the current timestamp



<u>Spec General Assumptions</u>

●​ We assume the following function calls have no side effects on the Escrow contract and
model these as returning arbitrary numbers (with no side effects). Essentially we assume
these calls cannot re-enter the Escrow:

​ 37


​ ​ ​ ​ ​ ​ ​

○​ ResealManager: resume, reseal
■​ Safety analysis: these are only callable by Governance. So this means we trust

governance not to re-enter Escrow.
○​ Timelock: submit, schedule, execute, cancelAllNonExecutedProposals, canSchedule,
canExecute

■​ Safety analysis: _canSchedule()_ and _canExecute()_ are view functions, so they may

not reenter Escrow. _submit()_, _schedule()_, _cancelAllNonExecutedProposals()_ are all
callable only by Governance. It is technically possible for _execute()_ to reenter the
Escrow if the proposal targets Escrow, but this is guarded by the timelock and
we expect stakeholders to reject such a proposal. Further, if the Escrow is
already in use, it means the system is already in ragequit and it is not possible to
execute in this case anyway.

<u>Spec Properties</u>


**P-34.** **Batches Queue Close Front Running Resistance**


Status: Formally Verified After Fix


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/02f778c9746b49bcb3474e90dbfb7210?anonymousKey=c21e61acb893b51e4f321f83fa3ed479c390fee4)</u>



In a situation where requestNextWithdrawalsBatch

should close the queue,  there is no way to prevent it

from being closed by first calling another function.

NOTE: This rule previously resulted in a

counter-example when it was run against a bug in

[the Lido code: Counterexample Report](https://prover.certora.com/output/950033/e5f3727d644648789d25864698a9db3d?anonymousKey=63019bd721e6f4571e738277dcc446c24532a63d)



**<mark>W2_2_front_ru</mark>**
**<mark>nning</mark>**



Formally Verified
After Fix



This refers to security finding H-06 from our <u>[earlier report](https://certora.cdn.prismic.io/certora/Z6NBsZbqstJ9-Pql_Certora_Report_Lido_DualGov_Sep2024.pdf)</u>


**P-35.** **Batches Queue Close Final State**


Status: Verified



​ 38


​ ​ ​ ​ ​ ​ ​


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/02f778c9746b49bcb3474e90dbfb7210?anonymousKey=c21e61acb893b51e4f321f83fa3ed479c390fee4)</u>



**<mark>W2_2_batches</mark>**
**<mark>QueueCloseFin</mark>**
**<mark>alState</mark>**



Verified once requestNextWithdrawalsBatch results in

batchesQueue.close() all additional calls result in

close();



**P-36.** **Escrow Key Property 1**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/02f778c9746b49bcb3474e90dbfb7210?anonymousKey=c21e61acb893b51e4f321f83fa3ed479c390fee4)</u>



**<mark>E_KP_1_rageQ</mark>**
**<mark>uitSupportValu</mark>**
**<mark>e</mark>**



Verified ignoring imprecisions due to fixed-point arithmetic,

the rage quit support of an escrow is equal to the

formula from the Lido Key Properties document



**P-37.** **Escrow Key Property 3**


Status: Verified



​ 39


​ ​ ​ ​ ​ ​ ​


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/02f778c9746b49bcb3474e90dbfb7210?anonymousKey=c21e61acb893b51e4f321f83fa3ed479c390fee4)</u>



**<mark>E_KP_3_rageQu</mark>**
**<mark>itNolockUnlock</mark>**



Verified It's not possible to lock funds in or unlock funds

from an escrow that is already in the rage quit state.

locking/unlocking implies changing the

stETHLockedShares or unstETHLockedShares of an

account



**P-38.** **Escrow Key Property 4**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/02f778c9746b49bcb3474e90dbfb7210?anonymousKey=c21e61acb893b51e4f321f83fa3ed479c390fee4)</u>



**<mark>E_KP_4_unlock</mark>**
**<mark>MinTime</mark>**



Verified An agent cannot unlock their funds until

SignallingEscrowMinLockTime has passed since this

user last locked funds.



**P-39.** **Escrow Key Property 5**


Status: Verified



​ 40


​ ​ ​ ​ ​ ​ ​


Rule Name Status Description Link to rule report



**<mark>E_KP_5_rageQ</mark>**
**<mark>uitStarter</mark>**



Verified only dual governance can start a rage quit <u>[Report](https://prover.certora.com/output/65266/02f778c9746b49bcb3474e90dbfb7210?anonymousKey=c21e61acb893b51e4f321f83fa3ed479c390fee4)</u>



**P-40.** **Escrow Rage Quit State Final**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/02f778c9746b49bcb3474e90dbfb7210?anonymousKey=c21e61acb893b51e4f321f83fa3ed479c390fee4)</u>



**<mark>E_State_1_rage</mark>**
**<mark>QuitFinalState</mark>**



Verified If the state of an escrow is RageQuitEscrow, we can

execute any method and it will still be in the same

state afterwards. Essentially it is a terminal state.



**P-41.** **Valid State Rules – Escrow Data Structures stay in a safe subset of their types.**


Status: Verified


Rule Name Status Description Link to rule report



**<mark>validState_batchQue</mark>**
**<mark>uesSum</mark>**


**<mark>validState_batchesQu</mark>**
**<mark>eue_claimed_vs_act</mark>**
**<mark>ual_1</mark>**


**<mark>validState_batchesQu</mark>**
**<mark>eue_distinct_unstETH</mark>**



Verified countofBatchIds is as expected <u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>



Verified If an id is within the claimed indexes then it is

marked as claimed in the withdrawal queue


Verified All unstEth are less than the lastRequestId and first

batch if exists.



<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>


<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>



​ 41


**<mark>Records</mark>**


**<mark>validState_batchesQu</mark>**
**<mark>eue_monotonicity</mark>**


**<mark>validState_batchesQu</mark>**
**<mark>eue_ordering</mark>**


**<mark>validState_batchesQu</mark>**
**<mark>eue_withdrawalQueu</mark>**
**<mark>e</mark>**


**<mark>validState_claimedUn</mark>**
**<mark>stEth</mark>**


**<mark>validState_nonInitializ</mark>**
**<mark>ed</mark>**


**<mark>validState_partialSum</mark>**
**<mark>Monotonicity_1</mark>**


**<mark>validState_partialSum</mark>**
**<mark>Monotonicity_2</mark>**


**<mark>validState_partialSum</mark>**
**<mark>OfClaimedUnstETH</mark>**



​ ​ ​ ​ ​ ​ ​


Verified Valid state of withdrawalQueue:

1. an id is claimed only if it a valid requestId and

was finalized

2. an id is finalized iff it is le lastFinalizedRequestId


Verified The first id in each entry is greater than the last in the

previous entry


Verified Validity of batch queue ids:

1. The last id in the last entry is less than or equal

to the lastRequestId in withdrawal queue

2. Escrow is the owner of the listed ids


Verified Total claimed unstEth is the partial sum of claimed of

the lastFinalizedRequestId+ 1



Verified claimed unstETHRecords properties:

1. if an unstETHRecord is finalized (status 2) then

it is marked as finalized and not claimed in the

withdrawal queue

2. if an unstETHRecord is claimed or withdrawn

(status 3 or 4) then it is marked as finalized and

claimed in the withdrawal queue



<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>


<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>


<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>


<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>



Verified Before initialization everything is zero <u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>



Verified partial sum of withdrawn is le partial sum of claimed,

by at least the element that is claimed but not

withdrawn.



<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>



Verified partial sum of two ids is as expected <u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>



<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>



​ 42


​ ​ ​ ​ ​ ​ ​


**<mark>validState_ragequit</mark>** Verified Once rageQuit start, batch queues are either open or

closed



<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>



**<mark>validState_signalling</mark>**
**<mark>validState_totalETHId</mark>**
**<mark>s</mark>**


**<mark>validState_totalLocke</mark>**
**<mark>dShares</mark>**


**<mark>validState_withdrawal</mark>**
**<mark>Queue</mark>**


**<mark>validState_withdrawn</mark>**
**<mark>Eth</mark>**


**<mark>valid_batchIndex</mark>**



Verified while in signaling no claims and no batch queues <u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>



Verified Current sum of all locked shares is less or equal the

total lockedShares


Verified Valid state of withdrawalQueue:

1. an id is claimed only if it a valid requestId and

was finalized

2. an id is finalized iff it is le lastFinalizedRequestId


Verified Total withdrawn unstEth is the partial sum of

withdrawn of the lastFinalizedRequestId+ 1


Verified Last claimed batch index is lt the length of batch

queue, if exists



<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>


<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>


<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>


<u>[Report](https://prover.certora.com/output/65266/0d422b6ade3c4f2c9a67e644b9952157?anonymousKey=d2981d885931a770d3f135375db5ef41c88c5d5c)</u>



**P-42.** **Escrow Key Property 2: Solvency**


Status: Verified


Rule Name Status Description Link to rule report


​ 43


​ ​ ​ ​ ​ ​ ​


**<mark>solvency_ETH</mark>** Verified The total valuation accounting for unstaked eth,

claimed eth, locked staked eth, staked eth, locked

shares, claimed unstaked eth, and withdrawn

unstaked eth must be less than the native balance of

the contract.



<u>[Report](https://prover.certora.com/output/65266/4c5904d0a5f34b84acb2c0df7ccd81d9/?anonymousKey=0d39281c4900976d0b6081d5e9fbfc36d2954440)</u>

claimNext must be run

separately to avoid

timeouts:

<u>[Report](https://prover.certora.com/output/65266/d841ca66b1be4204818001b2fcdc3360/?anonymousKey=dba89e888d0fc7920aa6f4e3fde0d9ff31fda373)</u>

<u>[Report](https://prover.certora.com/output/65266/05b7910d19a44a6eb0887a810b923b73/?anonymousKey=2db0102d1b573e1d32552d8acbdc6f39a83cce6b)</u>


<u>[Report](https://prover.certora.com/output/65266/4c5904d0a5f34b84acb2c0df7ccd81d9/?anonymousKey=0d39281c4900976d0b6081d5e9fbfc36d2954440)</u>


<u>[Report](https://prover.certora.com/output/65266/4c5904d0a5f34b84acb2c0df7ccd81d9/?anonymousKey=0d39281c4900976d0b6081d5e9fbfc36d2954440)</u>


<u>[Report](https://prover.certora.com/output/65266/4c5904d0a5f34b84acb2c0df7ccd81d9/?anonymousKey=0d39281c4900976d0b6081d5e9fbfc36d2954440)</u>



**<mark>solvency_ETH_</mark>**
**<mark>before_ragequit</mark>**


**<mark>solvency_stET</mark>**
**<mark>H_before_rage</mark>**
**<mark>quit</mark>**


**<mark>solvency_zero</mark>**
**<mark>WstEthBalance</mark>**


**<mark>solvency_batch</mark>**
**<mark>esQueue_solve</mark>**
**<mark>nt_leftToClaim</mark>**


**<mark>solvency_batch</mark>**
**<mark>esQueue_allCla</mark>**
**<mark>imed</mark>**



Verified Before rage quit eth value of escrow can not be

reduced


Verified Total holding of stEth before rageQuit start is at

least the value of lockedShared


Verified Total holding of wst_eth is zero as all wst_eth are

converted to st_eth



Verified Those request id left to claim are indeed not claimed <u>[Report](https://prover.certora.com/output/65266/6212f737a72745f3b860af89209a3f79/?anonymousKey=6510ee67979a27e92f090c3e96dbbe83e5ca4a17)</u>



Verified When all NFTs are claimed (according to internal

accounting), the last one has been claimed



<u>[Report](https://prover.certora.com/output/65266/6212f737a72745f3b860af89209a3f79/?anonymousKey=6510ee67979a27e92f090c3e96dbbe83e5ca4a17)</u>



**Admin Executor Rule**


<u>Spec General Assumptions</u>

●​ startRageQuit, initialize, and setMinAssetsLockDuration are all modeled as returning a
non-determinstic number and having no side effects on contracts under verification.

<u>Spec Properties</u>


​ 44


​ ​ ​ ​ ​ ​ ​


**P-43.** The AdminExecutor must be an executor


Status: Violated


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/1c7b680978284933b031822db9b8ffc1/?anonymousKey=2b0ed187ffd63473b1852390690064e3bd84d234)</u>



**<mark>admin_executo</mark>**
**<mark>r_is_executor</mark>**



Violated The AdminExecutor must always be an Executor. This

is an invariant.


This does not hold and the property is violated

because setAdminExecutor can transfer the

AdminExecutor role to an address that is not actually

an Executor. _​_


_​_

This corresponds to security finding M-02



**EPT Cancelling Rules**


<u>Spec General Assumptions</u>

●​ Same as general verification assumptions

<u>Spec Properties</u>



​ 45


​ ​ ​ ​ ​ ​ ​


**P-44.** Only governance can cancel


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/4898a37fcf4c48c7a114839495c7fdba/?anonymousKey=ea14531836afa8a67df0dd438a8bf15d51d80ab4)</u>



<mark>EPT_C1_only_gove</mark>
<mark>rnance_can_canc</mark>
<mark>el</mark>



Verified cancelAllNonExecutedProposals cannot be called by

any address other than the governance address



**P-45.** Can’t schedule after cancelling


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/4898a37fcf4c48c7a114839495c7fdba/?anonymousKey=ea14531836afa8a67df0dd438a8bf15d51d80ab4)</u>



<mark>EPT_C2_cant_sch</mark>
<mark>edule_after_canc</mark>
<mark>elling</mark>



Verified after cancelAllNonExecutedProposals is called, no

previously submitted proposal can be scheduled at

any point in time



**P-46.** Can’t execute or emergency execute after cancelling


Status: Verified


Rule Name Status Description Link to rule report


​ 46


<mark>EPT_C3_cant_exe</mark>
<mark>cute_or_emergen</mark>
<mark>cyexecute_after_</mark>
<mark>cancelling</mark>



​ ​ ​ ​ ​ ​ ​


Verified after cancelAllNonExecutedProposals is called, no

previously submitted proposal (including scheduled

ones) can be executed or emergency executed at

any point in time



<u>[Report](https://prover.certora.com/output/65266/4898a37fcf4c48c7a114839495c7fdba/?anonymousKey=ea14531836afa8a67df0dd438a8bf15d51d80ab4)</u>



**EPT Emergency Activation Rules**


<u>Spec General Assumptions</u>

●​ This has all “Spec General Assumptions” from Emergency Protected Timelock

<u>Spec Properties</u>


**P-47.** Emergency execute is not callable in normal mode


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/c5038280728346b4960361479b09b4d3/?anonymousKey=a793afcf77d467995cf92b61d3afbbea420201fb)</u>



<mark>EPT_EA1_execute_</mark>
<mark>not_in_normal</mark>



Verified emergencyExecute cannot be called in normal mode



**P-48.** Emergency mode may only be activated by the proper committee address


Status: Verified


Rule Name Status Description Link to rule report


​ 47


<mark>EPT_EA2_activate</mark>
<mark>_only_by_commit</mark>
<mark>tee</mark>



​ ​ ​ ​ ​ ​ ​


Verified activateEmergencyMode cannot be called by any

address other than the emergency activation

committee address



<u>[Report](https://prover.certora.com/output/65266/c5038280728346b4960361479b09b4d3/?anonymousKey=a793afcf77d467995cf92b61d3afbbea420201fb)</u>



**P-49.** activateEmergencyMode cannot be called in emergency mode


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/c5038280728346b4960361479b09b4d3/?anonymousKey=a793afcf77d467995cf92b61d3afbbea420201fb)</u>



<mark>EPT_EA3_activate</mark>
<mark>_not_in_emergen</mark>
<mark>cy_mode</mark>



Verified activateEmergencyMode cannot be called in

emergency mode



**P-50.** activateEmergencyMode changes mode from normal mode to emergency mode



Status: Verified



Note: we prove this only for the case where emergencyModeDuration
is greater than zero as emergency mode cannot be activated
otherwise.



Rule Name Status Description Link to rule report


​ 48


<mark>EPT_EA4_activate</mark>
<mark>_changes_to_em</mark>
<mark>ergency</mark>



​ ​ ​ ​ ​ ​ ​


Verified activateEmergencyMode changes mode from

normal mode to emergency mode



<u>[Report](https://prover.certora.com/output/65266/c5038280728346b4960361479b09b4d3/?anonymousKey=a793afcf77d467995cf92b61d3afbbea420201fb)</u>



**P-51.** activateEmergencyMode cannot be called after the end date


We assume the block timestamp is less than 2^40 to avoid an
Status: Verified
overflow.


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/c5038280728346b4960361479b09b4d3/?anonymousKey=a793afcf77d467995cf92b61d3afbbea420201fb)</u>



<mark>EPT_EA5_activate</mark>
<mark>_not_after_protec</mark>
<mark>tion_end</mark>



Verified activateEmergencyMode cannot be called after

emergency protection end date passes



**P-52.** Proposals cannot be emergency executed other than by the proper committee


Status: Verified


Rule Name Status Description Link to rule report


​ 49


<mark>EPT_EA6_only_co</mark>
<mark>mmittee_can_em</mark>
<mark>ergency_execute</mark>



​ ​ ​ ​ ​ ​ ​


Verified a proposal cannot be emergency executed by any

address other than the emergency execution

committee address



<u>[Report](https://prover.certora.com/output/65266/c5038280728346b4960361479b09b4d3/?anonymousKey=a793afcf77d467995cf92b61d3afbbea420201fb)</u>



**P-53.** A scheduled proposal can be emergency executed before the delay elapses


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/c5038280728346b4960361479b09b4d3/?anonymousKey=a793afcf77d467995cf92b61d3afbbea420201fb)</u>



<mark>EPT_EA7_can_em</mark>
<mark>ergency_execute_</mark>
<mark>before_delay_pas</mark>
<mark>ses</mark>



Verified a scheduled proposal can be emergency executed

before the post-schedule delay passes



​ 50


​ ​ ​ ​ ​ ​ ​
**EPT Emergency Config Rules**


<u>Spec General Assumptions</u>

●​ Same as general verification assumptions

<u>Spec Properties</u>


**P-54.** Only specific functions can enter or exit


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/fba03a588ab745b283f20e431d6194e6/?anonymousKey=264ac982875c26b28b0d0ac11cdf0e98522264bc)</u>



<mark>EPT_EC1_only_sp</mark>
<mark>ecif</mark> i <mark>c_functions_c</mark>
<mark>an_enter_or_exit</mark>



Verified emergency mode can only be entered or exited as a

result of one of the following calls:

activateEmergencyMode,

deactivateEmergencyMode,

emergencyReset



**P-55.** Emergency activation committee address change scoping


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/fba03a588ab745b283f20e431d6194e6/?anonymousKey=264ac982875c26b28b0d0ac11cdf0e98522264bc)</u>



<mark>EPT_EC2_only_sp</mark>
<mark>ecif</mark> i <mark>c_functions_c</mark>
<mark>an_change_activa</mark>
<mark>tion_committee</mark>



Verified emergency activation committee address can only

be changed as a result of one of the following calls:

setEmergencyProtectionActivationCommittee,

deactivateEmergencyMode, emergencyReset



​ 51


​ ​ ​ ​ ​ ​ ​


**P-56.** Emergency execution committee address change scoping


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/fba03a588ab745b283f20e431d6194e6/?anonymousKey=264ac982875c26b28b0d0ac11cdf0e98522264bc)</u>



<mark>EPT_EC3_only_sp</mark>
<mark>ecif</mark> i <mark>c_functions_c</mark>
<mark>an_change_execu</mark>
<mark>tion_committee</mark>



Verified emergency execution committee address can only

be changed as a result of one of the following calls:

setEmergencyProtectionExecutionCommittee,

deactivateEmergencyMode, e



**P-57.** Emergency governance address change scoping


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/fba03a588ab745b283f20e431d6194e6/?anonymousKey=264ac982875c26b28b0d0ac11cdf0e98522264bc)</u>



<mark>EPT_EC4_only_sp</mark>
<mark>ecif</mark> i <mark>c_function_ca</mark>
<mark>n_change_govern</mark>
<mark>ance</mark>



Verified emergency governance address can only be

changed as a result of a setEmergencyGovernance

call



​ 52


​ ​ ​ ​ ​ ​ ​


**P-58.** Emergency mode duration change scoping


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/fba03a588ab745b283f20e431d6194e6/?anonymousKey=264ac982875c26b28b0d0ac11cdf0e98522264bc)</u>



<mark>EPT_EC5_only_sp</mark>
<mark>ecif</mark> i <mark>c_functions_c</mark>
<mark>an_change_durati</mark>
<mark>on</mark>



Verified emergency mode duration can only be changed as a

result of one of the following calls:

setEmergencyModeDuration,

deactivateEmergencyMode,

emergencyReset



**P-59.** Emergency protection end date change scoping


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/fba03a588ab745b283f20e431d6194e6/?anonymousKey=264ac982875c26b28b0d0ac11cdf0e98522264bc)</u>



<mark>EPT_EC6_only_sp</mark>
<mark>ecif</mark> i <mark>c_functions_c</mark>
<mark>an_change_prote</mark>
<mark>ction_end</mark>



Verified emergency_protection end date can only be

changed as a result of one of the following calls:

setEmergencyProtectionEndDate,

deactivateEmergencyMode, emergencyReset



​ 53


​ ​ ​ ​ ​ ​ ​


**P-60.** Admin Executor privilege required for several calls


Status: Verified


Rule Name Status Description Link to rule report



<mark>EPT_EC7_only_ad</mark>
<mark>min_can_call</mark>



Verified



setEmergencyProtectionActivationCommittee,

setEmergencyProtectionExecutionCommittee,

setEmergencyGovernance,

setEmergencyModeDuration,

setEmergencyProtectionEndDate cannot be called

by any address other than the admin executor

address



<u>[Report](https://prover.certora.com/output/65266/fba03a588ab745b283f20e431d6194e6/?anonymousKey=264ac982875c26b28b0d0ac11cdf0e98522264bc)</u>



**EPT Emergency Deactivation Rules**


<u>Spec General Assumptions</u>

●​ Same as general verification assumptions

<u>Spec Properties</u>


**P-61 Deactivation and reset only possible in emergency mode**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/8fdb58b1ecc74d468177789bccc955a9/?anonymousKey=36f83677b36ebca4e7ec1cb826ae54edb8180469)</u>



<mark>EPT_ED1_only_in_</mark>
<mark>emergency_mode</mark>



Verified deactivateEmergencyMode and emergencyReset

can only be called in emergency mode



​ 54


​ ​ ​ ​ ​ ​ ​


**P-62 Anyone can deactivate after timeout**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/8fdb58b1ecc74d468177789bccc955a9/?anonymousKey=36f83677b36ebca4e7ec1cb826ae54edb8180469)</u>



<mark>EPT_ED2_anyone_</mark>
<mark>can_deactivate_af</mark>
<mark>ter_timeout</mark>



Verified deactivateEmergencyMode can be called by anyone

if emergency mode max duration passed since

emergency mode activation



**P-63 Only admin can deactivate before timeout**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/8fdb58b1ecc74d468177789bccc955a9/?anonymousKey=36f83677b36ebca4e7ec1cb826ae54edb8180469)</u>



<mark>EPT_ED3_only_adm</mark>
<mark>in_can_deactivate_</mark>
<mark>before_timeout</mark>



Verified deactivateEmergencyMode cannot be called by any

address other than the admin executor address if

emergency mode max duration did not pass since

emergency mode activation



​ 55


​ ​ ​ ​ ​ ​ ​


**P-64 Emergency reset caller**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/8fdb58b1ecc74d468177789bccc955a9/?anonymousKey=36f83677b36ebca4e7ec1cb826ae54edb8180469)</u>



<mark>EPT_ED4_only_ex</mark>
<mark>ecution_committe</mark>
<mark>e_can_reset</mark>



Verified emergencyReset cannot be called by any address

other than the emergency execution committee

address



**P-65 Deactivate and emergency reset both deactivate emergency mode**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/8fdb58b1ecc74d468177789bccc955a9/?anonymousKey=36f83677b36ebca4e7ec1cb826ae54edb8180469)</u>



<mark>EPT_ED5_deactiva</mark>
<mark>te_and_reset_act</mark>
<mark>ually_deactivate</mark>



Verified deactivateEmergencyMode and emergencyReset

deactivate emergency mode



​ 56


​ ​ ​ ​ ​ ​ ​


**P-66 Deactivate and reset both zero out the context**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/8fdb58b1ecc74d468177789bccc955a9/?anonymousKey=36f83677b36ebca4e7ec1cb826ae54edb8180469)</u>



<mark>EPT_ED6_deactiva</mark>
<mark>te_and_reset_null</mark>
<mark>ify_context</mark>



Verified deactivateEmergencyMode and emergencyReset

set emergency activation committee

address, emergency execution committee address,

emergency mode duration, and

emergency protection end date to zero



**P-67 Reset changes governance address**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/8fdb58b1ecc74d468177789bccc955a9/?anonymousKey=36f83677b36ebca4e7ec1cb826ae54edb8180469)</u>



<mark>EPT_ED7_reset_c</mark>
<mark>hanges_governanc</mark>
<mark>e_address</mark>



Verified emergencyReset changes governance address to

the emergency governance address



​ 57


​ ​ ​ ​ ​ ​ ​


**P-68 No proposals can be executed after emergency mode deactivation**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/8fdb58b1ecc74d468177789bccc955a9/?anonymousKey=36f83677b36ebca4e7ec1cb826ae54edb8180469)</u>



<mark>EPT_ED8_no_prop</mark>
<mark>osals_after_deacti</mark>
<mark>vate_or_reset</mark>



Verified after deactivateEmergencyMode or

emergencyReset is called, no previously submitted

proposal (including scheduled ones) can be

executed or emergency executed at any point in

time



**EPT General Config State**


<u>Spec General Assumptions</u>

●​ Same as general verification assumptions

<u>Spec Properties</u>


**P-69 Admin Executor address change scoping**


Status: Verified


Rule Name Status Description Link to rule report



<mark>EPT_GC1_only_set</mark>
<mark>_admin_execute_</mark>
<mark>can_change_admi</mark>
<mark>n_executor</mark>



Verified



<u>[Report](https://prover.certora.com/output/65266/580158c4990346f697303e6ddf92a8d8/?anonymousKey=2aae454c1b65c00424b920b9ce5e9cd8b495babf)</u>



admin executor address can only be changed as a

result of setAdminExecutor call



​ 58


​ ​ ​ ​ ​ ​ ​


**P-70 Governance address scoping**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/580158c4990346f697303e6ddf92a8d8/?anonymousKey=2aae454c1b65c00424b920b9ce5e9cd8b495babf)</u>



<mark>EPT_GC2_only_se</mark>
<mark>t_governance_can</mark>
<mark>_set_governance</mark>



Verified governance address can only be changed as a result

of setGovernance (or emergenceReset, see the

"Emergency mode deactivation") call



**P-71 After submit delay change scoping**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/580158c4990346f697303e6ddf92a8d8/?anonymousKey=2aae454c1b65c00424b920b9ce5e9cd8b495babf)</u>



<mark>EPT_GC3_only_se</mark>
<mark>t_after_submit_d</mark>
<mark>elay_can_set_del</mark>
<mark>ay</mark>



Verified post-submit delay can only be changed as a result of

setAfterSubmitDelay call



​ 59


​ ​ ​ ​ ​ ​ ​


**P-72 After schedule delay change scoping**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/580158c4990346f697303e6ddf92a8d8/?anonymousKey=2aae454c1b65c00424b920b9ce5e9cd8b495babf)</u>



<mark>EPT_GC4_only_se</mark>
<mark>t_after_schedule_</mark>
<mark>delay_can_set_de</mark>
<mark>lay</mark>



Verified post-schedule delay can only be changed as a result

of setAfterScheduleDelay call



**P-73 Admin Executor function call privilege**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/580158c4990346f697303e6ddf92a8d8/?anonymousKey=2aae454c1b65c00424b920b9ce5e9cd8b495babf)</u>



<mark>EPT_GC5_only_ad</mark>
<mark>min_executor_can</mark>
<mark>_call_some_functi</mark>
<mark>ons</mark>



Verified setGovernance, setAdminExecutor,

setAfterSubmitDelay, setAfterScheduleDelay,

transferExecutorOwnership cannot be called by any

address other than the admin executor address



​ 60


​ ​ ​ ​ ​ ​ ​
**EPT General Mechanics**


<u>Spec General Assumptions</u>

●​ Same as general verification assumptions

<u>Spec Properties</u>


**P-74 Only governance can call submit**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/ea751fa2c0604ae3a6b768bf81a03b5e/?anonymousKey=0d2ffe529898c45a86ef50817782e728d1816bae)</u>



<mark>EPT_GM2_only_g</mark>
<mark>overnance_can_c</mark>
<mark>all_submit</mark>



Verified submit cannot be called by any address other than

the governance address



**P-75 Only governance can call schedule**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/ea751fa2c0604ae3a6b768bf81a03b5e/?anonymousKey=0d2ffe529898c45a86ef50817782e728d1816bae)</u>



<mark>EPT_GM3_only_g</mark>
<mark>overnance_can_c</mark>
<mark>all_schedule</mark>



Verified schedule cannot be called by any address other than

the governance address



​ 61


​ ​ ​ ​ ​ ​ ​


**P-76 A non-scheduled proposal cannot be executed.**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/ea751fa2c0604ae3a6b768bf81a03b5e/?anonymousKey=0d2ffe529898c45a86ef50817782e728d1816bae)</u>



<mark>EPT_GM4_non_sc</mark>
<mark>heduled_proposal</mark>
<mark>_cant_be_execut</mark>
<mark>ed</mark>



Verified a non-scheduled proposal cannot be executed or

emergency executed at any point in time



**P-77 Re-execution is not possible**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/ea751fa2c0604ae3a6b768bf81a03b5e/?anonymousKey=0d2ffe529898c45a86ef50817782e728d1816bae)</u>



<mark>EPT_GM5_execute</mark>
<mark>d_proposal_cant_</mark>
<mark>be_executed</mark>



Verified an executed proposal cannot be re-executed or

emergency re-executed at any point in time



**P-78 Proposal post-submit delay enforced**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/ea751fa2c0604ae3a6b768bf81a03b5e/?anonymousKey=0d2ffe529898c45a86ef50817782e728d1816bae)</u>



<mark>EPT_GM6_cant_s</mark>
<mark>chedule_before_p</mark>
<mark>ost_submit_delay</mark>



Verified a proposal cannot be scheduled before the

post-submit delay passes since its submission



​ 62


​ ​ ​ ​ ​ ​ ​


**P-79 Proposal post-schedule delay enforced**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/ea751fa2c0604ae3a6b768bf81a03b5e/?anonymousKey=0d2ffe529898c45a86ef50817782e728d1816bae)</u>



<mark>EPT_GM7_cant_ex</mark>
<mark>ecute_before_pos</mark>
<mark>t_schedule_delay</mark>



Verified a scheduled proposal cannot be executed before the

post-schedule delay passes since its scheduling



**Timelocked Governance**


<u>Spec General Assumptions</u>

●​ Same as general verification assumptions

<u>Spec Properties</u>


**P-80 Only governance can call submitProposal**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/629bce16f8684c43b2b77b13446bffd6/?anonymousKey=c3b7a849f16b2ee1ac454d5cca3c481a23aae65f)</u>



<mark>TG1_only_governa</mark>
<mark>nce_can_submit_</mark>
<mark>proposal</mark>



Verified submitProposal cannot be called by any address

other than the

TimelockedGovernance.GOVERNANCE() address.



​ 63


​ ​ ​ ​ ​ ​ ​


**P-81 Only governance can call cancelAllPendingProposals**


Status: Verified


Rule Name Status Description Link to rule report



<u>[Report](https://prover.certora.com/output/65266/629bce16f8684c43b2b77b13446bffd6/?anonymousKey=c3b7a849f16b2ee1ac454d5cca3c481a23aae65f)</u>



<mark>TG2_only_governa</mark>
<mark>nce_can_cancel_</mark>
<mark>proposals</mark>



Verified cancelAllPendingProposals cannot be called by any

address other than the

TimelockedGovernance.GOVERNANCE() address.



​ 64


​ ​ ​ ​ ​ ​ ​
## **Disclaimer**


Even though we hope this information is helpful, we provide no warranty of any kind, explicit or
implied. The contents of this report should not be construed as a complete guarantee that the
contract is secure in all dimensions. In no event shall Certora or any of its employees be liable for
any claim, damages, or other liability, whether in an action of contract, tort, or otherwise, arising
from, out of, or in connection with the results reported here.

## **About Certora**


Certora is a Web3 security company that provides industry-leading formal verification tools and
smart contract audits. Certora’s flagship security product, Certora Prover, is a unique SaaS
product that automatically locates even the most rare & hard-to-find bugs on your smart
contracts or mathematically proves their absence. The Certora Prover plugs into your standard
deployment pipeline. It is helpful for smart contract developers and security researchers during
auditing and bug bounties.

Certora also provides services such as auditing, formal verification projects, and incident
response.


​ 65


