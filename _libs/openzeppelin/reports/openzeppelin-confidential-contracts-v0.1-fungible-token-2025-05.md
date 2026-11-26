### | security

# **Zama** **Confidential** **Fungible Token** **Audit**

#### **May 22, 2025**


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  3


Scope ____________________________________________________________________________  4


System Overview __________________________________________________________________  5


Security Model and Trust Assumptions _______________________________________________  6

Privileged Roles 7


Low Severity ______________________________________________________________________  8

L-01 Misleading Pragma 8

L-02 Misleading Documentation 8

L-03 Deviation from ERC-1363 Specification 8

L-04 Enhancement of the _tryGetAssetDecimals Function for Stricter Length Validation 9


Notes & Additional Information ____________________________________________________ 10

N-01 Superfluous Allowance 10

N-02 Lack of Getters for Decryption Requests 10

N-03 Inconsistent Order Within a Contract 11

N-04 Inconsistent Library Syntax Usage 11

N-05 Multiple Optimizable State Reads 11


Conclusion ______________________________________________________________________ 13


Zama Confidential Fungible Token Audit − Table of Contents − 2


## **Summary**

**Type**


**Timeline** From 2025-05-05
To 2025-05-16


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



0 (0 resolved)


0 (0 resolved)


0 (0 resolved)



**Total Issues** 9 (7 resolved)



**Low Severity Issues** 4 (3 resolved)



**Notes & Additional**
**Information**



5 (4 resolved)



Zama Confidential Fungible Token Audit − Summary − 3


## **Scope**

[OpenZeppelin audited the OpenZeppelin/openzeppelin-confidential-contracts](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts) repository at

[commit e17ebd1.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/tree/e17ebd112df228fac6ba392f04f504480b90f77b)


In scope were the following files:

```
contracts
├── interfaces
│  ├── IConfidentialFungibleToken.sol
│  └── IConfidentialFungibleTokenReceiver.sol
├── token
│  ├── extensions/ConfidentialFungibleTokenERC20Wrapper.sol
│  ├── utils/ConfidentialFungibleTokenUtils.sol
│  └── ConfidentialFungibleToken.sol
└── utils
└── TFHESafeMath.sol

```

**_Update:_** _All resolutions and the final state of the audited codebase mentioned in this report are_

_[contained at commit 71202e4.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/71202e4b38786097fbe2e2d190940d32eda1fd69)_


_Please note that changes introduced to contracts not in-scope for this audit were not part of_

_the additional reviews._


Zama Confidential Fungible Token Audit − Scope − 4


## **System Overview**

Zama is a company that has built a Fully Homomorphic Encryption (FHE) coprocessor that

works with an EVM-compatible chain. As such, it performs symbolic execution on-chain, while

the real computation is done off-chain by the FHE coprocessors. Each encrypted variable on
chain is associated with a handle (or pointer), which is used to determine permissions for

updating the value of the variable as well as decrypting and reencrypting.


From the Solidity smart contract side, Zama provides a library which contains functions that

manipulate these handles and emit events such that the coprocessor will know which

operations to perform for which handles. The Zama contracts also include an access control

list (ACL) contract that determines the permissions for each handle, as well as a Gateway

contract that facilitates decryption and reencryption.


Aside from the coprocessor and the smart contracts, there is a Gateway smart contract which

runs on an Arbitrum L3 that mimics the permissions on the EVM-compatible chain. The

validators for this L3 are Key Management System (KMS) nodes, which each contain a secret

share of a private key. The public key is what all on-chain values are encrypted with, thus, the

KMS nodes can jointly decrypt the values (though no individual node can decrypt by itself).

Reencryption is similar to decryption, but adds an extra step to reencrypt that decrypted value

with a different public key which only a specific user knows.


To decrypt an encrypted value on-chain, a function is called on the EVM-compatible chain,

which emits an event. A relayer picks up this event and submits a decryption request to the

Gateway on L3, which checks the permissions of the decryption request. If that address has

