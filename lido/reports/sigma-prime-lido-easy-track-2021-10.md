## Lido Finance

# **Easy Track**

## **Smart Contract Security Review**

### _Version: 2.0_

**October, 2021**


### **Contents**

**Introduction** **2**
Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
Document Structure . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
Overview . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2


**Security Assessment Summary** **3**
Findings Summary . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3


**Detailed Findings** **4**


**Summary of Findings** **5**
DOS via Uninitialized `EasyTrack` Implementation Contract . . . . . . . . . . . . . . . . . . . . . . . 6
LDO Holder DOS Potential . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8
Motion Creators Can Block Creation of Other Motions . . . . . . . . . . . . . . . . . . . . . . . . . 10
Sub-Optimal Reentrancy Protections . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11
Objections Allowed After Voting Duration Elapsed . . . . . . . . . . . . . . . . . . . . . . . . . . . 12
`EVMScriptPermissions` Gas Efficiency Considerations . . . . . . . . . . . . . . . . . . . . . . . . . 13
EasyTrack Gas Saving Considerations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15
Testing Findings And Suggestions . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17
Miscellaneous Findings . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


**A** **Vulnerability Severity Classification** **23**


1


<u>Easy Track</u> <u>Introduction</u>

### **Introduction**


Sigma Prime was commercially engaged to perform a time-boxed security review of the Easy Track smart contracts. The review focused solely on the security aspects of the Solidity implementation of the contract, though
general recommendations and informational comments are also provided.


**Disclaimer**


Sigma Prime makes all effort but holds no responsibility for the findings of this security review. Sigma Prime does
not provide any guarantees relating to the function of the smart contract. Sigma Prime makes no judgements
on, or provides any security review, regarding the underlying business model or the individuals involved in the
project.


**Document Structure**


The first section provides an overview of the functionality of the EasyTrack smart contracts contained within
the scope of the security review. A summary followed by a detailed review of the discovered vulnerabilities is
then given which assigns each vulnerability a severity rating (see Vulnerability Severity Classification), an _open/-_
_closed/resolved_ status and a recommendation. Additionally, findings which do not have direct security implications (but are potentially of interest) are marked as _informational_ .


The appendix provides additional documentation, including the severity matrix used to classify vulnerabilities
within the EasyTrack smart contracts.


**Overview**


Lido is a staking solution for ETH 2.0 built to solve illiquidity, immovability and accessibility by making staked
ETH liquid and allowing for participation with any amount of ETH to improve security of the Ethereum network.


Lido DAO governance currently relies on the Aragon voting model, in which proposals are approved or rejected
via direct governance voting. Lido looks to introduce a complimentary voting model that is efficient for decisions
only affecting small groups of Lido DAO members.


EasyTrack is a voting model where a motion is considered to have passed if the minimum objections
threshold hasn’t been exceeded [within the configured time frame]. With EasyTrack motions there’s
no need to vote “pro”, token holders only have to vote “contra” if they have objections. There is
also no requirement to ask the broader DAO community to vote on proposals that spark no debate,
making it easier to manage. [1]


Page | 2


<u>Easy Track</u> <u>Security Assessment Summary</u>

### **Security Assessment Summary**


