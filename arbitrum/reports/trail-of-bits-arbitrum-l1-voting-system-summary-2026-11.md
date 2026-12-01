# **Offchain Labs L1 Voting System**

### Security Assessment (Summary Report)

**November 12, 2026**


_Prepared for:_ ​

**Harry Kalodner, Steven Goldfeder, and Ed Felten​**

Offchain Labs


_Prepared by:_ **Simone Monica and Jaime Iglesias**


​
Trail of Bits​ ​ ​
**PUBLIC​** **​**


## Table of Contents

**Table of Contents​** **1**

**Project Summary​** **2**

**Project Targets​** **3**

**Executive Summary​** **4**

**Summary of Findings​** **5**

**Detailed Findings​** **6**

1. VotingTokenMirror does not implement getPastTotalSupply​ 6

2. Proven zero quorum inputs prevent proposal snapshot locking​ 8

3. L1 voting contracts exceed deployment size limits​ 10

**A. Vulnerability Categories​** **11**

**B. Fix Review Results​** **13**

**C. Fix Review Status Categories​** **14**

**About Trail of Bits​** **15**

**Notices and Remarks​** **16**


​
Trail of Bits​ 1​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


## Project Summary

#### Contact Information

The following project manager was associated with this project:


**Mary O’Brien**, Project Manager
[mary.obrien@trailofbits.com](mailto:mary.obrien@trailofbits.com)


The following engineering director was associated with this project:


**Benjamin Samuels**, Engineering Director, Blockchain
benjamin.samuels@trailofbits.com


The following consultants were associated with this project:


​ **Simone Monica**, Consultant​ **Jaime Iglesias**, Consultant
​ simone.monica@trailofbits.com​ jaime.iglesias@trailofbits.com

#### Project Timeline

The significant events and milestones of the project are listed below.


**<u>Date​</u>** **<u>Event</u>**


**October 7, 2026​** Delivery of report draft


**November 12, 2026​** Delivery of final summary report


​
Trail of Bits​ 2​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


## Project Targets

The engagement involved reviewing and testing the following target.


L1 Voting