the relevant permissions, the KMS nodes perform the Multi-Party Computation (MPC)

decryption of that value and the KMS nodes also sign their decryption. The relayer then obtains

this information from the L3 (which includes the signatures) and calls the EVM-compatible

chain, where a smart contract validates these signatures. The architectural diagram below

illustrates this process flow.


Zama Confidential Fungible Token Audit − System Overview − 5


This specific audit was focused on two contracts, a confidential ERC-20 token in

<mark>`ConfidentialFungibleToken.sol`</mark> <mark>,</mark> and a confidential wrapper for an existing non
confidential token in <mark>`ConfidentialFungibleTokenERC20Wrapper.sol`</mark> <mark>.</mark> Both token

contracts leverage the Zama <mark>`TFHE`</mark> library for encryption to ensure transaction privacy, which

allows for operations on encrypted values without revealing the actual amounts, ensuring the

confidentiality of token amounts during transfers. The token contracts also contain an

asynchronous operation for users to begin the disclosure process of their encrypted amounts,

which is subsequently picked up off-chain, decrypted, and finally relayed back on-chain,

finalizing the disclosure process.


Moreover, the contracts have ERC-1363-like functionality with a transfer-and-call pattern. The

wrapper token contact extends <mark>`ConfidentialFungibleToken`</mark> by taking an underlying

non-confidential ERC-20 token and wrapping the user-specified amount into a confidential

token. It also implements the <mark>`IERC1363Receiver`</mark> interface to allow users to transfer

ERC-1363 tokens directly to the wrapper with a callback to wrap the tokens.

## **Security Model and Trust** **Assumptions**


The Zama architecture relies on certain trust assumptions. First, users must trust that the

coprocessors are honestly performing their FHE operations on the encrypted data. There is no

validity proof submitted by these coprocessors and, thus, users are trusting that they are not

simply computing a set of arbitrary functions on the encrypted data, but rather the ones read

from the event. Secondly, users must trust that the KMS nodes are not colluding. Since each


Zama Confidential Fungible Token Audit − Security Model and Trust

Assumptions − 6


KMS node has a share of the private key, if enough of these nodes collude, they can decrypt

the encrypted data for themselves, which would lead to them learning all the secret values.


There is also a trust assumption that the coprocessors update the Gateway L3 with all

permanent permissions on L1. Without this, users would not be able to successfully decrypt or

reencrypt their values when needed. Similarly, it is trusted that the coprocessors correctly

verify the ZKP of encryption for all user inputs, such that they only allow correctly encrypted

inputs to be submitted on-chain.


A more subtle trust assumption is that the relayer submits the decryption requests to the L3

and also returns the decrypted data back to the EVM-compatible chain. While the relayer

cannot submit false data as the KMS node signatures are checked on-chain, refusal to submit

any requests could lead to a loss of liveness. However, this can be prevented by users running

their own relayer.

### **Privileged Roles**


The <mark>`Gateway`</mark> contract has a privileged role as it is the only address that can finalize the

disclosure of an encrypted amount for a confidential token. Similarly, the <mark>`Gateway`</mark> contract is

the only entity that can finalize the unwrapping of a wrapped confidential token, which includes

disclosing the encrypted amount and transferring that back to the unwrapped version of the

ERC-20.


Zama Confidential Fungible Token Audit − Security Model and Trust

Assumptions − 7


## **Low Severity**

### **L-01 Misleading Pragma**

The <u><mark>`[ConfidentialFungibleToken](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L3)`</mark></u> and the

<u><mark>`[ConfidentialFungibleTokenERC20Wrapper](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L3)`</mark></u> contracts have the following pragma:

<mark>`pragma solidity ^0.8.24;`</mark> <mark>.</mark> However, the code uses <mark>`require`</mark> with custom errors in

