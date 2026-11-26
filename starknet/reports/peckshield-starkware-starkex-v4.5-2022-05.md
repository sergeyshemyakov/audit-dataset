# **Smart Contract Audit Report**
#### Conducted by PeckShield

As part of our due process, we retained PeckShield to review the design document and

related source code of the StarkEx v4.5 contracts. We chose to work with PeckShield based

on warm recommendations, their ongoing public analyses of vulnerabilities on Ethereum, and

our interaction with them.


PeckShield has conducted their audit over a period of several weeks. Their audit has revealed

three minor issues, and the relevant issue was resolved to their satisfaction.


We are happy to share the key findings below, followed by the full report.

#### **Vulnerability Severity Classification**


###### **High**



High


Medium


Low

#### **Summary**


**Severity**


**Critical**


**High**


**Medium**

**Low**


**Informational**


**Total**


###### **Critical**


###### High Medium Low
##### **Likelihood**

**# of Findings**


**0**


**0**


**0**

**0**


**3**


**3**


###### **High Medium**


###### **Medium** **Low** **Low Informational**


###### **Medium**


###### **Low**


#### **Key Findings**

**ID** **Severity** **Title** **Status** **Status**


**PVE-001** **Informational** **Consistent Handling of ERC1155** **Coding** **Resolved**
**Token Transfer Ins And Outs** **Practices**


**PVE-002** **Informational** **Removal Of Unused State/Code** **Coding** **Resolved**
**Practices**


**PVE-003** **Informational** **Proper Placement of** **Coding** **Resolved**
**globalConfigCode** **Practices**


**<u>Public</u>**

### **SMART CONTRACT AUDIT REPORT**

##### **for**

### **StarkEx v4.5.0**


**Prepared** **By:** **<u>Patrick</u>** **<u>Lou</u>**


**PeckShield**


**May** **15,** **2022**


1/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**

##### **Document Properties**


**<u><mark>Client</mark></u>** <u>StarkWare</u> <u>Industries</u> <u>Ltd.</u>

**<u><mark>Title</mark></u>** <u>Smart</u> <u>Contract</u> <u>Audit</u> <u>Report</u>

**<u><mark>Target</mark></u>** <u>StarkEx</u> <u>v4.5.0</u>

**<u><mark>Version</mark></u>** <u>1.0</u>

**<u><mark>Author</mark></u>** <u>Xuxian</u> <u>Jiang</u>

**<u><mark>Auditors</mark></u>** <u>Jing</u> <u>Wang,</u> <u>Xuxian</u> <u>Jiang</u>

**<u><mark>Reviewed</mark></u>** **<u><mark>by</mark></u>** <u>Patrick</u> <u>Lou</u>

**<u><mark>Approved</mark></u>** **<u><mark>by</mark></u>** <u>Xuxian</u> <u>Jiang</u>

**<u><mark>Classif</mark></u>** **i** **<u><mark>cation</mark></u>** <u>Public</u>

##### **Version Info**


**<u><mark>Version</mark></u>** **<u><mark>Date</mark></u>** **<u><mark>Author(s)</mark></u>** **<u><mark>Description</mark></u>**

<u>1.0</u> <u>May</u> <u>15,</u> <u>2022</u> <u>Xuxian</u> <u>Jiang</u> <u>Final</u> <u>Release</u>

<u>1.0-rc1</u> <u>April</u> <u>8,</u> <u>2021</u> <u>Xuxian</u> <u>Jiang</u> <u>Release</u> <u>Candidate</u> <u>#1</u>

##### **Contact**


For more information about this document and its contents, please contact PeckShield Inc.


**<u><mark>Name</mark></u>** <u>Patrick</u> <u>Lou</u>

**<u><mark>Phone</mark></u>** <u>+86</u> <u>183</u> <u>5897</u> <u>7782</u>

**<u><mark>Email</mark></u>** <u>contact@peckshield.com</u>


2/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**

##### **Contents**


**1** **Introduction** **4**


