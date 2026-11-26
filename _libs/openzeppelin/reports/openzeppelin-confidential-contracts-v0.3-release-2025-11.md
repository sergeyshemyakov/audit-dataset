### | security

# **Zama** **Confidential** **Contracts 0.3.0** **Release Audit**

#### **November 25, 2025**


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  3


Scope ____________________________________________________________________________  4


System Overview __________________________________________________________________  5


Trust Assumptions and Privileged Roles ______________________________________________  6

Privileged Roles 6


Medium Severity ___________________________________________________________________  7

M-01 Agent Role Lacks Allowance in the ERC7984Rwa Contract 7


Low Severity ______________________________________________________________________  7

L-01 tryDecrease Returns (true, uninitialized) when oldValue is uninitialized and delta Is Initialized Zero 7

L-02 Missing Allowance Grant in confidentialAvailable 8


Notes & Additional Information ______________________________________________________  9

N-01 Misleading Function Name of unblockUser 9

N-02 Inconsistency in the Sequence of Allowance Grant and Transfer Operations 9

N-03 Unused Import 10

N-04 Missing Named Parameters in Mapping 10

N-05 Missing Security Contact 10

N-06 Variable Initialized With Default Value 11

N-07 Constants Not Using UPPER_CASE Format 11

N-08 Missing Docstrings 12

N-09 Misleading Docstrings 12

N-10 Misdocumented Revert Error in ERC7984Restricted._checkRestriction 12


Conclusion ______________________________________________________________________ 14


Zama Confidential Contracts 0.3.0 Release Audit − Table of Contents − 2


## **Summary**

**Type** Library


**Timeline** From 2025-10-20
To 2025-10-31


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



0 (0 resolved)


0 (0 resolved)


1 (1 resolved)



**Total Issues** 13 (12 resolved)



**Low Severity Issues** 2 (2 resolved)



**Notes & Additional**
**Information**



10 (9 resolved)



Zama Confidential Contracts 0.3.0 Release Audit − Summary − 3


## **Scope**

[The audit scope covers changes in the OpenZeppelin Confidential Contracts](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/compare/aed3fa1b83d3bd08153b7799a63a86df5b7eda3e..04342a741624d737d84b1b7f3d30df859cee82fe) repository,

specifically the differential (diff) between base commit <u>[aed3fa1](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/aed3fa1b83d3bd08153b7799a63a86df5b7eda3e)</u> (v0.2.0) and head commit

<u>[04342a7](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/04342a7)</u> (release-v0.3). This diff primarily introduces several extension contracts based on the

<mark>`ERC7984`</mark> token contract.


In scope were the following files:

```
contracts/
├── finance/
│  ├── VestingWalletConfidential.sol
│  └── VestingWalletConfidentialFactory.sol
├── interfaces/
│  ├── IERC7984.sol
│  ├── IERC7984Receiver.sol
│  └── IERC7984Rwa.sol
├── token/
│  └── ERC7984/
│    ├── ERC7984.sol
│    ├── extensions/
│    │  ├── ERC7984ERC20Wrapper.sol
│    │  ├── ERC7984Freezable.sol
│    │  ├── ERC7984ObserverAccess.sol
│    │  ├── ERC7984Omnibus.sol
│    │  ├── ERC7984Restricted.sol
│    │  ├── ERC7984Rwa.sol
│    │  └── ERC7984Votes.sol
│    └── utils/
│      └── ERC7984Utils.sol
└── utils/
├── FHESafeMath.sol
└── structs/
└── temporary-Checkpoints.sol

```

After the fix review phase, the contracts were modified with few additional changes. All

resolutions and the final state of the audited codebase mentioned in this report are contained

at the commit <u><mark>`[b55d406](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/b55d406dd21e56cdfc00dd3c4df08da27358e482)`</mark></u> <mark>.</mark>


Zama Confidential Contracts 0.3.0 Release Audit − Scope − 4


## **System Overview**

The updates to OpenZeppelin's Confidential Contracts, designed for use within the Zama

fhEVM environment, primarily introduce ERC-7984 extensions, including <mark>`ERC7984Rwa`</mark> <mark>,</mark>

<mark>`ERC7984Restricted`</mark> <mark>,</mark> <mark>`ERC7984Freezable`</mark> <mark>,</mark> <mark>`ERC7984ObserverAccess`</mark> <mark>,</mark> and

