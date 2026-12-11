# Lido Dual Governance

### 12-09-2024 - 25-10-2024



0


## Table of contents

4
### 1. Project brief


6
### 2. Finding severity breakdown


7
### 3. Summary of findings


7
### 4. Conclusion


8
### 5. Findings report


Infinity approval to Withdrawal Queue may present problems for Escrow and DG system 8


Possible DG state change due to unstETH finalization 8

Medium


Incorrect configuration of MAX_EMERGENCY_PROTECTION_DURATION 9


Incorrect deployment can break TiebreakerCoreCommittee 9


Inconsistent result of the DualGovernance state view functions 9


unregisterProposer gas optimization 10


Redundant governance config validity check 10


Missing constructor check for TiebreakerActivationTimeout 11


Re-writing address of the Rage Escrow 11


Informational

Ensure that updating DualGovernance.configProvider doesn't affect the current state of

12

DualGovernanceStateMachine


Gas optimisations 13


Absence of zero check 13


Event emission for unfinalized records 14


Users can unlock only the entire balance 14



1


Informational



Redundant storage array 15


Missing parameter sanity checks 15


The WithdrawalsBatchesQueue functions improvements 16


Checking arrays' length 17


Inconsistent naming in Escrow contract and interface 17


Rage Quit support changes due to stETH rebalances 17


Incorrect natspec 18


Uninitialized TimelockState after deployment 19


Check for proposal.status in ExecutableProposals._isProposalMarkedCancelled() is required only in

20

one case


Emergency protection can last longer than MAX_EMERGENCY_PROTECTION_DURATION 21


Redundant nonce check 21


Sanity check for Emergency governance and usual Governance 22


Sanity checks for Emergency committees 22


Add system limit for number of proposers 23


Imprecise conditions for pause check in ResealManager 23


Missing zero checks 24


Additional check when converting to IndexOneBased type 24


Redundant underflow checks 24


HashConsensus._getHashState() doesn't return historical quorum and support 25


TimelockedGovernance.executeProposal() is not part of IGovernance interface 25


Define functions as external in HashConsensus 26


Use >= instead of == in HashConsensus._vote() 26


Some custom errors are never used and incorrect error name is used 26


No sanity check of SanityCheckParams 27



2


Informational



Consistency in using Timestamps.now() 27


EscrowState.setMinAssetsLockDuration() can be called out of initialization 27


Unused functions in SealableCalls 28


Use Timestamp type in EnumerableProposals.Proposal structure 28


Proposer is not saved in proposal data 28


ProposalType.ResumeSealable is not included in encoding data 29


Tiebreaker condition inconsistency 29


Sanity check for timelock delays 29



3


## 1. Project brief

Title Description



Client


Project name


Timeline

### Project Log



Lido


Lido Dual Governance


12-09-2024 - 25-10-2024



Date Commit Hash Note


20-09-2024 8296824213195dd5421222602cbeb3f5a25017b2 Initial commit


05-02-2025 3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75 Reaudit

### Short Overview


Lido Dual Governance is a new architecture for managing the entire protocol, now allowing users to express their disagreement
with the DAO. In traditional DAO structures, token holders make decisions that determine the protocol's development and
updates, while regular users have no way to influence or halt an on-chain proposal if they disagree.


The new governance update in Lido enables users to block a proposal, and if they fail to reach an agreement with token
holders, they can exit the system. The traditional DAO and other proposal mechanisms remain the same, but now their
proposals are not executed directly—they must first pass through Dual Governance system of contracts.


During a certain period, users can express their disagreement by sending stETH, wstETH, or ERC-721 from the Withdrawal
Queue into a special contract called Escrow. Thus, Escrow can also be seen as an oracle reflecting the level of user
disagreement with DAO decisions.


Depending on the percentage of funds deposited into Escrow and the time elapsed, Dual Governance changes its state. In a
positive scenario, users and token holders reach an agreement, either canceling the proposals or withdrawing funds from
Escrow, returning Dual Governance to its original state. In a negative scenario, where no agreement is reached, a RageQuit
state is activated that grants users the ability and time to withdraw their ETH. During this period, no proposals are executed.



4


### Project Scope

The audit covered the following files:


<u>[Escrow.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/Escrow.sol)</u> <u>[AssetsAccounting.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/AssetsAccounting.sol)</u> <u>[DualGovernance.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/DualGovernance.sol)</u>


<u>[EmergencyProtectedTimelock.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/EmergencyProtectedTimelock.sol)</u> <u>[HashConsensus.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/committees/HashConsensus.sol)</u> <u>[ExecutableProposals.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/ExecutableProposals.sol)</u>


<u>[DualGovernanceStateMachine.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/DualGovernanceStateMachine.sol)</u> <u>[Tiebreaker.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/Tiebreaker.sol)</u> <u>[EmergencyProtection.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/EmergencyProtection.sol)</u>


<u>[DualGovernanceConfig.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/DualGovernanceConfig.sol)</u> <u>[EscrowState.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/EscrowState.sol)</u> <u>[Proposers.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/Proposers.sol)</u>


<u>[TiebreakerCoreCommittee.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/committees/TiebreakerCoreCommittee.sol)</u> <u>[TiebreakerSubCommittee.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/committees/TiebreakerSubCommittee.sol)</u> <u>[Duration.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/types/Duration.sol)</u>


<u>[TimelockState.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/TimelockState.sol)</u> <u>[EnumerableProposals.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/EnumerableProposals.sol)</u> <u>[PercentD16.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/types/PercentD16.sol)</u>


<u>[ETHValue.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/types/ETHValue.sol)</u> <u>[ImmutableDualGovernanceConfigProvider.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/ImmutableDualGovernanceConfigProvider.sol)</u> <u>[Timestamp.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/types/Timestamp.sol)</u>


<u>[TimelockedGovernance.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/TimelockedGovernance.sol)</u> <u>[SharesValue.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/types/SharesValue.sol)</u> <u>[ResealManager.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/ResealManager.sol)</u>


<u>[IndexOneBased.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/types/IndexOneBased.sol)</u> <u>[ProposalsList.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/committees/ProposalsList.sol)</u> <u>[Executor.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/Executor.sol)</u>


<u>[SealableCalls.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/SealableCalls.sol)</u> <u>[ExternalCalls.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/ExternalCalls.sol)</u> <u>[Resealer.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/Resealer.sol)</u>


<u>[DualGovernanceStateTransitions.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/DualGovernanceStateTransitions.sol)</u> <u>[WithdrawalsBatchesQueue.sol](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/WithdrawalsBatchesQueue.sol)</u>


5


## 2. Finding severity breakdown

All vulnerabilities discovered during the audit are classified based on their potential severity and have the following


classification:


Severity Description



Critical


High


Medium


Informational



Bugs leading to assets theft, fund access locking, or any other loss of funds to be transferred to any
party.


Bugs that can trigger a contract failure. Further recovery is possible only by manual modification of
the contract state or replacement.


