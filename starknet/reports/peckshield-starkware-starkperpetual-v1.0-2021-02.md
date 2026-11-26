# **Smart Contract Audit Report**

### Conducted by PeckShield

As part of our due process, we retained PeckShield to audit our smart contracts prior to
launching our partnership with dYdX, a StarkEx scalability engine for perpetual trading, on
Ethereum Mainnet.


PeckShield has recently conducted their audit over a period of several weeks. Their audit has
revealed some minor issues, and the relevant issues were resolved to their satisfaction.


We are happy to share the key findings below, followed by the full report.

##### **Vulnerability Severity Classification**



High


Medium


Low

##### **Summary**



**Critical**


**High**


**Medium**


High



Medium


**Likelihood**



**High**


**Medium**



**Medium**


**Low**



**Low** **Low** **Informational**



Low



**Severity** **# of Findings**



**Critical**


**High**


**Medium**


**Low**


**Informational**


**Total**



**0**


**0**


**1**


**3**


**3**


**7**


##### **Key Findings**

**ID** **Severity** **Title** **Status**



**PVE-001**


**PVE-002**


**PVE-003**


**PVE-004**


**PVE-005**


**PVE-006**


**PVE-007**



**Low**


**Low**


**Medium**


**Low**


**Info.**


**Info.**


**Info.**



**FIXED**


**FIXED**


**FIXED**


**FIXED**


**FIXED**


**FIXED**


**FIXED**



**Suggested Solidity Compiler Version Upgrade**


**Improved assetType Enforcement**


**Lack Of Replay Protection Against Legitimate Freezes**


**Improved Sanity Checks in Users::registerUser()**


**Improved Sanity Checks in MainDispatcherBase::initialize()**


**Redundant Check Removals in UpdateState::rootUpdate()**


**Explicit Block of Logic Contract Initialization**


**<u>Confidential</u>**

#### **SMART CONTRACT AUDIT REPORT**

##### **for**

#### **STARKWARE INDUSTRIES LTD.**


**Prepared** **By:** **<u>Shuxiao</u>** **<u>Wang</u>**


**PeckShield**

**February** **21,** **2021**


1/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**

##### **Document Properties**


**<u><mark>Client</mark></u>** <u>StarkWare</u> <u>Industries</u> <u>Ltd.</u>
**<u><mark>Title</mark></u>** <u>Smart</u> <u>Contract</u> <u>Audit</u> <u>Report</u>
**<u><mark>Target</mark></u>** <u>StarkPerpetual</u>
**<u><mark>Version</mark></u>** <u>1.0</u>
**<u><mark>Author</mark></u>** <u>Xuxian</u> <u>Jiang</u>
**<u><mark>Auditors</mark></u>** <u>Xuxian</u> <u>Jiang,</u> <u>Xudong</u> <u>Shao</u>
**<u><mark>Reviewed</mark></u>** **<u><mark>by</mark></u>** <u>Jeff</u> <u>Liu</u>
**<u><mark>Approved</mark></u>** **<u><mark>by</mark></u>** <u>Xuxian</u> <u>Jiang</u>
**<u><mark>Classifcation</mark></u>** **i** <u>Confidential</u>

##### **Version Info**


**<u><mark>Version</mark></u>** **<u><mark>Date</mark></u>** **<u><mark>Author(s)</mark></u>** **<u><mark>Description</mark></u>**
<u>1.0</u> <u>February</u> <u>21,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Final</u> <u>Release</u>
<u>1.0-rc2</u> <u>February</u> <u>4,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Release</u> <u>Candidate</u> <u>#2</u>
<u>1.0-rc1</u> <u>February</u> <u>3,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Release</u> <u>Candidate</u> <u>#1</u>
<u>0.3</u> <u>January</u> <u>19,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Additional</u> <u>Findings</u> <u>#2</u>
<u>0.2</u> <u>January</u> <u>12,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Additional</u> <u>Findings</u> <u>#1</u>
<u>0.1</u> <u>January</u> <u>5,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Initial</u> <u>Draft</u>

##### **Contact**


For more information about this document and its contents, please contact PeckShield Inc.


**<u><mark>Name</mark></u>** <u>Shuxiao</u> <u>Wang</u>
**<u><mark>Phone</mark></u>** <u>+86</u> <u>173</u> <u>6454</u> <u>5338</u>
**<u><mark>Email</mark></u>** <u>contact@peckshield.com</u>


2/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**

##### **Contents**


**1** **Introduction** **4**

1.1 About StarkPerpetual . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

1.2 About PeckShield . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

1.3 Methodology . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

1.4 Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6


**2** **Findings** **10**

2.1 Summary . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

2.2 Key Findings . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11


**3** **Detailed** **Results** **12**

3.1 Suggested Solidity Compiler Version Upgrade . . . . . . . . . . . . . . . . . . . . . 12

3.2 Improved assetType Enforcement . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

3.3 Lack Of Replay Protection Against Legitimate Freezes . . . . . . . . . . . . . . . . . 17

3.4 Improved Sanity Checks in Users::registerUser() . . . . . . . . . . . . . . . . . . . . 20

3.5 Improved Sanity Checks in MainDispatcherBase::initialize() . . . . . . . . . . . . . . 22

3.6 Redundant Check Removal in UpdateState::rootUpdate() . . . . . . . . . . . . . . . 25

3.7 Explicit Block Of Logic Contract Initialization . . . . . . . . . . . . . . . . . . . . . 26


**4** **Conclusion** **29**


**References** **30**


3/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**

## **1 | Introduction**


Given the opportunity to review the design document and related source code of the **StarkPerpetual**

contracts, we in the report outline our systematic approach to evaluate potential security issues in

the smart contract implementation, expose possible semantic inconsistencies between smart contract

code and design document, and provide additional suggestions or recommendations for improvement.

Our results show that the given version of smart contracts can be further improved due to the presence

of several issues related to either security or performance. This document outlines our audit results.

##### **1.1 About StarkPerpetual**


`StarkEx` is a `STARK` -powered scalability engine for crypto exchanges. It uses cryptographic proofs

to attest to the validity of a batch of transactions (such as trades and transfers) and updates a

commitment to the state of the exchange on-chain. `StarkEx` allows an application to significantly scale

and improve its offering and is an enabler for a variety of unique applications. There are two versions

of `StarkEx` : One for spot trading ( `StarkExchange` ) and one for derivative trading ( `StarkPerpetual` ). The

first version allows exchanges to provide non-custodial spot trading at scale with high liquidity and

lower costs, while the second version expands the support to derivative trading. This audit covers

only the second version.

The basic information of StarkPerpetual is as follows:


Table 1.1: Basic Information of StarkPerpetual


**<u><mark>Item</mark></u>** **<u><mark>Description</mark></u>**
<u>Issuer</u> <u>StarkWare</u> <u>Industries</u> <u>Ltd.</u>
<u>Website</u> <u>https://starkware.co/</u>
<u>Type</u> <u>Ethereum</u> <u>Smart</u> <u>Contract</u>
<u>Platform</u> <u>Solidity</u>
<u>Audit</u> <u>Method</u> <u>Whitebox</u>
<u>Latest</u> <u>Audit</u> <u>Report</u> <u>February</u> <u>21,</u> <u>2021</u>


4/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


In the following, we show the Git repository of reviewed files and the commit hash value used in

this audit. Note this repository contains a number of sub-directories (e.g., `scalable-dex`, `evm-verifier`

, and `common-contracts` ) and this audit focuses on the `perpetual` sub-directory and related surrounding

contracts. However, the cryptographic proofs as well as the associated `assembly` implementations are

not part of this audit. Also, both versions of `StarkEx` use a proprietary tool to generate the dispatch
related mapping of supported functions (in so-called `subcontracts` ), and the mapping generation falls

out of the audit scope.


  - <u>https://github.com/starkware-libs/starkex2.0-contracts.git</u> (2a60039)


And this is the commit ID after all fixes for the issues found in the audit have been checked in:


  - <u>https://github.com/starkware-libs/starkex2.0-contracts.git</u> (b2cc6f9)

##### **1.2 About PeckShield**


PeckShield Inc. [7] is a leading blockchain security company with the goal of elevating the secu
rity, privacy, and usability of current blockchain ecosystems by offering top-notch, industry-leading

services and products (including the service of smart contract auditing). We are reachable at Telegram

