# **Report for mantle-v2**

## Date: October 26, 2026 Version: 1.0 Contact: contact@blocksec.com


### **Contents**

**Chapter 1 Introduction** **1**
1.1 About the Audit Target . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1
1.2 Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1
1.3 Procedure of Auditing . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
1.3.1 Security Issues . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
1.3.2 Additional Recommendation . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3
1.4 Security Model . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3


**Chapter 2 Findings** **4**
2.1 Security Issue . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4
2.1.1 Lack of upper bound on the withdrawal gas limit . . . . . . . . . . . . . . . . 4
2.2 Note . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7
2.2.1 Excess gas limit when the upgrade is deployed before the Glamsterdam
migration . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7
2.2.2 Assumptions of gas budgets . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7


**Report Manifest**


<u><mark>Item</mark></u> <u><mark>Description</mark></u>
<u>Client</u> <u>Mantle</u>
<u>Target</u> <u>mantle-v2</u>


**Version History**


<u><mark>Version</mark></u> <u><mark>Date</mark></u> <u><mark>Description</mark></u>
<u>1.0</u> <u>October 26, 2026</u> <u>First release</u>


**Signature**


Digitally signed by: BlockSec (https://blocksec.com)

SHA1 digest of public key: BAB106D3708BC6DE0963CE05E9478C24B326AE1C

Date: 2026-10-29 04:41:03+0000


**About** **BlockSec** [BlockSec](https://www.blocksec.com) focuses on the security of the blockchain ecosystem and collaborates with leading DeFi projects to secure their products. BlockSec is founded by topnotch security researchers and experienced experts from both academia and industry. They
have published multiple blockchain security papers in prestigious conferences, reported several zero-day attacks of DeFi applications, and successfully protected digital assets that are
worth more than 14 million dollars by blocking multiple attacks. [They can be reached at Email,](mailto:contact@blocksec.com)
[Twitter and Medium.](https://twitter.com/BlockSecTeam)


### **Chapter 1 Introduction**

##### **1.1 About the Audit Target**

<u><mark>Information</mark></u> <u><mark>Description</mark></u>
<u>Type</u> <u>Smart Contract</u>
<u>Language</u> <u>Solidity</u>
<u>Approach</u> <u>Semi-automatic and manual verification</u>


The audit target (hereinafter referred to as the Target) of this audit is the code repository <sup>1</sup> of
mantle-v2 of Mantle.

This upgrade aligns the `CrossDomainMessenger` gas budgets with the gas costs introduced
in the Glamsterdam hard fork. The finalization reserve and the pre-call check buffer each rise
to 150,000, and a new overhead of 185,000 gas is introduced to cover cold calls that create the recipient account and is folded into both `baseGas` and the `hasMinGas` reservation. All
three `relayMessage()` implementations copy `_message` to memory at function entry rather than
at the call site, so every budget is measured after the copy while the ABI, message hashes, and
storage layout remain unchanged.

Note this audit only focuses on the codes located in the following directories/files.

packages/contracts-bedrock/src/universal/CrossDomainMessenger.sol
packages/contracts-bedrock/src/L1/L1CrossDomainMessenger.sol
packages/contracts-bedrock/src/L2/L2CrossDomainMessenger.sol
Other files are not within the scope of the audit. Additionally, all dependencies of the Target are considered reliable in terms of both functionality and security, and are therefore not
included in the audit scope.

The auditing process is iterative. Specifically, we would audit the commits that fix the discovered issues. If there are new issues, we will continue this process. The commit SHA values
during the audit are shown in the following table. Our audit report is responsible for the code in
the initial version ( `Version` `1` ), as well as new code (in the following versions) to fix issues in the
audit report. Code prior to and including the baseline version ( `Version` `0` ), where applicable, is
outside the scope of this audit and assumes to be reliable and secure.


<u><mark>Project</mark></u> <u><mark>Version</mark></u> <u><mark>Commit Hash</mark></u>



mantle-v2

##### **1.2 Disclaimer**


```
Version 0 2a3541c9ef0a641bb853e561e15135afb38aa2e3
Version 1 8df5df7b871e2a3b8f297221cb860852f343893e
Version 2 d34de734101af0b4252ddb77987267586c7f8352

```


This audit report does not constitute investment advice or a personal recommendation.
It does not consider, and should not be interpreted as considering or having any bearing on,


1 `[https://github.com/mantle-xyz/mantle-v2](https://github.com/mantle-xyz/mantle-v2)`


the potential economics of a token, token sale or any other product, service or other asset.
Any entity should not rely on this report in any way, including for the purpose of making any
decisions to buy or sell any token, product, service or other asset.

This audit report is not an endorsement of any particular project or team, and the report does not guarantee the security of any particular project. This audit does not give any
warranties on discovering all security issues of the Target, i.e., the evaluation result does not
guarantee the nonexistence of any further findings of security issues. As one audit cannot be
considered comprehensive, we always recommend proceeding with independent audits and a
public bug bounty program to ensure the security of the Target.

The scope of this audit is limited to the code mentioned in Section 1.1. Unless explicitly
specified, the security of the language itself (e.g., the solidity language), the underlying compiling toolchain and the computing infrastructure are out of the scope.

##### **1.3 Procedure of Auditing**


We perform the audit according to the following procedure.

 - **Vulnerability** **Detection** We first scan the Target with automatic code analyzers, and
then manually verify (reject or confirm) the issues reported by them.

 - **Semantic** **Analysis** We study the business logic of the Target and conduct further investigation on the possible vulnerabilities using an automatic fuzzing tool (developed by
our research team). We also manually analyze possible attack scenarios with independent
auditors to cross-check the result.

 - **Recommendation** We provide some useful advice to developers from the perspective
of good programming practice, including gas optimization, code style, and etc.
We show the main concrete checkpoints in the following.


**1.3.1** **Security Issues**


_∗_ Access control
_∗_ Permission management
_∗_ Whitelist and blacklist mechanisms
_∗_ Initialization consistency
_∗_ Improper use of the proxy system
_∗_ Reentrancy
_∗_ Denial of Service DoS
_∗_ Untrusted external call and control flow
_∗_ Exception handling
_∗_ Data handling and flow
_∗_ Events operation
_∗_ Error-prone randomness
_∗_ Oracle security
_∗_ Business logic correctness
_∗_ Semantic and functional consistency


2


_∗_ Emergency mechanism
_∗_ Economic and incentive impact


**1.3.2** **Additional Recommendation**


_∗_ Gas optimization
_∗_ Code quality and style

**Note** _The previous checkpoints are the main ones._ _We may use more checkpoints during the_
_auditing process according to the functionality of the project._

##### **1.4 Security Model**


To evaluate the risk, we follow the standards or suggestions that are widely adopted by both
industry and academy, including OWASP Risk Rating Methodology <sup>2</sup> and Common Weakness
Enumeration <sup>3</sup> . The overall _severity_ of the risk is determined by _likelihood_ and _impact_ . Specifically, likelihood is used to estimate how likely a particular vulnerability can be uncovered and
exploited by an attacker, while impact is used to measure the consequences of a successful
exploit.

In this report, both likelihood and impact are categorized into two ratings, i.e., _high_ and _low_
respectively, and their combinations are shown in Table 1.1.


**Table 1.1:** Vulnerability Severity Classification


_High_ High Medium


_Low_ Medium Low


_High_ _Low_

**Likelihood**


Accordingly, the severity measured in this report are classified into three categories: **High**,
**Medium**, **Low** . For the sake of completeness, **Undetermined** is also used to cover circumstances when the risk cannot be well determined.

Furthermore, the status of a discovered item will fall into one of the following five categories:

   - **Undetermined** No response yet.

   - **Acknowledged** The item has been received by the client, but not confirmed yet.

   - **Confirmed** The item has been recognized by the client, but not fixed yet.

   - **Partially Fixed** The item has been confirmed and partially fixed by the client.

   - **Fixed** The item has been confirmed and fixed by the client.


[2https://owasp.org/www-community/OWASP_Risk_Rating_Methodology](https://owasp.org/www-community/OWASP_Risk_Rating_Methodology)

[3https://cwe.mitre.org/](https://cwe.mitre.org/)


3


### **Chapter 2 Findings**

In total, we found **one** potential security issue. Besides, we have **two** notes.

 - Low Risk: 1

 - Note: 2


<u><mark>ID</mark></u> <u><mark>Severity</mark></u> <u><mark>Description</mark></u> <u><mark>Category</mark></u> <u><mark>Status</mark></u>

<u>Lack</u> <u>of</u> <u>upper</u> <u>bound</u> <u>on</u> <u>the</u> <u>withdrawal</u>
1 Low Security Issue Fixed
<u>gas limit</u>

<u>Excess gas limit when the upgrade is de-</u>
2  - Note  <u>ployed before the Glamsterdam migration</u>

<u>3</u> <u>-</u> <u>Assumptions of gas budgets</u> <u>Note</u> <u>-</u>


The details are provided in the following sections.

##### **2.1 Security Issue**


**2.1.1** **Lack of upper bound on the withdrawal gas limit**


**Severity** Low

**Status** Fixed in `Version` `2`

**Introduced by** `Version` `0`

**Description** In the contract `L2CrossDomainMessenger`, the function `sendMessage()` passes a
user-controlled `_minGasLimit` to function `baseGas()` to calculate the gas limit of the L2-toL1 withdrawal. However, it does not enforce an upper bound to ensure this gas limit can be
satisfied within the execution gas available during L1 finalization.

Glamsterdam caps execution gas at 2 <sup>24</sup> 16,777,216gas. Because the function `Optimism-`
`Portal.finalizeWithdrawalTransaction()` is executed through the proxy’s `DELEGATECALL`, EIP
150 withholds one sixty-fourth of the available gas. The function can therefore receive at most
16,777,216 * 63 / 64 = 16,515,072gas, before counting intrinsic gas and all proxy execution
costs.

For an empty payload and `_minGasLimit` `=` `15,300,000`, function `baseGas()` produces a gas
limit of 16,268,657. Accounting for EIP150’s forwarding rule and the additional 40,000 gas
reserved by function `SafeCall.callWithMinGas()`, the required gas is _⌈_ 16 _,_ 268 _,_ 657 _∗_ 64 _/_ 63 _⌉_ +
40,000 = 16,566,890. This exceeds the maximum gas available to the function `finalizeWithdra-`
`walTransaction()`, resulting in a revert on every finalization attempt.


109 **<mark>`function`</mark>** <mark>`sendMessage(`</mark> **<mark>`address`</mark>** <mark>`_target,`</mark> **<mark>`bytes`</mark>** <mark>`calldata`</mark> <mark>`_message,`</mark> **<mark>`uint32`</mark>** <mark>`_minGasLimit)`</mark> **<mark>`external`</mark>**
```
     payable override {
```

110 **<mark>`require`</mark>** <mark>`(_target`</mark> <mark>`!=`</mark> **<mark>`tx`</mark>** <mark>`.`</mark> **<mark>`origin`</mark>** <mark>`||`</mark> **<mark>`msg`</mark>** <mark>`.`</mark> **<mark>`value`</mark>** <mark>`==`</mark> <mark>`0,`</mark> <mark>`"once`</mark> <mark>`target`</mark> <mark>`is`</mark> <mark>`an`</mark> <mark>`EOA,`</mark> <mark>`msg.value`</mark> <mark>`must`</mark> <mark>`be`</mark>
```
       zero");
```

111 **<mark>`require`</mark>** <mark>`(_target`</mark> <mark>`!=`</mark> <mark>`L1_MNT_ADDRESS,`</mark> <mark>`"target`</mark> <mark>`must`</mark> <mark>`not`</mark> <mark>`be`</mark> <mark>`MNT`</mark> <mark>`address`</mark> <mark>`on`</mark> <mark>`L1");`</mark>

112

113 <mark>`//`</mark> <mark>`Triggers`</mark> <mark>`a`</mark> <mark>`message`</mark> <mark>`to`</mark> <mark>`the`</mark> <mark>`other`</mark> <mark>`messenger.`</mark> <mark>`Note`</mark> <mark>`that`</mark> <mark>`the`</mark> <mark>`amount`</mark> <mark>`of`</mark> <mark>`gas`</mark> <mark>`provided`</mark> <mark>`to`</mark> <mark>`the`</mark>

114 <mark>`//`</mark> <mark>`message`</mark> <mark>`is`</mark> <mark>`the`</mark> <mark>`amount`</mark> <mark>`of`</mark> <mark>`gas`</mark> <mark>`requested`</mark> <mark>`by`</mark> <mark>`the`</mark> <mark>`user`</mark> <mark>`PLUS`</mark> <mark>`the`</mark> <mark>`base`</mark> <mark>`gas`</mark> <mark>`value.`</mark> <mark>`We`</mark> <mark>`want`</mark> <mark>`to`</mark>

115 <mark>`//`</mark> <mark>`guarantee`</mark> <mark>`the`</mark> <mark>`property`</mark> <mark>`that`</mark> <mark>`the`</mark> <mark>`call`</mark> <mark>`to`</mark> <mark>`the`</mark> <mark>`target`</mark> <mark>`contract`</mark> <mark>`will`</mark> <mark>`always`</mark> <mark>`have`</mark> <mark>`at`</mark> <mark>`least`</mark>


116 <mark>`//`</mark> <mark>`the`</mark> <mark>`minimum`</mark> <mark>`gas`</mark> <mark>`limit`</mark> <mark>`specified`</mark> <mark>`by`</mark> <mark>`the`</mark> <mark>`user.`</mark>

117 <mark>`_sendMessage(`</mark>

118 <mark>`0,`</mark>

119 <mark>`OTHER_MESSENGER,`</mark>

120 <mark>`baseGas(_message,`</mark> <mark>`_minGasLimit),`</mark>

121 <mark>`abi.encodeWithSelector(`</mark>

122 <mark>`L1CrossDomainMessenger.relayMessage.selector,`</mark>

123 <mark>`messageNonce(),`</mark>

124 **<mark>`msg`</mark>** <mark>`.`</mark> **<mark>`sender`</mark>** <mark>`,`</mark>

125 <mark>`_target,`</mark>

126 **<mark>`msg`</mark>** <mark>`.`</mark> **<mark>`value`</mark>** <mark>`,`</mark>

127 <mark>`0,`</mark>

128 <mark>`_minGasLimit,`</mark>

129 <mark>`_message`</mark>

130 <mark>`)`</mark>

131 <mark>`);`</mark>

132

133 **<mark>`emit`</mark>** <mark>`SentMessage(_target,`</mark> **<mark>`msg`</mark>** <mark>`.`</mark> **<mark>`sender`</mark>** <mark>`,`</mark> <mark>`_message,`</mark> <mark>`messageNonce(),`</mark> <mark>`_minGasLimit);`</mark>

134 **<mark>`emit`</mark>** <mark>`SentMessageExtension1(`</mark> **<mark>`msg`</mark>** <mark>`.`</mark> **<mark>`sender`</mark>** <mark>`,`</mark> **<mark>`msg`</mark>** <mark>`.`</mark> **<mark>`value`</mark>** <mark>`,`</mark> <mark>`0);`</mark>

135

136 <mark>`unchecked`</mark> <mark>`{`</mark>

137 <mark>`++msgNonce;`</mark>

138 <mark>`}`</mark>

139 <mark>`}`</mark>


**Listing 2.1:** packages/contracts-bedrock/src/L2/L2CrossDomainMessenger.sol


116 **<mark>`function`</mark>** <mark>`callWithMinGas(`</mark>

117 **<mark>`address`</mark>** <mark>`_target,`</mark>

118 **<mark>`uint256`</mark>** <mark>`_minGas,`</mark>

119 **<mark>`uint256`</mark>** <mark>`_value,`</mark>

120 **<mark>`bytes`</mark>** **<mark>`memory`</mark>** <mark>`_calldata`</mark>

121 <mark>`)`</mark>

122 **<mark>`internal`</mark>**

123 **<mark>`returns`</mark>** <mark>`(`</mark> **<mark>`bool`</mark>** <mark>`)`</mark>

124 <mark>`{`</mark>

125 **<mark>`bool`</mark>** <mark>`_success;`</mark>

126 **<mark>`bool`</mark>** <mark>`_hasMinGas`</mark> <mark>`=`</mark> <mark>`hasMinGas(_minGas,`</mark> <mark>`0);`</mark>

127 **<mark>`assembly`</mark>** <mark>`{`</mark>

128 <mark>`//`</mark> <mark>`Assertion:`</mark> <mark>`gasleft()`</mark> <mark>`>=`</mark> <mark>`(_minGas`</mark> <mark>`*`</mark> <mark>`64)`</mark> <mark>`/`</mark> <mark>`63`</mark> <mark>`+`</mark> <mark>`40_000`</mark>

129 **<mark>`if`</mark>** <mark>`iszero(_hasMinGas)`</mark> <mark>`{`</mark>

130 <mark>`//`</mark> <mark>`Store`</mark> <mark>`the`</mark> <mark>`"Error(string)"`</mark> <mark>`selector`</mark> <mark>`in`</mark> <mark>`scratch`</mark> <mark>`space.`</mark>

131 <mark>`mstore(0,`</mark> <mark>`0x08c379a0)`</mark>

132 <mark>`//`</mark> <mark>`Store`</mark> <mark>`the`</mark> <mark>`pointer`</mark> <mark>`to`</mark> <mark>`the`</mark> <mark>`string`</mark> <mark>`length`</mark> <mark>`in`</mark> <mark>`scratch`</mark> <mark>`space.`</mark>

133 <mark>`mstore(32,`</mark> <mark>`32)`</mark>

134 <mark>`//`</mark> <mark>`Store`</mark> <mark>`the`</mark> <mark>`string.`</mark>

135 <mark>`//`</mark>

136 <mark>`//`</mark> <mark>`SAFETY:`</mark>

137 <mark>`//`</mark> <mark>`-`</mark> <mark>`We`</mark> <mark>`pad`</mark> <mark>`the`</mark> <mark>`beginning`</mark> <mark>`of`</mark> <mark>`the`</mark> <mark>`string`</mark> <mark>`with`</mark> <mark>`two`</mark> <mark>`zero`</mark> <mark>`bytes`</mark> <mark>`as`</mark> <mark>`well`</mark> <mark>`as`</mark> <mark>`the`</mark>

138 <mark>`//`</mark> <mark>`length`</mark> <mark>`(24)`</mark> <mark>`to`</mark> <mark>`ensure`</mark> <mark>`that`</mark> <mark>`we`</mark> <mark>`override`</mark> <mark>`the`</mark> <mark>`free`</mark> <mark>`memory`</mark> <mark>`pointer`</mark> <mark>`at`</mark> <mark>`offset`</mark>

139 <mark>`//`</mark> <mark>`0x40.`</mark> <mark>`This`</mark> <mark>`is`</mark> <mark>`necessary`</mark> <mark>`because`</mark> <mark>`the`</mark> <mark>`free`</mark> <mark>`memory`</mark> <mark>`pointer`</mark> <mark>`is`</mark> <mark>`likely`</mark> <mark>`to`</mark>

140 <mark>`//`</mark> <mark>`be`</mark> <mark>`greater`</mark> <mark>`than`</mark> <mark>`1`</mark> <mark>`byte`</mark> <mark>`when`</mark> <mark>`this`</mark> <mark>`function`</mark> <mark>`is`</mark> <mark>`called,`</mark> <mark>`but`</mark> <mark>`it`</mark> <mark>`is`</mark> <mark>`incredibly`</mark>

141 <mark>`//`</mark> <mark>`unlikely`</mark> <mark>`that`</mark> <mark>`it`</mark> <mark>`will`</mark> <mark>`be`</mark> <mark>`greater`</mark> <mark>`than`</mark> <mark>`3`</mark> <mark>`bytes.`</mark> <mark>`As`</mark> <mark>`for`</mark> <mark>`the`</mark> <mark>`data`</mark> <mark>`within`</mark>


5


142 <mark>`//`</mark> <mark>`0x60,`</mark> <mark>`it`</mark> <mark>`is`</mark> <mark>`ensured`</mark> <mark>`that`</mark> <mark>`it`</mark> <mark>`is`</mark> <mark>`0`</mark> <mark>`due`</mark> <mark>`to`</mark> <mark>`0x60`</mark> <mark>`being`</mark> <mark>`the`</mark> <mark>`zero`</mark> <mark>`offset.`</mark>

143 <mark>`//`</mark> <mark>`-`</mark> <mark>`It's`</mark> <mark>`fine`</mark> <mark>`to`</mark> <mark>`clobber`</mark> <mark>`the`</mark> <mark>`free`</mark> <mark>`memory`</mark> <mark>`pointer,`</mark> <mark>`we're`</mark> <mark>`reverting.`</mark>

144 <mark>`mstore(88,`</mark> <mark>`0x0000185361666543616c6c3a204e6f7420656e6f75676820676173)`</mark>

145

146 <mark>`//`</mark> <mark>`Revert`</mark> <mark>`with`</mark> <mark>`'Error("SafeCall:`</mark> <mark>`Not`</mark> <mark>`enough`</mark> <mark>`gas")'`</mark>

147 **<mark>`revert`</mark>** <mark>`(28,`</mark> <mark>`100)`</mark>

148 <mark>`}`</mark>

149

150 <mark>`//`</mark> <mark>`The`</mark> <mark>`call`</mark> <mark>`will`</mark> <mark>`be`</mark> <mark>`supplied`</mark> <mark>`at`</mark> <mark>`least`</mark> <mark>`((_minGas`</mark> <mark>`*`</mark> <mark>`64)`</mark> <mark>`/`</mark> <mark>`63)`</mark> <mark>`gas`</mark> <mark>`due`</mark> <mark>`to`</mark> <mark>`the`</mark>

151 <mark>`//`</mark> <mark>`above`</mark> <mark>`assertion.`</mark> <mark>`This`</mark> <mark>`ensures`</mark> <mark>`that,`</mark> <mark>`in`</mark> <mark>`all`</mark> <mark>`circumstances`</mark> <mark>`(except`</mark> <mark>`for`</mark> <mark>`when`</mark> <mark>`the`</mark>

152 <mark>`//`</mark> <mark>``_minGas``</mark> <mark>`does`</mark> <mark>`not`</mark> <mark>`account`</mark> <mark>`for`</mark> <mark>`the`</mark> <mark>``memory_expansion_cost``</mark> <mark>`and`</mark> <mark>``code_execution_cost``</mark>

153 <mark>`//`</mark> <mark>`factors`</mark> <mark>`of`</mark> <mark>`the`</mark> <mark>`dynamic`</mark> <mark>`cost`</mark> <mark>`of`</mark> <mark>`the`</mark> <mark>``CALL``</mark> <mark>`opcode),`</mark> <mark>`the`</mark> <mark>`call`</mark> <mark>`will`</mark> <mark>`receive`</mark> <mark>`at`</mark> <mark>`least`</mark>

154 <mark>`//`</mark> <mark>`the`</mark> <mark>`minimum`</mark> <mark>`amount`</mark> <mark>`of`</mark> <mark>`gas`</mark> <mark>`specified.`</mark>

155 <mark>`_success`</mark> <mark>`:=`</mark>

156 **<mark>`call`</mark>** <mark>`(`</mark>

157 **<mark>`gas`</mark>** <mark>`(),`</mark> <mark>`//`</mark> <mark>`gas`</mark>

158 <mark>`_target,`</mark> <mark>`//`</mark> <mark>`recipient`</mark>

159 <mark>`_value,`</mark> <mark>`//`</mark> <mark>`ether`</mark> <mark>`value`</mark>

160 <mark>`add(_calldata,`</mark> <mark>`32),`</mark> <mark>`//`</mark> <mark>`inloc`</mark>

161 <mark>`mload(_calldata),`</mark> <mark>`//`</mark> <mark>`inlen`</mark>

162 <mark>`0x00,`</mark> <mark>`//`</mark> <mark>`outloc`</mark>

163 <mark>`0x00`</mark> <mark>`//`</mark> <mark>`outlen`</mark>

164 <mark>`)`</mark>

165 <mark>`}`</mark>

166 **<mark>`return`</mark>** <mark>`_success;`</mark>

167 <mark>`}`</mark>


**Listing 2.2:** packages/contracts-bedrock/src/libraries/SafeCall.sol


100 **<mark>`function`</mark>** <mark>`hasMinGas(`</mark> **<mark>`uint256`</mark>** <mark>`_minGas,`</mark> **<mark>`uint256`</mark>** <mark>`_reservedGas)`</mark> **<mark>`internal`</mark>** **<mark>`view`</mark>** **<mark>`returns`</mark>** <mark>`(`</mark> **<mark>`bool`</mark>** <mark>`)`</mark> <mark>`{`</mark>

101 **<mark>`bool`</mark>** <mark>`_hasMinGas;`</mark>

102 **<mark>`assembly`</mark>** <mark>`{`</mark>

103 <mark>`//`</mark> <mark>`Equation:`</mark> <mark>`gas`</mark> <mark>`×`</mark> <mark>`63`</mark> <mark>`￿minGas`</mark> <mark>`×`</mark> <mark>`64`</mark> <mark>`+`</mark> <mark>`63(40_000`</mark> <mark>`+`</mark> <mark>`reservedGas)`</mark>

104 <mark>`_hasMinGas`</mark> <mark>`:=`</mark> <mark>`iszero(lt(mul(`</mark> **<mark>`gas`</mark>** <mark>`(),`</mark> <mark>`63),`</mark> <mark>`add(mul(_minGas,`</mark> <mark>`64),`</mark> <mark>`mul(add(40000,`</mark> <mark>`_reservedGas)`</mark>
```
        , 63))))
```

105 <mark>`}`</mark>

106 **<mark>`return`</mark>** <mark>`_hasMinGas;`</mark>

107 <mark>`}`</mark>


**Listing 2.3:** packages/contracts-bedrock/src/libraries/SafeCall.sol


**Impact** An affected L2-to-L1 withdrawal cannot be finalized, leaving its associated assets
stranded.

**Suggestion** Reject withdrawals in function `sendMessage()` when the complete destinationside gas requirement exceeds a bound.

**Feedback from the project** The project resolved this issue in PR #408 <sup>1</sup> . The fix adds checks
to the function `L2CrossDomainMessenger._sendMessage()`, limiting the withdrawal gas limit and
estimated L1 calldata gas cost to 15,000,000 gas, and the encoded relay data to 90,000 bytes.
These limits accommodate L1 finalization costs and transaction-size constraints, assuming


1 `[https://github.com/mantle-xyz/mantle-v2/pull/408](https://github.com/mantle-xyz/mantle-v2/pull/408)`


6


direct EOA type-2 transactions with empty access lists. The checks cover both `sendMessage()`
overloads and bridge calls, and direct calls to contract `L2ToL1MessagePasser` remain outside this
change.

##### **2.2 Note**


**2.2.1** **Excess gas limit when the upgrade is deployed before the Glamsterdam**
**migration**


**Introduced by** `Version` `1`

**Description** The upgrade raises both `baseGas` and the gas reservation passed to the function
`hasMinGas()` . These budgets are calibrated to the Glamsterdam gas schedule, which assigns
higher costs to account creation and state growth than the schedule in effect before the migration.

If the upgrade is deployed before Glamsterdam activates, every relay executes against the
older schedule while carrying oversized budgets. As a result, the `baseGas` quoted for each new
cross-domain message is higher than the pre-upgrade value, and the function `hasMinGas()`
demands the same additional amount. The condition is temporary and carries no security impact. However, users or relayers may need to provide a higher gas limit for finalization transactions. The project should therefore treat the upgrade and the Glamsterdam migration as a
paired rollout.

**Feedback from the project** The project plans to complete the contract upgrade shortly before
the L1 upgrade is activated, and will also inform users through its official documentation that
the upgrade may increase transaction costs.


**2.2.2** **Assumptions of gas budgets**


**Introduced by** `Version` `1`

**Description** In contract `CrossDomainMessenger`, constants `RELAY_RESERVED_GAS`, `RELAY_GAS_CH-`
`ECK_BUFFER`, and `RELAY_NEW_ACCOUNT_OVERHEAD` define gas budgets for different execution stages
of function `relayMessage()` . Each budget should be estimated independently based on the applicable gas schedule and the execution costs of its corresponding stage. The project should
validate each budget against actual gas consumption on both L1 and L2, accounting for their
respective gas schedules and execution paths, and maintain sufficient margins as either layer’s
gas costs change.

**Feedback** **from** **the** **project** The project confirmed that it assessed each budget separately
under the updated gas schedule. `RELAY_RESERVED_GAS` is set to 150,000 gas for post-call finalization, leaving a margin of approximately 36,000 gas in the measured proxy-token scenario
when state-gas returns are excluded. `RELAY_GAS_CHECK_BUFFER` is set to 150,000 gas for the
operations between the gas check and the target call, leaving a margin of approximately 14,000
gas in the measured cold-access scenario. `RELAY_NEW_ACCOUNT_OVERHEAD` adds 185,000 gas to
the existing 40,000 gas call budget, providing 225,000 gas against an estimated maximum dynamic call cost of 197,900 gas.


7


