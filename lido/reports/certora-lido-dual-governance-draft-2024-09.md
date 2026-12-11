#### **‭Security Assessment &‬** **‭Formal Verification‬**
### ‭Draft‬ ‭Report‬

# **‭Lido Dual Governance‬**
##### `‭September 2024‬`

```
‭Prepared for Lido‬

```

###### **‭Table of content‬**

**‭Project‬‭Summary‬‭.................................................................................................................................................‬‭5‬**

‭Project‬‭Scope‬‭..................................................................................................................................................‬‭5‬
‭Project‬‭Overview‬‭.............................................................................................................................................‬‭5‬

‭Protocol‬‭Overview‬‭.....................................................................................................................................‬‭7‬
‭Findings‬‭Summary‬‭..........................................................................................................................................‬‭8‬
‭Severity‬‭Matrix‬‭.................................................................................................................................................‬‭8‬
**‭Detailed‬‭Findings‬‭................................................................................................................................................‬‭9‬**

‭Critical‬‭Severity‬‭Issues‬‭..................................................................................................................................‬‭12‬
‭C-01‬‭-‬‭DOS‬‭on‬‭Proposers.sol::unregister‬‭due‬‭to‬‭the‬‭last‬‭proposer's‬‭ExecutorData‬‭not‬‭getting‬‭updated‬‭......‬‭12‬
‭C-02‬‭-‬‭Evading‬‭the‬‭RageQuit's‬‭second‬‭seal‬‭.................................................................................................‬‭15‬
‭High‬‭Severity‬‭Issues‬‭......................................................................................................................................‬‭17‬
‭H-01‬‭-‬‭getVetoerState()‬‭doesn't‬‭return‬‭the‬‭right‬‭unstETHLockedShares‬‭value‬‭.............................................‬‭17‬
‭H-02‬‭-‬‭Griefing‬‭_batchesQueue.close()‬‭.........................................................................................................‬‭18‬
‭H-03‬‭-‬‭cancelAllPendingProposals()‬‭is‬‭callable‬‭in‬‭any‬‭state‬‭.........................................................................‬‭20‬
‭H-04‬‭-‬‭tieBreakerResumeSealable‬‭has‬‭no‬‭call‬‭to‬‭activateNextState‬‭before‬‭checking‬‭for‬‭a‬‭tie‬‭.....................‬‭21‬
‭H-05‬‭-‬‭RageQuit‬‭is‬‭DOS-d‬‭if‬‭the‬‭minimum‬‭amount‬‭of‬‭stEth‬‭to‬‭withdraw‬‭is‬‭0‬‭................................................‬‭22‬
‭H-06‬‭-‬‭RageQuit‬‭can‬‭fail‬‭to‬‭start‬‭even‬‭after‬‭the‬‭threshold‬‭have‬‭passed‬‭by‬‭frontrun‬‭.....................................‬‭23‬
‭Medium‬‭Severity‬‭Issues‬‭................................................................................................................................‬‭24‬
‭M-01 - HashConsensus.scheduledAt is not updated when the user changes their vote from true to false to‬
‭true‬‭................................................................................................................................................................‬‭24‬
‭M-02 - uint256 rageQuitRound = Math.min(self.rageQuitRound + 1, type(uint8).max); will revert when‬
‭self.rageQuitRound‬‭==‬‭type(uint8).max‬‭........................................................................................................‬‭26‬
‭M-03‬‭-‬‭Lack‬‭of‬‭access‬‭control‬‭for‬‭TiebreakerSubCommittee.sealableResume‬‭............................................‬‭27‬
‭M-04 - tieBreakerScheduleProposal does not trigger a state transition which will lead to wrong state post‬
‭execution‬‭.......................................................................................................................................................‬‭28‬
‭M-05‬‭-‬‭cancelAllPendingProposals‬‭does‬‭not‬‭trigger‬‭a‬‭state‬‭transition‬‭..........................................................‬‭29‬
‭M-06‬‭-‬‭Front‬‭loading‬‭non-existing‬‭proposals‬‭.................................................................................................‬‭30‬
‭M-07‬‭-‬‭Quorum‬‭change‬‭with‬‭pending‬‭votes‬‭..................................................................................................‬‭32‬
‭M-08‬‭-‬‭Override‬‭proposal‬‭status‬‭....................................................................................................................‬‭35‬
‭M-09‬‭-‬‭Users‬‭may‬‭not‬‭get‬‭ProposalTimelock‬‭days‬‭to‬‭veto‬‭Proposals‬‭...........................................................‬‭37‬
‭M-10‬‭-‬‭State‬‭transition‬‭to‬‭RageQuit‬‭isn’t‬‭persisted‬‭when‬‭it‬‭should‬‭be‬‭...........................................................‬‭38‬
‭M-11‬‭-‬‭requestWithdrawals()‬‭can‬‭be‬‭called‬‭whenRageQuit‬‭should‬‭have‬‭started‬‭..........................................‬‭39‬
‭Low‬‭Severity‬‭Issues‬‭......................................................................................................................................‬‭40‬
‭L-01‬‭-‬‭removeSealableWithdrawalBlocker‬‭does‬‭not‬‭return‬‭a‬‭boolean‬‭or‬‭revert‬‭when‬‭failing‬‭to‬‭remove‬‭.......‬‭40‬
‭L-02‬‭-‬‭lastAssetsLockTimestamp‬‭is‬‭updated‬‭even‬‭though‬‭unstEthIds‬‭=‬‭[‬‭]‬‭...................................................‬‭41‬
‭L-03‬‭-‬‭withdrawETH‬‭is‬‭callable‬‭with‬‭unstEthIds‬‭=‬‭[‬‭]‬‭.....................................................................................‬‭43‬

‭2‬


‭L-04‬‭-‬‭SealableCalls.sol.callResume()‬‭isPaused‬‭flag‬‭is‬‭wrong‬‭.....................................................................‬‭44‬
**‭Informational‬‭Severity‬‭Issues‬‭....................................................................................................................‬‭45‬**
‭I-01.‬‭Duration.sol:MIN‬‭is‬‭never‬‭used‬‭.............................................................................................................‬‭45‬
‭I-02.‬‭Lack‬‭of‬‭CEIP‬‭=>‬‭Bypassing‬‭MAX_SEALABLE_WITHDRAWAL_BLOCKERS_COUNT‬‭......................‬‭45‬
‭I-03.‬‭Variable‬‭renaming‬‭.................................................................................................................................‬‭46‬
‭I-04.‬‭Duplicate‬‭import‬‭statements‬‭..................................................................................................................‬‭47‬
‭I-05.‬‭Unused‬‭error‬‭definitions‬‭........................................................................................................................‬‭47‬
‭I-06.‬‭Event‬‭is‬‭never‬‭emitted‬‭...........................................................................................................................‬‭48‬
‭I-07.‬‭setResealCommittee‬‭should‬‭emit‬‭an‬‭event‬‭...........................................................................................‬‭48‬
‭I-08.‬‭TODO‬‭Left‬‭in‬‭the‬‭code‬‭..........................................................................................................................‬‭49‬
‭I-09.‬‭secondSealRageQuitSupport‬‭==‬‭firstSealRageQuitSupport‬‭is‬‭theoretically‬‭possible,‬‭but‬‭shouldn't‬‭be‬‭...‬
‭49‬
‭I-10.‬‭Formula‬‭simplification‬‭for‬‭power‬‭of‬‭2‬‭....................................................................................................‬‭49‬
**‭Formal‬‭Verification‬‭............................................................................................................................................‬‭50‬**

‭Verification‬‭Notations‬‭.....................................................................................................................................‬‭50‬
‭General‬‭Assumptions‬‭and‬‭Simplifications‬‭.....................................................................................................‬‭50‬
‭Formal‬‭Verification‬‭Properties‬‭.......................................................................................................................‬‭51‬
‭DualGovernance‬‭...........................................................................................................................................‬‭51‬
‭P-01.‬‭Proposer‬‭indexes‬‭match‬‭their‬‭index‬‭in‬‭the‬‭array‬‭and‬‭are‬‭always‬‭<‬‭the‬‭array‬‭length‬‭...........................‬‭51‬
‭P-02.‬‭Dual‬‭Governance‬‭Key‬‭Property‬‭1‬‭........................................................................................................‬‭52‬
‭P-03.‬‭Dual‬‭Governance‬‭Key‬‭Property‬‭2‬‭........................................................................................................‬‭52‬
‭P-04.‬‭Dual‬‭Governance‬‭Key‬‭Property‬‭3‬‭........................................................................................................‬‭53‬
‭P-05.‬‭Dual‬‭Governance‬‭Key‬‭Property‬‭4‬‭........................................................................................................‬‭53‬
‭P-06.‬‭Dual‬‭Governance‬‭Key‬‭Property‬‭4‬‭Addendum‬‭......................................................................................‬‭54‬
‭P-07.‬‭Protocol‬‭Key‬‭Property‬‭1‬‭.......................................................................................................................‬‭54‬
‭P-08.‬‭Protocol‬‭Key‬‭Property‬‭2‬‭.......................................................................................................................‬‭55‬
‭P-09.‬‭Protocol‬‭Key‬‭Property‬‭3‬‭.......................................................................................................................‬‭55‬
‭P-10.‬‭Protocol‬‭Key‬‭Property‬‭4‬‭.......................................................................................................................‬‭56‬
‭P-11.‬‭Proposal‬‭Submission‬‭States‬‭................................................................................................................‬‭56‬
‭P-12.‬‭Proposal‬‭Scheduling‬‭States‬‭.................................................................................................................‬‭57‬
‭P-13.‬‭Only‬‭legal‬‭transitions‬‭are‬‭possible‬‭.......................................................................................................‬‭57‬
‭Emergency‬‭Protected‬‭Timelock‬‭.....................................................................................................................‬‭58‬
‭P-14.‬‭Executed‬‭is‬‭a‬‭terminal‬‭state‬‭for‬‭a‬‭proposal‬‭..........................................................................................‬‭58‬
‭P-15.‬‭Nonzero‬‭Proposals‬‭are‬‭within‬‭bounds‬‭.................................................................................................‬‭58‬
‭P-16.‬‭Emergency‬‭Protected‬‭Timelock‬‭Key‬‭Property‬‭1‬‭..................................................................................‬‭59‬
‭P-17.‬‭Emergency‬‭Protected‬‭Timelock‬‭Key‬‭Property‬‭2‬‭..................................................................................‬‭59‬
‭P-18.‬‭Emergency‬‭Protection‬‭Configuration‬‭Guarded‬‭....................................................................................‬‭60‬
‭P-19.‬‭Only‬‭Governance‬‭Can‬‭Schedule‬‭.........................................................................................................‬‭60‬
‭P-20.‬‭Only‬‭Governance‬‭Can‬‭Submit‬‭Proposals‬‭............................................................................................‬‭60‬
‭P-21.‬‭Emergency‬‭Mode‬‭Restriction‬‭...............................................................................................................‬‭61‬
‭P-22.‬‭Emergency‬‭Mode‬‭Liveness‬‭.................................................................................................................‬‭61‬

‭3‬


‭P-23‬‭.ProposalTimestampConsistency‬‭.........................................................................................................‬‭61‬
‭P-24.‬‭Terminality‬‭of‬‭Canceled‬‭.......................................................................................................................‬‭62‬
‭Escrow‬‭...........................................................................................................................................................‬‭63‬
‭P-25.‬‭Batches‬‭Queue‬‭Close‬‭Front‬‭Running‬‭Resistance‬‭...............................................................................‬‭63‬
‭P-26.‬‭Batches‬‭Queue‬‭Close‬‭Final‬‭State‬‭........................................................................................................‬‭64‬
‭P-27.‬ ‭Escrow‬‭Key‬‭Property‬‭1‬‭.......................................................................................................................‬‭64‬
‭P-28.‬‭Escrow‬‭Key‬‭Property‬‭3‬‭........................................................................................................................‬‭64‬
‭P-29.‬‭Escrow‬‭Key‬‭Property‬‭4‬‭........................................................................................................................‬‭65‬
‭P-30.‬‭Escrow‬‭Key‬‭Property‬‭5‬‭........................................................................................................................‬‭65‬
‭P-31.‬‭Escrow‬‭Rage‬‭Quit‬‭State‬‭Final‬‭..............................................................................................................‬‭65‬
‭P-32.‬‭Valid‬‭State‬‭Rules‬‭.................................................................................................................................‬‭66‬
‭P-33.‬‭Escrow‬‭Key‬‭Property‬‭2:‬‭Solvency‬‭........................................................................................................‬‭68‬
**‭Disclaimer‬‭..........................................................................................................................................................‬‭69‬**
**‭About‬‭Certora‬‭....................................................................................................................................................‬‭69‬**


‭4‬


## **‭Project Summary‬**

**‭Project Scope‬**


‭Latest Commit‬
‭Project Name‬ ‭Repository (link)‬ ‭Platform‬
‭Hash‬