<u>[(https://t.me/peckshield), Twitter (http://twitter.com/peckshield), or Email (contact@peckshield.com).](https://t.me/peckshield)</u>


Table 1.2: Vulnerability Severity Classification


_High_ Critical High Medium


_Medium_ <u>High</u> <u>Medium</u> <u>Low</u>


_Low_ <u>Medium</u> <u>Low</u> <u>Low</u>


_<u>High</u>_ _<u>Medium</u>_ _<u>Low</u>_


**Likelihood**

##### **1.3 Methodology**


To standardize the evaluation, we define the following terminology based on OWASP Risk Rating

Methodology [6]:


  - <u>Likelihood</u> represents how likely a particular vulnerability is to be uncovered and exploited in

the wild;


5/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


  - <u>Impact</u> measures the technical loss and business damage of a successful attack;


  - <u>Severity</u> demonstrates the overall criticality of the risk.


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

Enumeration (CWE-699) [5], which is a community-developed list of software weakness types to

better delineate and organize weaknesses around concepts frequently encountered in software devel
opment. Though some categories used in CWE-699 may not be relevant in smart contracts, we use

the CWE categories in Table 1.4 to classify our findings.

##### **1.4 Disclaimer**


Note that this security audit is not designed to replace functional tests required before any software

release, and does not give any warranties on finding all possible security issues of the given smart

contract(s) or blockchain software, i.e., the evaluation result does not guarantee the nonexistence

of any further findings of security issues. As one audit-based assessment cannot be considered


6/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**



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



7/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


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


8/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


comprehensive, we always recommend proceeding with several independent audits and a public bug

bounty program to ensure the security of smart contract(s). Last but not least, this security audit

should not be used as investment advice.


9/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**

## **2 | Findings**

##### **2.1 Summary**


Here is a summary of our findings after analyzing the StarkPerpetual implementation. During the

first phase of our audit, we study the smart contract source code and run our in-house static code

analyzer through the codebase. The purpose here is to statically identify known coding bugs, and

then manually verify (reject or confirm) issues reported by our tool. We further manually review

business logics, examine system operations, and place DeFi-related aspects under scrutiny to uncover

possible pitfalls and/or bugs.


**<u>Severity</u>** **<u>#</u>** **<u>of</u>** **<u>Findings</u>**

<u>Critical</u> <u>0</u>

<u>High</u> <u>0</u>

<u>Medium</u> <u>1</u>

<u>Low</u> <u>3</u>

<u>Informational</u> <u>3</u>

<u>Total</u> <u>7</u>


We have so far identified a list of potential issues: some of them involve subtle corner cases

that might not be previously thought of, while others refer to unusual interactions among multiple

contracts. For each uncovered issue, we have therefore developed test cases for reasoning, reproduc
tion, and/or verification. After further analysis and internal discussion, we determined a few issues

of varying severities that need to be brought up and paid more attention to, which are categorized in

the above table. More information can be found in the next subsection, and the detailed discussions

of each of them are in Section 3.


10/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**

##### **2.2 Key Findings**


Overall, these smart contracts are well-designed and engineered, though the implementation can

be improved by resolving the identified issues (shown in Table 2.1), including 1 medium-severity

vulnerability, 3 low-severity vulnerabilities, and 3 informational recommendations.


Table 2.1: Key Audit Findings of StarkPerpetual Protocol


**<u><mark>ID</mark></u>** **<u><mark>Severity</mark></u>** **<u><mark>Title</mark></u>** **<u><mark>Category</mark></u>** **<u><mark>Status</mark></u>**
<u>PVE-001</u> <u>Low</u> <u>Suggested Solidity Compiler Version Upgrade</u> <u>Coding</u> <u>Practices</u> <u>Fixed</u>
<u>PVE-002</u> <u>Low</u> <u>Improved</u> <u>assetType</u> <u>Enforcement</u> <u>Business</u> <u>Logic</u> <u>Fixed</u>
<u>PVE-003</u> <u>Medium</u> <u>Lack</u> <u>Of</u> <u>Replay</u> <u>Protection</u> <u>Against</u> <u>Legiti-</u> <u>Business</u> <u>Logic</u> <u>Fixed</u>
<u>mate</u> <u>Freezes</u>



<u>PVE-004</u> <u>Low</u> <u>Improved</u> <u>Sanity</u> <u>Checks</u> <u>in</u>
<u>Users::registerUser()</u>

<u>PVE-005</u> <u>Informational</u> <u>Improved</u> <u>Sanity</u> <u>Checks</u> <u>in</u> <u>MainDis-</u>
<u>patcherBase::initialize()</u>

<u>PVE-006</u> <u>Informational</u> <u>Redundant</u> <u>Check</u> <u>Removal</u> <u>in</u> <u>UpdateS-</u>
<u>tate::rootUpdate()</u>



<u>Business</u> <u>Logic</u> <u>Fixed</u>


<u>Business</u> <u>Logic</u> <u>Fixed</u>


<u>Coding</u> <u>Practices</u> <u>Fixed</u>



<u>PVE-007</u> <u>Informational</u> <u>Explicit Block Of Logic Contract Initialization</u> <u>Business</u> <u>Logic</u> <u>Fixed</u>


Beside the identified issues, we emphasize that for any user-facing applications and services, it is

always important to develop necessary risk-control mechanisms and make contingency plans, which

may need to be exercised before the mainnet deployment. The risk-control mechanisms should kick

in at the very moment when the contracts are being deployed on mainnet. Please refer to Section 3

for details.


11/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


## **3 | Detailed Results**

##### **3.1 Suggested Solidity Compiler Version Upgrade**




  - ID: PVE-001

  - Severity: Low

  - Likelihood: Low

  - Impact: Low


**Description**




- Target: `Multiple` `Contracts`

- Category: Coding Practices [3]

- CWE subcategory: CWE-1116 [1]



In StarkPerpetual, the current implementation chooses the following version pragma: `pragma` `solidity`

`^0.5.2` . The intention is to allow for the compilation with the `Solidity` compiler from version 0 _._ 5 _._ 2

(inclusive) up to 0 _._ 6 _._ 0 (exclusive). As a rule of thumb, we strongly suggest the deployment of

contracts with the same compiler version and flags that they have been tested the most with. With

that, locking the pragma is helpful in ensuring that contracts do not accidentally get deployed using

untested compiler versions.

In the meantime, it is important to keep in mind that smart contracts as a whole are still in an

early, but exciting stage of development. Often times, we observe breaking upgrades in the `Solidity`

compiler or the discovery of unintended bugs in recent compilers. <sup>1</sup> Due to the fact that compiler

upgrades might bring unexpected compatibility or inter-version consistencies, it is always suggested

to use fixed compiler versions whenever possible. As an example, we highly encourage to explicitly

indicate the Solidity compiler version, e.g., `pragma` `solidity` `^0.5.2` instead of `pragma` `solidity` `^0.5.2` .

However, it comes to our attention that the default compiler version 0 _._ 5 _._ 2 has a number of bugs,

i.e., `privateCanBeOverridden`, `SignedArrayStorageCopy`, `ABIEncoderV2StorageArrayWithMultiSlotElement`,

`DynamicConstructorArgumentsClippedABIV2`, `UninitializedFunctionPointerInConstructor`,

`IncorrectEventSignatureInLibraries`, and `ABIEncoderV2PackedStorage` . For each specific bug, we out
line below a brief summary. A full list of current known bugs of `Solidity` compiler can be found at


1Note that a new released compiler may have higher risks of undiscovered bugs.


12/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


the following link: `[https://github.com/ethereum/solidity/blob/develop/docs/bugs.json](https://github.com/ethereum/solidity/blob/develop/docs/bugs.json)` .


1 <mark>{</mark>
2 <mark>`"name"`</mark> <mark>:</mark> <mark>`" privateCanBeOverridden "`</mark> <mark>,</mark>
3 <mark>`"summary"`</mark> <mark>:</mark> <mark>`"Private`</mark> <mark>`methods`</mark> <mark>`can`</mark> <mark>`be`</mark> <mark>`overridden`</mark> <mark>`by`</mark> <mark>`inheriting`</mark> <mark>`contracts."`</mark> <mark>,</mark>
4 <mark>`" description "`</mark> <mark>:</mark> <mark>`"While`</mark> <mark>`private`</mark> <mark>`methods`</mark> <mark>`of`</mark> <mark>`base`</mark> <mark>`contracts`</mark> <mark>`are`</mark> <mark>`not`</mark> <mark>`visible`</mark> <mark>`and`</mark>
```
          cannot be called directly from the derived contract, it is still possible to
           declare a function of the same name and type and thus change the behaviour
```

<mark>`of`</mark> <mark>`the`</mark> <mark>`base`</mark> <mark>`contract ’s`</mark> <mark>`function."`</mark> <mark>,</mark>
5 <mark>`" introduced "`</mark> <mark>:</mark> <mark>`"0.3.0"`</mark> <mark>,</mark>
6 <mark>`"fixed"`</mark> <mark>:</mark> <mark>`"0.5.17"`</mark> <mark>,</mark>
7 <mark>`"severity"`</mark> <mark>:</mark> <mark>`"low"`</mark>
8 <mark>},</mark>


10 <mark>{</mark>
11 <mark>`"name"`</mark> <mark>:</mark> <mark>`" SignedArrayStorageCopy "`</mark> <mark>,</mark>
12 <mark>`"summary"`</mark> <mark>:</mark> <mark>`"Assigning`</mark> <mark>`an`</mark> <mark>`array`</mark> <mark>`of`</mark> <mark>`signed`</mark> <mark>`integers`</mark> <mark>`to`</mark> <mark>`a`</mark> <mark>`storage`</mark> <mark>`array`</mark> <mark>`of`</mark>
<mark>`different`</mark> <mark>`type`</mark> <mark>`can`</mark> <mark>`lead`</mark> <mark>`to`</mark> <mark>`data`</mark> <mark>`corruption`</mark> <mark>`in`</mark> <mark>`that`</mark> <mark>`array."`</mark> <mark>,</mark>
13 <mark>`" description "`</mark> <mark>:</mark> <mark>`"In`</mark> <mark>`two ’s`</mark> <mark>`complement,`</mark> <mark>`negative`</mark> <mark>`integers`</mark> <mark>`have`</mark> <mark>`their`</mark> <mark>`higher`</mark> <mark>`order`</mark>
```
          bits set. In order to fit into a shared storage slot, these have to be set
          to zero. When a conversion is done at the same time, the bits to set to zero
           were incorrectly determined from the source and not the target type. This
```

<mark>`means`</mark> <mark>`that`</mark> <mark>`such`</mark> <mark>`copy`</mark> <mark>`operations`</mark> <mark>`can`</mark> <mark>`lead`</mark> <mark>`to`</mark> <mark>`incorrect`</mark> <mark>`values`</mark> <mark>`being`</mark> <mark>`stored."`</mark> <mark>,</mark>
14 <mark>`"link"`</mark> <mark>:</mark> <mark>`"https :// blog.ethereum.org /2019/06/25/ solidity -storage -array -bugs/"`</mark> <mark>,</mark>
15 <mark>`" introduced "`</mark> <mark>:</mark> <mark>`"0.4.7"`</mark> <mark>,</mark>
16 <mark>`"fixed"`</mark> <mark>:</mark> <mark>`"0.5.10"`</mark> <mark>,</mark>
17 <mark>`"severity"`</mark> <mark>:</mark> <mark>`"low/medium"`</mark>
18 <mark>},</mark>


20 <mark>{</mark>
21 <mark>`"name"`</mark> <mark>:</mark> <mark>`" ABIEncoderV2StorageArrayWithMultiSlotElement "`</mark> <mark>,</mark>
22 <mark>`"summary"`</mark> <mark>:</mark> <mark>`"Storage`</mark> <mark>`arrays`</mark> <mark>`containing`</mark> <mark>`structs`</mark> <mark>`or`</mark> <mark>`other`</mark> <mark>`statically -sized`</mark> <mark>`arrays`</mark>
```
          are not read properly when directly encoded in external function calls or in
```

<mark>`abi.encode *."`</mark> <mark>,</mark>
23 <mark>`" description "`</mark> <mark>:</mark> <mark>`"When`</mark> <mark>`storage`</mark> <mark>`arrays`</mark> <mark>`whose`</mark> <mark>`elements`</mark> <mark>`occupy`</mark> <mark>`more`</mark> <mark>`than`</mark> <mark>`a`</mark> <mark>`single`</mark>
```
          storage slot are directly encoded in external function calls or using abi.
          encode*, their elements are read in an overlapping manner, i.e. the element
          pointer is not properly advanced between reads. This is not a problem when
          the storage data is first copied to a memory variable or if the storage
```

<mark>`array`</mark> <mark>`only`</mark> <mark>`contains`</mark> <mark>`value`</mark> <mark>`types`</mark> <mark>`or`</mark> <mark>`dynamically -sized`</mark> <mark>`arrays."`</mark> <mark>,</mark>
24 <mark>`"link"`</mark> <mark>:</mark> <mark>`"https :// blog.ethereum.org /2019/06/25/ solidity -storage -array -bugs/"`</mark> <mark>,</mark>
25 <mark>`" introduced "`</mark> <mark>:</mark> <mark>`"0.4.16"`</mark> <mark>,</mark>
26 <mark>`"fixed"`</mark> <mark>:</mark> <mark>`"0.5.10"`</mark> <mark>,</mark>
27 <mark>`"severity"`</mark> <mark>:</mark> <mark>`"low"`</mark> <mark>,</mark>
28 <mark>`" conditions "`</mark> <mark>:</mark> <mark>{</mark>
29 <mark>`" ABIEncoderV2 "`</mark> <mark>:</mark> **<mark>true</mark>**
30 <mark>}</mark>
31 <mark>},</mark>


33 <mark>{</mark>
34 <mark>`"name"`</mark> <mark>:</mark> <mark>`" DynamicConstructorArgumentsClippedABIV2 "`</mark> <mark>,</mark>
35 <mark>`"summary"`</mark> <mark>:</mark> <mark>`"A`</mark> <mark>`contract ’s`</mark> <mark>`constructor`</mark> <mark>`that`</mark> <mark>`takes`</mark> <mark>`structs`</mark> <mark>`or`</mark> <mark>`arrays`</mark> <mark>`that`</mark> <mark>`contain`</mark>
<mark>`dynamically -sized`</mark> <mark>`arrays`</mark> <mark>`reverts`</mark> <mark>`or`</mark> <mark>`decodes`</mark> <mark>`to`</mark> <mark>`invalid`</mark> <mark>`data."`</mark> <mark>,</mark>


13/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


36 <mark>`" description "`</mark> <mark>:</mark> <mark>`"During`</mark> <mark>`construction`</mark> <mark>`of`</mark> <mark>`a`</mark> <mark>`contract,`</mark> <mark>`constructor`</mark> <mark>`parameters`</mark> <mark>`are`</mark>
```
          copied from the code section to memory for decoding. The amount of bytes to
          copy was calculated incorrectly in case all parameters are statically -sized
          but contain dynamically -sized arrays as struct members or inner arrays. Such
```

<mark>`types`</mark> <mark>`are`</mark> <mark>`only`</mark> <mark>`available`</mark> <mark>`if`</mark> <mark>`ABIEncoderV2`</mark> <mark>`is`</mark> <mark>`activated."`</mark> <mark>,</mark>
37 <mark>`" introduced "`</mark> <mark>:</mark> <mark>`"0.4.16"`</mark> <mark>,</mark>
38 <mark>`"fixed"`</mark> <mark>:</mark> <mark>`"0.5.9"`</mark> <mark>,</mark>
39 <mark>`"severity"`</mark> <mark>:</mark> <mark>`"very`</mark> <mark>`low"`</mark> <mark>,</mark>
40 <mark>`" conditions "`</mark> <mark>:</mark> <mark>{</mark>
41 <mark>`" ABIEncoderV2 "`</mark> <mark>:</mark> **<mark>true</mark>**
42 <mark>}</mark>
43 <mark>},</mark>


45 <mark>{</mark>
46 <mark>`"name"`</mark> <mark>:</mark> <mark>`" UninitializedFunctionPointerInConstructor "`</mark> <mark>,</mark>
47 <mark>`"summary"`</mark> <mark>:</mark> <mark>`"Calling`</mark> <mark>`uninitialized`</mark> <mark>`internal`</mark> <mark>`function`</mark> <mark>`pointers`</mark> <mark>`created`</mark> <mark>`in`</mark> <mark>`the`</mark>
<mark>`constructor`</mark> <mark>`does`</mark> <mark>`not`</mark> <mark>`always`</mark> <mark>`revert`</mark> <mark>`and`</mark> <mark>`can`</mark> <mark>`cause`</mark> <mark>`unexpected`</mark> <mark>`behaviour."`</mark> <mark>,</mark>
48 <mark>`" description "`</mark> <mark>:</mark> <mark>`" Uninitialized`</mark> <mark>`internal`</mark> <mark>`function`</mark> <mark>`pointers`</mark> <mark>`point`</mark> <mark>`to`</mark> <mark>`a`</mark> <mark>`special`</mark>
```
          piece of code that causes a revert when called. Jump target positions are
          different during construction and after deployment, but the code for setting
```

<mark>`this`</mark> <mark>`special`</mark> <mark>`jump`</mark> <mark>`target`</mark> <mark>`only`</mark> <mark>`considered`</mark> <mark>`the`</mark> <mark>`situation`</mark> <mark>`after`</mark> <mark>`deployment ."`</mark> <mark>,</mark>
49 <mark>`" introduced "`</mark> <mark>:</mark> <mark>`"0.5.0"`</mark> <mark>,</mark>
50 <mark>`"fixed"`</mark> <mark>:</mark> <mark>`"0.5.8"`</mark> <mark>,</mark>
51 <mark>`"severity"`</mark> <mark>:</mark> <mark>`"very`</mark> <mark>`low"`</mark>
52 <mark>},</mark>


54 <mark>{</mark>
55 <mark>`"name"`</mark> <mark>:</mark> <mark>`" IncorrectEventSignatureInLibraries "`</mark> <mark>,</mark>
56 <mark>`"summary"`</mark> <mark>:</mark> <mark>`"Contract`</mark> <mark>`types`</mark> <mark>`used`</mark> <mark>`in`</mark> <mark>`events`</mark> <mark>`in`</mark> <mark>`libraries`</mark> <mark>`cause`</mark> <mark>`an`</mark> <mark>`incorrect`</mark> <mark>`event`</mark>
<mark>`signature`</mark> <mark>`hash"`</mark> <mark>,</mark>
57 <mark>`" description "`</mark> <mark>:</mark> <mark>`"Instead`</mark> <mark>`of`</mark> <mark>`using`</mark> <mark>`the`</mark> <mark>`type`</mark> <mark>`‘address ‘`</mark> <mark>`in`</mark> <mark>`the`</mark> <mark>`hashed`</mark> <mark>`signature,`</mark> <mark>`the`</mark>
<mark>`actual`</mark> <mark>`contract`</mark> <mark>`name`</mark> <mark>`was`</mark> <mark>`used,`</mark> <mark>`leading`</mark> <mark>`to`</mark> <mark>`a`</mark> <mark>`wrong`</mark> <mark>`hash`</mark> <mark>`in`</mark> <mark>`the`</mark> <mark>`logs."`</mark> <mark>,</mark>
58 <mark>`" introduced "`</mark> <mark>:</mark> <mark>`"0.5.0"`</mark> <mark>,</mark>
59 <mark>`"fixed"`</mark> <mark>:</mark> <mark>`"0.5.8"`</mark> <mark>,</mark>
60 <mark>`"severity"`</mark> <mark>:</mark> <mark>`"very`</mark> <mark>`low"`</mark>
61 <mark>},</mark>


63 <mark>{</mark>
64 <mark>`"name"`</mark> <mark>:</mark> <mark>`" ABIEncoderV2PackedStorage "`</mark> <mark>,</mark>
65 <mark>`"summary"`</mark> <mark>:</mark> <mark>`"Storage`</mark> <mark>`structs`</mark> <mark>`and`</mark> <mark>`arrays`</mark> <mark>`with`</mark> <mark>`types`</mark> <mark>`shorter`</mark> <mark>`than`</mark> <mark>`32`</mark> <mark>`bytes`</mark> <mark>`can`</mark>
```
          cause data corruption if encoded directly from storage using the
```

<mark>`experimental`</mark> <mark>`ABIEncoderV2 ."`</mark> <mark>,</mark>
66 <mark>`" description "`</mark> <mark>:</mark> <mark>`"Elements`</mark> <mark>`of`</mark> <mark>`structs`</mark> <mark>`and`</mark> <mark>`arrays`</mark> <mark>`that`</mark> <mark>`are`</mark> <mark>`shorter`</mark> <mark>`than`</mark> <mark>`32`</mark> <mark>`bytes`</mark>
```
          are not properly decoded from storage when encoded directly (i.e. not via a
          memory type) using ABIEncoderV2 . This can cause corruption in the values
```

<mark>`themselves`</mark> <mark>`but`</mark> <mark>`can`</mark> <mark>`also`</mark> <mark>`overwrite`</mark> <mark>`other`</mark> <mark>`parts`</mark> <mark>`of`</mark> <mark>`the`</mark> <mark>`encoded`</mark> <mark>`data."`</mark> <mark>,</mark>
67 <mark>`"link"`</mark> <mark>:</mark> <mark>`"https :// blog.ethereum.org /2019/03/26/ solidity -optimizer -and -`</mark>
<mark>`abiencoderv2 -bug/"`</mark> <mark>,</mark>
68 <mark>`" introduced "`</mark> <mark>:</mark> <mark>`"0.5.0"`</mark> <mark>,</mark>
69 <mark>`"fixed"`</mark> <mark>:</mark> <mark>`"0.5.7"`</mark> <mark>,</mark>
70 <mark>`"severity"`</mark> <mark>:</mark> <mark>`"low"`</mark> <mark>,</mark>
71 <mark>`" conditions "`</mark> <mark>:</mark> <mark>{</mark>


14/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


72 <mark>`" ABIEncoderV2 "`</mark> <mark>:</mark> **<mark>true</mark>**
73 <mark>}</mark>
74 <mark>}</mark>

Listing 3.1: A List Of Known Bugs in **Solidity** Compiler Version 0 _._ 5 _._ 2


**Recommendation** Upgrade the `solidity` compiler version to `0.6.12` .


**Status** This issue has been addressed by upgrading the compiler version to `^0.6.11` .

##### **3.2 Improved assetType Enforcement**




  - ID: PVE-002

  - Severity: Low

  - Likelihood: Low

  - Impact: Low


**Description**




- Target: `Multiple` `Contracts`

- Category: Business Logic [4]

- CWE subcategory: CWE-841 [2]



The StarkPerpetual protocol defines its standard in encapsulating and processing supported as
sets with the notion of `assetType` and `quantization` . In particular, there are in total five self
explanatory `assetType` : `ETH_SELECTOR`, `ERC20_SELECTOR`, `ERC721_SELECTOR`, `MINTABLE_ERC20_SELECTOR`, and

`MINTABLE_ERC721_SELECTOR` .

To elaborate, we show below the `deposit()` routine that handles the user deposits of assets

with two `assetType` : `ETH_SELECTOR` and `ERC20_SELECTOR` . However, per line 154, the routine is pro
grammed to only validate they are not `isMintableAssetType()`, i.e., `MINTABLE_ERC20_SELECTOR`, and

`MINTABLE_ERC721_SELECTOR` . In other words, the validation is insufficient in permitting `ERC721_SELECTOR`

assets.


143 **<mark>function</mark>** <mark>d e p o s i t (</mark>
144 **<mark>uint256</mark>** <mark>starkKey</mark> <mark>,</mark>
145 **<mark>uint256</mark>** <mark>assetType</mark> <mark>,</mark>
146 **<mark>uint256</mark>** <mark>v a u l t I d</mark> <mark>,</mark>
147 **<mark>uint256</mark>** <mark>quantizedAmount</mark>
148 <mark>)</mark> **<mark>p u b l i c</mark>** <mark>notFrozen ()</mark>
149 <mark>{</mark>
150 <mark>`//`</mark> <mark>`No`</mark> <mark>`need`</mark> <mark>`to`</mark> <mark>`verify`</mark> <mark>`amount`</mark> <mark>`>`</mark> <mark>`0,`</mark> <mark>`a`</mark> <mark>`deposit`</mark> <mark>`with`</mark> <mark>`amount`</mark> <mark>`=`</mark> <mark>`0`</mark> <mark>`can`</mark> <mark>`be`</mark> <mark>`used`</mark> <mark>`to`</mark> <mark>`undo`</mark>
```
           cancellation .
```

151 **<mark>r e q u i r e</mark>** <mark>( v a u l t I d</mark> <mark><=</mark> <mark>STARKEX_MAX_VAULT_ID,</mark> <mark>`" OUT_OF_RANGE_VAULT_ID "`</mark> <mark>) ;</mark>
152 <mark>`//`</mark> <mark>`starkKey`</mark> <mark>`must`</mark> <mark>`be`</mark> <mark>`registered.`</mark>
153 **<mark>r e q u i r e</mark>** <mark>( ethKeys [ starkKey ]</mark> <mark>!=</mark> <mark>ZERO_ADDRESS,</mark> <mark>`" INVALID_STARK_KEY "`</mark> <mark>) ;</mark>
154 **<mark>r e q u i r e</mark>** <mark>( !</mark> <mark>isMintableAssetType ( assetType )</mark> <mark>,</mark> <mark>`" MINTABLE_ASSET_TYPE "`</mark> <mark>) ;</mark>
155 **<mark>uint256</mark>** <mark>a s s e t I d</mark> <mark>=</mark> <mark>assetType</mark> <mark>;</mark>


15/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


157 <mark>`//`</mark> <mark>`Update`</mark> <mark>`the`</mark> <mark>`balance.`</mark>
158 <mark>pendingDeposits</mark> <mark>[</mark> <mark>starkKey</mark> <mark>] [</mark> <mark>a s s e t I d</mark> <mark>] [</mark> <mark>v a u l t I d</mark> <mark>]</mark> <mark>+=</mark> <mark>quantizedAmount ;</mark>
159 **<mark>r e q u i r e</mark>** <mark>(</mark>
160 <mark>pendingDeposits</mark> <mark>[</mark> <mark>starkKey</mark> <mark>] [</mark> <mark>a s s e t I d</mark> <mark>] [</mark> <mark>v a u l t I d</mark> <mark>]</mark> <mark>>=</mark> <mark>quantizedAmount</mark> <mark>,</mark>
161 <mark>`" DEPOSIT_OVERFLOW "`</mark>
162 <mark>) ;</mark>


164 <mark>`//`</mark> <mark>`Disable`</mark> <mark>`the`</mark> <mark>`cancellationRequest`</mark> <mark>`timeout`</mark> <mark>`when`</mark> <mark>`users`</mark> <mark>`deposit`</mark> <mark>`into`</mark> <mark>`their`</mark> <mark>`own`</mark>
```
           account.
```

165 **<mark>i f</mark>** <mark>( isMsgSenderStarkKeyOwner ( starkKey )</mark> <mark>&&</mark>
166 <mark>c a n c e l l a t i o n R e q u e s t s</mark> <mark>[ starkKey</mark> <mark>] [</mark> <mark>a s s e t I d</mark> <mark>] [</mark> <mark>v a u l t I d</mark> <mark>]</mark> <mark>!=</mark> <mark>0)</mark> <mark>{</mark>
167 **<mark>delete</mark>** <mark>c a n c e l l a t i o n R e q u e s t s</mark> <mark>[ starkKey</mark> <mark>] [</mark> <mark>a s s e t I d</mark> <mark>] [</mark> <mark>v a u l t I d</mark> <mark>] ;</mark>
168 <mark>}</mark>


170 <mark>`//`</mark> <mark>`Transfer`</mark> <mark>`the`</mark> <mark>`tokens`</mark> <mark>`to`</mark> <mark>`the`</mark> <mark>`Deposit`</mark> <mark>`contract.`</mark>
171 <mark>t r a n s f e r I n</mark> <mark>( assetType</mark> <mark>,</mark> <mark>quantizedAmount ) ;</mark>


173 <mark>`//`</mark> <mark>`Log`</mark> <mark>`event.`</mark>
174 **<mark>emit</mark>** <mark>LogDeposit (</mark>
175 **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>,</mark>
176 <mark>starkKey</mark> <mark>,</mark>
177 <mark>v a u l t I d</mark> <mark>,</mark>
178 <mark>assetType</mark> <mark>,</mark>
179 <mark>fromQuantized ( assetType</mark> <mark>,</mark> <mark>quantizedAmount )</mark> <mark>,</mark>
180 <mark>quantizedAmount</mark>
181 <mark>) ;</mark>
182 <mark>}</mark>


Listing 3.2: Deposits :: deposit()


For those assets of the `ERC721_SELECTOR` type, the protocol defines its own handler – `depositNft()` .

However, it is also hardcoded to validate `require(!isMintableAssetType(assetType),` `"MINTABLE_ASSET_TYPE`

`")` (line 116).


106 **<mark>function</mark>** <mark>d e p o s i t N f t (</mark>
107 **<mark>uint256</mark>** <mark>starkKey</mark> <mark>,</mark>
108 **<mark>uint256</mark>** <mark>assetType</mark> <mark>,</mark>
109 **<mark>uint256</mark>** <mark>v a u l t I d</mark> <mark>,</mark>
110 **<mark>uint256</mark>** <mark>tokenId</mark>
111 <mark>)</mark> **<mark>external</mark>** <mark>notFrozen ()</mark>
112 <mark>{</mark>
113 **<mark>r e q u i r e</mark>** <mark>( v a u l t I d</mark> <mark><=</mark> <mark>STARKEX_MAX_VAULT_ID,</mark> <mark>`" OUT_OF_RANGE_VAULT_ID "`</mark> <mark>) ;</mark>
114 <mark>`//`</mark> <mark>`starkKey`</mark> <mark>`must`</mark> <mark>`be`</mark> <mark>`registered.`</mark>
115 **<mark>r e q u i r e</mark>** <mark>( ethKeys [ starkKey ]</mark> <mark>!=</mark> <mark>ZERO_ADDRESS,</mark> <mark>`" INVALID_STARK_KEY "`</mark> <mark>) ;</mark>
116 **<mark>r e q u i r e</mark>** <mark>( !</mark> <mark>isMintableAssetType ( assetType )</mark> <mark>,</mark> <mark>`" MINTABLE_ASSET_TYPE "`</mark> <mark>) ;</mark>
117 **<mark>uint256</mark>** <mark>a s s e t I d</mark> <mark>=</mark> <mark>c a l c u l a t e N f t A s s e t I d ( assetType</mark> <mark>,</mark> <mark>tokenId ) ;</mark>


119 <mark>`//`</mark> <mark>`Update`</mark> <mark>`the`</mark> <mark>`balance.`</mark>
120 <mark>pendingDeposits</mark> <mark>[</mark> <mark>starkKey</mark> <mark>] [</mark> <mark>a s s e t I d</mark> <mark>] [</mark> <mark>v a u l t I d</mark> <mark>]</mark> <mark>=</mark> <mark>1 ;</mark>


122 <mark>`//`</mark> <mark>`Disable`</mark> <mark>`the`</mark> <mark>`cancellationRequest`</mark> <mark>`timeout`</mark> <mark>`when`</mark> <mark>`users`</mark> <mark>`deposit`</mark> <mark>`into`</mark> <mark>`their`</mark> <mark>`own`</mark>
```
           account.

```

16/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


123 **<mark>i f</mark>** <mark>( isMsgSenderStarkKeyOwner ( starkKey )</mark> <mark>&&</mark>
124 <mark>c a n c e l l a t i o n R e q u e s t s</mark> <mark>[ starkKey</mark> <mark>] [</mark> <mark>a s s e t I d</mark> <mark>] [</mark> <mark>v a u l t I d</mark> <mark>]</mark> <mark>!=</mark> <mark>0)</mark> <mark>{</mark>
125 **<mark>delete</mark>** <mark>c a n c e l l a t i o n R e q u e s t s</mark> <mark>[ starkKey</mark> <mark>] [</mark> <mark>a s s e t I d</mark> <mark>] [</mark> <mark>v a u l t I d</mark> <mark>] ;</mark>
126 <mark>}</mark>


128 <mark>`//`</mark> <mark>`Transfer`</mark> <mark>`the`</mark> <mark>`tokens`</mark> <mark>`to`</mark> <mark>`the`</mark> <mark>`Deposit`</mark> <mark>`contract.`</mark>
129 <mark>t r a n s f e r I n N f t ( assetType</mark> <mark>,</mark> <mark>tokenId ) ;</mark>


131 <mark>`//`</mark> <mark>`Log`</mark> <mark>`event.`</mark>
132 **<mark>emit</mark>** <mark>LogNftDeposit (</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>,</mark> <mark>starkKey</mark> <mark>,</mark> <mark>v a u l t I d</mark> <mark>,</mark> <mark>assetType</mark> <mark>,</mark> <mark>tokenId</mark> <mark>,</mark> <mark>a s s e t I d ) ;</mark>
133 <mark>}</mark>


Listing 3.3: Deposits :: depositNft()


Note two other routines `withdraw()` and `withdrawTo()` can be further enforced to accepts tokens

of `ETH_SELECTOR` or `ERC20_SELECTOR` . And others `withdrawNft()` and `withdrawNftTo()` only take assets

with the `assetType` of `ERC721_SELECTOR` .


**Recommendation** Validate the given `assetType` so that only the intended types are accepted.


**Status** The issue has been fixed by the following commit: `[6d7d399.](https://github.com/starkware-libs/starkex2.0-contracts/commit/6d7d399c59a0090ff141a542523f8862fef60f0a)`

##### **3.3 Lack Of Replay Protection Against Legitimate Freezes**




  - ID: PVE-003

  - Severity: Medium

  - Likelihood: Low

  - Impact: High


**Description**




- Target: `Multiple` `Contracts`

- Category: Business Logic [4]

- CWE subcategory: CWE-841 [2]



The StarkPerpetual protocol has a unique feature in allowing any user to opt to perform a forced

action on a given off-chain vault. Failure of the off-chain exchange to service a forced action request

within a given time frame gives the user the option to freeze the exchange, hence disabling the ability

to update its state.

In the following, we use the `forcedTradeRequest()` function as an example. For elaboration, we

show its code snippet below. It implements a rather straightforward logic in firstly validating the

given input arguments, next recording the forced trade request (via `setForcedTradeRequest()`   - line

55), and finally validating the trading peer’s signature (via `validatePartyBSignature()`   - line 68).


65 <mark>`//`</mark> <mark>`NOLINTNEXTLINE :`</mark> <mark>`uninitialized -state.`</mark>
66 **<mark>function</mark>** <mark>forcedTradeRequest (</mark>
67 **<mark>uint256</mark>** <mark>starkKeyA</mark> <mark>,</mark>
68 **<mark>uint256</mark>** <mark>starkKeyB</mark> <mark>,</mark>


17/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


69 **<mark>uint256</mark>** <mark>vaultIdA</mark> <mark>,</mark>
70 **<mark>uint256</mark>** <mark>vaultIdB</mark> <mark>,</mark>
71 **<mark>uint256</mark>** <mark>c o l l a t e r a l A s s e t I d</mark> <mark>,</mark>
72 **<mark>uint256</mark>** <mark>s y n t h e t i c A s s e t I d</mark> <mark>,</mark>
73 **<mark>uint256</mark>** <mark>amountCollateral</mark> <mark>,</mark>
74 **<mark>uint256</mark>** <mark>amountSynthetic</mark> <mark>,</mark>
75 **<mark>bool</mark>** <mark>a I s B u y i n g S y n t h e t i c</mark> <mark>,</mark>
76 **<mark>uint256</mark>** <mark>nonce</mark> <mark>,</mark>
77 **<mark>bytes</mark>** <mark>c a l l d a t a</mark> <mark>s i g n a t u r e</mark>
78 <mark>)</mark> **<mark>external</mark>** <mark>notFrozen ()</mark> <mark>isSenderStarkKey ( starkKeyA )</mark> <mark>{</mark>
79 **<mark>r e q u i r e</mark>** <mark>( v a u l t I d A</mark> <mark><</mark> <mark>PERPETUAL_POSITION_ID_UPPER_BOUND,</mark> <mark>`" OUT_OF_RANGE_POSITION_ID "`</mark>
<mark>) ;</mark>
80 **<mark>r e q u i r e</mark>** <mark>( v a u l t I d B</mark> <mark><</mark> <mark>PERPETUAL_POSITION_ID_UPPER_BOUND,</mark> <mark>`" OUT_OF_RANGE_POSITION_ID "`</mark>
<mark>) ;</mark>


82 **<mark>r e q u i r e</mark>** <mark>(</mark> <mark>c o l l a t e r a l A s s e t I d</mark> <mark>==</mark> <mark>systemAssetType</mark> <mark>,</mark> <mark>`" SYSTEM_ASSET_NOT_IN_TRADE "`</mark> <mark>) ;</mark>
83 **<mark>r e q u i r e</mark>** <mark>(</mark> <mark>c o l l a t e r a l A s s e t I d</mark> <mark>!=</mark> **<mark>uint256</mark>** <mark>(0 x0 )</mark> <mark>,</mark> <mark>`" SYSTEM_ASSET_NOT_SET "`</mark> <mark>) ;</mark>
84 **<mark>r e q u i r e</mark>** <mark>(</mark> <mark>c o l l a t e r a l A s s e t I d</mark> <mark>!=</mark> <mark>s y n t h e t i c A s s e t I d</mark> <mark>,</mark> <mark>`" IDENTICAL_ASSETS "`</mark> <mark>) ;</mark>
85 **<mark>r e q u i r e</mark>** <mark>( c o n f i g u r a t i o n H a s h</mark> <mark>[</mark> <mark>s y n t h e t i c A s s e t I d</mark> <mark>]</mark> <mark>!=</mark> **<mark>bytes32</mark>** <mark>(0 x0 )</mark> <mark>,</mark> <mark>`" UNKNOWN_ASSET "`</mark> <mark>) ;</mark>
86 **<mark>r e q u i r e</mark>** <mark>( a m o u n t C o l l a t e r a l</mark> <mark><</mark> <mark>PERPETUAL_AMOUNT_UPPER_BOUND,</mark> <mark>`" ILLEGAL_AMOUNT "`</mark> <mark>) ;</mark>
87 **<mark>r e q u i r e</mark>** <mark>( amountSynthetic</mark> <mark><</mark> <mark>PERPETUAL_AMOUNT_UPPER_BOUND,</mark> <mark>`" ILLEGAL_AMOUNT "`</mark> <mark>) ;</mark>
88 **<mark>r e q u i r e</mark>** <mark>( nonce</mark> <mark><</mark> <mark>K_MODULUS,</mark> <mark>`" INVALID_NONCE_VALUE "`</mark> <mark>) ;</mark>


90 <mark>`//`</mark> <mark>`Start`</mark> <mark>`timer`</mark> <mark>`on`</mark> <mark>`escape`</mark> <mark>`request.`</mark>
91 <mark>setForcedTradeRequest (</mark>
92 <mark>starkKeyA</mark> <mark>,</mark>
93 <mark>starkKeyB</mark> <mark>,</mark>
94 <mark>vaultIdA</mark> <mark>,</mark>
95 <mark>vaultIdB</mark> <mark>,</mark>
96 <mark>c o l l a t e r a l A s s e t I d</mark> <mark>,</mark>
97 <mark>s y n t h e t i c A s s e t I d</mark> <mark>,</mark>
98 <mark>amountCollateral</mark> <mark>,</mark>
99 <mark>amountSynthetic</mark> <mark>,</mark>
100 <mark>a I s B u y i n g S y n t h e t i c</mark> <mark>,</mark>
101 <mark>nonce</mark>
102 <mark>) ;</mark>


104 <mark>v a l i d a t e P a r t y B S i g n a t u r e (</mark>
105 <mark>starkKeyA</mark> <mark>,</mark>
106 <mark>starkKeyB</mark> <mark>,</mark>
107 <mark>vaultIdA</mark> <mark>,</mark>
108 <mark>vaultIdB</mark> <mark>,</mark>
109 <mark>c o l l a t e r a l A s s e t I d</mark> <mark>,</mark>
110 <mark>s y n t h e t i c A s s e t I d</mark> <mark>,</mark>
111 <mark>amountCollateral</mark> <mark>,</mark>
112 <mark>amountSynthetic</mark> <mark>,</mark>
113 <mark>a I s B u y i n g S y n t h e t i c</mark> <mark>,</mark>
114 <mark>nonce</mark> <mark>,</mark>
115 <mark>s i g n a t u r e</mark>
116 <mark>) ;</mark>


118 <mark>`//`</mark> <mark>`Log`</mark> <mark>`request.`</mark>


18/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


119 **<mark>emit</mark>** <mark>LogForcedTradeRequest (</mark>
120 <mark>starkKeyA</mark> <mark>,</mark>
121 <mark>starkKeyB</mark> <mark>,</mark>
122 <mark>vaultIdA</mark> <mark>,</mark>
123 <mark>vaultIdB</mark> <mark>,</mark>
124 <mark>c o l l a t e r a l A s s e t I d</mark> <mark>,</mark>
125 <mark>s y n t h e t i c A s s e t I d</mark> <mark>,</mark>
126 <mark>amountCollateral</mark> <mark>,</mark>
127 <mark>amountSynthetic</mark> <mark>,</mark>
128 <mark>a I s B u y i n g S y n t h e t i c</mark> <mark>,</mark>
129 <mark>nonce</mark>
130 <mark>) ;</mark>


132 <mark>`//`</mark> <mark>`Burn`</mark> <mark>`gas`</mark> <mark>`to`</mark> <mark>`prevent`</mark> <mark>`denial`</mark> <mark>`of`</mark> <mark>`service`</mark> <mark>`(too`</mark> <mark>`many`</mark> <mark>`requests`</mark> <mark>`per`</mark> <mark>`block).`</mark>
133 **<mark>f o r</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>i</mark> <mark>=</mark> <mark>0 ;</mark> <mark>i</mark> <mark><</mark> <mark>22231;</mark> <mark>i ++)</mark> <mark>{}</mark>
134 <mark>`//`</mark> <mark>`solium -disable -previous -line`</mark> <mark>`no -empty -blocks`</mark>
135 <mark>}</mark>

Listing 3.4: ForcedTrades::forcedTradeRequest()


After the request timeout ( `FREEZE_GRACE_PERIOD` ), if the forced trade is still not fulfilled, any one

may call `freezeRequest()` to freeze the exchange operations.

101 **<mark>function</mark>** <mark>f r e e z e R e q u e s t (</mark>
102 **<mark>uint256</mark>** <mark>starkKeyA</mark> <mark>,</mark>
103 **<mark>uint256</mark>** <mark>starkKeyB</mark> <mark>,</mark>
104 **<mark>uint256</mark>** <mark>vaultIdA</mark> <mark>,</mark>
105 **<mark>uint256</mark>** <mark>vaultIdB</mark> <mark>,</mark>
106 **<mark>uint256</mark>** <mark>c o l l a t e r a l A s s e t I d</mark> <mark>,</mark>
107 **<mark>uint256</mark>** <mark>s y n t h e t i c A s s e t I d</mark> <mark>,</mark>
108 **<mark>uint256</mark>** <mark>amountCollateral</mark> <mark>,</mark>
109 **<mark>uint256</mark>** <mark>amountSynthetic</mark> <mark>,</mark>
110 **<mark>bool</mark>** <mark>a I s B u y i n g S y n t h e t i c</mark> <mark>,</mark>
111 **<mark>uint256</mark>** <mark>nonce</mark>
112 <mark>)</mark> **<mark>external</mark>** <mark>notFrozen ()</mark> <mark>{</mark>
113 <mark>`//`</mark> <mark>`Verify`</mark> <mark>`vaultId`</mark> <mark>`in`</mark> <mark>`range.`</mark>
114 **<mark>r e q u i r e</mark>** <mark>( v a u l t I d A</mark> <mark><</mark> <mark>PERPETUAL_POSITION_ID_UPPER_BOUND,</mark> <mark>`" OUT_OF_RANGE_POSITION_ID "`</mark>
<mark>) ;</mark>
115 **<mark>r e q u i r e</mark>** <mark>( v a u l t I d B</mark> <mark><</mark> <mark>PERPETUAL_POSITION_ID_UPPER_BOUND,</mark> <mark>`" OUT_OF_RANGE_POSITION_ID "`</mark>
<mark>) ;</mark>


117 <mark>`//`</mark> <mark>`Load`</mark> <mark>`request`</mark> <mark>`time.`</mark>
118 **<mark>uint256</mark>** <mark>requestTime</mark> <mark>=</mark> <mark>getForcedTradeRequest (</mark>
119 <mark>starkKeyA</mark> <mark>,</mark>
120 <mark>starkKeyB</mark> <mark>,</mark>
121 <mark>vaultIdA</mark> <mark>,</mark>
122 <mark>vaultIdB</mark> <mark>,</mark>
123 <mark>c o l l a t e r a l A s s e t I d</mark> <mark>,</mark>
124 <mark>s y n t h e t i c A s s e t I d</mark> <mark>,</mark>
125 <mark>amountCollateral</mark> <mark>,</mark>
126 <mark>amountSynthetic</mark> <mark>,</mark>
127 <mark>a I s B u y i n g S y n t h e t i c</mark> <mark>,</mark>
128 <mark>nonce</mark>


19/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


129 <mark>) ;</mark>


131 **<mark>r e q u i r e</mark>** <mark>( requestTime</mark> <mark>!=</mark> <mark>0,</mark> <mark>`" FORCED_TRADE_UNREQUESTED "`</mark> <mark>) ;</mark>


133 <mark>`//`</mark> <mark>`Verify`</mark> <mark>`timer`</mark> <mark>`on`</mark> <mark>`escape`</mark> <mark>`request.`</mark>
134 **<mark>uint256</mark>** <mark>freezeTime</mark> <mark>=</mark> <mark>requestTime</mark> <mark>+</mark> <mark>FREEZE_GRACE_PERIOD;</mark>
135 **<mark>a s s e r t</mark>** <mark>( freezeTime</mark> <mark>>=</mark> <mark>FREEZE_GRACE_PERIOD) ;</mark>
136 <mark>`//`</mark> <mark>`solium -disable -next -line`</mark> <mark>`security/no -block -members`</mark>
137 **<mark>r e q u i r e</mark>** <mark>(</mark> **<mark>block</mark>** <mark>.</mark> **<mark>timestamp</mark>** <mark>>=</mark> <mark>freezeTime</mark> <mark>,</mark> <mark>`" FORCED_TRADE_PENDING "`</mark> <mark>) ;</mark> <mark>`//`</mark> <mark>`NOLINT:`</mark>
```
           timestamp.

```

139 <mark>f r e e z e</mark> <mark>( )</mark> <mark>;</mark>
140 <mark>}</mark>

Listing 3.5: ForcedTrades:: freezeRequest()


When examining the above logic, it comes to our attention that a valid freezed request can always

be replayed. In other words, if an exchange has been freezed before, any one can freeze it again.

Note the handling logic of `TradeRequest` is similar to another forced request `ForcedWithdrawalRequest`

. And the related handling logic shares the same issue.


**Recommendation** Enhance the freeze logic to validate current freeze request in order to

properly prevent them from being replayed again.


**Status** The issue has been fixed by the following commit: `[6d7d399.](https://github.com/starkware-libs/starkex2.0-contracts/commit/6d7d399c59a0090ff141a542523f8862fef60f0a)`

##### **3.4 Improved Sanity Checks in Users::registerUser()**




  - ID: PVE-004

  - Severity: Low

  - Likelihood: Low

  - Impact: Low


**Description**




- Target: `Users`

- Category: Business Logic [4]

- CWE subcategory: CWE-841 [2]



In StarkPerpetual, users are identified within the exchange by their `Stark` `Key` s which are public keys

defined over a `Stark-friendly` `elliptic` `curve` that is different from the standard `Ethereum` `elliptic`

`curve` . The use of `Stark` `Key` s makes it necessary to associate exchange users with their `Ethereum`

account addresses. A user registration process is implemented to achieve that.

In the following, we show the `registerUser()` routine that is designed to accomplish the above

user registration. While examining its logic, we notice that the signature validation (lines 88 * 89)

uses the built-in precompile, i.e., `ecrecover()` . A failed verification from `ecrecover()` will return 0,

which may be interpreted as `address(0)` .


20/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


66 **<mark>function</mark>** <mark>r e g i s t e r U s e r</mark> <mark>(</mark> **<mark>address</mark>** <mark>ethKey</mark> <mark>,</mark> **<mark>uint256</mark>** <mark>starkKey</mark> <mark>,</mark> **<mark>bytes</mark>** <mark>c a l l d a t a</mark> <mark>s i g n a t u r e )</mark>
**<mark>external</mark>** <mark>{</mark>
67 <mark>`//`</mark> <mark>`Validate`</mark> <mark>`keys`</mark> <mark>`and`</mark> <mark>`availability .`</mark>
68 **<mark>r e q u i r e</mark>** <mark>( starkKey</mark> <mark>!=</mark> <mark>0,</mark> <mark>`" INVALID_STARK_KEY "`</mark> <mark>) ;</mark>
69 **<mark>r e q u i r e</mark>** <mark>( starkKey</mark> <mark><</mark> <mark>K_MODULUS,</mark> <mark>`" INVALID_STARK_KEY "`</mark> <mark>) ;</mark>
70 **<mark>r e q u i r e</mark>** <mark>( ethKey</mark> <mark>!=</mark> <mark>ZERO_ADDRESS,</mark> <mark>`" INVALID_ETH_ADDRESS "`</mark> <mark>) ;</mark>
71 **<mark>r e q u i r e</mark>** <mark>( ethKeys [ starkKey ]</mark> <mark>==</mark> <mark>ZERO_ADDRESS,</mark> <mark>`" STARK_KEY_UNAVAILABLE "`</mark> <mark>) ;</mark>
72 **<mark>r e q u i r e</mark>** <mark>( isOnCurve ( starkKey )</mark> <mark>,</mark> <mark>`" INVALID_STARK_KEY "`</mark> <mark>) ;</mark>
73 **<mark>r e q u i r e</mark>** <mark>( s i g n a t u r e</mark> <mark>.</mark> **<mark>length</mark>** <mark>==</mark> <mark>65,</mark> <mark>`" INVALID_SIGNATURE "`</mark> <mark>) ;</mark>


75 **<mark>bytes32</mark>** <mark>signedData</mark> <mark>=</mark> **<mark>keccak256</mark>** <mark>( a b i</mark> <mark>. encodePacked (</mark> <mark>`" UserRegistration :"`</mark> <mark>,</mark> <mark>ethKey</mark> <mark>,</mark>
<mark>starkKey ) ) ;</mark>


77 **<mark>bytes</mark>** **<mark>memory</mark>** **<mark>s i g</mark>** <mark>=</mark> <mark>s i g n a t u r e</mark> <mark>;</mark>
78 **<mark>uint8</mark>** <mark>v</mark> <mark>=</mark> **<mark>uint8</mark>** <mark>(</mark> **<mark>s i g</mark>** <mark>[ 6 4 ] )</mark> <mark>;</mark>
79 **<mark>bytes32</mark>** <mark>r</mark> <mark>;</mark>
80 **<mark>bytes32</mark>** <mark>s ;</mark>


82 <mark>`//`</mark> <mark>`solium -disable -next -line`</mark> <mark>`security/no -inline -assembly`</mark>
83 **<mark>assembly</mark>** <mark>{</mark>
84 <mark>r</mark> <mark>:=</mark> <mark>mload ( add (</mark> **<mark>sig</mark>** <mark>,</mark> <mark>32) )</mark>
85 <mark>s</mark> <mark>:=</mark> <mark>mload ( add (</mark> **<mark>sig</mark>** <mark>,</mark> <mark>64) )</mark>
86 <mark>}</mark>


88 **<mark>address</mark>** <mark>s i g n e r</mark> <mark>=</mark> **<mark>ecrecover</mark>** <mark>( signedData</mark> <mark>,</mark> <mark>v,</mark> <mark>r</mark> <mark>,</mark> <mark>s ) ;</mark>
89 **<mark>r e q u i r e</mark>** <mark>( isUserAdmin ( s i g n e r )</mark> <mark>,</mark> <mark>`" INVALID_SIGNATURE "`</mark> <mark>) ;</mark>


91 <mark>`//`</mark> <mark>`Update`</mark> <mark>`state.`</mark>
92 <mark>ethKeys [ starkKey ]</mark> <mark>=</mark> <mark>ethKey ;</mark>


94 <mark>`//`</mark> <mark>`Log`</mark> <mark>`new`</mark> <mark>`user.`</mark>
95 **<mark>emit</mark>** <mark>LogUserRegistered ( ethKey</mark> <mark>,</mark> <mark>starkKey</mark> <mark>,</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>) ;</mark>
96 <mark>}</mark>


Listing 3.6: Users :: registerUser ()


With that, if `address(0)` is registered by mistake as the user admin that has the privileged to

register new users, any one can abuse the current logic in `registerUser()` to claim the ownership of

a new, previously unclaimed `Start` `Key` .


66 **<mark>function</mark>** <mark>r e g i s t e r U s e r</mark> <mark>(</mark> **<mark>address</mark>** <mark>ethKey</mark> <mark>,</mark> **<mark>uint256</mark>** <mark>starkKey</mark> <mark>,</mark> **<mark>bytes</mark>** <mark>c a l l d a t a</mark> <mark>s i g n a t u r e )</mark>
**<mark>external</mark>** <mark>{</mark>
67 <mark>`//`</mark> <mark>`Validate`</mark> <mark>`keys`</mark> <mark>`and`</mark> <mark>`availability .`</mark>
68 **<mark>r e q u i r e</mark>** <mark>( starkKey</mark> <mark>!=</mark> <mark>0,</mark> <mark>`" INVALID_STARK_KEY "`</mark> <mark>) ;</mark>
69 **<mark>r e q u i r e</mark>** <mark>( starkKey</mark> <mark><</mark> <mark>K_MODULUS,</mark> <mark>`" INVALID_STARK_KEY "`</mark> <mark>) ;</mark>
70 **<mark>r e q u i r e</mark>** <mark>( ethKey</mark> <mark>!=</mark> <mark>ZERO_ADDRESS,</mark> <mark>`" INVALID_ETH_ADDRESS "`</mark> <mark>) ;</mark>
71 **<mark>r e q u i r e</mark>** <mark>( ethKeys [ starkKey ]</mark> <mark>==</mark> <mark>ZERO_ADDRESS,</mark> <mark>`" STARK_KEY_UNAVAILABLE "`</mark> <mark>) ;</mark>
72 **<mark>r e q u i r e</mark>** <mark>( isOnCurve ( starkKey )</mark> <mark>,</mark> <mark>`" INVALID_STARK_KEY "`</mark> <mark>) ;</mark>
73 **<mark>r e q u i r e</mark>** <mark>( s i g n a t u r e</mark> <mark>.</mark> **<mark>length</mark>** <mark>==</mark> <mark>65,</mark> <mark>`" INVALID_SIGNATURE "`</mark> <mark>) ;</mark>


75 **<mark>bytes32</mark>** <mark>signedData</mark> <mark>=</mark> **<mark>keccak256</mark>** <mark>( a b i</mark> <mark>. encodePacked (</mark> <mark>`" UserRegistration :"`</mark> <mark>,</mark> <mark>ethKey</mark> <mark>,</mark>
<mark>starkKey ) ) ;</mark>


21/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


77 **<mark>bytes</mark>** **<mark>memory</mark>** **<mark>s i g</mark>** <mark>=</mark> <mark>s i g n a t u r e</mark> <mark>;</mark>
78 **<mark>uint8</mark>** <mark>v</mark> <mark>=</mark> **<mark>uint8</mark>** <mark>(</mark> **<mark>s i g</mark>** <mark>[ 6 4 ] )</mark> <mark>;</mark>
79 **<mark>bytes32</mark>** <mark>r</mark> <mark>;</mark>
80 **<mark>bytes32</mark>** <mark>s ;</mark>


82 <mark>`//`</mark> <mark>`solium -disable -next -line`</mark> <mark>`security/no -inline -assembly`</mark>
83 **<mark>assembly</mark>** <mark>{</mark>
84 <mark>r</mark> <mark>:=</mark> <mark>mload ( add (</mark> **<mark>sig</mark>** <mark>,</mark> <mark>32) )</mark>
85 <mark>s</mark> <mark>:=</mark> <mark>mload ( add (</mark> **<mark>sig</mark>** <mark>,</mark> <mark>64) )</mark>
86 <mark>}</mark>


88 **<mark>address</mark>** <mark>s i g n e r</mark> <mark>=</mark> **<mark>ecrecover</mark>** <mark>( signedData</mark> <mark>,</mark> <mark>v,</mark> <mark>r</mark> <mark>,</mark> <mark>s ) ;</mark>
89 **<mark>r e q u i r e</mark>** <mark>( s i g n e r</mark> <mark>!=</mark> **<mark>address</mark>** <mark>(0)</mark> <mark>&&</mark> <mark>isUserAdmin ( s i g n e r )</mark> <mark>,</mark> <mark>`" INVALID_SIGNATURE "`</mark> <mark>) ;</mark>


91 <mark>`//`</mark> <mark>`Update`</mark> <mark>`state.`</mark>
92 <mark>ethKeys [ starkKey ]</mark> <mark>=</mark> <mark>ethKey ;</mark>


94 <mark>`//`</mark> <mark>`Log`</mark> <mark>`new`</mark> <mark>`user.`</mark>
95 **<mark>emit</mark>** <mark>LogUserRegistered ( ethKey</mark> <mark>,</mark> <mark>starkKey</mark> <mark>,</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>) ;</mark>
96 <mark>}</mark>


Listing 3.7: Revised Users :: registerUser ()


**Recommendation** Explicitly validate that the `signer` after `ecrecover()` is not `address(0)` . An

example revision to the above routine is shown below:


**Status** The issue has been fixed by the following commit: `[6d7d399.](https://github.com/starkware-libs/starkex2.0-contracts/commit/6d7d399c59a0090ff141a542523f8862fef60f0a)`

##### **3.5 Improved Sanity Checks in MainDispatcherBase::initialize()**




  - ID: PVE-005

  - Severity: Informational

  - Likelihood: N/A

  - Impact: N/A


**Description**




- Target: `MainDispatcherBase`

- Category: Business Logic [4]

- CWE subcategory: CWE-841 [2]



The StarkPerpetual implementation takes a proxy-based approach where the proxy contract is de
ployed at the front-end while the logic contract contains the actual business logic implementation.

This approach has the flexible support in terms of upgradeability. However, the upgradeability sup
port comes with a few caveats. One important caveat is related to the initialization of new contracts

that are just deployed to replace old contracts.


22/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


Due to the inherent requirement of any proxy-based upgradeability system, no constructors can

be used in upgradeable contracts. This means we need to change the constructor of a new contract

into a regular function (typically named `initialize()` ) that basically executes all the setup logic.

To elaborate, we show below the `initialize()` routine in the logic contract implementation, i.e.,

`MainDispatcherBase` . This routine is designed to take the following three key steps: It firstly extracts

and assigns the given subcontracts addresses, then determines the so-called `external` `initializing`

`contract` or `EIC` address, and next calls the `EIC`, if present. If `EIC` is not present, it loops through

the subcontracts and for each one it extracts the initializing data and passes it to the subcontract’s

initialize function.


102 <mark>`//`</mark> <mark>`NOLINTNEXTLINE :`</mark> <mark>`external -function.`</mark>
103 **<mark>function</mark>** <mark>i n i t i a l i z e</mark> <mark>(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** **<mark>data</mark>** <mark>)</mark> **<mark>p u b l i c</mark>** <mark>{</mark>
104 <mark>`//`</mark> <mark>`Number`</mark> <mark>`of`</mark> <mark>`sub -contracts.`</mark>
105 **<mark>uint256</mark>** <mark>nSubContracts</mark> <mark>=</mark> <mark>getNumSubcontracts ( )</mark> <mark>;</mark>


107 <mark>`//`</mark> <mark>`We`</mark> <mark>`support`</mark> <mark>`currently`</mark> <mark>`4`</mark> <mark>`bits`</mark> <mark>`per`</mark> <mark>`contract,`</mark> <mark>`i.e.`</mark> <mark>`16,`</mark> <mark>`reserving`</mark> <mark>`00`</mark> <mark>`leads`</mark> <mark>`to`</mark> <mark>`15.`</mark>
108 **<mark>r e q u i r e</mark>** <mark>( nSubContracts</mark> <mark><=</mark> <mark>15,</mark> <mark>`" TOO_MANY_SUB_CONTRACTS "`</mark> <mark>) ;</mark>


110 <mark>`//`</mark> <mark>`Init`</mark> <mark>`data`</mark> <mark>`MUST`</mark> <mark>`include`</mark> <mark>`addresses`</mark> <mark>`for`</mark> <mark>`all`</mark> <mark>`sub -contracts.`</mark>
111 **<mark>r e q u i r e</mark>** <mark>(</mark> **<mark>data</mark>** <mark>.</mark> **<mark>length</mark>** <mark>>=</mark> <mark>32</mark> <mark>∗</mark> <mark>nSubContracts</mark> <mark>,</mark> <mark>`" SUB_CONTRACTS_NOT_PROVIDED "`</mark> <mark>) ;</mark>


113 <mark>`//`</mark> <mark>`Ensure`</mark> <mark>`implementation`</mark> <mark>`is`</mark> <mark>`a`</mark> <mark>`valid`</mark> <mark>`contract.`</mark>
114 **<mark>r e q u i r e</mark>** <mark>( implementation ( )</mark> <mark>.</mark> <mark>i s C o n t r a c t</mark> <mark>()</mark> <mark>,</mark> <mark>`" INVALID_IMPLEMENTATION "`</mark> <mark>) ;</mark>


116 <mark>`//`</mark> <mark>`Size`</mark> <mark>`of`</mark> <mark>`passed`</mark> <mark>`data,`</mark> <mark>`excluding`</mark> <mark>`sub -contract`</mark> <mark>`addresses.`</mark>
117 **<mark>uint256</mark>** <mark>a d d i t i o n a l D a t a S i z e</mark> <mark>=</mark> **<mark>data</mark>** <mark>.</mark> **<mark>length</mark>** <mark>−32</mark> <mark>∗</mark> <mark>( nSubContracts</mark> <mark>+</mark> <mark>1) ;</mark>


119 <mark>`//`</mark> <mark>`Sum`</mark> <mark>`of`</mark> <mark>`subcontract`</mark> <mark>`initializers .`</mark> <mark>`Aggregated`</mark> <mark>`for`</mark> <mark>`verification`</mark> <mark>`near`</mark> <mark>`the`</mark> <mark>`end.`</mark>
120 **<mark>uint256</mark>** <mark>t o t a l I n i t S i z e s</mark> <mark>=</mark> <mark>0 ;</mark>


122 <mark>`//`</mark> <mark>`Offset`</mark> <mark>`(within`</mark> <mark>`data)`</mark> <mark>`of`</mark> <mark>`sub -contract`</mark> <mark>`initializer`</mark> <mark>`vector.`</mark>
123 <mark>`//`</mark> <mark>`Just`</mark> <mark>`past`</mark> <mark>`the`</mark> <mark>`sub -contract`</mark> <mark>`addresses.`</mark>
124 **<mark>uint256</mark>** <mark>i n i t D a t a C o n t r a c t s O f f s e t</mark> <mark>=</mark> <mark>32</mark> <mark>∗</mark> <mark>( nSubContracts</mark> <mark>+</mark> <mark>1) ;</mark>


126 <mark>`//`</mark> <mark>`Extract`</mark> <mark>`&`</mark> <mark>`update`</mark> <mark>`contract`</mark> <mark>`addresses.`</mark>
127 **<mark>f o r</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>nContract</mark> <mark>=</mark> <mark>1;</mark> <mark>nContract</mark> <mark><=</mark> <mark>nSubContracts ;</mark> <mark>nContract++)</mark> <mark>{</mark>
128 **<mark>address</mark>** <mark>c o n t r a c t A d d r e s s</mark> <mark>;</mark>


130 <mark>`//`</mark> <mark>`Extract`</mark> <mark>`sub -contract`</mark> <mark>`address.`</mark>
131 <mark>`//`</mark> <mark>`solium -disable -next -line`</mark> <mark>`security/no -inline -assembly`</mark>
132 **<mark>assembly</mark>** <mark>{</mark>
133 <mark>c o n t r a c t A d d r e s s</mark> <mark>:=</mark> <mark>mload ( add (</mark> **<mark>data</mark>** <mark>,</mark> <mark>mul (32,</mark> <mark>nContract ) ) )</mark>
134 <mark>}</mark>


136 <mark>v a l i d a t e S u b C o n t r a c t I n d e x ( nContract</mark> <mark>,</mark> <mark>c o n t r a c t A d d r e s s ) ;</mark>


138 <mark>`//`</mark> <mark>`Contracts`</mark> <mark>`are`</mark> <mark>`indexed`</mark> <mark>`from`</mark> <mark>`1`</mark> <mark>`and`</mark> <mark>`0`</mark> <mark>`is`</mark> <mark>`not`</mark> <mark>`in`</mark> <mark>`use`</mark> <mark>`here.`</mark>
139 <mark>setSubContractAddress ( nContract</mark> <mark>,</mark> <mark>c o n t r a c t A d d r e s s ) ;</mark>
140 <mark>}</mark>


23/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


142 <mark>`//`</mark> <mark>`Check`</mark> <mark>`if`</mark> <mark>`we`</mark> <mark>`have`</mark> <mark>`an`</mark> <mark>`external`</mark> <mark>`initializer`</mark> <mark>`contract.`</mark>
143 **<mark>address</mark>** <mark>e x t e r n a l I n i t i a l i z e r A d d r</mark> <mark>;</mark>


145 <mark>`//`</mark> <mark>`2.`</mark> <mark>`Extract`</mark> <mark>`sub -contract`</mark> <mark>`address,`</mark> <mark>`again.`</mark> <mark>`It’s`</mark> <mark>`cheaper`</mark> <mark>`than`</mark> <mark>`reading`</mark> <mark>`from`</mark>
```
           storage.
```

146 <mark>`//`</mark> <mark>`solium -disable -next -line`</mark> <mark>`security/no -inline -assembly`</mark>
147 **<mark>assembly</mark>** <mark>{</mark>
148 <mark>e x t e r n a l I n i t i a l i z e r A d d r</mark> <mark>:=</mark> <mark>mload ( add (</mark> **<mark>data</mark>** <mark>,</mark> <mark>mul (32,</mark> <mark>add ( nSubContracts</mark> <mark>,</mark> <mark>1) ) ) )</mark>
149 <mark>}</mark>


151 <mark>`//`</mark> <mark>`3(a).`</mark> <mark>`Yield`</mark> <mark>`to`</mark> <mark>`EIC`</mark> <mark>`initialization .`</mark>
152 **<mark>i f</mark>** <mark>(</mark> <mark>e x t e r n a l I n i t i a l i z e r A d d r</mark> <mark>!=</mark> **<mark>address</mark>** <mark>(0 x0 ) )</mark> <mark>{</mark>
153 <mark>c a l l E x t e r n a l I n i t i a l i z e r</mark> <mark>(</mark> **<mark>data</mark>** <mark>,</mark> <mark>e x t e r n a l I n i t i a l i z e r A d d r</mark> <mark>,</mark> <mark>a d d i t i o n a l D a t a S i z e ) ;</mark>
154 **<mark>return</mark>** <mark>;</mark>
155 <mark>}</mark>


157 <mark>`//`</mark> <mark>`3(b).`</mark> <mark>`Subcontracts`</mark> <mark>`initialization .`</mark>
158 <mark>`//`</mark> <mark>`I.`</mark> <mark>`If`</mark> <mark>`no`</mark> <mark>`init`</mark> <mark>`data`</mark> <mark>`passed`</mark> <mark>`besides`</mark> <mark>`sub -contracts,`</mark> <mark>`return.`</mark>
159 **<mark>i f</mark>** <mark>( a d d i t i o n a l D a t a S i z e</mark> <mark>==</mark> <mark>0)</mark> <mark>{</mark>
160 **<mark>return</mark>** <mark>;</mark>
161 <mark>}</mark>


163 <mark>`//`</mark> <mark>`Just`</mark> <mark>`to`</mark> <mark>`be`</mark> <mark>`on`</mark> <mark>`the`</mark> <mark>`safe`</mark> <mark>`side.`</mark>
164 **<mark>a s s e r t</mark>** <mark>(</mark> <mark>e x t e r n a l I n i t i a l i z e r A d d r</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0 x0 ) ) ;</mark>