Repository ​ [https://github.com/OffchainLabs/governance-private-henry](https://github.com/OffchainLabs/governance-private-henry)


Version ​ [596cd010fb16b5c0cf6c2dacb1872751920e2175 (PR #9)](https://github.com/OffchainLabs/governance-private-henry/pull/9)


Type ​ Solidity


Platform ​ EVM


​
Trail of Bits​ 3​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


## Executive Summary

#### Engagement Overview

Offchain Labs engaged Trail of Bits to review the security of the L1 Voting system.


The L1 Voting system allows the DAO to vote on proposals entirely on Ethereum. This can
be used as a last resort in certain cases; for example, smart contracts may have bugs that
block members from executing actions, leading to a dead security council and dead L2
governance.


A team of two consultants conducted the review from August 24 to August 28, 2026, for a
total of two engineer-weeks of effort. With full access to source code and documentation,
we performed static and dynamic testing of the target, using automated and manual
processes.

#### Observations and Impact

The main objective of the review was to establish whether the system works as intended.
We reviewed the codebase for edge cases, missing functionality, and general security
concerns related to the design and implementation of the L1 Voting system.


The review identified one low-severity issue and two informational issues.

#### Recommendations

●​ **Remediate the findings disclosed in this report.** These findings should be
addressed through direct fixes or broader refactoring efforts.


​
Trail of Bits​ 4​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


## Summary of Findings

The table below summarizes the findings of the review, including details on type and
severity.


**ID** **Title** **Type** **Severity**



1 VotingTokenMirror does not implement
getPastTotalSupply


2 Proven zero quorum inputs prevent proposal
snapshot locking



Undefined
Behavior


Undefined
Behavior



**Informational**


**Low**



3 L1 voting contracts exceed deployment size limits Configuration **Informational**


​
Trail of Bits​ 5​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


## Detailed Findings

1. VotingTokenMirror does not implement getPastTotalSupply


Severity: **Informational** Difficulty: **High**


Type: Undefined Behavior Finding ID: TOB-L1VOTE-1


Target: src/L2ArbitrumGovernor.sol


Description
The L1 governor’s getPastCirculatingSupply function always reverts because its
configured token, VotingTokenMirror, does not implement getPastTotalSupply.
Historical quorum queries that use this getter also revert.


The governor inherits getPastCirculatingSupply, which calls the token’s total-supply
getter before subtracting excluded votes:


function getPastCirculatingSupply(uint256 blockNumber) public view virtual returns
(uint256) {
return token.getPastTotalSupply(blockNumber)   - _getExcludeVotes(blockNumber);
}

_Figure 1.1: The circulating-supply getter calls a method absent from the mirror._
_(governance-private-henry/src/L2ArbitrumGovernor.sol#L212-L214)_


The deployment factory assigns the mirror as the governor’s token. The mirror implements
voting-power and total-delegation getters, but has neither a total-supply getter nor a
fallback to handle the call.


<mark>if</mark> <mark>(blockNumber</mark> <mark><</mark> <mark>dvpQuorumStartBlock())</mark> {
return (getPastCirculatingSupply(blockNumber)   - quorumNumerator(blockNumber))
/ quorumDenominator();
}

_Figure 1.2: Historical quorum queries reach the unsupported getter._
_(governance-private-henry/src/L2ArbitrumGovernor.sol#L245-L248)_


Integrations cannot retrieve these values, although normal L1 proposal voting remains
unaffected since this only affects blocks preceding dvpQuorum.


Recommendations
Short term, explicitly reject unsupported supply and quorum queries.


​
Trail of Bits​ 6​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


Long term, test inherited governor calls against the mirror’s interface.


​
Trail of Bits​ 7​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


2. Proven zero quorum inputs prevent proposal snapshot locking


Severity: **Low** Difficulty: **High**


Type: Undefined Behavior Finding ID: TOB-L1VOTE-2


Target: src/l1-voting/L2StateMirror.sol


Description
L2StateMirror accepts proofs of zero total delegation or voting power, but its getters
reject zero as unproven. This prevents the governor from locking a proposal snapshot
when either required quorum input is zero, blocking voting.


The proof functions store the checkpoint value without a separate record of proof
completion. A checkpoint with zero voting power can have a valid inclusion proof because
its packed storage word also contains a nonzero fromBlock. Decoding removes
fromBlock and returns the voting value.


function _proveLastItemInCheckpointsArray(
bytes32 storageRoot,
uint256 checkpointArrSlot,
bytes[] memory checkpointLenStorageProof,
bytes[] memory lastCheckpointStorageProof
) private view returns (uint256) {
// ...
// right shift to drop the fromBlock, leaving the checkpoint value
return lastCheckpoint >> 32;
}

_Figure 2.1: Checkpoint decoding in_
_[governance-private-henry/src/l1-voting/L2StateMirror.sol#L353-L368](https://github.com/OffchainLabs/governance-private-henry/blob/596cd010fb16b5c0cf6c2dacb1872751920e2175/src/l1-voting/L2StateMirror.sol#L353-L368)_


getTotalDelegationAt then rejects that proven zero value as if no proof had been
submitted (figure 2.2). Zero total delegation is valid: the L2 token clamps its delegation
estimate to zero when an update would make it negative.


function getTotalDelegationAt(uint256 blockNumber) external view returns (uint256) {
uint256 _totalDelegation =
snapshotOf[getAssertionHashAt(blockNumber)].totalDelegation;
if (_totalDelegation == 0) {
revert TotalDelegationNotProven();
}
return _totalDelegation;
}


​
Trail of Bits​ 8​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


_Figure 2.2: The total-delegation getter rejects zero with TotalDelegationNotProven._
_[(governance-private-henry/src/l1-voting/L2StateMirror.sol#L382-L388)](https://github.com/OffchainLabs/governance-private-henry/blob/596cd010fb16b5c0cf6c2dacb1872751920e2175/src/l1-voting/L2StateMirror.sol#L382-L388)_


getVotesAt applies the same check to an account’s voting power, so it also rejects a
proven zero value.


function getVotesAt(address l2Account, uint256 blockNumber) external view returns
(uint256) {
uint256 votes = snapshotOf[getAssertionHashAt(blockNumber)].votesOf[l2Account];
if (votes == 0) {
revert VotesNotProven();
}
return votes;
}

_Figure 2.3: The account voting-power getter rejects zero with VotesNotProven._
_[(governance-private-henry/src/l1-voting/L2StateMirror.sol#L392-L398)](https://github.com/OffchainLabs/governance-private-henry/blob/596cd010fb16b5c0cf6c2dacb1872751920e2175/src/l1-voting/L2StateMirror.sol#L392-L398)_


Before locking a snapshot, lockProposalSnapshot calls quorum. This call fails if total
delegation is zero, or if total delegation is positive and EXCLUDE_ADDRESS has zero voting
power. The proposal cannot receive votes until someone locks a snapshot against an
assertion with usable inputs. That must happen before expiration; otherwise, if the original
snapshot refers to the affected assertion, quorum evaluation in state() also reverts and
leaves the proposal unresolved.


Recommendations
Short term, distinguish proven zero values from missing proofs, this can be achieved by
storing proven voting data (both total delegation and voting power) and only decoding it if
the proof exists.

Long term, when designing a system, ensure there are no ambiguities.


​
Trail of Bits​ 9​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


3. L1 voting contracts exceed deployment size limits


Severity: **Informational** Difficulty: **High**


Type: Configuration Finding ID: TOB-L1VOTE-3


Target: across codebase


Description
The default build produces a governor and deployment factory that exceed EIP-170 and
EIP-3860 size limits. Enabling via_ir fixes the governor’s runtime size, but the factory
remains too large to deploy.


Sizes below use Solidity 0.8.16 with optimization enabled and 10,000 runs. Factory initcode
includes the constructor argument.


Shell ‎

forge build scripts/l1-voting/DeployL1Voting.s.sol --sizes --offline
forge build scripts/l1-voting/DeployL1Voting.s.sol --sizes --offline --via-ir


**Artifact** **Default build** **via_ir = true** **Deployment limit**


Governor runtime 26,336 bytes 23,335 bytes 24,576 bytes



Factory creation
bytecode



66,280 bytes 60,708 bytes 


[Note that with EIP-7954 the size limits should be increased but not sure if you intend to](https://eips.ethereum.org/EIPS/eip-7954)
deploy before that time


Recommendations
Short term, enable via_ir in Foundry and Hardhat, and deploy implementations
[separately to reduce factory initcode. Alternatively, wait for EIP-7954 which is targeted for](https://eips.ethereum.org/EIPS/eip-7954)
[Glamsterdam.](https://blog.ethereum.org/2026/09/17/glamsterdam-testnet-announcement#glamsterdam-specifications)


Long term, check deployment sizes in CI against the target network’s limits.


​
Trail of Bits​ 10​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


## A. Vulnerability Categories

The following tables describe the vulnerability categories, severity levels, and difficulty
levels used in this document.


**Vulnerability Categories**


**Category** **Description**


**Access Controls** Insufficient authorization or assessment of rights


**Auditing and Logging** Insufficient auditing of actions or logging of problems


**Authentication** Improper identification of users


**Configuration** Misconfigured servers, devices, or software components


**Cryptography** A breach of system confidentiality or integrity


**Data Exposure** Exposure of sensitive information


**Data Validation** Improper reliance on the structure or values of data


**Denial of Service** A system failure with an availability impact


**Error Reporting** Insecure or insufficient reporting of error conditions


**Patching** Use of an outdated software package or library


**Session Management** Improper identification of authenticated users


**Testing** Insufficient test methodology or test coverage


**Timing** Race conditions or other order-of-operations flaws


**Undefined Behavior** Undefined behavior triggered within the system


​
Trail of Bits​ 11​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


**Severity Levels**


**Severity** **Description**


**Informational** The issue does not pose an immediate risk but is relevant to security best
practices.


**Undetermined** The extent of the risk was not determined during this engagement.


**Low** The risk is small or is not one the client has indicated is important.


**Medium** User information is at risk; exploitation could pose reputational, legal, or
moderate financial risks.


**High** The flaw could affect numerous users and have serious reputational, legal,
or financial implications.


**Difficulty Levels**


**Difficulty** **Description**


**Not Applicable** This issue is of informational severity and does not pose an immediate risk,
so difficulty does not apply.


**Undetermined** The difficulty of exploitation was not determined during this engagement.


**Low** The flaw is well known; public tools for its exploitation exist or can be
scripted.


**Medium** An attacker must write an exploit or will need in-depth knowledge of the
system.


**High** An attacker must have privileged access to the system, may need to know
complex technical details, or must discover other weaknesses to exploit this
issue.


​
Trail of Bits​ 12​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


## B. Fix Review Results

When undertaking a fix review, Trail of Bits reviews the fixes implemented for issues
identified in the original report. This work involves a review of specific areas of the source
code and system configuration, not a comprehensive analysis of the system.


On September 9, 2026, Trail of Bits reviewed the fixes and mitigations implemented by the
Offchain Labs team for the issues identified in this report. We reviewed each fix to
determine its effectiveness in resolving the associated issue.


In summary, Offchain Labs has resolved all three issues described in this report.


For additional information, please see the Detailed Fix Review Results below.


**ID** **Title** **Severity** **Status**



1 VotingTokenMirror does not implement
getPastTotalSupply


2 Proven zero quorum inputs prevent proposal
snapshot locking



**Informational** **Resolved**


**Low** **Resolved**



3 L1 voting contracts exceed deployment size limits **Informational** **Resolved**

#### Detailed Fix Review Results

**TOB-L1VOTE-1:** VotingTokenMirror does not implement getPastTotalSupply
Resolved. The issue has been acknowledged as a limitation, and code comments have been
added highlighting the behavior.


**TOB-L1VOTE-2:** Proven zero quorum inputs prevent proposal snapshot locking
Resolved. The code now explicitly differentiates unproven voting from zero voting value.


**TOB-L1VOTE-3:** L1 voting contracts exceed deployment size limits
[Resolved. The Offchain Labs team indicated that they will wait for EIP-7954 support.](https://eips.ethereum.org/EIPS/eip-7954)


​
Trail of Bits​ 13​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


## C. Fix Review Status Categories

The following table describes the statuses used to indicate whether an issue has been
sufficiently addressed.


**Fix Status**


**Status** **Description**


**Undetermined** The status of the issue was not determined during this engagement.


**Unresolved** The issue persists and has not been resolved.


**Partially Resolved** The issue persists but has been partially resolved.


**Resolved** The issue has been sufficiently resolved.


​
Trail of Bits​ 14​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


## About Trail of Bits

Founded in 2012 and headquartered in New York, Trail of Bits provides technical security
assessment and advisory services to some of the world’s most targeted organizations. We
combine high-end security research with a real-world attacker mentality to reduce risk and
fortify code. With 100+ employees around the globe, we’ve helped secure critical software
elements that support billions of end users, including Kubernetes and the Linux kernel.


[We maintain an exhaustive list of publications at https://github.com/trailofbits/publications,](https://github.com/trailofbits/publications)
with links to papers, presentations, public audit reports, and podcast appearances.


In recent years, Trail of Bits consultants have showcased cutting-edge research through
presentations at CanSecWest, HCSS, Devcon, Empire Hacking, GrrCon, LangSec, NorthSec,
the O’Reilly Security Conference, PyCon, REcon, Security BSides, and SummerCon.


We specialize in software testing and code review assessments, supporting client
organizations in the technology, defense, blockchain, and finance industries, as well as
government entities. Notable clients include HashiCorp, Google, Microsoft, Western Digital,
Uniswap, Solana, Ethereum Foundation, Linux Foundation, and Zoom.


[To keep up with our latest news and announcements, please follow @trailofbits on X or](https://x.com/trailofbits)
[LinkedIn and explore our public repositories at https://github.com/trailofbits. To engage us](https://www.linkedin.com/company/trail-of-bits)
[directly, visit our “Contact” page at https://www.trailofbits.com/contact or email us at](https://www.trailofbits.com/contact)
[info@trailofbits.com.](mailto:info@trailofbits.com)


**Trail of Bits, Inc.** ​
228 Park Ave S #80688
New York, NY 10003
https://www.trailofbits.com​
[info@trailofbits.com](mailto:info@trailofbits.com)


​
Trail of Bits​ 15​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


## Notices and Remarks

#### Copyright and Distribution

© 2026 by Trail of Bits, Inc.


All rights reserved. Trail of Bits hereby asserts its right to be identified as the creator of this
report in the United Kingdom.


Trail of Bits considers this report public information; it is licensed to Offchain Labs under
the terms of the project statement of work and has been made public at Offchain Labs’
request. Material within this report may not be reproduced or distributed in part or in
whole without Trail of Bits’ express written permission.


[The sole canonical source for Trail of Bits publications is the Trail of Bits Publications page.](https://github.com/trailofbits/publications)
Reports accessed through sources other than that page may have been modified and
should not be considered authentic.

#### Test Coverage Disclaimer

Trail of Bits performed all activities associated with this project in accordance with a
statement of work and an agreed-upon project plan.


Security assessment projects are time-boxed and often rely on information provided by a
client, its affiliates, or its partners. As a result, the findings documented in this report
should not be considered a comprehensive list of security issues, flaws, or defects in the
target system or codebase.


Trail of Bits uses automated testing techniques to rapidly test software controls and
security properties. These techniques augment our manual security review work, but each
has its limitations. For example, a tool may not generate a random edge case that violates a
property or may not fully complete its analysis during the allotted time. A project's time and
resource constraints also limit their use.


​
Trail of Bits​ 16​ Offchain Labs L1 Voting System​
**PUBLIC​** **​** Security Assessment