<u>[‭Start: dfaf963‬](https://github.com/lidofinance/dual-governance/tree/dfaf963deda5056b7bff495e53ce9d8779619a89)</u>
<u>[‭End : 071f033‬](https://github.com/lidofinance/dual-governance/commit/071f0338c05f3809ac3ebf90b58f2c21d718177f)</u> ‭EVM‬



‭Lido Dual‬
‭Governance‬



<u>[‭https://github.com/lidofnancei](https://github.com/lidofinance/dual-governance)</u> ‬
<u>[‭/dual-governance‬](https://github.com/lidofinance/dual-governance)</u>



**‭Project Overview‬**


‭This‬‭document‬‭describes‬‭the‬‭specification‬‭and‬‭verification‬‭of‬ **‭Lido‬‭Dual‬‭Governance‬** ‭using‬‭the‬‭Certora‬‭Prover‬
‭and manual code review findings. The work was undertaken from‬ **‭August 8 2024‬** ‭to‬ **‭September 5 2024‬**


‭The following contract list is included in our scope:‬


‭●‬ `‭contracts/Escrow.sol‬`
‭●‬ `‭contracts/libraries/AssetsAccounting.sol‬`
‭●‬ `‭contracts/DualGovernance.sol‬`
‭●‬ `‭contracts/libraries/DualGovernanceStateMachine.sol‬`
‭●‬ `‭contracts/EmergencyProtectedTimelock.sol‬`
‭●‬ `‭contracts/libraries/WithdrawalBatchesQueue.sol‬`
‭●‬ `‭contracts/committees/HashConsensus.sol‬`
‭●‬ `‭contracts/libraries/ExecutableProposals.sol‬`
‭●‬ `‭contracts/libraries/Tiebreaker.sol‬`
‭●‬ `‭contracts/libraries/EmergencyProtection.sol‬`
‭●‬ `‭contracts/libraries/DualGovernanceConfig.sol‬`
‭●‬ `‭contracts/libraries/EscrowState.sol‬`
‭●‬ `‭contracts/libraries/Proposers.sol‬`
‭●‬ `‭contracts/types/Duration.sol‬`
‭●‬ `‭contracts/committees/TiebreakerCore.sol‬`
‭●‬ `‭contracts/committees/TiebreakerSubCommittee.sol‬`
‭●‬ `‭contracts/committees/EmergencyExecutionCommittee.sol‬`
‭●‬ `‭contracts/libraries/EnumerableProposals.sol‬`
‭●‬ `‭contracts/DualGovernanceConfigProvider.sol‬`
‭●‬ `‭contracts/types/Timestamp.sol‬`
‭●‬ `‭contracts/libraries/TimelockState.sol‬`

‭5‬


‭●‬ `‭contracts/committees/ResealCommittee.sol‬`
‭●‬ `‭contracts/types/ETHValue.sol‬`
‭●‬ `‭contracts/libraries/SealableCalls.sol‬`
‭●‬ `‭contracts/ResealManager.sol‬`
‭●‬ `‭contracts/types/SharesValue.sol‬`
‭●‬ `‭contracts/committees/EmergencyActivationCommittee.sol‬`
‭●‬ `‭contracts/TimelockedGovernance.sol‬`
‭●‬ `‭contracts/types/PercentD16.sol‬`
‭●‬ `‭contracts/types/IndexOneBased.sol‬`
‭●‬ `‭contracts/committees/ProposalsList.sol‬`
‭●‬ `‭contracts/libraries/ExternalCalls.sol‬`
‭●‬ `‭contracts/Executor.sol‬`
‭●‬ `‭contracts/utils/arrays.sol‬`


‭The‬ ‭Certora‬ ‭Prover‬ ‭demonstrated‬ ‭that‬ ‭the‬ ‭implementation‬ ‭of‬ ‭the‬ **‭Solidity‬** ‭contracts‬ ‭above‬ ‭is‬ ‭correct‬ ‭with‬
‭respect‬‭to‬‭the‬‭formal‬‭rules‬‭written‬‭by‬‭the‬‭Certora‬‭team.‬‭In‬‭addition,‬‭the‬‭team‬‭performed‬‭a‬‭manual‬‭audit‬‭of‬‭all‬
‭the‬‭Solidity‬‭contracts‬ **‭.‬** ‭During‬‭the‬‭verification‬‭process‬‭and‬‭the‬‭manual‬‭audit,‬‭the‬‭Certora‬‭team‬‭discovered‬‭bugs‬
‭in the Solidity contracts code, as listed on the following page.‬


‭Please‬ ‭note‬ ‭that‬ ‭a‬ ‭few‬ ‭more‬ ‭formal‬ ‭rules‬ ‭are‬ ‭not‬ ‭included‬ ‭in‬ ‭this‬ ‭report,‬ ‭as‬ ‭they‬ ‭were‬ ‭proven‬ ‭with‬ ‭an‬
‭unreleased‬‭version‬‭of‬‭the‬‭Certora‬‭Prover.‬‭Once‬‭those‬‭rules‬‭are‬‭proven‬‭on‬‭a‬‭released‬‭version‬‭of‬‭the‬‭Certora‬
‭Prover, we will add them to the next version of this document.‬


‭6‬


**‭Protocol Overview‬**


‭Currently,‬ ‭the‬ ‭Lido‬ ‭protocol‬ ‭governance‬ ‭consists‬ ‭of‬ ‭the‬ ‭Lido‬ ‭DAO‬ ‭that‬ ‭uses‬ ‭LDO‬ ‭voting‬ ‭to‬
‭approve‬ ‭DAO‬ ‭proposals,‬ ‭along‬ ‭with‬ ‭an‬ ‭optimistic‬ ‭voting‬ ‭subsystem‬ ‭called‬ ‭Easy‬ ‭Tracks‬ ‭that‬‭is‬
‭used‬ ‭for‬ ‭routine‬ ‭changes‬ ‭of‬ ‭low-impact‬ ‭parameters‬ ‭and‬ ‭falls‬ ‭back‬ ‭to‬ ‭LDO‬ ‭voting‬ ‭given‬ ‭any‬
‭objection from LDO holders.‬


‭Additionally,‬ ‭there‬ ‭is‬ ‭a‬ ‭Gate‬ ‭Seal‬ ‭emergency‬ ‭committee‬ ‭that‬ ‭allows‬ ‭pausing‬ ‭certain‬ ‭protocol‬
‭functionality‬‭(e.g.‬‭withdrawals)‬‭for‬‭a‬‭pre-configured‬‭amount‬‭of‬‭time‬‭sufficient‬‭for‬‭the‬‭DAO‬‭to‬‭vote‬
‭on‬‭and‬‭execute‬‭a‬‭proposal.‬‭The‬‭Gate‬‭Seal‬‭committee‬‭can‬‭only‬‭enact‬‭a‬‭pause‬‭once‬‭before‬‭losing‬
‭its power (so it has to be re-elected by the DAO after that).‬


‭The‬ ‭Dual‬ ‭governance‬ ‭mechanism‬ ‭(DG)‬ ‭is‬ ‭an‬ ‭iteration‬ ‭on‬ ‭the‬ ‭protocol‬ ‭governance‬ ‭that‬ ‭gives‬
‭stakers‬ ‭a‬ ‭say‬ ‭by‬ ‭allowing‬ ‭them‬ ‭to‬ ‭block‬ ‭DAO‬ ‭decisions‬ ‭and‬ ‭providing‬ ‭a‬ ‭negotiation‬ ‭device‬
‭between stakers and the DAO.‬


‭Another‬ ‭way‬ ‭of‬ ‭looking‬‭at‬‭dual‬‭governance‬‭is‬‭that‬‭it‬‭implements‬‭1)‬‭a‬‭dynamic‬‭user-extensible‬
‭timelock‬ ‭on‬ ‭DAO‬ ‭decisions‬ ‭and‬ ‭2)‬ ‭a‬ ‭rage‬ ‭quit‬‭mechanism‬‭for‬‭stakers‬‭taking‬‭into‬‭account‬‭the‬
‭specifics of how Ethereum withdrawals work.‬


‭7‬


**‭Findings Summary‬**


‭The table below summarizes the findings of the review, including type and severity details.‬


**‭Severity‬** **‭Discovered‬** **‭Confirmed‬** **‭Fixed‬**


‭Critical‬ ‭2‬ ‭2‬ ‭2‬


‭High‬ ‭6‬ ‭6‬ ‭6‬


‭Medium‬ ‭11‬ ‭11‬ ‭10‬


‭Low‬ ‭4‬ ‭4‬ ‭4‬


**‭Total‬** **‭23‬** **‭23‬** **‭22‬**


**‭Severity Matrix‬**


‭High‬ ‭Medium‬ ‭High‬ ‭Critical‬



**‭Impact‬**



‭Medium‬ ‭Low‬ ‭Medium‬ ‭High‬


‭Low‬ ‭Low‬ ‭Low‬ ‭Medium‬


‭Low‬ ‭Medium‬ ‭High‬


**‭Likelihood‬**



‭8‬


## **‭Detailed Findings‬**

**‭ID‬** **‭Title‬** **‭Severity‬** **‭Status‬**



‭C-01‬ ‭DOS on‬
‭Proposers.sol::unregister due to‬
‭the last proposer's‬
‭ExecutorData not getting‬
‭updated‬


‭C-02‬ ‭Evading the RageQuit's second‬
‭seal‬


‭H-01‬ ‭getVetoerState() doesn't return‬
‭the right unstETHLockedShares‬
‭value‬



‭Critical‬ ‭Fixed‬


‭Critical‬ ‭Fixed‬


‭High‬ ‭Fixed‬



‭H-02‬ ‭Griefing _batchesQueue.close()‬ ‭High‬ ‭Fixed‬



‭H-03‬ ‭cancelAllPendingProposals() is‬
‭callable in any state‬


‭H-04‬ ‭tieBreakerResumeSealable has‬
‭no call to activateNextState‬
‭before checking for a tie‬


‭H-05‬ ‭RageQuit is DOS-d if the‬
‭minimum amount of stEth to‬
‭withdraw is 0‬


‭H-06‬
‭RageQuit can fail to start even‬
‭after the threshold have passed‬
‭by frontrun‬



‭High‬ ‭Fixed‬


‭High‬ ‭Fixed‬


‭High‬ ‭Fixed‬


‭High‬ ‭Fixed‬



‭9‬


‭M-01‬ ‭HashConsensus.scheduledAt is‬
‭not updated when the user‬
‭changes their vote from true to‬
‭false to true‬


‭M-02‬ ‭uint256 rageQuitRound =‬
‭Math.min(self.rageQuitRound +‬
‭1, type(uint8).max); will revert‬
‭when self.rageQuitRound ==‬
‭type(uint8).max‬


‭M-03‬ ‭Lack of access control for‬
‭TiebreakerSubCommittee.seala‬
‭bleResume‬


‭M-04‬ ‭tieBreakerScheduleProposal‬
‭does not trigger a state‬
‭transition which will lead to‬
‭wrong state post execution‬


‭M-05‬ ‭cancelAllPendingProposals‬
‭does not trigger a state‬
‭transition‬


‭M-06‬ ‭Front loading non-existing‬
‭proposals‬


‭M-07‬ ‭Quorum change with pending‬
‭votes‬



‭Medium‬ ‭Fixed‬


‭Medium‬ ‭Fixed‬


‭Medium‬ ‭Fixed‬


‭Medium‬ ‭Fixed‬


‭Medium‬ ‭Fixed‬


‭Medium‬ ‭Fixed‬


‭Medium‬ ‭Fixed‬



‭M-08‬ ‭Override proposal status‬ ‭Medium‬ ‭Fixed‬



‭M-09‬
‭Users may not get‬
‭ProposalTimelock days to veto‬
‭Proposals‬



‭Medium‬ ‭Acknowledged‬



‭10‬


‭M-10‬ ‭State transition to RageQuit‬
‭isn’t persisted when it should‬
‭be‬


‭M-11‬
‭requestWithdrawals() can be‬
‭called whenRageQuit should‬
‭have started‬


‭L-01‬ ‭removeSealableWithdrawalBloc‬
‭ker does not return a boolean‬
‭or revert when failing to remove‬


‭L-02‬ ‭lastAssetsLockTimestamp is‬
‭updated even though‬
‭unstEthIds = [ ]‬


‭L-03‬ ‭withdrawETH is callable with‬
‭unstEthIds = [ ]‬


‭L-04‬ ‭SealableCalls.sol.callResume()‬
‭isPaused flag is wrong‬



‭Medium‬ ‭Fixed‬


‭Medium‬ ‭Fixed‬


‭Low‬ ‭Fixed‬


‭Low‬ ‭Fixed‬


‭Low‬ ‭Fixed‬


‭Low‬ ‭Fixed‬



‭11‬


**‭Critical Severity Issues‬**


**‭C-01 -‬‭DOS on‬** **<mark>`‭Proposers.sol::unregister‬`</mark>** **‭due to the‬‭last proposer's‬**
**<mark>`‭ExecutorData‬`</mark>** **‭not getting updated‬**


‭Severity:‬ **‭Critical‬** ‭Impact:‬ **‭High‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭DualGovernance.sol#L210-L218‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/DualGovernance.sol#L210-L218)</u>
<u>[‭Proposers.sol#L93-L109‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/libraries/Proposers.sol#L93-L109)</u>


**‭Description:‬**



‭Status: Certora‬
‭awaiting response on‬
‭Fix Review.‬



‭Violated Property: P-01.‬
‭Proposer indexes match their‬
‭index in the array and are‬
‭always < the array length‬



‭In‬ <mark>`‭Proposers.sol::unregister`</mark> ‭,‬‭there's‬‭a‬‭swap‬‭and‬‭pop‬‭mechanism‬‭to‬‭replace‬‭in‬‭the‬ `‬` <mark>`‭proposers`</mark> `‬`
‭array the address that needs to be unregistered.‬
‭However,‬‭the‬‭swap‬‭is‬‭incomplete‬‭as‬‭the‬‭swapped‬‭proposer's‬ <mark>`‭proposerIndex`</mark> `‬` ‭field‬‭is‬‭not‬‭updated‬
‭in the‬ <mark>`‭ExecutorData`</mark> `‬`


**‭Scenario‬**

‭1.‬ ‭Initial setup:‬

```
 ‭proposer = [Alice, Bob, Celine, Dravee]‬
 ‭ExecutorData for Bob = {IndexOneBased: 2, executor: address(B)}‬
 ‭ExecutorData for Dravee = {IndexOneBased: 4, executor: address(D)}‬

```

‭2.‬ ‭After call to‬ <mark>`‭Proposers.sol::unregister`</mark> `‬` ‭on‬ <mark>`‭Bob`</mark> <mark>‭,</mark> `‬` the‬‭final state is:‬

```
 ‭proposer = [Alice, Dravee, Celine]‬
 ‭ExecutorData for Bob = deleted‬
 ‭ExecutorData for Dravee = {IndexOneBased: 4, executor: address(D)}‬

```

‭12‬


‭3.‬ ‭Therefore,‬‭with‬‭a‬‭subsequent‬‭call‬‭to‬ <mark>`‭unregister`</mark> `‬` ‭for‬ <mark>`‭Dravee`</mark> <mark>‭,</mark> `‬` ‬‭there‬‭will‬‭be‬‭a‬‭revert‬‭due‬‭to‬‭an‬

‭out-of-bound access on the array:‬

```
     ‭if‬ ‭(executorData.proposerIndex‬‭!=‬‭lastProposerIndex)‬‭{‬ ‭// <--------‬
 ‭true‬
       ‭self.proposers[executorData.proposerIndex.toZeroBasedValue()]‬‭=‬
          ‭self.proposers[lastProposerIndex.toZeroBasedValue()];‬
 ‭//<------ will revert due to out of bound on the array: `self.proposers[3] =‬
 ‭self.proposers[2]`‬
     ‭}‬

```

**‭Coded POC‬**


‭The‬ ‭following‬ ‭test‬ ‭can‬ ‭be‬ ‭added‬ ‭in‬ <mark>`‭Proposers.t.sol`</mark> `‬` ‭and‬ ‭run‬ ‭with‬ <mark>`‭forge‬`</mark> <mark>`‭test‬`</mark> <mark>`‭--mt`</mark> `‬`
```
‭test_DOSUnregister ‬

 ‭function‬ ‭test_DOSUnregister‬‭()‬ ‭external‬ ‭{‬
   ‭_proposers.register(_ADMIN_PROPOSER, _ADMIN_EXECUTOR);‬

   ‭address‬ ‭dravee‬‭=‬‭makeAddr(‬‭"Dravee"‬‭);‬
   ‭address‬ ‭draveeExecutor‬‭=‬‭makeAddr(‬‭"draveeExecutor"‬‭);‬
   ‭address‬ ‭alice‬‭=‬‭makeAddr(‬‭"Alice"‬‭);‬
   ‭address‬ ‭aliceExecutor‬‭=‬‭makeAddr(‬‭"aliceExecutor"‬‭);‬
   ‭address‬ ‭celine‬‭=‬‭makeAddr(‬‭"Celine"‬‭);‬
   ‭address‬ ‭celineExecutor‬‭=‬‭makeAddr(‬‭"celineExecutor"‬‭);‬
   ‭address‬ ‭bob‬‭=‬‭makeAddr(‬‭"Bob"‬‭);‬
   ‭address‬ ‭bobExecutor‬‭=‬‭makeAddr(‬‭"bobExecutor"‬‭);‬

   ‭_proposers.register(alice, aliceExecutor);‬
   ‭_proposers.register(bob, bobExecutor);‬
   ‭_proposers.register(celine, celineExecutor);‬
   ‭_proposers.register(dravee, draveeExecutor);‬

   ‭_proposers.unregister(bob);‬
   ‭_proposers.unregister(dravee);‬ ‭// reverts with‬‭Reason: panic: array‬
 ‭out-of-bounds access‬
 ‭}‬

```

‭The‬ ‭test‬ ‭will‬ ‭fail‬ ‭with‬ ‭the‬ ‭message‬ <mark>`‭[FAIL.‬ ‭Reason:‬ ‭panic:‬ ‭array‬ ‭out-of-bounds‬ ‭access`</mark> `‬`
```
‭(0x32)] ‬

```

‭13‬


**‭Lido's response:‬** [‭Fixed in PR‬‭#104‬‭with additional‬‭optimizations in PR‬‭#124‬](https://github.com/lidofinance/dual-governance/pull/104)


**‭Certora's‬** **‭Fix‬** **‭Review‬‭:‬** ‭The‬ ‭fix‬ ‭in‬ ‭PR‬ ‭#104‬ ‭can‬ ‭be‬ ‭gas‬ ‭optimized‬ ‭(saving‬ ‭a‬ ‭storage‬ ‭reading‬
‭operation):‬

```
 ‭File: Proposers.sol‬
 ‭101:     if (executorData.proposerIndex != lastProposerIndex) {‬
 ‭+ 102:       address lastProposer =‬
 ‭self.proposers[lastProposerIndex.toZeroBasedValue()];‬
 ‭- 102:       self.proposers[proposerIndex.toZeroBasedValue()] =‬
 ‭self.proposers[lastProposerIndex.toZeroBasedValue()];‬
 ‭+ 103:       self.proposers[proposerIndex.toZeroBasedValue()] =‬
 ‭lastProposer;‬
 ‭- 103:‬
 ‭self.executors[self.proposers[proposerIndex.toZeroBasedValue()]].proposerIndex‬
 ‭= proposerIndex;‬
 ‭+ 104:       self.executors[lastProposer].proposerIndex = proposerIndex;‬
 ‭104:     }‬

```

‭14‬


**‭C-02 -‬‭Evading the RageQuit's second seal‬**


‭Severity:‬ **‭Critical‬** ‭Impact:‬ **‭High‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭Escrow.sol‬](https://github.com/lidofinance/dual-governance/blob/578b3b9f68b05722dee835ecf04063e508923984/contracts/Escrow.sol)</u>


**‭Description:‬**



‭Status: Fixed‬



‭The‬ ‭following‬‭2‬‭lines‬‭check‬‭that‬‭the‬‭current‬‭global‬‭state‬‭is‬‭"Veto‬‭Signalling"‬‭and‬‭trigger‬‭a‬‭state‬
‭transition if it's possible:‬

```
   ‭_escrowState.checkSignallingEscrow();‬
   ‭DUAL_GOVERNANCE.activateNextState();‬

```

‭However,‬‭in‬ <mark>`‭unlockWstETH`</mark> `‬` [‭(‬‭Escrow.sol#L175-L176‬‭),‬](https://github.com/lidofinance/dual-governance/blob/578b3b9f68b05722dee835ecf04063e508923984/contracts/Escrow.sol#L175-L176) <mark>`‭unlockUnstETH`</mark> `‬` [‭(‬‭Escrow.sol#L203-L204‬‭)‬‭and‬](https://github.com/lidofinance/dual-governance/blob/578b3b9f68b05722dee835ecf04063e508923984/contracts/Escrow.sol#L203-L204)
<mark>`‭unlockUnstETH`</mark> `‬` [‭(‬‭Escrow.sol#L203-L204‬‭):‬ ‭the‬ ‭call‬ ‭to‬](https://github.com/lidofinance/dual-governance/blob/578b3b9f68b05722dee835ecf04063e508923984/contracts/Escrow.sol#L203-L204) <mark>`‭DUAL_GOVERNANCE.activateNextState()`</mark> `‬`
‭after‬ ‭passing‬ ‭the‬ <mark>`‭_escrowState.checkSignallingEscrow()`</mark> `‬` ‭check‬‭can‬‭start‬‭a‬‭Rage‬‭Quit‬‭state‬
‭and‬ ‭unlock‬ ‭the‬ ‭funds‬ ‭that‬ ‭were‬ ‭supposed‬ ‭to‬ ‭be‬ ‭locked‬ ‭in‬ ‭the‬ <mark>`‭Escrow`</mark> `‬` ‭according‬‭to‬‭the‬‭Rage‬
‭Quit's second seal.‬
‭Effectively, we'd be in a state of Rage Quit without the required locked fund in it.‬


**‭Recommendation:‬**


‭Be it for locking or unlocking, it'd be advisable to first call‬
<mark>`‭DUAL_GOVERNANCE.activateNextState();`</mark> `‬` ‭before calling‬
<mark>`‭_escrowState.checkSignallingEscrow();`</mark> <mark>‭:</mark> `‬` ‬

```
 ‭-  _escrowState.checkSignallingEscrow();‬
 ‭-  DUAL_GOVERNANCE.activateNextState();‬
 ‭+  DUAL_GOVERNANCE.activateNextState();‬

```

‭15‬


```
 ‭+  _escrowState.checkSignallingEscrow();‬

```

‭While‬ ‭we‬ ‭can‬ ‭see‬ ‭that‬ ‭the‬ ‭Check-Effect-Interaction‬ ‭pattern‬ ‭is‬ ‭as‬‭respected‬‭as‬‭possible:‬‭first‬
‭calling‬ <mark>`‭DUAL_GOVERNANCE.activateNextState()`</mark> `‬` ‭would‬ ‭act‬ ‭as‬ ‭a‬ ‭status‬ ‭refresh,‬ ‭much‬ ‭needed‬
‭before the initial checks.‬


‭Additionally, to avoid any mistakes, it'd be great to refactor the repeated code into a modifier.‬


‭As an example for a modifier:‬

```
   ‭modifier‬ ‭onlySignallingEscrow‬‭() {‬
     ‭DUAL_GOVERNANCE.activateNextState();‬
     ‭_escrowState.checkSignallingEscrow();‬
     ‭_‬ ‭;‬
     ‭DUAL_GOVERNANCE.activateNextState();‬
   ‭}‬

```

‭Example usage:‬

```
 ‭File: Escrow.sol‬
 ‭- 144:   function unlockStETH() external returns (uint256‬
 ‭unlockedStETHShares) {‬
 ‭+ 144:   function unlockStETH() external onlySignallingEscrow returns‬
 ‭(uint256 unlockedStETHShares) {‬
 ‭- 145:     _escrowState.checkSignallingEscrow();‬
 ‭- 146:‬
 ‭- 147:     DUAL_GOVERNANCE.activateNextState();‬
 ‭148:     _accounting.checkMinAssetsLockDurationPassed(msg.sender,‬
 ‭_escrowState.minAssetsLockDuration);‬
 ‭149:     unlockedStETHShares =‬
 ‭_accounting.accountStETHSharesUnlock(msg.sender).toUint256();‬
 ‭150:     ST_ETH.transferShares(msg.sender, unlockedStETHShares);‬
 ‭151:‬
 ‭- 152:     DUAL_GOVERNANCE.activateNextState();‬
 ‭153:   }‬

```

**‭Lido's response:‬** [‭Fixed in‬‭PR 95‬](https://github.com/lidofinance/dual-governance/pull/95)


‭16‬


**‭High Severity Issues‬**


**‭H-01 -** **<mark>‬</mark>** **<mark>`‭getVetoerState()‬`</mark>** **‭doesn't return the right‬** **<mark>`‭unstETHLockedShares‬`</mark>** **‭value‬**


‭Severity:‬ **‭High‬** ‭Impact:‬ **‭Medium‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭Escrow.sol‬](https://github.com/lidofinance/dual-governance/blob/578b3b9f68b05722dee835ecf04063e508923984/contracts/Escrow.sol)</u>


**‭Description:‬**

```
 ‭File: Escrow.sol‬

```


‭Status: Fixed‬


```
   ‭function getVetoerState(address vetoer) external view returns (VetoerState‬
 ‭memory state) {‬
     ‭HolderAssets storage assets = _accounting.assets[vetoer];‬

     ‭state.unstETHIdsCount = assets.unstETHIds.length;‬
     ‭state.stETHLockedShares = assets.stETHLockedShares.toUint256();‬
 ‭-    state.unstETHLockedShares = assets.stETHLockedShares.toUint256();‬
 ‭+    state.unstETHLockedShares = assets.unstETHLockedShares.toUint256();‬
     ‭state.lastAssetsLockTimestamp =‬
 ‭assets.lastAssetsLockTimestamp.toSeconds();‬
   ‭}‬

```

**‭Lido's response:‬** [‭Fixed in‬‭PR 108‬](https://github.com/lidofinance/dual-governance/pull/108)


‭17‬


**‭H-02 -‬‭Griefing‬** **<mark>`‭_batchesQueue.close()‬`</mark>**


‭Severity:‬ **‭High‬** ‭Impact:‬ **‭High‬** ‭Likelihood:‬ **‭Medium‬**



‭Files:‬
<u>[‭Escrow.sol#L259‬‭,‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/Escrow.sol#L259)</u>
<u>[‭Escrow.sol#L264‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/Escrow.sol#L264)</u>


**‭Description:‬**



‭Status: Fixed‬ ‭Violated Property:‬
‭P-25. Batches Queue Close‬
‭Causes No Changes‬



‭Every‬ ‭time‬ ‭that‬ ‭the‬ <mark>`‭ST_ETH.balanceOf(address(this));`</mark> `‬` ‭will‬ ‭be‬ ‭less‬ ‭than‬
<mark>`‭WITHDRAWAL_QUEUE.MIN_STETH_WITHDRAWAL_AMOUNT()`</mark> <mark>‭,</mark> `‬` ‬‭an‬‭attacker‬‭can‬‭donate‬‭an‬‭amount‬‭above‬
‭said‬ <mark>`‭MIN_STETH_WITHDRAWAL_AMOUNT`</mark> `‬` ‭(currently‬ ‭equal‬ ‭to‬ ‭100‬ ‭wei)‬ ‭via‬ ‭a‬ ‭frontrunning‬ ‭call‬ ‭to‬
<mark>`‭requestNextWithdrawalsBatch()`</mark> <mark>‭.</mark> `‬` ‬
‭The‬‭impact‬‭is‬‭that‬ <mark>`‭_batchesQueue`</mark> `‬` ‭will‬‭not‬‭be‬‭closed.‬‭Instead,‬‭funds‬‭will‬‭be‬‭sent‬‭to‬‭the‬‭withdrawal‬
‭queue. Due to the use of <mark>‬</mark> <mark>`‭balanceOf`</mark> `‬` ‭instead of internal‬‭accounting: this can be repeated.‬


‭The impact is critical because this DOS-es the RageQuit state at a minimal cost for the attacker.‬


‭A‬ ‭workaround‬ ‭would‬ ‭be‬ ‭to‬ ‭deploy‬ ‭a‬ ‭contract‬ ‭that‬ ‭will‬ ‭call‬ ‭this‬ ‭function‬ ‭twice‬ ‭in‬ ‭the‬ ‭same‬
‭transaction, which will close the <mark>‬</mark> <mark>`‭_batchesQueue`</mark> `‬` ‭and‬‭allow the RageQuit to continue.‬


**‭Recommendation‬**


‭Use‬‭internal‬‭accounting‬‭or‬‭add‬‭a‬‭check‬‭to‬‭close‬‭the‬ <mark>`‭_batchesQueue`</mark> `‬` ‭at‬‭the‬‭end‬‭of‬‭the‬‭function.‬
‭This‬ ‭way,‬ ‭if‬ ‭the‬ ‭condition‬ ‭holds‬ ‭after‬ ‭the‬ ‭batch‬ ‭request‬ ‭(and‬ ‭just‬ ‭not‬ ‭before‬ ‭which‬ ‭currently‬
‭forces‬ ‭the‬ ‭user‬ ‭to‬ ‭call‬ ‭this‬ ‭twice),‬ ‭this‬ ‭can‬ ‭close‬ ‭the‬ <mark>`‭_batchesQueue`</mark> `‬` ‭in‬ ‭just‬ ‭one‬ ‭call‬ ‭without‬
‭leaving this attack vector open.‬


**‭Lido's response:‬** ‭Fixed in commits:‬

‭●‬ <u>[‭44ce534597755dc52c09e43ed2a0e22741fc0c0d‬](https://github.com/lidofinance/dual-governance/commit/44ce534597755dc52c09e43ed2a0e22741fc0c0d)</u>


‭18‬


**‭Certora’s Fix Review:‬**


‭The fixes actually introduce a bug.‬
[‭At‬‭Escrow.sol#L269‬‭,‬‭there‬‭should‬‭be‬‭a‬‭return‬‭that‬‭was‬‭removed‬‭because‬‭it‬‭prevents‬‭a‬‭revert‬‭in‬](https://github.com/lidofinance/dual-governance/blob/5f1f1074ec04b1b70d166f84fdca08ce07688dda/contracts/Escrow.sol#L269)
‭the‬‭case‬‭of‬‭which‬‭the‬‭stEth‬‭balance‬‭is‬‭0‬‭or‬‭less‬‭than‬‭the‬‭minimal‬‭amount‬‭for‬‭withdraw‬‭(all‬‭the‬
‭locked stEth is in NFTs). In that case, there is a DOS.‬
‭The‬‭workaround‬‭would‬‭be‬‭to‬‭donate‬‭more‬‭than‬‭the‬‭minimum‬‭withdrawable‬‭amount‬‭of‬‭stEth‬‭to‬
‭the Escrow so that the call can continue.‬
‭This DOS has 3 reverts than will happen by order:‬

‭1.‬ <u>[‭WithdrawalBatchesQueue.sol#L111‬](https://github.com/lidofinance/dual-governance/blob/5f1f1074ec04b1b70d166f84fdca08ce07688dda/contracts/libraries/WithdrawalBatchesQueue.sol#L111)</u>
‭2.‬ <u>[‭WithdrawalBatchesQueue.sol#L115‬](https://github.com/lidofinance/dual-governance/blob/5f1f1074ec04b1b70d166f84fdca08ce07688dda/contracts/libraries/WithdrawalBatchesQueue.sol#L115)</u>
‭3.‬ <u>[‭Escrow.sol#L283‬‭(there is a check inside that it is‬‭open and it’s not)‬](https://github.com/lidofinance/dual-governance/blob/5f1f1074ec04b1b70d166f84fdca08ce07688dda/contracts/Escrow.sol#L283)</u>


**‭Lido's response:‬** [‭Fixed in PR‬‭#103‬‭and PR‬‭#105‬](https://github.com/lidofinance/dual-governance/pull/103)


‭19‬


**‭H-03 -‬** **<mark>`‭cancelAllPendingProposals()‬`</mark>** **‭is callable in‬‭any state‬**


‭Severity:‬ **‭High‬** ‭Impact:‬ **‭Medium‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭DualGovernance.sol#L‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/DualGovernance.sol#L140-L146)</u>
<u>[‭140-L146‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/DualGovernance.sol#L140-L146)</u>


**‭Description:‬**



‭Status: Fixed‬



‭The‬ ‭specification‬ ‭explicitly‬ ‭mentions‬ ‭that‬ ‭when‬ ‭calling‬ <u>[‭cancelAllPendingProposals‬ ‭the‬ ‭current‬](https://github.com/lidofinance/dual-governance/blob/main/docs/specification.md#function-dualgovernancecancelallpendingproposals)</u>
‭governance state MUST NOT equal Normal, VetoCooldown, or RageQuit.‬


[‭However, when we look at the‬‭contracts‬‭, there are‬‭no checks ensuring this:‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/DualGovernance.sol#L140-L146)

```
   ‭function‬ ‭cancelAllPendingProposals‬‭()‬ ‭external‬ ‭{‬
     ‭Proposers.Proposer‬ ‭memory‬ ‭proposer‬‭=‬
 ‭_proposers.getProposer(‬‭msg‬‭.‬‭sender‬‭);‬
     ‭if‬ ‭(proposer.executor‬‭!=‬‭TIMELOCK.getAdminExecutor())‬‭{‬
       ‭revert‬‭NotAdminProposer();‬
     ‭}‬
     ‭TIMELOCK.cancelAllNonExecutedProposals();‬
   ‭}‬

```

**‭Lido's Response:‬** [‭Fixed in‬‭PR 100‬](https://github.com/lidofinance/dual-governance/pull/100/files)


‭20‬


**‭H-04 -‬** **<mark>`‭tieBreakerResumeSealable‬`</mark>** **‭has no call to‬** **<mark>`‭activateNextState‬`</mark>** **‭before‬**
**‭checking for a tie‬**


‭Severity:‬ **‭High‬** ‭Impact:‬ **‭Medium‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭DualGovernance.sol#L280-L284‬](https://github.com/lidofinance/dual-governance/blob/64ea7a9fe9c580cb12dbe36428a1c97cf3e45e4f/contracts/DualGovernance.sol#L280-L284)</u>


**‭Description:‬**



‭Status: Fixed‬



‭As‬ ‭a‬ ‭consequence,‬ ‭the‬ ‭tiebreaker‬ ‭committee‬ ‭could‬ ‭call‬ ‭the‬ ‭function‬ ‭even‬ ‭though‬ ‭the‬ ‭state‬
‭doesn't point to a tie anymore.‬

```
   ‭function‬ ‭tiebreakerResumeSealable‬‭(‬ ‭address‬ ‭sealable)‬ ‭external‬ ‭{‬
     ‭_tiebreaker.checkCallerIsTiebreakerCommittee();‬
     ‭_tiebreaker.checkTie(_stateMachine.getCurrentState(),‬
 ‭_stateMachine.getNormalOrVetoCooldownStateExitedAt());‬
     ‭RESEAL_MANAGER.resume(sealable);‬
   ‭}‬

```

**‭Lido's response:‬** [‭Fixed in‬‭PR 113‬](https://github.com/lidofinance/dual-governance/pull/113)


‭21‬


**‭H-05 -‬‭RageQuit is DOS-d if the minimum amount of‬‭stEth to withdraw is 0‬**


‭Severity:‬ **‭High‬** ‭Impact:‬ **‭High‬** ‭Likelihood:‬ **‭Medium‬**



‭Files:‬
<u>[‭Escrow.sol#L265-L266‬](https://github.com/lidofinance/dual-governance/blob/64ea7a9fe9c580cb12dbe36428a1c97cf3e45e4f/contracts/Escrow.sol#L265-L266)</u>


**‭Description:‬**



‭Status: Fixed‬



‭If the <mark>‬</mark> <mark>`‭WITHDRAWAL_QUEUE.MIN_STETH_WITHDRAWAL_AMOUNT()`</mark> `‬` ‭is 0: then the‬
<mark>`‭requestNextWithdrawalsBatch()`</mark> `‬` ‭function can never close‬‭the‬ <mark>`‭_batchesQueue`</mark> <mark>‭.</mark> `‬` The‬
‭consequence is that the RageQuit will never finish.‬


‭This will cause a DOS to the RageQuit and will prevent users from RageQuiting properly.‬


‭As this is a mutable parameter and not a constant, it is therefore possible for the decision to‬
‭one day set this minimum amount to 0.‬


**‭Lido's response:‬** [‭Fixed in‬‭PR 121‬](https://github.com/lidofinance/dual-governance/pull/121)



‭22‬


**‭H-06 - RageQuit can fail to start even after the threshold have passed by frontrun‬**


‭Severity:‬ **‭High‬** ‭Impact:‬ **‭High‬** ‭Likelihood:‬ **‭Medium‬**



‭Files:‬
<u>[‭Escrow.sol‬](https://github.com/lidofinance/dual-governance/blob/64ea7a9fe9c580cb12dbe36428a1c97cf3e45e4f/contracts/Escrow.sol#L218)</u>


**‭Description:‬**



‭Status: Fixed‬



‭The‬ <u>[‭markUnstETHFinalized()‬](https://github.com/lidofinance/dual-governance/blob/64ea7a9fe9c580cb12dbe36428a1c97cf3e45e4f/contracts/Escrow.sol#L218)</u> ‭function‬‭may‬‭be‬‭able‬‭to‬‭frontrun‬‭a‬‭call‬‭to‬‭start‬‭a‬‭RageQuit‬‭but‬‭this‬
‭may‬‭cause‬‭it‬‭to‬‭fail‬‭by‬‭decreasing‬‭the‬‭support‬‭by‬‭updating‬‭the‬‭value‬‭of‬‭the‬‭locked‬‭NFTs.‬‭When‬
‭the‬‭conditions‬‭for‬‭the‬‭RageQuit‬‭have‬‭been‬‭met,‬‭it‬‭shouldn’t‬‭be‬‭reversible.‬‭However‬‭this‬‭function‬
‭breaks this rule. Anyone can call this function so the scope is broad.‬


**‭Lido's response:‬** [‭Pending fix in PR‬‭#127‬](https://github.com/lidofinance/dual-governance/pull/127)


‭23‬


**‭Medium Severity Issues‬**


**‭M-01 -** **<mark>‬</mark>** **<mark>`‭HashConsensus.scheduledAt‬`</mark>** **‭is not updated when‬‭the user changes their‬**
**‭vote from** **<mark>‬</mark>** **<mark>`‭true‬`</mark>** **‭to‬** **<mark>`‭false‬`</mark>** **‭to‬** **<mark>`‭true‬`</mark>**


‭Severity:‬ **‭Medium‬** ‭Impact:‬ **‭High‬** ‭Likelihood:‬ **‭Low‬**



‭Files:‬
<u>[‭HashConsensus.sol#L‬](https://github.com/lidofinance/dual-governance/blob/64ea7a9fe9c580cb12dbe36428a1c97cf3e45e4f/contracts/committees/HashConsensus.sol#L53-L70)</u>
<u>[‭53-L70‬](https://github.com/lidofinance/dual-governance/blob/64ea7a9fe9c580cb12dbe36428a1c97cf3e45e4f/contracts/committees/HashConsensus.sol#L53-L70)</u>


**‭Description:‬**



‭Status: Fixed‬



_[‭Note:‬‭This‬‭can‬‭only‬‭happen‬‭with‬‭the‬‭ResealCommitee‬‭as‬‭this‬‭is‬‭the‬‭only‬‭place‬‭where‬‭members‬](https://github.com/lidofinance/dual-governance/blob/6bf5739741a52557c543fa9c180bb21454f066eb/contracts/committees/ResealCommittee.sol#L36-L41)_
_‭can vote true/false.‬_


‭Assume the following scenario:‬

‭●‬ ‭3 committee members for ResealManager‬
‭●‬ ‭3 of them vote yes, so now the proposal is scheduled. So far so good‬
‭●‬ ‭1‬ ‭of‬ ‭them‬ ‭changes‬ ‭their‬ ‭vote‬ ‭to‬ ‭no,‬ ‭because‬ ‭he‬ ‭changes‬ ‭his‬ ‭mind‬ ‭cause‬ ‭he‬ ‭doesn't‬

‭understand‬‭the‬‭proposal.‬‭Now,‬‭the‬‭proposal‬‭cannot‬‭be‬‭executed‬‭cause‬‭it‬‭doesn't‬‭meet‬‭the‬
‭quorum‬
‭●‬ ‭Now,‬ ‭he‬ ‭understands‬ ‭it‬ ‭better‬ ‭and‬ ‭wants‬ ‭to‬ ‭vote‬ ‭yes.‬ ‭-‬ ‭He‬ ‭votes‬ ‭again,‬ ‭but‬ ‭the‬

‭scheduledAt doesn't get updated‬

```
   ‭function‬ ‭_vote‬‭(‬ ‭bytes32‬ ‭hash,‬ ‭bool‬ ‭support)‬ ‭internal‬ ‭{‬
     ‭if‬ ‭(_hashStates[hash].usedAt‬‭>‬‭Timestamps.‬ ‭from‬ ‭(‬‭0‬‭))‬‭{‬
       ‭revert‬‭HashAlreadyUsed(hash);‬
     ‭}‬

     ‭if‬ ‭(approves[‬‭msg‬‭.‬‭sender‬‭][hash]‬‭==‬‭support)‬‭{‬
       ‭return‬ ‭;‬
     ‭}‬

     ‭uint256‬ ‭heads‬‭=‬‭_getSupport(hash);‬

```

‭24‬


```
     ‭// heads compares to quorum - 1 because the current vote is not‬
 ‭counted yet‬
     ‭if‬ ‭(heads‬‭>=‬‭quorum‬‭-‬‭1‬‭&&‬‭support‬‭==‬ ‭true‬ ‭&&‬
 ‭_hashStates[hash].scheduledAt‬‭==‬‭Timestamps.‬ ‭from‬ ‭(‬‭0‬‭))‬‭{‬
       ‭_hashStates[hash].scheduledAt‬‭=‬‭Timestamps.‬ ‭from‬ ‭(‬‭block‬‭.‬‭timestamp‬‭);‬
     ‭}‬

     ‭approves[‬‭msg‬‭.‬‭sender‬‭][hash]‬‭=‬‭support;‬
     ‭emit Voted(‬‭msg‬‭.‬‭sender‬‭, hash, support);‬
   ‭}‬

```

**‭Lido's response:‬** [‭Fixed in‬‭PR 116‬](https://github.com/lidofinance/dual-governance/pull/116)



‭25‬


**‭M-02 -** **<mark>‬</mark>** **<mark>`‭uint256 rageQuitRound = Math.min(self.rageQuitRound‬‭+ 1,‬`</mark>**
**<mark>`‭type(uint8).max);‬`</mark>** **‭will revert when‬** **<mark>`‭self.rageQuitRound‬‭== type(uint8).max‬`</mark>**


‭Severity:‬ **‭Medium‬** ‭Impact:‬ **‭High‬** ‭Likelihood:‬ **‭Low‬**



‭Files:‬
<u>[‭DualGovernanceState‬](https://github.com/lidofinance/dual-governance/blob/578b3b9f68b05722dee835ecf04063e508923984/contracts/libraries/DualGovernanceStateMachine.sol)</u>
<u>[‭Machine.sol‬](https://github.com/lidofinance/dual-governance/blob/578b3b9f68b05722dee835ecf04063e508923984/contracts/libraries/DualGovernanceStateMachine.sol)</u>


**‭Description:‬**



‭Status: Fixed‬



<mark>`‭Math.min`</mark> `‬` ‭will‬ ‭revert‬ ‭due‬ ‭to‬ ‭an‬ ‭overflow‬ ‭at‬ <mark>`‭self.rageQuitRound‬`</mark> <mark>`‭==‬`</mark> <mark>`‭type(uint8).max`</mark> `‬` ‭as‬
<mark>`‭rageQuitRound`</mark> `‬` ‭is‬ ‭of‬ ‭type‬ <mark>`‭uint8`</mark> `‬` ‭and‬ <mark>`‭rageQuitRound‬ ‭+‬ ‭1`</mark> `‬` ‭will‬ ‭automatically‬ ‭revert‬ ‭in‬ ‭Solidity‬
‭versions 0.8+:‬

```
       ‭IEscrow signallingEscrow‬‭=‬‭self.signallingEscrow;‬
       ‭uint256‬ ‭rageQuitRound‬‭=‬‭Math.‬‭min‬‭(self.rageQuitRound‬‭+‬‭1‬‭,‬
 ‭type‬‭(‬‭uint8‬‭).‬‭max‬‭);‬
       ‭self.rageQuitRound‬‭=‬ ‭uint8‬ ‭(rageQuitRound);‬

```

**‭Lido's response:‬** [‭Fixed in‬‭PR 107‬](https://github.com/lidofinance/dual-governance/pull/107)


‭26‬


**‭M-03 -‬‭Lack of access control for‬** **<mark>`‭TiebreakerSubCommittee.sealableResume‬`</mark>**


‭Severity:‬ **‭Medium‬** ‭Impact:‬ **‭Low‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭TiebreakerSubCommit‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/committees/TiebreakerSubCommittee.sol#L89-L93)</u>
<u>[‭tee‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/committees/TiebreakerSubCommittee.sol#L89-L93)</u>


**‭Description:‬**



‭Status: Fixed‬



[‭There should be a check to‬‭_checkCallerIsMember‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/committees/TiebreakerSubCommittee.sol#L89-L93)

```
   ‭function‬ ‭sealableResume‬‭(‬ ‭address‬ ‭sealable)‬ ‭public‬ ‭{‬
     ‭(‬ ‭bytes‬‭memory‬ ‭proposalData,‬ ‭bytes32‬ ‭key,)‬‭=‬
 ‭_encodeSealableResume(sealable);‬
     ‭_vote(key,‬ ‭true‬ ‭);‬
     ‭_pushProposal(key,‬ ‭uint256‬ ‭(ProposalType.ResumeSelable),‬‭proposalData);‬
   ‭}‬

```

‭While‬‭this‬‭enables‬‭non-members‬‭to‬‭vote:‬‭their‬‭votes‬‭won't‬‭be‬‭taken‬‭into‬‭account‬‭due‬‭to‬‭how‬‭the‬
‭members‬ ‭list‬ ‭is‬ ‭browsed‬ ‭when‬ ‭counting‬ ‭the‬ ‭votes.‬ ‭Hence‬ ‭the‬ ‭impact‬ ‭is‬ ‭low.‬ ‭Also,‬ ‭while‬ ‭the‬
‭Proposal‬ ‭list‬ ‭can‬ ‭be‬ ‭polluted,‬ ‭it's‬ ‭unlikely‬ ‭to‬ ‭be‬ ‭DOS-ed‬ ‭thanks‬ ‭to‬ ‭the‬ <mark>`‭offset`</mark> `‬` ‭and‬ <mark>`‭limit`</mark> `‬`
‭parameters when fetching the list.‬


**‭Lido's response:‬** [‭Fixed in‬‭PR 93‬](https://github.com/lidofinance/dual-governance/pull/93/files#diff-b0010523dea3553d3313fe21eb04850189919788873aba35dbbc22e8bde820ea)


‭27‬


**‭M-04 -** **<mark>‬</mark>** **<mark>`‭tieBreakerScheduleProposal‬`</mark>** **‭does not trigger‬‭a state transition which will‬**
**‭lead to wrong state post execution‬**


‭Severity:‬ **‭Medium‬** ‭Impact:‬ **‭Low‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭DualGovernance‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/DualGovernance.sol)</u>


**‭Description:‬**



‭Status: Fixed‬



**<mark>`‭tieBreakerScheduleProposal`</mark>** <mark>‭‘</mark> **`‬`** s‬ <u>[‭specification‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/docs/specification.md#function-dualgovernancetiebreakerscheduleproposal)</u> ‭says‬ ‭it‬ ‭should‬ ‭trigger‬ ‭a‬ ‭state‬ ‭transition‬ ‭before‬
‭checking the preconditions‬

```
   ‭function‬ ‭tiebreakerScheduleProposal‬‭(‬ ‭uint256‬ ‭proposalId)‬ ‭external‬ ‭{‬
 ‭>>‬ ‭_tiebreaker.checkCallerIsTiebreakerCommittee();‬
 ‭>>‬ ‭_tiebreaker.checkTie(_stateMachine.getCurrentState(),‬
 ‭_stateMachine.getNormalOrVetoCooldownStateExitedAt());‬

     ‭TIMELOCK.schedule(proposalId);‬
   ‭}‬

```

‭However, in the code there are no calls to‬ <mark>`‭_stateMachine.activateNextState(...);`</mark> `‬`


**‭Lido's reponse:‬** [‭Fixed in‬‭PR 97‬](https://github.com/lidofinance/dual-governance/pull/97/files)


‭28‬


**‭M-05 -** **<mark>‬</mark>** **<mark>`‭cancelAllPendingProposals‬`</mark>** **‭does not trigger‬‭a state transition‬**


‭Severity:‬ **‭Medium‬** ‭Impact:‬ **‭Low‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭DualGovernance‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/DualGovernance.sol)</u>


**‭Description:‬**



‭Status: Fixed‬



[‭The‬‭specification‬‭says‬‭that‬‭the‬‭function‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/docs/specification.md#function-dualgovernancecancelallpendingproposals) **‭Triggers‬‭a‬‭transition‬‭of‬‭the‬‭current‬‭governance‬‭state,‬**
**‭if one is possible.‬**


‭However, in the code there are no calls to‬ <mark>`‭_stateMachine.activateNextState(...);`</mark> `‬`

```
   ‭function‬ ‭cancelAllPendingProposals‬‭()‬ ‭external‬ ‭{‬
     ‭Proposers.Proposer‬ ‭memory‬ ‭proposer‬‭=‬
 ‭_proposers.getProposer(‬‭msg‬‭.‬‭sender‬‭);‬
     ‭if‬ ‭(proposer.executor‬‭!=‬‭TIMELOCK.getAdminExecutor())‬‭{‬
       ‭revert‬‭NotAdminProposer();‬
     ‭}‬
     ‭TIMELOCK.cancelAllNonExecutedProposals();‬
   ‭}‬

```

**‭Lido's Response:‬** [‭Fixed in‬‭PR 100‬](https://github.com/lidofinance/dual-governance/pull/100/files)


‭29‬


**‭M-06 - Front loading non-existing proposals‬**


‭Severity:‬ **‭Medium‬** ‭Impact:‬ **‭High‬** ‭Likelihood:‬ **‭Low‬**



‭Files:‬
<u>[‭EmergencyExecutionCommittee.sol#L37-L42‬](https://github.com/lidofinance/dual-governance/blob/e85eb37f1ccea1664aec1e2442591244100a9ecd/contracts/committees/EmergencyExecutionCommittee.sol#L37-L42)</u>
<u>[‭HashConsensus.sol#L60-L86‬](https://github.com/lidofinance/dual-governance/blob/e85eb37f1ccea1664aec1e2442591244100a9ecd/contracts/committees/HashConsensus.sol#L60-L86)</u>


**‭Description:‬**



‭Status:‬
‭Fixed‬



‭The‬ ‭emergency‬ ‭execution‬ ‭committee‬ ‭can‬ ‭vote‬ ‭on‬ ‭a‬ ‭proposal‬ ‭that‬ ‭has‬ ‭to‬ ‭be‬ ‭executed‬
‭"emergently"‬

‭●‬ <u>[‭EmergencyExecutionCommittee.sol#L37-L42‬](https://github.com/lidofinance/dual-governance/blob/e85eb37f1ccea1664aec1e2442591244100a9ecd/contracts/committees/EmergencyExecutionCommittee.sol#L37-L42)</u>

```
   ‭function‬ ‭voteEmergencyExecute‬‭(‬ ‭uint256‬ ‭proposalId,‬ ‭bool‬ ‭_supports)‬ ‭public‬ ‭{‬
     ‭_checkCallerIsMember();‬
     ‭(‬ ‭bytes‬‭memory‬ ‭proposalData,‬ ‭bytes32‬ ‭key)‬‭=‬
 ‭_encodeEmergencyExecute(proposalId);‬
     ‭_vote(key, _supports);‬
     ‭_pushProposal(key,‬ ‭uint256‬ ‭(ProposalType.EmergencyExecute),‬
 ‭proposalData);‬
   ‭}‬

```

‭When you vote and the quorum is met, the timelock kicks off:‬

‭●‬ <u>[‭HashConsensus.sol#L60-L86‬](https://github.com/lidofinance/dual-governance/blob/e85eb37f1ccea1664aec1e2442591244100a9ecd/contracts/committees/HashConsensus.sol#L60-L86)</u>

```
   ‭function‬ ‭_vote‬‭(‬ ‭bytes32‬ ‭hash,‬ ‭bool‬ ‭support)‬ ‭internal‬ ‭{‬

     ‭// @note this is updated when executing the‬‭scheduled proposal‬
     ‭// @note as in, you can't vote for a proposal‬‭that has been executed‬
     ‭if‬ ‭(_hashStates[hash].usedAt‬‭>‬‭0‬‭) {‬
       ‭revert‬‭HashAlreadyUsed(hash);‬
     ‭}‬

     ‭// @note this prevents "true" support double‬‭counting‬

```

‭30‬


```
     ‭if‬ ‭(approves[‬‭msg‬‭.‬‭sender‬‭][hash]‬‭==‬‭support)‬‭{‬
       ‭return‬ ‭;‬
     ‭}‬

     ‭// @note just iterate through all members‬‭and check whether they‬
 ‭support it‬
     ‭uint256‬ ‭heads‬‭=‬‭_getSupport(hash);‬

     ‭// @note mark quorum as reached if its reached‬
     ‭// @note quorum can't be reached if its "achieved"‬‭by changing the‬
 ‭quorum‬
     ‭if‬ ‭(heads‬‭==‬‭quorum‬‭-‬‭1‬‭&&‬‭support‬‭==‬ ‭true‬ ‭)‬‭{‬
 ‭>>>>>‬ ‭_hashStates[hash].quorumAt‬‭=‬ ‭uint40‬ ‭(‬‭block‬‭.‬‭timestamp‬‭);‬
     ‭}‬

     ‭approves[‬‭msg‬‭.‬‭sender‬‭][hash]‬‭=‬‭support;‬
     ‭emit Voted(‬‭msg‬‭.‬‭sender‬‭, hash, support);‬
   ‭}‬

```

‭Once a quorum is reached, anyone can make the call to execute the emergency proposal‬
‭However,‬‭if‬‭the‬‭committee‬‭votes‬‭for‬‭non-existing‬‭proposal‬‭ID,‬‭it‬‭won't‬‭be‬‭executed‬‭(it‬‭will‬‭revert),‬
‭but the timelock duration will be under progress‬
‭so,‬ ‭once‬ ‭there‬ ‭is‬ ‭a‬ ‭real‬‭to‬‭be‬‭executed,‬‭it‬‭can‬‭be‬‭executed‬‭without‬‭timelock‬‭as‬‭it‬‭would‬‭have‬
‭expired already and the proposal has been approved regardless‬


**‭Lido's Response:‬** [‭Fixed in‬‭PR 117‬](https://github.com/lidofinance/dual-governance/pull/117)


‭31‬


**‭M-07 - Quorum change with pending votes‬**


‭Severity:‬ **‭Medium‬** ‭Impact:‬ **‭High‬** ‭Likelihood:‬ **‭Low‬**



‭Files:‬
<u>[‭HashConsensus.sol‬](https://github.com/lidofinance/dual-governance/blob/e85eb37f1ccea1664aec1e2442591244100a9ecd/contracts/committees/HashConsensus.sol)</u>


**‭Description:‬**



‭Status:‬
‭Fixed‬



‭All‬ ‭the‬ ‭committee‬ ‭contracts‬ ‭use‬ ‭the‬ ‭HashConsensus‬ ‭contract‬ ‭and‬ ‭when‬ ‭you‬ ‭vote,‬ ‭and‬ ‭the‬
‭quorum is just-to-be-reached, then .quorumAt is updated‬


<u>[‭HashConsensus.sol#L60-L85‬](https://github.com/lidofinance/dual-governance/blob/e85eb37f1ccea1664aec1e2442591244100a9ecd/contracts/committees/HashConsensus.sol#L60-L85)</u>

```
   ‭function‬ ‭_vote‬‭(‬ ‭bytes32‬ ‭hash,‬ ‭bool‬ ‭support)‬ ‭internal‬ ‭{‬
     ‭if‬ ‭(_hashStates[hash].usedAt‬‭>‬‭0‬‭) {‬
       ‭revert‬‭HashAlreadyUsed(hash);‬
     ‭}‬

     ‭if‬ ‭(approves[‬‭msg‬‭.‬‭sender‬‭][hash]‬‭==‬‭support)‬‭{‬
       ‭return‬ ‭;‬
     ‭}‬

     ‭uint256‬ ‭heads‬‭=‬‭_getSupport(hash);‬

     ‭if‬ ‭(heads‬‭==‬‭quorum‬‭-‬‭1‬‭&&‬‭support‬‭==‬ ‭true‬ ‭)‬‭{‬
 ‭>>>>‬ ‭_hashStates[hash].quorumAt‬‭=‬ ‭uint40‬ ‭(‬‭block‬‭.‬‭timestamp‬‭);‬
     ‭}‬

     ‭approves[‬‭msg‬‭.‬‭sender‬‭][hash]‬‭=‬‭support;‬
     ‭emit Voted(‬‭msg‬‭.‬‭sender‬‭, hash, support);‬
   ‭}‬

```

‭For‬ ‭a‬ ‭proposal‬ ‭to‬ ‭be‬ ‭executed,‬ ‭we‬ ‭call‬ ‭_markUsed‬ ‭in‬ ‭each‬ ‭of‬ ‭the‬ ‭execute‬ ‭functions‬ ‭(in‬ ‭any‬
‭committee)‬


‭32‬


<u>[‭HashConsensus.sol#L90-L104‬](https://github.com/lidofinance/dual-governance/blob/e85eb37f1ccea1664aec1e2442591244100a9ecd/contracts/committees/HashConsensus.sol#L90-L104)</u>

```
  ‭function‬ ‭_markUsed‬‭(‬ ‭bytes32‬ ‭hash)‬ ‭internal‬ ‭{‬
     ‭if‬ ‭(_hashStates[hash].usedAt‬‭>‬‭0‬‭) {‬
       ‭revert‬‭HashAlreadyUsed(hash);‬
     ‭}‬
     ‭if‬ ‭(_getSupport(hash)‬‭<‬‭quorum) {‬
       ‭revert‬‭QuorumIsNotReached();‬
     ‭}‬
     ‭if‬ ‭(‬‭block‬‭.‬‭timestamp‬‭<‬‭_hashStates[hash].quorumAt‬‭+‬‭timelockDuration) {‬
       ‭revert‬‭TimelockNotPassed();‬
     ‭}‬

     ‭_hashStates[hash].usedAt‬‭=‬ ‭uint40‬ ‭(‬‭block‬‭.‬‭timestamp‬‭);‬

     ‭emit HashUsed(hash);‬
   ‭}‬

```

‭●‬ ‭The first check is whether the proposal has been executed‬
‭●‬ ‭The second check is whether the quorum was reached‬
‭●‬ ‭And the third is whether the timelock duration for the quorum has expired‬


‭Assume the following scenario:‬

‭●‬ ‭You have 5 members, 3 of them voted, quorum is 5‬
‭●‬ ‭remember, once you voted, you cannot vote again:‬

```
   ‭function‬ ‭_vote‬‭(‬ ‭bytes32‬ ‭hash,‬ ‭bool‬ ‭support)‬ ‭internal‬ ‭{‬
     ‭// @note this prevents "true" support double‬‭counting‬
 ‭>>>>‬ ‭if‬ ‭(approves[‬‭msg‬‭.‬‭sender‬‭][hash]‬‭==‬‭support)‬‭{‬
       ‭return‬ ‭;‬
     ‭}‬

```

‭●‬ ‭You call removeMembers, remove 2 members and update the quorum to 3‬
‭●‬ ‭Now,‬ ‭because‬ ‭they‬ ‭all‬ ‭voted‬ ‭already,‬ ‭the‬ ‭execution‬ ‭path‬ ‭of‬ ‭_vote‬ ‭can't‬ ‭get‬ ‭to‬ ‭here,‬

‭because they voted already:‬


‭33‬


```
     ‭if‬ ‭(heads‬‭==‬‭quorum‬‭-‬‭1‬‭&&‬‭support‬‭==‬ ‭true‬ ‭)‬‭{‬
 ‭>>>‬ ‭_hashStates[hash].quorumAt‬‭=‬ ‭uint40‬ ‭(‬‭block‬‭.‬‭timestamp‬‭);‬
     ‭}‬

```

‭This is easily mitigatable if the check is <mark>‬</mark> <mark>`‭heads >=‬‭quorum - 1`</mark> `‬` ‭instead.‬


**‭Lido's response:‬** [‭Fixed in‬‭PR #93‬](https://github.com/lidofinance/dual-governance/pull/93)



‭34‬


**‭M-08 - Override proposal status‬**


‭Severity:‬ **‭Medium‬** ‭Impact:‬ **‭Low‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭ExecutableProposals.sol‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/libraries/ExecutableProposals.sol)</u>


**‭Description:‬**



‭Status:‬
‭Fixed‬



‭Violated Property: P-14.‬
‭Executed is a terminal state‬
‭for a proposal‬



<u>[‭Cancelling‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/libraries/ExecutableProposals.sol#L147-L150)</u> <u>‭all‬</u> ‭proposals‬ ‭means‬ ‭that‬ ‭the‬ ‭last‬ ‭currently‬ ‭existing‬ ‭proposal‬ ‭is‬ ‭set‬ ‭to‬
```
‭self.lastCancelledProposalId ‬

   ‭function‬ ‭cancelAll‬‭(Context‬ ‭storage‬ ‭self)‬ ‭internal‬ ‭{‬
     ‭uint64‬ ‭lastCancelledProposalId‬‭=‬‭self.proposalsCount;‬
     ‭self.lastCancelledProposalId‬‭=‬‭lastCancelledProposalId;‬
     ‭emit ProposalsCancelledTill(lastCancelledProposalId);‬
   ‭}‬

```

‭Then,‬‭for‬‭a‬‭proposal‬‭to‬‭be‬ <u>[‭marked‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/libraries/ExecutableProposals.sol#L220)</u> ‭as‬‭cancelled‬‭all‬‭we‬‭need‬‭to‬‭consider‬‭is‬‭that‬‭its‬‭proposalId‬‭is‬
‭less than the last cancelled proposal id.‬

```
   ‭function‬ ‭_isProposalMarkedCancelled‬‭(‬
     ‭Context‬ ‭storage‬ ‭self,‬
     ‭uint256‬ ‭proposalId,‬
     ‭ProposalData‬ ‭memory‬ ‭proposalData‬
   ‭)‬ ‭private‬‭view‬‭returns‬ ‭(‬ ‭bool‬ ‭) {‬
     ‭// @note the || can be removed‬
     ‭return‬ ‭proposalId‬‭<=‬‭self.lastCancelledProposalId‬‭||‬
 ‭proposalData.status‬‭==‬‭Status.Cancelled;‬
   ‭}‬

```

‭However, this means that all previously executed proposals will be marked as cancelled too.‬


‭35‬


‭Consider‬‭the‬‭following‬‭scenario,‬‭there‬‭are‬‭proposals‬‭with‬‭id's‬‭=‬ <mark>`‭[1,2,3,4,5]`</mark> `‬` ‭where‬‭for‬‭each‬‭of‬
‭them the status =‬ <mark>`‭Executed`</mark> <mark>‭.</mark> `‬` ‬


‭Now,‬ ‭consider‬ ‭there's‬ ‭a‬ ‭new‬ ‭proposal‬ ‭with‬ <mark>`‭id‬`</mark> <mark>`‭=‬`</mark> <mark>`‭6`</mark> <mark>‭.</mark> `‬` ‬ ‭But‬ ‭then‬ ‭it‬ ‭gets‬ ‭cancelled.‬ ‭So‬ ‭now‬
<mark>`‭self.lastCancelledProposalId = 6`</mark> <mark>‭.</mark> `‬` ‬


[‭This‬‭means,‬‭when‬‭calling‬‭getProposalInfo(4)‬‭,‬‭it‬‭will‬‭return‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/libraries/ExecutableProposals.sol#L183-L194) <mark>`‭status‬‭=‬‭Cancelled`</mark> `‬` ‭even‬‭though‬‭it‬‭has‬
‭been already executed.‬

```
   ‭function‬ ‭getProposalInfo‬‭(‬
     ‭Context‬ ‭storage‬ ‭self,‬
     ‭uint256‬ ‭proposalId‬
   ‭)‬ ‭internal‬‭view‬‭returns‬ ‭(Status status,‬ ‭address‬ ‭executor, Timestamp‬
 ‭submittedAt, Timestamp scheduledAt) {‬
     ‭ProposalData‬ ‭memory‬ ‭proposalData‬‭=‬‭self.proposals[proposalId].‬‭data‬‭;‬
     ‭_checkProposalExists(proposalId, proposalData);‬

 ‭>>>‬ ‭status‬‭=‬‭_isProposalMarkedCancelled(self,‬‭proposalId, proposalData)‬
 ‭?‬‭Status.Cancelled‬‭:‬‭proposalData.status;‬
     ‭executor‬‭=‬ ‭address‬ ‭(proposalData.executor);‬
     ‭submittedAt‬‭=‬‭proposalData.submittedAt;‬
     ‭scheduledAt‬‭=‬‭proposalData.scheduledAt;‬
   ‭}‬

```

**‭Lido's response:‬** [‭Fixed in‬‭PR #94‬](https://github.com/lidofinance/dual-governance/pull/94/files)


‭36‬


**‭M-09 - Users may not get ProposalTimelock days to veto Proposals‬**


‭Impact:‬
‭Severity:‬ **‭Medium‬** ‭Likelihood:‬ **‭Medium‬**
**‭Medium‬**



‭Files:‬
<u>[‭DualGovernanceStateMachine.sol‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/libraries/DualGovernanceStateMachine.sol)</u>


**‭Description:‬**


‭Scenario:‬


‭- An attacker submits a proposal at time 0‬



‭Status:‬
‭Acknowledg‬
‭ed‬



‭- Then they lock the first seal amount of stEth in the Escrow‬


‭-‬‭Then‬‭they‬‭wait‬‭for‬‭((ProposalTimelock‬‭-‬‭(deactivationMaximalPeriod‬‭+‬‭CooldownPeriodLength))‬
‭+1) to unlock all the stEth‬


‭-‬ ‭After‬ ‭the‬ ‭deactivation‬ ‭ends‬ ‭in‬ ‭Time‬ ‭(ProposalTimelock‬ ‭-‬ ‭CooldownPeriodLength‬ ‭-‬ ‭1)‬ ‭:‬ ‭the‬
‭cooldown‬ ‭starts‬ ‭for‬ ‭CooldownPeriodLength.‬ ‭Therefore,‬ ‭at‬ ‭the‬ ‭ProposalTimelock‬ ‭mark,‬ ‭the‬
‭attacker‬ ‭can‬ ‭execute‬ ‭the‬ ‭proposal.‬ ‭However,‬ ‭the‬ ‭users‬ ‭could‬ ‭only‬ ‭veto‬ ‭in‬ ‭the‬ ‭first‬
‭(ProposalTimelock‬ ‭-‬‭CooldownPeriodLength‬‭-‬‭1)‬‭due‬‭to‬‭the‬‭cooldown‬‭preventing‬‭them‬‭to‬‭veto‬
‭before the execution. This is a general issue that restricts the choice of these parameters.‬


**‭Lido's‬ ‭response:‬** ‭The‬ ‭final‬ ‭configuration‬ ‭of‬ ‭the‬ ‭Dual‬ ‭Governance‬‭parameters‬‭will‬‭consider‬‭the‬
‭described‬ ‭scenario‬ ‭to‬ ‭ensure‬ ‭users‬ ‭have‬ ‭adequate‬ ‭time‬ ‭to‬ ‭veto‬ ‭submitted‬ ‭proposals.‬ ‭For‬
‭instance,‬‭a‬‭possible‬‭mitigation‬‭could‬‭involve‬‭setting‬‭the‬‭ProposalTimelock‬‭duration‬‭equal‬‭to‬‭the‬
‭DeactivationMaximalPeriod‬ ‭duration.‬ ‭In‬ ‭this‬ ‭setup,‬ ‭proposers‬ ‭would‬ ‭have‬ ‭the‬ ‭entire‬
‭ProposalTimelock timeframe to veto a proposal.‬


‭37‬


**‭M-10 - State transition to RageQuit isn’t persisted when it should be‬**


‭Severity:‬ **‭Medium‬** ‭Impact:‬ **‭Low‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭Escrow.sol‬](https://github.com/lidofinance/dual-governance/blob/64ea7a9fe9c580cb12dbe36428a1c97cf3e45e4f/contracts/Escrow.sol#L135)</u>


**‭Description:‬**



‭Status: Fixed‬



‭If‬ ‭the‬ ‭RageQuit‬ ‭is‬ ‭supposed‬ ‭to‬ ‭start‬ ‭due‬ ‭to‬ ‭time‬ ‭having‬ ‭passed:‬ ‭then‬ ‭a‬ ‭call‬ ‭to‬
<u>[‭DUAL_GOVERNANCE.activateNextState()‬ ‭is‬ ‭supposed‬ ‭to‬ ‭trigger‬ ‭the‬ ‭transition‬‭to‬‭the‬‭RageQuit‬](https://github.com/lidofinance/dual-governance/blob/64ea7a9fe9c580cb12dbe36428a1c97cf3e45e4f/contracts/Escrow.sol#L135)</u>
‭state.‬ ‭However,‬ ‭going‬‭through‬‭any‬‭of‬‭the‬‭lock/unlock‬‭functions‬‭will‬‭revert‬‭due‬‭not‬‭being‬‭in‬‭the‬
‭VetoSignalling‬‭state.‬‭This‬‭means‬‭that‬‭the‬‭state‬‭transition‬‭to‬‭RageQuit‬‭isn't‬‭persisted‬‭while‬‭an‬‭error‬
‭message‬ ‭with‬ ‭a‬ ‭failed‬ ‭transaction‬ ‭stems‬‭from‬‭the‬‭fact‬‭that‬‭the‬‭current‬‭state‬‭is‬‭RageQuit.‬‭The‬
‭state‬‭transition‬‭can’t‬‭happen‬‭unless‬‭someone‬‭specifically‬‭calls‬ <mark>`‭activateNextState()`</mark> `‬` ‭directly‬‭on‬
‭the <mark>‬</mark> <mark>`‭DualGovernance`</mark> <mark>‭.</mark> `‬` ‬


‭This is a degraded flow: we'd expect the final state to be "RageQuit".‬


**‭Lido's‬‭response:‬** ‭While‬‭the‬‭likelihood‬‭of‬‭these‬‭scenarios‬‭is‬‭low,‬‭they‬‭should‬‭still‬‭be‬‭handled‬‭on‬
‭the‬‭UI‬‭side‬‭by‬‭clearly‬‭informing‬‭users‬‭of‬‭the‬‭reason‬‭for‬‭the‬‭transaction‬‭failure.‬‭Additionally,‬‭the‬
‭specification‬ ‭has‬ ‭been‬ ‭updated‬ ‭to‬ ‭outline‬ ‭the‬ ‭expected‬ ‭sequence‬ ‭of‬ ‭user‬ ‭actions,‬ ‭further‬
‭minimizing‬‭the‬‭chances‬‭of‬‭this‬‭issue‬‭occurring.‬‭The‬‭specification‬‭updates‬‭were‬‭introduced‬‭in‬‭the‬
[‭PR:‬‭#127‬](https://github.com/lidofinance/dual-governance/pull/127)


‭38‬


**‭M-11 - requestWithdrawals() can be called whenRageQuit should have started‬**


‭Severity:‬ **‭Medium‬** ‭Impact:‬ **‭Low‬** ‭Likelihood:‬ **‭High‬**



‭Files:‬
<u>[‭Escrow.sol‬](https://github.com/lidofinance/dual-governance/blob/64ea7a9fe9c580cb12dbe36428a1c97cf3e45e4f/contracts/Escrow.sol#L229)</u>


**‭Description:‬**



‭Status: Fixed‬



‭The‬ <u>[‭requestWithdrawals()‬](https://github.com/lidofinance/dual-governance/blob/64ea7a9fe9c580cb12dbe36428a1c97cf3e45e4f/contracts/Escrow.sol#L229)</u> ‭function‬‭can‬‭be‬‭called‬‭successfully‬‭even‬‭if‬‭the‬‭RageQuit‬‭should‬‭have‬
‭started (but hasn't started yet). This is unlike the other lock and unlock functions.‬


**‭Lido's‬ ‭response:‬** ‭This‬ ‭method‬ ‭was‬ ‭not‬ ‭used‬ ‭in‬ ‭the‬ ‭DualGovernance‬ ‭contract‬ ‭and‬ ‭has‬ ‭been‬
[‭removed in PR:‬‭#135‬](https://github.com/lidofinance/dual-governance/pull/135)


‭39‬


**‭Low Severity Issues‬**


**‭L-01 -‬** <mark>`‭removeSealableWithdrawalBlocker‬`</mark> ‭does not return‬‭a boolean or revert‬
‭when failing to remove‬


‭Severity:‬ **‭Low‬** ‭Impact:‬ **‭Low‬** ‭Likelihood:‬ **‭Low‬**



‭Files:‬
<u>[‭Tiebreaker.sol‬](https://github.com/lidofinance/dual-governance/blob/5cedbd48f903d008d5f4de84f169118417267144/contracts/libraries/Tiebreaker.sol)</u>



‭Status: Fixed‬



**‭Lido's response:‬** [‭Fixed in‬‭PR 112‬](https://github.com/lidofinance/dual-governance/pull/112/files)



‭40‬


**‭L-02 -** **<mark>‬</mark>** <mark>`‭lastAssetsLockTimestamp‬`</mark> ‭is updated even though <mark>‬</mark> <mark>`‭unstEthIds = [ ]‬`</mark>


‭Severity:‬ **‭Low‬** ‭Impact:‬ **‭Low‬** ‭Likelihood:‬ **‭Low‬**



‭Files:‬
<u>[‭Escrow.sol‬](https://github.com/lidofinance/dual-governance/blob/578b3b9f68b05722dee835ecf04063e508923984/contracts/Escrow.sol)</u>


**‭Description:‬**



‭Status: Fixed‬



‭When calling <mark>‬</mark> <mark>`‭lockUnstETH`</mark> `‬` ‭the user has to pass an amount‬‭of ID's to be locked.‬

```
 ‭function‬ ‭lockUnstETH‬‭(‬ ‭uint256‬ ‭[]‬ ‭memory‬ ‭unstETHIds)‬ ‭external‬ ‭{‬
     ‭_escrowState.checkSignallingEscrow();‬
     ‭DUAL_GOVERNANCE.activateNextState();‬

     ‭WithdrawalRequestStatus[]‬ ‭memory‬ ‭statuses‬‭=‬
 ‭WITHDRAWAL_QUEUE.getWithdrawalStatus(unstETHIds);‬

     ‭_accounting.accountUnstETHLock(‬‭msg‬‭.‬‭sender‬‭,‬‭unstETHIds, statuses);‬
     ‭uint256‬ ‭unstETHIdsCount‬‭=‬‭unstETHIds.length;‬
     ‭for‬ ‭(‬ ‭uint256‬ ‭i‬‭=‬‭0‬‭; i‬‭<‬‭unstETHIdsCount;‬‭++‬‭i)‬‭{‬
       ‭WITHDRAWAL_QUEUE.transferFrom(‬‭msg‬‭.‬‭sender‬‭,‬ ‭address‬ ‭(‬‭this‬‭),‬
 ‭unstETHIds[i]);‬
     ‭}‬

     ‭DUAL_GOVERNANCE.activateNextState();‬
   ‭}‬

```

‭Then,‬ ‭when‬ ‭these‬ ‭are‬ ‭processed‬ ‭in‬ ‭the‬ ‭accounting‬ ‭library,‬ ‭the‬ ‭lastAssetLockTimestamp‬ ‭is‬
‭updated to indicate that they just recently had another deposit.‬

```
   ‭function‬ ‭accountUnstETHLock‬‭(‬
     ‭Context‬ ‭storage‬ ‭self,‬
     ‭address‬ ‭holder,‬

```

‭41‬


```
     ‭uint256‬ ‭[]‬ ‭memory‬ ‭unstETHIds,‬
     ‭WithdrawalRequestStatus[]‬ ‭memory‬ ‭statuses‬
   ‭)‬ ‭internal‬ ‭{‬
     ‭assert‬‭(unstETHIds.length‬‭==‬‭statuses.length);‬

     ‭SharesValue totalUnstETHLocked;‬
     ‭uint256‬ ‭unstETHcount‬‭=‬‭unstETHIds.length;‬
     ‭for‬ ‭(‬ ‭uint256‬ ‭i‬‭=‬‭0‬‭; i‬‭<‬‭unstETHcount;‬‭++‬‭i)‬‭{‬
       ‭totalUnstETHLocked‬‭=‬‭totalUnstETHLocked‬‭+‬‭_addUnstETHRecord(self,‬
 ‭holder, unstETHIds[i], statuses[i]);‬
     ‭}‬
     ‭// @audit timestamp gets updated even if there's‬‭nothing locked‬
 ‭>>‬ ‭self.assets[holder].lastAssetsLockTimestamp‬‭=‬‭Timestamps.‬‭now‬‭();‬

```

‭However,‬ ‭right‬ ‭you‬ ‭you‬ ‭can‬ ‭pass‬ <mark>`‭unstETHIds‬ ‭=‬ ‭[‬ ‭]`</mark> `‬` ‭and‬ ‭the‬‭execution‬‭flow‬‭would‬‭still‬‭go‬‭to‬
```
‭lastAssetsLockTimestamp = Timestamps.now(); ‬

```

‭The mitigation is as simple as just revering if‬ <mark>`‭unstEthIds.length‬‭== 0`</mark> <mark>‭;</mark> `‬` ‬


**‭Lido's Response:‬** [‭Fixed in PR‬‭#103‬](https://github.com/lidofinance/dual-governance/pull/103)


‭42‬


**‭L-03 -** **<mark>‬</mark>** <mark>`‭withdrawETH‬`</mark> ‭is callable with‬ <mark>`‭unstEthIds = [‬‭]‬`</mark>


‭Severity:‬ **‭Low‬** ‭Impact:‬ **‭Low‬** ‭Likelihood:‬ **‭Low‬**



‭Files:‬
<u>[‭Escrow.sol‬](https://github.com/lidofinance/dual-governance/blob/578b3b9f68b05722dee835ecf04063e508923984/contracts/Escrow.sol)</u>



‭Status: Fixed‬



**‭Lido’s response:‬** [‭Fixed in PR‬‭#103‬](https://github.com/lidofinance/dual-governance/pull/103)



‭43‬


**‭L-04 -‬‭SealableCalls.sol.callResume()‬** **<mark>`‭isPaused‬`</mark>** **‭flag‬‭is wrong‬**


‭Severity:‬ **‭Low‬** ‭Impact:‬ **‭Low‬** ‭Likelihood:‬ **‭Low‬**



‭Files:‬
<u>[‭SealableCalls.sol‬](https://github.com/lidofinance/dual-governance/blob/578b3b9f68b05722dee835ecf04063e508923984/contracts/libraries/SealableCalls.sol)</u>


**‭Description:‬**



‭Status: Fixed‬



‭Given‬ ‭that‬ ‭this‬ ‭will‬ ‭flag‬ ‭the‬ ‭call‬ ‭as‬ ‭unsuccessful,‬ ‭this‬ ‭will‬ ‭prevent‬ ‭resuming‬ ‭the‬ ‭contract's‬
‭functionality, forever leaving it paused.‬

```
 ‭File: SealableCalls.sol‬
 ‭63:   function callResume(ISealable sealable) internal returns (bool‬
 ‭success, bytes memory lowLevelError) {‬
 ‭64:     try sealable.resume() {‬
 ‭65:       (bool isPausedCallSuccess, bytes memory isPausedLowLevelError,‬
 ‭bool isPaused) = callIsPaused(sealable);‬
 ‭- 66:       success = isPausedCallSuccess && isPaused;‬
 ‭+ 66:       success = isPausedCallSuccess && !isPaused;‬

```

**‭Lido's response:‬** [‭Fixed in‬‭PR 102‬](https://github.com/lidofinance/dual-governance/pull/102)


‭44‬


**‭Informational Severity Issues‬**


**‭I-01.** **<mark>‬</mark>** **<mark>`‭Duration.sol:MIN‬`</mark>** **‭is never used‬**


**‭Recommendation:‬** [‭Consider deleting it:‬‭Duration.sol#L111‬‭.‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/types/Duration.sol#L111)


**‭I-02.‬‭Lack of CEIP => Bypassing** **<mark>‬</mark>** **<mark>`‭MAX_SEALABLE_WITHDRAWAL_BLOCKERS_COUNT‬`</mark>**


**‭Description:‬**
_‭Note: This is an out of scope centralized risk. But still worth mentioning as it's an open path that‬_
_‭could easily be corrected.‬_


[‭If you look at this function:‬‭Tiebreaker.sol#L42-L61‬‭,‬‭there's a strict equality‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/libraries/Tiebreaker.sol#L42-L61)
<mark>`‭sealableWithdrawalBlockersCount == maxSealableWithdrawalBlockersCount`</mark> `‬` ‭before‬
‭reverting.‬
‭There's a way to have <mark>‬</mark> <mark>`‭sealableWithdrawalBlockersCount‬‭>`</mark> `‬`
<mark>`‭maxSealableWithdrawalBlockersCount`</mark> `‬` ‭and make this check‬‭"not strong enough" (check‬
‭should've been <mark>‬</mark> <mark>`‭sealableWithdrawalBlockersCount >=`</mark> `‬`
<mark>`‭maxSealableWithdrawalBlockersCount`</mark> `‬` ‭for extra safety).‬
[‭At‬‭DualGovernance.sol#L240-L243‬‭, the admin needs to‬‭input a malicious‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/DualGovernance.sol#L240-L243) <mark>`‭address`</mark> `‬`
<mark>`‭sealableWithdrawalBlocker.`</mark> `‬` [‭Then through re-entrancy,‬‭at this line:‬‭Tiebreaker.sol#L52‬‭, it could‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/libraries/Tiebreaker.sol#L52)
‭re-enter through the admin contract, pass the check, and reiterate the reentrancy several times.‬
‭Then the flow would proceed to calling‬
<mark>`‭self.sealableWithdrawalBlockers.add(sealableWithdrawalBlocker)`</mark> `‬` ‭after all reentrancies,‬
‭effectively getting‬ <mark>`‭sealableWithdrawalBlockers`</mark> `‬` ‭above‬‭the‬
<mark>`‭maxSealableWithdrawalBlockersCount`</mark> <mark>‭.</mark> `‬` ‬


‭The‬‭likelihood‬‭is‬‭extremely‬‭low‬‭and‬‭this‬‭is‬‭an‬‭admin‬‭protected‬‭function,‬‭but‬‭still,‬‭the‬‭code‬‭would‬
‭probably be safer by respecting the CEIP like this:‬

```
  ‭File: Tiebreaker.sol‬
  ‭42:   function addSealableWithdrawalBlocker(‬
  ‭43:     Context storage self,‬
  ‭44:     address sealableWithdrawalBlocker,‬
  ‭45:     uint256 maxSealableWithdrawalBlockersCount‬
  ‭46:   ) internal {‬

```

‭45‬


```
 ‭47:     uint256 sealableWithdrawalBlockersCount =‬
 ‭self.sealableWithdrawalBlockers.length();‬
 ‭- 48:     if (sealableWithdrawalBlockersCount ==‬
 ‭maxSealableWithdrawalBlockersCount) {‬
 ‭+ 48:     if (sealableWithdrawalBlockersCount >=‬
 ‭maxSealableWithdrawalBlockersCount) { // <------ Stronger check‬
 ‭49:       revert SealableWithdrawalBlockersLimitReached();‬
 ‭50:     }‬
 ‭51:‬
 ‭+ 57:     bool isSuccessfullyAdded =‬
 ‭self.sealableWithdrawalBlockers.add(sealableWithdrawalBlocker); // <----‬
 ‭Respecting CEIP‬
 ‭+ 58:     if (isSuccessfullyAdded) {‬
 ‭+ 59:       emit‬
 ‭SealableWithdrawalBlockerAdded(sealableWithdrawalBlocker);‬
 ‭+ 60:     }‬
 ‭52:     (bool isCallSucceed, /* lowLevelError */, /* isPaused */ ) =‬
 ‭ISealable(sealableWithdrawalBlocker).callIsPaused();‬
 ‭53:     if (!isCallSucceed) {‬
 ‭54:       revert InvalidSealable(sealableWithdrawalBlocker);‬
 ‭55:     }‬
 ‭56:‬
 ‭- 57:     bool isSuccessfullyAdded =‬
 ‭self.sealableWithdrawalBlockers.add(sealableWithdrawalBlocker);‬
 ‭- 58:     if (isSuccessfullyAdded) {‬
 ‭- 59:       emit‬
 ‭SealableWithdrawalBlockerAdded(sealableWithdrawalBlocker);‬
 ‭- 60:     }‬
 ‭61:   }‬

```

**‭I-03. Variable renaming‬**


**‭Description:‬**
‭This input variable's name is "support", not "supports", in other inheritors of HashConsensus‬

```
 ‭File: EmergencyExecutionCommittee.sol‬
 ‭- 38:   /// @param _supports Indicates whether the member supports the‬
 ‭proposal execution‬
 ‭- 39:   function voteEmergencyExecute(uint256 proposalId, bool _supports)‬
 ‭public { //@audit-issue issue var name is "support", not "supports", in other‬

```


‭46‬


```
 ‭inheritors of HashConsensus‬
 ‭+ 38:   /// @param _support Indicates whether the member supports the‬
 ‭proposal execution‬
 ‭+ 39:   function voteEmergencyExecute(uint256 proposalId, bool _support)‬
 ‭public {‬

```

‭See:‬

```
 ‭contracts‬‭/‬‭committees‬‭/‬‭HashConsensus.sol‬‭:‬
  ‭17:‬ ‭event‬ ‭Voted‬‭(‬ ‭address‬‭indexed‬ ‭signer,‬ ‭bytes32‬ ‭hash,‬ ‭bool‬ ‭support);‬
  ‭49:‬ ‭function‬ ‭_vote‬‭(‬ ‭bytes32‬ ‭hash,‬ ‭bool‬ ‭support)‬ ‭internal‬ ‭{‬

 ‭contracts‬‭/‬‭committees‬‭/‬‭ResealCommittee.sol‬‭:‬
  ‭34:‬ ‭function‬ ‭voteReseal‬‭(‬ ‭address‬ ‭sealable,‬ ‭bool‬ ‭support)‬ ‭public‬ ‭{‬

```

**‭I-04. Duplicate import statements‬**


**‭Description:‬**

```
 ‭## File‬‭:‬‭contracts‬‭/‬‭DualGovernance.sol‬

 ‭DualGovernance.sol‬‭:7:‬ ‭import‬ ‭{IResealManager}‬ ‭from‬
 ‭"./interfaces/IResealManager.sol"‬‭;‬

 ‭DualGovernance.sol‬‭:13:‬ ‭import‬ ‭{IResealManager}‬ ‭from‬
 ‭"./interfaces/IResealManager.sol"‬‭;‬

```

**‭I-05.‬‭Unused** **<mark>‬</mark>** **<mark>`‭error‬`</mark>** **‭definitions‬**


**‭Description:‬**


‭●‬ <u>[‭contracts/libraries/WithdrawalBatchesQueue.sol‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/libraries/WithdrawalBatchesQueue.sol)</u>

```
 ‭## File‬‭:‬‭contracts‬‭/‬‭libraries‬‭/‬‭WithdrawalBatchesQueue.sol‬

 ‭WithdrawalBatchesQueue.sol‬‭:26:‬ ‭error NotAllBatchesClaimed(‬ ‭uint256‬ ‭total,‬
 ‭uint256‬ ‭claimed);‬

```


‭47‬


```
 ‭WithdrawalBatchesQueue.sol‬‭:27:‬ ‭error‬
 ‭InvalidWithdrawalsBatchesQueueState(State actual);‬

```

**‭I-06. Event is never emitted‬**


**‭Description:‬**
‭The‬‭following‬‭are‬‭defined‬‭but‬‭never‬‭emitted.‬‭They‬‭can‬‭either‬‭be‬‭removed‬‭or‬‭added‬‭where‬‭they're‬
‭missing.‬


‭Affected code:‬

‭●‬ <u>[‭contracts/Escrow.sol‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts//Escrow.sol)</u>

```
 ‭## File‬‭:‬‭contracts‬‭/‬‭Escrow.sol‬

 ‭Escrow.sol‬‭:67:‬ ‭event‬ ‭ConfigProviderSet‬‭(‬ ‭address‬ ‭newConfigProvider);‬

```

‭●‬ <u>[‭contracts/libraries/Proposers.sol‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/libraries/Proposers.sol)</u>

```
 ‭## File‬‭:‬‭contracts‬‭/‬‭libraries‬‭/‬‭Proposers.sol‬

 ‭Proposers.sol‬‭:22:‬ ‭event‬ ‭AdminExecutorSet‬‭(‬ ‭address‬‭indexed‬ ‭adminExecutor);‬

```

**‭I-07.** **<mark>‬</mark>** <mark>`‭setResealCommittee‬`</mark> ‭should emit an event‬


**‭Description:‬**

```
 ‭File‬‭:‬‭DualGovernance.sol‬
 ‭302:‬ ‭function‬ ‭setResealCommittee‬‭(‬ ‭address‬ ‭resealCommittee)‬ ‭external‬ ‭{‬
 ‭303:‬ ‭_checkCallerIsAdminExecutor();‬
 ‭304:‬ ‭_resealCommittee‬‭=‬‭resealCommittee;‬
 ‭305:‬ ‭}‬

```

‭48‬


**‭I-08. TODO Left in the code‬**


**‭Description:‬**
‭Affected code:‬

‭●‬ <u>[‭contracts/libraries/DualGovernanceConfig.sol‬](https://github.com/lidofinance/dual-governance/blob/dfaf963deda5056b7bff495e53ce9d8779619a89/contracts/libraries/DualGovernanceConfig.sol)</u>

```
 ‭## File‬‭:‬‭contracts‬‭/‬‭libraries‬‭/‬‭DualGovernanceConfig.sol‬

 ‭DualGovernanceConfig.sol‬‭:114:‬ ‭);‬ ‭// TODO:‬‭rewrite in a prettier‬
 ‭way‬

```

**‭I-09.** **<mark>‬</mark>** **<mark>`‭secondSealRageQuitSupport == firstSealRageQuitSupport`</mark>** **`‬`** **‭is‬**
**‭theoretically possible, but shouldn't be‬**


**‭Lido's‬ ‭Response:‬** ‭Such‬ ‭a‬ ‭configuration‬ ‭is‬ ‭not‬ ‭considered‬ ‭valid‬ ‭and‬ ‭should‬ ‭never‬ ‭be‬ ‭used.‬ ‭To‬
‭prevent‬ ‭this,‬ ‭additional‬ ‭sanity‬ ‭checks‬ ‭may‬ ‭be‬ ‭implemented‬ ‭in‬ ‭the‬
<mark>`‭DualGovernanceConfigProvider`</mark> `‬` ‭constructor‬ ‭or‬ ‭in‬‭the‬ <mark>`‭DualGovernance.setConfigProvider()`</mark> `‬`
‭method.‬


**‭I-10.‬‭Formula simplification for power of 2‬**


**‭Description:‬**
‭The expression here can be simplified to rageQuitRound ** 2‬

```
   ‭function calcRageQuitWithdrawalsTimelock(‬
```

`‭` … `‬`
```
     ‭return self.rageQuitEthWithdrawalsMinTimelock‬
       ‭+ Durations.from(‬
          ‭(‬
 ‭-          self.rageQuitEthWithdrawalsTimelockGrowthCoeffs[0] *‬
 ‭rageQuitRound * rageQuitRound‬
 ‭+          self.rageQuitEthWithdrawalsTimelockGrowthCoeffs[0] *‬
 ‭rageQuitRound ** 2‬
```

`‭` … `‬`


‭49‬


## **‭Formal Verification‬**

**‭Verification Notations‬**



‭Formally Verified‬


‭Formally Verified After Fix‬



‭The rule is verified for every state of the‬
‭contract(s), under the assumptions of the‬
‭scope/requirements in the rule.‬


‭The rule was violated due to an issue in the‬
‭code and was successfully verified after‬
‭fixing the issue‬



‭A counter-example exists that violates one‬
‭Violated‬
‭of the assertions of the rule.‬


**‭General Assumptions and Simplifications‬**


‭For each of the contracts under verification, we rely on “mock” contracts that give artificial and‬
‭simplified implementations of a few related contracts we do not have implementations of. We‬
‭designed these to avoid any simplifications that overly limit the scope of verification. These are‬
‭as follows:‬

‭●‬ ‭IStETH – we model this‬ `‭DummyStETH.sol‬` ‭as having a‬‭fixed exchange rate of ETH * 5 / 3 =‬

‭shares amount‬
‭●‬ ‭ERC20s – DummyERC20A / DummyERC20B implement relatively standard ERC20‬

‭contracts that are identical but allow the prover to choose different addresses for various‬
‭ERC20 contracts‬
‭●‬ ‭DummyWstEth – implements a relatively standard ERC20 extended with wrap/unwrap‬

‭functions‬
‭●‬ ‭IWithdrawalQueue – we implemented a simplified version of the real withdrawal queue‬

‭that was designed to adequately capture the behavior of the real withdrawal queue‬


‭50‬


**‭Formal Verification Properties‬**


**‭DualGovernance‬**


<u>‭Module General Assumptions‬</u>

‭●‬ ‭We model the following functions as returning an arbitrary value on each invocation and‬

‭assume they have no side-effects on the DualGovernance contract: Address.sendValue,‬
‭Address.functionCallWithValue, ISealable.getResumeSinceTimestamp,‬
‭IOwnable.transferOwnership, Executor.execute‬
‭●‬ ‭We assume the rage quit first seal threshold is greater than zero and the ragequit second seal‬

‭is greater than the first seal‬


<u>‭Module Properties‬</u>


**‭P-01.‬‭Proposer indexes match their index in the array‬‭and are always < the array length‬**


‭Assumption:‬‭we‬‭assume‬‭the‬‭proposer‬‭array‬‭is‬‭less‬‭than‬‭5‬‭to‬‭allow‬‭us‬‭to‬‭bound‬‭the‬



‭Status:‬‭Violated‬



‭iterations of loops.‬



‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



‭for‬ ‭any‬ ‭registered‬ ‭proposer,‬ ‭his‬ ‭index‬ ‭should‬ ‭be‬ ‭≤‬

‭the‬ ‭length‬ ‭of‬ ‭the‬ ‭array‬ ‭of‬ ‭proposers”‬‭and‬‭“for‬‭each‬

‭entry‬ ‭in‬ ‭the‬ ‭struct‬ ‭in‬ ‭the‬‭array,‬‭show‬‭that‬‭the‬‭index‬

‭inside is the same as the real array index‬

**‭NOTE:‬** ‭This‬‭originally‬‭caught‬‭a‬‭bug‬‭during‬ ‭which‬

‭there‬‭was‬‭a‬‭counterexample.‬‭It‬‭now‬‭passes‬‭after‬‭Lido‬

‭acknowledged‬ ‭and‬ ‭fixed‬ ‭the‬ ‭bug.‬ <u>[‭Report‬](https://prover.certora.com/output/950033/49e883e03cb744548fb1d0452ece65f0?anonymousKey=a533bd9285c9352a75159262631f358df853c3da)</u> <u>‭with‬</u>

<u>[‭counterxample before bug fix.‬](https://prover.certora.com/output/950033/49e883e03cb744548fb1d0452ece65f0?anonymousKey=a533bd9285c9352a75159262631f358df853c3da)</u>



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



**<mark>‭w2_1a_indexes‬</mark>**
**<mark>‭_match‬</mark>**



‭Formally Verified‬
‭after Fix‬



**‭Note: we ran this rule against both the code before the fix attempt was implemented and after the fix attempt‬**
**[‭was implemented (‬‭fx attempt commit link‬i](https://github.com/lidofinance/dual-governance/commit/cb0f532c5889af382a607ffcfbbd87cd52d1ccb5)** **<u>‭)‬</u>**


‭51‬


**‭P-02.‬‭Dual Governance Key Property 1‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



**<mark>‭dg_kp_1_propo‬</mark>**
**<mark>‭sal_execution‬</mark>**



‭Verified‬ ‭Proposals cannot be executed in the Veto‬
‭Signaling (both parent state and Deactivation‬
‭sub-state) and Rage Quit states.‬



**[‭Note: this property is meant to verify a rule from‬‭Lido's Key Properties documentation‬](https://github.com/lidofinance/dual-governance/blob/develop/docs/RV%20Design%20Review%20Report/3_Key_Properties_of_Dual_Governance.md)**


**‭P-03.‬‭Dual Governance Key Property 2‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭dg_kp_2_propo‬</mark>**
**<mark>‭sal_submission‬</mark>**



‭Verified‬ ‭Proposals‬‭cannot‬‭be‬‭submitted‬‭in‬‭the‬‭Veto‬‭Signaling‬

‭Deactivation‬ ‭sub-state‬ ‭or‬‭in‬‭the‬‭Veto‬‭Cooldown‬

‭state.‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



‭52‬


**‭P-04.‬‭Dual Governance Key Property 3‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭dg_kp_3_coold‬</mark>**
**<mark>‭own_execution‬</mark>**



‭Verified‬ ‭If‬ ‭a‬ ‭proposal‬ ‭was‬ ‭submitted‬ ‭after‬ ‭the‬ ‭last‬ ‭time‬‭the‬

‭Veto‬ ‭Signaling‬ ‭state‬ ‭was‬ ‭activated,‬ ‭then‬ ‭it‬‭cannot‬

‭be executed in the Veto Cooldown state.‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



**‭P-05.‬‭Dual Governance Key Property 4‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭dg_kp_4_single‬</mark>**
**<mark>‭_ragequit‬</mark>**



‭Verified‬ ‭One‬ ‭rage‬ ‭quit‬ ‭cannot‬ ‭start‬ ‭until‬ ‭the‬ ‭previous‬ ‭rage‬

‭quit‬ ‭has‬ ‭been‬ ‭finalized.‬ ‭In‬ ‭other‬ ‭words,‬ ‭there‬ ‭can‬

‭only‬ ‭be‬ ‭at‬ ‭most‬ ‭one‬ ‭active‬ ‭rage‬ ‭quit‬ ‭escrow‬ ‭at‬ ‭a‬

‭time.‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



‭53‬


**‭P-06.‬‭Dual Governance Key Property 4 Addendum‬**



‭Status:‬‭Verified‬



‭Note: this only checks the state of the Veto Signaling Escrow after functions have‬
‭completed and it does not check temporary changes part-way through function‬
‭execution.‬



‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭dg_kp_4_single‬</mark>**
**<mark>‭_ragequit_aden‬</mark>**
**<mark>‭dum‬</mark>**



‭Verified‬ ‭The‬ ‭vetoSignalling‬ ‭Escrow‬ ‭is‬ ‭never‬ ‭in‬‭the‬‭RageQuit‬

‭state.‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



**‭P-07.‬‭Protocol Key Property 1‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



**<mark>‭pp_kp_1_rageq‬</mark>**
**<mark>‭uit_extends‬</mark>**



‭Verified‬ ‭Regardless‬ ‭of‬ ‭the‬ ‭state‬ ‭in‬ ‭which‬ ‭a‬ ‭proposal‬ ‭is‬

‭submitted,‬ ‭if‬ ‭the‬ ‭stakers‬‭are‬‭able‬‭to‬‭amass‬‭and‬

‭maintain‬ ‭a‬ ‭certain‬ ‭amount‬ ‭of‬‭rage‬‭quit‬‭support‬

‭before‬‭the‬ ‭ProposalExecutionMinTimelock‬ ‭expires,‬

‭they‬‭can‬‭extend‬ ‭the‬ ‭timelock‬ ‭for‬ ‭a‬ ‭proportional‬

‭time, according to the dynamic timelock‬

‭calculation‬



‭54‬


**‭P-08.‬‭Protocol Key Property 2‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭pp_kp_2_rageq‬</mark>**
**<mark>‭uit_trigger‬</mark>**



‭Verified‬ ‭PP-2:‬ ‭It's‬ ‭not‬ ‭possible‬ ‭to‬ ‭prevent‬ ‭a‬ ‭proposal‬ ‭from‬

‭being‬ ‭executed‬ ‭indefinitely‬ ‭without‬ ‭triggering‬ ‭a‬

‭rage quit.‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



**‭P-09. Protocol Key Property 3‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭pp_kp_3_no_in‬</mark>**
**<mark>‭definite_propos‬</mark>**
**<mark>‭al_submission_‬</mark>**
**<mark>‭block‬</mark>**



‭Verified‬ ‭PP-3:‬‭It's‬‭not‬‭possible‬‭to‬‭block‬‭proposal‬‭submission‬

‭indefinitely.‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



‭55‬


**‭P-10. Protocol Key Property 4‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭pp_kp_4_veto_‬</mark>**
**<mark>‭signalling_deac‬</mark>**
**<mark>‭tivation_cancell‬</mark>**
**<mark>‭able‬</mark>**



‭Verified‬ ‭PP-4:‬ ‭Until‬ ‭the‬ ‭Veto‬ ‭Signaling‬ ‭Deactivation‬

‭sub-state‬‭transitions‬‭to‬‭Veto‬‭Cooldown,‬‭there‬‭is‬

‭always‬‭a‬‭possibility‬‭(given‬‭enough‬‭rage‬‭quit‬‭support)‬

‭of‬ ‭canceling‬ ‭Deactivation‬ ‭and‬ ‭returning‬ ‭to‬ ‭the‬

‭parent‬ ‭state‬ ‭(possibly‬ ‭triggering‬ ‭a‬ ‭rage‬ ‭quit‬

‭immediately afterwards).‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



**‭P-11. Proposal Submission States‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



**<mark>‭dg_states_1_pr‬</mark>**
**<mark>‭oposal_submis‬</mark>**
**<mark>‭sion_states‬</mark>**



‭Verified‬ ‭If‬‭proposal‬‭submission‬‭succeeds,‬‭the‬‭system‬‭was‬‭in‬

‭one‬ ‭of‬ ‭these‬ ‭states:‬ ‭Normal,‬ ‭Veto‬ ‭Signalling,‬ ‭Rage‬

‭Quit‬



‭56‬


**‭P-12. Proposal Scheduling States‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭dg_states_2_pr‬</mark>**
**<mark>‭oposal_schedul‬</mark>**
**<mark>‭ing_states‬</mark>**



‭Verified‬ ‭If‬ ‭proposal‬ ‭scheduling‬‭succeeds,‬‭the‬‭system‬‭was‬‭in‬

‭one of these states: Normal, Veto Cooldown‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



**‭P-13. Only legal transitions are possible‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭dg_transitions_‬</mark>**
**<mark>‭1_only_legal_tr‬</mark>**
**<mark>‭ansitions‬</mark>**



‭Verified‬ ‭If‬ ‭proposal‬ ‭scheduling‬‭succeeds,‬‭the‬‭system‬‭was‬‭in‬

‭one of these states: Normal, Veto Cooldown‬



<u>[‭Report‬](https://prover.certora.com/output/65266/89d7877ad95e43b8aa1bdfd7366fea7d/?anonymousKey=979e22356e545afc42c4bf8f314d40d61a16fa0e)</u>



‭57‬


**‭Emergency Protected Timelock‬**


<u>‭Module General Assumptions‬</u>

‭●‬ ‭We assume that the calls executed through proposals do not have side-effects on the‬

‭EmergencyProtectedTimelock and we model these as returning empty bytes‬


<u>‭Module Properties‬</u>


**‭P-14.‬** ‭Executed is a terminal state for a proposal‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



**<mark>‭W1_4_Terminality‬</mark>**
**<mark>‭OfExecuted‬</mark>**



‭Verified‬ ‭Executed‬‭is‬‭a‬ ‭terminal‬ ‭state‬ ‭for‬ ‭a‬ ‭proposal,‬ ‭once‬

‭executed it cannot transition to any other state‬

‭NOTE:‬‭this‬ ‭was‬ ‭initially‬ ‭violated‬ ‭before‬ ‭a‬ ‭fix‬ ‭from‬

[‭Lido.‬‭Violated report prior to fix.‬](https://prover.certora.com/output/950033/f3d54807f9454c368a5f1bef1198578a?anonymousKey=c4339dd5e5ba0b5038ca4ce7767f653f25615acc)

<u>[‭Link to PR with fix‬](https://github.com/lidofinance/dual-governance/pull/94/files)</u>



**‭P-15.‬** ‭Nonzero Proposals are within bounds‬


‭Status:‬‭Verified‬



‭58‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



**<mark>‭outOfBoundsProp‬</mark>**
**<mark>‭osalDoesNotExist‬</mark>**



‭Verified‬ ‭Proposals‬‭with‬‭nonzero‬‭Ids‬‭must‬‭either‬‭have‬‭an‬‭ID‬‭in‬

‭the‬ ‭range‬ ‭(0,proposalsCount]‬ ‭or‬ ‭have‬ ‭the‬ ‭NotExist‬

‭status‬



**‭P-16.‬** ‭Emergency Protected Timelock Key Property 1‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭EPT_KP_1_Submi‬</mark>**
**<mark>‭ssionToSchedulin‬</mark>**
**<mark>‭gDelay‬</mark>**



‭Verified‬ ‭A‬ ‭proposal‬ ‭cannot‬ ‭be‬ ‭scheduled‬ ‭for‬ ‭execution‬

‭before‬ ‭at‬ ‭least‬ ‭ProposalExecutionMinTimelock‬ ‭has‬

‭passed since its submission.‬



<u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



**‭P-17.‬** ‭Emergency Protected Timelock Key Property 2‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭EPT_KP_2_Sched‬</mark>**
**<mark>‭ulingToExecution‬</mark>**
**<mark>‭Delay‬</mark>**



‭Verified‬ ‭A‬‭proposal‬‭cannot‬‭be‬‭executed‬‭until‬‭the‬‭emergency‬

‭protection‬ ‭timelock‬ ‭has‬ ‭passed‬ ‭since‬ ‭it‬ ‭was‬

‭scheduled.‬



<u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



‭59‬


**‭P-18.‬** ‭Emergency Protection Configuration Guarded‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭EPT_1_Emergenc‬</mark>**
**<mark>‭yProtectionConfig‬</mark>**
**<mark>‭urationGuarded‬</mark>**



‭Verified‬ ‭Emergency‬ ‭protection‬ ‭configuration‬ ‭changes‬‭are‬

‭guarded‬ ‭by‬ ‭committees‬‭or‬‭admin‬‭executors.‬‭We‬

‭check‬‭here‬‭that‬‭the‬‭part‬‭of‬‭the‬‭state‬‭that‬‭should‬‭only‬

‭be‬ ‭alterable‬ ‭by‬ ‭the‬ ‭respective‬ ‭emergency‬

‭committees‬‭or‬‭through‬‭an‬‭admin‬‭proposal‬‭is‬‭indeed‬

‭not‬ ‭changed‬ ‭on‬ ‭any‬ ‭method‬ ‭call‬ ‭other‬ ‭than‬ ‭ones‬

‭correctly authorized .‬



<u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



**‭P-19.‬** ‭Only Governance Can Schedule‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭EPT_2a_Scheduling‬</mark>**
**<mark>‭GovernanceOnly‬</mark>**



‭Verified‬ ‭Only governance can schedule proposals.‬ <u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



**‭P-20.‬** ‭Only Governance Can Submit Proposals‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



‭60‬


**<mark>‭EPT_2b_Submission‬</mark>**
**<mark>‭GovernanceOnly‬</mark>**



‭Verified‬ ‭Only governance can submit proposals.‬ <u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



**‭P-21.‬** ‭Emergency Mode Restriction‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



**<mark>‭EPT_3_Emergenc‬</mark>**
**<mark>‭yModeExecutionR‬</mark>**
**<mark>‭estriction‬</mark>**



‭Verified‬ ‭If‬ ‭emergency‬ ‭mode‬ ‭is‬ ‭active,‬ ‭only‬ ‭emergency‬

‭execution committee can execute proposals‬



**‭P-22.‬** ‭Emergency Mode Liveness‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



**<mark>‭EPT_9_Emergenc‬</mark>**
**<mark>‭yModeLiveness‬</mark>**



‭Verified‬ ‭When‬‭emergency‬‭mode‬‭is‬‭active,‬‭the‬ ‭emergency‬

‭execution‬ ‭committee‬ ‭can‬ ‭execute‬ ‭proposals‬

‭successfully‬



**‭P-23 .‬** ‭ProposalTimestampConsistency‬


‭Status:‬‭Verified‬



‭61‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭EPT_10_Proposal‬</mark>**
**<mark>‭TimestampConsist‬</mark>**
**<mark>‭ency‬</mark>**



‭Verified‬ ‭Proposal timestamps reflect timelock actions‬ <u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



**‭P-24.‬** ‭Terminality of Canceled‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/65266/dfe94a149d084232b2748e708593ca44/?anonymousKey=2b845245cc4fb33c9bac004cc772693e5e1b77ac)</u>



**<mark>‭EPT_11_Terminalit‬</mark>**
**<mark>‭yOfCancelled‬</mark>**



‭Verified‬ ‭Canceled‬‭is‬ ‭a‬ ‭terminal‬ ‭state‬ ‭for‬ ‭a‬ ‭proposal,‬ ‭once‬

‭canceled it cannot transition to any other state‬



‭62‬


**‭Escrow‬**


<u>‭Module General Assumptions‬</u>

‭●‬ ‭We assume the following function calls have no side effects on the Escrow contract and‬

‭model these as returning arbitrary numbers (with no side effects):‬

‭○‬ ‭ResealManager: resume, reseal‬
‭○‬ ‭Timelock: submit, schedule, execute, cancelAllNonExecutedProposals, canSchedule,‬

‭canExecute, getProposalSubmissionTime‬


<u>‭Module Properties‬</u>


**‭P-25.‬‭Batches Queue Close Front Running Resistance‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/950033/a36c29b5fa6f4956a058fc1ef6867919?anonymousKey=24f19eaafc1e86c2915012b8bb10ef4a3d0eee62)</u>



**<mark>‭W2_2_front_ru‬</mark>**
**<mark>‭nning‬</mark>**



‭Verified‬ ‭In‬ ‭a‬ ‭situation‬ ‭where‬ ‭requestNextWithdrawalsBatch‬

‭should‬‭close‬‭the‬‭queue,‬ ‭there‬‭is‬‭no‬‭way‬‭to‬‭prevent‬‭it‬

‭from being closed by first calling another function.‬

‭NOTE:‬ ‭This‬ ‭rule‬ ‭previously‬ ‭resulted‬ ‭in‬ ‭a‬

‭counter-example‬ ‭when‬ ‭it‬ ‭was‬ ‭run‬ ‭against‬ ‭a‬ ‭bug‬ ‭in‬

[‭the Lido code:‬ ‭Counterexample Report‬](https://prover.certora.com/output/950033/e5f3727d644648789d25864698a9db3d?anonymousKey=63019bd721e6f4571e738277dcc446c24532a63d)



‭63‬


**‭P-26.‬‭Batches Queue Close Final State‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭W2_2_batches‬</mark>**
**<mark>‭QueueCloseFin‬</mark>**
**<mark>‭alState‬</mark>**



‭Verified‬ ‭once‬ ‭requestNextWithdrawalsBatch‬ ‭results‬ ‭in‬

‭batchesQueue.close()‬‭all‬‭additional‬‭calls‬‭result‬‭in‬

‭close();‬



<u>[‭Report‬](https://prover.certora.com/output/65266/6c70b8108d9d4bb78d242f2a5c8b57a5/?anonymousKey=4ef3dcfa6c73c7e2b0e974d0af6f9921f633dc00)</u>



**‭P-27.‬ ‭Escrow Key Property 1‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/40726/ce408790064b4b918abb88b6eec4175f/?anonymousKey=4adeb8febf875d50faf494824ae8b4e93fdefab5)</u>



**<mark>‭E_KP_1_rageQ‬</mark>**
**<mark>‭uitSupportValu‬</mark>**
**<mark>‭e‬</mark>**



‭Verified‬ ‭ignoring‬‭imprecisions‬‭due‬‭to‬‭fixed-point‬‭arithmetic,‬

‭the‬ ‭rage‬ ‭quit‬ ‭support‬ ‭of‬ ‭an‬ ‭escrow‬ ‭is‬‭equal‬‭to‬ ‭the‬

‭formula from the Lido Key Properties document‬



**‭P-28.‬‭Escrow Key Property 3‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



‭64‬


**<mark>‭E_KP_3_rageQu‬</mark>**
**<mark>‭itNolockUnlock‬</mark>**



‭Verified‬ ‭It's‬ ‭not‬ ‭possible‬ ‭to‬ ‭lock‬ ‭funds‬ ‭in‬ ‭or‬ ‭unlock‬ ‭funds‬

‭from an escrow that is already in the rage quit state.‬

‭locking/unlocking‬ ‭implies‬ ‭changing‬ ‭the‬

‭stETHLockedShares‬ ‭or‬ ‭unstETHLockedShares‬ ‭of‬ ‭an‬

‭account‬



<u>[‭Report‬](https://prover.certora.com/output/40726/ce408790064b4b918abb88b6eec4175f/?anonymousKey=4adeb8febf875d50faf494824ae8b4e93fdefab5)</u>



**‭P-29.‬** ‭Escrow Key Property 4‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭E_KP_4_unlock‬</mark>**
**<mark>‭MinTime‬</mark>**



‭Verified‬ ‭An‬ ‭agent‬ ‭cannot‬ ‭unlock‬ ‭their‬ ‭funds‬ ‭until‬

‭SignallingEscrowMinLockTime‬‭has‬‭passed‬‭since‬‭this‬

‭user last locked funds.‬



<u>[‭Report‬](https://prover.certora.com/output/40726/ce408790064b4b918abb88b6eec4175f/?anonymousKey=4adeb8febf875d50faf494824ae8b4e93fdefab5)</u>



**‭P-30.‬** ‭Escrow Key Property 5‬


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭E_KP_5_rageQ‬</mark>**
**<mark>‭uitStarter‬</mark>**



‭Verified‬ ‭only dual governance can start a rage quit‬ <u>[‭Report‬](https://prover.certora.com/output/40726/ce408790064b4b918abb88b6eec4175f/?anonymousKey=4adeb8febf875d50faf494824ae8b4e93fdefab5)</u>



**‭P-31.‬‭Escrow Rage Quit State Final‬**


‭Status:‬‭Verified‬



‭65‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭E_State_1_rage‬</mark>**
**<mark>‭QuitFinalState‬</mark>**



‭Verified‬ ‭If‬‭the‬‭state‬‭of‬‭an‬‭escrow‬‭is‬‭RageQuitEscrow,‬‭we‬‭can‬

‭execute‬ ‭any‬ ‭method‬ ‭and‬ ‭it‬ ‭will‬ ‭still‬ ‭be‬ ‭in‬‭the‬‭same‬

‭state afterwards‬



<u>[‭Report‬](https://prover.certora.com/output/40726/ce408790064b4b918abb88b6eec4175f/?anonymousKey=4adeb8febf875d50faf494824ae8b4e93fdefab5)</u>



**‭P-32.‬‭Valid State Rules‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



<u>[‭Report‬](https://prover.certora.com/output/40726/9bed7affabfe41feb8b0ea9cfb157b2f/?anonymousKey=46667e6f35674104bbf537bdae4bd5c1e7a759e7)</u>



**<mark>‭validState_batchQue‬</mark>**
**<mark>‭uesSum‬</mark>**


**<mark>‭validState_batchesQu‬</mark>**
**<mark>‭eue_claimed_vs_act‬</mark>**
**<mark>‭ual_1‬</mark>**


**<mark>‭validState_batchesQu‬</mark>**
**<mark>‭eue_distinct_unstETH‬</mark>**
**<mark>‭Records‬</mark>**


**<mark>‭validState_batchesQu‬</mark>**
**<mark>‭eue_monotonicity‬</mark>**


**<mark>‭validState_batchesQu‬</mark>**
**<mark>‭eue_ordering‬</mark>**



‭Verified‬ ‭For‬ ‭the‬ ‭various‬ ‭data‬ ‭structures‬ ‭of‬ ‭the‬ ‭escrow,‬ ‭the‬

‭structures‬ ‭stay‬ ‭within‬ ‭a‬ ‭safe‬ ‭subset‬ ‭of‬ ‭the‬

‭statespace.‬ ‭For‬ ‭example,‬ ‭batch‬ ‭queue‬ ‭entry‬ ‭is‬

‭monotonically increasing.‬


‭Verified‬


‭Verified‬


‭Verified‬


‭Verified‬



‭66‬


**<mark>‭validState_batchesQu‬</mark>**
**<mark>‭eue_withdrawalQueu‬</mark>**
**<mark>‭e‬</mark>**


**<mark>‭validState_claimedUn‬</mark>**
**<mark>‭stEth‬</mark>**


**<mark>‭validState_nonInitializ‬</mark>**
**<mark>‭ed‬</mark>**


**<mark>‭validState_partialSum‬</mark>**
**<mark>‭Monotonicity_1‬</mark>**


**<mark>‭validState_partialSum‬</mark>**
**<mark>‭Monotonicity_2‬</mark>**


**<mark>‭validState_partialSum‬</mark>**
**<mark>‭OfClaimedUnstETH‬</mark>**



‭Verified‬


‭Verified‬


‭Verified‬


‭Verified‬


‭Verified‬


‭Verified‬



**<mark>‭validState_ragequit‬</mark>** ‭Verified‬



**<mark>‭validState_signalling‬</mark>**
**<mark>‭validState_totalETHId‬</mark>**
**<mark>‭s‬</mark>**


**<mark>‭validState_totalLocke‬</mark>**
**<mark>‭dShares‬</mark>**


**<mark>‭validState_withdrawal‬</mark>**
**<mark>‭Queue‬</mark>**


**<mark>‭validState_withdrawn‬</mark>**
**<mark>‭Eth‬</mark>**



‭Verified‬


‭Verified‬


‭Verified‬


‭Verified‬



**<mark>‭valid_batchIndex‬</mark>** ‭Verified‬



‭67‬


**‭P-33.‬‭Escrow Key Property 2: Solvency‬**


‭Status:‬‭Verified‬


‭Rule Name‬ ‭Status‬ ‭Description‬ ‭Link to rule report‬



**<mark>‭solvency_ETH‬</mark>** ‭Verified‬ ‭The‬ ‭amount‬‭of‬‭each‬‭token‬‭accounted‬‭for‬‭in‬‭the‬

‭ragequit‬ ‭support‬ ‭calculation‬ ‭must‬ ‭be‬ ‭less‬ ‭than‬ ‭or‬

‭equal to the balance of the escrow in the token.‬



<u>[‭Report‬](https://prover.certora.com/output/40726/e717151c064f4a879b73833bc647e316/?anonymousKey=54d8ec5fc2ecf20b153eccbfe8e54f734e78fdb7)</u>


<u>[‭Report‬](https://prover.certora.com/output/40726/f5563fe2edf249dcb1b933af0ee762c8/?anonymousKey=57a3fa6bca015636062764f0cfe94147f037b4ba)</u>


<u>[‭Report‬](https://prover.certora.com/output/40726/f5563fe2edf249dcb1b933af0ee762c8/?anonymousKey=57a3fa6bca015636062764f0cfe94147f037b4ba)</u>


<u>[‭Report‬](https://prover.certora.com/output/40726/f5563fe2edf249dcb1b933af0ee762c8/?anonymousKey=57a3fa6bca015636062764f0cfe94147f037b4ba)</u>



**<mark>‭solvency_ETH_‬</mark>**
**<mark>‭before_ragequit‬</mark>**


**<mark>‭solvency_stET‬</mark>**
**<mark>‭H_before_rage‬</mark>**
**<mark>‭quit‬</mark>**


**<mark>‭solvency_zero‬</mark>**
**<mark>‭WstEthBalance‬</mark>**


**<mark>‭solvency_batch‬</mark>**
**<mark>‭esQueue_solve‬</mark>**
**<mark>‭nt_leftToClaim‬</mark>**



‭Verified‬ ‭Before‬‭rage‬‭quit‬‭eth‬‭value‬ ‭of‬ ‭escrow‬ ‭can‬ ‭not‬ ‭be‬

‭reduced‬


‭Verified‬ ‭Total‬‭holding‬‭of‬‭stEth‬‭before‬ ‭rageQuit‬ ‭start‬ ‭is‬ ‭at‬

‭least the value of lockedShared‬


‭Verified‬ ‭Total‬ ‭holding‬ ‭of‬ ‭wst_eth‬ ‭is‬ ‭zero‬ ‭as‬ ‭all‬ ‭wst_eth‬ ‭are‬

‭converted to st_eth‬



‭Verified‬ ‭Those request id left to claim are indeed not claimed‬ <u>[‭Report‬](https://prover.certora.com/output/40726/c7569397fa404355baada3dbe92bedb4/?anonymousKey=c5631bdadd7f226f051d7f40d50415358d6e7233)</u>



‭68‬


**<mark>‭solvency_batch‬</mark>**
**<mark>‭esQueue_allCla‬</mark>**
**<mark>‭imed‬</mark>**



‭Verified‬ ‭When‬ ‭all‬ ‭nft‬ ‭are‬ ‭claimed‬ ‭(according‬ ‭to‬ ‭internal‬

‭accounting), the last one has been claimed‬



<u>[‭Report‬](https://prover.certora.com/output/40726/c7569397fa404355baada3dbe92bedb4/?anonymousKey=c5631bdadd7f226f051d7f40d50415358d6e7233)</u>


## **‭Disclaimer‬**

‭Even‬‭though‬‭we‬‭hope‬‭this‬‭information‬‭is‬‭helpful,‬‭we‬‭provide‬‭no‬‭warranty‬‭of‬‭any‬‭kind,‬‭explicit‬‭or‬
‭implied.‬‭The‬‭contents‬‭of‬‭this‬‭report‬‭should‬‭not‬‭be‬‭construed‬‭as‬‭a‬‭complete‬‭guarantee‬‭that‬‭the‬
‭contract‬‭is‬‭secure‬‭in‬‭all‬‭dimensions.‬‭In‬‭no‬‭event‬‭shall‬‭Certora‬‭or‬‭any‬‭of‬‭its‬‭employees‬‭be‬‭liable‬‭for‬
‭any‬‭claim,‬‭damages,‬‭or‬‭other‬‭liability,‬‭whether‬‭in‬‭an‬‭action‬‭of‬‭contract,‬‭tort,‬‭or‬‭otherwise,‬‭arising‬
‭from, out of, or in connection with the results reported here.‬

## **‭About Certora‬**


‭Certora‬‭is‬‭a‬‭Web3‬‭security‬‭company‬‭that‬‭provides‬‭industry-leading‬‭formal‬‭verification‬‭tools‬‭and‬
‭smart‬ ‭contract‬ ‭audits.‬ ‭Certora’s‬ ‭flagship‬ ‭security‬ ‭product,‬ ‭Certora‬ ‭Prover,‬ ‭is‬ ‭a‬ ‭unique‬ ‭SaaS‬
‭product‬ ‭that‬ ‭automatically‬ ‭locates‬ ‭even‬ ‭the‬ ‭most‬ ‭rare‬ ‭&‬ ‭hard-to-find‬ ‭bugs‬ ‭on‬ ‭your‬ ‭smart‬
‭contracts‬‭or‬‭mathematically‬‭proves‬‭their‬‭absence.‬‭The‬‭Certora‬‭Prover‬‭plugs‬‭into‬‭your‬‭standard‬
‭deployment‬‭pipeline.‬‭It‬‭is‬‭helpful‬‭for‬‭smart‬‭contract‬‭developers‬‭and‬‭security‬‭researchers‬‭during‬
‭auditing and bug bounties.‬


‭Certora‬ ‭also‬ ‭provides‬ ‭services‬ ‭such‬ ‭as‬ ‭auditing,‬ ‭formal‬ ‭verification‬ ‭projects,‬ ‭and‬ ‭incident‬
‭response.‬


‭69‬


