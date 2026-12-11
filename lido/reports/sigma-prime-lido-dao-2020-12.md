## P￿P E￿￿￿￿￿￿L￿￿

# **Lido Finance Security Assessment**

### _Version: ￿.￿_

**December, ￿￿￿￿**


### **Contents**

**Introduction** **2**
Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
Document Structure . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
Overview . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2


**Security Assessment Summary** **3**


**Detailed Findings** **5**


**Summary of Findings** **6**
Node Operator Rewards Unevenly Leaked . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7
Possible Market Manipulation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9
Outdated <mark>`dc4bc`</mark> Dependencies and Forks . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11
Inconsistent QR and Decoding in dc4bc . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13
DKG Susceptible to Rogue Key Attack . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15
Stopped Validators Do Not Contribute Towards the Operator’s Staking Limit . . . . . . . . . . . . 16
Insufficient Protection for Uninitialized Contracts . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18
Oracle Reporting Delays Can Unfairly Impact Less Sophisticated Users . . . . . . . . . . . . . . . . 20
Biased Node Operator Assignment . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22
Unnecessary Truncation When Calculating Fees . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24
Accidental Submissions Can Lock ETH . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27
Suboptimal Scrypt Parameterization for DC4BC Encryption Key . . . . . . . . . . . . . . . . . . . . 28
Storage Layout Makes Upgrades Difficult . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29
Insecure <mark>`BytesLib`</mark> Dependency . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31
Submit Always Returns Zero . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32
Potential Gas Saving Optimisation in <mark>`Memutils.memcpy`</mark> . . . . . . . . . . . . . . . . . . . . . . . . 33
Miscellaneous Observations on Lido-DAO Codebase . . . . . . . . . . . . . . . . . . . . . . . . . . 34
Miscellaneous Observations on DC4BC Codebase . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


**A** **Vulnerability Severity Classification** **36**


1


<u>Lido Finance Security Assessment</u> <u>Introduction</u>

### **Introduction**


**P2P Economy Limited (P2P.org)** is a staking provider offering users a way of earning rewards by indirectly participating in the consensus logic of various cryptocurrency networks, such as Tezos, Cosmos and Kava, without
having to worry about the overhead and costs associated with maintaining a dedicated staking infrastructure.


With the recent Ethereum 2.0 launch which introduces staking via the Casper FFG consensus mechanism,
P2P.org built **Lido**, a set of protocols and tools, governed by a Decentralised Autonomous Organisation (DePool DAO), to provide a _liquid_ staking service. Users will be able to deposit their Ether into the Lido system and
obtain a tradeable, derivative token (stETH) in return.


Sigma Prime was approached by P2P.org to perform a security assessment of Lido.


**Disclaimer**


Sigma Prime makes all effort but holds no responsibility for the findings of this security review. Sigma Prime does
not provide any guarantees relating to the function of the assessed system. Sigma Prime makes no judgements
on, or provides any security review regarding, the underlying business model or the individuals involved in the
project.


**Document Structure**


The first section provides an overview of the functionality of the Lido platform. A summary followed by a detailed
review of the discovered vulnerabilities is then given, which assigns each vulnerability a severity rating (see
Vulnerability Severity Classification), an _open/closed/resolved_ status and a recommendation. Additionally, findings
which do not have direct security implications (but are potentially of interest) are marked as _informational_ .


The appendix provides additional documentation, including the severity matrix used to classify vulnerabilities
found within the code.


**Overview**


