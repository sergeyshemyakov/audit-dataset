## VERILOG

# `MANTLE L2 ERC20 TOKEN` `BRIDGE:` `SECURITY REVIEW REPORT`

Sep 28, 2023

Copyright © 2023 by Verilog Solutions. All rights reserved.



2023


### **Contents**

**1** **Introduction** **3**


**2** **About** **Verilog** **Solutions** **4**


**3** **Service** **Scope** **5**
3.1 Service Stages . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
3.2 Methodology . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
3.3 Audit Scope . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5


**4** **Findings** **and** **Improvement** **Suggestions** **6**
4.1 Low . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6
4.2 Informational . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8


**5** **Notes** **and** **Additional** **Information** **11**
5.1 Lido L2 Docs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11


**6** **Appendix** **12**
6.1 Appendix I: Severity Categories . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12
6.2 Appendix II: Status Categories . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12


**7** **Disclaimer** **13**


### **1 | Introduction**



<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>


**Figure** **1.1:** Mantle L2 Token Bridge Report Cover



This report presents our engineering engagement with the Mantle team on their development of L2 ERC20
Token Bridge.


**Project** **Name** **Mantle** **L2** **ERC20** **Token** **Bridge**


<mark>Repository</mark> <mark>Link</mark> <mark>https://github.com/mantlenetworkio/lido-l2/tree/main</mark>
<mark>First</mark> <mark>Commit</mark> <mark>Hash</mark> <mark>First:</mark> <mark>0ab4478;</mark>
<mark>Final</mark> <mark>Commit</mark> <mark>Hash</mark> <mark>Final:</mark> <mark>cdd513c;</mark>
<mark>Language</mark> <mark>Solidity</mark>
<mark>Chain</mark> <mark>Mantle</mark>


Page 3


<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>

### **2 | About Verilog Solutions**


Founded by a group of cryptography researchers and smart contract engineers in North America, Verilog
Solutions elevates the security standards for Web3 ecosystems by being a full-stack Web3 security firm
covering smart contract security, consensus security, and operational security for Web3 projects.
Verilog Solutions team works closely with major ecosystems and Web3 projects and applies a quality
above quantity approach with a continuous security model. Verilog Solutions onboards the best and most
innovative projects and provides the best-in-class advisory services on security needs, including on-chain
and off-chain components.


Page 4


<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>

### **3 | Service Scope**


**3.1** **|** **Service** **Stages**


Our auditing service includes the following two stages:


 - Smart Contract Auditing Service


**3.1.1** **|** **Smart** **Contract** **Auditing** **Service**


The Verilog Solutions team analyzed the entire project using a detailed-oriented approach to capture the
fundamental logic and suggested improvements to the existing code. Details can be found under Findings
And Improvement Suggestions.


**3.2** **|** **Methodology**


 - **Code** **Assessment**


   - We evaluate the overall quality of the code and comments as well as the architecture of the

repository.


   - We help the project dev team improve the overall quality of the repository by providing

suggestions on refactorization to follow the best practices of Web3 software engineering.


 - **Code** **Logic** **Analysis**


   - We dive into the data structures and algorithms in the repository and provide suggestions to

improve the data structures and algorithms for the lower time and space complexities.


   - We analyze the hierarchy among multiple modules and the relations among the source code

files in the repository and provide suggestions to improve the code architecture with better
readability, reusability, and extensibility.


 - **Business** **Logic** **Analysis**


   - We study the technical whitepaper and other documents of the project and compare its

specifications with the functionality implemented in the code for any potential mismatch
between them.


   - We analyze the risks and potential vulnerabilities in the business logic and make suggestions to

improve the robustness of the project.


 - **Access** **Control** **Analysis**


   - We perform a comprehensive assessment of the special roles of the project, including their

authorities and privileges.


   - We provide suggestions regarding the best practice of privilege role management according to

the standard operating procedures (SOP).


 - **Off-Chain** **Components** **Analysis**


   - We analyze the off-chain modules that are interacting with the on-chain functionalities and

provide suggestions according to the SOP.


   - We conduct a comprehensive investigation for potential risks and hacks that may happen on

the off-chain components and provide suggestions for patches.


**3.3** **|** **Audit** **Scope**


