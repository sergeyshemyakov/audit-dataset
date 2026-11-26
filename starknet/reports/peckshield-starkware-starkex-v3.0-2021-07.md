# **Smart Contract Audit Report**
### Conducted by PeckShield

As part of our due process, we retained PeckShield to audit our smart contracts prior to

launching StarkEx, our scalability engine, on Ethereum Mainnet. We chose to work with

PeckShield based on warm recommendations, their ongoing public analyses of vulnerabilities

on Ethereum, and our interaction with them.


PeckShield has recently conducted their audit over a period of several weeks. Their audit has

revealed some minor issues, and the relevant issues were resolved to their satisfaction.


We are happy to share the key findings below, followed by the full report.

### **Vulnerability Severity Classification**


##### **High**



**High**


**Medium**


**Low**

### **Summary**


**Severity**


**Critical**


**High**


**Medium**

**Low**


**Informational**


**Total**


##### **Critical**


##### **High Medium Low**

#### **Likelihood**

**# of Findings**


**0**


**0**


**0**

**2**


**0**


**2**


##### **High Medium**


##### **Medium** **Low** **Low Informational**


##### **Medium**


##### **Low**


### **Key Findings**



**ID**



**Severity**



**Title** **Status**



**PVE-001** **Low** **Broken Link to Actual FactRegistry** **Resolved**



**Low**



**Broken Link to Actual FactRegistry**
**Implementation**



**PVE-002**



**Low**



**Improved Committee Initialization**



**Resolved**


**<u>Public</u>**

### **SMART CONTRACT AUDIT REPORT**

#### **for**

### **STARKWARE INDUSTRIES LTD.**


**Prepared** **By:** **<u>Yiqun</u>** **<u>Chen</u>**


**PeckShield**

**July** **2,** **2021**


1/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**

#### **Document Properties**


**<u><mark>Client</mark></u>** <u>StarkWare</u> <u>Industries</u> <u>Ltd.</u>
**<u><mark>Title</mark></u>** <u>Smart</u> <u>Contract</u> <u>Audit</u> <u>Report</u>
**<u><mark>Target</mark></u>** <u>StarkEx</u> <u>v3.0</u>
**<u><mark>Version</mark></u>** <u>1.0</u>
**<u><mark>Author</mark></u>** <u>Xuxian</u> <u>Jiang</u>
**<u><mark>Auditors</mark></u>** <u>Xuxian</u> <u>Jiang,</u> <u>Jing</u> <u>Wang</u>
**<u><mark>Reviewed</mark></u>** **<u><mark>by</mark></u>** <u>Yiqun</u> <u>Chen</u>
**<u><mark>Approved</mark></u>** **<u><mark>by</mark></u>** <u>Xuxian</u> <u>Jiang</u>
**<u><mark>Classifcation</mark></u>** **i** <u>Public</u>

#### **Version Info**


**<u><mark>Version</mark></u>** **<u><mark>Date</mark></u>** **<u><mark>Author(s)</mark></u>** **<u><mark>Description</mark></u>**
<u>1.0</u> <u>July</u> <u>2,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Final</u> <u>Release</u>
<u>1.0-rc1</u> <u>June</u> <u>14,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Release</u> <u>Candidate</u> <u>#1</u>
<u>0.2</u> <u>June</u> <u>8,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Additional</u> <u>Findings</u> <u>#1</u>
<u>0.1</u> <u>June</u> <u>1,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Initial</u> <u>Draft</u>

#### **Contact**


For more information about this document and its contents, please contact PeckShield Inc.


**<u><mark>Name</mark></u>** <u>Yiqun</u> <u>Chen</u>
**<u><mark>Phone</mark></u>** <u>+86</u> <u>183</u> <u>5897</u> <u>7782</u>
**<u><mark>Email</mark></u>** <u>contact@peckshield.com</u>


2/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**

#### **Contents**


**1** **Introduction** **4**

1.1 About StarkEx v3.0 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

1.2 About PeckShield . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

1.3 Methodology . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

1.4 Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6


**2** **Findings** **9**

2.1 Summary . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

2.2 Key Findings . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10


**3** **Detailed** **Results** **11**

3.1 Broken Link To Actual FactRegistry Implementation . . . . . . . . . . . . . . . . . . 11

3.2 Improved Committee Initialization . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12


**4** **Conclusion** **13**


**References** **14**


