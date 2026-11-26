### | security

# **OpenZeppelin** **Community** **Contracts Audit**

#### **April 4, 2025**


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  3


Scope ____________________________________________________________________________  4


System Overview __________________________________________________________________  5

Accounts 5

ERC20Bridgeable 5

ERC7739 6

Signers 6


Security Model and Trust Assumptions _______________________________________________  6


High Severity ______________________________________________________________________  8

H-01 ERC7821 Does Not Replace address(0) With address(this) 8


Medium Severity ___________________________________________________________________  8

M-01 Modules Can Be Uninstalled With the Wrong moduleTypeId 8

M-02 isValidSignature Forwards address(this) Instead of msg.sender 9


Low Severity ______________________________________________________________________  9

L-01 L1 Contract Address Aliasing On L2 9

L-02 Missing and Misleading Documentation 10

L-03 Type Name May Start Lowercase 12

L-04 Specification Mismatch in isValidSignature Method 13


Notes & Additional Information ____________________________________________________ 14

N-01 Missing IERC20 Interface Support 14

N-02 Typographical Errors 14

N-03 Misleading Pragma 15

N-04 Unused Error 16

N-05 Use of Old Entrypoint 16

N-06 Unnecessary Processing 16

N-07 Code Clarity Improvements 17

N-08 Non-strict Check on the Signature Length in SignerP256.sol 17


Conclusion ______________________________________________________________________ 19


OpenZeppelin Community Contracts Audit − Table of Contents − 2


## **Summary**

**Type** Library


**Timeline** From 2025-03-13
To 2025-03-21


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



0 (0 resolved)


1 (1 resolved)


2 (2 resolved)



**Total Issues** 15 (12 resolved)



**Low Severity Issues** 4 (3 resolved)



**Notes & Additional**
**Information**



8 (6 resolved)



OpenZeppelin Community Contracts Audit − Summary − 3


## **Scope**