<mark>`ERC7984Omnibus`</mark> <mark>:</mark>















<mark>`ERC7984Restricted`</mark> implements a "blocklist" (which can be inverted to an "allowlist")

for an ERC-7984-compliant confidential token.

<mark>`ERC7984Freezable`</mark> allows for freezing an account's confidential assets up to a

specified confidential amount.

<mark>`ERC7984ObserverAccess`</mark> grants a designated "observer" view access to a user's

confidential balances and transfer amounts.

<mark>`ERC7984Omnibus`</mark> facilitates transfers between "omnibus" accounts using encrypted

sub-account addresses. This conceals account addresses during transfers, at the cost of

requiring external tracking of sub-account balances. It is particularly useful for transfers

between exchanges using ERC-7984 tokens.

<mark>`ERC7984Rwa`</mark> defines a confidential, fungible real-world asset (RWA) token with

pausability, account freezing, blocklisting or allowlisting, and capabilities for "agents" to

mint, burn, or force-transfer assets. These features support token management and

regulatory compliance for RWA issuers. It builds on <mark>`ERC7984Freezable`</mark> and

<mark>`ERC7984Restricted`</mark> <mark>.</mark>



In addition, several existing files related to <mark>`ConfidentialFungibleToken`</mark> were renamed to

align with <mark>`ERC7984`</mark> <mark>,</mark> including <mark>`IConfidentialFungibleToken`</mark> <mark>,</mark>

<mark>`ConfidentialFungibleToken`</mark> <mark>,</mark> and <mark>`ConfidentialFungibleTokenUtils`</mark> <mark>.</mark>


Finally, the <mark>`FHESafeMath`</mark> library was extended with <mark>`tryAdd`</mark> and <mark>`trySub`</mark> functions, which

return a success boolean alongside the result (or 0 on failure).


Zama Confidential Contracts 0.3.0 Release Audit − System Overview − 5


## **Trust Assumptions and** **Privileged Roles**

This section presents all the trust assumptions and privileged roles identified during the audit.