[This review was conducted on the files hosted on the EasyTrack repository and were assessed at commit bc0904c.](https://github.com/lidofinance/easy-track)


[Retesting activities targeted commit d7c0b24.](https://github.com/lidofinance/easy-track/tree/d7c0b24776c5d6c673236ac70a15c6d1c17d2520)


_Note: the OpenZeppelin libraries and dependencies were excluded from the scope of this assessment._


The manual code review section of the report, focused on identifying any and all issues/vulnerabilities associated with the business logic implementation of the contracts. Specifically, their internal interactions, intended
functionality and correct implementation with respect to the underlying functionality of the Ethereum Virtual
Machine (for example, verifying correct storage/memory layout). Additionally, the manual review process focused on all known Solidity anti-patterns and attack vectors. These include, but are not limited to, the following
vectors: re-entrancy, front-running, integer overflow/underflow and correct visibility specifiers. For a more thorough, but non-exhaustive list of examined vectors, see [2, 3].


To support this review, the testing team used the following automated testing tools:


 - Mythril: `[https://github.com/ConsenSys/mythril](https://github.com/ConsenSys/mythril)`


 - Slither: `[https://github.com/trailofbits/slither](https://github.com/trailofbits/slither)`


 - Surya: `[https://github.com/ConsenSys/surya](https://github.com/ConsenSys/surya)`


Output for these automated tools is available upon request.


**Findings Summary**


The testing team identified a total of 9 issues during this assessment. Categorized by their severity:


 - High: 1 issue.


 - Low: 3 issues.


 - Informational: 5 issues.


Page | 3


<u>Easy Track</u> <u>Detailed Findings</u>

### **Detailed Findings**


This section provides a detailed description of the vulnerabilities identified within the EasyTrack smart contracts.
Each vulnerability has a severity classification which is determined from the likelihood and impact of each issue
by the matrix given in the Appendix: Vulnerability Severity Classification.


A number of additional properties of the contracts, including gas optimisations, are also described in this section
and are labelled as “informational”.


Each vulnerability is also assigned a **status** :


 - **_Open:_** the issue has not been addressed by the project team.


 - **_Resolved:_** the issue was acknowledged by the project team and updates to the affected contract(s) have
been made to mitigate the related risk.


 - **_Closed:_** the issue was acknowledged by the project team but no further actions have been taken.


Page | 4


# **Summary of Findings**

### **ID Description Severity Status**

LET-01 DOS via Uninitialized `EasyTrack` Implementation Contract **High** **Resolved**


LET-02 LDO Holder DOS Potential **Low** **Resolved**


LET-03 Motion Creators Can Block Creation of Other Motions **Low** **Resolved**


LET-04 Sub-Optimal Reentrancy Protections **Low** **Resolved**


LET-05 Objections Allowed After Voting Duration Elapsed **Informational** **Closed**


LET-06 `EVMScriptPermissions` Gas Efficiency Considerations **Informational** **Closed**


LET-07 EasyTrack Gas Saving Considerations **Informational** **Resolved**


LET-08 Testing Findings And Suggestions **Informational** **Resolved**


LET-09 Miscellaneous Findings **Informational** **Resolved**


5


<u>Easy Track</u> <u>Detailed Findings</u>


**LET-01** DOS via Uninitialized `EasyTrack` Implementation Contract


Asset `EasyTrack.sol`


Status **Resolved:** See Resolution


Rating Severity: High Impact: Medium Likelihood: High


**Description**


The <mark>`EasyTrack`</mark> implementation contract is left uninitialized during deployment, allowing an attacker to execute


`__EasyTrackStorage_init()` to take control of the underlying implementation contract and exploit a vulnerability in the OpenZeppelin upgrade mechanism to destroy the implementation and render the Easy Track system
unusable.


It is considered best-practice to initalize the implementation, but it can often be left uninitialized without issue.
While an attacker could then initialize the implementation, changes to the implementation’s storage have no
effect on the proxy contract’s state.


In this case, however, the OpenZeppelin <mark>`UUPSUpgradeable`</mark> contract contains a vulnerability that enables the

<mark>`DEFAULT_ADMIN_ROLE`</mark> to destroy the contract via <mark>`selfdestruct()`</mark> <mark>.</mark> <sup>1</sup> When exploited on the underlying implementation, an attacker who initalized the contract to assume the <mark>`DEFAULT_ADMIN_ROLE`</mark> can then destroy it
to render the proxy contract unusable.


Given the publicly announced advisory, this exploit can be readily identified by a reasonably skilled attacker. As
such, this issue has been deemed exploitable with a fairly high likelihood (provided it is not mitigated).


While an exploit would render the current EasyTrack system unusable, this would not halt the functioning of
the Lido protocol as a whole. To recover, the Lido ecosystem could continue to operate as it does currently
(via Aragon DAO voting) and deploy a fresh Easy Track system with the implementation properly initialized and
exploit resolved. Although not critical, this attack would likely cause reasonable disruption and incur costs in
needing to re-deploy the system.


**Recommendations**


Ensure `__EasyTrackStorage_init()` has been called on any existing deployments of the <mark>`EasyTrack`</mark> contract.


[Upgrade OpenZeppelin to v4.3.2 or later. While this is sufficient to protect against the current vulnerability, it is](https://github.com/OpenZeppelin/openzeppelin-contracts/releases/tag/v4.3.2)
preferable to disable functionality on the underlying implementation to prevent this class of issues.


Ensure the EasyTrack implementation contract is initialized during deployment. Preferable is to add a constructor
that executes `__EasyTrackStorage_init()`, so the implementation is deployed and initialized in the same
transaction. This protects against any risk of an attacker front-running the initialize should the deployment
script deploy and execute in separate transactions.


A suitable constructor could be added to <mark>`EasyTrackStorage`</mark> as follows:


1Relevant OpenZeppelin advisory: `[https://forum.openzeppelin.com/t/security-advisory-initialize-uups-implementation-contracts/](https://forum.openzeppelin.com/t/security-advisory-initialize-uups-implementation-contracts/15301)`
`[15301](https://forum.openzeppelin.com/t/security-advisory-initialize-uups-implementation-contracts/15301)` .


Page | 6


<u>Easy Track</u> <u>Detailed Findings</u>

```
constructor () {
   __EasyTrackStorage_init ( address (0), address (0));
}

```

Though this could reasonably be added to <mark>`EasyTrack`</mark> <mark>,</mark> keeping it in the same contract as top-level initializer
leave less room for error.


**Resolution**


[In PR #7, the Lido development team entirely removed the upgradability functionality from](https://github.com/lidofinance/easy-track/commit/6393f37c57e6eab20dd8497ac3bfe2909947a313) <mark>`EasyTrack`</mark> <mark>.</mark> That is,

the <mark>`EasyTrack`</mark> contract is no longer derived from <mark>`UUPSUpgradeable`</mark> and will be deployed and used directly

(rather than as the implementation for a <mark>`ContractProxy`</mark> ).


This removes any vulnerabilities associated with the feature, resolving this issue.


Future upgrades will involve deployment of a new version of the <mark>`EasyTrack`</mark> contract, with the Lido DAO voting
to replace the old one.


Functionality has been introduced to the <mark>`EVMScriptExecutor`</mark> to allow the Lido DAO to change the address of

the <mark>`EasyTrack`</mark> contract approved to execute scripts.


**Resolution Details**


The testing team note some interesting details arising from the implemented resolution that have no bearing
with regards to the correctness or validity of the resolution:


 - The new upgrade process involves some complications and increased gas costs. The replacement contract
will need to have all relevant storage changes made prior to being proposed to the DAO as a replacement
(such as the <mark>`AccessControl`</mark> roles, factory permissions).


 - There is no potential for bugs involved with inconsistent storage layouts across upgrades.


 - Although upgrades are more gas expensive, normal use of the <mark>`EasyTrack`</mark> contract should involve less
gas (as EasyTrack function calls no longer involve the layer of indirection provided by passing through a

<mark>`ContractProxy`</mark> <mark>)</mark> .


Page | 7


<u>Easy Track</u> <u>Detailed Findings</u>


**LET-02** LDO Holder DOS Potential


Asset `EasyTrack.sol` & `MotionSettings.sol`


Status **Resolved:** See Resolution


Rating Severity: Low Impact: Low Likelihood: Medium


**Description**


Holders of the LDO governance token may submit objections to proposed motions, which block the motion once
a suitable threshold of objections have been reached. If this threshold is configured too low, a single malicious
entity may block operation of the EasyTrack system by objecting to every proposed motion.


The likelihood of such an attack is primarily dependent on associated crypto-economic incentives, the distribution of LDO governance tokens, and the threshold required to object. As disrupting EasyTrack may devalue LDO,
an attack would likely incur significant cost – both in gas fees to submit the objections, and costs to accumulate
sufficient LDO.


In terms of impact, any DOS of the EasyTrack is limited in severity. While the <mark>`EasyTrack`</mark> system can be subject
to denial-of-service, it can always be overridden by the Aragon voting DAO. The DAO can directly execute scripts
on <mark>`EVMScriptExecutor`</mark> to bypass any blockage, and may increase the <mark>`objectionsThreshold`</mark> (within limit) or
punish a malicious minority via other means. As such, this DOS can only delay motions and increase their cost,
not block them entirely.


Note that too high an <mark>`objectionsThreshold`</mark> can limit EasyTrack’s safety properties with regards to protections
against malicious motions. A careful balance is important.


Also consider whether any motions are more urgent or time-critical, allowing the attacker to cause more significant disruption to the Lido ecosystem by introducing delays.


**Recommendations**


If not yet carefully evaluated, consider how feasible it is for a single malicious entity to acquire an <mark>`objectionsThreshold`</mark>
proportion of the total LDO balance.


Consider whether <mark>`MAX_OBJECTIONS_THRESHOLD`</mark> should be increased past 5%, to account for future potential LDO distributions. Any increase in the <mark>`objectionsThreshold`</mark> may need an associated increase in the

<mark>`motionDuration`</mark> <mark>,</mark> to provide a suitable voting window for objections from good-natured LDO holders (accounting for network congestion and potential for limited miner censorship).


It would be beneficial to include any relevant analysis in associated documentation.


Page | 8


<u>Easy Track</u> <u>Detailed Findings</u>


**Resolution**


The Lido development team have explained the careful reasoning behind a <mark>`MAX_OBJECTIONS_THRESHOLD`</mark> of 5%,
stating that:


_"With LDO total supply of_ 1 000 000 000 _,_ 5% _is_ 50 000 000 _tokens._ _Costs to obtain such amount of LDO_
_by_ _one_ _malicious_ _entity_ _would_ _potentially_ _outweigh_ _destructive_ _impact_ _on_ _the_ _project._ _But,_ _even_ _if_ _that_
_happens, we can update our implementation of EasyTrack (redeploy it) with a larger threshold limit."_


The testing team note that the existing price history of LDO enables a more accurate <mark>`objectionsThreshold`</mark>
configuration than if EasyTrack had been introduced in the initial deployment (while the LDO valuation was
relatively uncertain).


Page | 9


<u>Easy Track</u> <u>Detailed Findings</u>


**LET-03** Motion Creators Can Block Creation of Other Motions


Asset `EasyTrack.sol`


Status **Resolved:** See Resolution


Rating Severity: Low Impact: Low Likelihood: Low


**Description**


The <mark>`EasyTrack`</mark> contract enforces a global limit to the number of currently active motions. Once reached, no
new motions can be created. If a malicious actor is able to create new motions, they can flood the contract with
motions to fill up this list and effectively halt the operation of <mark>`EasyTrack`</mark> .


The likelihood of any associated attack is fairly low. The current factories correctly restrict authorized creators to
a small number of <mark>`trustedCaller`</mark> and node operator accounts, with the <mark>`trustedCaller`</mark> accounts expected
to be multisigs controlled by a small committee. These should all be highly trusted and well-known entities, so
it is unlikely that any of them are malicious.


In the event that one of these accounts is compromised by a malicious entity, the severity of this attack is also
limited. While the <mark>`EasyTrack`</mark> system can be subject to denial-of-service, it can always be overridden by the

Aragon voting DAO. The DAO can directly execute scripts on <mark>`EVMScriptExecutor`</mark> to bypass any blockage, and
can replace the factory which authorizes the malicious account (via

`EVMScriptFactoriesRegistry.removeEVMScriptFactory()` ). <sup>2</sup>


As such, the testing team deems the associated severity to be _Low_ .


**Recommendations**


Be conscious about these risks when adding new factories, and otherwise authorizing new entities to create
motions. Ensure that any updates continue to prevent unauthenticated attackers from creating motions.


Consider introducing clear, visible documentation to highlight this for any future maintainers and relevant stakeholders; both in the NatSpec comments for `EVMScriptFactoriesRegistry.addEVMScriptFactory()` and in
external documentation like the project README or specification.


One could also consider enforcing a separate motion limit per factory, but this is likely not worth the increased
gas costs.


**Resolution**


[Relevant documentation has been introduced as part of PR #6.](https://github.com/lidofinance/easy-track/commit/bc15d5792316e758042d5387e9088a1355757e6d) In particular, the README contains documentation describing appropriate guidelines and best practices for those creating a new EVMScript factory, and an
appropriate warning was added to the NatSpec for `EVMScriptFactoriesRegistry.addEVMScriptFactory()` .


2Not to mention any other controls the DAO may have to act directly on the relevant contracts like the finance contract.


Page | 10


<u>Easy Track</u> <u>Detailed Findings</u>


**LET-04** Sub-Optimal Reentrancy Protections


Asset `EasyTrack.sol`


Status **Resolved:** See Resolution


Rating Severity: Low Impact: Low Likelihood: Low


**Description**


The functions <mark>`createMotion()`</mark> and <mark>`enactMotion()`</mark> are sub-optimal with regards to resilience against reentrancy attacks. They have no check to prevent reentrancy (e.g. a <mark>`noReentrancy`</mark> modifier based on a storage
[flag) and do not properly apply the Checks-Effects-Interactions pattern.](https://docs.soliditylang.org/en/v0.8.7/security-considerations.html#use-the-checks-effects-interactions-pattern)


The external contracts accessed are relatively trustworthy <mark>(</mark> <mark>`EVMScriptExecutor`</mark> <mark>,</mark> and the factory) and no impactful exploits were identified. A clearly malicious factory is not part of a reasonable threat model, as these
are approved by the DAO. However, it is more feasible to consider a scenario in which the DAO is tricked into
accepting an obfuscated or vulnerable factory.


**Recommendations**


Restructure <mark>`createMotion()`</mark> and <mark>`enactMotion()`</mark> to better follow the checks-effects-interactions pattern.


In <mark>`enactMotion()`</mark> <mark>,</mark> execute <mark>`_deleteMotion()`</mark> and emit <mark>`MotionEnacted()`</mark> before making any external contract calls.


In <mark>`createMotion()`</mark> <mark>,</mark> increment <mark>`lastMotionId`</mark> and save as much of the <mark>`Motion`</mark> struct to storage as possible
before executing `_createEVMScript()` (it should be possible to store all but <mark>`evmScriptHash`</mark> prior).


Alternatively, these functions could be protected via a <mark>`noReentrancy`</mark> modifier, but this is likely not worth the
additional storage costs.


**Resolution**


[This has been fixed in PR #8.](https://github.com/lidofinance/easy-track/commit/1358fdcf1992cf797075f925c52f42663ebdbf2d)


Page | 11


<u>Easy Track</u> <u>Detailed Findings</u>


**LET-05** Objections Allowed After Voting Duration Elapsed


Asset `EasyTrack.sol`


Status **Closed:** See Resolution


Rating Informational


**Description**


LDO holders can submit a “late” objection to a motion, where its duration has already elapsed (provided the
motion has not yet been enacted and deleted).


This may introduce some risk of front-running abuse, where a malicious whale slightly wastes the enacting account’s gas by waiting for the <mark>`enactMotion`</mark> <mark>(</mark> ) transaction to be released before front-running an objection sufficient to reach the threshold.


**Recommendations**


Consider requiring that `objectToMotion()` can only succeed for open motions whose voting duration has yet


to elapse (the opposite of the check in <mark>`enactMotion()`</mark> at line [ **`104`** ]).


**Resolution**


The Lido team have acknowledged the issue and deemed there to be sufficient risk mitigation without code
changes.


Any exploit would require the attacker to control a similar amount of LDO as for LET-02, and also pay higher gas
fees to reliably front-run the enacting account.


If abused, the Lido DAO can increase the objections threshold such that the attack becomes increasingly economically infeasible (if it were not already).


The Lido team also point out that the existing functionality is useful in scenarios where the motion can no longer
be enacted successfully (e.g. due to some conflicting state change). Here, the smaller threshold of LDO holders
can clean up (delete) the outstanding motion without resorting to an expensive Aragon DAO vote.


The testing team also note that the gas costs alone expended to continually execute this attack would likely
greatly outweigh any impact on the entity enacting motions (not to mention the large LDO prerequisite).


Page | 12


<u>Easy Track</u> <u>Detailed Findings</u>


**LET-06** `EVMScriptPermissions` Gas Efficiency Considerations


`contracts/EVMScriptFactoriesRegistry.sol` &
Asset
```
       contracts/libraries/EVMScriptPermissions.sol

```

Status **Closed:** See Resolution


Rating Informational


**Description**


The current implementation of factory permissions introduces efficiency and complexity tradeoffs that may be
undesirable, depending on the usual number of scripts associated with each factory, and the expected number
of calls in associated scripts.


Each EVMScript Factory registered with the EasyTrack system has an associated set of permissions restricting
which contract functions (“methods”) may be called in their scripts. These are represented in the form of a series
of `(bytes20` `address,` `bytes4` `function_selector)` tuples, concatenated into a <mark>`bytes`</mark> value. <sup>3</sup>


Note that, for the purposes of EasyTrack, an EVMScript is simply a series of external contract calls.


The current implementation is most problematic with regards to gas efficiency when a factory has a large permissions set, associated scripts involve many calls, and the associated motions are enacted regularly.


Consider the following points regarding the current implementation:


1. Permissions lookup via <mark>`_hasPermission()`</mark> occurs in _O_ ( _n_ ) time and gas (where _n_ = number of permissions
associated with that factory).


2. To validate a script containing _m_ calls via `canExecuteEVMScript()` will take _O_ ( _n × m_ ) time and gas.


3. The entire set of permissions is always loaded from storage, even if the relevant permission is the first one
in the list.


The current implementation appears to prioritize storage space efficiency, which is most pronounced when the
permission set contains only one permission tuple (the entire <mark>`bytes`</mark> value can be packed into a single storage
slot <sup>4</sup> ), or many tuples (it is only for values with 4 or more tuples does the space packing become more efficient
than the more simply encoded `bytes24[]` <sup>5</sup> )


The current implementation may be often reasonable, as storage access costs can usually heavily outweigh other
execution costs. However, ensure these other scenarios are considered:


**A large permission set and large script:**


For a large script with distinct calls, we can expect that the entire permission set would need to be loaded
from storage (so we can assume all permissions are available via <mark>`bytes`</mark> <mark>`memory`</mark> or `bytes24[]` `memory` ). If gas
efficiency were a significant concern, an implementation could improve lookup from _O_ ( _n_ ) by relying on ordering
of permissions to perform a binary search in _O_ (log _n_ ). However, because Solidity includes no “builtin” <mark>`memory`</mark>


[3Equivalent to a packed encoding of](https://docs.soliditylang.org/en/v0.8.7/abi-spec.html#non-standard-packed-mode) `bytes20,` `bytes4,` `[bytes20,` `bytes4,` `...]` .

4The encoded permissions uses 24 bytes, which is short enough to be stored together with the array length. See `[https://docs.](https://docs.soliditylang.org/en/v0.8.7/internals/layout_in_storage.html#bytes-and-string)`
`[soliditylang.org/en/v0.8.7/internals/layout_in_storage.html#bytes-and-string](https://docs.soliditylang.org/en/v0.8.7/internals/layout_in_storage.html#bytes-and-string)` .

5An encoded `bytes` representation with 4 tuples can be stored in the same space as a `bytes24[]` of length 3: 4 _×_ `tuple_length` =
4 _×_ 24 = 96 = 3 _×_ 32. So, for permissions with 2-3 entries, the storage used is equivalent.


Page | 13


<u>Easy Track</u> <u>Detailed Findings</u>


collections with better than _O_ ( _n_ ) lookup, this would involve more complicated and potentially error-prone logic
that would be less efficient for small permissions sets.


**A large permission set and a small script:**
(Or also a larger script containing only repeated calls to the same method.)


Loading the entire permissions set into memory can dominate in this case, particularly if regularly executed.
A more efficient implementation here could involve mappings such that only a single <mark>`SLOAD`</mark> is involved (e.g.

<mark>`address`</mark> <mark>`=>`</mark> <mark>`bytes`</mark> instead of the tuple, with the <mark>`bytes`</mark> containing concatenated <mark>`bytes4`</mark> function selectors).


**Permission sets usually containing 2-3 tuples and not often used:**


Here, gas is less of a concern, and it may be worth considering a more gas expensive but simple solution that
avoids the technical complexity and risk potential associated with the low level assembly needed to handle the
permissions decoding.


**Recommendations**


Ensure that the comments are understood and acknowledged, and consider implementing any relevant suggestions as appropriate for the expected use-case.


Also take into account the costs associated with needing to deploy an updated implementation, if this use-case
changes drastically.


**Resolution**


The Lido team have acknowledged this and confirmed that the tradeoffs described where carefully considered
for the current <mark>`EVMScriptPermissions`</mark> implementation, which is intentionally designed to minimize gas use
for the current factory implementations.


Each of these initial factories only require a single permission entry and the resulting EVMScripts only contain a
small number of function calls.


Should the frequently executed scripts change such that the existing the library implementation is inefficient, it
can be updated (replaced) as needed.


Page | 14


<u>Easy Track</u> <u>Detailed Findings</u>


**LET-07** EasyTrack Gas Saving Considerations


Asset `EasyTrack.sol`


Status **Resolved:** See Resolution


Rating Informational


**Description**


This section details findings relating to gas savings or optimizations which do not have direct security implications:


1. There is on-chain reason for <mark>`objectionsAmountPct`</mark> to be saved to storage (it’s recalculated each time,
and the stored value is never used)


Though it may be useful to off-chain users via <mark>`getMotion`</mark> <mark>.</mark> Consider removing it from the <mark>`Motion`</mark> struct
to save on storage gas fees.


2. It is possible to make large storage cost savings by storing the majority of the Motion struct on-chain as
a hash only. While <mark>`objectionsAmount`</mark> changes regularly, so should be stored on-chain, the remaining
fields are immutable (not changing for the life of the motion) and could feasibly be condensed into a hash.


These values would need to be passed as parameters during relevant function calls, and compared against
the stored hash to verify them.


While this would save on gas, it may be a problematic user experience for those now needing knowledge
of the historical state in order to object. Data availability issues may also be a consideration.


A middle ground could also be considered, where some values are stored on-chain for improved data availability and user-experience, but others are kept only in the hash.


3. It is unnecessary to create the EVM script during <mark>`enactMotion()`</mark> <mark>.</mark> It may be preferable and cheaper to
pass the entire script as a parameter and validate it against the stored hash.


Note that an external call to the factory may still be needed if it’s possible for the creator to _no longer_ be
authorized by the factory (where it was allowed to create a script at the time of <mark>`createMotion()`</mark> but not
later).


4. It would be more gas efficient to avoid checking the permissions for an EVM script in <mark>`enactMotion()`</mark>,
and instead simply checking the script against the stored hash (a hash collision should be infeasible).


There would be some complications, however, in safely handling factories that have been removed (or
removed and re-added with different permissions) since the motion was created. This may be possible by
storing with each factory the timestamp or block number when it was added (or its permissions had last
changed).


5. Depending on how gas-expensive `totalSupplyAt(snapshotBlock)` is, it may be desirable to cache this
in storage.


A negative is that the entity saving it to the cache would incur higher gas costs (either the proposer in

<mark>`createMotion()`</mark> or the first objector).


Saving it during <mark>`createMotion()`</mark> also incurs extra gas costs in the common, “happy” scenario in which
no objections are raised.


Page | 15


<u>Easy Track</u> <u>Detailed Findings</u>


**Recommendations**


Ensure that the comments are understood and acknowledged, and consider implementing the suggestions above.


**Resolution**


[The above comments have been considered and relevant fixes were introduced in PR #6.](https://github.com/lidofinance/easy-track/commit/bc15d5792316e758042d5387e9088a1355757e6d)


The Lido team have addressed these comments as follows:


1. The <mark>`objectionsAmountPct`</mark> is no longer saved to storage in the <mark>`Motion`</mark> struct.


2. This involves large changes to the existing UI, and is inconvenient from a UX perspective. The team will
consider relevant changes in more detail in subsequent upgrades.


3. It is important that a factory can validate the script at the point of execution/enactment (as well as when
created), to account for state changes such that the script is no longer valid.


As an example, “a motion to increase the node operator staking limit might become non-executable if the
node operator who created it was removed from the node operators registry after the creation of the
motion.”


The suggestion, to pass the EVMScript as a parameter, greatly complicates this validation (and likely makes
it infeasible, such that no gas is saved).


4. This has been considered, and the increased logical complexity was deemed to outweigh the potential gas
savings.


The testing team concurs that a simple implementation is less likely to contain bugs and more easily understood by third parties.


5. The development team intends designed EasyTrack to be used by common, non-controversial proposals
which, in the usual “happy” scenario, should have no objections.


As such, they prioritize the gas efficiency of motion creation over objection. Similarly, making the first
objection more expensive than subsequent ones may introduce minor but undesirable incentives.


Page | 16


<u>Easy Track</u> <u>Detailed Findings</u>


**LET-08** Testing Findings And Suggestions


Asset `tests/*`


Status **Resolved:** See Resolution


Rating Informational


**Description**


This section details findings relating to the test implementation, using the brownie framework, which do not
have direct security implications.


Also refer to additions and modifications to the tests provided to the development team alongside this report.


1. **Missed edge cases/coverage:** The following useful test cases were identified that are not currently covered:


   - Cases for <mark>`EVMScriptPermissions`</mark> with valid and invalid EVM Script inputs of different lengths. In

particular, for <mark>`isValidPermissions`</mark> tests, a valid <mark>`permissions`</mark> list containing more than 1 per
mission, invalid <mark>`permissions`</mark> longer than 1 permission but shorter than 2, and <mark>`permissions`</mark> lists
containing duplicate entries (to be explicit duplicate entries should be treated as valid or not).


   - The tests currently don’t exercise the <mark>`ContractProxy`</mark> by default. Arguably, the default tests and

fixtures implemented in the <mark>`conftest.py`</mark> should mimic the real-world deployment. While unit tests

against the underlying <mark>`EasyTrack`</mark> contract are reasonable, the vast majority of tests use interact

directly with the <mark>`EasyTrack`</mark> contract, with only a few specific tests using the <mark>`ContractProxy`</mark> . An

alternative option would be to have 2 different test directories, with the <mark>`conftest.py`</mark> for “unit”

test using mocks for contracts not in focus, and the “integration” <mark>`conftest.py`</mark> providing contract
fixtures mimicking the intended deployment.


2. **Test isolation & EVM Snapshots:**


The tests fail to make use of the powerful and developer–friendly brownie isolation fixtures, greatly limiting
performance, and increasing the risk of tests affecting other tests’ results and validity.


In order to prevent tests from affecting each other, most fixtures in the current test implementation are
“function scoped” (meaning they execute at the start of every test function), so new contracts are redeployed at the start of every test function. This greatly increases execution time, and it’s still prone to
developer error (e.g. with account balances needing to be manually reset before each test).


The brownie isolation fixtures provide a developer–friendly means to snapshot and rollback the underlying
test EVM between test functions and modules. <sup>6</sup> This makes it possible for slow contract deployments (and
other setup) to only be done once per test module, and developers can be confident that tests are properly
[isolated from each other. Similarly, this makes it safe for tests to be run in parallel with pytest-xdist, allowing](https://github.com/pytest-dev/pytest-xdist)
execution time to be greatly reduced.


The performance limitations can also encourage less exhaustive tests, sub-optimal test style (in which a
several independent checks are made in a single test), and can otherwise hinder the development workflow.


3. **Opportunities to use pytest fixtures that return constants instead of global variables:**


6Explained in more detail: `[https://eth-brownie.readthedocs.io/en/stable/tests-pytest-intro.html#isolation-fixtures](https://eth-brownie.readthedocs.io/en/stable/tests-pytest-intro.html#isolation-fixtures)` . A
detailed example at `./tests/sigp-easy-track/tests/isolation_example/` was provided to the development team alongside this report.


Page | 17


<u>Easy Track</u> <u>Detailed Findings</u>


For example, in <mark>`test_evm_script_permissions.py`</mark> the <mark>`VALID_PERMISSIONS`</mark> global variable can be replaced with a fixture that returns a valid permission.


The more powerful fixtures can then be parameterized to return one of several values, immediately covering more edge cases wherever used, or overridden at different levels to modify initial test state without
needing to redefine a whole hierarchy of fixtures. <sup>7</sup>


4. **Tests making multiple checks that should be separated:**


The testing team notes that it is preferred practice that test functions check only one conceptual “action”.
While this check may involve multiple <mark>`assert`</mark> statements, they should all be about the same action (e.g.
that both a transaction’s return value and emitted logs are as expected).


The current test functions will often make multiple independent asserts within a single test, which should
preferably be split into separate test functions. For example, `test_is_valid_permissions()`, it makes


3 independent calls to `EVMScriptPermissions.isValidPermissions()` with different inputs. If the first
<mark>`assert`</mark> fails, the later checks are not evaluated; so it is not clear from the test results whether whether 1
or 3 things are wrong with the <mark>`isValidPermissions()`</mark> <mark>.</mark>


It is likely that this was done for performance reasons (to avoid the slow setup between tests) but the EVM
snapshots (discussed in item 2) can avoid this problem.


Test parameterization can make it easy to implement separate tests with various inputs without rewriting
the code.


5. **Tests asserting the order in which inputs are validated:**


Several tests were identified that, likely unintentionally, make assumptions about the order in which the
contracts verify input. This can be an internal implementation detail that, if modified, would cause these
tests to fail unnecessarily.


For example, in `test_add_evm_script_factory_called_without_permissions()`, there is more than

one thing wrong with the input (empty <mark>`permissions`</mark>, and an invalid sender). The test then asserts
that an error relating to the invalid sender is returned, when it could easily be one relating to the invalid

<mark>`permissions`</mark> <mark>.</mark> Unless intentional and the order of these requirements is important, it is usually preferable
to provide invalid input where only 1 thing is wrong with it.


6. At <mark>`test_evm_script_permissions.py:62`</mark> <mark>,</mark> the input to <mark>`isValidPermissions()`</mark> (shown below) is likely
a different value than intended.

```
   assert not evm_script_permissions_wrapper.isValidPermissions(
     b"11223344556677889911"
   )

```

When passed to the contract, the value <mark>`b"11223344556677889911"`</mark> is actually 20 bytes long and equivalent to the solidity <mark>`bytes`</mark> value <mark>`hex"3131323233333434353536363737383839393131"`</mark> (the ASCII/Uni
code encoding of the numbers <mark>`112...`</mark> <mark>)</mark>, not the 10 byte <mark>`hex"11223344556677889911"`</mark> . It appears that
the string value <mark>`"0x11223344556677889911"`</mark> is actually the intended input. <sup>8</sup>


In this case, the test is still ok because either the input is invalid but this misunderstanding could lead to
bugs elsewhere. Confirm whether this is intended and adjust accordingly.


7. The imports in the brownie <mark>`conftest.py`</mark> at lines [ **`5-21`** ] are unnecessary, as all brownie <mark>`ContractContainer`</mark>
instances are available as pytest fixtures.


Instead, these can be listed as fixture dependencies in any fixtures that require them.


7Refer to the modified `test_evm_script_permissions.py` provided alongside this report, and the relevant pytest documentation: `[https://docs.pytest.org/en/latest/how-to/fixtures.html#parametrizing-fixtures](https://docs.pytest.org/en/latest/how-to/fixtures.html#parametrizing-fixtures)` and `[https://docs.pytest.org/en/](https://docs.pytest.org/en/latest/how-to/fixtures.html#overriding-fixtures-on-various-levels)`
`[latest/how-to/fixtures.html#overriding-fixtures-on-various-levels](https://docs.pytest.org/en/latest/how-to/fixtures.html#overriding-fixtures-on-various-levels)` .

8This is converted by brownie to the equivalent python byte value `b"\x11\x22\x33\x44\x55\x66\x77\x88\x99\x11"`


Page | 18


<u>Easy Track</u> <u>Detailed Findings</u>


8. A nitpick at `utils/evm_script.py:21-22` . The current code (shown below) works with <mark>`int256`</mark> because

the input to <mark>`encode_single`</mark> is always positive:

```
   length = eth_abi.encode_single("int256", len (calldata_bytes) // 2). hex ()
   result += addr_bytes + length[56:] + calldata_bytes

```

but is more clearly written using <mark>`uint32`</mark> <mark>:</mark>

```
   length = eth_abi.encode_single("uint32", len (calldata_bytes) // 2). hex ()
   result += addr_bytes + length + calldata_bytes

```

This more clearly reflects the CallsScript encoding. <sup>9</sup>


9. The brownie report exclusion settings can be more easily and reliably configured in <mark>`brownie-config.yaml`</mark>

via the <mark>`exclude_paths`</mark> field (shown below), rather than needing to manually add all test contract names

to the <mark>`exclude_contracts`</mark> field.

```
   exclude_paths:
   - contracts/test/**/*

```

**Recommendations**


Ensure that the comments are understood and acknowledged, and consider implementing the suggestions above.


**Resolution**


[This has been addressed (primarily in PR #9) as follows:](https://github.com/lidofinance/easy-track/commit/a909025a2c859aadf4c72957876290ec927a2c07)


1.  - [ee5835d — More tests cases added.](https://github.com/lidofinance/easy-track/pull/9/commits/ee5835d955ff565b642f47cbbba636bd7f9139f1)


   - [96479e8 —](https://github.com/lidofinance/easy-track/commit/96479e8a08260b62b93597882bb06536858366ba) <mark>`ContractProxy`</mark> removed (see LET-01), so no need for tests.


2. [adc4473 — resolved, using isolation fixtures and improved fixture scoping.](https://github.com/lidofinance/easy-track/pull/9/commits/adc447348b6d805101eebb91ab9cf4c9e1b78990)


3. Used where relevant and more convenient than global variables.


4. [ee5835d — Tests split up and parameterization used.](https://github.com/lidofinance/easy-track/pull/9/commits/ee5835d955ff565b642f47cbbba636bd7f9139f1)


5. [ee5835d.](https://github.com/lidofinance/easy-track/pull/9/commits/ee5835d955ff565b642f47cbbba636bd7f9139f1)


6. [d7c0b24.](https://github.com/lidofinance/easy-track/commit/d7c0b24776c5d6c673236ac70a15c6d1c17d2520)


7. [adc4473.](https://github.com/lidofinance/easy-track/pull/6/commits/adc447348b6d805101eebb91ab9cf4c9e1b78990)


8. [ee5835d.](https://github.com/lidofinance/easy-track/pull/9/commits/ee5835d955ff565b642f47cbbba636bd7f9139f1)


9. [ee5835d.](https://github.com/lidofinance/easy-track/pull/9/commits/ee5835d955ff565b642f47cbbba636bd7f9139f1)


[9Defined at AragonOS CallsScript.sol.](https://github.com/aragon/aragonOS/blob/b5c0a98be5e404bb252e88efc65123c2db650839/contracts/evmscript/executors/CallsScript.sol#L25-L26)


Page | 19


<u>Easy Track</u> <u>Detailed Findings</u>


**LET-09** Miscellaneous Findings


Asset `contracts/*`


Status **Resolved:** See Resolution


Rating Informational


**Description**


This section details miscellaneous findings discovered by the testing team that do not have direct security implications:


1. Although the specification <mark>(</mark> <mark>`specification.md`</mark> <mark>)</mark> discusses upgradability, it makes no direct mention of the

<mark>`ContractProxy`</mark> ERC1967 proxy.


2. **Minor Gas Optimizations:**


   - In <mark>`BytesUtils.sol`</mark> the <mark>`div`</mark> can be replaced with the more gas-efficient <mark>`shr`</mark> instruction (and an
appropriately adjusted value), though the real-world gas savings would be minimal unless used in bulk.


   - Duplicate entries in a permissions list are allowed by `EVMScriptFactoriesRegistry.addEVMScriptFactory()`,
allowing unnecessary gas costs when processing associated scripts.
This is noted purely to ensure awareness. Any deduplication is likely not worth the additional gas
costs, particularly as the entity proposing new factories to the DAO is likely also involved in enacting
associated motions.


3. **List of Typos:**


   - At <mark>`RewardProgramsRegistry.sol:86`</mark>, <mark>`_gerRewardProgramIndex`</mark> should be <mark>`_getRewardProgramIndex`</mark> <mark>.</mark>


   - In `utils/evm_script.py`, the function <mark>`encode_call_script`</mark> is more appropriately named <mark>`encode_calls_scrip`</mark>

(to reflect the <mark>`CallsScript.sol`</mark> naming).


   - At <mark>`AddRewardProgram.sol:65`</mark> <mark>,</mark> the NatSpec comment for `decodeEVMScriptCallData()` is incomplete (shown below):

```
      /// @param _evmScriptCallData Encoded tuple: (address _rewardProgram )

```

According to the spec <sup>10</sup> and code, this should be `(address` `_rewardProgram,` `string` `memory` `_title)`


   - The <mark>`EvmScriptExecutor.sol`</mark> file should be renamed to <mark>`EVMScriptExecutor.sol`</mark> to match the
capitalization of its contained contract.


4. **Comment on EasyTrackStorage state variable ordering:** Note that the current organization of state variables within <mark>`EasyTrackStorage`</mark> is unsustainable with future upgrades.


Although it is more legible to organize into different sections, this will break down if more state variables are
added (because these need to be added to the bottom to retain a consistent storage layout). For example,
a new variable relating to “motion setting” must be put at the bottom, not in the “motion setting” section.


5. **Constructor validation and sanity checks:**


[10See spec.](https://github.com/lidofinance/easy-track/blob/bc0904c57c27ddadef058a641eb6fbe311a2f3e2/specification.md#function-decodeevmscriptcalldatabytes-_evmscriptcalldata-external-returns-address-_rewardprogram-string-memory-_title)


Page | 20


<u>Easy Track</u> <u>Detailed Findings</u>


   - There is no validation of <mark>`trustedCaller`</mark> <mark>`!=`</mark> <mark>`0`</mark> <mark>.</mark> Consider modifying the <mark>`TrustedCaller`</mark> constructor to include this check.


   - Consider validating the `EVMScriptExecutor.constructor()` arguments <mark>`_callsScript`</mark> <mark>,</mark> <mark>`_easyTrack`</mark>,

<mark>`_voting`</mark> to check that they aren’t zero or are a contract.


6. **Small, Nitpick Naming Suggestions:**


   - The <mark>`EVMScriptExecutor`</mark> name could be slightly misleading. Although descriptive, the name could
be misunderstood to suggest it implements the AragonOS [IEVMScriptExecutor](https://github.com/aragon/aragonOS/blob/v4.0.0/contracts/evmscript/IEVMScriptExecutor.sol) interface, which it
does not.
Consider renaming it to something like <mark>`EasyTrackScriptExecutor`</mark> to help distinguish this.


   - Consider adjusting the variable names in <mark>`RewardProgramsRegistry`</mark> to highlight that the expected

<mark>`TrustedCaller`</mark> account is the <mark>`EVMScriptExecutor`</mark> instance (rather than an EOA like for the other

contracts). For example, renaming the <mark>`_trustedCaller`</mark> constructor parameter to <mark>`_trustedScriptExecutor`</mark>
would be more descriptive for readers.


   - In `EVMScriptPermissions._getNextMethodId()`, the <mark>`uint32`</mark> <mark>`methodId`</mark> local variable name is con
fusing and clashes with the understanding that the function returns a <mark>`bytes24`</mark> <mark>`methodId`</mark> <mark>.</mark>


Consider renaming this to something like <mark>`functionSelector`</mark> <mark>,</mark> to highlight that it is the function selector and not the whole <mark>`methodId`</mark> <mark>.</mark>


   - At <mark>`EVMScriptPermissions.sol:35`</mark> <mark>,</mark> the use of the <mark>`PERMISSIONS_LENGTH`</mark> constant is somewhat
incorrect.
While the value of 24 is correct, the code is traversing along the evmscript, not the permissions. In
this case, the length (24) is meant to represent the size of an <mark>`address`</mark> <mark>`+`</mark> <mark>`bytes4`</mark> <mark>`calldata_size`</mark> <mark>,</mark>

not a permission consisting of <mark>`address`</mark> <mark>`+`</mark> <mark>`selector`</mark> <mark>.</mark>
Consider using a different constant name here, that is more descriptive for the context.


   - The <mark>`EVMScriptPermissions`</mark> contract contains a lot of “magic numbers”.


Consider replacing these numbers with more descriptively named constants, to better describe how
calls scripts are encoded.


7. It may be desirable to add an extra `createEVMScript()` overload to <mark>`EVMScriptCreator`</mark> that allows
multiple calls to different methods. That is, one with a signature like the following:

```
    function createEVMScript (
      address _to,
      bytes4 [] _methodIds,
      bytes [] memory _evmScriptCallData
    ) internal pure returns ( bytes memory _evmScript ) {

```

This can save needing to deploy a modified library should a later script factory wants to execute more than
one different function.


**Recommendations**


Ensure that the comments are understood and acknowledged, and consider implementing the suggestions above.


Page | 21


<u>Easy Track</u> <u>Detailed Findings</u>


**Resolution**


[This has been addressed (primarily in PR #6) as follows:](https://github.com/lidofinance/easy-track/commit/bc15d5792316e758042d5387e9088a1355757e6d)


1. [96479e8 —](https://github.com/lidofinance/easy-track/commit/96479e8a08260b62b93597882bb06536858366ba) <mark>`ContractProxy`</mark> removed (see LET-01), so no need for inclusion in the specification.


2.  - [1c1e140](https://github.com/lidofinance/easy-track/pull/6/commits/1c1e14095714b09bc48db125070e338a06e27ea2)


   - New factories with duplicate permissions entries could be rejected by the voting DAO, like it should
for the addition of a malicious factory.


3. [Relevant fixes in a37531f & 39d635d.](https://github.com/lidofinance/easy-track/pull/6/commits/a37531f9da625f010a785c7047b3cc24658b819f)


4. With <mark>`EasyTrack`</mark> no longer upgradable, the <mark>`EasyTrackStorage`</mark> contract has been removed and storage
ordering is no longer relevant.


5. [Resolved in 4ef4b5a & aee9b60](https://github.com/lidofinance/easy-track/pull/6/commits/4ef4b5a6cff0c9eee3585d35fae935e321bfda06)


6.  - [Magic numbers and relevant naming suggestions resolved in e8a0826.](https://github.com/lidofinance/easy-track/pull/6/commits/e0de33ffa1948e6e21b86f2f1e7fb3744aaafad9)


   - The naming of <mark>`EVMScriptExecutor`</mark> will be retained. It has been chosen to highlight that EasyTrack
uses the same format as the Aragon CallsScript. Renaming would involve significant changes across
the project with minimal, if any, benefit.


   - <mark>`RewardProgramsRegistry`</mark> now inherits <mark>`AccessControl`</mark> instead of <mark>`TrustedCaller`</mark> .


7. [0d57936 — additional](https://github.com/lidofinance/easy-track/pull/6/commits/0d579368744e68d1ba65c3cd77bcd3c157b6f338) `createEVMScript()` overloads allowing the creation of scripts involving multiple
calls to different functions in a contract, and multiple calls to different functions in different contracts.


Page | 22


<u>Easy Track</u> <u>Vulnerability Severity Classification</u>

### **Appendix A Vulnerability Severity Classification**


This security review classifies vulnerabilities based on their potential impact and likelihood of occurance. The
total severity of a vulnerability is derived from these two metrics based on the following matrix.


High Medium High Critical


Medium Low Medium High


Low Low Low Medium


Low Medium High


**Likelihood**


Table 1: Severity Matrix - How the severity of a vulnerability is given based on the _impact_ and the _likelihood_ of a
vulnerability.

### **References**


[1] Bogdan Kovtun and Gregory Stepanov. Easy Track Specification. Website, 2021, Available: `[https://github.](https://github.com/lidofinance/easy-track/blob/master/specification.md)`

`[com/lidofinance/easy-track/blob/master/specification.md](https://github.com/lidofinance/easy-track/blob/master/specification.md)` . [Accessed September, 2021].


[2] Sigma Prime. Solidity Security. Blog, 2018, Available: `[https://blog.sigmaprime.io/solidity-security.](https://blog.sigmaprime.io/solidity-security.html)`

`[html](https://blog.sigmaprime.io/solidity-security.html)` . [Accessed 2018].


[3] NCC Group. DASP - Top 10. Website, 2018, Available: `[http://www.dasp.co/](http://www.dasp.co/)` . [Accessed 2018].


Page | 23