166 <mark>`//`</mark> <mark>`II.`</mark> <mark>`Gate`</mark> <mark>`further`</mark> <mark>`initialization .`</mark>
167 <mark>i n i t i a l i z a t i o n S e n t i n e l</mark> <mark>()</mark> <mark>;</mark>
168 <mark>. . .</mark>
169 <mark>}</mark>


Listing 3.8: MainDispatcherBase:: initialize ()


Before kicking off the first step, the `initialize` routine validates the given input data. There is a

specific requirement: i.e., `require(data.length` `>=` `32` `*` `nSubContracts,` `"SUB_CONTRACTS_NOT_PROVIDED`

`")` (line 111). This specific requirement does not take into account the 4 bytes occupied by the

`external` `initializer` `contract` . Therefore, the above requirement can be revised as follows: `require`

`(data.length` `>=` `32` `*` `(nSubContracts+1),` `"SUB_CONTRACTS_NOT_PROVIDED")` .


**Recommendation** Revise the sanity checks in the above `initialize()` routine to get the `EIC`

address accounted for.


**Status** The issue has been fixed by the following commit: `[3ebee9b.](https://github.com/starkware-libs/starkex2.0-contracts/commit/3ebee9b)`


24/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**

##### **3.6 Redundant Check Removal in UpdateState::rootUpdate()**




  - ID: PVE-006

  - Severity: Informational

  - Likelihood: N/A

  - Impact: N/A


