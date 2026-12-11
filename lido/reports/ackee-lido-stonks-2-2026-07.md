Ackee Blockchain Security


# **Lido**

### Stonks 2.0

##### 28.7.2026


## **Contents**

1. Document Revisions. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3


2. Overview . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4


2.1. Ackee Blockchain Security . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4


2.2. Audit Methodology . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5


2.3. Finding Classification . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6


2.4. Review Team . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8


2.5. Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8


3. Executive Summary . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


Revision 1.0. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


Revision 1.1. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11


Revision 1.2 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11


Revision 2.0. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12


4. Findings Summary . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


Report Revision 1.0 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


Revision Team . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


System Overview. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


Trust Model. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


Fuzzing. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


Findings . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


Report Revision 2.0 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52


Revision Team . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52


Appendix A: How to cite . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53


Appendix B: Wake Findings . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54


B.1. Fuzzing. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54


Appendix C: Wake AI Findings . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56


C.1. Discovered Findings . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56


Audit Report   |   Ackee Blockchain Security 2 of 57


## **1. Document Revisions**

1.0-draft Draft Report 02.12.2025


<u>1.0</u> Final Report 08.12.2025


<u>1.1</u> Final Report 12.12.2025


1.2-draft Draft Report 23.02.2026


<u>1.2</u> Deployment Verification 24.02.2026


<u>2.0</u> Final Report 28.07.2026


Audit Report   |   Ackee Blockchain Security 3 of 57


## **2. Overview**

This document presents our findings in reviewed contracts.

#### **2.1. Ackee Blockchain Security**


Ackee Blockchain Security is an in-house team of security researchers

performing security audits focusing on manual code reviews with extensive

fuzz testing for Ethereum and Solana. Ackee is trusted by top-tier

organizations in web3, securing protocols including Lido, Safe, and Axelar.