We audited the <u>[OpenZeppelin/openzeppelin-community-contracts](https://github.com/OpenZeppelin/openzeppelin-community-contracts)</u> repository at commit

<u>[18db32c.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/tree/18db32c3db4085ae94cd4c06dff9efa31294f414)</u>


In scope were the following files:

```
contracts
├── account
│  ├── Account.sol
│  ├── AccountCore.sol
│  └── extensions
│    ├── AccountERC7579.sol
│    ├── AccountERC7579Hooked.sol
│    └── ERC7821.sol
├── token/ERC20/extensions/ERC20Bridgeable.sol
└── utils/cryptography
├── AbstractSigner.sol
├── ERC7739.sol
├── ERC7739Utils.sol
├── SignerECDSA.sol
├── SignerERC7702.sol
├── SignerP256.sol
└── SignerRSA.sol

```

**_Update:_** _All resolutions and the final state of the audited codebase mentioned in this report are_

_[contained at commit 630ba44. In addition, at the commit 139b11f, the](https://github.com/OpenZeppelin/openzeppelin-community-contracts/commit/630ba44a816227dd9266c1393c2bed81cd26eb1c)_ _<mark>`Account.sol`</mark>_ _contract_

_was removed and_ _<mark>`AccountCore.sol`</mark>_ _was renamed to_ _<mark>`Account.sol`</mark>_ _<mark>.</mark>_ _Files that imported_

_these files were updated accordingly._


_Please note that changes introduced to contracts not in-scope for this audit were not part of_

_the additional reviews._


OpenZeppelin Community Contracts Audit − Scope − 4


## **System Overview**

### **Accounts**

The <mark>`AccountCore.sol`</mark> abstract contract is a simple account implementation that is

<u>[ERC-4337](https://eips.ethereum.org/EIPS/eip-4337)</u> compliant. This contract is meant to be unopinionated and has no mechanism for

performing external calls. Implementing this mechanism is left to the developer inheriting from

this contract, who also is able to choose the desired signing mechanism. The <mark>`Account.sol`</mark>

is an abstract contract meant to be a more opinionated account implementation that also

inherits from ERC-7739 to prevent signature replayability between smart accounts.


As its name suggests, the <mark>`AccountERC7579.sol`</mark> abstract contract complies with <u>[ERC-7579](https://eips.ethereum.org/EIPS/eip-7579)</u>

and offers developers a modular option for smart accounts. This contract, by default, forces

the validation to come from the validation module rather than a signer. The

<mark>`AccountERC7579Hooked.sol`</mark> abstract contract extends the <mark>`AccountERC7579.sol`</mark>

contract to add hook modules on top the validation, execution, and fallback ones. Lastly, the

<mark>`ERC7821.sol`</mark> abstract contract adds functionality for batch execution following the

<u>[ERC-7821](https://eips.ethereum.org/EIPS/eip-7821)</u> specifications.

### **`ERC20Bridgeable`**


The <mark>`ERC20Bridgeable.sol`</mark> [abstract contract implements the ERC-7802](https://github.com/ethereum/ERCs/blob/bcea9feb6c3f3ded391e33690056635d722b101e/ERCS/erc-7802.md) token interface for

better cross-chain interoperability. This bridgeable ERC-20 token contract is meant to be

deployed on several different chains that may come with different security underpinnings. The

implementation itself has no distinction between the native chain, i.e. the chain where the

token originated from, and non-native chains, i.e. the chains where the token can be bridged

to.


When inheriting this contract, consider these two cases separately to avoid inconsistencies

from independently running token contracts on several chains. For instance, if the total supply

of a token needs to be capped, one should avoid (pre)minting or burning on non-native chains

for consistent accounting on the native chain.


OpenZeppelin Community Contracts Audit − System Overview − 5


### **`ERC7739`**

The <mark>`ERC7739.sol`</mark> abstract contract and the <mark>`ERC7739Utils`</mark> library allow developers to

[easily build a smart account that follows ERC-7739. The motivation behind ERC-7739 is to](https://eips.ethereum.org/EIPS/eip-7739)

prevent signature replayability by including information such as the address and chain ID of the

account itself in an EIP-712-compliant manner.

### **Signers**


The <mark>`AbstractSigner`</mark> is an abstract contract that all signers implement. It has one function,

<mark>`_rawSignatureValidation`</mark> <mark>,</mark> that must be implemented by the child contracts. The other

signer contracts provide different signing methods, including ECDSA, P256, and RSA, and use

OpenZeppelin cryptography libraries accordingly to perform the verification.

## **Security Model and Trust** **Assumptions**


The ERC-4337 accounts depend on the <mark>`Entrypoint`</mark> singleton contract to function correctly

and for the address to be set correctly, as there are protected functions that are protected by

the <mark>`onlyEntryPoint`</mark> and <mark>`onlyEntryPointOrSelf`</mark> modifiers. The ERC-7579 accounts

have a similar trust assumption as only the entry point or the account contract itself can install

and uninstall the different modules. Furthermore, the modules themselves need to be trusted

by the account installing them so as to not be malicious and to follow the appropriate

specifications.


The <mark>`ERC20Bridgeable.sol`</mark> contract allows trusted token bridge(s) to mint and burn any

user's balance on this token contract. Hence, the bridging mechanism, such as token address

matching, L1 contract address aliasing, failed token recovery, bridging initiation, and

withdrawal proofs, etc. on each deployed chain should be examined before giving the bridge(s)

powerful minting/burning privileges.


The trusted bridge address may be updated over time. Thus, the <mark>`ERC20Bridgeable.sol`</mark>

contract can be expected to be used in combination with certain access control mechanisms

to ensure that the most up-to-date and correct bridge address is used for each interfacing

chain at all times.


OpenZeppelin Community Contracts Audit − Security Model and Trust

Assumptions − 6


In addition, care should be taken when building custom integrations using other templates like

<mark>`ERC20Paused`</mark> or <mark>`ERC20Capped`</mark> since such features rely on invariants that might not hold

anymore or might interfere with bridging. The only privileged party is the bridge address, being

in charge of calling the <mark>`crossChainMint`</mark> and <mark>`crossChainBurn`</mark> <u>[functions.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/token/ERC20/extensions/ERC20Bridgeable.sol#L31-L42)</u>


The signer contracts depend on a state variable that is set using the <mark>`_setSigner`</mark> function.

This variable is a public key that is stored inside the contract. It is advised to call the

<mark>`_setSigner`</mark> function during construction or initialization to prevent front-running.


OpenZeppelin Community Contracts Audit − Security Model and Trust

Assumptions − 7


## **High Severity**

### **H-01 ERC7821 Does Not Replace address(0)** **With address(this)**

<u>[ERC-7821](https://eips.ethereum.org/EIPS/eip-7821)</u> proposes a standard to be used with <u>[EIP-7702](https://eips.ethereum.org/EIPS/eip-7702)</u> for EOAs to perform atomic batched

[execution. The specifications](https://eips.ethereum.org/EIPS/eip-7821#overview) of ERC-7821 state that "For calldata compression efficiency, if a

<mark>`Call.target`</mark> is <mark>`address(0)`</mark> <mark>,</mark> it will be replaced with <mark>`address(this)`</mark> <mark>"</mark> . However, this

replacement is <u>[not done. Worse, calls to](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/ERC7821.sol#L29)</u> <mark>`address(0)`</mark> are made as <u>[low-level calls](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/d4b2e98c737f54a21961b39d6bba13b839f3b6f4/contracts/account/utils/draft-ERC7579Utils.sol#L221)</u> and would

thus silently fail while burning <mark>`msg.value`</mark> <mark>.</mark>


The original intention behind the EIP was for users to be able to save gas by using calls to

<mark>`address(0)`</mark> as a way for the delegated account to recursively call itself. As the <mark>`ERC7821`</mark>

contract is <mark>`abstract`</mark> <mark>,</mark> the exact impact would depend on the implementation used and

whether such recursive calls are to be expected. Usage of this feature may result in loss of

funds, or having transactions silently failing with undefined consequences.


Consider replacing <mark>`address(0)`</mark> with <mark>`address(this)`</mark> when executing a batch of calls to

better match the specifications and prevent any loss of funds.


**_Update:_** _[Resolved in pull request #5602](https://github.com/OpenZeppelin/openzeppelin-contracts/pull/5602)_ _[at commit e8fbea2](https://github.com/OpenZeppelin/openzeppelin-contracts/pull/5602/commits/e8fbea26c1c2fb328facbd2b7670425c3399fe8e)_ _[and in pull request #100](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/100)_ _at commit_

_<u>[0d692f5. The Solidity Contracts team stated:](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/100/commits/0d692f53d2fc9f3f7fb54ee0852984c676803419)</u>_


_[Fixed in OpenZeppelin Contracts along with a dependency update to OpenZeppelin](https://github.com/OpenZeppelin/openzeppelin-contracts/pull/5602)_

_[Community Contracts where the ERC-7821 implementation is hosted.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/100)_

## **Medium Severity**

### **M-01 Modules Can Be Uninstalled With the Wrong** **`moduleTypeId`**


When uninstalling a module, there is no validation that the <mark>`moduleTypeId`</mark> is supported.

Passing an unsupported type ID (e.g., <mark>`MODULE_TYPE_HOOK`</mark> for a non-hooked

<mark>`AccountERC7579`</mark> <mark>)</mark> makes it possible to call <u><mark>`[onUninstall](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L288)`</mark></u> on any address.


OpenZeppelin Community Contracts Audit − High Severity − 8


This could notably result in calling <mark>`onUninstall`</mark> on an installed module without the installed

[module being correctly removed from storage, which would put the account in an incorrect](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L274-L286)

state. This would also incorrectly emit the <u><mark>`[ModuleUninstalled](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L289)`</mark></u> <u>event, which could mislead</u>

trackers of such events. While unlikely, users mistakenly uninstalling a module with the wrong

module ID may end up bricking their account.


Consider validating that the module type is supported when uninstalling it.


**_Update:_** _[Resolved in pull request #99](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99)_ _[at commit 8e3aec7.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/8e3aec7cbb973cf39f575c8f9dbadb2970e698c5)_

### **M-02 isValidSignature Forwards** **address(this) Instead of msg.sender**


The <u><mark>`[isValidSignature](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L173-L188)`</mark></u> <u>function</u> adds support for <u>[EIP-1271](https://eips.ethereum.org/EIPS/eip-1271)</u> signature validation following

[the EIP-7579 specifications. The](https://eips.ethereum.org/EIPS/eip-7579#erc-1271-forwarding) <mark>`signature`</mark> argument is decoded and the inner signature is

forwarded to a <u>[validator module.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L180)</u>


[The specifications](https://eips.ethereum.org/EIPS/eip-7579#erc-1271-forwarding) state that "If ERC-1271 forwarding is implemented, the validator MUST be

called with
```
isValidSignatureWithSender(address sender, bytes32 hash, bytes
```

<mark>`signature)`</mark> <mark>,</mark> where the <mark>`sender`</mark> is the <mark>`msg.sender`</mark> of the call to the smart account". This

[is also what is done in the standard ERC-7579 implementation. However, the](https://github.com/erc7579/erc7579-implementation/blob/main/src/MSAAdvanced.sol#L318) <mark>`sender`</mark> is

forwarded as being <u><mark>`[address(this)](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/master/contracts/account/extensions/AccountERC7579.sol#L180C74-L180C87)`</mark></u> instead of <mark>`msg.sender`</mark> <mark>,</mark> which could cause

unexpected results when validating signatures.


Consider either documenting this choice to move away from the specifications, or correcting

the implementation to forward <mark>`msg.sender`</mark> <mark>.</mark>


**_Update:_** _[Resolved in pull request #99](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99)_ _[at commit d5a8c41.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/d5a8c415fb20573f054b5df8a1f0281b38cdf2cd)_

## **Low Severity**

### **L-01 L1 Contract Address Aliasing On L2**


On L2 rollup chains, it is a common practice to have address aliasing for L1 contracts, see for

example <u>[Optimism. Hence, when the](https://docs.optimism.io/stack/differences#address-aliasing)</u> <mark>`ERC20Bridgeable.sol`</mark> contract is deployed on an L2


OpenZeppelin Community Contracts Audit − Low Severity − 9


chain, one needs to be aware that the <u><mark>`[msg.sender](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/token/ERC20/extensions/ERC20Bridgeable.sol#L19)`</mark></u> parameter can be an aliased L1 contract

address, an L2 contract address, or an L1/L2 EOA address.


While this does not directly pose a threat to the <mark>`ERC20Bridgeable.sol`</mark> contract, usage of

plain <mark>`msg.sender`</mark> instead of the standard <mark>`Context.sol`</mark> pattern of using a re
implementable internal <mark>`_msgSender`</mark> function limits the flexibility of potentially unaliasing the

caller's address if coming directly from an L1. Developers must be aware of this, especially

when building custom integrations that might happen to have <mark>`msg.sender`</mark> being an aliased

address.


Consider either using <mark>`_msgSender()`</mark> <mark>,</mark> leaving a note for developers to handle internal logic

for unaliasing if needed. Alternatively, consider documenting the usage of <mark>`msg.sender`</mark>

against aliasing edge cases.


**_Update:_** _[Resolved in pull request #99](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99)_ _[at commit 990d737.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/990d7376f610ba309e1f7d8f01a867ce2aee6a29)_

### **L-02 Missing and Misleading Documentation**


Throughout the codebase, multiple instances of missing and/or misleading documentation

were identified:















[In line 59](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L59) [and in line 62](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L62) of <mark>`ERC7739Utils.sol`</mark> <mark>,</mark> the comment calls the separator the

<mark>`DOMAIN_SEPARATOR`</mark> <mark>,</mark> [but in the ERC-7739 spec, it is named](https://eips.ethereum.org/EIPS/eip-7739)

<mark>`APP_DOMAIN_SEPARATOR`</mark> <mark>.</mark> Consider updating the comment to call it

<mark>`APP_DOMAIN_SEPARATOR`</mark> for improved clarity.

[In line 61](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L61) of <mark>`ERC7739Utils.sol`</mark> <mark>,</mark> the comment states that this is the "original

signature for the nested struct hash that includes the contents hash", but this would be

more clear if it is explicitly stated that this is the signature over the

<mark>`finalTypedDataSignHash`</mark> <mark>.</mark>

[In line 62](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L62) of <mark>`ERC7739Utils.sol`</mark> <mark>,</mark> the comment states that this is the separator of the

"smart contract verifying the signature", but it would be clearer to say the "application

smart contract" instead.

[In line 126](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L126) of <mark>`ERC7739Utils.sol`</mark> <mark>,</mark> the comment says "string-string-bytes32-string
bytes", but it should say "string-string-bytes32-bytes" instead to reflect the inputs of the

<mark>`typedDataSignStructHash`</mark> function.

[In line 143](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L143) [and in line 169](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L169) of <mark>`ERC7739Utils.sol`</mark> <mark>,</mark> the variable is named

<mark>`contentsTypeName`</mark> <mark>,</mark> but the name could be changed to <mark>`contentsName`</mark> to align with

[the ERC-7739 spec.](https://eips.ethereum.org/EIPS/eip-7739)


OpenZeppelin Community Contracts Audit − Low Severity − 10


The <u><mark>`[decodeTypedDataSig](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L54-L93)`</mark></u> function in <mark>`ERC7739Utils.sol`</mark> could use

documentation which states that upon a failure to decode, it returns empty data instead

of reverting.

[In line 16](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/Account.sol#L16) of <mark>`Account.sol`</mark> <mark>,</mark> the comment suggests that it implements ERC-7821, but it

does not. Consider removing this comment or clarifying that it would need to be

inherited.

[In line 41](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739.sol#L41) of <mark>`ERC7739.sol`</mark> <mark>,</mark> it is stated that "we return the magic value too", but this

could be changed to "we return the magic value of <mark>`0x77390001`</mark> <mark>"</mark> since there are two

potential magic values here, the aforementioned one and the magic value from

ERC-1271.

[In lines 19-20](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L19-L20) of <mark>`AccountERC7579.sol`</mark> <mark>,</mark> the comment mentions that this contract

implements ERC-7739, but it does not. Consider removing this comment.

[In lines 170-171](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L170-L171) of <mark>`AccountERC7579.sol`</mark> <mark>,</mark> the warning regarding combining with

[ERC-7739 could also be displayed in the NatSpec of the contract](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L16-L42) at the top of the file for

more visibility.

[In line 227](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L227) of <mark>`AccountERC7579.sol`</mark> <mark>,</mark> the description of the <mark>`bytes memory`</mark>

<mark>`initData`</mark> as being a "tuple" is unclear, as it could be interpreted to mean the abi

encoding of a tuple. The formulation could be changed to "the <mark>`initData`</mark> is expected

to be the concatenation of a 4-byte selector and the rest of the data".

[In lines 335-351](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L335-L351) of <mark>`AccountERC7579.sol`</mark> <mark>,</mark> the comment that gives examples of similar

behavior in other codebases could also list the example of the ERC-7579's reference

[implementation [1] [2].](https://erc7579.com/#reference-implementation)

In <mark>`AccountERC7579.sol`</mark> <mark>,</mark> consider adding documentation for its lack of support for

<u>[staticcall callType](https://eips.ethereum.org/EIPS/eip-7579#execution-behavior)</u> <u><mark>`[0xfe](https://eips.ethereum.org/EIPS/eip-7579#execution-behavior)`</mark></u>

In <mark>`AccountERC7579.sol`</mark> <mark>,</mark> <u>[the documentation](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/ERC7821.sol#L9-L11)</u> could add a warning that users should

be careful if uninstalling the last validator module as it could brick the account.

[In lines 7-9](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/ERC7821.sol#L9-L11) of <mark>`ERC7821.sol`</mark> <mark>,</mark> the comment states that this contract "only supports

basic mode (no optional "opData")", but could clarify that this "only supports single

batch with mode 0x01000000000000000000 (no optional "opData")".

In lines 27-28 of <u><mark>`[SignerECDSA.sol](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerECDSA.sol#L27-L28)`</mark></u> <mark>,</mark> <u>lines 27-28 of</u> <u><mark>`[SignerP256.sol](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerP256.sol#L27-L28)`</mark></u> <mark>,</mark> [and lines](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerRSA.sol#L27-L28)

<u>27-28 of</u> <u><mark>`[SignerRSA.sol](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerRSA.sol#L27-L28)`</mark></u> <mark>,</mark> the comment states the phrase "avoiding to call", but this

could be changed to "not calling" to make the point clear that the <mark>`_setSigner`</mark> function

should indeed be called during construction or initialization to prevent front-running.

The link format used to link to some EIPs leads to 404 errors. For example, "https://

eips.ethereum.org/EIPS/eip-7766[ERC-7766]" linked in the <u><mark>`[draft-IERC4337](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/interfaces/draft-IERC4337.sol#L55)`</mark></u> <u>contract.</u>

In the <mark>`_rawSignatureValidation`</mark> function in <mark>`SignerRSA.sol`</mark> <mark>,</mark> [the hash](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerRSA.sol#L52) that is

passed as input into RSA represents the message that was signed to produce the given

signature that should be verified. This hash can be the output of any hash function (e.g.,


OpenZeppelin Community Contracts Audit − Low Severity − 11


Keccak, SHA256, etc). Through the subsequent call to <mark>`pkcs1Sha256`</mark> <mark>,</mark> this hash is

<u>[hashed again with SHA256. While hashing the already hashed message seems](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.2.0/contracts/utils/cryptography/RSA.sol#L28)</u>

counterintuitive, this process simply follows the steps of the RSASSA-PKCS1-V1_5
VERIFY procedure (specifically, Step 3: EMSA-PKCS1-v1_5 encoding, where the

message is hashed in Step 1.), keeping in mind that the input hash is to be treated as the

message that was signed. Consider adding documentation for this behavior in

<mark>`_rawSignatureValidation`</mark> for improved clarity.


Consider adding the missing comments and revising the aforementioned ones to improve

consistency and more accurately reflect the implemented logic, making it easier for auditors

and other parties examining the code to understand what each section of code is designed to

do.


**_Update:_** _[Resolved in pull request #99](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99)_ _[at commit c978c1f](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/c978c1f147f4d48e6a3fbcb5247a979b9d12d2a4)_ _[and at commit cc6e615. The Solidity](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/cc6e615395ca2181618496a61257e049cb12464b)_

_Contracts team stated:_








_Account.sol was removed (and AccountCore.sol took its place)_

_Link syntax corresponds to the doc generation system. It is not markdown format._


### **L-03 Type Name May Start Lowercase**

The <u><mark>`[decodeContentsDescr](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L167)`</mark></u> function of <mark>`ERC7739Utils`</mark> retrieves the

<mark>`contentsTypeName`</mark> and <mark>`contentsType`</mark> from the provided <mark>`contentsDescr`</mark> <mark>.</mark> The

<u>[ERC-7739](https://eips.ethereum.org/EIPS/eip-7739)</u> spec has the following recommendation towards this content type name:


For safety, it is RECOMMENDED to treat the signature as invalid if any of the following

is true:











<mark>`contentsName`</mark> is the empty string <mark>`(i.e. bytes(contentsName).length`</mark>

<mark>`== 0)`</mark> <mark>.</mark>

<mark>`contentsName`</mark> starts with any of the following bytes

<mark>`abcdefghijklmnopqrstuvwxyz(`</mark> <mark>.</mark>

<mark>`contentsName`</mark> contains any of the following bytes <mark>`, )\x00`</mark> <mark>.</mark>



[While the first](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L171) [and third](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L203) conditions are checked, the function lacks a check that

<mark>`contentsTypeName`</mark> does not start with a lowercase character.


Consider making sure that <mark>`contentsTypeName`</mark> starts with an upper-case character to

enforce the recommendation of the spec. Furthermore, consider updating the comment on

<u>[lines 161-162](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/c16891eab5a4d99cec776084f81c807b73590204/contracts/utils/cryptography/ERC7739Utils.sol#L161-L162)</u> to reflect this recommendation.


OpenZeppelin Community Contracts Audit − Low Severity − 12


**_Update:_** _Acknowledged, not resolved. The Solidity Contracts team stated:_


_The second recommendation is one that we discussed (at length) with the other_

_ERC-7739 authors, and that we disagrea with. There is nothing in EIP-712 that prevents_

_the contentsName to start with a lowercase letter. If an application uses such a_

_contentsName, and request a signature, implementing the second recommendation_

_would prevent such a signature from being produced. This would prevent the account_

_from interracting with the application, possibly resulting in loss of funds (or similar)._

_Therefore, we decided to purposefully not implement this recommendation._

### **L-04 Specification Mismatch in** **isValidSignature Method**


The <mark>`isValidSignature`</mark> [function returns either the ERC-1271's magic value](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L183) or

<u><mark>`[bytes4(0xffffffff)](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L187C16-L188C1)`</mark></u> <mark>.</mark>

```
function isValidSignature(bytes32 hash, bytes calldata signature) public view virtual
override returns (bytes4) {
  // check signature length is enough for extraction
  if (signature.length >= 20) {
     (address module, bytes calldata innerSignature) =
_extractSignatureValidator(signature);
     // if module is not installed, skip
     if (isModuleInstalled(MODULE_TYPE_VALIDATOR, module, Calldata.emptyBytes())) {
       // try validation, skip any revert
       try IERC7579Validator(module).isValidSignatureWithSender(address(this),
hash, innerSignature) returns (
          bytes4 magic
       ) {
          if (magic == IERC1271.isValidSignature.selector) return magic;
       } catch {}
     }
  }
  return bytes4(0xffffffff);
}

```

However, the <u>[specifications](https://eips.ethereum.org/EIPS/eip-7579#erc-1271-forwarding)</u> state that "The smart account’s ERC-1271 <mark>`isValidSignature`</mark>

function SHOULD return the return value of the validator that the request was forwarded to."

While unlikely, it is possible that the validator may return something other than the ERC-1271

magic value or <mark>`bytes4(0xffffffff)`</mark> <mark>,</mark> in which case it would not be forwarded.


Consider returning the return value of the validator to better match the specifications.


**_Update:_** _[Resolved in pull request #99](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99)_ _[at commit 292d805.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/292d8050c5162a6067390c05940c77997074648b)_


OpenZeppelin Community Contracts Audit − Low Severity − 13


## **Notes & Additional** **Information**

### **N-01 Missing IERC20 Interface Support**

[The supportsInterface](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/token/ERC20/extensions/ERC20Bridgeable.sol#L24) function returns <mark>`true`</mark> for the IERC7802 and IERC165 interfaces but not

for IERC20. In the case where the token bridge checks for IERC20 interface support, this may

result in an unsuccessful bridging operation.


Consider returning <mark>`true`</mark> for <mark>`type(IERC20).interfaceId`</mark> as well.


**_Update:_** _Acknowledged, not resolved. The Solidity Contracts team stated:_


_IERC20 interfaceId is not something common/standard. ERC-20 doesn't require this to_

_be exposed, and a vast majority of ERC-20 contracts don't expose it (they don't include_

_ERC-165 at all). The consequence is that since it is not exposed, it cannot reliably be_

_checked/looked-up. For this reason, we prefer to not add the cost of exposing it_

_knowing it will most likely never be checked. Note that the ERC document (that includes_

_a reference implementation) does not mention exposing it https://eips.ethereum.org/_

_EIPS/eip-7802._

### **N-02 Typographical Errors**


Throughout the codebase, multiple instances of typographical errors were identified:

















[In line 107](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L107) of <mark>`ERC7739Utils.sol`</mark> <mark>,</mark> "return" should be "returns".

[In line 188](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L188) of <mark>`ERC7739Utils.sol`</mark> <mark>,</mark> "read contentsTypeName for the end" should be

"read contentsTypeName from the end".

[In line 98](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/AccountCore.sol#L98) of <mark>`AccountCore.sol`</mark> <mark>,</mark> "implementation" should be "implementations".

[In line 12](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/Account.sol#L12) of <mark>`Account.sol`</mark> <mark>,</mark> "feature" should be "features" and "implementation" should

be "implementations".

[In line 14](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/Account.sol#L14) of <mark>`Account.sol`</mark> <mark>,</mark> "ERC-712" should be "ERC-721" while the word "transfers"

is used twice.

[In line 22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L22) of <mark>`AccountERC7579.sol`</mark> <mark>,</mark> "these functionality" should be "this functionality".

[In line 343](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L343-L343) [and line 366](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L366) of <mark>`AccountERC7579.sol`</mark> <mark>,</mark> "replicated" should be "replicates".

[In line 382](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L382) of <mark>`AccountERC7579.sol`</mark> <mark>,</mark> "we would could use" should be "we could use".


OpenZeppelin Community Contracts Audit − Notes & Additional Information

                                             - 14


[In line 21](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/ERC7821.sol#L21) of <mark>`ERC7821.sol`</mark> <mark>,</mark> "should be implement by" should be "should be

implemented by".

[In line 12](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerECDSA.sol#L12) of <mark>`SignerECDSA.sol`</mark> <mark>,</mark> <u>[line 12](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerP256.sol#L12)</u> of <mark>`SignerP256.sol`</mark> <mark>,</mark> [and line 12](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerRSA.sol#L12) of

<mark>`SignerRSA.sol`</mark> <mark>,</mark> "an" should be "a".

[In line 13](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerECDSA.sol#L12) of <mark>`SignerECDSA.sol`</mark> <mark>,</mark> <u>[line 13](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerP256.sol#L12)</u> of <mark>`SignerP256.sol`</mark> <mark>,</mark> [and line 13](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerRSA.sol#L12) of

<mark>`SignerRSA.sol`</mark> <mark>,</mark> "it's" should be "is" and "whose" should be "who's" or "who is".

[In line 35](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerECDSA.sol#L35) of <mark>`SignerECDSA.sol`</mark> <mark>,</mark> <u>[line 38](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerP256.sol#L38)</u> of <mark>`SignerP256.sol`</mark> <mark>,</mark> [and line 36](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerRSA.sol#L36) of

<mark>`SignerRSA.sol`</mark> <mark>,</mark> "initializater" should be "initializer".

[In line 13](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerERC7702.sol#L13) of <mark>`SignerERC7702.sol`</mark> <mark>,</mark> "ie." should be "i.e.".



In addition, the following instances were found in out-of-scope contracts:










[In line 24](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/interfaces/draft-IERC4337.sol#L24) of <mark>`draft-IERC4337.sol`</mark> <mark>,</mark> "on-chain contacts" should be "on-chain

contracts".

[In line 167](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/interfaces/draft-IERC4337.sol#L167) [and line 173](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/interfaces/draft-IERC4337.sol#L173) of <mark>`draft-IERC4337.sol`</mark> <mark>,</mark> "up" should be "upon".

[In line 203](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/interfaces/draft-IERC7579.sol#L203) of <mark>`draft-IERC7579.sol`</mark> <mark>,</mark> "onInstall" should be "onUninstall".



To improve the code readability, consider correcting the above instances of typographical

errors.


**_Update:_** _[Resolved in pull request #99](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99)_ _[at commit ff0969a](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/ff0969a4346b422eced365b9d4ca6eadd987b50a)_ _[and in pull request #5561](https://github.com/OpenZeppelin/openzeppelin-contracts/pull/5561)_ _at commit_

_<u>[b498d9a.](https://github.com/OpenZeppelin/openzeppelin-contracts/pull/5561/commits/b498d9a7f7596925fb59da742d51f438d3512c1b)</u>_

### **N-03 Misleading Pragma**


The <u><mark>`[AccountERC7579](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol)`</mark></u> <u>contract</u> has the following pragma: "pragma solidity ^0.8.24;".

However, the code uses <mark>`require`</mark> [with custom errors, which was](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L239) <u>[introduced in Solidity](https://soliditylang.org/blog/2024/05/21/solidity-0.8.26-release-announcement/)</u>

<u>[0.8.26. Therefore, this contract cannot be compiled with a version below 0.8.26.](https://soliditylang.org/blog/2024/05/21/solidity-0.8.26-release-announcement/)</u>


Consider correcting the pragma to start from this version.


**_Update:_** _[Resolved in pull request #99](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99)_ _[at commit 94ba745. The Solidity Contracts team stated:](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/94ba745caa9dbd90a56d2bacab7731da8bd2e725)_


_Using 0.8.27 (in 0.8.26 the require with custom error is not available in the legacy_

_pipeline)._


OpenZeppelin Community Contracts Audit − Notes & Additional Information

                                                - 15


### **N-04 Unused Error**

The <u><mark>`[InvalidContentsType](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L34-L37)`</mark></u> <u>error</u> in <mark>`ERC7739Util.sol`</mark> is unused. Furthermore, the

comment mentions <mark>`tryValidateContentsType`</mark> <mark>,</mark> which is not found in the codebase as

well.


Consider removing this unused error and comment for clarity improved code clarity and

maintainability.


**_Update:_** _[Resolved in pull request #99](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99)_ _[at commit 4fbed83.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/4fbed83b7aaa017a725f903ca28cc0ddcb1549d9)_

### **N-05 Use of Old Entrypoint**


The <mark>`AccountCore`</mark> is a simple ERC-4337 compliant contract that depends on the Entrypoint

contract. The <mark>`entryPoint`</mark> [function uses version 0.7.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/AccountCore.sol#L49-L51)


However, given that version 0.8 of the Entrypoint contract will be released soon, consider

pointing to the address of the newer version or allowing the owner of the account to choose

between using version 0.7 or 0.8.


**_Update:_** _[Resolved in pull request #95](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/95)_ _[at commit 21d41ad](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/95/commits/21d41ad6732a56b57ebd8f6fdd203c4114ce9757)_ _[and in pull request #97](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/97)_ _at commit_

_<u>[7f8d84f.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/97/commits/7f8d84fc65b8b897d99272d259739d479d25aeee)</u>_

### **N-06 Unnecessary Processing**


In the <mark>`decodeTypedDataSig`</mark> function of <mark>`ERC7739Utils.sol`</mark> <mark>,</mark> <u>[this line returns an empty](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L76)</u>

<u>[string](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L76)</u> if <mark>`sigLength < 4`</mark> <mark>.</mark> However, if the signature length is less than 66, it will <u>[return an](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L81-L82)</u>

<u>[empty string](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L81-L82)</u> later on in the function. That is because, at a minimum, 32 bytes are required for

[the separator, 32 bytes for the contents hash, and 2 bytes](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L78) for the content description length.


[Consider updating this check](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/ERC7739Utils.sol#L76) to return empty data if the <mark>`sigLength`</mark> is less than 66 in order

to save gas in case of invalid signatures.


**_Update:_** _[Resolved in pull request #99](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99)_ _[at commit 3e2b528.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/3e2b528814f2ec899a060dfadd1d2beb061265a8)_


OpenZeppelin Community Contracts Audit − Notes & Additional Information

                                                - 16


### **N-07 Code Clarity Improvements**

Throughout the codebase, multiple opportunities to improve code clarity were identified:









When the <mark>`AccountERC7579Hooked`</mark> contract fails to install a hook module because

there already is one installed, the <u>[error](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579Hooked.sol#L66C55-L66C84)</u> could be clearer and contain the already installed

hook.

If desired, the <u><mark>`[accountId](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/account/extensions/AccountERC7579.sol#L74-L77)`</mark></u> <u>function</u> could be overridden by the

<mark>`AccountERC7579Hooked`</mark> contract to display a different account name specifying that

this account supports hooks, for example, "AccountERC7579Hooked".



Consider addressing the above instances to improve the clarity of the codebase.


**_Update:_** _[Resolved in pull request #99](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99)_ _[at commit 1e14e42](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/1e14e4283e997474ced50410a503f4d2c0377555)_ _[and at commit 43737d7.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/99/commits/43737d7cbd5f9076136ad31e8fa98ef2737c523b)_

### **N-08 Non-strict Check on the Signature Length in** **`SignerP256.sol`**


For the <mark>`_rawSignatureValidation`</mark> <u>[function](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerP256.sol#L54-L63)</u> in <mark>`SignerP256.sol`</mark> <mark>,</mark> if a signature is

passed to the function that is longer than the signature length of 64 bytes, the function will just

take the first 64 bytes and pass them to the verify function. This implies that a signature that is

"valid" for the first 64 bytes, but has extra items attached at the end, would cause this function

to return <mark>`true`</mark> <mark>.</mark> This is a design decision, motivated by giving freedom to the developer to use

these extra arbitrary bytes.


However, the described behavior is not consistent across the other verifiers. Specifically, the

implementation of <mark>`_rawSignatureValidation`</mark> in <mark>`SignerECDSA.sol`</mark> <u>[accepts the full](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerECDSA.sol#L53)</u>

<u>[signature](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerECDSA.sol#L53)</u> and a strict check on the exact length of <mark>`65`</mark> bytes is performed in <u>[the called function](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.2.0/contracts/utils/cryptography/ECDSA.sol#L60)</u>

from the Contracts library. Similarly, a strict check on the length of RSA signatures is <u>[performed](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.2.0/contracts/utils/cryptography/RSA.sol#L55-L61)</u>

in <mark>`RSA.sol`</mark> <mark>.</mark>


To ensure consistent behavior across all implemented verifying algorithms, consider modifying

[the check on the length in](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerP256.sol#L58) <u><mark>`[SignerP256.sol](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/18db32c3db4085ae94cd4c06dff9efa31294f414/contracts/utils/cryptography/SignerP256.sol#L58)`</mark></u> to be strict, as in

<mark>`if (signature.length != 0x40) return false;`</mark> <mark>.</mark> Note that this still leaves developer

the freedom to pass additional data in calldata after the signature by overriding the

<mark>`_rawSignatureValidation`</mark> function of any of the three verifiers to add this functionality.


**_Update:_** _Acknowledged, not resolved. The Solidity Contracts team stated:_


OpenZeppelin Community Contracts Audit − Notes & Additional Information

                                                - 17


_While the recovery of P256 (secp256r1) signature does only use 64 bytes (r,s), some_

_signers (like the one we use in our tests) do produce 65 bytes signature (r,s,v). The fact_

_they verify doesn't use the v byte doesn't mean it should be an error to provide it. If_

_provided, it can be safely ignored. If we were to modify the check, we would have to_

_accept both 64 bytes long signature (completely used) or 65 bytes signatures (where the_

_v byte is ignored). That would require a double condition, which is more expensive. In_

_any way, we would be unable to distinguish between a 65th byte that is a v value, and_

_something else. Overall, we think that it is ok to accept more than the required 64 bytes,_

_and that anything more can be ignored. While we think it is essential to accept dropping_

_1 byte (for the v case), we decided to accept dropping any extra bytes provided. These_

_extra bytes could be used by some extension to the signer. Our security doesn't rely on_

_them, and we feel that their (eventual) presence doesn't weaken the security of the_

_signer._


OpenZeppelin Community Contracts Audit − Notes & Additional Information

                                             - 18


## **Conclusion**

The OpenZeppelin Community Contracts introduce additional contracts and features to the

OpenZeppelin Contracts library, including smart accounts, <mark>`ERC20Bridgeable`</mark> <mark>,</mark> ERC-7739,

and signers. We commend the Solidity Contracts team for addressing user needs by

incorporating new standards, enhancing existing features, and adding new utilities.


During the audit, particular care was taken to document edge cases, ensuring that integrators

are informed of potential risks when interacting with these contracts. Such efforts aim to create

a more resilient codebase, recognizing the role of Community contracts as a foundational

component within the blockchain ecosystem. The Contracts team has demonstrated a strong

commitment to maximizing the security of these contracts and we are glad to have

collaborated with them on this milestone.


OpenZeppelin Community Contracts Audit − Conclusion − 19