**Description**




- Target: `UpdateState`

- Category: Business Logic [4]

- CWE subcategory: CWE-841 [2]



The StarkPerpetual protocol has a dedicated `operator` that is authorized to submit state updates

for a batch of exchange transactions that aim to keep track of the state of the off-chain exchange

service. The state is in essence saved by recording the Merkle roots of the vault state (off-chain

account state) and the order state (including fully executed and partially fulfilled orders).

There is a designated function, i.e., `updateState()`, that handles the submitted state updates.

Note the processing of the submitted state updates only occurs when the contract is not in the

`frozen` state. And the state updates include the `publicInput` of a `STARK` proof, and additional data

that includes information not attested to by the proof.

To elaborate, we show below an internal helper named `rootUpdate()` that actually records the

new roots of the vault state and the order state.


191 **<mark>function</mark>** <mark>rootUpdate (</mark>
192 **<mark>uint256</mark>** <mark>oldVaultRoot</mark> <mark>,</mark>
193 **<mark>uint256</mark>** <mark>newVaultRoot</mark> <mark>,</mark>
194 **<mark>uint256</mark>** <mark>oldOrderRoot</mark> <mark>,</mark>
195 **<mark>uint256</mark>** <mark>newOrderRoot</mark> <mark>,</mark>
196 **<mark>uint256</mark>** <mark>vaultTreeHeightSent</mark> <mark>,</mark>
197 **<mark>uint256</mark>** <mark>orderTreeHeightSent</mark> <mark>,</mark>
198 **<mark>uint256</mark>** <mark>batchId</mark>
199 <mark>)</mark>
200 **<mark>i n t e r n a l</mark>**
201 <mark>notFrozen ()</mark>
202 <mark>{</mark>
203 <mark>`//`</mark> <mark>`Assert`</mark> <mark>`that`</mark> <mark>`the`</mark> <mark>`old`</mark> <mark>`state`</mark> <mark>`is`</mark> <mark>`correct.`</mark>
204 **<mark>r e q u i r e</mark>** <mark>( oldVaultRoot</mark> <mark>==</mark> <mark>vaultRoot</mark> <mark>,</mark> <mark>`" VAULT_ROOT_INCORRECT "`</mark> <mark>) ;</mark>
205 **<mark>r e q u i r e</mark>** <mark>( oldOrderRoot</mark> <mark>==</mark> <mark>orderRoot</mark> <mark>,</mark> <mark>`" ORDER_ROOT_INCORRECT "`</mark> <mark>) ;</mark>


207 <mark>`//`</mark> <mark>`Assert`</mark> <mark>`that`</mark> <mark>`heights`</mark> <mark>`are`</mark> <mark>`correct.`</mark>
208 **<mark>r e q u i r e</mark>** <mark>( v a u l t Tre e He i g h t</mark> <mark>==</mark> <mark>vaultTreeHeightSent</mark> <mark>,</mark> <mark>`" VAULT_HEIGHT_INCORRECT "`</mark> <mark>) ;</mark>
209 **<mark>r e q u i r e</mark>** <mark>( orderTreeHeight</mark> <mark>==</mark> <mark>orderTreeHeightSent</mark> <mark>,</mark> <mark>`" ORDER_HEIGHT_INCORRECT "`</mark> <mark>) ;</mark>


211 <mark>`//`</mark> <mark>`Update`</mark> <mark>`state.`</mark>
212 <mark>vaultRoot</mark> <mark>=</mark> <mark>newVaultRoot ;</mark>
213 <mark>orderRoot</mark> <mark>=</mark> <mark>newOrderRoot ;</mark>
214 <mark>sequenceNumber</mark> <mark>=</mark> <mark>sequenceNumber</mark> <mark>+</mark> <mark>1 ;</mark>
215 <mark>l a s t B a t c h I d</mark> <mark>=</mark> <mark>batchId</mark> <mark>;</mark>


25/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


217 <mark>`//`</mark> <mark>`Log`</mark> <mark>`update.`</mark>
218 **<mark>emit</mark>** <mark>LogRootUpdate ( sequenceNumber</mark> <mark>,</mark> <mark>batchId</mark> <mark>,</mark> <mark>vaultRoot</mark> <mark>,</mark> <mark>orderRoot ) ;</mark>
219 <mark>}</mark>