Our auditing for Mantle L2 ERC20 Token Bridge covered the Solidity smart contracts under the folder
’contracts’ in the repository(https://github.com/mantlenetworkio/lido-l2) with commit hash **0ab4478** .


Page 5


<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>

### **4 | Findings and Improvement Suggestions**


**Severity** **Total** **Acknowledged** **Resolved**


<mark>High</mark> <mark>0</mark> <mark>0</mark> <mark>0</mark>
<mark>Medium</mark> <mark>0</mark> <mark>0</mark> <mark>0</mark>
<mark>Low</mark> <mark>2</mark> <mark>2</mark> <mark>0</mark>
<mark>Informational</mark> <mark>3</mark> <mark>3</mark> <mark>3</mark>


**4.1** **|** **Low**


**4.1.1** **|** **Missing** **modifiers**


**Severity** **Low**


<mark>Source</mark> <mark>mantle/L2ERC20TokenBridge.sol#L53;</mark>
<mark>Commit</mark> <mark>0ab4478;</mark>
<mark>Status</mark> <mark>Acknowledged;</mark>


 - **Description**

The <mark>withdrawTo()</mark> function should validate that the <mark>to_</mark> address is not the zero address like the
<mark>depositERC20To()</mark> function does by using the <mark>onlyNonZeroAccount</mark> modifier.


 - **Exploit** **Scenario**

N/A.


 - **Recommendations**

Add the <mark>onlyNonZeroAccount</mark> modifier to the <mark>withdrawTo()</mark> function.


 - **Results**

Acknowledged.
**Team’s** **Response:**
’The findings were derived from the original Lido L2 implementation and will be documented to

mitigate any issues.’


Page 6


<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>


**4.1.2** **|** **Lack** **of** **zero** **address** **checks**


**Severity** **Low**


BridgeableTokens.sol#L18-L19;

Source L1ERC20TokenBridge.sol#L42;

L2ERC20TokenBridge.sol#L39;
<mark>Commit</mark> <mark>0ab4478;</mark>
<mark>Status</mark> <mark>Acknowledged;</mark>


 - **Description**

The <mark>constructor()</mark> of the <mark>BridgeableTokens,</mark> <mark>L1ERC20TokenBridge,</mark> and <mark>L2ERC20TokenBridge</mark>
contracts don’t consider zero address checks when defining the address of the tokens and bridges.
Adding these checks can prevent incorrect deployment.


 - **Exploit** **Scenario**

N/A.


 - **Recommendations**

Add zero address checks in the <mark>constructor()</mark> of the mentioned contracts.


 - **Results**

Acknowledged.
**Team’s** **Response:**
’The findings were derived from the original Lido L2 implementation and will be documented to

mitigate any issues.’


Page 7


<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>


**4.2** **|** **Informational**


**4.2.1** **|** **The** **domain** **separator** **can** **be** **cached** **instead** **of** **being** **constructed** **each** **time** **a** **permit** **is**
**executed**


**Severity** **Informational**


<mark>Source</mark> <mark>contracts/token/ERC20BridgedPermit.sol#L20;</mark>
<mark>Commit</mark> <mark>0ab4478;</mark>
<mark>Status</mark> <mark>Resolved;</mark>


 - **Description**

<mark>ERC20BridgedPermit</mark> contract can cache the <mark>address(this)</mark> address and <mark>chainid</mark> that are used in
the domain separator. We can only build a new domain separator when the current <mark>address(this)</mark>
address and <mark>chainid</mark> are different from cached ones.


 - **Exploit** **Scenario**

N/A.


 - **Recommendations**

Example from Openzeppelin contracts


**function** _domainSeparatorV4() internal view returns (bytes32) {

**if** (address( **this** ) == _cachedThis && block.chainid == _cachedChainId) {

**return** _cachedDomainSeparator;
} **else** {

**return** _buildDomainSeparator();
}
}


 - **Results**

Resolved at commit hash d5d8cd5.


Page 8


<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>


**4.2.2** **|** **Withdrawal** **functions** **in** **L2ERC20TokenBridge** **contract** **do** **not** **verify** **if** **the** **sender** **is** **an** **EOA**


**Severity** **Informational**


contracts/mantle/L2ERC20TokenBridge.sol#L43;
Source
contracts/mantle/L2ERC20TokenBridge.sol#L53;
<mark>Commit</mark> <mark>0ab4478;</mark>
<mark>Status</mark> <mark>Acknowledged</mark> <mark>and</mark> <mark>partially</mark> <mark>resolved;</mark>


 - **Description**

The <mark>L1ERC20TokenBridge.</mark> <mark>depositERC20()</mark> function requires the sender to be an EOA address,
whereas the <mark>withdraw()</mark> and <mark>withdrawTo()</mark> function in the <mark>L2ERC20TokenBridge</mark> contract don’t.


 - **Exploit** **Scenario**

N/A.


 - **Recommendations**

We would like to confirm this with the team.


 - **Results**

Acknowledged and partially resolved.
**Team’s** **Response:**
<mark>’withdraw()</mark> has been limited to EOAs, however, <mark>withdrawTo()</mark> was intended to allow both EOA

and Smart Contract Wallets.


commit hash: lidofinance/lido-l2@cdd513c’


Page 9


<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>


**4.2.3** **|** **Suggest** **adding** **a** **helper** **function** **to** **increase** **nonce** **in** **<mark>ERC20BridgedPermit.sol</mark>**


**Severity** **Informational**


<mark>Source</mark> <mark>contracts/token/ERC20BridgedPermit.sol#L12;</mark>
<mark>Commit</mark> <mark>0ab4478;</mark>
<mark>Status</mark> <mark>Resolved;</mark>


 - **Description**

We recommend adding a function that allows users to increment the nonce. This way, users can

safely invalidate previously signed signatures by simply calling this function.


For example, OpenZeppelin contracts’ <mark>ERC20Permit.sol,</mark> includes a function for nonce consumption.
Token contracts that inherit from <mark>ERC20Permit.sol</mark> can expose this function to users, enabling
them to increment the nonce securely.


Without such a function, users would need to invalidate their previously signed signatures by

generating a new signature and executing it to increment the nonce.


 - **Exploit** **Scenario**

N/A.


 - **Recommendations**

We suggest adding a function that allows users to increase the nonce. This enables users to safely

invalidate previously signed signatures by simply calling this function, without the need to create a
new signature and execute it to invalidate the old ones.


 - **Results**

Resolved in commit c02d936.


Page 10


<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>

### **5 | Notes and Additional Information**


**5.1** **|** **Lido** **L2** **Docs**


**Source:** https://github.com/lidofinance/lido-l2;


Current implementation of Mantle L2 ERC20 Token Bridge is developed based on top of the Lido-l2 repo.
Lido L2 repo contains the implementations of the L2 ERC20 token bridges for Arbitrum and Optimism
chains. The current solution allows transferring ERC20 tokens between L1 and L2 chains.
To retrieve more detailed info about the bridging process, see the specifications for certain chains:


- **Lido’s** **Arbitrum** **Gateway** :

https://github.com/lidofinance/lido-l2/blob/main/contracts/arbitrum/README.md

- **Lido’s** **Optimism** **Bridge** :

https://github.com/lidofinance/lido-l2/blob/main/contracts/optimism/README.md


Page 11


<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>

### **6 | Appendix**


**6.1** **|** **Appendix** **I:** **Severity** **Categories**


**Severity** **Description**


Issues that are highly exploitable security vulnerabilities. It may cause direct loss of
High
funds / permanent freezing of funds. All high severity issues should be resolved.



Medium


Low



Issues that are only exploitable under some conditions or with some privileged access
to the system. Users’ yields/rewards/information is at risk. All medium severity
issues should be resolved unless there is a clear reason not to.

Issues that are low risk. Not fixing those issues will not result in the failure of
the system. A fix on low severity issues is recommended but subject to the clients’
decisions.



Issues that pose no risk to the system and are related to the security best practices.
Not fixing those issues will not result in the failure of the system. A fix on infor
Informational

mational issues or adoption of those security best practices-related suggestions is
recommended but subject to clients’ decision.


**6.2** **|** **Appendix** **II:** **Status** **Categories**


**Severity** **Description**


<mark>Unresolved</mark> <mark>The</mark> <mark>issue</mark> <mark>is</mark> <mark>not</mark> <mark>acknowledged</mark> <mark>and</mark> <mark>not</mark> <mark>resolved.</mark>
<mark>Partially</mark> <mark>Resolved</mark> <mark>The</mark> <mark>issue</mark> <mark>has</mark> <mark>been</mark> <mark>partially</mark> <mark>resolved</mark>
<mark>Acknowledged</mark> <mark>The Finding / Suggestion is acknowledged but not f</mark> i <mark>xed / not implemented.</mark>
<mark>Resolved</mark> <mark>The</mark> <mark>issue</mark> <mark>has</mark> <mark>been</mark> <mark>suf</mark> fi <mark>ciently</mark> <mark>resolved</mark>


Page 12


<u>Mantle</u> <u>L2</u> <u>ERC20</u> <u>Token</u> <u>Bridge</u> <u>Security</u> <u>Review</u> <u>Report</u>

### **7 | Disclaimer**


Verilog Solutions receives compensation from one or more clients for performing the smart contract and
auditing analysis contained in these reports. The report created is solely for Clients and published with
their consent. As such, the scope of our audit is limited to a review of code, and only the code we note as
being within the scope of our audit is detailed in this report. It is important to note that the Solidity code
itself presents unique and unquantifiable risks since the Solidity language itself remains under current
development and is subject to unknown risks and flaws. Our sole goal is to help reduce the attack vectors
and the high level of variance associated with utilizing new and consistently changing technologies. Thus,
Verilog Solutions in no way claims any guarantee of security or functionality of the technology we agree to
analyze.
In addition, Verilog Solutions reports do not provide any indication of the technology’s proprietors,
business, business model, or legal compliance. As such, reports do not provide investment advice and
should not be used to make decisions about investment or involvement with any particular project. Verilog
Solutions has the right to distribute the Report through other means, including via Verilog Solutions
publications and other distributions. Verilog Solutions makes the reports available to parties other than
the Clients (i.e., “third parties”) - on its website in hopes that it can help the blockchain ecosystem
develop technical best practices in this rapidly evolving area of innovation.


Page 13