We develop open-source security and developer tooling <u>[Wake](https://github.com/Ackee-Blockchain/wake)</u> for Ethereum

[and Trident](https://github.com/Ackee-Blockchain/trident) for Solana, supported by grants from Coinbase and the Solana

Foundation. Wake and Trident help auditors in the manual review process to

discover hardly recognizable edge-case vulnerabilities.


Our team teaches about blockchain security at the Czech Technical

University in Prague, led by our co-founder and CEO, Josef Gattermayer, Ph.D.

As the official educational partners of the Solana Foundation, we run the

<u>[School of Solana](https://ackee.xyz/school-of-solana)</u> and the <u>[Solana Auditors Bootcamp.](https://ackee.xyz/solana-auditors-bootcamp)</u>


Ackee’s mission is to build a stronger blockchain community by sharing our

knowledge.


**Ackee Blockchain a.s.**

Rohanske nabrezi 717/4

186 00 Prague, Czech Republic

<u>[https://ackee.xyz](https://ackee.xyz)</u>

<u>[hello@ackee.xyz](mailto:hello@ackee.xyz)</u>


Audit Report   |   Ackee Blockchain Security 4 of 57


#### **2.2. Audit Methodology**

1. **Verification of technical specification**

The audit scope is confirmed with the client, and auditors are onboarded

to the project. Provided documentation is reviewed and compared to the

audited system.


2. **Tool-based analysis**

[A deep check with Solidity static analysis tool Wake](https://getwake.io) in companion with

<u>[Solidity (Wake)](https://marketplace.visualstudio.com/items?itemName=AckeeBlockchain.tools-for-solidity)</u> extension is performed, flagging potential vulnerabilities

for further analysis early in the process.


3. **Manual code review**

Auditors manually check the code line by line, identifying vulnerabilities

and code quality issues. The main focus is on recognizing potential edge

cases and project-specific risks.


4. **Local deployment and hacking**

Contracts are deployed in a local <u>[Wake](https://getwake.io)</u> environment, where targeted

attempts to exploit vulnerabilities are made. The contracts' resilience

against various attack vectors is evaluated.


5. **Unit and fuzz testing**

Unit tests are run to verify expected system behavior. Additional unit or

[fuzz tests may be written using Wake](https://getwake.io) framework if any coverage gaps are

identified. The goal is to verify the system’s stability under real-world

conditions and ensure robustness against both expected and unexpected

inputs.


6. **Wake-AI assisted vulnerability discovery**

As the last step, the scope is checked against <u>[Wake AI, an LLM-powered](https://github.com/wakehacker/wake-ai)</u>

audit tool, to identify potentially missed vulnerabilities. This step is

executed at the end of the audit process to avoid distracting auditors

from manual review.


Audit Report   |   Ackee Blockchain Security 5 of 57


#### **2.3. Finding Classification**

A _`Severity`_ rating of each finding is determined as a synthesis of two sub
ratings: _`Impact`_ and _`Likelihood`_ . It ranges from _`Informational`_ to _`Critical`_ .


If we have found a scenario in which an issue is exploitable, it will be assigned

an impact rating of _`High`_, _`Medium`_, or _`Low`_, based on the direness of the

consequences it has on the system. If we haven’t found a way, or the issue is

only exploitable given a change in _`configuration`_ (system settings or

parameters, such as deployment scripts, compiler configurations, using multi
signature wallets for owners, etc.) or given a change in the codebase, then it

will be assigned an impact rating of _`Warning`_ or _`Info`_ .


_`Low`_ to _`High`_ impact issues also have a _`Likelihood`_, which measures the

probability of exploitability during runtime.


The full definitions are as follows:


**Severity**

```
                      Likelihood

```

**High** **Medium** **Low** **N/A**


**High** Critical High Medium       

**Medium** High Medium Low      

```
Impact

```


**Low** Medium Low Low 

**Warning** - - - Warning


**Info** - - - Info

```
     Table 1. Severity of findings

```


Audit Report   |   Ackee Blockchain Security 6 of 57


**Impact**


 - **High**  - Code that activates the issue will lead to undefined or catastrophic

consequences for the system.


 - **Medium**  - Code that activates the issue will result in consequences of

serious substance.


 - **Low**  - Code that activates the issue will have outcomes on the system that

are either recoverable or don’t jeopardize its regular functioning.


 - **Warning**  - The issue cannot be exploited given the current code and/or

_`configuration`_, but could be a security vulnerability if these were to

change slightly. If we haven’t found a way to exploit the issue given the

time constraints, it might be marked as a "Warning" or higher, based on our

best estimate of whether it is currently exploitable.


 - **Info**  - The issue is on the borderline between code quality and security.

Examples include insufficient logging for critical operations. Another

example is that the issue would be security-related if code or

_`configuration`_ was to change.


**Likelihood**


 - **High**  - The issue is exploitable by virtually anyone under virtually any

circumstance.


 - **Medium**  - Exploiting the issue currently requires non-trivial preconditions.


 - **Low**  - Exploiting the issue requires strict preconditions.


Audit Report   |   Ackee Blockchain Security 7 of 57


#### **2.4. Review Team**

The following table lists all contributors to this report. For authors of the

specific revision, see the “Revision team” section in the respective “Report

revision” chapter.


**Member’s Name** **Position**


Michal Převrátil Lead Auditor


David Lapuník Auditor


Jan Kalivoda Auditor


Naoki Yoshida Auditor


Josef Gattermayer, Ph.D. Audit Supervisor

#### **2.5. Disclaimer**


We’ve put our best effort to find all vulnerabilities in the system, however our

findings shouldn’t be considered as a complete list of all existing issues. The

statements made in this document should not be interpreted as investment

or legal advice, nor should its authors be held accountable for decisions made

based on them.


Audit Report   |   Ackee Blockchain Security 8 of 57


## **3. Executive Summary**

Lido Stonks 2.0 is the next major revision of Stonks, an <u>[ERC-1271](https://eips.ethereum.org/EIPS/eip-1271)</u> based

solution for token exchanges using the CoW protocol.


The project uses Chainlink data feeds to obtain real-time expected output

amounts for token swaps and manages order fulfillment based on the

configured parameters.


The major upgrade introduces any-to-any pricing either through a common

price denomination or through bridging over the ETH/USD price. Additionally,

emergency mechanisms are improved and partial-fill functionality is added.

#### **Revision 1.0**


Lido engaged Ackee Blockchain Security to perform a security review of Lido

Stonks 2.0 with a total time donation of 15 engineering days in a period

between November 17 and December 2, 2025, with Michal Převrátil as the lead

auditor. 4 engineering days were dedicated to manually-guided fuzzing using

[the Wake](https://getwake.io) testing framework.



The audit was initially performed on the commit <u>`[0c17c1d](https://github.com/lidofinance/stonks/blob/0c17c1ddd4a8e67e6ecf0f4838c731c84cb0352b)`</u>




[1] in the <u>[stonks](https://github.com/lidofinance/stonks)</u>



repository, but due to the M1 finding preventing testing of a major part of the

protocol, the commit was changed 2 days after the start of the audit to

<u>`[325bfa6](https://github.com/lidofinance/stonks/blob/325bfa6b87d081ad4d1369bb92c0b6de8e0af89f)`</u> [2].


The scope of the audit was all Solidity contracts in the repository except for

the `contracts/stubs` and `contracts/test` directories.


We began our review by preparing and executing a manually-guided

[differential fuzz test in the Wake](https://getwake.io) testing framework. The implemented fuzzing

flows and invariants are available in <u>Appendix B.</u>


Then we took a deep dive into the in-scope contracts, especially focusing on


Audit Report   |   Ackee Blockchain Security 9 of 57


the following areas:


 - token accounting is performed correctly, yielding expected token

outputs;


 - reentrancy and front-running attacks are prevented;


 - emergency functionalities work as intended;


 - token accounting cannot be manipulated through donation attacks;


 - Chainlink integration is correct; and


 - there are no common issues, including data validation.


At the end of the review, we engaged the <u>[Wake AI](https://github.com/wakehacker/wake-ai)</u> tool, which discovered the

following issues: M1, L2, W5, I9.


Our review resulted in 17 findings, ranging from Info to Medium severity. The

most severe one M1, present in the original commit revision, prevents

swapping of pairs tokens with mixed ETH/USD denominations. This poses a

denial of service for users trying to swap such pairs.


Next most severe findings <u>L1</u> and <u>L2</u> introduce a temporary blockage for the

execution of orders with strict parameters and a risk of unpausing existing

orders after the `killSwitch` is engaged, respectively.


The codebase overall shows good quality with excellent documentation. The

code contains multiple emergency mechanisms and properly handles atypical

tokens, such as rebasing tokens. Most of the findings in the latest commit

revision present minor oversights or additional suggestions for improvements.


Ackee Blockchain Security recommends Lido:


 - ensure that the `AGENT` address can receive <u>[ERC-721](https://eips.ethereum.org/EIPS/eip-721)</u> and <u>[ERC-1155](https://eips.ethereum.org/EIPS/eip-1155)</u> tokens

through the `AssetRecoverer` contract;


 - deploy the `OracleRouter` contract with large enough `PRICE_DECIMALS`


Audit Report   |   Ackee Blockchain Security 10 of 57


parameter (such as 18) to avoid precision loss;


 - [note that ERC-20](https://eips.ethereum.org/EIPS/eip-20) tokens without the `decimals()` function implemented are

not supported; and


 - review and address the reported findings.


See Report Revision 1.0 for the system overview and trust model.

#### **Revision 1.1**


Lido engaged Ackee Blockchain Security to perform a fix review of the

findings from the previous revision.


Lido provided a pull request <u>[PR #25](https://github.com/lidofinance/stonks/pull/25)</u> with the fixes and additional comments

regarding the code changes.


The review was performed between December 11 and December 12, 2025 on

the commit <u>`[0669c4a](https://github.com/lidofinance/stonks/blob/0669c4a50660912785e18861d9ef8108a86a3552)`</u> [3].


All of the findings from the previous revision were fixed.


No new findings were discovered.

#### **Revision 1.2**


Lido engaged Ackee Blockchain Security to perform deployment verification

of Stonks 2.0 on the Ethereum mainnet. The verification was performed on



the same commit as the previous revision, <u>`[0669c4a](https://github.com/lidofinance/stonks/blob/0669c4a50660912785e18861d9ef8108a86a3552)`</u>




[4].



The verification concluded successfully with an exact match for bytecode

and reasonable values used for constructor arguments. The following

contracts were verified:


 - [StonksFactory: 0x78470F9e0A563b5B5b343D42B6CD1392A88de0E3](https://etherscan.io/address/0x78470F9e0A563b5B5b343D42B6CD1392A88de0E3#code)


 - Order (sample): <u>[0x5eA1EA922090c29943DFf33f05b6D48eD6941AEd](https://etherscan.io/address/0x5eA1EA922090c29943DFf33f05b6D48eD6941AEd#code)</u>


Audit Report   |   Ackee Blockchain Security 11 of 57


 - [OracleRouter: 0x79ef3a538200Fe4981D67E7e886bfb36D4Cb5a31](https://etherscan.io/address/0x79ef3a538200Fe4981D67E7e886bfb36D4Cb5a31#code)


 - AmountConverterFactory:

<u>[0xD96223670BF73cB191a9F0b526653B7eC99dcf45](https://etherscan.io/address/0xD96223670BF73cB191a9F0b526653B7eC99dcf45#code)</u>


 - AmountConverter (USD-anchored):

<u>[0x611E9364Fa0201E03dC78451CF62f7247fe55125](https://etherscan.io/address/0x611E9364Fa0201E03dC78451CF62f7247fe55125#code)</u>


 - AmountConverter (ETH-anchored):

<u>[0x70dA04C5D0f325F5AF1426dE6672BF2424B4593d](https://etherscan.io/address/0x70dA04C5D0f325F5AF1426dE6672BF2424B4593d#code)</u>


 - Stonks (stETH → LDO): <u>[0xDC8fA2A1D8e3Dc8162E9de08AB2967c220FA3DED](https://etherscan.io/address/0xDC8fA2A1D8e3Dc8162E9de08AB2967c220FA3DED#code)</u>


[The deployment verification script is available at https://github.com/Ackee-](https://github.com/Ackee-Blockchain/tests-lido-stonks)

<u>[Blockchain/tests-lido-stonks.](https://github.com/Ackee-Blockchain/tests-lido-stonks)</u>

#### **Revision 2.0**


Lido engaged Ackee Blockchain Security to perform a security review and of



[the changes introduced in the stonks](https://github.com/lidofinance/stonks) repository between commits <u>`[4c6d195](https://github.com/lidofinance/stonks/blob/4c6d1955268b8c97df5fd93ea8912878e07a1252)`</u>




[5]



and <u>`[10a2499](https://github.com/lidofinance/stonks/blob/10a249971099be1b36c27f43a3f0a520389fb62e)`</u> [6] with Michal Převrátil as the lead reviewer.


The reviewed changes introduced an optional receiver parameter to the

StonksFactory contract and the corresponding Stonks and Order contracts.

This review complemented the security assessment of the Lido NEST buyback

[system (report), where all relevant security issues related to these changes](https://github.com/lidofinance/audits/blob/main/Ack3%20Lido%20NEST%20Audit%20Report%2007-2026.pdf)

had been reported and the deployment had been verified.


No additional findings affecting the Stonks scope were identified during this

review. Nevertheless, Ackee Blockchain Security recommends verifying the

parameters of the deployed Stonks instances and clearly documenting that

users must not rely solely on precomputed Stonks addresses. Before using an

instance, users should always confirm that it has actually been deployed and

check its parameters.


[1] full commit hash: `0c17c1ddd4a8e67e6ecf0f4838c731c84cb0352b`, link to <u>[commit](https://github.com/lidofinance/stonks/blob/0c17c1ddd4a8e67e6ecf0f4838c731c84cb0352b)</u>


Audit Report   |   Ackee Blockchain Security 12 of 57


[2] full commit hash: `325bfa6b87d081ad4d1369bb92c0b6de8e0af89f`, link to <u>[commit](https://github.com/lidofinance/stonks/blob/325bfa6b87d081ad4d1369bb92c0b6de8e0af89f)</u>


[3] full commit hash: `0669c4a50660912785e18861d9ef8108a86a3552`, link to <u>[commit](https://github.com/lidofinance/stonks/blob/0669c4a50660912785e18861d9ef8108a86a3552)</u>


[4] full commit hash: `0669c4a50660912785e18861d9ef8108a86a3552`, link to <u>[commit](https://github.com/lidofinance/stonks/blob/0669c4a50660912785e18861d9ef8108a86a3552)</u>


[5] full commit hash: `4c6d1955268b8c97df5fd93ea8912878e07a1252`, link to <u>[commit](https://github.com/lidofinance/stonks/blob/4c6d1955268b8c97df5fd93ea8912878e07a1252)</u>


[6] full commit hash: `10a249971099be1b36c27f43a3f0a520389fb62e`, link to <u>[commit](https://github.com/lidofinance/stonks/blob/10a249971099be1b36c27f43a3f0a520389fb62e)</u>


Audit Report   |   Ackee Blockchain Security 13 of 57


## **4. Findings Summary**

The following section summarizes findings we identified during our review.

Unless overridden for purposes of readability, each finding contains:


 - _`Description`_


 - _`Exploit scenario`_ (if severity is low or higher)


 - _`Recommendation`_


 - _`Fix`_ (if applicable).


Summary of findings:


**Critical** **High** **Medium** **Low** **Warning** **Info** **Total**


0 0 1 2 5 9 **17**

```
           Table 2. Findings Count by Severity

```

Findings in detail:


**Finding title** **Severity** **Reported** **Status**


<u>M1:</u> Flawed ETH/USD routing Medium <u>1.0</u> Fixed


<u>L1:</u> Order rounding errors Low <u>1.0</u> Fixed


<u>L2:</u> Stonks can be unpaused after

Low <u>1.0</u> Fixed
```
 killSwitch

```

<u>W1:</u> `AmountConverter` in the `Stonks`



contract may not allow `TOKEN_FROM`

and `TOKEN_TO`


<u>W2:</u> Token decimals used as

configured flag


<u>W3:</u> Missing ETH/USD feed

configuration check



Warning <u>1.0</u> Fixed


Warning <u>1.0</u> Fixed


Warning <u>1.0</u> Fixed



Audit Report   |   Ackee Blockchain Security 14 of 57


**Finding title** **Severity** **Reported** **Status**



<u>W4:</u> `PRICE_UNIT` and `PRICE_SCALE`

discrepancy



Warning <u>1.0</u> Fixed



<u>W5:</u> Misleading use of errors Warning <u>1.0</u> Fixed



<u>I1:</u> Inconsistency in allowing

manager to be zero address


<u>I2:</u> The `KillEngaged` should not be

emitted if the the `Stonks` contract

was already killed



Info <u>1.0</u> Fixed


Info <u>1.0</u> Fixed



<u>I3:</u> `assertQuotable` inefficiency Info <u>1.0</u> Fixed


<u>I4:</u> Missing public getters Info <u>1.0</u> Fixed


<u>I5:</u> Redundant `MAX_DECIMALS` checks Info <u>1.0</u> Fixed


<u>I6:</u> Missing event emissions Info <u>1.0</u> Fixed


<u>I7:</u> Inefficient variable packing Info <u>1.0</u> Fixed



<u>I8:</u> Missing `TokenNotConfigured`

check


<u>I9:</u> Misleading event parameter

name



Info <u>1.0</u> Fixed


Info <u>1.0</u> Fixed


```
              Table 3. Table of Findings

```

Audit Report   |   Ackee Blockchain Security 15 of 57


## **Report Revision 1.0**

#### **Revision Team**

**Member’s Name** **Position**


Michal Převrátil Lead Auditor


David Lapuník Auditor


Josef Gattermayer, Ph.D. Audit Supervisor

#### **System Overview**


Lido Stonks 2.0 is an MEV-resistant token exchange solution built on top of

the CoW Swap protocol.


The project uses Chainlink data feeds to estimate the expected output

amounts for token swaps and manages fulfillment of orders based on the

real-time data and configured parameters.


Stonks is designed to allow any-to-any token swaps through dedicated

`AmountConverter` contracts, defining the allowed token pairs and the common

price denomination used for the price calculations.


The central component is the `OracleRouter` contract, which is responsible for

caching the Chainlink aggregator metadata, resynchronizing the price feeds

upon changes, and providing the price data for the token swaps.


Each token pair has a dedicated deployed instance of the `Stonks` contract,

which is designed for placing new orders, effectively creating new `Order`

contracts. `Order` contracts then manage the placed limit order through the

<u>[ERC-1271](https://eips.ethereum.org/EIPS/eip-1271)</u> signature scheme.


Audit Report   |   Ackee Blockchain Security 16 of 57


#### **Trust Model**

The project trusts Chainlink data feeds to obtain real-time price data for

token swaps.


Deployment of new `AmountConverter` and `Stonks` instances is permissionless

but sets the ownership of the contracts to the predefined `AGENT` address.

Recovery of funds from expired orders is also permissionless. All other

operations are restricted to the `AGENT` address or an optionally set manager

address.


The `AGENT` address is expected to be implementing <u>[ERC-721](https://eips.ethereum.org/EIPS/eip-721)</u> [and ERC-1155](https://eips.ethereum.org/EIPS/eip-1155)

token callbacks, or to be EOA or an upgradeable contract in order to be able

to recover lost tokens through the `AssetRecoverer` contract.

#### **Fuzzing**


A manually-guided differential stateful fuzz test was developed during the

review to test the correctness and robustness of the system. The fuzz test

employs fork testing technique to test the system with external contracts

exactly as they are deployed in the deployment environment. This is crucial

to detect any potential integration issues.


The differential fuzz test keeps its own Python state according to the

system’s specification. Assertions are used to verify the Python state against

the on-chain state in contracts.


The list of all implemented execution flows and invariants is available in

<u>Appendix B.</u>


[The full source code of all fuzz tests is available at https://github.com/Ackee-](https://github.com/Ackee-Blockchain/tests-lido-stonks)

<u>[Blockchain/tests-lido-stonks.](https://github.com/Ackee-Blockchain/tests-lido-stonks)</u>


Audit Report   |   Ackee Blockchain Security 17 of 57


#### **Findings**

The following section presents the list of findings discovered in this revision.

For the complete list of all findings, <u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 18 of 57


#### **M1: Flawed ETH/USD routing**

```
Medium severity issue

```

Impact: Medium Likelihood: Medium


Target: OracleRouter Type: Denial of service


**Description**


The `AmountConverter` contract defines the `getExpectedOut` function to estimate

the expected amount of received tokens for a given amount of sold tokens.

The function first chooses the common quote denomination based on the

`USE_ETH_ANCHOR` deployment parameter. Both token prices estimation is then

delegated to the `OracleRouter.getPricesAndDecimals` function.

```
Listing 1. Excerpt from AmountConverter.getExpectedOut

 1 if (USE_ETH_ANCHOR) {
 2 quote = IOracleRouter.QuoteDenomination.ETH;
 3 } else {
 4 quote = IOracleRouter.QuoteDenomination.USD;
 5 }
 6
 7 (priceFrom, priceTo, decimalsOfSellToken, decimalsOfBuyToken) = ORACLE_ROUTER
 8 .getPricesAndDecimals(tokenFrom_, tokenTo_, quote);

```

However, due to a flawed logic, the `getPricesAndDecimals` function reverts

when either of the tokens configured denomation does not match the

requested common denomination.

```
Listing 2. Excerpt from OracleRouter.getPricesAndDecimals

 1 if (baseConfig.primaryQuote != quote_) {
 2 if (quote_ == IOracleRouter.QuoteDenomination.USD) {
 3 revert TokenNotUsdQuoted(baseToken_);
 4 } else {
 5 revert TokenNotEthQuoted(baseToken_);
 6 }

```

Audit Report   |   Ackee Blockchain Security 19 of 57


```
 7 }

Listing 3. Excerpt from OracleRouter.getPricesAndDecimals

 1 if (quoteConfig.primaryQuote != quote_) {
 2 if (quote_ == IOracleRouter.QuoteDenomination.USD) {
 3 revert TokenNotUsdQuoted(quoteToken_);
 4 } else {
 5 revert TokenNotEthQuoted(quoteToken_);
 6 }
 7 }

```

**Exploit scenario**


A user wants to sell 100 stETH tokens, configured with USD denomination, for

LDO tokens, configured with ETH denomination. Due to the flawed logic,

creation of the order reverts which results in a denial of service for the user.


**Recommendation**


Fix the flawed logic in the `OracleRouter.getPricesAndDecimals` function to use

the ETH/USD bridge in the cases where both tokens are configured with

different denominations.


**Fix 1.1**


The commit introducing the flaw was reverted. The original code implements

the ETH/USD bridge usage correctly.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 20 of 57


#### **L1: Order rounding errors**

```
Low severity issue

```

Impact: Medium Likelihood: Low


Target: Order Type: Arithmetics


**Description**


The `isValidSignature` function in the `Order` contract confirms or rejects order

swaps under the current time and market conditions. The function first

fetches the current sell token balance and calculates the estimated buy

token amount. The ratio between the two values is used as the current

execution price. The contract additionally holds the original buy amount and

sell amount of the order. The ratio between the original amounts is the

original price of the order.

```
Listing 4. Excerpt from Order.isValidSignature

 226 uint256 availableBalance = IERC20(tokenFrom).balanceOf( address ( this ));

Listing 5. Excerpt from Order.isValidSignature

 235 uint256 basisSellAmount = allowPartialFill
 236 ? (availableBalance < sellAmount ? availableBalance : sellAmount)
 237 : sellAmount;

Listing 6. Excerpt from Order.isValidSignature

 243 uint256 currentEstimatedBuyAmount =
    stonksContract.estimateTradeOutput(basisSellAmount);

Listing 7. Excerpt from Order.isValidSignature

 250 uint256 baselineBuyAmount = Math.mulDiv(buyAmount, basisSellAmount,
    sellAmount);

```

Audit Report   |   Ackee Blockchain Security 21 of 57


```
 251
 252 // Fast path: exact amount match avoids rounding issues in price ratio
    comparison
 253 if (currentEstimatedBuyAmount == baselineBuyAmount) {
 254 return ERC1271_MAGIC_VALUE;
 255 }
 256
 257 // Compute prices scaled to 1e18 for ratio comparison
 258 uint256 originalLimitPrice = Math.mulDiv(buyAmount, PRICE_SCALE,
    sellAmount);
 259 uint256 currentExecutionPrice = Math.mulDiv(
 260 currentEstimatedBuyAmount,
 261 PRICE_SCALE,
 262 basisSellAmount
 263 );

```

By comparison of the two prices, one of the following scenarios can occur:


 - The prices are equal — the order swap is valid.


 - The current price is higher than the original price (the market moved in

favor of the order) — the validity of the order swap is determined by the

maximum improvement parameter in basis points.


 - The current price is lower than the original price (the market moved

against the order) — the validity of the order swap is determined by the

price tolerance parameter in basis points.


Both maximum improvement and price tolerance parameters can be set to

zero, i.e. strict mode. No price changes are allowed in this case.


Due to rounding errors in the `isValidSignature` calculations, the current

execution price value may be evaluated as a different value than the original

price by changing the current balance of the sell token. This may happen one

of the following cases:


 - The order was partially filled; i.e. a partial amount of the sell token was

transferred from the contract.


Audit Report   |   Ackee Blockchain Security 22 of 57


 - A malicious user donated a small amount of the sell token to the contract.


**Exploit scenario**


A partially fillable order to sell 214,576 YFI tokens for stETH tokens in the strict

tolerance mode is created. The estimated output amount is 276,559 stETH

tokens. The raw execution price is evaluated as 1288862687346208336.


The order is first partially filled with an exact trade output amount match,

selling 55,936 YFI tokens.


However, the subsequent `isValidSignature` call reverts with the
```
PriceShortfallExceedsTolerance(minAcceptableBuyAmount=204465,
```

`actualBuyAmount=204464)` error. This is because the remaining sell token

amount is 158,640 YFI tokens and the new estimated baseline output amount

is 204,464 stETH tokens. This results in a different raw execution price of

1288855269793242561.


Due to the rounding errors, the order execution may become temporarily

blocked after a partial fill or a small donation of the sell token. The described

scenario is most likely to happen when either the maximum improvement or

price tolerance parameters are set to zero, but it is also reproducible when

the parameters are set close to zero.


**Recommendation**


Consider allowing off-by-two rounding errors when comparing the original

buy amount with the current estimated buy amount.


**Fix 1.1**


The finding was fixed by allowing off-by-two rounding errors when

comparing the original buy amount with the current estimated buy amount.

This is also true when comparing the minimum acceptable buy amount (based

on the configured tolerance parameter) with the current estimated buy


Audit Report   |   Ackee Blockchain Security 23 of 57


amount.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 24 of 57


#### **L2: Stonks can be unpaused after killSwitch**

```
Low severity issue

```

Impact: Medium Likelihood: Low


Target: Stonks Type: Logic error


**Description**


The `Stonks` contract implements multiple emergency mechanisms to stop the

contract and orders created by it:


 - `pauseCreation` to pause creation of new orders;


 - `pauseSignatures` to pause filling of existing orders created by the contract;


 - `killSwitch` to irreversibly pause the contract and orders created by it.


However, both `unpauseCreation` and `unpauseSignatures` functions can still be

called after the `killSwitch` is engaged.

```
Listing 8. Excerpt from Stonks

 302 function unpauseCreation() external onlyAgentOrManager {
 303 _unpause();
 304 }

Listing 9. Excerpt from Stonks

 322 function unpauseSignatures() external onlyAgentOrManager {
 323 if (!_signaturesPaused) {
 324 return ;
 325 }
 326
 327 _signaturesPaused = false ;
 328
 329 emit SignaturesUnpaused( msg.sender );
 330 }

```

Audit Report   |   Ackee Blockchain Security 25 of 57


**Exploit scenario**


Calling `unpauseCreation` after `killSwitch` does not pose a significant risk as

both order creation functions `placeOrder` and `placeOrderWithAmount` are

protected by the `notKilled` modifier. The only impact is an inconsistency in

the contract state.


Calling `unpauseSignatures` after `killSwitch` introduces a higher risk as it allows

filling of orders created by the contract again. This is conflict with the

`killSwitch` purpose and can lead to a situation where the contract is not fully

stopped.


**Recommendation**


Add the `whenNotKilled` modifier to the `unpauseCreation` and `unpauseSignatures`

functions to prevent them from being called after the `killSwitch` is engaged.


**Fix 1.1**


The finding was fixed by following the recommendation.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 26 of 57


#### **W1: AmountConverter in the Stonks contract may** **not allow TOKEN_FROM and TOKEN_TO**

Impact: Warning Likelihood: N/A


Target: Stonks Type: Code quality


**Description**


In the `Stonks` constructor, there is no check whether `TOKEN_FROM` and `TOKEN_TO`

are allowed in `AmountConverter` .

```
Listing 10. Excerpt from Stonks.constructor

 170 AMOUNT_CONVERTER = initParams_.amountConverter;
 171 TOKEN_FROM = initParams_.tokenFrom;
 172 TOKEN_TO = initParams_.tokenTo;

```

If they are not allowed, this will cause `getExpectedOut` on `AmountConverter` to

revert, thus `estimateTradeOutput` will revert on `Stonks` contract and it will not

be possible to place orders.

```
Listing 11. Excerpt from AmountConverter.getExpectedOut

 152 if (!allowedTokensToSell[tokenFrom_]) {
 153 revert SellTokenNotAllowed(tokenFrom_);
 154 }
 155
 156 if (!allowedTokensToBuy[tokenTo_]) {
 157 revert BuyTokenNotAllowed(tokenTo_);
 158 }

```

**Recommendation**


Ensure the `AmountConverter` allows `TOKEN_FROM` and `TOKEN_TO` during

construction.


Audit Report   |   Ackee Blockchain Security 27 of 57


**Fix 1.1**


The `Stonks` contract now checks whether `TOKEN_FROM` and `TOKEN_TO` are allowed

in `AmountConverter` during construction.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 28 of 57


#### **W2: Token decimals used as configured flag**

Impact: Warning Likelihood: N/A


Target: OracleRouter Type: Logic error


**Description**


The `OracleRouter` contract explicitly forbids <u>[ERC-20](https://eips.ethereum.org/EIPS/eip-20)</u> tokens with zero decimals

and uses the `tokenDecimals` field as a flag whether the token is configured.

```
Listing 12. Excerpt from OracleRouter._setTokenFeed

 623 if (erc20Decimals == 0 || erc20Decimals > MAX_DECIMALS) {
 624 revert InvalidTokenDecimals();
 625 }

Listing 13. Excerpt from OracleRouter.setTokenActive

 216 if (config.tokenDecimals == 0 ) {
 217 revert TokenNotConfigured(token_);
 218 }

```

Note that the similar `tokenDecimals` zero checks are used in multiple places in

the contract.


[As per ERC-20, tokens with zero decimals are technically valid and can be](https://eips.ethereum.org/EIPS/eip-20)

supported in Stonks with adequate modifications.


**Recommendation**


[Allow ERC-20](https://eips.ethereum.org/EIPS/eip-20) tokens with zero decimals to be configured. Use the

`primaryFeed.aggregator` field instead of the `tokenDecimals` field as a flag

whether the token is configured.


Audit Report   |   Ackee Blockchain Security 29 of 57


**Fix 1.1**


The finding was fixed by using the `primaryFeed.aggregator` field instead of the

`tokenDecimals` field as a flag whether the token is configured.


Tokens with zero decimals were intentionally decided as unsupported in the

Stonks protocol.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 30 of 57


#### **W3: Missing ETH/USD feed configuration check**

Impact: Warning Likelihood: N/A


Target: OracleRouter Type: Data validation


**Description**


The `OracleRouter.syncEthUsdBridge` function can be used to fetch the latest

ETH/USD feed metadata while preserving the current maximum staleness

threshold. The function can be called even if the ETH/USD feed was not

configured yet. However, since the maximum staleness threshold is not

updated, any calculations using the ETH/USD feed will revert due to the stale

error. This may cause confusion if the `syncEthUsdBridge` function is called

before the `setEthUsdBridge` function by mistake.

```
Listing 14. Excerpt from OracleRouter

 159 function syncEthUsdBridge() external onlyAgentOrManager {
 160 _updateEthUsdBridge(ethUsdBridge.maxStalenessSeconds);
 161 }

```

**Recommendation**


Check if the ETH/USD feed is configured and revert otherwise in the

`syncEthUsdBridge` function.


**Fix 1.1**


The finding was fixed by introducing the `ethUsdBridge.aggregator ==`

`address(0)` check in the `syncEthUsdBridge` function.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 31 of 57


#### **W4: PRICE_UNIT and PRICE_SCALE discrepancy**

Impact: Warning Likelihood: N/A


Target: Order Type: Configuration


**Description**


The `Order` contract defines the `PRICE_SCALE` constant as a precision multiplier

for price calculations.

```
Listing 15. Excerpt from Order

 46 /// @notice Price scaling factor for ratio calculations (1e18 matches router
   precision).
 47 uint256 private constant PRICE_SCALE = 1e18;

```

As the documentation states, the `PRICE_SCALE` constant should be equal to

the `PRICE_UNIT` value defined in the `OracleRouter` contract. However, the value

of `PRICE_UNIT` is configurable by the deployer of the `OracleRouter` contract.


**Recommendation**


Either:


 - ensure that the `OracleRouter` contract is deployed with `PRICE_DECIMALS =`

`18` ; or


 - pass the `PRICE_UNIT` value from the `OracleRouter` contract to the `Order`

contract as a parameter; or


 - update the in-code documentation.


**Fix 1.1**


The finding was resolved by fixing the `PRICE_DECIMALS` value to 18 in the

`OracleRouter` contract.


Audit Report   |   Ackee Blockchain Security 32 of 57


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 33 of 57


#### **W5: Misleading use of errors**

Impact: Warning Likelihood: N/A


Target: AmountConverter, Stonks Type: Code quality


**Description**


The `AmountConverter` contract defines the `AmountFromTooLarge` error to prevent

the `amountFrom_` parameter in the `getExpectedOut` function from overflowing

the `uint128` type.

```
Listing 16. Excerpt from AmountConverter.getExpectedOut

 148 if (amountFrom_ > type( uint128 ).max) {
 149 revert AmountFromTooLarge(amountFrom_);
 150 }

```

However, the same error definition is later used in the same function when

scaling the `amountFrom_` parameter to account for the decimal difference

between the tokens.

```
Listing 17. Excerpt from AmountConverter.getExpectedOut

 222 // Scale the input first to avoid overflow on multiplication by 10**diff.
 223 uint256 pow10 = 10 ** decimalsDiff;
 224 uint256 maxAmountFromBeforeScale = type( uint256 ).max / pow10;
 225
 226 if (amountFrom_ > maxAmountFromBeforeScale) {
 227 revert AmountFromTooLarge(amountFrom_);
 228 }

```

Although the error name still reflects the in-code usage, it can be misleading

to the function caller as both error usages are unrelated and applied in

different contexts.


Additionally, the `Stonks` contract uses the `MarginOverflowsAllowedLimit` error

in validation of the `maxImprovementInBasisPoints_` parameter. This is misleading


Audit Report   |   Ackee Blockchain Security 34 of 57


because the error is defined for the `marginInBasisPoints_` parameter.

```
Listing 18. Excerpt from Stonks._validateBps

 489 if (
 490 maxImprovementInBasisPoints_ != type( uint256 ).max &&
 491 maxImprovementInBasisPoints_ > BASIS_POINTS_PARAMETERS_LIMIT
 492 ) {
 493 revert MarginOverflowsAllowedLimit(
 494 BASIS_POINTS_PARAMETERS_LIMIT,
 495 maxImprovementInBasisPoints_
 496 );
 497 }

```

**Recommendation**


Consider introducing a new error definition in the `AmountConverter` contract

for the decimal scaling error.


Introduce a new error definition in the `Stonks` contract for the

`maxImprovementInBasisPoints_` parameter validation.


**Fix 1.1**


New error definitions were introduced in the `AmountConverter` and `Stonks`

contracts by following the recommendation.


The original `AmountFromTooLarge` error and the corresponding logic were

removed.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 35 of 57


#### **I1: Inconsistency in allowing manager to be zero** **address**

Impact: Info Likelihood: N/A


Target: Ownable, Stonks Type: Data validation


**Description**


The `Stonks` contract inherits the `Ownable` contract. In the `Stonks` constructor, it

is not possible to set the manager to the zero address, as the

`_validateAddresses` function reverts in this case.

```
Listing 19. Excerpt from Stonks._validateAddresses

 431 if (manager_ == address ( 0 )) {
 432 revert InvalidManagerAddress(manager_);
 433 }

```

However, the `Ownable` contract contains a `setManager` function that allows the

manager to be set to the zero address.

```
Listing 20. Excerpt from Ownable

 71 function setManager( address manager_) external onlyAgent {
 72 manager = manager_;
 73
 74 emit ManagerSet(manager_);
 75 }

```

This creates an inconsistency where during construction the manager cannot

be the zero address, but after construction it is possible to set the manager

to the zero address.


**Recommendation**


Ensure this inconsistency is intended, or resolve it by either reverting on zero


Audit Report   |   Ackee Blockchain Security 36 of 57


address in `setManager` or allowing zero address in the constructor when

manager is set to zero address.


**Fix 1.1**


The `manager` address in the `Stonks` contract is no longer required to be set to a

non-zero address in the constructor.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 37 of 57


#### **I2: The KillEngaged should not be emitted if the** **the Stonks contract was already killed**

Impact: Info Likelihood: N/A


Target: Stonks Type: Code quality


**Description**


When the `killSwitch` function is called multiple times, the `KillEngaged` event is

emitted every time. In contrast, pausing creation or pausing signatures emits

events only when a state change occurs.

```
Listing 21. Excerpt from Stonks

 335 function killSwitch() external onlyAgentOrManager {
 336 // Set signatures paused if not already, emit telemetry when it changes
 337 if (!_signaturesPaused) {
 338 _signaturesPaused = true ;
 339
 340 emit SignaturesPaused( msg.sender );
 341 }
 342 // Pause creation if not already paused
 343 if (!paused()) {
 344 _pause();
 345 }
 346
 347 // Mark killed (irreversible)
 348 if (!_killed) {
 349 _killed = true ;
 350 }
 351
 352 emit KillEngaged( msg.sender );
 353 }

```

**Recommendation**


Ensure the event is emitted only on state change, meaning the first time

`killSwitch` is called.


Audit Report   |   Ackee Blockchain Security 38 of 57


**Fix 1.1**


The finding was fixed by following the recommendation.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 39 of 57


#### **I3: assertQuotable inefficiency**

Impact: Info Likelihood: N/A


Target: Order Type: Gas optimization


**Description**


The `Stonks.assertQuotable` function is used as a fail-fast mechanism to

prevent placing orders with misconfigured tokens or oracles.

```
Listing 22. Excerpt from Order.initialize

 146 // Fail-fast if either side lacks a valid oracle route (prevents stranded
    approvals/funds).
 147 stonksContract.assertQuotable();

```

However, the `assertQuotable` function call is followed by a

`Stonks.estimateTradeOutput` function call that performs almost the same

checks internally without reusing already fetched data. This makes the

`assertQuotable` call redundant and inefficient.


Additionally, the `assertQuotable` call does not serve as a fail-fast mechanism

in the edge case scenario where both buy and sell tokens are configured as

USD-denominated, but the linked `AmountConverter` contract instance has

`USE_ETH_ANCHOR` set to `true` . In this case, the `assertQuotable` logic does not

verify the ETH/USD feed configuration, but `estimateTradeOutput` logic uses the

ETH/USD feed and reverts if the feed is not configured correctly.


**Recommendation**


Remove the redundant `assertQuotable` call.


**Fix 1.1**


The finding was fixed by following the recommendation.


Audit Report   |   Ackee Blockchain Security 40 of 57


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 41 of 57


#### **I4: Missing public getters**

Impact: Info Likelihood: N/A


Target: Order Type: Code quality


**Description**


The `Order` contract defines multiple state variables. Most of them can be

accessed either through the `getOrderDetails` function or directly through

public getters. However, the `allowPartialFill` and `cancelled` state variables

are missing public getters.

```
Listing 23. Excerpt from Order

 65 /// @notice Whether this order allows partial fills (cached from Stonks to
   avoid external calls).
 66 bool private allowPartialFill;
 67 /// @notice Order cancellation flag.
 68 bool private cancelled;

```

While the value of `allowPartialFill` can be derived from the `Stonks` contract,

the `cancelled` state variable is not accessible publicly and can only be

fetched through low-level storage deconstruction.


**Recommendation**


Consider marking both state variables as public.


**Fix 1.1**


The finding was fixed by marking both state variables as public.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 42 of 57


#### **I5: Redundant MAX_DECIMALS checks**

Impact: Info Likelihood: N/A



Target: AmountConverter,

OracleRouter


**Description**



Type: Code quality



The `getExpectedOut` function in the `AmountConverter` contract computes the

difference between the sell token and buy token decimals and compares it to

the `ROUTER_MAX_DECIMALS` parameter.

```
Listing 24. Excerpt from AmountConverter.getExpectedOut

 195 if (sellHasMoreOrEqualDecimals) {
 196 decimalsDiff = decimalsOfSellToken - decimalsOfBuyToken;
 197 } else {
 198 decimalsDiff = decimalsOfBuyToken - decimalsOfSellToken;
 199 }
 200
 201 if (decimalsDiff > ROUTER_MAX_DECIMALS) {
 202 revert InvalidDecimalsDifference(decimalsDiff);
 203 }

```

However, the comparison is redundant because the `OracleRouter` contract

(used during the `getExpectedOut` execution) already verifies that each

configured token has at most `MAX_DECIMALS` decimals.

```
Listing 25. Excerpt from OracleRouter._setTokenFeed

 623 if (erc20Decimals == 0 || erc20Decimals > MAX_DECIMALS) {
 624 revert InvalidTokenDecimals();
 625 }

```

Similarly, the `upDiff` and `downDiff` values in the

`OracleRouter._computeScaleFactors` function do not need to be checked

against the `MAX_DECIMALS` parameter.


Audit Report   |   Ackee Blockchain Security 43 of 57


```
Listing 26. Excerpt from OracleRouter._computeScaleFactors

 723 uint8 upDiff = PRICE_DECIMALS - feedDecimals_;
 724
 725 if (upDiff > MAX_DECIMALS) {
 726 revert InvalidAggregatorDecimals();
 727 }

Listing 27. Excerpt from OracleRouter._computeScaleFactors

 734 uint8 downDiff = feedDecimals_ - PRICE_DECIMALS;
 735
 736 if (downDiff > MAX_DECIMALS) {
 737 revert InvalidAggregatorDecimals();
 738 }

```

This is because both `PRICE_DECIMALS` and `feedDecimals_` values are already

earlier checked against the `MAX_DECIMALS` parameter.

```
Listing 28. Excerpt from OracleRouter.constructor

 125 if (unitDecimals_ == 0 || unitDecimals_ > MAX_DECIMALS) {
 126 revert InvalidUnitDecimals();
 127 }

Listing 29. Excerpt from OracleRouter._resolveFeedAndScale

 696 decimals = registry.decimals(baseToken_, quoteToken_);
 697
 698 if (decimals == 0 || decimals > MAX_DECIMALS) {
 699 revert InvalidAggregatorDecimals();
 700 }

```

**Recommendation**


Consider removing the redundant checks in the `AmountConverter` and

`OracleRouter` contracts.


Audit Report   |   Ackee Blockchain Security 44 of 57


**Fix 1.1**


All redundant checks were removed by following the recommendation.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 45 of 57


#### **I6: Missing event emissions**

Impact: Info Likelihood: N/A


Target: Stonks, Order Type: Logging


**Description**


The `Stonks` contract fails to emit events for the `maxImprovementInBasisPoints`

and `allowPartialFill` constructor input parameters.


Additionally, the `Order` contract does not emit the `ManagerSet` event in the

`initialize` function.


Both occurrences are inconsistencies with respect to the rest of the

codebase.


**Recommendation**


Introduce new event definitions in the `Stonks` contract and add the missing

event emissions to both contracts.


**Fix 1.1**


All of the missing event emissions were introduced by following the

recommendation.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 46 of 57


#### **I7: Inefficient variable packing**

Impact: Info Likelihood: N/A


Target: OracleRouter Type: Gas optimization


**Description**


The `tokenConfig` mapping in the `OracleRouter` holds the configuration for each

token.

```
Listing 30. Excerpt from OracleRouter

 65 mapping ( address => TokenConfig) public tokenConfig;

```

Each token configuration is stored in the `TokenConfig` struct that inlines the

`FeedConfig` struct.

```
Listing 31. Excerpt from OracleRouter

 41 struct FeedConfig {
 42 address aggregator;
 43 uint128 scaleNumerator;
 44 uint128 scaleDenominator;
 45 uint32 maxStalenessSeconds;
 46 uint8 aggregatorDecimals;
 47 }
 48
 49 struct TokenConfig {
 50 IOracleRouter.QuoteDenomination primaryQuote;
 51 FeedConfig primaryFeed;
 52 uint8 tokenDecimals;
 53 bool isActive;
 54 uint32 ethUsdMaxStalenessOverrideSeconds; // 0 => use global bridge
   staleness
 55 }

```

The fields of both structs are sorted inefficiently that they occupy more

storage slots than necessary.


Audit Report   |   Ackee Blockchain Security 47 of 57


**Recommendation**


Consider restructuring both struct fields as follows:

```
 struct FeedConfig {
    uint128 scaleNumerator;
    uint128 scaleDenominator;
    address aggregator;
    uint32 maxStalenessSeconds;
    uint8 aggregatorDecimals;
 }

 struct TokenConfig {
    FeedConfig primaryFeed;
    uint32 ethUsdMaxStalenessOverrideSeconds;
    uint8 tokenDecimals;
    IOracleRouter.QuoteDenomination primaryQuote;
    bool isActive;
 }

```

**Fix 1.1**


The finding was fixed by following the recommendation.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 48 of 57


#### **I8: Missing TokenNotConfigured check**

Impact: Info Likelihood: N/A


Target: OracleRouter Type: Data validation


**Description**


The `setTokenEthUsdStalenessOverride` function in the `OracleRouter` contract

allows to override the default staleness of the ETH/USD bridge for a given

token. The function checks if the token address is non-zero, but fails to

verify if the token is configured in the `tokenConfig` mapping.

```
Listing 32. Excerpt from OracleRouter

 186 function setTokenEthUsdStalenessOverride(
 187 address token_,
 188 uint32 overrideSeconds_
 189 ) external onlyAgentOrManager {
 190 if (token_ == address ( 0 )) {
 191 revert InvalidTokenAddress(token_);
 192 }

```

A later call to `setTokenFeed` overwrites any existing staleness override value

with zero, which may lead to unexpected behavior.

```
Listing 33. Excerpt from OracleRouter._setTokenFeed

 648 tokenConfig[token_] = TokenConfig({
 649 primaryQuote: primaryQuote_,
 650 primaryFeed: FeedConfig({
 651 aggregator: aggregator,
 652 maxStalenessSeconds: maxStalenessSeconds_,
 653 aggregatorDecimals: feedDecimals,
 654 scaleNumerator: scaleNumerator,
 655 scaleDenominator: scaleDenominator
 656 }),
 657 tokenDecimals: erc20Decimals,
 658 isActive: isActive_,
 659 ethUsdMaxStalenessOverrideSeconds: 0

```

Audit Report   |   Ackee Blockchain Security 49 of 57


```
 660 });

```

**Recommendation**


Replace the token zero address check with token-configured check.


**Fix 1.1**


The finding was fixed by introducing the `config.primaryFeed.aggregator ==`

`address(0)` check and reverting with the `TokenNotConfigured` error if the

condition is met.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 50 of 57


#### **I9: Misleading event parameter name**

Impact: Info Likelihood: N/A


Target: AmountConverterFactory Type: Code quality


**Description**


The `AmountConverterFactory` contract defines the `AmountConverterDeployed`

event with the `allowedStableTokensToBuy` parameter name.

```
Listing 34. Excerpt from AmountConverterFactory

 19 event AmountConverterDeployed(
 20 address indexed amountConverterAddress,
 21 address oracleRouter,
 22 address [] allowedTokensToSell,
 23 address [] allowedStableTokensToBuy,
 24 bool useEthAnchor
 25 );

```

However, the protocol is designed to support buying any token, not just

stable tokens. This discrepancy can lead to a confusion.


**Recommendation**


Change the parameter name to `allowedTokensToBuy` .


**Fix 1.1**


The finding was fixed by following the recommendation.


<u>Go back to Findings Summary</u>


Audit Report   |   Ackee Blockchain Security 51 of 57


## **Report Revision 2.0**

#### **Revision Team**

**Member’s Name** **Position**


Michal Převrátil Lead Auditor


Jan Kalivoda Auditor


Naoki Yoshida Auditor


Josef Gattermayer, Ph.D. Audit Supervisor

#### **Overview**


Since there were no comprehensive changes in this revision, the complete

overview is listed in the Executive Summary section <u>Revision 2.0.</u>


Audit Report   |   Ackee Blockchain Security 52 of 57


## **Appendix A: How to cite**

Please cite this document as:


<u>[Ackee Blockchain Security, Audit Report | Lido: Stonks 2.0, 28.7.2026.](https://ackee.xyz/)</u>


Audit Report   |   Ackee Blockchain Security 53 of 57


## **Appendix B: Wake Findings**

This section lists the outputs from the <u>[Wake](https://getwake.io)</u> framework used for testing and

static analysis during the audit.

#### **B.1. Fuzzing**


The following table lists all implemented execution flows in the <u>[Wake](https://getwake.io)</u> fuzzing

framework.


**ID** **Flow** **Added**


F1 Change of a Chainlink feed address and decimals <u>1.0</u>


F2 Change of ETH/USD feed address and decimals <u>1.0</u>


F3 Change of a Chainlink feed decimals <u>1.0</u>


F4 Change of ETH/USD feed decimals <u>1.0</u>


F5 Deployment of a new `AmountConverter` contract <u>1.0</u>


F6 Deployment of a new `Stonks` contract <u>1.0</u>


F7 [Configuration of an ERC-20](https://eips.ethereum.org/EIPS/eip-20) token feed <u>1.0</u>



F8



Configuration of token-specific ETH/USD max staleness

parameter



<u>1.0</u>



F9 Configuration of token active/inactive status <u>1.0</u>



F10



Transfer of random buy/sell token amount to random

`Stonks` or `Order`



<u>1.0</u>



F11 Placement of a new order from `Stonks` balance <u>1.0</u>


F12 Placement of a new order with defined sell amount <u>1.0</u>


F13 Filling a random order (possibly partially) <u>1.0</u>


F14 Recovery of tokens from `Order` after expiration <u>1.0</u>


F15 Emergency cancellation of an `Order` <u>1.0</u>

```
              Table 4. Wake fuzzing flows

```

Audit Report   |   Ackee Blockchain Security 54 of 57


The following table lists the invariants checked after each flow.


**ID** **Invariant** **Added** **Status**



IV1


IV2


IV3


IV4


IV5



Transactions do not revert except where

explicitly expected


Feed is reported as not in-sync after

changing the feed


ETH/USD feed is reported as not in-sync after

changing the feed


Feed is reported as not in-sync after

changing the feed decimals


ETH/USD feed is reported as not in-sync after

changing the feed decimals



<u>1.0</u> **Fail** (M1)


<u>1.0</u> Success


<u>1.0</u> Success


<u>1.0</u> Success


<u>1.0</u> Success



IV6 `Order` remains valid after donating sell tokens <u>1.0</u> **Fail** (L1)


IV7 `Order` remains valid after partially filling it <u>1.0</u> **Fail** (L1)


IV8 `Order` details match the expected values <u>1.0</u> Success



IV9


IV10



Token balances (shares) of important

accounts match the expected values


Estimated buy token amount of matches the

expected value

```
      Table 5. Wake fuzzing invariants

```


<u>1.0</u> Success


<u>1.0</u> Success



Audit Report   |   Ackee Blockchain Security 55 of 57


## **Appendix C: Wake AI Findings**

This section lists vulnerabilities identified by <u>[Wake AI, an LLM-powered audit](https://github.com/wakehacker/wake-ai)</u>

tool used for AI-assisted vulnerability discovery during the audit. Wake AI

leverages large language models to understand code context and reason

about complex contract behavior, complementing manual review.

#### **C.1. Discovered Findings**


The following table contains true-positive findings identified by <u>[Wake AI.](https://github.com/wakehacker/wake-ai)</u>

These findings are included regardless of whether they were also discovered

independently by auditors during manual review.


**Finding title** **Severity** **Reported** **Discoverer**



Wake AI,
<u>M1:</u> Flawed ETH/USD routing Medium <u>1.0</u>

Auditor


<u>L2:</u> Stonks can be unpaused after Wake AI,

Low <u>1.0</u>
`killSwitch` Auditor



<u>L2:</u> Stonks can be unpaused after



Auditor



Wake AI,
<u>W5:</u> Misleading use of errors Warning <u>1.0</u>

Auditor



<u>I9:</u> Misleading event parameter name Info <u>1.0</u> Wake AI

```
       Table 6. Table of findings identified by Wake AI

```

Audit Report   |   Ackee Blockchain Security 56 of 57


# **Thank You**
### Ackee Blockchain a.s.

Rohanske nabrezi 717/4
186 00 Prague
Czech Republic

hello@ackee.xyz