Listing 3.9: UpdateState::rootUpdate()


We notice that this `rootUpdate()` helper has a `notFrozen()` modifier, which seems redundant as

the upper-level caller, i.e., `updateState()`, performs the same check on `notFrozen()` .


**Recommendation** Remove the redundant check on `notFrozen()` in the `rootUpdate()` helper.


**Status** The issue has been fixed by the following commit: `[3ebee9b.](https://github.com/starkware-libs/starkex2.0-contracts/commit/3ebee9b)`

##### **3.7 Explicit Block Of Logic Contract Initialization**




  - ID: PVE-007

  - Severity: Informational

  - Likelihood: N/A

  - Impact: N/A


**Description**




- Target: `MainDispatcherBase`

- Category: Business Logic [4]

- CWE subcategory: CWE-841 [2]



As mentioned in Section 3.5, the StarkPerpetual implementation takes a proxy-based approach where

the proxy contract is deployed at the front-end while the logic contract contains the actual business

logic implementation. Specifically, it takes a `delegatecall` -based proxy pattern so that each compo
nent is split into two contracts: a back-end logic contract (that holds the implementation) and a

front-end proxy (that contains the data and uses delegatecall to interact with the logic contract).

From the user’s perspective, they interact with the proxy while the code is executed on the logic

contract.