1.1 About StarkEx v4.5.0 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4


1.2 About PeckShield . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5


1.3 Methodology . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5


1.4 Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7


**2** **Findings** **9**


2.1 Summary . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


2.2 Key Findings . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10


**3** **Detailed** **Results** **11**


3.1 Consistent Handling of ERC1155 Token Transfer Ins And Outs . . . . . . . . . . . . 11


3.2 Removal Of Unused State/Code . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12


3.3 Proper Placement of globalConfigCode . . . . . . . . . . . . . . . . . . . . . . . . . 13


**4** **Conclusion** **15**


**References** **16**


3/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**

## **1 | Introduction**


Given the opportunity to review the design document and related source code of the **StarkEx** **v4.5.0**


contracts, we outline in the report our systematic approach to evaluate potential security issues in


the smart contract implementation, expose possible semantic inconsistencies between smart contract


code and design document, and provide additional suggestions or recommendations for improvement.


This document outlines our audit results.

##### **1.1 About StarkEx v4.5.0**


`StarkEx` is an `STARK` -powered scalability engine for crypto exchanges. It uses cryptographic proofs


to attest to the validity of a batch of transactions (such as trades and transfers) and updates a


commitment to the state of the exchange on-chain. `StarkEx` allows an application to significantly scale


and improve its offering and is an enabler for a variety of unique applications. There are two versions


of `StarkEx` : One for spot trading ( `StarkExchange` ) and one for derivative trading ( `StarkPerpetual` ). The


first version allows exchanges to provide non-custodial spot trading at scale with high liquidity and


lower costs, while the second version expands the support to derivative trading. This audit covers

the version 4 _._ 5 _._ 0 of `StarkEx` with numerous improvements on `ERC1155` as well as certain composite

actions. The basic information of the audited protocol is as follows:


Table 1.1: Basic Information of StarkEx v4.5.0


**<u><mark>Item</mark></u>** **<u><mark>Description</mark></u>**
<u>Issuer</u> <u>StarkWare</u> <u>Industries</u> <u>Ltd.</u>
<u>Website</u> <u>https://starkware.co/</u>
<u>Type</u> <u>Ethereum</u> <u>Smart</u> <u>Contract</u>
<u>Platform</u> <u>Solidity</u>
<u>Audit</u> <u>Method</u> <u>Whitebox</u>
<u>Latest</u> <u>Audit</u> <u>Report</u> <u>May</u> <u>15,</u> <u>2022</u>


In the following, we show the Git repository of reviewed files and the commit hash values used


4/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**


in this audit.


  - <u>https://github.com/starkware-libs/starkex2.0-contracts.git</u> (1ab2620, 90dd00d)


And this is the commit ID after all fixes for the issues found in the audit have been checked in:


  - <u>https://github.com/starkware-libs/starkex2.0-contracts.git</u> (f4ed79b)

##### **1.2 About PeckShield**


PeckShield Inc. [6] is a leading blockchain security company with the goal of elevating the secu

rity, privacy, and usability of current blockchain ecosystems by offering top-notch, industry-leading


services and products (including the service of smart contract auditing). We are reachable at Telegram