3/14 PeckShield Audit Report #: 2021-153


### **Key Findings**



**ID**



**Severity**



**Title** **Status**



**PVE-001** **Low** **Broken Link to Actual FactRegistry** **Resolved**



**Low**



**Broken Link to Actual FactRegistry**
**Implementation**



**PVE-002**



**Low**



**Improved Committee Initialization**



**Resolved**


**<u>Public</u>**

## **1 | Introduction**


Given the opportunity to review the design document and related source code of the **StarkEx** **v3.0**

contracts, we in the report outline our systematic approach to evaluate potential security issues in

the smart contract implementation, expose possible semantic inconsistencies between smart contract

code and design document, and provide additional suggestions or recommendations for improvement.

Our results show that the given version of smart contracts can be further improved due to the presence

of several issues related to either security or performance. This document outlines our audit results.

#### **1.1 About StarkEx v3.0**


`StarkEx` is a `STARK` -powered scalability engine for crypto exchanges. It uses cryptographic proofs

to attest to the validity of a batch of transactions (such as trades and transfers) and updates a

commitment to the state of the exchange on-chain. `StarkEx` allows an application to significantly scale

and improve its offering and is an enabler for a variety of unique applications. There are two versions

of `StarkEx` : One for spot trading ( `StarkExchange` ) and one for derivative trading ( `StarkPerpetual` ).

The first version allows exchanges to provide non-custodial spot trading at scale with high liquidity

and lower costs, while the second version expands the support to derivative trading. This audit

covers version 3 _._ 0 of `StarkEx` with various code-level reorganizations and enhancements including the

support of on-chain vaults.

The basic information of StarkEx v3.0 is as follows:


Table 1.1: Basic Information of StarkEx v3.0


**<u><mark>Item</mark></u>** **<u><mark>Description</mark></u>**
<u>Issuer</u> <u>StarkWare</u> <u>Industries</u> <u>Ltd.</u>
<u>Website</u> <u>https://starkware.co/</u>
<u>Type</u> <u>Ethereum</u> <u>Smart</u> <u>Contract</u>
<u>Platform</u> <u>Solidity</u>
<u>Audit</u> <u>Method</u> <u>Whitebox</u>
<u>Latest</u> <u>Audit</u> <u>Report</u> <u>July</u> <u>2,</u> <u>2021</u>


4/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**


In the following, we show the Git repository of reviewed files and the commit hash value used in

this audit.


  - <u>https://github.com/starkware-libs/starkex-contracts.git</u> (17e6dd3)


And this is the commit ID after all fixes for the issues found in the audit have been checked in:


  - <u>https://github.com/starkware-libs/starkex-contracts.git</u> (e42fede)

#### **1.2 About PeckShield**


PeckShield Inc. [5] is a leading blockchain security company with the goal of elevating the secu
rity, privacy, and usability of current blockchain ecosystems by offering top-notch, industry-leading

services and products (including the service of smart contract auditing). We are reachable at Telegram