[multiple locations, for example here](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L65-L68) [and here, which was](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L84) <u>[introduced in Solidity 0.8.26.](https://soliditylang.org/blog/2024/05/21/solidity-0.8.26-release-announcement/)</u>

Therefore, this contract cannot be compiled with a version below <mark>`0.8.26`</mark> .


Consider correcting the pragma to start from version <mark>`0.8.26`</mark> <mark>.</mark>


**_Update:_** _[Resolved in pull request #33](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/33)_ _[at commit 38bd511.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/33/commits/38bd511babedd2970d16327e4d3fb8b347ef43fd)_

### **L-02 Misleading Documentation**


Throughout the codebase, multiple instances of misleading comments were identified:









[The comment in lines 65-66](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/interfaces/IConfidentialFungibleToken.sol#L65-L66) of <mark>`IConfidentialFungibleToken.sol`</mark> states that the

"caller must already be approved by ACL", but this should be changed to "allowed" as

the ACL does not do approvals.

[The comment in lines 84-85](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/interfaces/IConfidentialFungibleToken.sol#L84-L85) of <mark>`IConfidentialFungibleToken.sol`</mark> states that the

"caller must be already be approved by ACL", but this should be changed to "allowed"

as the ACL does not do approvals.



Consider revising the aforementioned comments to improve consistency and more accurately

reflect the implemented logic, making it easier for auditors and other parties examining the

code to understand what each section of code is designed to do.


**_Update:_** _[Resolved in pull request #34](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/34)_ _[at commit 57f40ac.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/34/commits/57f40ac68332784b82dd4034caed3bf7c4600be1)_

### **L-03 Deviation from ERC-1363 Specification**


The implementation of the <u><mark>`[_transferAndCall](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L276)`</mark></u> function deviates from the expected behavior

outlined in the ERC-1363 specification, particularly in its interaction with EOAs. According to

the current implementation, the <mark>`_transferAndCall`</mark> function invokes


Zama Confidential Fungible Token Audit − Low Severity − 8


<u><mark>`[checkOnERC1363TransferReceived](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/utils/ConfidentialFungibleTokenUtils.sol#L22)`</mark></u> <mark>,</mark> which subsequently calls

<mark>`onConfidentialTransferReceived`</mark> <mark>.</mark> [When this call is made to an EOA](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/utils/ConfidentialFungibleTokenUtils.sol#L29-L43) (which has not

delegated to a smart contract using ERC-7702), the operation results in a no-op (no operation),

effectively allowing the transaction to proceed without reverting.


This behavior contrasts with the guidance provided by the author of the ERC-1363

[specification in a discussion on the EIP-1363 pull request, where it is explicitly stated that](https://github.com/ethereum/eips/issues/1363)

<mark>`transferAndCall`</mark> "MUST revert if the recipient is an EOA address, ...". This clarification

implies that the intended behavior for transactions targeting EOAs is to fail, ensuring that

tokens are not transferred without the recipient contract's acknowledgment of the transfer.


To align with the ERC-1363 specification and the clarifications provided by its author, consider

modifying the implementation of <mark>`onConfidentialTransferReceived`</mark> to ensure that it

reverts when attempting to transfer tokens to an EOA, ensuring that it only succeeds when

interacting with contracts prepared to handle them, according to the ERC-1363 protocol.


**_Update:_** _Acknowledged, not resolved. The Solidity Contracts team stated:_


_We prefer to have transfers with callback to EOAs be no-ops, diverging from the_

_ERC-1363 standard. We will remove mentions to the standard given non-compliance._

### **L-04 Enhancement of the** **_tryGetAssetDecimals Function for Stricter** **Length Validation**


The <u><mark>`[_tryGetAssetDecimals](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L48)`</mark></u> function is designed to retrieve the decimals value from

ERC-20 tokens by making a <mark>`staticcall`</mark> to the token's decimals function. The current

implementation checks that the call was successful and that the length of the

<mark>`encodedDecimals`</mark> result is at least 32 bytes. This approach, while ensuring that the returned

data is not shorter than expected, does not account for scenarios where additional, potentially

irrelevant data is appended to a valid ABI-encoded <mark>`uint8`</mark> decimals value, thereby leaving

room for non-standard responses that still pass the check.


Consider adjusting the length check to enforce an exact length of 32 bytes for the

<mark>`encodedDecimals`</mark> result to enhance the robustness and predictability of the

<mark>`_tryGetAssetDecimals`</mark> function.


**_Update:_** _[Resolved in pull request #41](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/41)_ _[at commit 75cdc88.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/41/commits/75cdc88008424198fcd7fe11870fc145ca874073)_


Zama Confidential Fungible Token Audit − Low Severity − 9


## **Notes & Additional** **Information**

### **N-01 Superfluous Allowance**

In the <mark>`confidentialTransfer`</mark> function of <mark>`ConfidentialFungibleToken.sol`</mark> <mark>,</mark> the

<mark>`allowTransient`</mark> function is called on the <u><mark>`[transferred](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L125)`</mark></u> <u>[variable for](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L125)</u> <u><mark>`[msg.sender](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L125)`</mark></u> .

However, in the previous line of code that <u>calls</u> <u><mark>`[_transfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L124)`</mark></u> <mark>,</mark> the <mark>`msg.sender`</mark> is already

<u>[given a permanent allowance](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L324)</u> since the <mark>`msg.sender`</mark> is the <mark>`from`</mark> address in this case. Thus,

the <mark>`allowTransient`</mark> function call is unnecessary.


Furthermore, in the <mark>`_transferAndCall`</mark> function, the <mark>`allowTransient`</mark> function is called

on the <u><mark>`[sent](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L284)`</mark></u> <u>[variable for](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L284)</u> <u><mark>`[to](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L284)`</mark></u> <mark>.</mark> However, in the previous line of code that <u>calls</u> <u><mark>`[_transfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L283)`</mark></u>,

<mark>`to`</mark> is already <u>[given a permanent allowance](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L325)</u> as the <mark>`_transfer`</mark> function ensures that the <mark>`to`</mark>

address <u>[is not the zero address.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L272)</u>


Consider removing both of the <mark>`allowTransient`</mark> calls as they are superfluous.


**_Update:_** _[Resolved in pull request #32](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/32)_ _[at commit 96e07c2.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/32/commits/96e07c284fa7715c4b9982d8fd5c873a6e8175e8)_

### **N-02 Lack of Getters for Decryption Requests**


In the implementations of <mark>`ConfidentialFungibleToken.sol`</mark> and

<mark>`ConfidentialFungibleTokenERC20Wrapper.sol`</mark> <mark>,</mark> there is a noticeable inconsistency in

the accessibility of certain storage variables. Specifically, while getters have been implemented

for most <mark>`private`</mark> storage variables, the <u><mark>`[_requestHandles](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L33)`</mark></u> variable in

<mark>`ConfidentialFungibleToken.sol`</mark> and the <u><mark>`[_receivers](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L29)`</mark></u> variable in

<mark>`ConfidentialFungibleTokenERC20Wrapper.sol`</mark> lack corresponding <mark>`public`</mark> getter

functions. This omission restricts external visibility into these variables, potentially limiting the

ability of external contracts or users to interact with or fully understand the state of these

contracts.


Consider implementing a <mark>`public`</mark> getter function for the <mark>`_requestHandles`</mark> and

<mark>`_receivers`</mark> variables. This would enhance transparency and allow external contracts and

interfaces to retrieve and display the current list of requests.


**_Update:_** _Acknowledged, not resolved. The Solidity Contracts team stated:_


Zama Confidential Fungible Token Audit − Notes & Additional Information −

10


_The PR won't be merged at the moment. We are unable to identify a valid usecase_

_where the getter would be utilized externally or overridden._

### **N-03 Inconsistent Order Within a Contract**


The <u><mark>`[ConfidentialFungibleTokenERC20Wrapper](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol)`</mark></u> <u>contract</u> deviates from the Solidity

Style Guide due to having an inconsistent ordering of functions. Concretely, it has a <mark>`private`</mark>

function before the <mark>`public`</mark> ones.


To improve the project's overall legibility, consider standardizing ordering throughout the

codebase as recommended by the <u>[Solidity Style Guide](https://docs.soliditylang.org/en/latest/style-guide.html#order-of-layout)</u> [(Order of functions).](https://docs.soliditylang.org/en/latest/style-guide.html#order-of-functions)


**_Update:_** _[Resolved in pull request #35](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/35)_ _[at commit 5bc44fc.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/35/commits/5bc44fcb4632ec672bc53edbbdad6b26949a7f33)_

### **N-04 Inconsistent Library Syntax Usage**


There is an observable inconsistency in the syntax used for invoking library functions.

Specifically, the manner in which library functions are called varies between different files,

leading to a lack of uniformity across the codebase. For instance, in

<mark>`ConfidentialFungibleTokenUtils.sol`</mark> <mark>,</mark> library functions are called using the syntax

<u><mark>`[x.asEbool()](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/utils/ConfidentialFungibleTokenUtils.sol#L44)`</mark></u> <mark>.</mark> Conversely, in <mark>`TFHESafeMath.sol`</mark> <mark>,</mark> the syntax used is <u><mark>`[TFHE.asEbool()](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/utils/TFHESafeMath.sol#L18)`</mark></u> .

[In addition, in the Zama example ERC-20, the syntax follows the use of prefixing the library](https://github.com/zama-ai/fhevm-backend/blob/18346fab41b298259b002eaa98c1b996ccaf49da/contracts/examples/EncryptedERC20.sol)

name. This discrepancy in syntax style not only hampers readability but also increases the

cognitive load on developers and auditors trying to understand or review the code.


Consider standardizing the syntax for library function calls across all files using the prefixed

library name <mark>(</mark> <mark>`TFHE.asEbool()`</mark> <mark>)</mark> . Applying it consistently will improve the overall quality and

coherence of the code.


**_Update:_** _[Resolved in pull request #42](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/42)_ _[at commit 4015ae7.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/42/commits/4015ae73d85bab2ace8bb7e3dcf84ee3f7311729)_

### **N-05 Multiple Optimizable State Reads**


In <mark>`ConfidentialFungibleToken.sol`</mark> multiple opportunities for optimizing storage reads

were identified:









In <u><mark>`[finalizeDiscloseEncryptedAmount](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L245)`</mark></u> <mark>,</mark> the <mark>`_requestHandles`</mark> storage variable

is read three times.

In <u><mark>`[_update](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/token/ConfidentialFungibleToken.sol#L295)`</mark></u> <mark>,</mark> the <mark>`_balances[from]`</mark> storage variable is read twice.


Zama Confidential Fungible Token Audit − Notes & Additional Information −

11


Consider reducing SLOAD operations that consume unnecessary amounts of gas by caching

the values in a <mark>`memory`</mark> variable.


**_Update:_** _[Resolved in pull request #36](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/36)_ _[at commit 51a737a.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/51a737a61b1ac34a00e3bf6761c229b7e3293b7b)_


Zama Confidential Fungible Token Audit − Notes & Additional Information −

12


## **Conclusion**

The Zama Confidential Fungible Token contracts introduced the ability to have a confidential

token as well as confidentially wrap a non-confidential ERC-20. The Solidity Contracts team

and the Zama team are commended for addressing user needs by incorporating confidentiality

into tokens.


During the audit, particular care was taken to document edge cases, ensuring that integrators

are informed of potential risks when interacting with these contracts. Furthermore, permissions

were granted in a granular yet strict way, allowing only the necessary parties to be able to

decrypt and reencrypt data. Such efforts aim to create a more resilient codebase, recognizing

the role of these contracts as a foundational component within the blockchain ecosystem. The

Solidity Contracts team and the Zama team have demonstrated a strong commitment to

maximizing the security of these contracts, and the audit team is glad to have collaborated

with them on this milestone.


Zama Confidential Fungible Token Audit − Conclusion − 13


