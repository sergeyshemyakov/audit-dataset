# **Voting**

### **04-03-2024 - 12-03-2024**



**0**


## **Table of contents**

**2**
### **1. Project brief**


**3**
### **2. Finding severity breakdown**


**4**
### **3. Summary of findings**


**4**
### **4. Conclusion**


**5**
### **5. Findings report**


**Excessive check in Voting._isVoteOpen()** **5**


**Code style recommendations** **5**


**Inconsistent delegation check** **6**

**Informational**


**Lack of minimum and maximum Voting and Objection time** **6**


**Duplicate voters addresses can be passed to attemptVoteForMultiple** **7**


**Inconsistency in Voting.canVote() function** **7**



**1**


## **1. Project brief**

**Title** **Description**



**Client**


**Project name**


**Timeline**


**Initial commit**


**Final commit**

### **Short Overview**



**Lido**


**Voting**


**04-03-2024 - 12-03-2024**


**997dd7e03f85b19a411b2ff721edc018563a1857**


**50d9802f6e728388b80b275b7baea5d93b9b6b25**



**The Lido DAO is operating via on-chain votings. Each voting has several options; the option with the most tokens voted for**
**determines the outcome. Moreover, for voting to be considered valid, it is necessary that a certain quorum be reached. The**
**presence of a quorum is an important marker indicating the current health of a DAO.**


**However, in the current conditions, reaching a quorum on Lido DAO voting has become highly challenging, and several**
**consecutive votes are still needed to reach a quorum.**


**The Simple Delegation is a straightforward solution to integrating on-chain delegation for Lido DAO voting. The key objective of**
**the project is to enable simple and secure delegation to overcome the current challenges in achieving quorum for on-chain**
**voting.**

### **Project Scope**


**The audit covered the following files:**


**<u>[Voting.sol](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol)</u>**



**2**


## **2. Finding severity breakdown**

**All vulnerabilities discovered during the audit are classified based on their potential severity and have the following**


**classification:**


**Severity** **Description**



**Critical**


**High**


**Medium**


**Informational**



**Bugs leading to assets theft, fund access locking, or any other loss of funds to be transferred to any**
**party.**


**Bugs that can trigger a contract failure. Further recovery is possible only by manual modification of**
**the contract state or replacement.**


**Bugs that can break the intended contract logic or expose it to DoS attacks, but do not cause direct**
**loss of funds.**


**Bugs that do not have a significant immediate impact and could be easily fixed.**



**Based on the feedback received from the Client regarding the list of findings discovered by the Contractor, they are assigned**


**the following statuses:**


**Status** **Description**



**Fixed**


**Acknowledged**



**Recommended fixes have been made to the project code and no longer affect its security.**


**The Client is aware of the finding. Recommendations for the finding are planned to be resolved in**
**the future.**



**3**


## **3. Summary of findings**

**Severity** **# of Findings**



**Critical**


**High**


**Medium**


**Informational**


**Total**



**0 (0 fixed, 0 acknowledged)**


**0 (0 fixed, 0 acknowledged)**


**0 (0 fixed, 0 acknowledged)**


**6 (2 fixed, 4 acknowledged)**


**6 (2 fixed, 4 acknowledged)**


## **4. Conclusion**

**During the audit of the codebase, 6 issues were found in total:**


**6 informational severity issues (2 fixed, 4 acknowledged)**