<u>(https://t.me/peckshield), Twitter (http://twitter.com/peckshield), or Email (contact@peckshield.com).</u>


Table 1.2: Vulnerability Severity Classification


_High_ Critical High Medium


_Medium_ <u>High</u> <u>Medium</u> <u>Low</u>


_Low_ <u>Medium</u> <u>Low</u> <u>Low</u>


_<u>High</u>_ _<u>Medium</u>_ _<u>Low</u>_


**Likelihood**

#### **1.3 Methodology**


To standardize the evaluation, we define the following terminology based on OWASP Risk Rating

Methodology [4]:


  - <u>Likelihood</u> represents how likely a particular vulnerability is to be uncovered and exploited in

the wild;


  - <u>Impact</u> measures the technical loss and business damage of a successful attack;


  - <u>Severity</u> demonstrates the overall criticality of the risk.


5/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**


Likelihood and impact are categorized into three ratings: _H_, _M_ and _L_, i.e., _high_, _medium_ and

_low_ respectively. Severity is determined by likelihood and impact and can be classified into four

categories accordingly, i.e., _Critical_, _High_, _Medium_, _Low_ shown in Table 1.2.

To evaluate the risk, we go through a list of check items and each would be labeled with

a severity category. For one check item, if our tool or analysis does not identify any issue, the

contract is considered safe regarding the check item. For any discovered issue, we might further

deploy contracts on our private testnet and run tests to confirm the findings. If necessary, we would

additionally build a PoC to demonstrate the possibility of exploitation. The concrete list of check

items is shown in Table 1.3.

In particular, we perform the audit according to the following procedure:


  - <u>Basic Coding Bugs:</u> We first statically analyze given smart contracts with our proprietary static

code analyzer for known coding bugs, and then manually verify (reject or confirm) all the issues

found by our tool.


  - <u>Semantic</u> <u>Consistency</u> <u>Checks:</u> We then manually check the logic of implemented smart con
tracts and compare with the description in the white paper.


  - <u>Advanced</u> <u>DeFi</u> <u>Scrutiny:</u> We further review business logics, examine system operations, and

place DeFi-related aspects under scrutiny to uncover possible pitfalls and/or bugs.


  - <u>Additional Recommendations:</u> We also provide additional suggestions regarding the coding and

development of smart contracts from the perspective of proven programming practices.


To better describe each issue we identified, we categorize the findings with Common Weakness

Enumeration (CWE-699) [3], which is a community-developed list of software weakness types to

better delineate and organize weaknesses around concepts frequently encountered in software devel
opment. Though some categories used in CWE-699 may not be relevant in smart contracts, we use

the CWE categories in Table 1.4 to classify our findings.

#### **1.4 Disclaimer**


Note that this security audit is not designed to replace functional tests required before any software

release, and does not give any warranties on finding all possible security issues of the given smart

contract(s) or blockchain software, i.e., the evaluation result does not guarantee the nonexistence

of any further findings of security issues. As one audit-based assessment cannot be considered

comprehensive, we always recommend proceeding with several independent audits and a public bug

bounty program to ensure the security of smart contract(s). Last but not least, this security audit

should not be used as investment advice.


6/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**



Table 1.3: The Full List of Check Items


**<u><mark>Category</mark></u>** **<u><mark>Check</mark></u>** **<u><mark>Item</mark></u>**

<u>Constructor</u> <u>Mismatch</u>

<u>Ownership</u> <u>Takeover</u>
<u>Redundant</u> <u>Fallback</u> <u>Function</u>

<u>Overflows</u> <u>&</u> <u>Underflows</u>

<u>Reentrancy</u>
<u>Money-Giving</u> <u>Bug</u>

<u>Blackhole</u>
<u>Unauthorized</u> <u>Self-Destruct</u>



**Basic** **Coding** **Bugs**



<u>Revert</u> <u>DoS</u>
<u>Unchecked</u> <u>External</u> <u>Call</u>

<u>Gasless</u> <u>Send</u>
<u>Send</u> <u>Instead</u> <u>Of</u> <u>Transfer</u>

<u>Costly</u> <u>Loop</u>
<u>(Unsafe)</u> <u>Use</u> <u>Of</u> <u>Untrusted</u> <u>Libraries</u>
<u>(Unsafe)</u> <u>Use</u> <u>Of</u> <u>Predictable</u> <u>Variables</u>

<u>Transaction</u> <u>Ordering</u> <u>Dependence</u>



<u>Deprecated</u> <u>Uses</u>
**<u>Semantic</u>** **<u>Consistency</u>** **<u>Checks</u>** <u>Semantic</u> <u>Consistency</u> <u>Checks</u>

<u>Business</u> <u>Logics</u> <u>Review</u>

<u>Functionality</u> <u>Checks</u>
<u>Authentication</u> <u>Management</u>
<u>Access</u> <u>Control</u> <u>&</u> <u>Authorization</u>



**Advanced** **DeFi** **Scrutiny**


**Additional** **Recommendations**



<u>Oracle</u> <u>Security</u>
<u>Digital</u> <u>Asset</u> <u>Escrow</u>
<u>Kill-Switch</u> <u>Mechanism</u>
<u>Operation</u> <u>Trails</u> <u>&</u> <u>Event</u> <u>Generation</u>

<u>ERC20</u> <u>Idiosyncrasies</u> <u>Handling</u>

<u>Frontend-Contract</u> <u>Integration</u>

<u>Deployment</u> <u>Consistency</u>
<u>Holistic</u> <u>Risk</u> <u>Management</u>

<u>Avoiding</u> <u>Use</u> <u>of</u> <u>Variadic</u> <u>Byte</u> <u>Array</u>

<u>Using</u> <u>Fixed</u> <u>Compiler</u> <u>Version</u>
<u>Making</u> <u>Visibility</u> <u>Level</u> <u>Explicit</u>
<u>Making</u> <u>Type</u> <u>Inference</u> <u>Explicit</u>
<u>Adhering</u> <u>To</u> <u>Function</u> <u>Declaration</u> <u>Strictly</u>

<u>Following</u> <u>Other</u> <u>Best</u> <u>Practices</u>



7/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**


Table 1.4: Common Weakness Enumeration (CWE) Classifications Used in This Audit


**<u><mark>Category</mark></u>** **<u><mark>Summary</mark></u>**
**<u>Configuration</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>are</u> <u>typically</u> <u>introduced</u> <u>during</u>
<u>the</u> <u>configuration</u> <u>of</u> <u>the</u> <u>software.</u>
**<u>Data</u>** **<u>Processing</u>** **<u>Issues</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>are</u> <u>typically</u> <u>found</u> <u>in</u> <u>functional-</u>
<u>ity</u> <u>that</u> <u>processes</u> <u>data.</u>
**<u>Numeric</u>** **<u>Errors</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>are</u> <u>related</u> <u>to</u> <u>improper</u> <u>calcula-</u>
<u>tion</u> <u>or</u> <u>conversion</u> <u>of</u> <u>numbers.</u>
**<u>Security</u>** **<u>Features</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>are</u> <u>concerned</u> <u>with</u> <u>topics</u> <u>like</u>
authentication, access control, confidentiality, cryptography,
and privilege management. (Software security is not security
<u>software.)</u>
**<u>Time</u>** **<u>and</u>** **<u>State</u>** <u>Weaknesses in this category are related to the improper man-</u>
agement of time and state in an environment that supports
simultaneous or near-simultaneous computation by multiple
<u>systems,</u> <u>processes,</u> <u>or</u> <u>threads.</u>
**<u>Error</u>** **<u>Conditions,</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>include</u> <u>weaknesses</u> <u>that</u> <u>occur</u> <u>if</u>
**Return** **Values,** a function does not generate the correct return/status code,
**Status** **Codes** or if the application does not handle all possible return/status

<u>codes</u> <u>that</u> <u>could</u> <u>be</u> <u>generated</u> <u>by</u> <u>a</u> <u>function.</u>
**<u>Resource</u>** **<u>Management</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>are</u> <u>related</u> <u>to</u> <u>improper</u> <u>manage-</u>
<u>ment</u> <u>of</u> <u>system</u> <u>resources.</u>
**<u>Behavioral</u>** **<u>Issues</u>** <u>Weaknesses in this category are related to unexpected behav-</u>
<u>iors</u> <u>from</u> <u>code</u> <u>that</u> <u>an</u> <u>application</u> <u>uses.</u>
**<u>Business</u>** **<u>Logics</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>identify</u> <u>some</u> <u>of</u> <u>the</u> <u>underlying</u>
problems that commonly allow attackers to manipulate the
business logic of an application. Errors in business logic can
<u>be</u> <u>devastating</u> <u>to</u> <u>an</u> <u>entire</u> <u>application.</u>
**<u>Initialization</u>** **<u>and</u>** **<u>Cleanup</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>occur</u> <u>in</u> <u>behaviors</u> <u>that</u> <u>are</u> <u>used</u>
<u>for</u> <u>initialization</u> <u>and</u> <u>breakdown.</u>
**<u>Arguments</u>** **<u>and</u>** **<u>Parameters</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>are</u> <u>related</u> <u>to</u> <u>improper</u> <u>use</u> <u>of</u>
<u>arguments</u> <u>or</u> <u>parameters</u> <u>within</u> <u>function</u> <u>calls.</u>
**<u>Expression</u>** **<u>Issues</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>are</u> <u>related</u> <u>to</u> <u>incorrectly</u> <u>written</u>
<u>expressions</u> <u>within</u> <u>code.</u>
**<u>Coding</u>** **<u>Practices</u>** <u>Weaknesses</u> <u>in</u> <u>this</u> <u>category</u> <u>are</u> <u>related</u> <u>to</u> <u>coding</u> <u>practices</u>
that are deemed unsafe and increase the chances that an exploitable vulnerability will be present in the application. They
may not directly introduce a vulnerability, but indicate the
<u>product</u> <u>has</u> <u>not</u> <u>been</u> <u>carefully</u> <u>developed</u> <u>or</u> <u>maintained.</u>


8/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**

## **2 | Findings**

#### **2.1 Summary**


Here is a summary of our findings after analyzing the StarkEx v3.0 implementation. During the

first phase of our audit, we study the smart contract source code and run our in-house static code

analyzer through the codebase. The purpose here is to statically identify known coding bugs, and

then manually verify (reject or confirm) issues reported by our tool. We further manually review

business logics, examine system operations, and place DeFi-related aspects under scrutiny to uncover

possible pitfalls and/or bugs.


**<u>Severity</u>** **<u>#</u>** **<u>of</u>** **<u>Findings</u>**

<u>Critical</u> <u>0</u>

<u>High</u> <u>0</u>

<u>Medium</u> <u>0</u>

<u>Low</u> <u>2</u>

<u>Informational</u> <u>0</u>

<u>Total</u> <u>2</u>


We have so far identified a list of potential issues: some of them involve subtle corner cases

that might not be previously thought of, while others refer to unusual interactions among multiple

contracts. For each uncovered issue, we have therefore developed test cases for reasoning, reproduc
tion, and/or verification. After further analysis and internal discussion, we determined a few issues

of varying severities that need to be brought up and paid more attention to, which are categorized in

the above table. More information can be found in the next subsection, and the detailed discussions

of each of them are in Section 3.


9/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**

#### **2.2 Key Findings**


Overall, these smart contracts are well-designed and engineered, though the implementation can be

improved by resolving the identified issues (shown in Table 2.1), including 2 low-severity vulnerabili
ties.


Table 2.1: Key Audit Findings of StarkEx v3.0 Protocol


**<u><mark>ID</mark></u>** **<u><mark>Severity</mark></u>** **<u><mark>Title</mark></u>** **<u><mark>Category</mark></u>** **<u><mark>Status</mark></u>**
<u>PVE-001</u> <u>Low</u> <u>Broken</u> <u>Link</u> <u>To</u> <u>Actual</u> <u>FactRegistry</u> <u>Im-</u> <u>Coding</u> <u>Practices</u> <u>Fixed</u>
<u>plementation</u>

<u>PVE-002</u> <u>Low</u> <u>Improved</u> <u>Committee</u> <u>Initialization</u> <u>Coding</u> <u>Practices</u> <u>Fixed</u>


Beside the identified issues, we emphasize that for any user-facing applications and services, it is

always important to develop necessary risk-control mechanisms and make contingency plans, which

may need to be exercised before the mainnet deployment. The risk-control mechanisms should kick

in at the very moment when the contracts are being deployed on mainnet. Please refer to Section 3

for details.


10/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**


## **3 | Detailed Results**

#### **3.1 Broken Link To Actual FactRegistry Implementation**




  - ID: PVE-001

  - Severity: Low

  - Likelihood: Low

  - Impact: Low


**Description**




- Target: `FactRegistry`

- Category: Coding Practices [2]

- CWE subcategory: CWE-1116 [1]



In StarkEx v3.0, the current implementation follows a so-called `Fact` `Registry` design pattern that

separates cryptographic verification from the business logic of the contract flow. Note that a fact

registry holds a hash table of verified “facts” which are represented by a hash of claims. This table

may be queried by accessing the `isValid()` function of the registry with a given hash.

While examining the code organization of `Fact` `Registry`, there is a symbolic file, i.e., `FactRegistry`

`.sol` under the `common-contracts/src/components` subdirectory. This symbolic file is linked to `../../../`

`scalable-dex/contracts/src/components/FactRegistry.sol`, which is also a symbolic file to the final lo
cation, i.e., `../../../../../src/starkware/contracts/components/FactRegistry.sol` . The final location

unfortunately does not exist in the current repository.


**Recommendation** Fix the broken link of `FactRegistry.sol` .


**Status** The issue has been fixed by the following commit: `e42fede.`


11/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**


#### **3.2 Improved Committee Initialization**




  - ID: PVE-002

  - Severity: Low

  - Likelihood: Low

  - Impact: Low


**Description**




- Target: `Committee`

- Category: Coding Practices [2]

- CWE subcategory: CWE-1116 [1]



The StarkEx v3.0 protocol defines a standard `Committee` contract, which is preset with an initial set

of committee members and the required number of signatures so that a given availability proof can

be properly verified.

To elaborate, we show below the `constructor()` routine of the `Committee` contract. This `constructor`

`()` takes an initial set of committee members and the required number of signatures as input and

populates its internal states. It comes to our attention that the given committee members can be

better evaluated to ensure that `address(0)` is not mistakenly given.


14 <mark>`///`</mark> <mark>`@dev`</mark> <mark>`Contract`</mark> <mark>`constructor`</mark> <mark>`sets`</mark> <mark>`initial`</mark> <mark>`members`</mark> <mark>`and`</mark> <mark>`required`</mark> <mark>`number`</mark> <mark>`of`</mark> <mark>`signatures`</mark>
```
       .
```

15 <mark>`///`</mark> <mark>`@param`</mark> <mark>`committeeMembers`</mark> <mark>`List`</mark> <mark>`of`</mark> <mark>`committee`</mark> <mark>`members.`</mark>
16 <mark>`///`</mark> <mark>`@param`</mark> <mark>`numSignaturesRequired`</mark> <mark>`Number`</mark> <mark>`of`</mark> <mark>`required`</mark> <mark>`signatures.`</mark>
17 <mark>`constructor`</mark> <mark>`(`</mark> <mark>`address []`</mark> <mark>`memory`</mark> <mark>`committeeMembers,`</mark> <mark>`uint256`</mark> <mark>`numSignaturesRequired )`</mark>
18 <mark>`public`</mark>
19 <mark>`{`</mark>
20 <mark>`require`</mark> <mark>`( numSignaturesRequired`</mark> <mark>`<=`</mark> <mark>`committeeMembers .`</mark> <mark>`length,`</mark> <mark>`"`</mark>
```
          TOO_MANY_REQUIRED_SIGNATURES " );
```

21 <mark>`for`</mark> <mark>`(`</mark> <mark>`uint256`</mark> <mark>`idx`</mark> <mark>`=`</mark> <mark>`0;`</mark> <mark>`idx`</mark> <mark>`<`</mark> <mark>`committeeMembers .`</mark> <mark>`length`</mark> <mark>`;`</mark> <mark>`idx ++)`</mark> <mark>`{`</mark>
22 <mark>`require (! isMember[ committeeMembers [idx]],`</mark> <mark>`" NON_UNIQUE_COMMITTEE_MEMBERS "`</mark> <mark>`);`</mark>
23 <mark>`isMember[ committeeMembers [idx ]]`</mark> <mark>`=`</mark> <mark>`true`</mark> <mark>`;`</mark>
24 <mark>`}`</mark>
25 <mark>`signaturesRequired`</mark> <mark>`=`</mark> <mark>`numSignaturesRequired ;`</mark>
26 <mark>`}`</mark>


Listing 3.1: `Committee::constructor()`


We need to emphasize that the current implementation does not pose any security risks even not

addressed.


**Recommendation** Validate the given `committeeMembers` so that only the intended non- `address`

`(0)` members are accepted.


**Status** The issue has been fixed by the following commit: `e42fede.`


12/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**

## **4 | Conclusion**


In this audit, we have analyzed the design and implementation of the `StarkEx` `v3.0` protocol, which

utilizes zkSTARK-based cryptographic proofs to scale up Ethereum on-chain transaction throughputs

to support both spot and derivative trading. The system presents a clean and consistent design that

makes it distinctive and valuable when compared with current decentralized exchange protocols.

During the audit, we notice that the current code base is well organized and those identified issues

are promptly confirmed and fixed.

Meanwhile, we need to emphasize that smart contracts as a whole are still in an early, but exciting

stage of development. To improve this report, we greatly appreciate any constructive feedbacks or

suggestions, on our methodology, audit findings, or potential gaps in scope/coverage.


13/14 PeckShield Audit Report #: 2021-153


**<u>Public</u>**

## **References**


[1] MITRE. CWE-1116: Inaccurate Comments. https://cwe.mitre.org/data/definitions/1116.html.


[2] MITRE. CWE CATEGORY: Bad Coding Practices. https://cwe.mitre.org/data/definitions/


1006.html.


[3] MITRE. CWE VIEW: Development Concepts. https://cwe.mitre.org/data/definitions/699.html.


[4] OWASP. Risk Rating Methodology. https://www.owasp.org/index.php/OWASP_Risk_Rating_


Methodology.


[5] PeckShield. PeckShield Inc. https://www.peckshield.com.


14/14 PeckShield Audit Report #: 2021-153


