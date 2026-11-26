### **Auditing Report**

**Hardening Blockchain Security with Formal Methods**

#### **FOR**

### SP1 Call Contract

#### Veridise Inc. July 2, 2025


`▶` **Prepared For:**


Succinct

[https://www.succinct.xyz/](https://www.succinct.xyz/)


`▶` **Prepared By:**


Jon Stephens
Petr Susil


`▶` **Contact Us:**


contact@veridise.com


`▶` **Version History:**


July 2, 2025 V1
June 30, 2025 Initial Draft


**© 2025 Veridise Inc. All Rights Reserved.**


## **Contents**

**Contents** **iii**


**1** **Executive Summary** **1**


**2** **Project Dashboard** **3**


**3** **Security Assessment Goals and Scope** **4**
3.1 Security Assessment Goals . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4
3.2 Security Assessment Methodology & Scope . . . . . . . . . . . . . . . . . . . . 4
3.3 Classification of Vulnerabilities . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5


**4** **Trust Model** **6**
4.1 Operational Assumptions. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6


**5** **Vulnerability Report** **7**
5.1 Detailed Description of Issues . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8
5.1.1 V-SP1CC-VUL-001: Users can Incorrectly Prove Log Absence . . . . . . . 8
5.1.2 V-SP1CC-VUL-002: Critical Anchor Consistency Checks Only Performed
During Call Execution . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10
5.1.3 V-SP1CC-VUL-003: Length of branch not enforced . . . . . . . . . . . . . 12
5.1.4 V-SP1CC-VUL-004: Unused ‘state_requests‘ Field can be Manipulated . 14
5.1.5 V-SP1CC-VUL-005: Public Values May Omit Execution Environment
Metadata . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15
5.1.6 V-SP1CC-VUL-006: Insufficient Block Number Validation in Block Anchor
Verification . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16
5.1.7 V-SP1CC-VUL-007: The execute Function May Encourage Unsafe Usage
Patterns . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18
5.1.8 V-SP1CC-VUL-008: Loss of Variant Type When Converting BeaconAnchorId to U256 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19
5.1.9 V-SP1CC-VUL-009: Missing Validation of genesisHash in Uniswap Proof
Verification . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20
5.1.10 V-SP1CC-VUL-010: Misleading Error Message on Transaction Reversion 21
5.1.11 V-SP1CC-VUL-011: Unused BeaconBlockField Enum . . . . . . . . . . . 22
5.1.12 V-SP1CC-VUL-012: get_beacon_root_from_state Deviates from EIP-4788
Specification . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23
5.1.13 V-SP1CC-VUL-013: Inconsistent AnchorType in Guest and Verifier Contract 24
5.1.14 V-SP1CC-VUL-014: No Genesis Hash Validation Limits Assurance of
Chain Configuration . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


**Glossary** **26**


Veridise Audit Report: SP1 Call Contract © 2025 Veridise Inc.


## **Executive Summary**
# **1**

From June 23, 2025 to June 26, 2025, Succinct engaged Veridise to conduct a security assessment
of their SP1 Call Contract. The security assessment covered the SP1 Call Contract library which
allows developers to create proofs about block information and calls performed off-chain over
on-chain state with the SP1 zkVM. Additionally, the security assessment covered a solidity
library to validate the public information made available in a proof and an example zkVM
application that queries Uniswap. Veridise conducted the assessment over 8 person-days, with
2 security analysts reviewing the project over 4 days on commit 6ccad76. The review strategy
involved a tool-assisted analysis of the program source code performed by Veridise security
analysts as well as thorough code review.


**Project Summary.** SP1 Contract-Call enables the generation of zero-knowledge proofs (ZKPs)
for off-chain contract execution. It allows complex, computationally heavy contract calls to be
run off-chain, producing a cryptographic proof that verifies the correct result. This proof can
then be verified on-chain at minimal cost, reducing gas usage while preserving trust in the
outcome and supporting more efficient decentralized applications.


The system consists of an off-chain client executor that gathers blockchain state at a specific block
and re-executes the target contract logic inside a zero-knowledge virtual machine, and generates
a proof. Utilities are also provided to query the execution block header, such as querying the
logs of a given block. On-chain, a Solidity contract library (such as ContractCall.sol and example
implementations like UniswapCall.sol) verifies the proof’s public outputs, allowing applications
to incorporate the results securely without repeating expensive computations.


**Code Assessment.** The SP1 Call Contract developers provided the source code of the library
for the code review. The source code appears to be mostly original code written by the SP1
Call Contract developers. It contains some documentation in the form of READMEs and
documentation comments on functions and important structs. To facilitate the Veridise security
analysts’ understanding of the code, the developers also provided the developer documentation
site for the project as well as documentation for the RSP library, which contains the bulk of the
contract execution logic. The source code contained a set of example applications to test the
library and demonstrate the functionality. These examples exercised most of the main features
provided by the library but a few were incomplete.


**Summary of Issues Detected.** The security assessment uncovered 14 issues, 2 of which are
assessed to be of high severity by the Veridise analysts. Specifically, auditors discovered that
users can incorrectly prove the absence of a log, which could lead to false claims about contract
event emissions and compromise downstream processing (V-SP1CC-VUL-001). Additionally,
critical anchor consistency checks are only performed during contract calls, leaving proof
generation susceptible to inconsistencies that could undermine trust in the verified result
(V-SP1CC-VUL-002).


Veridise Audit Report: SP1 Call Contract © 2025 Veridise Inc.


_2_ _Contents_


The assessment additionally identified 3 medium-severity issues as well as 4 low-severity issues
and 5 warnings. Auditors found that public values may omit execution environment metadata,
potentially limiting the ability of verifiers to fully assess the context of a proof (V-SP1CC-VUL003). The length of a branch is not enforced, which could allow malformed proofs that bypass
certain structural checks (V-SP1CC-VUL-004). Additionally, an unused ‘state_requests‘ field
can be manipulated without affecting proof validity, introducing unnecessary surface area for
misuse (V-SP1CC-VUL-005).


The SP1 Call Contract developers have provided fixes for all of the identified issues.


**Recommendations.** After conducting the assessment of the protocol, the security analysts
had a few suggestions to improve the SP1 Call Contract.


_Documentation._ The security analysts recommend extending the project’s documentation with
a security section that explains the security implications of the validation performed in the
guest and the smart contract code. This is to ensure that developers are aware of the validation
required to securely interact with the library’s components in case they decide to add any
custom logic. Additionally, we recommend including a best practices page to ensure developers
know at a minimum to:


1. Always construct the client executor rather than using the guest input as the client executor
performs vital validation.
2. On-chain they must always validate the authenticity of the block (unless in some rare
cases they want to allow proofs over artificial states to be posted).
3. It should be encouraged to check the chain configuration hash in addition to the block to
ensure users configured the environment correctly.


_Examples._ The library already contains several examples that demonstrate how to use the library
in practice. The Veridise security analysts noticed that one of these examples was incomplete
(example-deploy) and one skipped important validation (events). We recommend ensuring that
all provided examples are complete and checked to ensure that the library is used safely as
external users may use these examples as they develop similar applications. Additionally, we
recommend that the developers ensure that these examples cover major use-cases of the library
(the only example to demonstrate deploying a contract is incomplete).


**Disclaimer.** We hope that this report is informative but provide no warranty of any kind,
explicit or implied. The contents of this report should not be construed as a complete guarantee
that the system is secure in all dimensions. In no event shall Veridise or any of its employees be
liable for any claim, damages or other liability, whether in an action of contract, tort or otherwise,
arising from, out of or in connection with the results reported here.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


## **Project Dashboard**
# **2**

**Table 2.1:** Application Summary.


**<u><mark>Name</mark></u>** **<u><mark>Version</mark></u>** **<u><mark>Type</mark></u>** **<u><mark>Platform</mark></u>**
<mark>SP1 Call Contract</mark> 6ccad76 <mark>Rust, Solidity</mark> <mark>SP1, Ethereum</mark>


**Table 2.2:** Engagement Summary.


**<u><mark>Dates</mark></u>** **<u><mark>Method</mark></u>** **<u><mark>Consultants Engaged</mark></u>** **<u><mark>Level of Efort</mark></u>** **f**
<mark>June 23–June 26, 2025</mark> <mark>Manual & Tools</mark> <mark>2</mark> <mark>8 person-days</mark>


**Table 2.3:** Vulnerability Summary.


**<u><mark>Name</mark></u>** **<u><mark>Number</mark></u>** **<u><mark>Acknowledged</mark></u>** **<u><mark>Fixed</mark></u>**
<u><mark>Critical-Severity Issues</mark></u> <u><mark>0</mark></u> <u><mark>0</mark></u> <u><mark>0</mark></u>
<u><mark>High-Severity Issues</mark></u> <u><mark>2</mark></u> <u><mark>2</mark></u> <u><mark>2</mark></u>
<u><mark>Medium-Severity Issues</mark></u> <u><mark>3</mark></u> <u><mark>3</mark></u> <u><mark>3</mark></u>
<u><mark>Low-Severity Issues</mark></u> <u><mark>4</mark></u> <u><mark>4</mark></u> <u><mark>4</mark></u>
<u><mark>Warning-Severity Issues</mark></u> <u><mark>5</mark></u> <u><mark>5</mark></u> <u><mark>5</mark></u>
<u><mark>Informational-Severity Issues</mark></u> <u><mark>0</mark></u> <u><mark>0</mark></u> <u><mark>0</mark></u>
<mark>TOTAL</mark> <mark>14</mark> <mark>14</mark> <mark>14</mark>


**Table 2.4:** Category Breakdown.


**<u><mark>Name</mark></u>** **<u><mark>Number</mark></u>**
<mark>Data Validation</mark> <mark>7</mark>
<mark>Usability Issue</mark> <mark>4</mark>
<mark>Logic Error</mark> <mark>2</mark>
<u><mark>Dead Code</mark></u> <u><mark>1</mark></u>


Veridise Audit Report: SP1 Call Contract © 2025 Veridise Inc.


## **Security Assessment Goals and Scope**
# **3**

#### **3.1 Security Assessment Goals**

The engagement was scoped to provide a security assessment of SP1 Call Contract’s smart
contracts. During the assessment, the security analysts aimed to answer questions such as:


`▶` Does the guest validate the accuracy of the information provided by the host?

`▶` Does the commitment contain all the information necessary to validate the EVM environ
ment in the guest?

`▶` Can a malicious user prove inaccurate information assuming the zkVM application is

honest and implemented correctly?

`▶` Does the smart contract library provide all necessary utilities to validate a commitment?

`▶` Can a malicious user bypass the smart contract library’s validation assuming that the

smart contract is honest and implemented correctly?

`▶` Does the uniswap example correctly demonstrate how to build a zkVM application with

the SP1 Call Contract library?

`▶` Are anchor values and block metadata properly enforced to prevent state inconsistencies?

`▶` Is the interface between the guest and the smart contract verifier free from ambiguity or

missing data that could be exploited?

`▶` Are there clear guidelines or safeguards in place to prevent common integration mistakes

when using the SP1 Call Contract library?

#### **3.2 Security Assessment Methodology & Scope**


**Security Assessment Methodology.** To address the questions above, the audit involved a
thorough manual review of the protocol by human experts.


_Scope_ . The scope of this security assessment is limited to the crates/client-executor/src/,

contracts/src/ and examples/uniswap/ directories of the source code provided by the SP1 Call
Contract developers. These directories contain the SP1 library implementation, smart contract
validation library and uniswap example respectively. From these directories, the following files
were in-scope:


`▶` crates/client-executor/src/anchor.rs

`▶` crates/client-executor/src/errors.rs

`▶` crates/client-executor/src/io.rs

`▶` crates/client-executor/src/lib.rs

`▶` contracts/src/ContractCall.sol

`▶` examples/uniswap/client/src/main.rs

`▶` examples/uniswap/contracts/src/UniswapCall.sol


Veridise Audit Report: SP1 Call Contract © 2025 Veridise Inc.


_5_ _Contents_


_Methodology_ . Veridise security analysts reviewed the reports of previous audits for SP1 Call
Contract, inspected the provided tests, and read the SP1 Call Contract documentation. They
then began a manual review of the code.

#### **3.3 Classification of Vulnerabilities**


When Veridise security analysts discover a possible security vulnerability, they must estimate

its severity by weighing its potential impact against the likelihood that a problem will arise.


The severity of a vulnerability is evaluated according to the Table 3.1.


**Table 3.1:** Severity Breakdown.


<u>Somewhat Bad</u> <u>Bad</u> <u>Very Bad</u> <u>Protocol Breaking</u>
<u>Not Likely</u> <u><mark>Info</mark></u> <u><mark>Warning</mark></u> <u><mark>Low</mark></u> <u><mark>Medium</mark></u>
<u>Likely</u> <u><mark>Warning</mark></u> <u><mark>Low</mark></u> <u><mark>Medium</mark></u> <u><mark>High</mark></u>
<u>Very Likely</u> <u><mark>Low</mark></u> <u><mark>Medium</mark></u> <u><mark>High</mark></u> <u><mark>Critical</mark></u>


The likelihood of a vulnerability is evaluated according to the Table 3.2.


**Table 3.2:** Likelihood Breakdown


<u>Not Likely</u> <u>A small set of users must make a specific mistake</u>
Requires a complex series of steps by almost any user(s)
Likely              - OR <u>Requires a small set of users to perform an action</u>
Very Likely Can be easily performed by almost anyone


The impact of a vulnerability is evaluated according to the Table 3.3:


**Table 3.3:** Impact Breakdown


<u>Somewhat Bad</u> <u>Inconveniences a small number of users and can be fixed by the user</u>
Affects a large number of people and can be fixed by the user
Bad             - OR <u>Afects a very small number of people and requires aid to ff</u> ix
Affects a large number of people and requires aid to fix
Very Bad            - OR Disrupts the intended behavior of the protocol for a small group of
<u>users through no fault of their own</u>
Protocol Breaking Disrupts the intended behavior of the protocol for a large group of
users through no fault of their own


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


## **Trust Model**
# **4**

#### **4.1 Operational Assumptions.**

In addition to assuming that any out-of-scope components behave correctly, Veridise analysts
assumed the following properties held when modeling security for SP1 Call Contract:


`▶` That users of the SP1 Call Contract zkVM library invoke the library utilities correctly. More

specifically, it was assumed that users would commit any produced public information,
invoke the necessary functions to validate the guest input data.

`▶` That users of the SP1 Call Contract smart contract library properly use the provided

library utilities. More specifically, it was assumed that users would invoke the SP1 verifier
to verify the proof and would validate the accuracy of public information using either the
provided library functionality or would perform custom validation if necessary.

`▶` Users have taken any necessary precautions to protect private inputs provided to the

zkVM application.


Veridise Audit Report: SP1 Call Contract © 2025 Veridise Inc.


## **Vulnerability Report**
# **5**

This section presents the vulnerabilities found during the security assessment. For each issue
found, the type of the issue, its severity, location in the code base, and its current status (i.e.,
acknowledged, fixed, etc.) is specified. Table 5.1 summarizes the issues discovered:


**<u>Table 5.1:</u>** <u>Summary of Discovered Vulnerabilities.</u>
**<u><mark>ID</mark></u>** **<u><mark>Description</mark></u>** **<u><mark>Severity</mark></u>** **<u><mark>Status</mark></u>**
<mark>V-SP1CC-VUL-001</mark> <mark>Users can Incorrectly Prove Log Absence</mark> <mark>High</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-002</mark> <mark>Critical Anchor Consistency Checks Only . . .</mark> <mark>High</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-003</mark> <mark>Length of branch not enforced</mark> <mark>Medium</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-004</mark> <mark>Unused ‘state_requests‘ Field can be . . .</mark> <mark>Medium</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-005</mark> <mark>Public Values May Omit Execution . . .</mark> <mark>Medium</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-006</mark> <mark>Insuf</mark> fi <mark>cient Block Number Validation in . . .</mark> <mark>Low</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-007</mark> <mark>The execute Function May Encourage . . .</mark> <mark>Low</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-008</mark> <mark>Loss of Variant Type When Converting . . .</mark> <mark>Low</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-009</mark> <mark>Missing Validation of genesisHash in . . .</mark> <mark>Low</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-010</mark> <mark>Misleading Error Message on Transaction . . .</mark> <mark>Warning</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-011</mark> <mark>Unused BeaconBlockField Enum</mark> <mark>Warning</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-012</mark> <mark>get_beacon_root_from_state Deviates . . .</mark> <mark>Warning</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-013</mark> <mark>Inconsistent AnchorType in Guest and . . .</mark> <mark>Warning</mark> <mark>Fixed</mark>
<mark>V-SP1CC-VUL-014</mark> <mark>No Genesis Hash Validation Limits . . .</mark> <mark>Warning</mark> <mark>Fixed</mark>


Veridise Audit Report: SP1 Call Contract © 2025 Veridise Inc.


_8_ _Contents_

#### **5.1 Detailed Description of Issues**


**5.1.1** **V-SP1CC-VUL-001: Users can Incorrectly Prove Log Absence**


**<u><mark>Severity</mark></u>** <u><mark>High</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Logic Error</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./crates/client-executor/src/lib.rs</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./crates/client-executor/src/lib.rs:249-255</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>0984bb9</mark>


**Description** The ClientExecutor initializes its logs field by iterating over the transaction
receipts provided in the input EvmSketchInput. However, the logic assumes that if receipts are
not provided (i.e., the receipts field is None), then the block contained no logs. Consequently,
the logs vector is set to an empty list regardless of whether receipts were omitted or the block
truly contained no logs:


1

2 **impl** <’a, P: Primitives> ClientExecutor<’a, P> {

3 **fn** new(state <sup>_</sup> sketch: &’a EvmSketchInput) -> **Result** < **Self**, ClientError> {


4 ...


5

6 **let** logs = state <sup>_</sup> sketch


7 .receipts

8 .as <sup>_</sup> ref()

9 .unwrap <sup>_</sup> or(& **vec!** [])


10 .iter()

11 .flat <sup>_</sup> map(|r| r.logs().to <sup>_</sup> vec())


12 .collect();


13


14 ...


15 }


16 }


This behavior conflates two distinct cases:


1. A block genuinely contains no logs (e.g., no transactions or transactions did not emit
events).
2. Receipts were excluded from the input, and logs could not be determined.


This distinction becomes critical in contexts where logs are queried in zkVM applications.
Developers that make use of this functionality will likely invoke the get <sup>_</sup> logs function to filter
the internal logs vector. This function determines if an emitted log matches the input filter and
so it could return an empty list of matching logs if no such logs were found _or_ if the user
provided no receipts in the input. This opens up a potential vector for proof forgery: a
malicious user could omit receipts from the input and generate a proof that falsely
demonstrates the absence of events.


**Impact** Consumers of the proof may misinterpret the absence of logs as an indication that no
events were emitted, which may not be true. This could lead to incorrect or misleading proofs


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_9_ _Contents_


to be emitted. For instance, a proof consumer may incorrectly conclude that a certain event did
not occur, enabling malicious actors to craft proofs that omit receipts to suppress relevant log
data.


**Recommendation** Disambiguate between "no logs present" and "logs unavailable" by making
the logs field an Option. This would allow get <sup>_</sup> logs to throw an error if logs are queried but
were not provided by the user.


**Developer response** The suggested fix was implemented by the developers.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_10_ _Contents_


**5.1.2** **V-SP1CC-VUL-002: Critical Anchor Consistency Checks Only Performed**
**During Call Execution**


**<u><mark>Severity</mark></u>** <u><mark>High</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./crates/client-executor/src/lib.rs</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./crates/client-executor/src/lib.rs:269-287</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>804a19a</mark>


**Description** The ClientExecutor is responsible for performing blockchain state validation
and call execution. When a contract call is executed via the execute method, the associated

Anchor is resolved using the resolve() function as shown below.


1 **impl** <’a, P: Primitives> ClientExecutor<’a, P> {

2 **pub** **fn** execute(& **self**, call: ContractInput) -> eyre:: **Result** <ContractPublicValues>


{

3 **let** cache <sup>_</sup> db = CacheDB::new(& **self** .witness <sup>_</sup> db);

4 **let** tx <sup>_</sup> output =

5 P::transact(&call, cache <sup>_</sup> db, **self** .anchor.header(), U256::ZERO, **self** .

chain <sup>_</sup> spec.clone())


6 .unwrap();

7 **let** tx <sup>_</sup> output <sup>_</sup> bytes = tx <sup>_</sup> output.result.output().ok <sup>_</sup> or <sup>_</sup> eyre("Error decoding


result")?;

8 **let** resolved = **self** .anchor.resolve();


9

10 **let** public <sup>_</sup> values = ContractPublicValues::new(


11 call,

12 tx <sup>_</sup> output <sup>_</sup> bytes.clone(),

13 resolved. **id**,


14 resolved.hash,

15 **self** .anchor.ty(),

16 **self** .genesis <sup>_</sup> hash,


17 );


18

19 **Ok** (public <sup>_</sup> values)


20 }


21 }


This function performs critical consistency checks, such as ensuring the execution block
matches the referenced beacon block (e.g., in the case of EIP-4788 or consensus anchors).
However, this logic is only invoked when a contract call is executed. Applications that use the
library solely for log retrieval or extracting block metadata do not trigger resolve() and
therefore skip anchor consistency checks entirely.


As an example, the get <sup>_</sup> logs() method does not resolve the anchor, nor does the creation of the

ClientExecutor itself enforce consistency between execution and beacon blocks. This allows
proofs to be generated over inconsistent or manipulated anchor data if no contract call is
made-particularly problematic in applications that only query event logs or metadata without
executing a transaction. Notably, this occurs in the events example provided in the call
contracts library.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_11_ _Contents_


**Impact** Applications using this library without executing a contract call may unknowingly
operate over an unresolved and potentially inconsistent anchor. In such cases:


1. **No public values are committed to the journal**, meaning the authenticity of the block
would not be enforced.
2. **No consistency checks are applied**, allowing mismatches between the execution block
and beacon block (e.g., forged alignment between the state and a fake beacon root).


This enables an attacker to prove arbitrary information about a block by constructing inconsistent
anchor inputs-e.g., using the correct block state but a mismatched beacon block root-without
being detected.


The issue is particularly concerning for light clients or zero-knowledge applications that rely on
event querying or read-only metadata, such as those inspired by the events example in the
repository.


**Recommendation** Ensure that anchor resolution and consistency validation are enforced
regardless of whether a contract call is executed.


**Developer response** The developers moved the anchor resolution into the creation of the
client executor. The construction of this struct will therefore ensure that all state is consistent
regardless of whether a call is invoked. Succinct should ensure their documentation states
that the construction of the ClientExecutor is required (or strongly recommended) and that
information should not be manually retrieved from the input.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_12_ _Contents_


**5.1.3** **V-SP1CC-VUL-003: Length of branch not enforced**


**<u><mark>Severity</mark></u>** <u><mark>Medium</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>crates/client-executor/src/anchor.rs</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>crates/client-executor/src/anchor.rs:372-390</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>10fcc99</mark>


**Description** The rebuild <sup>_</sup> merkle <sup>_</sup> root function reconstructs a Merkle root by iteratively
hashing a provided leaf with elements of a branch slice, guided by the specified

generalized <sup>_</sup> index:


1 **pub** **fn** rebuild <sup>_</sup> merkle <sup>_</sup> root(leaf: B256, generalized <sup>_</sup> index: **usize**, branch: &[B256]) ->


B256 {

2 **let** **mut** current <sup>_</sup> hash = leaf;

3 **let** depth = generalized <sup>_</sup> index.ilog2();

4 **let** **mut** index = generalized <sup>_</sup> index       - (1 << depth);

5 **let** **mut** hasher = Sha256::new();


6

7 **for** sibling **in** branch {


8 ...


9 }


10

11 current <sup>_</sup> hash


12 }


The expected length of branch is derived from the Merkle depth, computed as

depth = generalized <sup>_</sup> index.ilog2(). However, the function does not validate that the
provided branch has the correct number of elements. Specifically:


`▶` If branch.len() < depth, the function will stop early and return an invalid root.

`▶` If branch.len()      - depth, excess elements are silently ignored.

`▶` If branch.is <sup>_</sup> empty(), the function simply returns the leaf unchanged, regardless of

generalized <sup>_</sup> index.


These behaviors rely entirely on the caller to provide a well-formed Merkle proof and do not
enforce structural correctness internally.


**Impact** An incorrect branch length can increase the likelihood of a pre-image attack, but can
also result in the following issues:


`▶` **API Misuse:** Callers may accidentally pass malformed proofs that yield incorrect roots

without immediate failure.

`▶` **Logic Bugs:** An unexpectedly short or long branch may signal an upstream bug that is

silently ignored.

`▶` **Weak Verification Contracts:** If this function is reused in lower-trust contexts (e.g., generic

proof consumers), it may incorrectly accept invalid proofs.


In particular, returning the leaf when branch is empty can result in verification logic treating an
unverified leaf as a valid Merkle root, which is a subtle but dangerous pitfall.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_13_ _Contents_


**Recommendation** Enforce assert <sup>_</sup> eq!(branch.len(), depth ).


**Developer response** The developers implemented the recommended fix.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_14_ _Contents_


**5.1.4** **V-SP1CC-VUL-004: Unused ‘state_requests‘ Field can be Manipulated**


**<u><mark>Severity</mark></u>** <u><mark>Medium</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./crates/client-executor/src/io.rs</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./crates/client-executor/src/io.rs:55-56</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>2c3d21d</mark>


**Description** The EvmSketchInput struct contains a state <sup>_</sup> requests field, which is documented
as representing the storage slots requested for a particular address:


1 **pub** **struct** EvmSketchInput {


2 ...


3


4 _///_ _Requests_ _to_ _account_ _state_ _and_ _storage_ _slots._

5 **pub** state <sup>_</sup> requests: **HashMap** <Address, **Vec** <U256>>,


6


7 ...


8 }


However, this field does not appear to be referenced or used within the client or guest libraries
responsible for validating input and the field does not appear in the public output. It appears
that this field is used by the host to help determine the state required by the guest, but the guest
itself does not consume it in any way.


**Issue** Because state <sup>_</sup> requests is unused and unvalidated, a malicious host can arbitrarily
manipulate its contents without detection. This presents an opportunity for confusion or abuse,
especially if users of the contracts call library assume the field was committed to or checked
during execution. As an example, a user could decide to use this field to quickly determine
whether a value in a contract was accessed.


**Recommendation** Remove or validate the state <sup>_</sup> requests field.


**Developer response** The developers implemented the recommended fix. Note that the RSP
library has a similar issue that we would also recommend fixing as it does not appear that

state <sup>_</sup> requests is used by the library either.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_15_ _Contents_


**5.1.5** **V-SP1CC-VUL-005: Public Values May Omit Execution Environment Metadata**


**<u><mark>Severity</mark></u>** <u><mark>Medium</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./crates/client-executor/src/lib.rs</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./crates/client-executor/src/lib.rs:146-155</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>0774a16</mark>


The ContractPublicValues struct shown below includes information about the query and
execution context, including fields such as anchorHash, anchorType, callerAddress, and

genesisHash.


1 **struct** ContractPublicValues {

2 uint256 **id** ;


3 bytes32 anchorHash;


4 AnchorType anchorType;


5 bytes32 genesisHash;


6 address callerAddress;


7 address contractAddress;


8 bytes contractCalldata;


9 bytes contractOutput;


10 }


The genesisHash field appears to represent a hash derived from the chain’s configuration,
however in the RSP library it is computed to be a hash of the chain-id for well-known chains or
a hash of the custom chain configuration otherwise. In the case where the configuration
corresponds to a well-known chain, however, one cannot distinguish between different versions
of the same chain.


**Impact** The ambiguity between versions of the same chain can make it difficult to determine
when a zkVM becomes outdated over time as the network is forked. Without an explicit
commitment to the network fork configuration in the public values, such discrepancies may
go undetected by verifiers. This can undermine trust in the correctness of proofs and open the
door to subtle proof forgery.


**Recommendation** Consider modifying genesisHash or incorporating new fields to indicate
either the entire network configuration state or the selected execution fork.


**Developer response** The developers modified the genesisHash to instead be a

chain <sup>_</sup> config <sup>_</sup> hash that corresponds to the hash of the chain ID together with a fork identifier.
This should allow consumers of a zkVM application that uses the library to very explicitly
determine whether a stale fork is used in the future.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_16_ _Contents_


**5.1.6** **V-SP1CC-VUL-006: Insufficient Block Number Validation in Block Anchor**
**Verification**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>contracts/src/ContractCall.sol</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>contracts/src/ContractCall.sol:50-58</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>9e2bcb1</mark>


**Description** The function verifyBlockAnchor is designed to verify that a provided

blockNumber and corresponding blockHash form a valid anchor point within the EVM’s
retrievable block history:


1


2 function verifyBlockAnchor(uint256 blockNumber, bytes32 blockHash) internal view


{

3 **if** (block.number       - blockNumber       - 256) {


4 revert ExpiredAnchor();


5 }


6

7 **if** (blockHash != blockhash(blockNumber)) {


8 revert AnchorMismatch();


9 }


10 }


The intention is to ensure:


`▶` blockNumber is within the last 256 blocks (or fewer).

`▶` blockHash matches the canonical block hash for that blockNumber.


However, this validation is incomplete:


`▶` The check block.number      - blockNumber      - 256 passes when

blockNumber == block.number.

`▶` But per the EVM specification, blockhash(block.number) always returns [0x0. See EVM](https://www.evm.codes/#40)

[Codes - BLOCKHASH (0x40).](https://www.evm.codes/#40)


This means verifyBlockAnchor(block.number, 0x0) **passes the expiration check**, but then
either:


`▶` Incorrectly accepts a blockHash of 0x0 (if the blockhash equality check is missing or

flawed).

`▶` Or creates confusion if blockhash(block.number) is compared to 0x0 as expected but

without clear error semantics.


**Impact** **Bypassing Freshness Checks**


`▶` The current logic allows blockNumber == block.number, which is invalid for anchor

purposes since blockhash(block.number) is always 0x0.


**Proof Verification Weakness**


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_17_ _Contents_


`▶` An attacker could supply (block.number, 0x0) and pass the expiration check.

`▶` If the blockhash equality check is skipped or wrongly implemented, invalid proofs could

be treated as valid.


**Recommendation** Explicitly forbid blockNumber >= block.number


1 **if** (blockNumber >= block.number || block.number       - blockNumber       - 256)


**Developer response** The developers implemented the recommended fix.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_18_ _Contents_


**5.1.7** **V-SP1CC-VUL-007: The execute Function May Encourage Unsafe Usage**
**Patterns**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Usability Issue</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./crates/client-executor/src/lib.rs</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./crates/client-executor/src/lib.rs:269-287</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>d163238, 6c99b61</mark>


**Description** The execute method is used to simulate a smart contract call and produce a

ContractPublicValues object that summarizes the outcome. The method returns a

Result<ContractPublicValues>, which places the burden on the caller to:


1. Check for and correctly handle any execution errors (e.g., transaction reversion), and
2. Ensure the resulting public values are committed to the journal or otherwise made public
for inclusion in the ZK proof.


Failure to perform either of these steps would result in incomplete or misleading proofs.


**Impact** Users of this API may accidentally ignore failed executions or omit important public
data from the ZK proof. Because no enforcement is provided by the API itself, mistakes may be
subtle and undetectable at proof verification. This could result in unverifiable or misleading
proofs, particularly if the call reverted.


**Recommendation** Consider renaming execute to execute <sup>_</sup> unsafe then create a safe version of
the API that invokes execute <sup>_</sup> unsafe but will panic on an error and possibly commit the public
values.


**Developer response** The developers implemented the recommended fix by adding the

execute <sup>_</sup> and <sup>_</sup> commit function.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_19_ _Contents_


**5.1.8** **V-SP1CC-VUL-008: Loss of Variant Type When Converting BeaconAnchorId to**
**U256**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Logic Error</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./crates/client-executor/src/anchor.rs</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./crates/client-executor/src/anchor.rs:245-252</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>9155689</mark>


**Description** The BeaconAnchorId enum is used to represent either a Timestamp(u64) or

Slot(u64) variant:


1 **pub** **enum** BeaconAnchorId {

2 Timestamp( **u64** ),

3 Slot( **u64** ),


4 }


However, when converting this enum to a U256, the variant information is lost:


1 **impl** **From** <&BeaconAnchorId> **for** U256 {

2 **fn** from(value: &BeaconAnchorId) -> **Self** {

3 **match** value {

4 BeaconAnchorId::Timestamp(t) => U256::from(*t),

5 BeaconAnchorId::Slot(s) => U256::from(*s),

6 }


7 }


8 }


Because both variants are converted identically to a U256 numeric value, there is no way for
downstream verifiers to distinguish whether the anchor identifier refers to a timestamp or a
slot. This creates ambiguity at verification time, particularly since the verifier must guess which
variant was used. This is exacerbated by the fact that the on-chain verifier currently appears to
accept only timestamps, making any slot-based input potentially unverifiable. Note that it is
possible that the AnchorType is intended to indicate the anchor ID type, but the relationship is
not enforced in the guest.


**Impact** Loss of variant type may result in incorrect verification or proof rejection due to
ambiguity. For instance, if a proof is generated with a Slot identifier but the on-chain verifier
expects a Timestamp, the proof may fail unexpectedly or be misinterpreted.


**Recommendation** Consider either enforcing the relationship between the AnchorType and the

BeaconAnchorId type or adding a flag to indicate the type of ID.


**Developer response** The developers implemented the recommended fix by ensuring the
expected BeaconAnchorId is used based on the AnchorType.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_20_ _Contents_


**5.1.9** **V-SP1CC-VUL-009: Missing Validation of genesisHash in Uniswap Proof**
**Verification**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./examples/uniswap/contracts/src/UniswapCall.sol</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./examples/uniswap/contracts/src/UniswapCall.sol:27-38</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>7253bba</mark>


**Description** The UniswapCall contract verifies ZK proofs of off-chain contract calls using the
SP1 framework. The verifyUniswapCallProof function decodes the ContractPublicValues and
calls the verify() method to check the anchor, but does not validate the genesisHash field. The

genesisHash is included in ContractPublicValues to allow downstream verifiers to confirm that
the execution environment was initialized with the expected chain configuration (e.g., fork
settings, chain ID). However, because genesisHash is not checked in UniswapCall, it is possible
for a malicious user to produce a valid proof using the correct blockchain state but an incorrect
or manipulated EVM configuration.


**Impact** Without genesisHash validation, proofs may be accepted even if they were generated
with an altered REVM configuration. This can be particularly problematic in cases where
differences in fork rules or chain parameters affect transaction semantics, leading to mismatches
between expected and actual behavior.


For example, a proof could simulate a state transition using fork rules that exclude a recently
introduced opcode or incorrectly apply gas costs, while still appearing valid based on state and
anchor checks alone.


**Recommendation** Explicitly validate the genesisHash field in the verifyUniswapCallProof
function by checking it against a known or whitelisted value.


**Developer response** The developer implemented the suggested recommendation.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_21_ _Contents_


**5.1.10** **V-SP1CC-VUL-010: Misleading Error Message on Transaction Reversion**


**<u><mark>Severity</mark></u>** <u><mark>Warning</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Usability Issue</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./crates/client-executor/src/lib.rs</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./crates/client-executor/src/lib.rs:274-275</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>4046754</mark>


**Description** The execute method of the ClientExecutor is responsible for simulating a
contract call and returning the corresponding public values. When the transaction result is
retrieved, the code uses the following logic to extract the output:


1 **impl** <’a, P: Primitives> ClientExecutor<’a, P> {

2 **pub** **fn** execute(& **self**, call: ContractInput) -> eyre:: **Result** <ContractPublicValues>


{


3 ...


4

5 **let** tx <sup>_</sup> output <sup>_</sup> bytes = tx <sup>_</sup> output.result.output().ok <sup>_</sup> or <sup>_</sup> eyre("Error decoding


result")?;


6


7 ...


8 }


9 }


If the transaction reverts or halts during execution, output() will return None, causing this line
to return an error with the message "Error decoding result". However, in this context, the
absence of output is not caused by a decoding failure but rather by the EVM transaction
reverting. As a result, the error message may mislead developers or users into thinking there
was an issue with output formatting or serialization, rather than the actual failure reason.


**Issue** Users may misinterpret the source of transaction failure due to the misleading error
message. More importantly, the lack of exposure of the revert reason obscures important
information that could help diagnose failures. In debugging or proof-generation scenarios, this
could lead to confusion or improper handling of legitimate transaction failures.


**Recommendation** Update the error handling to more accurately reflect the cause of the failure.
For example, change the error message to indicate that the transaction reverted or halted. If
possible, expose the actual revert reason provided by the EVM execution engine to improve
developer visibility and debugging capabilities.


**Developer response** The developers updated the error result to indicate the type and reason
of the failure.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_22_ _Contents_


**5.1.11** **V-SP1CC-VUL-011: Unused BeaconBlockField Enum**


**<u><mark>Severity</mark></u>** <u><mark>Warning</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Dead Code</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./crates/client-executor/src/anchor.rs</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./crates/client-executor/src/anchor.rs:320-323</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>f9ad661</mark>


**Description** The BeaconBlockField enum appears to be designed as an abstraction for
referring to fields in a beacon block that may be accessed via Merkle proofs:


1 **pub** **enum** BeaconBlockField {


2 BlockHash,


3 StateRoot,


4 }


The enum maps each variant to a corresponding generalized Merkle tree leaf index (e.g.,

BLOCK <sup>_</sup> HASH <sup>_</sup> LEAF <sup>_</sup> INDEX or STATE <sup>_</sup> ROOT <sup>_</sup> LEAF <sup>_</sup> INDEX). Despite this, the enum is never used in the
codebase-callers reference the constants (e.g., BLOCK <sup>_</sup> HASH <sup>_</sup> LEAF <sup>_</sup> INDEX) directly instead.


**Recommendation** Consider removing the enum or replace direct constant accesses with enum
references.


**Developer response** The BeaconBlockField is used in the host so the developers moved the
struct from the guest crate to the host crate.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_23_ _Contents_


**5.1.12** **V-SP1CC-VUL-012: get_beacon_root_from_state Deviates from EIP-4788**
**Specification**


**<u><mark>Severity</mark></u>** <u><mark>Warning</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./crates/client-executor/src/anchor.rs</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./crates/client-executor/src/anchor.rs:409-417</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>8e21789</mark>


**Description** The get <sup>_</sup> beacon <sup>_</sup> root <sup>_</sup> from <sup>_</sup> state function is intended to retrieve a historical
beacon root from Ethereum state based on the logic defined in EIP-4788. The function currently
computes the index as follows:


1 **pub** **fn** get <sup>_</sup> beacon <sup>_</sup> root <sup>_</sup> from <sup>_</sup> state(state: &EthereumState, **timestamp** : U256) -> B256 {

2 **let** db = TrieDB::new(state, **HashMap** ::default(), **HashMap** ::default());

3 **let** timestamp <sup>_</sup> idx = **timestamp** % HISTORY <sup>_</sup> BUFFER <sup>_</sup> LENGTH;

4 **let** root <sup>_</sup> idx = timestamp <sup>_</sup> idx + HISTORY <sup>_</sup> BUFFER <sup>_</sup> LENGTH;


5

6 **let** root = db.storage <sup>_</sup> ref(BEACON <sup>_</sup> ROOTS <sup>_</sup> ADDRESS, root <sup>_</sup> idx).unwrap();


7


8 root.into()


9 }


However, this implementation omits two important checks defined in the EIP-4788 specification
and reflected in on-chain behavior:


1. **Zero Timestamp Check:** A timestamp value of 0 is invalid and should be rejected. The
current implementation does not enforce this and proceeds with the lookup, which may
return incorrect data.
2. **Timestamp Consistency Check:** EIP-4788 requires that the value at timestamp <sup>_</sup> idx in the
contract’s storage corresponds to the actual timestamp of the returned beacon root. This
ensures that the root retrieved from root <sup>_</sup> idx corresponds to the correct timestamp. This
consistency check is missing from the implementation.


Although downstream validation of the retrieved root (e.g., via Merkle proof or commitment)
may mitigate some risks, omitting these checks deviates from spec and increases the likelihood
of subtle inconsistencies, especially in edge cases or malformed inputs.


**Impact** Failure to follow EIP-4788’s canonical retrieval and validation logic may result in
incorrect or unverifiable beacon root values being used in proofs or commitments. In particular,
allowing a timestamp of 0 may lead to unintended lookups, while not validating the stored
timestamp may allow mismatched or stale roots to be accepted silently.


**Recommendation** Update the function to adhere fully to the EIP-4788 spec.


**Developer response** The developers implemented the recommended fix.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_24_ _Contents_


**5.1.13** **V-SP1CC-VUL-013: Inconsistent AnchorType in Guest and Verifier Contract**


**<u><mark>Severity</mark></u>** <u><mark>Warning</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Usability Issue</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**File(s)** crates/client-executor/src/lib.rs, contracts/src/

<u>ContractCall.sol</u>
**Location(s)** crates/client<u>executor/src/lib.rs:140,contracts/src/ContractCall.sol:18-20</u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>a78ba0a</mark>


**Description** The AnchorType enum is used in both Solidity and Rust code to denote the type
of anchor used for a contract call proof. However, the variants defined in each environment are
inconsistent:


**Rust**


1 **enum** AnchorType { BlockHash, Eip4788, Consensus }


**Solidity**


1 **enum** AnchorType { BlockHash, BeaconRoot }


This inconsistency may lead to misinterpretation of the anchorType field within the

ContractPublicValues structure, which is expected to be encoded identically between the two
environments.


**Impact** Discrepancies between the guest and verifier smart contract may cause difficulties for
users that want to implement the missing behaviors in the verifier.


**Recommendation** Ensure that the AnchorType enum is defined identically in both guest and
verifier smart contract.


**Developer response** The developers implemented the recommended fix.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


_25_ _Contents_


**5.1.14** **V-SP1CC-VUL-014: No Genesis Hash Validation Limits Assurance of Chain**
**Configuration**


**<u><mark>Severity</mark></u>** <u><mark>Warning</mark></u> **<u><mark>Commit</mark></u>** <u><mark>6ccad76</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Usability Issue</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>File(s)</mark></u>** <u><mark>./contracts/src/ContractCall.sol</mark></u>
**<u><mark>Location(s)</mark></u>** <u><mark>./contracts/src/ContractCall.sol:34-75</mark></u>
**<mark>Conf</mark>** **i** **<mark>rmed Fix At</mark>** <mark>a336a64</mark>


**Description** The ContractCall library is responsible for verifying ContractPublicValues that
result from off-chain execution, including the anchorHash, anchorType, and various contextual
fields such as genesisHash. While the verify function performs validation of anchor
information through verifyBlockAnchor and verifyBeaconAnchor, there is no logic to validate
that the provided genesisHash corresponds to a known or expected chain configuration.


This omission means that callers must rely on external validation or assumptions to determine
whether the genesisHash corresponds to the intended network or EVM configuration used
during off-chain execution. Without this, it is possible to construct otherwise valid-looking
proofs against arbitrary forks or misconfigured chains, with no on-chain enforcement of the
expected genesis configuration.


**Impact** If a user or verifier fails to check the genesisHash manually, they may inadvertently
accept proofs generated with an incorrect or malicious EVM environment. This could lead to
misinterpretation of contract behavior, particularly around forks, differing gas costs, or opcode
semantics. Since the genesis configuration underpins the EVM environment (e.g., fork rules,
chain ID), failing to verify it weakens the trust guarantees of the proof system.


**Recommendation** Provide a utility function or mapping to allow consumers to validate the

genesisHash against an expected or whitelisted set of known configurations.


**Developer response** The developers added a utility to validate the chain configuration.


© 2025 Veridise Inc. Veridise Audit Report: SP1 Call Contract


## **Glossary**

**AMM** Automated Market Maker. 26


**Uniswap** [One of the most famous deployed AMMs. See https://uniswap.org to learn more.](https://uniswap.org)

1


**zero-knowledge circuit** A cryptographic construct that allows a prover to demonstrate to a

verifier that a certain statement is true, without revealing any specific information about
[the statement itself. See https://en.wikipedia.org/wiki/Zero-knowledge](https://en.wikipedia.org/wiki/Zero-knowledge_proof) <sup>_</sup> proof for
more. 26
**zkVM** A general-purpose zero-knowledge circuit that implements proving the execution of a

virtual machine. This enables general purpose programs to prove their execution to outside
observers, without the manual constraint writing usually associated with zero-knowledge
circuit development . 1


Veridise Audit Report: SP1 Call Contract © 2025 Veridise Inc.