In this section, we focus on the `initialize()` routine in the logic contract implementation, i.e.,

`MainDispatcherBase` . Our analysis aims to validate whether it suffers from a possible denial-of-service

issue that may affect the protocol-wide normal operations. To illustrate, we show below the `initialize`

`()` routine.


102 <mark>`//`</mark> <mark>`NOLINTNEXTLINE :`</mark> <mark>`external -function.`</mark>
103 **<mark>function</mark>** <mark>i n i t i a l i z e</mark> <mark>(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** **<mark>data</mark>** <mark>)</mark> **<mark>p u b l i c</mark>** <mark>{</mark>
104 <mark>`//`</mark> <mark>`Number`</mark> <mark>`of`</mark> <mark>`sub -contracts.`</mark>
105 **<mark>uint256</mark>** <mark>nSubContracts</mark> <mark>=</mark> <mark>getNumSubcontracts ( )</mark> <mark>;</mark>


107 <mark>`//`</mark> <mark>`We`</mark> <mark>`support`</mark> <mark>`currently`</mark> <mark>`4`</mark> <mark>`bits`</mark> <mark>`per`</mark> <mark>`contract,`</mark> <mark>`i.e.`</mark> <mark>`16,`</mark> <mark>`reserving`</mark> <mark>`00`</mark> <mark>`leads`</mark> <mark>`to`</mark> <mark>`15.`</mark>
108 **<mark>r e q u i r e</mark>** <mark>( nSubContracts</mark> <mark><=</mark> <mark>15,</mark> <mark>`" TOO_MANY_SUB_CONTRACTS "`</mark> <mark>) ;</mark>


26/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


110 <mark>`//`</mark> <mark>`Init`</mark> <mark>`data`</mark> <mark>`MUST`</mark> <mark>`include`</mark> <mark>`addresses`</mark> <mark>`for`</mark> <mark>`all`</mark> <mark>`sub -contracts.`</mark>
111 **<mark>r e q u i r e</mark>** <mark>(</mark> **<mark>data</mark>** <mark>.</mark> **<mark>length</mark>** <mark>>=</mark> <mark>32</mark> <mark>∗</mark> <mark>nSubContracts</mark> <mark>,</mark> <mark>`" SUB_CONTRACTS_NOT_PROVIDED "`</mark> <mark>) ;</mark>


113 <mark>`//`</mark> <mark>`Ensure`</mark> <mark>`implementation`</mark> <mark>`is`</mark> <mark>`a`</mark> <mark>`valid`</mark> <mark>`contract.`</mark>
114 **<mark>r e q u i r e</mark>** <mark>( implementation ( )</mark> <mark>.</mark> <mark>i s C o n t r a c t</mark> <mark>()</mark> <mark>,</mark> <mark>`" INVALID_IMPLEMENTATION "`</mark> <mark>) ;</mark>


116 <mark>`//`</mark> <mark>`Size`</mark> <mark>`of`</mark> <mark>`passed`</mark> <mark>`data,`</mark> <mark>`excluding`</mark> <mark>`sub -contract`</mark> <mark>`addresses.`</mark>
117 **<mark>uint256</mark>** <mark>a d d i t i o n a l D a t a S i z e</mark> <mark>=</mark> **<mark>data</mark>** <mark>.</mark> **<mark>length</mark>** <mark>−32</mark> <mark>∗</mark> <mark>( nSubContracts</mark> <mark>+</mark> <mark>1) ;</mark>


119 <mark>`//`</mark> <mark>`Sum`</mark> <mark>`of`</mark> <mark>`subcontract`</mark> <mark>`initializers .`</mark> <mark>`Aggregated`</mark> <mark>`for`</mark> <mark>`verification`</mark> <mark>`near`</mark> <mark>`the`</mark> <mark>`end.`</mark>
120 **<mark>uint256</mark>** <mark>t o t a l I n i t S i z e s</mark> <mark>=</mark> <mark>0 ;</mark>


122 <mark>`//`</mark> <mark>`Offset`</mark> <mark>`(within`</mark> <mark>`data)`</mark> <mark>`of`</mark> <mark>`sub -contract`</mark> <mark>`initializer`</mark> <mark>`vector.`</mark>
123 <mark>`//`</mark> <mark>`Just`</mark> <mark>`past`</mark> <mark>`the`</mark> <mark>`sub -contract`</mark> <mark>`addresses.`</mark>
124 **<mark>uint256</mark>** <mark>i n i t D a t a C o n t r a c t s O f f s e t</mark> <mark>=</mark> <mark>32</mark> <mark>∗</mark> <mark>( nSubContracts</mark> <mark>+</mark> <mark>1) ;</mark>


126 <mark>`//`</mark> <mark>`Extract`</mark> <mark>`&`</mark> <mark>`update`</mark> <mark>`contract`</mark> <mark>`addresses.`</mark>
127 **<mark>f o r</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>nContract</mark> <mark>=</mark> <mark>1;</mark> <mark>nContract</mark> <mark><=</mark> <mark>nSubContracts ;</mark> <mark>nContract++)</mark> <mark>{</mark>
128 **<mark>address</mark>** <mark>c o n t r a c t A d d r e s s</mark> <mark>;</mark>


130 <mark>`//`</mark> <mark>`Extract`</mark> <mark>`sub -contract`</mark> <mark>`address.`</mark>
131 <mark>`//`</mark> <mark>`solium -disable -next -line`</mark> <mark>`security/no -inline -assembly`</mark>
132 **<mark>assembly</mark>** <mark>{</mark>
133 <mark>c o n t r a c t A d d r e s s</mark> <mark>:=</mark> <mark>mload ( add (</mark> **<mark>data</mark>** <mark>,</mark> <mark>mul (32,</mark> <mark>nContract ) ) )</mark>
134 <mark>}</mark>


136 <mark>v a l i d a t e S u b C o n t r a c t I n d e x ( nContract</mark> <mark>,</mark> <mark>c o n t r a c t A d d r e s s ) ;</mark>


138 <mark>`//`</mark> <mark>`Contracts`</mark> <mark>`are`</mark> <mark>`indexed`</mark> <mark>`from`</mark> <mark>`1`</mark> <mark>`and`</mark> <mark>`0`</mark> <mark>`is`</mark> <mark>`not`</mark> <mark>`in`</mark> <mark>`use`</mark> <mark>`here.`</mark>
139 <mark>setSubContractAddress ( nContract</mark> <mark>,</mark> <mark>c o n t r a c t A d d r e s s ) ;</mark>
140 <mark>}</mark>