Lido is an eth2 staking platform allowing users to deposit **ETH** into a smart contract, and receive **stETH** in return.
This staking service is governed by a Decentralized Autonomous Organizations, powered by [Aragon,](https://aragon.org/dao) which is
responsible for selecting node operators to be validators on the eth2 network, on behalf of Lido users. The Lido
DAO also accumulates service fees to be spent on future upgrades.


The **dc4bc** ( **D** istributed **C** ustody **for** the **B** eacon **C** hain) project allows trusted network participants (i.e. initial
Lida DAO members) to perform a distributed key generation (DKG) ceremony using threshold signatures.


Page | 2


<u>Lido Finance Security Assessment</u> <u>Security Assessment Summary</u>

### **Security Assessment Summary**


This review initially targeted the following commits:


 - <mark>`lidofinance/lido-dao`</mark> <mark>:</mark> [f51a8bc (Release v0.1.0-rc.1)](https://github.com/lidofinance/lido-dao/commit/f51a8bcbd4a86cae48f6d91716671532652a4ee2)


 - <mark>`lidofinance/dc4bc`</mark> <mark>:</mark> [584b855](https://github.com/lidofinance/dc4bc/commit/584b855ecf94d7b27cf5ba0d26a70c89486d6457)


 - <mark>`dc4bc`</mark> <mark>’</mark> s dependency `corestario/kyber` [: 03e2e68 (Release v1.6.0)](https://github.com/corestario/kyber/commit/03e2e68f73f09e0172a7471752068812674cbe01)


A subsequent review round targeted:


 - <mark>`lidofinance/lido-dao`</mark> <mark>:</mark> [d4171a1 (Release v0.2.0)](https://github.com/lidofinance/lido-dao/tree/v0.2.1-rc.0)


A final review targeted:


 - <mark>`lidofinance/lido-dao`</mark> <mark>:</mark> [ad4b2f6 (Release v0.2.1-rc.0)](https://github.com/lidofinance/lido-dao/commit/ad4b2f634850e46375bf5c8717abf0e49cdce3be)


Retesting activities targeted:


 - <mark>`lidofinance/lido-dao`</mark> <mark>:</mark> [ad4b2f6 (Release v0.2.1-rc.1)](https://github.com/lidofinance/lido-dao/commit/ad4b2f634850e46375bf5c8717abf0e49cdce3be)


 - <mark>`lidofinance/dc4bc`</mark> <mark>:</mark> [1d4f80d (Release 0.1.4)](https://github.com/lidofinance/dc4bc/commit/1d4f80d5902ef47b16dcda8dc02505dcb3fa9f2f)


_Note:_ _some_ _issues_ _raised_ _in_ _this_ _report_ _might_ _only_ _affect_ _specific_ _versions_ _(i.e._ _these_ _issues_ _may_ _have_ _been_ _fixed_ _in_
_subsequent releases)._ _Each issue is labelled with the corresponding version it was identified in._ _Furthermore, Aragon_
_dependencies were excluded from the scope of this review._


This assessment focused on identifying any vulnerabilities associated with the business logic implementation of
the contracts. Specifically, their internal interactions, intended functionality and correct implementation with
respect to the underlying functionality of the Ethereum Virtual Machine (for example, verifying correct storage/memory layout). Additionally, the manual review process focuses on all known Solidity anti-patterns and
attack vectors. These include, but are not limited to, the following vectors: re-entrancy, front-running, integer
overflow/underflow and correct visibility specifiers. For a more thorough, but non-exhaustive list of examined
vectors, see [1, 2].


Page | 3


<u>Lido Finance Security Assessment</u> <u>Security Assessment Summary</u>


[Fuzzing activities leveraging go-fuzz have been performed by the testing team in order to identify panics within](https://github.com/dvyukov/go-fuzz)
the code in scope. <mark>`go-fuzz`</mark> is a coverage-guided tool which explores different code paths by mutating input
to reach as many code paths possible. The aim is to find memory leaks, overflows, index out of bounds or any
other panics.


Specifically, the testing team produced the following fuzzing targets, shared with the development team:


 - <mark>`encodedecodechunk`</mark>

 - <mark>`encodedecodeqr`</mark>


 - <mark>`encodedecodeqrhex`</mark>


 - <mark>`encodedecodeqrhexzxing`</mark>


 - <mark>`encodeqr`</mark>


 - <mark>`fsminstance`</mark>

 - <mark>`pngqr`</mark>


These fuzzing targets have all been shared with the development as a byproduct of this security review. Execution and instrumentation can be done using a <mark>`Makefile`</mark> <mark>,</mark> by simply running <mark>`make`</mark> <mark>`run-fuzz-${TARGET-NAME}`</mark>
(targets list and detailed instructions are available inside the <mark>`Makefile`</mark> <mark>)</mark> .


The testing team identified a total of eighteen (18) issues during this assessment, of which:


 - Five (5) are classified as medium risk,

 - Eight (8) are classified as low risk,

 - Five (5) are classified as informational.


Page | 4


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>

### **Detailed Findings**


This section provides a detailed description of the vulnerabilities identified within the Lido Finance platform.
Each vulnerability has a severity classification which is determined from the likelihood and impact of each issue
by the matrix given in the Appendix: Vulnerability Severity Classification.


A number of additional properties of the code base, including comments not directly related to the security
posture of Lido-Dao or <mark>`dc4bc`</mark> <mark>,</mark> are also described in this section and are labelled as _"informational"_ .


Each vulnerability is also assigned a **status** :


 - **_Open:_** the issue has not been addressed by the project team;

 - **_Resolved:_** the issue was acknowledged by the project team and the affected code as been updated, or
relevant controls implemented, to mitigate the related risk;

 - **_Closed:_** the issue was acknowledged by the project team but no further actions have been taken.


Page | 5


# **Summary of Findings**

### **ID Description Severity Status**

LID-01 Node Operator Rewards Unevenly Leaked **Medium** **Resolved**


LID-02 Possible Market Manipulation **Medium** **Closed**


LID-03 Outdated <mark>`dc4bc`</mark> Dependencies and Forks **Medium** **Resolved**


LID-04 Inconsistent QR and Decoding in dc4bc **Medium** **Resolved**


LID-05 DKG Susceptible to Rogue Key Attack **Medium** **Resolved**


Stopped Validators Do Not Contribute Towards the Operator’s Staking
LID-06 **Low** **Open**
Limit

LID-07 Insufficient Protection for Uninitialized Contracts **Low** **Resolved**


LID-08 Oracle Reporting Delays Can Unfairly Impact Less Sophisticated Users **Low** **Closed**


LID-09 Biased Node Operator Assignment **Low** **Closed**


LID-10 Unnecessary Truncation When Calculating Fees **Low** **Resolved**


LID-11 Accidental Submissions Can Lock ETH **Low** **Resolved**


LID-12 Suboptimal Scrypt Parameterization for DC4BC Encryption Key **Low** **Resolved**


LID-13 Storage Layout Makes Upgrades Difficult **Low** **Closed**


LID-14 Insecure <mark>`BytesLib`</mark> Dependency **Informational** **Closed**


LID-15 Submit Always Returns Zero **Informational** **Resolved**


LID-16 Potential Gas Saving Optimisation in <mark>`Memutils.memcpy`</mark> **Informational** **Resolved**


LID-17 Miscellaneous Observations on Lido-DAO Codebase **Informational** **Closed**


LID-18 Miscellaneous Observations on DC4BC Codebase **Informational** **Closed**


6


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-01** Node Operator Rewards Unevenly Leaked


Asset <mark>`v0.2.1-rc.0`</mark> <mark>:</mark> `contracts/v0.4.24/nos/NodeOperatorRegistry.sol`


Status **Resolved:** See Resolution


Rating Severity: Medium Impact: Low Likelihood: High


**Description**


As updated validator balances are reported to Lido, a portion of the staking rewards are distributed as a fee
to the staking node operators. This is done by transferring the total reward allocated to operators to the

<mark>`NodeOperatorRegistry`</mark> <mark>,</mark> which then distributes it amongst relevant node operators.


This distribution occurs in `NodeOperatorRegistry.distributeRewards()`, where the reward value is divided
amongst all active node operators, proportional to the number of active validators they control. However, this
integer division invariably results in some small remainder that stays with the <mark>`NodeOperatorRegistry`</mark> <mark>.</mark>


Because the current <mark>`distributeRewards()`</mark> implementation only ever dispenses the current reward amount,
as opposed to its total balance, this residual amount will accumulate. The leaked value has an upper bound of _k_
stETH wei per reward period (day), where _k_ is the number of active node operators. In the worst case, where daily
rewards are quite low and there are a large number of staking providers, this can represent a not-insubstantial
proportion of the total reward.


While this has no direct security implications, it represents lost value and may affect the accuracy of analysis of
the economic incentive scheme.


While this leaked stETH can be easily recovered to the vault, or redistributed in subsequent updates to NodeOperatorRegistry or Lido, it is more complicated to fairly distribute amongst node operators based on historical
validator activity.


We also note that this truncation does not evenly affect node operators. Because each will likely have a different
number of active validators, the leaked remainder will also be different (anywhere in the range of [0 _,_ 1) StETH
wei). Provided the regular per-operator reward is well over 1 StETH wei, this is likely acceptable.


**Recommendations**


Consider distributing the <mark>`NodeOperatorRegistry`</mark> <mark>’</mark> s entire StETH balance, rather than

just the recently minted <mark>`mintedFee`</mark> <sup>1</sup> . This could be achieved by passing the result of
`token.balanceOf(` **`address`** `(operatorsRegistry))` to `operatorsRegistry.distributeRewards()` or

otherwise modifying `NodeOperatorRegistry.distributeRewards()` to divide its entire balance.


If the extra <mark>`balanceOf()`</mark> call uses excessive gas, it may be sufficient to do this less often (e.g. once per week).


Also ensure `NodeOperatorRegistry.allowRecoverability()` is modified to disable the stored StETH from
getting “intercepted” to the Vault.

1 <mark>`Lido.sol:625`</mark>


Page | 7


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**Alternative Considerations**


For entirely fair distribution (should even truncation be important), one could calculate a per-validator reward
with a single division **`uint256`** `perValReward` `=` `_totalReward.div(effectiveStakeTotal)` . Then, all node
operators will experience a larger but even truncation to their rewards (which would be included in subsequent
distributions).


You could also consider a round-robin system, where a single node operator receives all the remainder, but this
would be less fair for little benefit.


**Resolution**


This issue has been tracked in Issue #237 and resolved in PR [#236.](https://github.com/lidofinance/lido-dao/commit/0570e324534e107312b87aa10560e083c734ce04) The operator reward distribution is now
reported by <mark>`NodeOperatorRegistry`</mark> to <mark>`Lido`</mark>, which directly distributes the rewards to recipients so no residual

<mark>`stETH`</mark> can accumulate. Operator rewards are first calculated “per validator” before being distributed, such that
each operator experiences an equal per-validator truncation, with the residual <mark>`stETH`</mark> sent to the treasury.


Page | 8


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-02** Possible Market Manipulation


Asset Malicious Node Operators and Lido DAO Members


Status **Closed:** See Resolution


Rating Severity: Medium Impact: High Likelihood: Low


**Description**


**_Note:_** _This review did not focus on any analysis of economic incentives or their viability._ _However, this potential issue_
_was recognised._


While long term economic incentives appear to encourage “good behaviour” from staking node operators and
the DAO governance system, the testing team has identified some potential scenarios where a malicious node
operator or a voting majority of the DAO could harm the platform for short-term gain.


As part of the current trust model, malicious node operators cannot steal funds, but can cause their provided
stake to be slashed. Similarly, the DAO has the ability to vote to upgrade code or increase fees such that all
subsequent rewards are provided to DAO token holders (in the treasury). <sup>2</sup> Although the DAO governers and
node operators cannot directly benefit from this (node operators would quickly get deactivated, and future ETH
submissions could be reduced), these actions can cause the market value of stETH to drop and increase distrust
in the platform.


As stETH is an ERC20-like token, it can potentially be integrated into a wide range of DeFi applications and
platforms. Several markets and derivative products could allow users to “short” stETH, profiting off the fall in
stETH valuation. Because this is an indirect method of profit, it can be difficult to distinguish malicious from
negligent behaviour.


Similarly, shortly before Eth2 withdrawal is introduced as part of Phase 1.5, dumping the stETH price could allow
for cheap purchase of stETH to be burnt and exchanged for ETH.


Declining future prospects (e.g. unrelated indications that participation in Lido will drop or stagnate) may also
encourage this short-term behaviour.


**Recommendations**


Be careful to advise DAO members to carefully consider potential consequences when adding new node operators, adjusting staking limits, or making DAO tokens available for purchase.


In particular, try to evaluate and balance potential gains of a malicious entity against long-term financial incentives, reputational or legal costs, and other collateral.


The potential gains from such behaviour can vary depending on the amount of stETH liquidity available in DeFi
protocols.


Also consider that the effect of a malicious node operator on the market may be exaggerated past their staking
limit. For example, given appropriate publicity, a malicious operator slashing 10 validators may cause similar fear
to one controlling 100.


2For this to occur, a voting majority of the DAO would need to agree on the changes, or delegate the <mark>`MANAGE_FEE`</mark> role.


Page | 9


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**Resolution**


The Lido team acknowledge this issue. The system design is geared to alleviate this risk by encouraging careful
selection of well-known, reputable node operators.


DAO members have incentive to encourage the long-term success of the platform so are expected to carefully
vet any prospective node operators. Thanks to this non-anonymous design, the DAO can effectively enforce
distribution of the staked ETH across diverse node operators, setting limits appropriate to the level of trust.


In contrast, a design that involves explicit collateral and anonymous stakers may have difficulty setting an appropriate collateral amount that protects against indirect abuses.


Page | 10


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-03** Outdated <mark>`dc4bc`</mark> Dependencies and Forks


Asset `dc4bc/go.mod`


Status **Resolved:** See Resolution


Rating Severity: Medium Impact: High Likelihood: Low


**Description**


In its <mark>`go.mod`</mark> file, dc4bc specifies several outdated dependencies and the following replace directive:

```
replace golang.org/x/crypto => github.com/tendermint /crypto v0 .0.0 -20180820045704 -3764759 f34a5

```

This directive replaces all imports of the standard `golang.org/x/crypto` library with the unmaintained

`tendermint/crypto` fork, including in all dependencies <sup>3</sup>


Fortunately, no relevant security vulnerabilities were found that affect code used by dc4bc. <sup>4</sup>


We note that the random seed functionality exposed by the fork is not needed by dc4bc or any dependencies. <sup>5</sup>


Refer to `./tools-output/dc4bc-deps.out` and `./tools-output/kyber-deps.out` provided to the development team in addition to this report.


While cryptography libraries are quite heavily scrutinized and the dc4bc use-case prioritizes backwards compatibility over availability/performance, it is of paramount importance that any security issues in dependencies are
reviewed and acknowledged. The security risk identified here is less about the current dependency versions,
and more the update and security alerting processes in place for dc4bc.

3 `corestario/kyber` uses `x/crypto` in the following files:


**sign/bdn/bdn.go:** "golang.org/x/crypto/blake2s"

**xof/keccak/keccak.go:** "golang.org/x/crypto/sha3"

**share/vss/pedersen/dh.go:** "golang.org/x/crypto/hkdf"

**share/vss/rabin/dh.go:** "golang.org/x/crypto/hkdf"

**xof/blake2xb/blake.go:** "golang.org/x/crypto/blake2b"

**xof/blake2xs/blake.go:** "golang.org/x/crypto/blake2s"

**pairing/bn256/suite_test.go:** "golang.org/x/crypto/bn256"

**encrypt/ecies/ecies.go:** "golang.org/x/crypto/hkdf"


4Refer to `golang.org/x/crypto` security issues since 2018-08-20. We noted some panics in `x/crypto/ssh` but nothing used by
dc4bc:
```
https://github.com/golang/go/issues?page=1&q=label%3ASecurity+is%3Aclosed+crypto
https://www.cvedetails.com/vulnerability-list.php?vendor_id=14185&product_id=0&version_id=0&page=1&hasexp=0&
opdos=0&opec=0&opov=0&opcsrf=0&opgpriv=0&opsqli=0&opxss=0&opdirt=0&opmemc=0&ophttprs=0&opbyp=0&opfileinc=0&
opginf=0&cvssscoremin=0&cvssscoremax=0&year=0&cweid=0&order=1&trc=31&sha=28620af5fce730868aaad8eb6b0b82bc3b861475
```

5Refer to the following to note changes introduced by the fork, and updates since:
```
https://github.com/golang/crypto/compare/master...tendermint:master
https://github.com/tendermint/crypto/compare/3764759f34a542a3aef74d6b02e35be7ab893bba...golang:master

```

Page | 11


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**Recommendations**


Remove the unneeded replace directive for `golang.org/x/crypto` .


Update relevant dependencies, and consider introducing monitoring to alert for vulnerabilities in associated
dependencies.


**Resolution**


[This issue was remediated in PR #74, which removed the “replace” directive.](https://github.com/lidofinance/dc4bc/commit/277c0032c56acede5a72fff27dd374cad8cd6dff)


Page | 12


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-04** Inconsistent QR and Decoding in dc4bc


Asset `dc4bc/qr/qr.go`


Status **Resolved:** See Resolution


Rating Severity: Medium Impact: High Likelihood: Low


**Description**


During fuzzing of the QR encoding and decoding functionality, the team identified several results where the
encoded message did not match the decoded one.


Some discrepancies were identified in how the QR libraries handled null bytes but, even when hex encoding
prior to passing to the QR, and using alternative libraries, the inconsistencies persisted.


Refer to fuzzing targets and crashes provided to the development team along with this report.


The security risk is less associated with a malicious exploit, and more distributing malformed signatures.


**Recommendations**


As the exact bugs associated with the fuzzing results could not be identified, the testing team recommends the
following:


 - Hex-encode the message prior to encoding in QR, to avoid text encoding inconsistencies and null characters while allowing reasonable compression.

 - Display a secure hash of each QR payload (dechunked) on the hot and airgapped nodes - after the hot node

 - Consider prompting to confirm that these hashes match before proceeding.

 - Investigate fuzzing results and consider alternative QR encoding/decoding libraries if possible.


**Resolution**


[This issue was resolved in PR #83 and PR #90.](https://github.com/lidofinance/dc4bc/commit/4ff0c4777f1ab5a8bc1133cb3ef25067660bca33)

[In PR #83, the intermediate serialization step](https://github.com/lidofinance/dc4bc/commit/4ff0c4777f1ab5a8bc1133cb3ef25067660bca33) <sup>6</sup> [was changed from using gob encoding to JSON. The Golang JSON](https://golang.org/pkg/encoding/gob/)
marshal always outputs valid utf8, <sup>7</sup> so the encoded QR message will never contain null bytes or other values that
can be inconsistently handled. The default JSON marshalling behaviour encodes `[]byte` as a base64 string, <sup>8</sup>

so there is no risk of the <mark>`Chunk.Data`</mark> field being modified in order to coerce the result into valid UTF8.


Because JSON is human readable, this also has the benefit in allowing users to more easily verify that the decoded
message is what they expect.


6This is used to convert from Go structs to a serialized representation that can then be encoded into a QR
7Explained in `[https://golang.org/pkg/encoding/json/#InvalidUTF8Error](https://golang.org/pkg/encoding/json/%23InvalidUTF8Error)`
8 `[https://golang.org/pkg/encoding/json/#Marshal](https://golang.org/pkg/encoding/json/%23Marshal)`


Page | 13


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


Introduced in PR #90, QR images are now read via a standalone browser-app `[https://github.com/](https://github.com/lidofinance/qr-scanner)`
`[lidofinance/qr-scanner](https://github.com/lidofinance/qr-scanner)` [, which uses instascan to scan and decode QR images concatenating the chunks into](https://github.com/schmich/instascan)
the original JSON message that is imported via the airgapped <mark>`"read_operation"`</mark> command.


Page | 14


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-05** DKG Susceptible to Rogue Key Attack


Asset dc4bc DKG procedure


Status **Resolved:** See Resolution


Rating Severity: Medium Impact: High Likelihood: Low


**Description**


The currently implemented Distributed Key Generation (DKG) protocol is susceptible to a rogue key attack such
that, given a poorly chosen threshold parameter _t_, fewer than _t_ malicious participants can collude to gain full
knowledge of the shared secret.


In particular, when the DKG protocol involves _n_ members, of which any _t_ + 1 can recover the distributed key or
sign messages, _n ≠_ _t_ + 1 malicious participants can perform the rogue key attack.

Refer to `[https://blog.sigmaprime.io/dkg-rogue-key.html](https://blog.sigmaprime.io/dkg-rogue-key.html)` for more information.


**Recommendations**


When choosing DKG parameters for generating and distributing the staking withdrawal key, carefully ensure
that min( _t_ + 1 _, n ≠_ _t_ + 1) is above the security threshold for an acceptable number of malicious members.

If a _t_ closer to _n_ is desired, alternative mitigations could involve a “commit-reveal” step during DKG, where all
participants must publish secure hashes of their polynomial before any polynomial is revealed.


**Resolution**


The Lido team have acknowledged this issue and will select an appropriate threshold value for their key generation ceremony, such that this attack is mitigated.


Page | 15


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-06** Stopped Validators Do Not Contribute Towards the Operator’s Staking Limit


Asset <mark>`v0.2.1-rc.0`</mark> <mark>:</mark> <mark>`contracts/v0.4.24/Lido.sol`</mark>


Status **Open**


Rating Severity: Low Impact: Medium Likelihood: Low


**Description**


Lido-DAO Node Operators are registered with a "Staking Limit", which restricts the number of validators that
the Node Operator is allowed to run on behalf of the DAO. While set in <mark>`NodeOperatorRegistry.sol`</mark> <mark>,</mark> this limit

is enforced only in <mark>`Lido.sol`</mark> <mark>:</mark>

500 **<mark>`uint256`</mark>** <mark>`stake`</mark> <mark>`=`</mark> <mark>`entry. usedSigningKeys .sub(entry. stoppedValidators );`</mark>
```
   if (stake + 1 > entry. stakingLimit )
```

502 **<mark>`continue`</mark>** <mark>`;`</mark>
```
                     Lido._ETH2Deposit()

```

As shown, stopped validators (identified via `NodeOperatorRegistry.reportStoppedValidators()` ) do not

contribute to an operator’s <mark>`stakingLimit`</mark> <mark>.</mark> Indeed, a Node Operator who had previously reached the limit
would be immediately eligible to receive an additional validator after one was reported stopped.


Based on the comment at <mark>`NodeOperatorRegistry.sol:51`</mark> and usage, the “stopped validator” status is used to
indicate a slashed or exited validator, as opposed to one that is temporarily offline. Prior to the ability to withdraw
from Eth2 (expected in Phase 1.5 <sup>9</sup> ), there is no sound reason for a staking service to perform a voluntary exit or
get slashed.


While it may be possible to reduce the operator’s staking limit at the same time as reporting the stopped validator,
this may be difficult to do atomically or without the delays associated with an additional DAO vote.


Although node operators are expected to be heavily vetted and trustworthy, a malicious operator could (in
certain circumstances), slash more than its <mark>`stakingLimit`</mark> of validators. Because the current validator allocation
prioritises operators with fewer active validators (see TODO ref), new deposits are more likely allocated to the
malicious operator.


The <mark>`Pausable`</mark> mechanism can provide some protection against this, but requires external intervention and
should be considered a last resort. We would argue that, in these circumstances, a safer default behaviour
would be for the stopped validators to contribute to the operator’s staking limit.


**Recommendations**


Consider allowing stopped validators to count towards an operator’s staking limit (though this will be worth
reconsidering when withdrawals are possible). With this, the <mark>`stakingLimit`</mark> can be interpreted as the total
number of deposits entrusted to the operator.


In the event of an unexpected withdrawal or slashing (indicative of staking operator neglect or malice), the staking
operator can submit an explanation to the DAO and request an increased <mark>`stakingLimit`</mark> <mark>.</mark>


9 `[https://ethereum.org/en/eth2/staking/](https://ethereum.org/en/eth2/staking/)`


Page | 16


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**Resolution**


The Lido team acknowledge this issue and plan to release a fix in a subsequent update (post-deployment).


Page | 17


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-07** Insufficient Protection for Uninitialized Contracts


Asset <mark>`v0.2.1-rc.0`</mark> <mark>:</mark> <mark>`contracts/v0.4.24/Lido.sol`</mark> & <mark>`contracts/v0.4.24/stETH.sol`</mark>


Status **Resolved:** See Resolution


Rating Severity: Low Impact: Low Likelihood: Low


**Description**


Several state changing functions defined in Lido.sol and StETH.sol are not protected by an <mark>`isInitialized`</mark>
modifier. Prior to <mark>`v0.2.0-rc.0`</mark> this was not a problem, as they all performed external function calls that would
revert when uninitialized. As of <mark>`v0.2.0-rc.0`</mark> <mark>,</mark> however, these functions no longer make external calls and can
succeed without error.


Most relevant is <mark>`Lido._submit()`</mark> <mark>,</mark> which is the implementation for the external <mark>`Lido.submit()`</mark> and fallback
functions.


This affects more than non-standard deployments (where it may be possible to interact with an uninitialized
Aragon proxy). Indeed, it should be possible to submit funds without error to a base Lido contract, that was
correctly _petrified_ <sup>10</sup> during deployment. The _petrified_ status is intended to disable any state changing function[ality in the base logic contract (which should be used only as the source of logic per the DelegateProxy pattern).](https://eips.ethereum.org/EIPS/eip-897)
However, the <mark>`Petrifiable`</mark> implementation only disables functions that have an <mark>`isInitialized`</mark> modifier
(including those with an <mark>`auth`</mark> or <mark>`authP`</mark> modifier).


Because <mark>`Lido.transferToVault()`</mark> only allows the recovery of unbuffered ETH, any ETH successfully submitted to the petrified base contract would be lost entirely.


The security risk is deemed low, as this does not appear to be exploitable by a malicious attacker to affect other
users. The primary impact appears that a user can accidentally lock their own funds by submitting to a base Lido
contract. At most, a malicious entity may trick a user into submitting ETH to the base contract, from which it
could not be recovered.


**Recommendations**


Consider adding <mark>`isInitialized`</mark> modifiers to any state changing functions that are not already protected by

<mark>`auth()`</mark> <mark>`authP()`</mark> <mark>.</mark> In particular, the following functions:


 - <mark>`Lido._submit()`</mark> (or the fallback and <mark>`Lido.submit()`</mark> <mark>)</mark>


 - <mark>`StETH._transfer()`</mark>


 - `stETH._approve()`


To protect the StETH functions, this would need to inherit from AragonApp (or <mark>`Initializable`</mark> at the least).
For Lido to compile after StETH inherits from AragonApp, the order of inheritance would need to be changed


10See `[https://hack.aragon.org/docs/aragonos-ref#application-lifecycle-guarantees](https://hack.aragon.org/docs/aragonos-ref%23application-lifecycle-guarantees)`


Page | 18


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


from **<mark>`contract`</mark>** <mark>`Lido`</mark> **<mark>`is`</mark>** <mark>`ILido,`</mark> <mark>`IsContract,`</mark> <mark>`StETH,`</mark> <mark>`AragonApp`</mark>

to **<mark>`contract`</mark>** <mark>`Lido`</mark> **<mark>`is`</mark>** <mark>`ILido,`</mark> <mark>`IsContract,`</mark> <mark>`AragonApp,`</mark> <mark>`StETH`</mark> <mark>.</mark> <sup>11</sup>


Also consider adding the modifier for any externally accessible function that is not **<mark>`view`</mark>** or
**<mark>`pure`</mark>** to protect against unintentional exposure in future updates. For example, although

`Lido._depositBufferedEther()` should revert when not initialized due to an external call to

`NodeOperatorRegistry.assignNextSigningKeys()`, a later update may unintentionally allow this to
succeed, sending buffered ETH to the zero address.


Because these functions already use the <mark>`whenNotStopped`</mark> modifier, an alternative remediation could

be to change the <mark>`Pausable`</mark> definition such that the uninitialized value counts as “Paused” (i.e.
`isStopped()` `==` **`true`** by default). <mark>`Lido.initialize()`</mark> would then include a call to <mark>`_resume()`</mark> <mark>.</mark>


**Resolution**


This issue was remediated in PR [#253,](https://github.com/lidofinance/lido-dao/commit/0d3f8b10cc37958a827c0c8e45f0f2fa2e8aa9e6) which set <mark>`Pausable`</mark> contracts to paused by default
( `isStopped()` `==` **`true`** ). <mark>`Lido`</mark> then resumes during initialization and existing authentication protections
prevent the DAO from resuming the petrified base contract.


11With the existing inheritance order, compilation would fail with an “Linearization of inheritance graph impossible” error. See `[https://](https://docs.soliditylang.org/en/v0.7.4/contracts.html%23multiple-inheritance-and-linearization)`
`[docs.soliditylang.org/en/v0.7.4/contracts.html#multiple-inheritance-and-linearization](https://docs.soliditylang.org/en/v0.7.4/contracts.html%23multiple-inheritance-and-linearization)` for explanation. Though this documents a newer solidity version, it is still applicable.


Page | 19


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-08** Oracle Reporting Delays Can Unfairly Impact Less Sophisticated Users


Asset <mark>`v0.2.1-rc.0`</mark> <mark>:</mark> <mark>`contracts/v0.4.24/oracle/LidoOracle.sol`</mark>


Status **Closed:** See Resolution


Rating Severity: Low Impact: Low Likelihood: Low


**Description**


The LidoOracle contract is responsible for reporting the state of Eth2 to the Lido system, and directly controls
the amount of stETH in circulation.


Because the LidoOracle can only report once per <mark>`frame`</mark> (day by default), there can be a sizeable delay before
the Lido contracts see any dumps in balance due to slashing events.


As such, more sophisticated “whales” (with their own view of the Eth2 state) can sell their stETH before the
balance changes are visible on-chain, thus transferring their penalties and much of the risk in owning stETH
onto unsuspecting third parties.


This delay may make stETH valuation more difficult, exaggerating price fluctuations which could be taken advantage of. In a hypothetical scenario, stETH has some consistent value proportional to its associated Eth2 ETH.
Should a balance drop occur, stETH is no longer one-to-one with its backed ETH for the duration of the oracle
delay. Should the market be aware of this, in order to keep the value of the staked ETH consistent, the stETH
price would artificially drop for this duration.


Because node operators are fairly trusted and any slashing events should be rare, this has been deemed a low
security risk.


**Recommendations**


While the timeliness of oracle reporting can be improved, much of the potential for abuse is associated with
uneven knowledge of the Eth2 state. It is not possible to entirely remove oracle reporting delays, <sup>12</sup> so education
and communication can provide a sufficient, “due-diligence” mitigation.


Such a mitigation could include clear documentation explaining the risks associated, advising careful stETH purchases when balance decreases are pending, as well as a recommended communication platform that can notify
users when such a balance decrease is expected. By providing this status notification, Lido can “even the playing
field” and minimize market panic in the event of a slashing. This communication can also be helpful because the
slashing penalties are not immediately applied to the balance. <sup>13</sup> Thus, additional balance decreases should be
expected for the 36 days following a slashing event.


To reduce market fluctuations due to inconsistent balance information, consider implementing a “flux monitoring”
oracle solution, where the oracles should report more frequently than once-per-day in the event of large balance
fluctuations. This can have added gas savings benefits, where oracles may not need to report as often. <sup>14</sup>


12In an extreme case, it may be profitable to front-run trades while the oracle reporting transaction is in the mempool.
13See `[https://benjaminion.xyz/eth2-annotated-spec/phase0/beacon-chain/#epochs_per_slashings_vector](https://benjaminion.xyz/eth2-annotated-spec/phase0/beacon-chain/%23epochs_per_slashings_vector)` .
14ChainLink provides some similar functionality with their “FluxMonitor” `[https://chainlinkgod.medium.com/](https://chainlinkgod.medium.com/scaling-chainlink-in-2020-371ce24b4f31)`
```
scaling-chainlink-in-2020-371ce24b4f31

```

Page | 20


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**Resolution**


The Lido team acknowledges the issue and plan to implement the following mitigations:


 - A comprehensive dashboard to provide real-time status information to stakers.

 - Educate Oracle operators to proactively notify the DAO should they detect an unusual situation.


Any changes to the reporting protocol can be implemented as upgrades to the <mark>`LidoOracle`</mark> contracts.


Page | 21


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-09** Biased Node Operator Assignment


Asset <mark>`v0.2.1-rc.0`</mark> <mark>:</mark> `contracts/v0.4.24/nos/NodeOperatorRegistry.sol`


Status **Closed:** See Resolution


Rating Severity: Low Impact: Low Likelihood: Low


**Description**


The algorithm used to select signing keys from available node operators can sub-optimally prefer new and less
trusted node operators.


Because Node Operators only receive staking rewards for their active signing keys, this also affects the distribution of rewards amongst operators.


The current algorithm attempts to distribute validators equally across all node operators, irrespective of their
level of trust (where indicators of trust include an operator that has been staking for longer and/or have a higher
staking limit).


Consider a scenario where 2 node operators exist: A and B. A is more highly trusted by the DAO, so has a

<mark>`stakingLimit`</mark> of 500 while B’s limit is 100. Each is currently running at full capacity (i.e. A is running 500
validators, and B 100). The DAO increases both operators’ limit by 50 (A:550, B:150). In this scenario, A will
not be assigned any more validators until B has again reached full utilization at 150 validators i.e. all of the next
deposits will be assigned to B, even though A is more highly trusted by the DAO.


**Recommendations**


Consider modifying the signing key selection method (currently implemented in

`NodeOperatorRegistry.assignNextSigningKeys()` ) such that less trusted node operators (recently added
and with a small staking limit) are not heavily preferenced over long trusted staking service providers, when both
have available signing keys.


Some alternative selection methods to consider include:


 - Most fair would be to pick the next key from the node operator that has the lowest “validator utilization
rate” (percent capacity) i.e. one with available signing keys and smallest value for

`usedSigningKeys/stakingLimit` .

This would allow popular staking providers to receive validators before less trusted ones reach their staking
limit. This method equalizes each operator’s capacity. However, calculations would likely require more gas.

 - Round robin selection. Would likely involve storing the index of the last selected operator.

This would reward "older" node operators more heavily and would equalize the rate at which each operator’s capacity is reached.

 - Random selection. A more even distribution on average, but has a chance of being biased and difficult to
implement.


Page | 22


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**Resolution**


The Lido team have acknowledged the bias and clarified that this is an intentional design decision. By prioritizing
new node operators, the selection algorithm aims to decentralize the pooled funds as widely as possible across
staking entities. This also has the effect of “onboarding” new node operators such that they can more quickly
reach a profitable number of validators.


As this is a consciously introduced bias, the Lido team can appropriately educate the DAO such that new, less
trusted, node operators will be configured with an initially lower <mark>`stakingLimit`</mark> <mark>.</mark>


Page | 23


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-10** Unnecessary Truncation When Calculating Fees


Asset <mark>`v0.2.1-rc.0`</mark> <mark>:</mark> <mark>`contracts/v0.4.24/Lido.sol`</mark>


Status **Resolved:** See Resolution


Rating Severity: Low Impact: Low Likelihood: Low


**Description**


As reward balances are updated, Lido mints additional token shares representing a portion of rewards taken
as a fee. While the calculation (defined in <mark>`Lido.distributeRewards()`</mark> line [ **`574`** ]) correctly accounts for the
devaluing effect of minting additional shares, it includes more truncating division <sup>15</sup> than necessary. In most cases,
this results in slightly less StETH being distributed to fee recipients than intended by the Lido DAO.


In particular, line [ **`256`** ]
```
uint256 feeInEther = _totalRewards .mul(_getFee ()).div (10000);

```

includes a division, and this result is used in the following calculation to determine <mark>`sharesToMint`</mark> <mark>.</mark>


This issue is not directly exploitable and probably not a large discrepancy, hence the low risk rating. However, it
may be possible for the unexpected discrepancy to affect the validity of any economic incentive analysis.


**Detailed Analysis**


Although obvious that a single truncating division generally produces a smaller result than exact division, the
impact is less clear when part of a larger calculation. As such, we ask “What is the effect of the truncated

<mark>`feeInEther`</mark> on the value of <mark>`sharesToMint`</mark> <mark>?</mark> ” Is it larger or smaller?


For this, we introduce the following notation:


_p_ **:** the result of `_getFee()`, the staking reward fee rate (basis points).


_r_ **:** <mark>`_totalRewards`</mark> the amount of new rewards generated by Lido staking (ETH).


_f_ **:** <mark>`feeInEther`</mark> the concrete staking reward fee (ETH).

_t_ **:** the result of `_getTotalPooledEther()` (ETH). This includes the most recently reported balance changes

and <mark>`_totalRewards`</mark> <mark>.</mark>


_s_ **:** <mark>`prevTotalShares`</mark> the total number of shares prior to this minting.


_x_ **:** <mark>`sharesToMint`</mark> the amount of _new_ shares to be minted to correspond to the desired fee.


When accounting for truncated division, we have:



_<u>rp</u>_
_f_ Q = (exact division)
<u>10000</u>



<u>Î</u>



_f_ Z = _<u>Âf</u>_ Q _<u>Ê</u>_ =



_<u>rp</u>_
<u>10000</u>
<u>Í</u>



(integer division)



15Division in Solidity is _integer_ division, where the fractional part (remainder) of the result is discarded (or truncated).



Page | 24


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>



The current implementation of the <mark>`sharesToMint`</mark> calculation is thus most correctly expressed as



8

8



_x_ Z =

which is not the same as

_x_ Q =



7 _t ≠f_ <u>Z</u> _<u>sf</u>_ Z

7 _t ≠f_ <u>Q</u> _fs_ Q



While we cannot directly compute _x_ Q in Solidity using _f_ Q, it can be done by rearranging the calculation such that
the extra division is not required, assuming no overflow



<u>8</u>



_x_ Q =


=



~~<u>10000</u>~~ _<u>rp</u>_ <sup>_<u>s</u>_</sup>
_<u>rp</u>_
~~10000~~
7 _t ≠_



~~10000~~
_t ≠_

_<u>rps</u>_
7 <u>10000</u> _t ≠_ _rp_



8



With regards to impact, we now ask what is the relation between _x_ Z and _x_ Q?

Proof ( _x_ Z _Æ x_ Q) :

(Note all quantities are positive integers, so multiplication maintains the direction of any inequalities.) Since



then


and


Thus



_f_ Q _≠_ 1 _< f_ Z _Æ f_ Q _,_

_f_ Z _s Æ f_ Q _s_ ( _◊_ _s_ )

_f_ Z _s_ ( _t ≠_ _f_ Z) _Æ f_ Q _s_ ( _t ≠_ _f_ Z) ( _◊_ ( _t ≠_ _f_ Z) given _t ≠_ _f_ Z _Ø_ 0)


_t ≠_ _f_ Q _Æ t ≠_ _f_ Z
_f_ Z _s_ ( _t ≠_ _f_ Q) _Æ f_ Z _s_ ( _t ≠_ _f_ Z) _._ ( _◊_ _f_ Z _s_ )



_f_ Z _s_ ( _t ≠_ _f_ Q) _Æ f_ Z _s_ ( _t ≠_ _f_ Z) _Æ f_ Q _s_ ( _t ≠_ _f_ Z)



_f_ Z _s_ ( _t ≠_ _f_ Q) _Æ f_ Q _s_ ( _t ≠_ _f_ Z) _._



Rearranging, we have



_<u>f</u>_ <u>Z</u> _<u>s</u>_ _<u>f</u>_ <u>Q</u> _<u>s</u>_

_Æ_

_t ≠_ _f_ Z _t ≠_ _f_ Z

and therefore

_x_ Z _Æ x_ Q ⌅


The truncated division produces a smaller result so fewer fees are distributed.


**Recommendations**


Consider avoiding the <mark>`div(10000)`</mark> in <mark>`Lido.sol:576`</mark> until later.


Instead, perform the following calculation, which is otherwise equivalent but contains only a single integer division.


`sharesToMint` = <u>`feeBasis`</u> _<u>◊</u>_ <u>`totalRewards`</u> _<u>◊</u>_ <u>`prevTotalShares`</u>
<u>(10000</u> _◊_ <u>`newTotalPooledEther`</u> <u>)</u> _≠_ <u>(</u> <u>`feeBasis`</u> _◊_ <u>`totalRewards`</u> <u>)</u>


Page | 25


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


Here, the variable naming is kept consistent with <mark>`Lido.distributeRewards()`</mark> and <mark>`feeBasis`</mark> is the result of

`_getFee()` .


**Resolution**


[This issue was tracked in Issue #241 and resolved in PR #236](https://github.com/lidofinance/lido-dao/issues/241) <sup>16</sup> .

16See changes to `Lido.distributeRewards()`


Page | 26


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-11** Accidental Submissions Can Lock ETH


Asset <mark>`v0.2.1-rc.0`</mark> <mark>:</mark> <mark>`contracts/v0.4.24/Lido.sol`</mark>


Status **Resolved:** See Resolution


Rating Severity: Low Impact: Low Likelihood: Low


**Description**


The <mark>`Lido`</mark> contract’s current fallback function treats any unrecognised function call as a submission attempt.


This may result in users accidentally locking their funds if they mistook the Lido contract for something else, or
accessed it through an inaccurate interface.


**Recommendations**


Consider adding a **`require`** `(` **`msg`** `.` **`data`** `.` **`length`** `==` `0);` statement to the fallback function, to protect against
accidental submissions by people calling non-existent functions.


**Resolution**


[This was resolved in PR #238.](https://github.com/lidofinance/lido-dao/commit/52fc2bb88f3a4622b498a05a8a08971832671a0d)


Page | 27


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-12** Suboptimal Scrypt Parameterization for DC4BC Encryption Key


Asset `dc4bc/airgapped/encryption.go`


Status **Resolved:** See Resolution


Rating Severity: Low Impact: Low Likelihood: Low


**Description**


The current scrypt parameterization appears based on the 2017 recommendations for interactive logons. <sup>17</sup>

While this is likely quite resistant to dictionary bruteforce attack, with a derivation time on the order of 100ms,
a much higher parameterization is advisable given the use-case and highly valuable data.


The use-case is for long-term storage of highly valuable info (Eth2 withdrawal keys). As such, performance considerations associated with interactive logon are not a concern and a longer key derivation delay is acceptable. <sup>18</sup>


**Recommendations**


Consider performing a benchmarking test on representative hardware. Tune the scrypt _N_ parameter such that
key derivation takes an acceptable amount of time (e.g. 3 seconds).


**Resolution**


[This issue was sufficiently remediated in PR #74 and PR #105.](https://github.com/lidofinance/dc4bc/commit/277c0032c56acede5a72fff27dd374cad8cd6dff)

In PR #74 the difficulty parameter _N_ was increased from 2 <sup>15</sup> to 2 <sup>16</sup> .


PR #105 changed the long term storage medium from USB keys containing the encrypted data to a paper wallet
(or similar) containing a BIP39 mnemonic. This mnemonic, used as a random seed, can be used to regenerate the relevant keys. As such, the database containing encrypted secrets is needed only for the duration of
the ceremony and is recommended to be held ephemerally in memory (or the storage medium destroyed upon
completion of the ceremony).

17Described in `[https://godoc.org/golang.org/x/crypto/scrypt#Key](https://godoc.org/golang.org/x/crypto/scrypt%23Key)`
18Refer to the following for useful info:
```
https://github.com/golang/go/issues/22082
https://blog.filippo.io/the-scrypt-parameters

```

Page | 28


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-13** Storage Layout Makes Upgrades Difficult

<mark>`v0.2.1-rc.0`</mark> <mark>:</mark> <mark>`contracts/v0.4.24/Lido.sol`</mark>
Asset
& <mark>`contracts/v0.4.24/StETH.sol`</mark>

Status **Closed:** See Resolution


Rating Severity: Low Impact: Low Likelihood: Low


**Description**


The current layout of state variables defined in <mark>`Lido.sol`</mark> and <mark>`StETH.sol`</mark> greatly increases the complexity
of any upgrades to the resulting contract. Because (as of <mark>`lido-dao`</mark> <mark>`v0.2.1-rc.0`</mark> <mark>)</mark> the <mark>`Lido`</mark> contract inherits from <mark>`StETH`</mark> <mark>,</mark> any changes to the type or number of state variables in <mark>`StETH`</mark> can break the layout of any
conventionally defined state variables in <mark>`Lido.sol`</mark> <mark>.</mark>


This provides no security risk to the current Lido platform, but the increased upgrade complexity can greatly
increase the risk of vulnerabilities unintentionally introduced by future updates.


**Recommendations**


For any state variables whose definition could change in future updates (particularly those in StETH.sol), heavily
consider changing them to make use of the unstructured storage pattern.


In <mark>`v0.2.0`</mark> <mark>,</mark> the following state variables were of note:


 - <mark>`Lido.sol:75`</mark> <mark>`withdrawalCredentials`</mark>

 - <mark>`StETH.sol:38`</mark> <mark>`lido`</mark>

 - <mark>`StETH.sol:44`</mark> <mark>`_shares`</mark>


 - <mark>`StETH.sol:45`</mark> <mark>`_totalShares`</mark>


 - <mark>`StETH.sol:47`</mark> <mark>`_allowed`</mark>


In <mark>`v0.2.1-rc.0`</mark> following state variables are of note:


 - <mark>`StETH.sol:62`</mark> <mark>`shares`</mark>

 - <mark>`StETH.sol:67`</mark> <mark>`allowances`</mark>


Also be careful to ensure consistent storage layout across both contract definitions in future updates.


**Resolution**


This has been partially resolved in <mark>`v0.2.1-rc.0`</mark> where, although the <mark>`StETH`</mark> inheritance increased complexity,
the conventionally defined <mark>`Lido.withdrawalCredentials`</mark> was moved to unstructured storage.


Page | 29


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


As <mark>`Lido`</mark> now defines no (non constant) conventionally stored state variables, changes to variables defined
in <mark>`StETH`</mark> will only need to be internally consistent to preserve the storage layout. Similarly, <mark>`v0.2.1-rc.0`</mark>
removed the <mark>`lido`</mark> and <mark>`_totalShares`</mark> state variables defined in <mark>`StETH.sol`</mark> <mark>.</mark>


The Lido team will need to ensure future upgrades retain a consistent storage layout. If an upgraded version of
the <mark>`Lido`</mark> contract were to define conventional state variables, no new state variables could be defined in an
upgraded version of <mark>`StETH`</mark> while retaining the same inheritance relationship.


Although more cumbersome to code with, the unstructured storage pattern allows upgrades to the token and
management logic to remain encapsulated even with <mark>`Lido`</mark> inheriting from <mark>`StETH`</mark> . The testing team also acknowledge that it is more complicated to implement the unstructured storage pattern for more complicated
reference types, like the <mark>`shares`</mark> and <mark>`allowances`</mark> mappings, and this complexity can introduce its own security risk.


Page | 30


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-14** Insecure <mark>`BytesLib`</mark> Dependency

<mark>`v0.2.1-rc.0`</mark> <mark>:</mark> <mark>`contracts/v0.4.24/Lido.sol`</mark>
Asset
& `contracts/v0.4.24/nos/NodeOperatorRegistry.sol`


Status **Closed:** See Resolution


Rating Informational


**Description**


The <mark>`solidity-bytes-utils`</mark> <mark>`v0.0.6`</mark> dependency has a critical vulnerability in the `BytesLib.slice()`
method.


See `[https://github.com/GNSPS/solidity-bytes-utils#important-fixes-changelog](https://github.com/GNSPS/solidity-bytes-utils%23important-fixes-changelog)` for more info.


The current codebase does not expose this vulnerability, as user-supplied inputs are never passed to

`BytesLib.slice()` .


**Recommendations**


Ensure any future updates to Lido avoid introducing user-supplied input to the arguments for
`BytesLib.slice()` .


Consider introducing documentation, automation or procedure to check that future updates are consistent with
this recommendation.


When possible (i.e. when AragonOS can migrate to a newer version of Solidity), update to a newer version of
the <mark>`solidity-bytes-utils`</mark> dependency.


**Resolution**


[The Lido team have acknowledged this in Issue #247 and will be careful to continue to avoid passing user supplied](https://github.com/lidofinance/lido-dao/issues/247)
input.


Page | 31


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-15** Submit Always Returns Zero


Asset <mark>`v0.1.0-rc.1`</mark> <mark>:</mark> <mark>`contracts/v0.4.24/DePool.sol`</mark>


Status **Resolved:** See Resolution


Rating Informational


**Description**


<mark>`DePool._submit()`</mark> <sup>19</sup> never assigns to the <mark>`StETH`</mark> return variable, so the value returned is always 0.


This has no direct security impact on the Lido platform, but may cause problems for contracts that use Lido and
expect a non-zero return value upon successful call to <mark>`submit()`</mark> <mark>.</mark>


**Recommendations**


Modify <mark>`Lido._submit()`</mark> such that it returns the amount of stETH minted by the submission, as documented.


**Resolution**


[This has been resolved in PR #193 such that](https://github.com/lidofinance/lido-dao/commit/c389c095cd842b094647a223e7c6b231ad0559b8) <mark>`Lido.submit()`</mark> now returns the number of shares generated.


19Defined at <mark>`v0.1.0-rc.1`</mark> <mark>`DePool.sol:408-431`</mark>


Page | 32


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-16** Potential Gas Saving Optimisation in <mark>`Memutils.memcpy`</mark>


Asset <mark>`v0.2.1-rc.0`</mark> <mark>:</mark> <mark>`contracts/v0.4.24/lib/Memutils.sol`</mark>


Status **Resolved:** See Resolution


Rating Informational


**Description**


The `Memutils.memcpy()` function uses a gas-expensive <mark>`EXP`</mark> operation, which can be easily replaced by using

the much cheaper <mark>`SHL`</mark> <mark>.</mark>


The current memcpy implementation has the following line [ **`36`** ]:
```
let mask := sub(exp (256, sub (32, _len)), 1) // 2 ** (8 * (32 - _len)) - 1

```

Which can be replaced as follows:
```
let mask := sub(shl(1, mul(8, sub (32, _len))), 1) // 2 ** (8 * (32 - _len)) - 1

```

<mark>`MUL`</mark> and <mark>`SHL`</mark> cost 5 and 3 gas respectively, where <mark>`EXP`</mark> is at least 10 gas. <sup>20</sup>


While <mark>`SHL`</mark> was introduced more recently, in the Constantinople hard fork, the current contracts are compiled
for the Constantinople EVM. Because these operations are written in inline assembly, the Solidity compiler will
not perform any optimizations.


**Recommendations**


Consider modifying <mark>`Memutils.sol:36`</mark> <mark>,</mark> as described above, including relevant tests to confirm equivalent functionality.


**Resolution**


[This issue was tracked in Issue #242 and resolved in PR #239.](https://github.com/lidofinance/lido-dao/issues/242)

20See: `[https://eips.ethereum.org/EIPS/eip-145](https://eips.ethereum.org/EIPS/eip-145)`, `[https://eips.ethereum.org/EIPS/eip-160](https://eips.ethereum.org/EIPS/eip-160)`


Page | 33


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-17** Miscellaneous Observations on Lido-DAO Codebase


Asset <mark>`lidofinance/lido-dao`</mark>


Status **Closed:** See Resolution


Rating Informational


**Description**


This section details miscellaneous findings discovered by the testing team on the codebase associated with the
Lido-DAO contracts, that do not have direct security implications:


1. The <mark>`stETH.burn()`</mark> <sup>21</sup> and <mark>`StETH.burnShares()`</mark> methods are unused. Although protected by
<mark>`BURN_ROLE`</mark> <mark>,</mark> there is no reason for this method to exist until stETH withdrawal is possible.


2. We recommend avoiding use of the pre and post-increment operators <mark>(</mark> <mark>`++`</mark> <mark>)</mark> within other expressions, such
that the pre vs post-increment result in different outcomes. Although they make the code concise, this
can be more difficult to understand or easily missed by less familiar readers. e.g. <mark>`Lido.sol:518,776`</mark>
```
   LidoOracle.sol:311

```

3. Note that the `Lido.stop()` function is shadowed in inline assembly by the `stop()` instruction. This
would, however, only be an issue if some inline assembly tried to call the function.

4. Gas savings in `NodeOperatorRegistry.assignNextSigningKeys()` : The loop at line [ **`336`** ] iterates

through the entire cache when it could break when <mark>`numLoadedKeys`</mark> <mark>`==`</mark> <mark>`numAssignedKeys`</mark> <mark>.</mark> This is likely
a very minimal improvement though, when taking into all the looping earlier in the function.

5. In the `getBit()` and <mark>`setBit()`</mark> functions defined in <mark>`BitOps.sol`</mark> <mark>,</mark> consider asserting (using a <mark>`require`</mark>

statement) that the parameter <mark>`_bitIndex`</mark> <mark>`<`</mark> <mark>`256`</mark>, or pass it as a <mark>`uint8`</mark> .


**Recommendations**


Ensure that the comments are understood and acknowledged, and consider implementing the suggestions above.


**Resolution**


The comments have been understood and acknowledged by the Lido team, with fixes implemented where
deemed useful/relevant.


[In particular, items 4 and 5 were fixed in PR #239.](https://github.com/lidofinance/lido-dao/commit/65e5203dfe1f5ea8e084b29702809bb388a1610c)


The Lido team also made a note regarding item 1, clarifying that <mark>`StETH.burn()`</mark> will be used prior to withdrawal
as part of the insurance fund implementation.


21removed since <mark>`v0.1.0-rc.1`</mark>


Page | 34


<u>Lido Finance Security Assessment</u> <u>Detailed Findings</u>


**LID-18** Miscellaneous Observations on DC4BC Codebase


Asset <mark>`dc4bc`</mark>


Status **Closed:** See Resolution


Rating Informational


**Description**


This section details miscellaneous findings discovered by the testing team on the dc4bc codebase that do not
have direct security implications:


 - In `airgapped/encryption.go`, key derivation is performed in every call to encrypt and decrypt, rather

than just after reading the password from stdin (in <mark>`SetEncryptionKey`</mark> roughly every 10min).

This offers no meaningful security improvements compared to saving the derived key in memory. By deriving the encryption key only once every 10 min, a much stronger parameterization is possible.

 - `client/http_server.go:263` sets content type to `"image/jpeg"` but should be `"image/png"` <sup>22</sup>


**Recommendations**


Ensure that the comments are understood and acknowledged, and consider implementing the suggestions above.


**Resolution**


The comments have been understood and acknowledged by the Lido team, with some relevant fixes imple[mented in PR #74.](https://github.com/lidofinance/dc4bc/commit/277c0032c56acede5a72fff27dd374cad8cd6dff)

22See `[https://godoc.org/github.com/skip2/go-qrcode#Encode](https://godoc.org/github.com/skip2/go-qrcode%23Encode)`


Page | 35


<u>Lido Finance Security Assessment</u> <u>Vulnerability Severity Classifcationi</u>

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


[1] Sigma Prime. Solidity Security. Blog, 2018, Available: `[https://blog.sigmaprime.io/solidity-security.](https://blog.sigmaprime.io/solidity-security.html)`

`[html](https://blog.sigmaprime.io/solidity-security.html)` . [Accessed 2018].

[2] NCC Group. DASP - Top 10. Website, 2018, Available: `[http://www.dasp.co/](http://www.dasp.co/)` . [Accessed 2018].


Page | 36