Developers extending or modifying these contracts must adhere to <u>[ACL allowance rules](https://docs.zama.ai/protocol/solidity-guides/v0.7/smart-contract/acl)</u> in the

fhEVM ecosystem. All contracts or EOAs interacting with encrypted handles require explicit

access grants; otherwise, functionality may fail, particularly when overriding logic in ERC7984

extensions.


In <mark>`ERC7984Restricted`</mark> <mark>,</mark> <mark>`transferFrom`</mark> operations that ensure the <mark>`from`</mark> and <mark>`to`</mark>

addresses are not blocked, but do not validate <mark>`msg.sender`</mark> (the operator). As such,

developers should review their compliance requirements and override the logic if necessary.

For reference, <u>[USDT](https://vscode.blockscan.com/ethereum/0xdac17f958d2ee523a2206206994597c13d831ec7)</u> only validates <mark>`from`</mark> <mark>,</mark> while <u>[USDC](https://vscode.blockscan.com/ethereum/0x43506849d7c04f9138d1a2050bbf3a0c054402dd)</u> validates <mark>`from`</mark> <mark>,</mark> <mark>`to`</mark>, and

<mark>`msg.sender`</mark> <mark>.</mark>


The <u><mark>`[discloseEncryptedAmount](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/ERC7984.sol#L198)`</mark></u> function in <mark>`ERC7984`</mark> does not store or verify the

decryption request ID in <u><mark>`[finalizeDiscloseEncryptedAmount](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/ERC7984.sol#L220)`</mark></u> to protect against replay

attacks. As this is a user-initiated disclosure, it poses no direct threat, but off-chain event

watchers must handle potential duplicate or out-of-order <mark>`AmountDisclosed`</mark> events.

### **Privileged Roles**


Throughout the codebase, the following privileged roles were identified:









In <mark>`ERC7984Rwa`</mark> <mark>,</mark> the "agent" role is trusted to responsibly:


  - pause and unpause token balance updates

  - add or remove users from the blocklist or allowlist (per configuration)

  - set confidential frozen amounts for accounts

  - confidentially mint or burn tokens for accounts

  - force-transfer confidential tokens between accounts


The "admin" role can grant or revoke "agent" status.


Zama Confidential Contracts 0.3.0 Release Audit − Trust Assumptions and

Privileged Roles − 6


## **Medium Severity**

### **M-01 Agent Role Lacks Allowance in the** **ERC7984Rwa Contract**

In the <u><mark>`[ERC7984Rwa](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/extensions/ERC7984Rwa.sol)`</mark></u> contract, the agent role can mint, burn, or force the transfer of tokens

between accounts. However, the agent is not granted an allowance for the encrypted amount

of actual minted, burned, or transferred tokens. This prevents the agent from determining

whether the operation has failed, for example, if the <u><mark>`[_mint](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L124)`</mark></u> function returns an encrypted `0` .


Consider granting allowances on the return values of the <mark>`_mint`</mark> <mark>,</mark> <mark>`_burn`</mark> <mark>,</mark> and

<mark>`_forceUpdate`</mark> functions to the agent ( <mark>`msg.sender`</mark> <mark>)</mark> .


**_Update:_** _[Resolved in pull request #242](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/242)_ _[at commit aefa22f.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/aefa22f6359e6cff2bfc25950a6f7a680b019c86)_

## **Low Severity**

### **L-01 tryDecrease Returns (true,** **uninitialized) when oldValue is uninitialized** **and delta Is Initialized Zero**


The <mark>`FHESafeMath`</mark> library contains two pairs of operations: <u><mark>`[tryIncrease/tryDecrease](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/utils/FHESafeMath.sol#L17-L40)`</mark></u>

and <mark>`tryAdd/trySub`</mark> <mark>.</mark> According to the comments, the difference between them is that when

the operation fails, <mark>`tryIncrease/tryDecrease`</mark> will return the original <mark>`oldValue`</mark> value,

while <mark>`tryAdd/trySub`</mark> will return `0` . For example, the <mark>`tryDecrease`</mark> will return <mark>`false,`</mark>

<mark>`uninitialized`</mark> when <mark>`oldValue`</mark> is uninitialized and <mark>`delta`</mark> is `1` .


However, when <mark>`oldValue`</mark> is uninitialized and delta is initialized `0`, <mark>`tryDecrease`</mark> succeeds

and returns an uninitialized result. Besides being unexpected for users, this also brings an

inconsistency for <mark>`tryIncrease/tryDecrease`</mark> <mark>.</mark> Let's say the <mark>`oldValue`</mark> (a) is uninitialized,

and the <mark>`delta`</mark> (b) is 0:








<mark>`tryIncrease`</mark> <mark>:</mark> a + b = <mark>`(true, 0)`</mark>

<mark>`tryDecrease`</mark> <mark>:</mark> a - b = <mark>`(true, uninitialized)`</mark>


Zama Confidential Contracts 0.3.0 Release Audit − Medium Severity − 7


In contrast, the behavior is consistent for <mark>`tryAdd/trySub`</mark> - the results are both <mark>`(true,`</mark>

<mark>`0)`</mark> <mark>.</mark>


Consider changing the logic of these operations so that **only the initialized value (e.g.,** **`0`** **) will**

**be returned when the** **<mark>`success`</mark>** **is true**, which aligns more with the <mark>`FHE`</mark> library (treat

uninitialized as `0` ). Alternatively, consider removing

<mark>`return (FHE.eq(oldValue, delta), oldValue);`</mark> from <mark>`tryDecrease`</mark> <mark>.</mark> So, when

<mark>`oldValue`</mark> is uninitialized:









if <mark>`delta`</mark> is also uninitialized, return <mark>`(true, uninitialized)`</mark>

if <mark>`delta == 0`</mark> <mark>,</mark> return <mark>`(true, 0)`</mark>

if <mark>`delta > 0`</mark> <mark>,</mark> return <mark>`false, uninitialized`</mark>



**_Update:_** _[Resolved in pull request #241](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/241)_ _[at commit 9005e9b. The lib will treat an uninitialized](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/9005e9b6cf4809341705415ec4f9fa45d5aac606)_

_value as 0, and only return an uninitialized value when both parameters are uninitialized._

### **L-02 Missing Allowance Grant in** **`confidentialAvailable`**


The <mark>`ERC7984Rwa`</mark> contract includes a public <u><mark>`[confidentialAvailable](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L181)`</mark></u> function that

accepts an <mark>`address account`</mark> parameter and returns the confidential available (unfrozen)

balance for an account. However, the allowance for the encrypted available balance has not

been granted, which prevents the use of this public function's return value.


If it is intended to leave this responsibility to users, either by overriding the function or using an

access management contract, then consider clearly documenting this aspect. Otherwise,

consider granting the allowance on the available balance to <mark>`account`</mark> <mark>.</mark>


**_Update:_** _[Resolved in pull request #252](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/252)_ _[at commit b4135ca.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/b4135cac142166a3f758369e9faa72b2e8dea290)_


Zama Confidential Contracts 0.3.0 Release Audit − Low Severity − 8


## **Notes & Additional** **Information**

### **N-01 Misleading Function Name of unblockUser**

The <u><mark>`[unblockUser](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L97)`</mark></u> function is documented as "Unblock a user account" and the current

implementation invokes <mark>`_allowUser`</mark> <mark>,</mark> which sets the restriction to

<mark>`Restriction.ALLOWED`</mark> <mark>.</mark> This behavior is appropriate because users can override the

<mark>`isUserAllowed`</mark> method to implement an allowlist rather than relying on the default blocklist

semantics. Nevertheless, the function name <mark>`unblockUser`</mark> is misleading, as it does not reset

the restriction to <mark>`Restriction.DEFAULT`</mark> <mark>.</mark>


Consider changing the function name to <mark>`allowUser`</mark> <mark>.</mark>


**_Update:_** _[Resolved in pull request #244](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/244)_ _[at commit e51154b. The override to allowlist](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/e51154b019cf0f8babdf7205852c3a1d26e22981)_

_documentation is removed in_ _<u>[pull request #245, and](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/245/files)</u>_ _<mark>`UnblockUser`</mark>_ _invokes_ _<mark>`_resetUser`</mark>_ _<mark>.</mark>_

_The team stated:_


_If a user changes the logic of_ _<mark>`isUserAllowed`</mark>_ _<mark>,</mark>_ _then they should also change the logic_

_of_ _<mark>`blockUser`</mark>_ _and_ _<mark>`unblockUser`</mark>_ _<mark>.</mark>_

### **N-02 Inconsistency in the Sequence of Allowance** **Grant and Transfer Operations**


In the <u><mark>`[_confidentialTransferFromOmnibus](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/extensions/ERC7984Omnibus.sol#L163)`</mark></u> function, the allowance grant operations are

invoked before the <mark>`confidentialTransferFrom`</mark> call. However, in the

<u><mark>`[_confidentialTransferFromAndCallOmnibus](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/extensions/ERC7984Omnibus.sol#L184)`</mark></u> function, allowances on <mark>`sender`</mark> and

<mark>`recipient`</mark> are granted after <mark>`confidentialTransferFromAndCall`</mark> returns, i.e., after the

receiver callback finishes. If the callback logic checks these allowances or relies on these

allowances, it could fail or revert.


Consider moving the allowance grant on <mark>`sender`</mark> and <mark>`recipient`</mark> before the

<mark>`confidentialTransferFromAndCall`</mark> call in the

<mark>`_confidentialTransferFromAndCallOmnibus`</mark> function.


**_Update:_** _[Resolved in pull request #250](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/250)_ _[at commit 6d3c525.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/6d3c52588abb8923f788198731aadc04886b247b)_


Zama Confidential Contracts 0.3.0 Release Audit − Notes & Additional

Information − 9


### **N-03 Unused Import**

The import <u><mark>`[import {FHESafeMath} from "./../../../utils/FHESafeMath.sol";](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L14)`</mark></u>

in <mark>`ERC7984Rwa.sol`</mark> is unused and can be removed.


Consider removing unused imports to improve the overall clarity and maintainability of the

codebase.


**_Update:_** _[Resolved in pull request #243](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/243)_ _[at commit c911648.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/c9116480726aab21ee4ce73e4ee6b62cae5e7c84)_

### **N-04 Missing Named Parameters in Mapping**


[Since Solidity 0.8.18, mappings can include named parameters to provide more clarity about](https://github.com/ethereum/solidity/releases/tag/v0.8.18)

their purpose. Named parameters allow mappings to be declared in the form

<mark>`mapping(KeyType KeyName? => ValueType ValueName?)`</mark> <mark>.</mark> This feature enhances

code readability and maintainability.


In the <u><mark>`[_observers](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984ObserverAccess.sol#L14)`</mark></u> state variable of the <mark>`ERC7984ObserverAccess`</mark> contract, the mapping

does not have any named parameters.


Consider adding named parameters to mappings in order to improve the readability and

maintainability of the codebase.


**_Update:_** _[Resolved in pull request #251](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/251)_ _[at commit 4cfe803.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/4cfe803b874587c4ad4d11dde7f488609599279d)_

### **N-05 Missing Security Contact**


Providing a specific security contact (such as an email address or ENS name) within a smart

contract significantly simplifies the process for individuals to communicate if they identify a

vulnerability in the code. This practice is quite beneficial as it permits the code owners to

dictate the communication channel for vulnerability disclosure, eliminating the risk of

miscommunication or failure to report due to a lack of knowledge on how to do so. In addition,

if the contract incorporates third-party libraries and a bug surfaces in those, it becomes easier

for their maintainers to contact the appropriate person about the problem and provide

mitigation instructions.


Throughout the codebase, multiple instances of contracts not having a security contact were

identified:


   - The <u><mark>`[VestingWalletConfidential](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/finance/VestingWalletConfidential.sol)`</mark></u> <u>abstract contract</u>


Zama Confidential Contracts 0.3.0 Release Audit − Notes & Additional

Information − 10


The <u><mark>`[VestingWalletConfidentialFactory](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/finance/VestingWalletConfidentialFactory.sol)`</mark></u> <u>abstract contract</u>

The <u><mark>`[ERC7984](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/ERC7984.sol)`</mark></u> <u>[abstract contract](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/ERC7984.sol)</u>

The <u><mark>`[ERC7984ERC20Wrapper](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol)`</mark></u> <u>abstract contract</u>

The <u><mark>`[ERC7984Freezable](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984Freezable.sol)`</mark></u> <u>abstract contract</u>

The <u><mark>`[ERC7984ObserverAccess](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984ObserverAccess.sol)`</mark></u> <u>abstract contract</u>

The <u><mark>`[ERC7984Omnibus](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984Omnibus.sol)`</mark></u> <u>abstract contract</u>

The <u><mark>`[ERC7984Restricted](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984Restricted.sol)`</mark></u> <u>abstract contract</u>

The <u><mark>`[ERC7984Rwa](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984Rwa.sol)`</mark></u> <u>[abstract contract](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984Rwa.sol)</u>

The <u><mark>`[ERC7984Votes](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984Votes.sol)`</mark></u> <u>abstract contract</u>

The <u><mark>`[ERC7984Utils](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/utils/ERC7984Utils.sol)`</mark></u> <u>library</u>

The <u><mark>`[FHESafeMath](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/utils/FHESafeMath.sol)`</mark></u> <u>library</u>



Consider adding a NatSpec comment containing a security contact above each contract

definition. Using the <mark>`@custom:security-contact`</mark> convention is recommended as it has

[been adopted by the OpenZeppelin Wizard](https://wizard.openzeppelin.com/) [and the ethereum-lists.](https://github.com/ethereum-lists/contracts#tracking-new-deployments)


**_Update:_** _Resolved. The team lists a specific_ _<u><mark>`[SECURITY.md](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/60e815a49fb694854dfb966584f439e941fa51bb/SECURITY.md?plain=1#L1)`</mark></u>_ _file under the repository, which_

_contains comprehensive security information, including the security contact._

### **N-06 Variable Initialized With Default Value**


In <mark>`VestingWalletConfidentialFactory.sol`</mark> <mark>,</mark> the <u>`[i](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/finance/VestingWalletConfidentialFactory.sol#L51)`</u> <u>[variable](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/finance/VestingWalletConfidentialFactory.sol#L51)</u> is initialized with the

default value `0` .


To avoid wasting gas, consider not initializing variables with their default values.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_This follows the pattern defined in other OpenZeppelin repos. The optimizer will ensure_

_that excess gas is not used here._

### **N-07 Constants Not Using UPPER_CASE Format**


The <u><mark>`[VestingWalletStorageLocation](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/finance/VestingWalletConfidential.sol#L38-L39)`</mark></u> <mark>,</mark> <u><mark>`[VestingWalletCliffStorageLocation](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/finance/VestingWalletCliffConfidential.sol#L20)`</mark></u> <mark>,</mark> and

<u><mark>`[ERC7821WithExecutorStorageLocation](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/finance/ERC7821WithExecutor.sol#L19C30-L19C64)`</mark></u> constants are not declared using the

<mark>`UPPER_CASE`</mark> format.


According to the <u>[Solidity Style Guide, constants should be named with all capital letters with](https://docs.soliditylang.org/en/latest/style-guide.html#constants)</u>

underscores separating words. For better readability, consider following this convention.


Zama Confidential Contracts 0.3.0 Release Audit − Notes & Additional

Information − 11


**_Update:_** _[Resolved in pull request #247](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/247)_ _[at commit cfeba31.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/cfeba316604a581c5ee4cd54971a0f782a247330)_

### **N-08 Missing Docstrings**


Within <mark>`ERC7984Rwa.sol`</mark> <mark>,</mark> in the public <u><mark>`[AGENT_ROLE](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L32)`</mark></u> <u>state variable, the docstring is missing.</u>


Consider thoroughly documenting all states that are part of the contract's public API.


**_Update:_** _[Resolved in pull request #249](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/249)_ _[at commit af998d7.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/af998d79553623e191bd5d59020ab8957d794bdd)_

### **N-09 Misleading Docstrings**


Within the <u><mark>`[ERC7984Rwa](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/extensions/ERC7984Rwa.sol)`</mark></u> <u>contract, multiple instances of misleading docstrings were identified:</u>









The docstrings for the two versions of the <mark>`setConfidentialFrozen`</mark> function appear

to be reversed.

The comments above the <u><mark>`[forceConfidentialTransferFrom](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L154)`</mark></u> public function merely

state that the transfer is forced by skipping compliance checks. However, the checks on

frozen assets and the recipient are preserved.



[Consider swapping the docstrings in line 100](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L100) [and line 109, and updating the](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L109)

<mark>`forceConfidentialTransferFrom`</mark> function comment to clarify which compliance check

is skipped.


**_Update:_** _[Resolved in pull request #249](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/249)_ _[at commit af998d7](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/af998d79553623e191bd5d59020ab8957d794bdd)_ _[and pull request #255](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/255)_ _at commit_

_<u>[19dd8e0.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/255/commits/19dd8e01f3a6fd238a3feb4a5c64033fe123783b)</u>_

### **N-10 Misdocumented Revert Error in** **`ERC7984Restricted._checkRestriction`**


The <mark>`ERC7984Restricted`</mark> extension enforces account-level transfer restrictions via

<mark>`_checkRestriction`</mark> <mark>.</mark> Within <u><mark>`[ERC7984Restricted.sol](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/04342a741624d737d84b1b7f3d30df859cee82fe/./contracts/token/ERC7984/extensions/ERC7984Restricted.sol#L94)`</mark></u> <u><mark>,</mark></u> <u>in line 94, the NatSpec for</u>

<mark>`_checkRestriction`</mark> states “Reverts with {ERC20Restricted}”, while the contract defines

and uses the custom error <mark>`UserRestricted(address)`</mark> for restriction violations. No symbol

named <mark>`ERC20Restricted`</mark> exists in the codebase. This error in the NatSpec can cause off
chain or integration code that decodes a revert based on the documented

<mark>`{ERC20Restricted}`</mark> name to fail to match the emitted <mark>`UserRestricted(address)`</mark>

selector.


Zama Confidential Contracts 0.3.0 Release Audit − Notes & Additional

Information − 12


Consider aligning the documentation and implementation. Either update the NatSpec to

“Reverts with {UserRestricted}”, or rename the error to <mark>`ERC20Restricted(address)`</mark> to

match the current documentation.


**_Update:_** _[Resolved in pull request #245](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/245)_ _[at commit cda1ca7.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/cda1ca7dc8148b98b33687a73cf162c2638bdf3a)_


Zama Confidential Contracts 0.3.0 Release Audit − Notes & Additional

Information − 13


## **Conclusion**

Overall, the codebase was found to be thoughtfully designed, tested, and consistent with

previously audited components. One medium‑severity findings were also reported, related to

lack of allowance for agent role to mint, burn or fornce the transfer of tokens. The rest of the

findings were low‑severity or notes, predominantly documentation and ergonomics, small

robustness improvements, and minor consistency cleanups.


The OpenZeppelin smart contract development team is highly appreciated for their

collaboration and responsiveness throughout the audit.


Zama Confidential Contracts 0.3.0 Release Audit − Conclusion − 14