**[The final reviewed commit is 50d9802f6e728388b80b275b7baea5d93b9b6b25](https://github.com/lidofinance/aragon-apps/tree/50d9802f6e728388b80b275b7baea5d93b9b6b25)**

#### **Deployment**


**Contract** **Address**


**Voting (Proxy)** **[0x2e59A20f205bB85a89C53f1936454680651E618e](https://etherscan.io/address/0x2e59A20f205bB85a89C53f1936454680651E618e#code)**


**Voting (Implementation)** **[0xf165148978Fa3cE74d76043f833463c340CFB704](https://etherscan.io/address/0xf165148978Fa3cE74d76043f833463c340CFB704#code)**



**4**


## **5. Findings report**

#### **INFORMATIONAL-01 Excessive check in Voting._isVoteOpen() Acknowledged** **Description**

At function **[Voting._isVoteOpen()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L718)** there are two conditions:

1. if time is over
2. if the vote is executed
We think that the second check is excessive because the vote will be closed anyway if time is over. There is no opportunity
to execute the vote until the time is up, also check if **[vote.executed](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L646)** <u>is true</u> already in **_canExecute** function.

#### **Recommendation**


We recommend removing the check for **executed** flag in **Voting._isVoteOpen()** function.

#### **Client's comments**


Upgrade doesn't affect this code since last audit so we prefer to leave it as is.

#### **Fixed at:** **INFORMATIONAL-02 Code style recommendations** **08d43e3** **Description**


<u>[Some](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L38)</u> error names don't match their contents.


string private constant ERROR_CHANGE_VOTE_TIME = "VOTING_VOTE_TIME_TOO_SMALL";
string private constant ERROR_CHANGE_OBJECTION_TIME = "VOTING_OBJ_TIME_TOO_BIG";


Missing some NatSpec parameters in several functions.
**[Voting._newVote()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L500)**, **[Voting._vote()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L522)**, **[Voting._executeVote()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L558)**, **[Voting._unsafeExecuteVote()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L566)**, **[Voting._getDelegatedVotersAt()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L619)**,
**[Voting._canExecute()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L643)**, **[Voting._isValidPhaseToVote()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L674)**, **[Voting._getVotePhase()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L702)**, **[Voting._isVoteOpen()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L718)**, **[Voting._isValuePct()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L725)** .

#### **Recommendation**


We recommend applying our recommendations.



**5**


#### **INFORMATIONAL-03 Inconsistent delegation check** **Description**


#### **Fixed at:** **22fe318**



In the **[Voting.setDelegate()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L247)** function, there's a requirement that checks a user's voting power is greater than 0 by checking
the token balance at the previous block. This method overlooks users' ability to vote based on balances at past snapshot
blocks, limiting delegation rights.


uint256 votingPower = token.balanceOfAt(msg.sender, getBlockNumber64() - 1);
require(votingPower > 0, ERROR_NO_VOTING_POWER); // <-- Disregards snapshot-based voting power


Users may have no current balance yet retain voting power from a past snapshot, a discrepancy that limits delegation.

#### **Recommendation**


It is recommended to remove this zero check as there are already in **[Voting.vote()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L226)**, **[Voting.attemptVoteForMultiple()](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L280)**
functions.

#### **INFORMATIONAL-04 Lack of minimum and maximum Voting and Objection time Acknowledged** **Description**


Lines:

<u>[Voting.sol#L166](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L166)</u>
<u>[Voting.sol#L180](https://github.com/lidofinance/aragon-apps/blob/997dd7e03f85b19a411b2ff721edc018563a1857/apps/voting/contracts/Voting.sol#L180)</u>
There is a concern about the fact that there is no minimum and maximum amount for Voting and Objection time.
Impact:
If **UNSAFELY_MODIFY_VOTE_TIME_ROLE** gets compromised they could harm the voting process, from making the DoS
attack to passing harmful scripts. DoS would happen if the voting time was extended to a very long time (e.g., 100 years). The
passing of harmful scripts would happen if the compromiser puts 0 as an objection time, thus, the community will not have
time to vote **Nay** for the proposal, if the attacker votes for a minimum quorum at the last second of voting time.

#### **Recommendation**


We recommend putting both minimum and maximum thresholds for both voting and objection time, such that even if the
**UNSAFELY_MODIFY_VOTE_TIME_ROLE** gets compromised, it would have restrictions on its powers and could not execute
the attack described in the impact section above.

#### **Client's comments**


Acknowledged



**6**


#### **INFORMATIONAL-05** **Description**


#### **Duplicate voters addresses can be passed to** **attemptVoteForMultiple**


#### **Acknowledged**



[Line: Voting.sol#L294.](https://github.com/lidofinance/aragon-apps/blob/50d9802f6e728388b80b275b7baea5d93b9b6b25/apps/voting/contracts/Voting.sol#L294)
It is possible to pass the same voter address multiple times and vote on their behalf. This doesn't lead to double vote
accounting, but will emit multiple **CastVote** events for the same address which might complicate off-chain logic.

#### **Recommendation**


We recommend considering this edge case in off-chain logic.

#### **Client's comments**


Acknowledged. The off-chain logic will consider duplicated **CastVote** events.

#### **INFORMATIONAL-06 Inconsistency in Voting.canVote() function Acknowledged** **Description**


[Line: Voting.sol#L400](https://github.com/lidofinance/aragon-apps/blob/50d9802f6e728388b80b275b7baea5d93b9b6b25/apps/voting/contracts/Voting.sol#L400)
In the comments section, there is a notice that the **Voting.canVote()** function tells if voters can participate in the main or
objection phase. But the comment for the return result says that this function returns if the voter can participate only in the
main phase.


/**

  - @notice Tells whether `_voter` can participate in the main or objection phase of the vote #`_voteId`
...

  - @return True if the given voter can participate in the main phase of a certain vote

  -   both directly and indirectly by a delegate voting for them, false otherwise
*/


Also function **Voting.canVote()** doesn't consider all the conditions when the vote is in the objection phase. During the
objection phase, users can only vote against it.

#### **Recommendation**


We recommend solving inconsistency in the comments and introducing an additional parameter - **bool _supports** - to cover
all the cases of the vote during the main and objection phases.


function canVote(uint256 _voteId, address _voter, bool _supports) external view voteExists(_voteId) returns (bool) {


Vote storage vote_ = votes[_voteId];
VotePhase votePhase = _getVotePhase(vote_);
uint256 votingPower = token.balanceOfAt(_voter, vote_.snapshotBlock);


return _isValidPhaseToVote(votePhase, _supports) && votingPower > 0
}

#### **Client's comments**


Acknowledged. It was decided not to update the function interface for backward compatibility.



**7**


**0**