Bugs that can break the intended contract logic or expose it to DoS attacks, but do not cause direct
loss of funds.


Bugs that do not have a significant immediate impact and could be easily fixed.



Based on the feedback received from the Client regarding the list of findings discovered by the Contractor, they are assigned


the following statuses:


Status Description



Fixed


Acknowledged



Recommended fixes have been made to the project code and no longer affect its security.


The Client is aware of the finding. Recommendations for the finding are planned to be resolved in
the future.



6


## 3. Summary of findings

Severity # of Findings



Critical


High


Medium


Informational


Total



0 (0 fixed, 0 acknowledged)


0 (0 fixed, 0 acknowledged)


4 (3 fixed, 1 acknowledged)


42 (29 fixed, 13 acknowledged)


46 (32 fixed, 14 acknowledged)


## 4. Conclusion

During the audit of the codebase, 46 issues were found in total:


4 medium severity issues (3 fixed, 1 acknowledged)
42 informational severity issues (29 fixed, 13 acknowledged)


[The final reviewed commit is 3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75](https://github.com/lidofinance/dual-governance/tree/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75)



7


## 5. Findings report

#### Infinity approval to Withdrawal Queue may present problems for Escrow and MEDIUM-01 DG system Description


#### Acknowledged



[Line: Escrow.sol#L130](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L130)
Infinite approval is given from the Escrow to Withdrawal Queue to request withdrawals for locked stETH when the rage quit
state is activated. It is given at the moment of the initialization, not at the moment when requests are performed. This may
pose problems and may allow DAO to violate the DG rules. Consider a scenario:

1. Withdrawal Queue has infinite approval to transfer funds from Escrow
2. Malicious DAO makes a proposal to upgrade WQ implementation to be able to arbitrarily transfer these funds.
3. To gain more support from stETH holders DAO may propose to burn shares from escrow to increase the value of other
holders
4. This may lead to a situation when some of the holders will be afraid to lock funds in Escrow due to the risk that
upgraded WQ may transfer their funds. Other holders won't be against DAO because the value of their shares will be
increased if the proposal passes.

#### Recommendation


We recommend removing infinite approval at the initialization step and only giving approvals to WQ for a certain amount
when withdrawals are requested and zeroing it in the same call.

#### Client's comments


The described potential issue remains even if infinite approval is not granted. For instance, a malicious DAO could
propose an upgrade that burns all stETH locked in the Escrow contract. The risk arises because the upgradability of
core contracts creates opportunities for a malicious DAO to manipulate stETH balances. The system is designed to
protect against such proposals by enabling users to utilize the Veto Signalling Escrow to initiate a Rage Quit before any
malicious proposal is executed.

#### Fixed at: MEDIUM-02 Possible DG state change due to unstETH finalization 1ffa251 Description


[Line: Escrow.sol#L221](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L221)
[In function Escrow.markUnstETHFinalized() value recalculation of locked unstETH happens when they are finalized in](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L221)
Withdrawal Queue. After these actions rage support is also changed, which may trigger a change of Dual Governance state.

#### Recommendation


We recommend adding an external call - DUAL_GOVERNANCE.activateNextState() - before and after main operations in
the Escrow.markUnstETHFinalized() function.



8


#### MEDIUM-03 Incorrect configuration of MAX_EMERGENCY_PROTECTION_DURATION Description

[Line: EmergencyProtectedTimelock.sol#L63.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L63)
The immutable variable MAX_EMERGENCY_PROTECTION_DURATION is incorrectly set to
sanityCheckParams.maxEmergencyModeDuration, when it should be set to
sanityCheckParams.maxEmergencyProtectionDuration.
If the values differ by a lot, MAX_EMERGENCY_PROTECTION_DURATION can be bigger or smaller than expected.

#### Recommendation


We recommend to set
MAX_EMERGENCY_PROTECTION_DURATION = sanityCheckParams.maxEmergencyProtectionDuration.

#### MEDIUM-04 Incorrect deployment can break TiebreakerCoreCommittee Description


#### Fixed at: 071f033 Fixed at: 40ca9e6



[Lines: TiebreakerCoreCommittee.sol#L33-L35](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L33-L35)
[The TiebreakerCoreCommittee's constructor does not call the internal HashConsensus._addMembers(). If contract](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L206)
[deployment and a public function HashConsensus.addMembers() call happen in different transactions, then the](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L115)
TiebreakerCoreCommittee's logic can be broken.
After the deployment, the HashConsensus.quorum variable will be zero, which allows scheduling any possible hash via the
[HashConsensus.schedule() function bypassing a voting process for any future proposal.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L177)


...
if (_getSupport(hash) < quorum) { // 0 < 0 -> false

revert QuorumIsNotReached();
}
...


[To execute these proposals DualGovernance has to meet Tiebreaker.isTie() requirements, thus this issue does not pose a](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/Tiebreaker.sol#L163)
threat to the governance system unless the TiebreakerCoreCommittee is not deployed during the deadlock state.

#### Recommendation


We recommend adding the HashConsensus._addMembers() call to the constructor. As an additional precaution, the quorum
variable can be set to 1 to block any possibility of unexpected execution of the HashConsensus.schedule() function.

#### Fixed at: INFORMATIONAL-01 Inconsistent result of the DualGovernance state view functions 1ffa251 Description


[The return values of the DualGovernance.canSubmitProposal(), DualGovernance.canScheduleProposal(),](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L170)
[DualGovernance.getState(), and DualGovernance.getStateDetails() will not reflect the actual state of the DualGovernance](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L210)

[as they do not invoke the state transition function DualGovernance.activateNextState().](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L183)
[Additionally, the state details are queried in the functions DualGovernance.getTiebreakerDetails() and](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L293C14-L293C34)
[DualGovernance.resealSealable() without considering possible state transitions.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L303)

#### Recommendation


[We recommend using the DualGovernanceStateTransitions.getStateTransition() to obtain the up-to-date governance state](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceStateMachine.sol#L185)
or always bundle these view function calls with the DualGovernance.activateNextState() invocation.



9


#### INFORMATIONAL-02 unregisterProposer gas optimization Description

[Line: DualGovernance.sol#L232](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L232)
[The DualGovernance.unregisterProposer() function checks if a caller is the TIMELOCK.getAdminExecutor(), hence](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L227)
TIMELOCK.getAdminExecutor() is msg.sender.
Later it checks that TIMELOCK.getAdminExecutor() still belongs to the _proposers.


if (!_proposers.isExecutor(TIMELOCK.getAdminExecutor())) {
revert UnownedAdminExecutor();
}

#### Recommendation


We recommend replacing TIMELOCK.getAdminExecutor() with msg.sender.


 - if (!_proposers.isExecutor(TIMELOCK.getAdminExecutor())) {
+ if (!_proposers.isExecutor(msg.sender)) {
revert UnownedAdminExecutor();
}


#### Fixed at: 2d44940


#### INFORMATIONAL-03 Redundant governance config validity check Acknowledged Description

Lines:

<u>[ImmutableDualGovernanceConfigProvider.sol#L32](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/ImmutableDualGovernanceConfigProvider.sol#L32)</u>
<u>[DualGovernance.sol#L329](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L329)</u>
The DualGovernanceConfig is validated twice:

[1. During the ImmutableDualGovernanceConfigProvider deployment.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/ImmutableDualGovernanceConfigProvider.sol#L31)
[2. During the DualGovernance deployment](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L105) [or the DualGovernance.setConfigProvider() execution.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L187)
If ImmutableDualGovernanceConfigProvider is the only implementation planned to be used as a config provider, then one of
the checks can be lifted.

#### Recommendation


[We recommend retaining validation in the DualGovernance._setConfigProvider() while removing it from the](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L324)
ImmutableDualGovernanceConfigProvider, reducing config deployment cost.

#### Client's comments


The validation is preserved to ensure that proposals for setting a new Dual Governance config provider do not fail due
to invalid values in the ImmutableDualGovernanceConfigProvider. This validation guarantees that a successfully
deployed ImmutableDualGovernanceConfig can always be set as the config provider.



10


#### INFORMATIONAL-04 Missing constructor check for TiebreakerActivationTimeout Description

[Lines: DualGovernance.sol#L101-L102](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L101-L102)
The contract's constructor has no validation check to ensure that minTiebreakerActivationTimeout is less than
maxTiebreakerActivationTimeout. These values initialize immutable variables and cannot be changed later.

#### Recommendation


#### Fixed at: 70542a5



We recommend introducing a sanity check in the constructor to enforce that minTiebreakerActivationTimeout is always less
than maxTiebreakerActivationTimeout.

#### Client's comments


[Fixed in 70542a52b92167ca8123aed08a1ce64bed39b734 and 602235ff3374cb4521248de7abcfa39b4395dcf3](https://github.com/lidofinance/dual-governance/commit/70542a52b92167ca8123aed08a1ce64bed39b734)

#### INFORMATIONAL-05 Re-writing address of the Rage Escrow Acknowledged Description


[Line: DualGovernanceStateMachine.sol#L125](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceStateMachine.sol#L125)
Each time the State-Machine enters the RageQuit state, it re-writes the Context.rageQuitEscrow's value, which may lead to
losing the address of the previous Escrow. Since then, there'll be no chance to obtain the address through the
DualGovernance contract interface, thus it's becoming hard to withdraw ETH.
DualGovernanceStateMachine.activateNextState:


} else if (newState == State.RageQuit) {
IEscrow signallingEscrow = self.signallingEscrow;


uint256 currentRageQuitRound = self.rageQuitRound;


/// @dev Limits the maximum value of the rage quit round to prevent failures due to arithmetic overflow
/// if the number of consecutive rage quits reaches MAX_RAGE_QUIT_ROUND.
uint256 newRageQuitRound = Math.min(currentRageQuitRound + 1, MAX_RAGE_QUIT_ROUND);
self.rageQuitRound = uint8(newRageQuitRound);


signallingEscrow.startRageQuit(
config.rageQuitExtensionPeriodDuration, config.calcRageQuitWithdrawalsDelay(newRageQuitRound)
);
self.rageQuitEscrow = signallingEscrow; // << here
_deployNewSignallingEscrow(self, escrowMasterCopy, config.minAssetsLockDuration);
}

#### Recommendation


We recommend adding a container from which all previous RageQuitEscrow addresses can be obtained.

#### Client's comments


The addresses of deployed Rage Quit Escrow contracts can be determined using emitted events, off-chain tools, or by
reviewing the transaction history of the vetoer's interactions with the contract. To simplify the process for vetoers, a
separate UI will be implemented for ETH withdrawals.



11


#### INFORMATIONAL-06 Description


#### Ensure that updating DualGovernance.configProvider doesn't affect the current state of DualGovernanceStateMachine


#### Acknowledged



[Line: DualGovernance.sol#L187](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L187)
When updating the DualGovernance.configProvider via the DualGovernance.setConfigProvider() function, the state
machine DualGovernanceStateMachine transitions might result in unintended changes due to differences between the old

and new configurations. This could lead to an inconsistency between the state before and after the configuration update.

#### Recommendation


We recommend implementing a state preservation mechanism within the DualGovernance.setConfigProvider() function.
This can be achieved by comparing the state before and after the configuration update:


function setConfigProvider(IDualGovernanceConfigProvider newConfigProvider) external {
_checkCallerIsAdminExecutor();

_stateMachine.activateNextState(_configProvider.getDualGovernanceConfig(), ESCROW_MASTER_COPY);
State stateBeforeUpdate = _stateMachine.getState();


_setConfigProvider(newConfigProvider);


_stateMachine.signallingEscrow.setMinAssetsLockDuration(
newConfigProvider.getDualGovernanceConfig().minAssetsLockDuration
);


_stateMachine.activateNextState(_configProvider.getDualGovernanceConfig(), ESCROW_MASTER_COPY);
State stateAfterUpdate = _stateMachine.getState();


if (stateBeforeUpdate != stateAfterUpdate) {
revert StatePreservationViolated();
}
}


The double call to DualGovernanceStateMachine.activateNextState() before and after the configuration update ensures
that any pending state transitions are resolved before applying the new configuration.

#### Client's comments


Inconsistency between the state before and after a configuration update is allowed and, in some scenarios, may be
inevitable. For example, if the DAO decides to lower the first seal threshold, it could trigger the activation of the Veto
Signalling state immediately after the update. With the proposed changes, such proposals would remain unexecutable
until the Rage Quit support drops below the required threshold.



12


#### INFORMATIONAL-07 Gas optimisations Description

Lines:


#### Fixed at: 8e0aaa0



<u>[DualGovernanceStateMachine.sol#L86](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceStateMachine.sol#L86)</u>
<u>[SealableCalls.sol#L50](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/SealableCalls.sol#L50)</u>
<u>[AssetsAccounting.sol#L198](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L198)</u>
<u>[EscrowState.sol#L132](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EscrowState.sol#L132)</u>
<u>[ExternalCalls.sol#L20](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExternalCalls.sol#L20)</u>
<u>[HashConsensus.sol#L73-L84](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L73-L84)</u>
[In function DualGovernanceStateMachine.activateNextState() value of Timestamps.now() is used several times. It is better](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceStateMachine.sol#L86)
to call it once to avoid wrapping and unwrapping actions every time.
[On SealableCalls.sol#L50](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/SealableCalls.sol#L50) false value is assigned to variable success, but by default, it is already false.
We can save self.assets[holder] to some variable so as not to waste gas when accessing mapping.
self.rageQuitExtensionPeriodStartedAt can be saved in a local variable.
[The ExternalCalls library makes multiple calls to the Executor contract instead of passing all data once.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Executor.sol#L9C10-L9C18)
The HashState struct occupies one slot. The HashState._markUsed() reads the _hashStates mapping three times, instead
of one.

#### Recommendation


We recommend avoiding multiple calls to get the same value, avoiding assigning the same value twice, reading the storage
once, and optimizing these parts of the code.

#### Client's comments


[Fixed in 8e0aaa0b14ca6732dae74a3fa6de83e6336be630.](https://github.com/lidofinance/dual-governance/commit/8e0aaa0b14ca6732dae74a3fa6de83e6336be630) SealableCalls was updated in
<u>[00e2514deb5da087063aad771adb1ca330e9741f.](https://github.com/lidofinance/dual-governance/commit/00e2514deb5da087063aad771adb1ca330e9741f)</u>

#### Fixed at: INFORMATIONAL-08 Absence of zero check f6f5433 Description


[Line: Escrow.sol#L207](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L207)
[Call of this function with empty calldata will result in emitting event](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L225) and activating next state.

#### Recommendation


[We recommend setting a zero check as like in Escrow.sol#L189.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L189)



13


#### INFORMATIONAL-09 Event emission for unfinalized records Description

Lines:


#### Fixed at: 0ce5711



<u>[Escrow.sol#L225](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L225)</u>
<u>[libraries/AssetsAccounting.sol#L374](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L374)</u>
[In the AssetsAccounting.accountUnstETHFinalized() function, it is possible to pass unfinalized records, specifically, the](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L241)
AssetsAccounting._finalizeUnstETHRecord() function can return (0, 0) when the claimableAmount is 0 or when the status
of UnstETHRecord is not Locked.
[This will not lead to problems with assets accounting, but all the passed records will be included in the UnstETHFinalized](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L248)
event, which may cause issues with off-chain parsing.

#### Recommendation


We recommend ensuring that unfinalized records are excluded from the event emission by reverting in case NFT can't be
finalized.

#### Client's comments


To address ambiguity in recognizing contract state changes, the UnstETHFinalized event has been modified to include
detailed information about the exact amounts finalized for each individual unstETH NFT. This ensures that off-chain
tooling can correctly distinguish finalized unstETH ids.

#### INFORMATIONAL-10 Users can unlock only the entire balance Acknowledged Description


Lines:

<u>[Escrow.sol#L148](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L148)</u>
<u>[Escrow.sol#L174](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L174)</u>
[The Escrow.unlockStETH() and Escrow.unlockWstETH() functions do not accept call data to determine the token amount to](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L148)
unlock, forcing users to withdraw all available balances from the escrow.
Although, there is the possibility to unlock the portion of the locked funds via the conversion of shares to the withdrawal NFT
[using Escrow.requestWithdrawals(uint256[] calldata stETHAmounts) and](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L232)
[Escrow.unlockUnstETH(uint256[] memory unstETHIds) functions.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L207)

#### Recommendation


We recommend adding an ability to specify unlock amount.

#### Client's comments


The decision to unlock all funds from the Signalling Escrow instance was made intentionally. Method
[requestWithdrawals() was removed in commit 525089b4634616bc6d6a43c477acc5ce6f1af665.](https://github.com/lidofinance/dual-governance/commit/525089b4634616bc6d6a43c477acc5ce6f1af665)



14


#### INFORMATIONAL-11 Redundant storage array Description

[Line: AssetsAccounting.sol#L25](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L25)
The elements of the AssetsAccounting.HolderAssets.unstETHIds array are not used.
The array is populated during the NFT lock process and shrinks on NFT unlock.
[The length is queried on the Escrow.getVetoerState() view function call.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L406)
Apart from the above instances, the array in question is not used.

#### Recommendation


We recommend replacing the array with a simple NFT counter.

#### Client's comments


#### Fixed at: 5678106



The array of locked unstETH ids is preserved to allow users to obtain the list of ids needed for further actions such as
Escrow.unlockUnstETH() and Escrow.claimUnstETH(). To facilitate this, the getter Escrow.getVetoerUnstETHIds() has
[been added in commit 56781068d8be992c5470cca3ded19d3afab6fa1b.](https://github.com/lidofinance/dual-governance/commit/56781068d8be992c5470cca3ded19d3afab6fa1b)

#### Fixed at: INFORMATIONAL-12 Missing parameter sanity checks a299026 Description


Lines:

<u>[DualGovernanceConfig.sol#L43](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceConfig.sol#L43)</u>
<u>[Proposers.sol#L68](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/Proposers.sol#L68)</u>
The Proposers.register() does not check if the proposerAccount address is the same as the executor address.
The parameter EscrowState.minAssetsLockDuration is not validated against zero.

#### Recommendation


We recommend appending a check for address equality proposerAccount != executor and the minAssetsLockDuration > 0
(or some immutable minimum value for lock duration) check in the DualGovernanceConfig.validate() function.



15


#### INFORMATIONAL-13 The WithdrawalsBatchesQueue functions improvements Description

Lines:


#### Fixed at: 140be7b



<u>[WithdrawalBatchesQueue.sol#L276-L285](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L276-L285)</u>
<u>[WithdrawalBatchesQueue.sol#L214](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L214)</u>
<u>[WithdrawalBatchesQueue.sol#L222](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L222)</u>
<u>[WithdrawalBatchesQueue.sol#L229](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L229)</u>
<u>[WithdrawalBatchesQueue.sol#L204](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L204)</u>
<u>[WithdrawalBatchesQueue.sol#L245](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L245)</u>
<u>[Escrow.sol#L423](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L423)</u>
[In the WithdrawalsBatchesQueue._getNextClaimableUnstETHIds() function, the unstETHIdsCountInTheBatch variable is](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L266)
calculated on each iteration without changing the value.


+ uint256 unstETHIdsCountInTheBatch = currentBatch.lastUnstETHId - currentBatch.firstUnstETHId + 1;
for (uint256 i = 0; i < unstETHIdsCount; ++i) {

info.lastClaimedUnstETHIdIndex += 1;

 - uint256 unstETHIdsCountInTheBatch = currentBatch.lastUnstETHId - currentBatch.firstUnstETHId + 1;
if (unstETHIdsCountInTheBatch == info.lastClaimedUnstETHIdIndex) {

info.lastClaimedBatchIndex += 1;
info.lastClaimedUnstETHIdIndex = 0;
currentBatch = self.batches[info.lastClaimedBatchIndex];
+ unstETHIdsCountInTheBatch = currentBatch.lastUnstETHId - currentBatch.firstUnstETHId + 1;
}
unstETHIds[i] = currentBatch.firstUnstETHId + info.lastClaimedUnstETHIdIndex;
}


The following WithdrawalsBatchesQueue internal functions are not used:

[1. WithdrawalsBatchesQueue.getBoundaryUnstETHId();](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L214)
[2. WithdrawalsBatchesQueue.getTotalUnstETHIdsCount().](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L222)
[The WithdrawalsBatchesQueue.getTotalUnclaimedUnstETHIdsCount() and](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L229)
[WithdrawalsBatchesQueue.getNextWithdrawalsBatches() functions (invoked from](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L204)
[Escrow.getUnclaimedUnstETHIdsCount() and Escrow.getNextWithdrawalBatch() respectively) will return data regardless of](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L415)
[the queue state. The same applies to the WithdrawalsBatchesQueue.isAllBatchesClaimed() function, but it is used in the](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L245)
correct context.
[The Escrow.isWithdrawalsBatchesFinalized() function returns WithdrawalsBatchesQueue.isClosed(). However, the naming](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L423)
might lead to misunderstandings regarding the meaning of function return value.
E.g. users might think that if Escrow.isWithdrawalsBatchesFinalized() returns True, all WithdrawalsBatchesQueue requests
can be claimed.

#### Recommendation


We recommend removing unused functions; adding state checks according to the requested data, and renaming functions to
accurately represent their actions.



16


#### INFORMATIONAL-14 Checking arrays' length Acknowledged Description

[Line: Escrow.sol#L224](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L224)
[In function Escrow.markUnstETHFinalized() two arrays are passed. Every withdrawal request should be associated with its](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L221)
hint. Inside WITHDRAWAL_QUEUE.getClaimableEther() there is no check for length equality, so if they are not equal function
will revert.

#### Recommendation


We recommend adding a check for equality of unstETHIds and hints arrays.

#### Client's comments


The lengths of the arrays are intentionally not checked to align with the logic of the
WITHDRAWAL_QUEUE.getClaimableEther() function, which does not enforce this check.

#### Fixed at: INFORMATIONAL-15 Inconsistent naming in Escrow contract and interface 072ec77 Description


Lines:

<u>[Escrow.sol#L250](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/Escrow.sol#L250)</u>
<u>[IEscrow.sol#L10](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/interfaces/IEscrow.sol#L10)</u>
The function Escrow.startRageQuit() has two parameters. In the Escrow contract, they are named
rageQuitExtensionPeriodDuration and rageQuitEthWithdrawalsDelay, which is consistent with the docs. However, the
naming of the interface parameters is different.

#### Recommendation


We recommend having the same parameters' naming in contracts and interfaces.

#### INFORMATIONAL-16 Rage Quit support changes due to stETH rebalances Acknowledged Description


Rage Quit support in Escrow contract is based on the current stETH total supply and share rate. These values are changed
on every Lido oracle report, so they affect the support and possible state transition of Dual Governance system.

#### Recommendation


We recommend calling activation of the new state in Dual Governance with every oracle report or batching these
transactions.

#### Client's comments


While changes to the Dual Governance state due to stETH rebalances from an Oracle report are possible, they are
expected to be very rare. The current design assumes that activateNextState() will be called independently and
trustlessly if the Oracle report triggers a change in the Dual Governance state.



17


#### INFORMATIONAL-17 Incorrect natspec Description

Lines:

<u>[libraries/AssetsAccounting.sol#L64](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L64)</u>
<u>[libraries/WithdrawalBatchesQueue.sol#L8](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L8)</u>
<u>[libraries/Proposers.sol#L31](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/Proposers.sol#L31)</u>
<u>[libraries/WithdrawalBatchesQueue.sol#L99](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/WithdrawalBatchesQueue.sol#L99)</u>
<u>[EscrowState.sol#L14](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EscrowState.sol#L14)</u>
<u>[libraries/AssetsAccounting.sol#L34](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/AssetsAccounting.sol#L34)</u>
[DualGovernance.sol#L255](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/DualGovernance.sol#L255)
In some cases pointed out above there are natspec inconsistencies and typos as well:


#### Fixed at: 83b4c3e



1. /// @param state is mentioned in the doc, while in the code, it's declared as UnstETHRecordStatus status.
2. /// @param Empty The initial (uninitialized) state of the WithdrawalBatchesQueue meanwhile the initial state is
declared as Absent.
3. a typo: there is supposed to be 'the' instead of 'they':


/// @param executor Address of the executor associated with proposer. When proposer submits proposals, they
execution
/// will be done with this address.


4. This element doesn't used during the claiming -> This element isn't used during the claiming
5. Describing EscrowState's states the natspec claims:


/// @param RageQuitEscrow The final state of the Escrow contract. In this state, the Escrow instance acts as an
accumulator
///    for withdrawn funds locked during the VetoSignalling phase.


while the funds can be locked during not only vetoSignalling, but Normal and VetoSignallingDeactivation phases too.

6. In struct UnstETHAccounting comment before second variable should be:


struct UnstETHAccounting {
/// @dev slot0: [0..127]
SharesValue unfinalizedShares;
/// @dev slot0: [128..255]
ETHValue finalizedETH;
}


7. The DualGovernance.canSubmitProposal() function's documentation states that proposals are forbidden in
[VetoSignalling and VetoSignallingDeactivation states, however according to the actual implementation](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/libraries/DualGovernanceStateMachine.sol#L254) proposals are
only forbidden in the VetoCooldown and VetoSignallingDeactivation states.

#### Recommendation


We recommend keeping the natspec documentation in the up-to-date and correct form.

#### Client's comments


The majority of the NatSpec inaccuracies have been eliminated. Since NatSpec changes do not affect contract logic
and only result in a metadata hash change in the bytecode, additional updates can be made separately later.



18


#### INFORMATIONAL-18 Uninitialized TimelockState after deployment Description


#### Fixed at: 6328ec1



[Line: EmergencyProtectedTimelock.sol#L53](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L53)
After EmergencyProtectedTimelock deployment, the _timelockState is left with the default zero values, meaning there is no
[delay for scheduling](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L90) [and executing](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L98) proposals.
Current flow expects EmergencyProtectedTimelock.setupDelay() to be called after deployment to initialize the
_timelockState.

#### Recommendation


We recommend adding a modifier to EmergencyProtectedTimelock.schedule() and
EmergencyProtectedTimelock.execute() that prevent calling them if the corresponding _timelockState values are unset.

#### Client's comments


The initial configuration of afterSubmitDelay and afterScheduleDelay has been moved to the constructor of the
EmergencyProtectedTimelock contract, along with the introduction of the new sanity check parameter
MIN_EXECUTION_DELAY. This ensures that the combined duration of afterSubmitDelay and afterScheduleDelay
cannot fall below MIN_EXECUTION_DELAY. These changes are intended to reduce the risk of misconfiguration of the
EmergencyProtectedTimelock during deployment and when updating delay values in the future.



19


#### INFORMATIONAL-19 Description

Lines:


#### Check for proposal.status in ExecutableProposals._isProposalMarkedCancelled() is required only in one case


#### Acknowledged



<u>[libraries/ExecutableProposals.sol#L114](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExecutableProposals.sol#L114)</u>
<u>[libraries/ExecutableProposals.sol#L132](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExecutableProposals.sol#L132)</u>
<u>[libraries/ExecutableProposals.sol#L166](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExecutableProposals.sol#L166)</u>
<u>[libraries/ExecutableProposals.sol#L177](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExecutableProposals.sol#L177)</u>
Function ExecutableProposals._isProposalMarkedCancelled() checks whether the proposal is cancelled by comparing
proposalId to lastCancelledProposalId and ensuring that proposal.status is not Executed.
However, in all the four cases specified above, the proposalState.status is checked separately and it is redundant to check
status for Executed inside the function.
[For example, in ExecutableProposals.schedule() if the proposal status is anything but Submitted, the function would revert:](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExecutableProposals.sol#L114)


if (proposalState.status != Status.Submitted || _isProposalMarkedCancelled(self, proposalId, proposalState)) {
revert ProposalNotSubmitted(proposalId);
}


[Similarly in ExecutableProposals.canSchedule(), the function will always return false in case of an unexpected status:](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExecutableProposals.sol#L177)


if (_isProposalMarkedCancelled(self, proposalId, proposalState)) return false;
return proposalState.status == Status.Submitted
&& Timestamps.now() >= afterSubmitDelay.addTo(proposalState.submittedAt);


[The only case where both checks are needed is inside ExecutableProposals.getProposalDetails() function.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExecutableProposals.sol#L195)

#### Recommendation


We recommend introducing a new private function that only checks proposalId against lastCancelledProposalId and using it
[in all cases except in ExecutableProposals.getProposalDetails().](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExecutableProposals.sol#L195)

#### Client's comments


The extra check introduces negligible gas overhead compared to the overall transaction costs, whereas adding a new
method would complicate the code.



20


#### INFORMATIONAL-20 Description


#### Emergency protection can last longer than MAX_EMERGENCY_PROTECTION_DURATION


#### Acknowledged



[Lines: EmergencyProtection.sol#L98-L102](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EmergencyProtection.sol#L98-L102)
[There is no start date for the emergency protection, the EmergencyProtection.setEmergencyProtectionEndDate() function](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EmergencyProtection.sol#L93)
checks the end date for the current timestamp.

Even if the EmergencyProtection.emergencyProtectionEndsAfter timestamp is passed, the DAO can reset the variable,
[prolonging all the previous committees as EmergencyProtection.deactivateEmergencyMode() cannot be called in the](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EmergencyProtection.sol#L65)
regular mode.

#### Recommendation


We recommend introducing the emergency protection start timestamp to provide a fixed timeline for emergency protection.

#### Client's comments


The reconfiguration of emergency protection properties is secured by the Dual Governance mechanism and is
designed to allow reactivation of emergency protection after updates to the Dual Governance system.

#### INFORMATIONAL-21 Redundant nonce check Acknowledged Description


[Lines: TiebreakerCoreCommittee.sol#L113-L115](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L113-L115)
[The TiebreakerCoreCommittee.sealableResume() function checks, if the provided nonce is equal to the nonce in the](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L111)
contract TiebreakerCoreCommittee._sealableResumeNonces[sealable].


if (nonce != _sealableResumeNonces[sealable]) {
revert ResumeSealableNonceMismatch();
}


[When the voting is passed, the TiebreakerCoreCommittee.executeSealableResume() function increments the contract](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerCoreCommittee.sol#L143)
nonce value.
[At the same time, the TiebreakerSubCommittee contract queries the nonce from the TiebreakerCoreCommittee, thus it has](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol)
no control over the value.
As soon as the TiebreakerCoreCommittee.executeSealableResume() is executed, all the TiebreakerSubCommittee can vote
and cast their votes only for new nonce, hence TiebreakerCoreCommittee.sealableResume() can't be invoked with outdated
nonce.

#### Recommendation


We recommend removing the redundant check.

#### Client's comments


The TiebreakerCoreCommittee does not restrict membership exclusively to TiebreakerSubCommittee contracts. The
implemented check ensures that invalid data cannot be submitted, even if a custom subcommittee is used as a
member.



21


#### INFORMATIONAL-22 Sanity check for Emergency governance and usual Governance Acknowledged Description

Lines:

<u>[EmergencyProtection.sol#L81](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EmergencyProtection.sol#L81)</u>
<u>[TimelockState.sol#L31](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/TimelockState.sol#L31)</u>
When setting a new address for Emergency Governance or for usual Governance, there is only one check to ensure that it is
not equal to the previous address or zero address. This allows for setting the same address for emergency governance and
[main governance. In such case if EmergencyProtectedTimelock.emergencyReset() is called, then it will revert because the](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L203)
same address will be set for main governance.

#### Recommendation


We recommend adding sanity checks for inequality of usual Governance and Emergency Governance.

#### Client's comments


The current behavior is intentional and aligns with the logic of the emergencyReset() method, which assigns the
emergencyGovernance value to the governance variable without resetting emergencyGovernance to zero.

#### INFORMATIONAL-23 Sanity checks for Emergency committees Acknowledged Description


Lines:

<u>[EmergencyProtection.sol#L131](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EmergencyProtection.sol#L131)</u>
<u>[EmergencyProtection.sol#L142](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EmergencyProtection.sol#L142)</u>
When setting a new address for EmergencyActivationCommittee or for EmergencyExecutionCommittee, there is only one
check to ensure that it is not equal to the previous address. So there is a possibility to set the same value for both
committees which contradicts the specification and their purposes. They should be different based on logic of their usage
and purpose except when one of them is zeroed.

#### Recommendation


We recommend adding sanity checks for the inequality of two emergency committees except when they are zeroed.

#### Client's comments


While the specification and typical usage recommend using distinct addresses for these committees to ensure
separation of duties, there may be situations where the same address is set for both the activation and execution
committees. For example, if the committee implementation allows the same participants to perform actions for both
committees but requires different quorums for each type.



22


#### INFORMATIONAL-24 Add system limit for number of proposers Acknowledged Description

[Line: Proposers.sol#L68](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/Proposers.sol#L68)
When registering a new proposer, there is no limit on their number. This allows the addition of large quantities of governance
systems which create risks for the entire protocol. Also unlimited number of proposers may lead to DoS of
[Proposers.getAllProposers() function.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/Proposers.sol#L136)

#### Recommendation


We recommend adding a general limit on the number of proposers in the system.

#### Client's comments


Only the Admin Executor will have the authority to register new proposers, ensuring that the total number of proposers
remains strictly limited. Additionally, the Proposers.getAllProposers() function is solely used for displaying the list of
proposers and does not impact the operation of the Dual Governance system.

#### Fixed at: INFORMATIONAL-25 Imprecise conditions for pause check in ResealManager c5e0359 Description


Lines:

<u>[ResealManager.sol#L36](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/ResealManager.sol#L36)</u>
<u>[ResealManager.sol#L53](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/ResealManager.sol#L53)</u>
[In functions ResealManager.reseal() and ResealManager.resume() there is a check if sealable is in paused state. It is needed,](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/ResealManager.sol#L32)
[because during the call of resume() function in contracts inherited from PausableUntil it may revert if pause state is passed.](https://github.com/lidofinance/lido-dao/blob/cadffa46a2b8ed6cfa1127fca2468bae1a82d6bf/contracts/0.8.9/utils/PausableUntil.sol#L8)
This is the condition to check if a contract is paused based on PausableUntil implementation:


function _checkPaused() internal view {
if (!isPaused()) {
revert PausedExpected();
}
}


function isPaused() public view returns (bool) {
return block.timestamp < RESUME_SINCE_TIMESTAMP_POSITION.getStorageUint256();
}


So, if RESUME_SINCE_TIMESTAMP equals block.timestamp, then the contract is no longer in a pausable state.

#### Recommendation


We recommend making checks for the pause state of sealable more precise in ResealManager.


...
if (sealableResumeSinceTimestamp <= block.timestamp) {
revert SealableWrongPauseState();

}
...



23


#### INFORMATIONAL-26 Missing zero checks Description

Lines:


#### Fixed at: 821c379



<u>[TimelockedGovernance.sol#L21](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/TimelockedGovernance.sol#L21)</u>
<u>[TimelockedGovernance.sol#L22](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/TimelockedGovernance.sol#L22)</u>
In TimelockedGovernance constructor values for GOVERNANCE and TIMELOCK variables are set, but there is no check for
zero address.

#### Recommendation


We recommend adding checks for zero addresses.

#### Fixed at: INFORMATIONAL-27 Additional check when converting to IndexOneBased type 2ece799 Description


[Line: IndexOneBased.sol#L33](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/IndexOneBased.sol#L33)
[In function IndexOneBased.fromOneBasedValue()](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/IndexOneBased.sol#L33) uint256 value is converted to IndexOneBased type which is uint32. It is
used to represent position in an array as if the numbering began not from zero but from one. During conversion, there is only
one check if the value exceeds type(uint32).max. Аccording to the logic of using this type zero value also shouldn't be
converted.

#### Recommendation


We recommend adding a check for zero when converting uint256 value to IndexOneBased type.


function fromOneBasedValue(uint256 oneBasedIndexValue) internal pure returns (IndexOneBased) {
if (oneBasedIndexValue > type(uint32).max || oneBasedIndexValue == 0) {
revert IndexOneBasedOverflow();
}
return IndexOneBased.wrap(uint32(oneBasedIndexValue));
}

#### Fixed at: INFORMATIONAL-28 Redundant underflow checks 2ece799 Description


Solidity 0.8.0 and up has built-in overflow and underflow checks.
The custom data types include their own underflow checks, but execute the subtraction in the base type, which results in a
slight increase in gas costs.

[1. Duration.minus()](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/Duration.sol#L54-L59)

[2. Duration.minusSeconds()](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/Duration.sol#L67-L69)
[3. ETHValue.minus()](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/ETHValue.sol#L24-L26)
[4. PercentD16.minus()](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/PercentD16.sol#L29-L31)

#### Recommendation


We recommend removing the duplicate underflow checks or adding the unchecked block to use custom errors.



24


#### Fixed at: f0dc233


#### INFORMATIONAL-29 Description


#### HashConsensus._getHashState() doesn't return historical quorum and support



[Lines: HashConsensus.sol#L103-L104](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L103-L104)
The function HashConsensus._getHashState() retrieves the quorum value from the current state, rather than storing and
returning the historical quorum value associated with each specific proposal hash.

This can lead to inconsistencies, particularly if the quorum is changed via HashConsensus.setQuorum() or
HashConsensus.addMembers()/HashConsensus.removeMembers() after a proposal is already scheduled or used, showing
that the support is less then quorum.
Additionally, if a member that voted for a proposal is removed after the proposal has passed, the dynamically calculated
[HashConsensus._getSupport() return value will change.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L103)

#### Recommendation


We recommend reflecting this behaviour in documentation and saving quorum and suppport values off-chain for past
proposals.


#### Fixed at: 140175e


#### INFORMATIONAL-30 Description

Lines:


#### TimelockedGovernance.executeProposal() is not part of IGovernance interface



<u>[IGovernance.sol#L8](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/interfaces/IGovernance.sol#L8)</u>
<u>[TimelockedGovernance.sol#L44](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/TimelockedGovernance.sol#L44)</u>
If the governance system scheduled a proposal and it is ready to be executed, anyone can execute it by making a call to the
[permissionless function EmergencyProtectedTimelock.execute().](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L96)
TimelockedGovernance contract contains a proxy function TimelockedGovernance.executeProposal() that makes the
corresponding call to the Timelock contract, but it is not present in the IGovernance interface and isn't implemented in
DualGovernance.

#### Recommendation


We recommend removing the TimelockedGovernance.executeProposal() or implementing a similar function in the
DualGovernance contract, as well as updating the IGovernance interface.



25


#### INFORMATIONAL-31 Define functions as external in HashConsensus Description

Lines:

<u>[HashConsensus.sol#L115](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L115)</u>
<u>[HashConsensus.sol#L128](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L128)</u>
<u>[HashConsensus.sol#L137](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L137)</u>
<u>[HashConsensus.sol#L145](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L145)</u>
<u>[HashConsensus.sol#L152](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L152)</u>
<u>[HashConsensus.sol#L164](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L164)</u>
<u>[HashConsensus.sol#L177](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L177)</u>
In these instances the functions are defined as public, but they aren't used within the child contract.

#### Recommendation


We recommend changing functions visibility modifier to external.

#### INFORMATIONAL-32 Use >= instead of == in HashConsensus._vote() Description


#### Fixed at: a428d7c Fixed at: f0dc233



[Line: HashConsensus.sol#L64](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L64)
The proposal is scheduled automatically if after the call to HashConsensus._vote() the quorum is reached.
However, it is possible for the contract owner to lower the quorum by calling HashConsensus.setQuorum() affecting all the
pending votes. If after lowering the required quorum the necessary support level is reached, the voters should call
[HashConsensus.schedule() function to get the proposal scheduled. Because the strict == sign is used, excess voting will not](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L177)
schedule the proposal, unless the votes are retracted.

#### Recommendation


We recommend using >= sign, scheduling proposals automatically even if the quorum was lowered.

#### Fixed at: INFORMATIONAL-33 Some custom errors are never used and incorrect error name is used cc108d3 Description


Lines:

<u>[DualGovernanceConfig.sol#13](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/DualGovernanceConfig.sol#L13)</u>
<u>[Timestamp.sol#7](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/types/Timestamp.sol#L7)</u>
<u>[types/PercentD16.sol#L30](https://github.com/lidofinance/dual-governance/blob/develop/contracts/types/PercentD16.sol#L30)</u>
Custom errors InvalidSecondSealRageSupport(PercentD16 secondSealRageQuitSupport) and TimestampOverflow() are
defined, but never used.
Also in the definition of type PercentD16::minus, the error Overflow() <u>[is raised, but the name Underflow() would be more](https://github.com/lidofinance/dual-governance/blob/develop/contracts/types/PercentD16.sol#L30)</u>
appropriate in this case.

#### Recommendation


We recommend removing redundant definitions and using relevant custom error names.

#### Client's comments


[Fixed in 2ece7998e3d9ec4b4db09571c8359c1513f3143c and cc108d39c2301e3c194242702b0e7011258c859b](https://github.com/lidofinance/dual-governance/commit/2ece7998e3d9ec4b4db09571c8359c1513f3143c)



26


#### INFORMATIONAL-34 No sanity check of SanityCheckParams Description

Lines:


#### Fixed at: b754de5



<u>[DualGovernance.sol#L56-L61](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L56-L61)</u>
<u>[EmergencyProtectedTimelock.sol#L30-L35](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/EmergencyProtectedTimelock.sol#L30-L35)</u>
In DualGovernance, and EmergencyProtectedTimelock SanityCheckParams are passed in the constructor, but they are not
checked in the code.

#### Recommendation


We recommend adding checks for zero value and minimum < maximum.

#### Client's comments


[Fixed in 70542a52b92167ca8123aed08a1ce64bed39b734 and b754de5f5a908ddab83cfdc1abce70f07b870923.](https://github.com/lidofinance/dual-governance/commit/70542a52b92167ca8123aed08a1ce64bed39b734)
Checks on the limit ranges have been implemented. Zero checks will be handled through deployment scripts and
validation.

#### Fixed at: INFORMATIONAL-35 Consistency in using Timestamps.now() cc4f0e2 Description


[Line: HashConsensus.sol#L186](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/HashConsensus.sol#L186)
Here Timestamps.now() can be used instead of Timestamps.from(block.timestamp).

#### Recommendation


We recommend using Timestamps.now() instead of converting block.timestamp

#### Fixed at: INFORMATIONAL-36 EscrowState.setMinAssetsLockDuration() can be called out of initialization 5aaab5b Description


[Line: EscrowState.sol#L98](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EscrowState.sol#L98)
If a malicious proposal is proposed by DAO to increase minAssetsLockDuration, some users can abstain from depositing to
Escrow.

#### Recommendation


We recommend setting the upper bound for minAssetsLockDuration to prevent infinite lock of assets.



27


#### INFORMATIONAL-37 Unused functions in SealableCalls Description

Lines:

<u>[SealableCalls.sol#L18](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/SealableCalls.sol#L18)</u>
<u>[SealableCalls.sol#L63](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/SealableCalls.sol#L63)</u>
SealableCalls.callPauseFor() and SealableCalls.callResume() in SealableCalls are not used in the protocol.

#### Recommendation


We recommend removing these functions to reduce the bytecode size of the library.

#### INFORMATIONAL-38 Use Timestamp type in EnumerableProposals.Proposal structure Description


#### Fixed at: 00e2514 Fixed at: cc4f0e2



[Line: EnumerableProposals.sol#L7](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/EnumerableProposals.sol#L7)
EnumerableProposals.Proposal structure has a submittedAt field defined as uint40 instead of using a custom Timestamp
type. It is inconsistent with other structures, such as ExecutableProposals.ProposalData where Timestamp is used for
[submittedAt.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/ExecutableProposals.sol#L49)
[While this value isn't used anywhere directly, it can be read via ProposalsList.getProposals().](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/ProposalsList.sol#L26)

#### Recommendation


We recommend using Timestamp type and it's auxilary library:


-Proposal memory proposal = Proposal(uint40(block.timestamp), proposalType, data);
+Proposal memory proposal = Proposal(Timestamps.now() proposalType, data);

#### Fixed at: INFORMATIONAL-39 Proposer is not saved in proposal data 8c28258 Description


[Line: DualGovernance.sol#L134.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/DualGovernance.sol#L134)
Dual Governance allows for multiple proposers to have the same executor, however, only the proposer executor is saved in
the proposal data.
If a malicious proposer is added with a trusted executor, users will only see the trusted executor in the event and proposal
getters.

#### Recommendation


We recommend to include the proposer in the proposal data.

#### Client's comments


[Fixed in 2b85627687415a22ff3547ba2ea559be53a78b1d and 8c282583cc8327b691da97757537da6a9f59d2fb. The](https://github.com/lidofinance/dual-governance/commit/2b85627687415a22ff3547ba2ea559be53a78b1d)
proposer address is now emitted in the event.



28


#### INFORMATIONAL-40 ProposalType.ResumeSealable is not included in encoding data Description


#### Fixed at: 9fecfff



[Line: TiebreakerSubCommittee.sol#L143.](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/committees/TiebreakerSubCommittee.sol#L143)
In the function TiebreakerSubCommittee._encodeSealableResume(), ProposalType.ResumeSealable is not included in
encoding data like in the function TiebreakerCoreCommittee._encodeSealableResume() which is inconsistent.

#### Recommendation


We recommend to include ProposalType.ResumeSealable in the encoding data.

#### Fixed at: INFORMATIONAL-41 Tiebreaker condition inconsistency 00e2514 Description


[Line: Tiebreaker.sol#L174](https://github.com/lidofinance/dual-governance/blob/8296824213195dd5421222602cbeb3f5a25017b2/contracts/libraries/Tiebreaker.sol#L174)
Per specification one of the tiebreaker conditions is Rage Quit state and
protocol withdrawals are paused for a duration exceeding TiebreakerActivationTimeout.
Nonetheless, the Tiebreaker.isTie implementation does not check the sealable pause duration.

#### Recommendation


We recommend validating the tiebreaker conditions.

#### INFORMATIONAL-42 Sanity check for timelock delays Acknowledged Description


[Lines: EmergencyProtectedTimelock.sol#L92-L115](https://github.com/lidofinance/dual-governance/blob/3e0f1ae5740ef8410e928f6cc106e3a5f45a5a75/contracts/EmergencyProtectedTimelock.sol#L92-L115)
The EmergencyProtectedTimelock contract imposes delays in the scheduling & execution of proposals.
The immutable parameters bound these delays:

1. afterSubmitDelay <= MAX_AFTER_SUBMIT_DELAY;
2. afterScheduleDelay <= MAX_AFTER_SCHEDULE_DELAY;
3. afterSubmitDelay + afterScheduleDelay >= MIN_EXECUTION_DELAY.
The constructor does not check if these immutable parameters contradict each other, e.g.
MAX_AFTER_SUBMIT_DELAY + MAX_AFTER_SCHEDULE_DELAY < MIN_EXECUTION_DELAY

#### Recommendation


We recommend adding a sanity check in the constructor to enforce correct parameter values.


if (MAX_AFTER_SUBMIT_DELAY + MAX_AFTER_SCHEDULE_DELAY < MIN_EXECUTION_DELAY)

revert Error();

#### Client's comments


The existing check afterSubmitDelay + afterScheduleDelay >= MIN_EXECUTION_DELAY already ensures that

MAX_AFTER_SUBMIT_DELAY + MAX_AFTER_SCHEDULE_DELAY >= MIN_EXECUTION_DELAY is satisfied. Adding
an additional check would increase deployment gas costs in the common case while only providing an early failure in
the unlikely event of misconfiguration.



29


0