142 <mark>`//`</mark> <mark>`Check`</mark> <mark>`if`</mark> <mark>`we`</mark> <mark>`have`</mark> <mark>`an`</mark> <mark>`external`</mark> <mark>`initializer`</mark> <mark>`contract.`</mark>
143 **<mark>address</mark>** <mark>e x t e r n a l I n i t i a l i z e r A d d r</mark> <mark>;</mark>


145 <mark>`//`</mark> <mark>`2.`</mark> <mark>`Extract`</mark> <mark>`sub -contract`</mark> <mark>`address,`</mark> <mark>`again.`</mark> <mark>`It’s`</mark> <mark>`cheaper`</mark> <mark>`than`</mark> <mark>`reading`</mark> <mark>`from`</mark>
```
           storage.
```

146 <mark>`//`</mark> <mark>`solium -disable -next -line`</mark> <mark>`security/no -inline -assembly`</mark>
147 **<mark>assembly</mark>** <mark>{</mark>
148 <mark>e x t e r n a l I n i t i a l i z e r A d d r</mark> <mark>:=</mark> <mark>mload ( add (</mark> **<mark>data</mark>** <mark>,</mark> <mark>mul (32,</mark> <mark>add ( nSubContracts</mark> <mark>,</mark> <mark>1) ) ) )</mark>
149 <mark>}</mark>