<u>[(https://t.me/peckshield), Twitter (http://twitter.com/peckshield), or Email (contact@peckshield.com).](https://t.me/peckshield)</u>


Table 1.2: Vulnerability Severity Classification


_High_ Critical High Medium


_Medium_ High Medium Low


_Low_ Medium Low Low


_High_ _Medium_ _Low_


**Likelihood**

##### **1.3 Methodology**


To standardize the evaluation, we define the following terminology based on OWASP Risk Rating


Methodology [5]:


  - <u>Likelihood</u> represents how likely a particular vulnerability is to be uncovered and exploited in


the wild;


  - <u>Impact</u> measures the technical loss and business damage of a successful attack;


  - <u>Severity</u> demonstrates the overall criticality of the risk.


5/16 PeckShield Audit Report #: 2022-140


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



6/16 PeckShield Audit Report #: 2022-140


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


Enumeration (CWE-699) [4], which is a community-developed list of software weakness types to


better delineate and organize weaknesses around concepts frequently encountered in software devel

opment. Though some categories used in CWE-699 may not be relevant in smart contracts, we use


the CWE categories in Table 1.4 to classify our findings.

##### **1.4 Disclaimer**


Note that this security audit is not designed to replace functional tests required before any software


release, and does not give any warranties on finding all possible security issues of the given smart


contract(s) or blockchain software, i.e., the evaluation result does not guarantee the nonexistence


of any further findings of security issues. As one audit-based assessment cannot be considered


comprehensive, we always recommend proceeding with several independent audits and a public bug


bounty program to ensure the security of smart contract(s). Last but not least, this security audit


should not be used as investment advice.


7/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**


Table 1.4: Common Weakness Enumeration (CWE) Classifications Used in This Audit


**<u><mark>Category</mark></u>** **<u><mark>Summary</mark></u>**
**Configuration** Weaknesses in this category are typically introduced during
<u>the</u> <u>configuration</u> <u>of</u> <u>the</u> <u>software.</u>
**Data** **Processing** **Issues** Weaknesses in this category are typically found in functional<u>ity</u> <u>that</u> <u>processes</u> <u>data.</u>
**Numeric** **Errors** Weaknesses in this category are related to improper calcula<u>tion</u> <u>or</u> <u>conversion</u> <u>of</u> <u>numbers.</u>
**Security** **Features** Weaknesses in this category are concerned with topics like
authentication, access control, confidentiality, cryptography,
and privilege management. (Software security is not security
<u>software.)</u>
**Time** **and** **State** Weaknesses in this category are related to the improper management of time and state in an environment that supports
simultaneous or near-simultaneous computation by multiple
<u>systems,</u> <u>processes,</u> <u>or</u> <u>threads.</u>
**Error** **Conditions,** Weaknesses in this category include weaknesses that occur if
**Return** **Values,** a function does not generate the correct return/status code,
**Status** **Codes** or if the application does not handle all possible return/status

<u>codes</u> <u>that</u> <u>could</u> <u>be</u> <u>generated</u> <u>by</u> <u>a</u> <u>function.</u>
**Resource** **Management** Weaknesses in this category are related to improper manage<u>ment</u> <u>of</u> <u>system</u> <u>resources.</u>
**Behavioral** **Issues** Weaknesses in this category are related to unexpected behav<u>iors</u> <u>from</u> <u>code</u> <u>that</u> <u>an</u> <u>application</u> <u>uses.</u>
**Business** **Logics** Weaknesses in this category identify some of the underlying
problems that commonly allow attackers to manipulate the
business logic of an application. Errors in business logic can
<u>be</u> <u>devastating</u> <u>to</u> <u>an</u> <u>entire</u> <u>application.</u>
**Initialization** **and** **Cleanup** Weaknesses in this category occur in behaviors that are used
<u>for</u> <u>initialization</u> <u>and</u> <u>breakdown.</u>
**Arguments** **and** **Parameters** Weaknesses in this category are related to improper use of
<u>arguments</u> <u>or</u> <u>parameters</u> <u>within</u> <u>function</u> <u>calls.</u>
**Expression** **Issues** Weaknesses in this category are related to incorrectly written
<u>expressions</u> <u>within</u> <u>code.</u>
**Coding** **Practices** Weaknesses in this category are related to coding practices
that are deemed unsafe and increase the chances that an exploitable vulnerability will be present in the application. They
may not directly introduce a vulnerability, but indicate the
<u>product</u> <u>has</u> <u>not</u> <u>been</u> <u>carefully</u> <u>developed</u> <u>or</u> <u>maintained.</u>


8/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**

## **2 | Findings**

##### **2.1 Summary**


Here is a summary of our findings after analyzing the StarkEx v4.5.0 implementation. During the


first phase of our audit, we study the smart contract source code and run our in-house static code


analyzer through the codebase. The purpose here is to statically identify known coding bugs, and


then manually verify (reject or confirm) issues reported by our tool. We further manually review


business logics, examine system operations, and place DeFi-related aspects under scrutiny to uncover


possible pitfalls and/or bugs.


**Severity** **#** **of** **Findings**


Critical 0


High 0


Medium 0


Low 0


Informational 3


Total 3


We have so far identified a list of potential issues: some of them involve subtle corner cases


that might not be previously thought of, while others refer to unusual interactions among multiple


contracts. For each uncovered issue, we have therefore developed test cases for reasoning, reproduc

tion, and/or verification. After further analysis and internal discussion, we determined a few issues


of varying severities that need to be brought up and paid more attention to, which are categorized in


the above table. More information can be found in the next subsection, and the detailed discussions


of each of them are in Section 3.


9/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**

##### **2.2 Key Findings**


Overall, these smart contracts are well-designed and engineered, though the implementation can be

improved by resolving the identified issues (shown in Table 2.1), including 3 informational recom
mendations.


Table 2.1: Key Audit Findings of StarkEx v4.5.0 Protocol


**<u><mark>ID</mark></u>** **<u><mark>Severity</mark></u>** **<u><mark>Title</mark></u>** **<u><mark>Category</mark></u>** **<u><mark>Status</mark></u>**
PVE-001 Informational Consistent Handling of ERC1155 Token Coding Practices Resolved
<u>Transfer</u> <u>Ins</u> <u>And</u> <u>Outs</u>

<u>PVE-002</u> <u>Informational</u> <u>Removal</u> <u>Of</u> <u>Unused</u> <u>State/Code</u> <u>Coding</u> <u>Practices</u> <u>Resolved</u>
<u>PVE-003</u> <u>Informational</u> <u>Proper</u> <u>Placement</u> <u>of</u> <u>globalConfigCode</u> <u>Coding</u> <u>Practices</u> <u>Resolved</u>


Beside the identified issues, we emphasize that for any user-facing applications and services, it is


always important to develop necessary risk-control mechanisms and make contingency plans, which


may need to be exercised before the mainnet deployment. The risk-control mechanisms should kick


in at the very moment when the contracts are being deployed on mainnet. Please refer to Section 3


for details.


10/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**

## **3 | Detailed Results**

##### **3.1 Consistent Handling of ERC1155 Token Transfer Ins And** **Outs**




  - ID: PVE-001


  - Severity: Low


  - Likelihood: Low


  - Impact: Low


**Description**




- Target: `TokenTransfers`


- Category: Coding Practices [3]


- CWE subcategory: CWE-1099 [1]



The `StarkEx` is an `STARK` -powered scalability engine for crypto exchanges. The audited version enhances


the earlier versions with numerous features. While examining a specific feature on the support of


`ERC1155` tokens, we notice the current implementation can be improved for consistency.


To elaborate, we show below the related functions `transferInWithTokenId()` and `transferOutWithTokenId`


`()` . As the names indicate, they are designed to transfer in or out `ERC1155` or `ERC721` tokens. It comes


to our attenion that there exists certain (minor) inconsistency. In particular, the first function makes

an early exist when the given `quantizedAmount` is 0, which is missing in the second function. For

consistency, we can arrange the same early exit in the second function.


51 <mark>`function`</mark> <mark>`transferInWithTokenId (`</mark>
52 <mark>`uint256`</mark> <mark>`assetType,`</mark>
53 <mark>`uint256`</mark> <mark>`tokenId,`</mark>
54 <mark>`uint256`</mark> <mark>`quantizedAmount`</mark>
55 <mark>`)`</mark> <mark>`internal`</mark> <mark>`override`</mark> <mark>`{`</mark>
56 <mark>`require`</mark> <mark>`( isAssetTypeWithTokenId (assetType),`</mark> <mark>`" FUNGIBLE_ASSET_TYPE "`</mark> <mark>`);`</mark>
57 <mark>`if`</mark> <mark>`( quantizedAmount`</mark> <mark>`==`</mark> <mark>`0)`</mark> <mark>`return`</mark> <mark>`;`</mark>


59 <mark>`if`</mark> <mark>`(isERC721(assetType))`</mark> <mark>`{`</mark>
60 <mark>`require`</mark> <mark>`( quantizedAmount`</mark> <mark>`==`</mark> <mark>`1,`</mark> <mark>`" ILLEGAL_NFT_BALANCE "`</mark> <mark>`);`</mark>
61 <mark>`transferInNft (assetType,`</mark> <mark>`tokenId);`</mark>
62 <mark>`}`</mark> <mark>`else`</mark> <mark>`{`</mark>
63 <mark>`transferInSft (assetType,`</mark> <mark>`tokenId,`</mark> <mark>`quantizedAmount );`</mark>


11/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**


64 <mark>`}`</mark>
65 <mark>`}`</mark>


Listing 3.1: `transferInWithTokenId()`


152 <mark>`function`</mark> <mark>`transferOutWithTokenId (`</mark>
153 <mark>`address`</mark> <mark>`recipient,`</mark>
154 <mark>`uint256`</mark> <mark>`assetType,`</mark>
155 <mark>`uint256`</mark> <mark>`tokenId,`</mark>
156 <mark>`uint256`</mark> <mark>`quantizedAmount`</mark>
157 <mark>`)`</mark> <mark>`internal`</mark> <mark>`override`</mark> <mark>`{`</mark>
158 <mark>`require`</mark> <mark>`( isAssetTypeWithTokenId (assetType),`</mark> <mark>`" FUNGIBLE_ASSET_TYPE "`</mark> <mark>`);`</mark>
159 <mark>`if`</mark> <mark>`(isERC721(assetType))`</mark> <mark>`{`</mark>
160 <mark>`require`</mark> <mark>`( quantizedAmount`</mark> <mark>`==`</mark> <mark>`1,`</mark> <mark>`" ILLEGAL_NFT_BALANCE "`</mark> <mark>`);`</mark>
161 <mark>`transferOutNft (recipient,`</mark> <mark>`assetType,`</mark> <mark>`tokenId);`</mark>
162 <mark>`}`</mark> <mark>`else`</mark> <mark>`{`</mark>
163 <mark>`transferOutSft (recipient,`</mark> <mark>`assetType,`</mark> <mark>`tokenId,`</mark> <mark>`quantizedAmount );`</mark>
164 <mark>`}`</mark>
165 <mark>`}`</mark>


Listing 3.2: `transferInWithTokenId()`


Similarly, when analyzing two other related functions `depositWithTokenIdReclaim()` and `depositNftReclaim`


`()`, we notice both functions take four arguments, i.e., `starkKey`, `assetType`, `tokenId`, and `vaultId` .


However, the first function takes the four arguments in the order of `starkKey`, `assetType`, `tokenId`, and


`vaultId` while the second function takes the order of `starkKey`, `assetType`, `vaultId`, and `tokenId` . For


improved readability and maintenance, we suggest to make the same ordering of these arguments.


**Recommendation** Resolve the unnecessary inconsistency in the afore-mentioned functions.


**Status** The issue has been resolved in the following commit: `[f91c804.](https://github.com/starkware-libs/starkex2.0-contracts/commit/f91c804)`

##### **3.2 Removal Of Unused State/Code**




- ID: PVE-002


- Severity: Informational


- Likelihood: N/A


- Impact: N/A


**Description**




- Target: `GenericGovernance,` `NamedStorage`


- Category: Coding Practices [3]


- CWE subcategory: CWE-563 [2]



The `StarkEx` protocol makes good use of a number of reference contracts, such as `ERC20` and `ERC721`,


to facilitate its code implementation and organization. For example, the `Deposits` smart contract has


12/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**


so far imported at least five reference contracts. However, we observe the inclusion of certain unused


code or the presence of unnecessary redundancies that can be safely removed.


For example, if we examine closely the `NamedStorage` library contract, there are a number of


functions that are defined, but not used. This library provides a clean abstraction in accessing basic


low-level basic storage, in storage locations out of the low linear address space. However, this entire


library contract is not used in current code base and is therefore suggested for removal.


9 <mark>`library`</mark> <mark>`NamedStorage`</mark> <mark>`{`</mark>
10 <mark>`function`</mark> <mark>`bytes32ToUint256Mapping (`</mark> <mark>`string`</mark> <mark>`memory`</mark> <mark>`tag_)`</mark>
11 <mark>`internal`</mark>
12 <mark>`pure`</mark>
13 <mark>`returns`</mark> <mark>`(`</mark> <mark>`mapping`</mark> <mark>`(`</mark> <mark>`bytes32`</mark> <mark>`=>`</mark> <mark>`uint256`</mark> <mark>`)`</mark> <mark>`storage`</mark> <mark>`randomVariable )`</mark>
14 <mark>`{`</mark>
15 <mark>`bytes32`</mark> <mark>`location`</mark> <mark>`=`</mark> <mark>`keccak256`</mark> <mark>`(abi. encodePacked (tag_));`</mark>
16 <mark>`assembly`</mark> <mark>`{`</mark>
17 <mark>`randomVariable_slot`</mark> <mark>`:=`</mark> <mark>`location`</mark>
18 <mark>`}`</mark>
19 <mark>`}`</mark>
20 <mark>`...`</mark>
21 <mark>`}`</mark>


Listing 3.3: The `NamedStorage` Contract


Similarly, there exists another contract `GenericGovernance`, which is not used in the current pro

tocol and can be safely removed.


**Recommendation** Consider the removal of the redundant state (or code) with a simplified,


consistent implementation.


**Status** The team clarifies that the above-mentioned two contract files are in use by other


components that are not included in this audit ( `StarkNet` etc.)

##### **3.3 Proper Placement of globalConfigCode**




- ID: PVE-003


- Severity: Informational


- Likelihood: N/A


- Impact: N/A


**Description**




- Target: `MainStorage`


- Category: Coding Practices [3]


- CWE subcategory: CWE-563 [2]



The audited `StarkEx` version introduces a new global state `globalConfigCode` . Our analysis shows


this new global state is only used in `StarkExchange` . As mentioned earlier, there are two versions of


`StarkEx` : One for spot trading ( `StarkExchange` ) and one for derivative trading ( `StarkPerpetual` ). The


13/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**


use of `globalConfigCode` only in `StarkExchange` indicates that it should be included inside `StarkExchange`,


instead of the current `MainStorage` (that also serves `StarkPerpetual` ).


100 <mark>`//`</mark> <mark>`Mapping`</mark> <mark>`for`</mark> <mark>`timelocked`</mark> <mark>`actions.`</mark>
101 <mark>`//`</mark> <mark>`A`</mark> <mark>`actionKey`</mark> <mark>`=>`</mark> <mark>`activation`</mark> <mark>`time.`</mark>
102 <mark>`mapping`</mark> <mark>`(`</mark> <mark>`bytes32`</mark> <mark>`=>`</mark> <mark>`uint256`</mark> <mark>`)`</mark> <mark>`actionsTimeLock ;`</mark>
103
104 <mark>`//`</mark> <mark>`Append`</mark> <mark>`only`</mark> <mark>`list`</mark> <mark>`of`</mark> <mark>`requested`</mark> <mark>`forced`</mark> <mark>`action`</mark> <mark>`hashes.`</mark>
105 <mark>`bytes32 []`</mark> <mark>`actionHashList ;`</mark>
106 <mark>`//`</mark> <mark>`----`</mark> <mark>`END`</mark> <mark>`OF`</mark> <mark>`MAIN`</mark> <mark>`STORAGE`</mark> <mark>`AS`</mark> <mark>`DEPLOYED`</mark> <mark>`IN`</mark> <mark>`STARKEX3 .0`</mark> <mark>`----`</mark>
107 <mark>`//`</mark> <mark>`----`</mark> <mark>`END`</mark> <mark>`OF`</mark> <mark>`MAIN`</mark> <mark>`STORAGE`</mark> <mark>`AS`</mark> <mark>`DEPLOYED`</mark> <mark>`IN`</mark> <mark>`STARKEX4 .0`</mark> <mark>`----`</mark>
108
109 <mark>`//`</mark> <mark>`Rollup`</mark> <mark>`Vaults`</mark> <mark>`Tree`</mark> <mark>`Root`</mark> <mark>`&`</mark> <mark>`Height.`</mark>
110 <mark>`uint256`</mark> <mark>`rollupVaultRoot ;`</mark> <mark>`//`</mark> <mark>`NOLINT:`</mark> <mark>`constable -states`</mark> <mark>`uninitialized -state.`</mark>
111 <mark>`uint256`</mark> <mark>`rollupTreeHeight ;`</mark> <mark>`//`</mark> <mark>`NOLINT:`</mark> <mark>`constable -states`</mark> <mark>`uninitialized -state.`</mark>
112
113 <mark>`uint256`</mark> <mark>`globalConfigCode ;`</mark> <mark>`//`</mark> <mark>`NOLINT:`</mark> <mark>`constable -states`</mark> <mark>`uninitialized -state.`</mark>


Listing 3.4: The `MainStorage` Contract


**Recommendation** Relocate the new state `globalConfigCode` to the `StarkExState` data structure,


instead of the current `MainStorage` .


**Status** This issue has been confirmed. The team indicates that while this `globalConfigCode`


is currently used only on `StarkExchange`, there is a plan to use this item in future versions of


`StarkPerpetual` .


14/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**

## **4 | Conclusion**


In this audit, we have analyzed the design and implementation of the `StarkEx` `v4.5.0` protocol, which


utilizes `zkSTARK` -based cryptographic proofs to scale up Ethereum on-chain transaction throughputs


to support both spot and derivative trading. The system presents a clean and consistent design


that makes it distinctive and valuable when compared with current decentralized exchange protocols.


During the audit, we notice that the current code base is well organized and those identified issues


are promptly confirmed and fixed.


Meanwhile, we need to emphasize that smart contracts as a whole are still in an early, but exciting


stage of development. To improve this report, we greatly appreciate any constructive feedbacks or


suggestions, on our methodology, audit findings, or potential gaps in scope/coverage.


15/16 PeckShield Audit Report #: 2022-140


**<u>Public</u>**

## **References**


[1] MITRE. CWE-1099: Inconsistent Naming Conventions for Identifiers. [https://cwe.mitre.org/](https://cwe.mitre.org/data/definitions/1099.html)


[data/definitions/1099.html.](https://cwe.mitre.org/data/definitions/1099.html)


[2] MITRE. CWE-563: Assignment to Variable without Use. [https://cwe.mitre.org/data/](https://cwe.mitre.org/data/definitions/563.html)


[definitions/563.html.](https://cwe.mitre.org/data/definitions/563.html)


[3] MITRE. CWE CATEGORY: Bad Coding Practices. [https://cwe.mitre.org/data/definitions/](https://cwe.mitre.org/data/definitions/1006.html)


[1006.html.](https://cwe.mitre.org/data/definitions/1006.html)


[4] MITRE. CWE VIEW: Development Concepts. [https://cwe.mitre.org/data/definitions/699.html.](https://cwe.mitre.org/data/definitions/699.html)


[5] [OWASP. Risk Rating Methodology. https://www.owasp.org/index.php/OWASP_Risk_Rating_](https://www.owasp.org/index.php/OWASP_Risk_Rating_Methodology)


[Methodology.](https://www.owasp.org/index.php/OWASP_Risk_Rating_Methodology)


[6] PeckShield. PeckShield Inc. [https://www.peckshield.com.](https://www.peckshield.com)


16/16 PeckShield Audit Report #: 2022-140