151 <mark>`//`</mark> <mark>`3(a).`</mark> <mark>`Yield`</mark> <mark>`to`</mark> <mark>`EIC`</mark> <mark>`initialization .`</mark>
152 **<mark>i f</mark>** <mark>(</mark> <mark>e x t e r n a l I n i t i a l i z e r A d d r</mark> <mark>!=</mark> **<mark>address</mark>** <mark>(0 x0 ) )</mark> <mark>{</mark>
153 <mark>c a l l E x t e r n a l I n i t i a l i z e r</mark> <mark>(</mark> **<mark>data</mark>** <mark>,</mark> <mark>e x t e r n a l I n i t i a l i z e r A d d r</mark> <mark>,</mark> <mark>a d d i t i o n a l D a t a S i z e ) ;</mark>
154 **<mark>return</mark>** <mark>;</mark>
155 <mark>}</mark>


157 <mark>`//`</mark> <mark>`3(b).`</mark> <mark>`Subcontracts`</mark> <mark>`initialization .`</mark>
158 <mark>`//`</mark> <mark>`I.`</mark> <mark>`If`</mark> <mark>`no`</mark> <mark>`init`</mark> <mark>`data`</mark> <mark>`passed`</mark> <mark>`besides`</mark> <mark>`sub -contracts,`</mark> <mark>`return.`</mark>
159 **<mark>i f</mark>** <mark>( a d d i t i o n a l D a t a S i z e</mark> <mark>==</mark> <mark>0)</mark> <mark>{</mark>
160 **<mark>return</mark>** <mark>;</mark>


27/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**


161 <mark>}</mark>


163 <mark>`//`</mark> <mark>`Just`</mark> <mark>`to`</mark> <mark>`be`</mark> <mark>`on`</mark> <mark>`the`</mark> <mark>`safe`</mark> <mark>`side.`</mark>
164 **<mark>a s s e r t</mark>** <mark>(</mark> <mark>e x t e r n a l I n i t i a l i z e r A d d r</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0 x0 ) ) ;</mark>


166 <mark>`//`</mark> <mark>`II.`</mark> <mark>`Gate`</mark> <mark>`further`</mark> <mark>`initialization .`</mark>
167 <mark>i n i t i a l i z a t i o n S e n t i n e l</mark> <mark>()</mark> <mark>;</mark>
168 <mark>. . .</mark>
169 <mark>}</mark>


Listing 3.10: MainDispatcherBase:: initialize ()


Our focus is related to the support of so-called `external` `initializing` `contract` or `EIC` . When there

is a need for a custom initialization, a specific EIC is deployed to perform the intended initialization.

In particular, after the extraction and assignment of sub-contracts addresses, the `initialize` routine

in `MainDispatcherBase` yields its execution to the EIC, skipping the rest of its initialization code.

Moreover, it comes to our attention that the functions on the logic contract, i.e., `MainDispatcherBase`

, can be invoked directly, including the `initialize()` routine. This is typically expected as the states

are stored in the proxy contract, not the logic contract. However, a malicious actor may call directly

the `initialize()` routine (without go through the front-end proxy) and further provide a crafted `EIC` .

By design, the `EIC` is executed in the context of `MainDispatcherBase` . If the crafted `EIC` simply performs

`selfdestruct`, the logic implementation will be essentially removed. Meanwhile, the front-end proxy

continues to delegate the calls to the logic contract without any code. Note that a `delegatecall` to

a contract without code would return success without executing any code. We emphasize that the

front-end proxy will return success, even though no code was executed!

Fortunately, there is a validation check at line 114 that ensures the current implementation is a

contract. The direct call of `initialize()` on the logic contract fails the check, hence subverting the

attempt to directly initialize the logic contract! From another perspective, this `initialize()` routine

is crucial and there is no restriction on the intended caller. It is helpful to add necessary authorization

on possible callers.


**Recommendation** Safeguard the `initialize()` routine to explicitly prevent it from being called

by arbitrary users.


**Status** The issue has been fixed by the following commit: `[3ebee9b.](https://github.com/starkware-libs/starkex2.0-contracts/commit/3ebee9b)`


28/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**

## **4 | Conclusion**


In this audit, we have analyzed the design and implementation of the `StarkPerpetual` protocol, which

utilizes zkSTARK-based cryptographic proofs to scale up Ethereum on-chain transaction throughputs

to support derivative trading. The system presents a clean and consistent design that makes it

distinctive and valuable when compared with current decentralized exchange protocols. During the

audit, we notice that the current code base is well organized and those identified issues are promptly

confirmed and fixed.

Meanwhile, we need to emphasize that smart contracts as a whole are still in an early, but exciting

stage of development. To improve this report, we greatly appreciate any constructive feedbacks or

suggestions, on our methodology, audit findings, or potential gaps in scope/coverage.


29/30 PeckShield Audit Report #: 2021-012


**<u>Confidential</u>**

## **References**


[1] MITRE. CWE-1116: Inaccurate Comments. [https://cwe.mitre.org/data/definitions/1116.html.](https://cwe.mitre.org/data/definitions/1116.html)


[2] MITRE. CWE-841: Improper Enforcement of Behavioral Workflow. [https://cwe.mitre.org/data/](https://cwe.mitre.org/data/definitions/841.html)


[definitions/841.html.](https://cwe.mitre.org/data/definitions/841.html)


[3] MITRE. CWE CATEGORY: Bad Coding Practices. [https://cwe.mitre.org/data/definitions/](https://cwe.mitre.org/data/definitions/1006.html)


[1006.html.](https://cwe.mitre.org/data/definitions/1006.html)


[4] MITRE. CWE CATEGORY: Business Logic Errors. [https://cwe.mitre.org/data/definitions/840.](https://cwe.mitre.org/data/definitions/840.html)


[html.](https://cwe.mitre.org/data/definitions/840.html)


[5] MITRE. CWE VIEW: Development Concepts. [https://cwe.mitre.org/data/definitions/699.html.](https://cwe.mitre.org/data/definitions/699.html)


[6] [OWASP. Risk Rating Methodology. https://www.owasp.org/index.php/OWASP_Risk_Rating_](https://www.owasp.org/index.php/OWASP_Risk_Rating_Methodology)


[Methodology.](https://www.owasp.org/index.php/OWASP_Risk_Rating_Methodology)


[7] PeckShield. PeckShield Inc. [https://www.peckshield.com.](https://www.peckshield.com)


30/30 PeckShield Audit Report #: 2021-012


