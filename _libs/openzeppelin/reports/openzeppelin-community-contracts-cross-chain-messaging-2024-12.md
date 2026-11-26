### | security

# **OpenZeppelin** **Cross-Chain** **Messaging Audit**

#### **December 4, 2024**


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  3


Scope ____________________________________________________________________________  4


System Overview __________________________________________________________________  5

ERC-7786 5

Axelar Adapters 6


Security Model and Trust Assumptions _______________________________________________  6

Privileged Roles 7


Medium Severity ___________________________________________________________________  8

M-01 Function and Event Names Do Not Match the Latest Specification 8

M-02 Address Format Does Not Match the Specification 8


Low Severity ______________________________________________________________________  9

L-01 _processMessage May Not Receive the Verified Gateway Address 9

L-02 Missing Error Messages in require Statements 10


Notes & Additional Information ____________________________________________________ 10

N-01 Unused Imports 10

N-02 Inexplicit Error 11

N-03 Code Clarity 11

N-04 Misleading Documentation 12

N-05 Lack of Post-Processing Support for Gas Payments 12

N-06 Version Conflict With Custom Errors in require Statements 13

N-07 Typographical Errors 13

N-08 Usage of require Messages Is Outdated 14


Conclusion ______________________________________________________________________ 15


OpenZeppelin Cross-Chain Messaging Audit − Table of Contents − 2


## **Summary**

**Type** Library


**Timeline** From 2024-11-07
To 2024-11-13


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



0 (0 resolved)


0 (0 resolved)


2 (2 resolved)



**Total Issues** 12 (11 resolved)



**Low Severity Issues** 2 (2 resolved)



**Notes & Additional**
**Information**



8 (7 resolved)



OpenZeppelin Cross-Chain Messaging Audit − Summary − 3


## **Scope**

We audited the <u>[OpenZeppelin/openzeppelin-community-contracts](https://github.com/OpenZeppelin/openzeppelin-community-contracts)</u> repository at commit

<u>[12dd1d5. In scope were the following files:](https://github.com/OpenZeppelin/openzeppelin-community-contracts/tree/12dd1d500030b9455aa70fdd5cda2c640df49399)</u>

```
contracts
└── crosschain
├── axelar
│  ├── AxelarGatewayBase.sol
│  ├── AxelarGatewayDestination.sol
│  └── AxelarGatewaySource.sol
├── interfaces
│  └── draft-IERC7786.sol
└── utils
└── draft-ERC7786Receiver.sol

```

OpenZeppelin Cross-Chain Messaging Audit − Scope − 4


## **System Overview**

This audit focuses on the ERC-7786 standard and the Axelar Network adapters that implement

it.

### **ERC-7786**


<u>[ERC-7786](https://github.com/ethereum/ERCs/blob/b84079aae1f27095df23e349922e71c7bb3552d4/ERCS/erc-7786.md)</u> proposes a standard interface and workflow for smart contracts to send arbitrary

data through cross-chain messaging protocols. The goal is to enable interoperability between

the various existing cross-chain communication protocols, which currently have proprietary

interfaces.


The key aspects of the standard include:


    - **Message encoding:** Messages consist of a sender, receiver, payload, and attributes. The

sender and receiver are represented using <u>[CAIP-10](https://github.com/ChainAgnostic/CAIPs/blob/main/CAIPs/caip-10.md)</u> account identifiers, the payload is

opaque bytes, and attributes are extensible key-value pairs encoded as Solidity function

calls.

    - **Sending procedure:** A "Source Gateway" contract implements the sending interface,

allowing contracts to initiate message transfers through the <mark>`sendMessage`</mark> function.

Gateways may require post-processing steps before the message is effectively sent

(e.g., to cover gas costs).

    - **Receiving procedure:** The "Destination Gateway" is responsible for validating and

delivering messages to the receiver contract, which implements a standard

<mark>`executeMessage`</mark> function. For this purpose, Gateways can operate in either active or

passive mode. In active mode, the Gateway calls the receiver contract directly, while in

passive mode, anyone can call the receiver contract. In the latter case, the message is

validated through the standard <mark>`setMessageExecuted`</mark> function of the Gateway.

    - **Properties:** The underlying cross-chain protocols are expected to provide safety

(messages are only delivered if sent), liveness (messages are eventually delivered), and

potentially timeliness (bounded delivery time) guarantees in a trustless manner.


The standard aims to improve the composability and interoperability of cross-chain

applications by providing a common interface, while still allowing Gateways to expose their

unique features through extensible attributes. This should reduce vendor lock-in and enable

new cross-chain-native applications.


OpenZeppelin Cross-Chain Messaging Audit − System Overview − 5


### **Axelar Adapters**

Axelar is a proof-of-stake blockchain network that allows for secure cross-chain

communication between separate blockchains. This could involve making cross-chain token

transfers, calling a smart contract on another chain, or passing general, arbitrary messages

across chains.


Axelar Gateways enable communication between Axelar and its connected chains, and they

have two main functions. On the source chain where the message originates, the Gateway

enables initiating cross-chain message requests. On the destination chain where the message

is received, the Gateway enables the message to be executed and completes the cross-chain

protocol. On EVM chains, Gateways are smart contracts.


To make Axelar Gateways compatible with ERC-7786, a set of adapter contracts was

developed and reviewed during this audit:


   - The <u><mark>`[AxelarGatewaySource](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L17)`</mark></u> contract implements the <mark>`IERC7786GatewaySource`</mark>

interface, providing functionality for sending messages to a remote chain through the

Axelar Network via the <mark>`sendMessage`</mark> function.

   - The <u><mark>`[AxelarGatewayDestination](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L20)`</mark></u> contract implements both the

<mark>`IAxelarExecutable`</mark> and <mark>`IERC7786GatewayDestinationPassive`</mark> interfaces to

support both active and passive <u>[reception modes, as defined in ERC-7786.](https://github.com/ethereum/ERCs/blob/b84079aae1f27095df23e349922e71c7bb3552d4/ERCS/erc-7786.md#reception-procedure)</u>

   - The <u><mark>`[AxelarGatewayBase](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayBase.sol#L15)`</mark></u> contract serves as a base contract for the other two,

offering utility functions for mapping CAIP-2 chain identifiers to Axelar chain identifiers

and remote Gateway addresses.

## **Security Model and Trust** **Assumptions**


Auditing libraries requires a shift in focus due to their composability within blockchain

protocols. While the scope of an audit is typically limited to the code itself, the scope expands

when it comes to libraries because of their potential internal and external integrations. Libraries

act as foundational components for many protocols. This means that their security is

influenced not just by their internal robustness, but also by how they are utilized by integrators.

As a result, ensuring a library's security involves reviewing the code as well as anticipating its

various use cases and integration scenarios.


OpenZeppelin Cross-Chain Messaging Audit − Security Model and Trust

Assumptions − 6


In addition to these general library-related security considerations, the following potential risks

for integrators should also be taken into account:


   - The <u><mark>`[ERC7786Receiver](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/utils/draft-ERC7786Receiver.sol)`</mark></u> contract relies on a trust assumption regarding the Gateways,

enforced through <u><mark>`[_isKnownGateway](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/utils/draft-ERC7786Receiver.sol#L52)`</mark></u> <mark>.</mark> Gateways control which messages are

processed, so it is critical to ensure that the Gateway is trusted and that the underlying

cross-chain protocol is secure.

   - Attributes defined in ERC-7786 are encoded as Solidity functions, with the attribute key

represented by only 4 bytes. This design can lead to potential collisions, so developers

should remain cautious when handling attributes to mitigate this risk.

   - The <u>[Security Considerations](https://github.com/ethereum/ERCs/blob/b84079aae1f27095df23e349922e71c7bb3552d4/ERCS/erc-7786.md#security-considerations)</u> section of ERC-7786 outlines the ambiguities related to

CAIP-2 and CAIP-10 identifiers. Developers should be aware that these IDs are not

inherently unique and must be validated before use to avoid inconsistencies.

   - Developers should review and adhere to the <u>[repository's security guidelines.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/tree/12dd1d500030b9455aa70fdd5cda2c640df49399?tab=readme-ov-file#security)</u>

### **Privileged Roles**


There is only one privileged role in the codebase, which is the owner of the

<u><mark>`[AxelarGatewayBase](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayBase.sol)`</mark></u> contract. This role has the authority to register chain equivalences

between CAIP-2 and Axelar chain identifier strings, as well as to assign the remote Gateway

address for each CAIP-2 string. These mappings are critical as they are used by the extended

<u><mark>`[AxelarGatewaySource](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol)`</mark></u> and <u><mark>`[AxelarGatewayDestination](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol)`</mark></u> contracts to ensure

interoperability between Axelar gateways and ERC-7786. We assume that the account in

charge of this role always acts in the intended way. Hence, any attacks or vulnerabilities

targeting this part of the system were not considered throughout this audit.


OpenZeppelin Cross-Chain Messaging Audit − Security Model and Trust

Assumptions − 7


## **Medium Severity**

### **M-01 Function and Event Names Do Not Match** **the Latest Specification**

The <u><mark>`[setExecutedMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/interfaces/draft-IERC7786.sol#L71)`</mark></u> function in the <mark>`IERC7786GatewayDestinationPassive`</mark>

interface does not align with the <u>[current](https://github.com/ethereum/ERCs/blob/b84079aae1f27095df23e349922e71c7bb3552d4/ERCS/erc-7786.md#passive-mode)</u> or <u>[previous](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/technical-docs/erc-yyyy.md#passive-mode)</u> naming conventions specified in

ERC-7786. Additionally, in the current standard, the <u><mark>`[receiveMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/interfaces/draft-IERC7786.sol#L91)`</mark></u> function is <u>[specified](https://github.com/ethereum/ERCs/blob/b84079aae1f27095df23e349922e71c7bb3552d4/ERCS/erc-7786.md#reception-procedure)</u>

as <mark>`executeMessage`</mark> <mark>,</mark> while the <mark>`MessageCreated`</mark> and <mark>`MessageSent`</mark> <u>[events](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/interfaces/draft-IERC7786.sol#L11-L28)</u> have been

merged into a single <u><mark>`[MessagePosted](https://github.com/ethereum/ERCs/blob/b84079aae1f27095df23e349922e71c7bb3552d4/ERCS/erc-7786.md#sending-procedure)`</mark></u> event. These mismatches prevent contracts

implementing these interfaces from being ERC-7786-compliant, thereby impacting

interoperability.


Consider renaming the <mark>`setExecutedMessage`</mark> and <mark>`receiveMessage`</mark> functions to align

with the latest ERC-7786 specification. Similarly, consider replacing the <mark>`MessageCreated`</mark>

and <mark>`MessageSent`</mark> events with the unified <mark>`MessagePosted`</mark> event, and ensure that all

[references to outdated names in docstrings [1, 2, 3] are updated for consistency.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L17C82-L17C100)


**_Update:_** _Resolved in_ _<u>[pull request #22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22)</u>_ _at commit_ _<u>[5edcfcb.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22/commits/5edcfcb37b3cf713f941309fc9daa66dee4153ab)</u>_

### **M-02 Address Format Does Not Match the** **Specification**


The <mark>`AxelarGatewaySource`</mark> and <mark>`AxelarGatewayDestination`</mark> contracts implement

ERC-7786 Gateway adapters for the Axelar Network. However, these contracts deviate from

the standard in their handling of account addresses:


   - The <u><mark>`[sendMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L26)`</mark></u> function currently takes a raw <mark>`receiver`</mark> address instead of the

<u>[expected](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/technical-docs/erc-yyyy.md#source-gateway)</u> CAIP-10 identifier.

   - The <u><mark>`[setExecutedMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L25)`</mark></u> and <u><mark>`[receiveMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/utils/draft-ERC7786Receiver.sol#L24)`</mark></u> functions take a <mark>`sender`</mark>

[argument that is expected to be in CAIP-10 format according to the standard [1, 2].](https://github.com/ethereum/ERCs/blob/b84079aae1f27095df23e349922e71c7bb3552d4/ERCS/erc-7786.md#passive-mode)

However, the sender information is <u>[encoded as an address string](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L36-L37)</u> by the source Gateway.

Consequently, in both <u>[active](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L73-L88)</u> and <u>[passive](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/utils/draft-ERC7786Receiver.sol#L41)</u> modes, users must provide the <mark>`sender`</mark> in an

incorrect format to pass validation, which violates the standard.


OpenZeppelin Cross-Chain Messaging Audit − Medium Severity − 8


To align with ERC-7786 and ensure interoperability, consider updating the <u><mark>`[sendMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L43)`</mark></u> <mark>,</mark>

<u><mark>`[setExecutedMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L38)`</mark></u> <mark>,</mark> and <u><mark>`[_execute](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L84)`</mark></u> functions to work with a CAIP-10 identifier for

<mark>`receiver`</mark> addresses. In addition, within <mark>`sendMessage`</mark> <mark>,</mark> consider including the CAIP-10
formatted <mark>`sender`</mark> address in the message payload rather than the raw address.


**_Update:_** _Resolved in_ _<u>[pull request #22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22)</u>_ _at commit_ _<u>[5edcfcb. The intention of the function](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22/commits/5edcfcb37b3cf713f941309fc9daa66dee4153ab)</u>_

_arguments was clarified with additional documentation. The Contracts team stated:_


_CAIP-10 string contains two components, the_ _<mark>`chain_id`</mark>_ _and the_

_<mark>`account_address`</mark>_ _<mark>.</mark>_ _When joined together, you get the_ _<mark>`account_id`</mark>_

```
  account_id: chain_id + ":" + account_address chain_id: [-a-z0-9]
  {3,8}:[-_a-zA-Z0-9]{1,32} (See [CAIP-2][]) account_address: [-.
  %a-zA-Z0-9]{1,128}

```

_in the sendMessage function, we take the destinationChain and receiver as two strings,_

_that correspond to these two subcomponents. The alternative would be to use a single-_

_input parameter that if the joined CAIP-10 identifier._


_It is documented in the ERC document that the second field is the_ _<mark>`CAIP-10 account`</mark>_

_<mark>`address`</mark>_ _<mark>.</mark>_ _Having the full CAIP-10 account id in the second field would imply_

_duplication of the_ _<mark>`chain_id`</mark>_ _part, with possible inconsistency._

## **Low Severity**

### **L-01 _processMessage May Not Receive the** **Verified Gateway Address**


The <u><mark>`[_processMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/utils/draft-ERC7786Receiver.sol#L55)`</mark></u> function of the <mark>`ERC7786Receiver`</mark> contract handles the logic for

executing cross-chain messages and takes <mark>`gateway`</mark> as its first argument. This <mark>`gateway`</mark>

address should correspond to the contract validated as a known Gateway in

<u><mark>`[receiveMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/utils/draft-ERC7786Receiver.sol#L24)`</mark></u> <mark>.</mark> However, if the Gateway operates in <u>[active mode,](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/technical-docs/erc-yyyy.md#active-mode)</u> <mark>`gateway`</mark> could be set

to <mark>`address(0)`</mark> <mark>.</mark> Consequently, <mark>`_processMessage`</mark> would lack access to this address,

which may be required for its operations.


To ensure that <mark>`_processMessage`</mark> has the necessary Gateway context, consider setting

<mark>`gateway`</mark> to <mark>`msg.sender`</mark> when the Gateway is in active mode.


OpenZeppelin Cross-Chain Messaging Audit − Low Severity − 9


**_Update:_** _Resolved, this is not an issue. The gateway address shall be retrieved as_

_<mark>`msg.sender`</mark>_ _when the_ _<mark>`gateway`</mark>_ _argument indicates active mode through_ _<mark>`address(0)`</mark>_ _._

_The Contracts team stated:_


_This is by design of the ERC. In active mode, it is said that:_ _<mark>`The arguments`</mark>_
```
  `gateway` and `gatewayMessageKey` are unused in active mode and
  SHOULD be zero and empty respectively.

### **L-02 Missing Error Messages in require** **Statements**

```

Within <mark>`AxelarGatewayBase.sol`</mark> <mark>,</mark> there are two <mark>`require`</mark> statements that lack error

messages:


   - The <mark>`require`</mark> statement in <u>[line 50](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayBase.sol#L50)</u>

   - The <mark>`require`</mark> statement in <u>[line 58](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayBase.sol#L58)</u>


Consider throwing custom errors in <mark>`require`</mark> statements to improve the overall code clarity

and facilitate troubleshooting whenever a requirement is not satisfied.


**_Update:_** _Resolved in_ _<u>[pull request #22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22)</u>_ _at commit_ _<u>[c07671e.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22/commits/c07671ec2e42516ea3199b7c694a4966aab5ef1b)</u>_

## **Notes & Additional** **Information**

### **N-01 Unused Imports**


Having unused imports can negatively affect the readability and clarity of the codebase. Within

<u><mark>`[AxelarGatewayDestination.sol](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol)`</mark></u> <mark>,</mark> the <u><mark>`[CAIP2](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L6)`</mark></u> and <u><mark>`[CAIP10](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L7)`</mark></u> imports are unused.


Consider removing any unused imports to improve code clarity and maintainability.


**_Update:_** _Resolved in_ _<u>[pull request #22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22)</u>_ _at commit_ _<u>[00c5054.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22/commits/00c5054408ce7c69daa2a972a10d10608c627bda)</u>_


OpenZeppelin Cross-Chain Messaging Audit − Notes & Additional

Information − 10


### **N-02 Inexplicit Error**

The <mark>`sendMessage`</mark> function of the <u><mark>`[AxelarGatewaySource](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol)`</mark></u> <u>contract</u> is not intended to

support any attributes as <u>[defined](https://github.com/ethereum/ERCs/blob/b84079aae1f27095df23e349922e71c7bb3552d4/ERCS/erc-7786.md#attributes)</u> in ERC-7786. Thus, if a <mark>`bytes`</mark> type attribute is provided, <u>[the](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L33)</u>

<u>[call reverts](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L33)</u> with the <mark>`UnsupportedAttribute`</mark> custom error, logging the first four bytes of the

first attribute. However, in case the first attribute is shorter than 4 bytes, attempting to slice the

first four bytes will cause a generic revert.


Consider adding a check for the attribute's length before processing the byte slice and

reverting with a specific error if the attribute length is insufficient.


**_Update:_** _Resolved in_ _<u>[pull request #22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22)</u>_ _at commit_ _<u>[b3d5990.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22/commits/b3d5990df181026bd540e7cc634e3b609810a10d)</u>_

### **N-03 Code Clarity**


Throughout the codebase, multiple opportunities for improving code clarity were identified:


   - The <u><mark>`[_remoteGateways](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayBase.sol#L28)`</mark></u> mapping maps from <mark>`string caip2`</mark> to <mark>`string`</mark>

<mark>`remoteGateway`</mark> <mark>.</mark> However, the expected format for <mark>`remoteGateway`</mark> is unclear.

According to the <u><mark>`[getRemoteGateway](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayBase.sol#L43)`</mark></u> function, it should be an address string.

   - The <u><mark>`[UnsupportedAttribute](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/interfaces/draft-IERC7786.sol#L31)`</mark></u> error and <u><mark>`[supportsAttribute](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/interfaces/draft-IERC7786.sol#L34)`</mark></u> function take the

<mark>`bytes4 selector`</mark> argument, while <u>[the standard](https://github.com/ethereum/ERCs/blob/b84079aae1f27095df23e349922e71c7bb3552d4/ERCS/erc-7786.md#sending-procedure)</u> refers to the argument as <mark>`bytes4`</mark>

<mark>`signature`</mark> <mark>.</mark> Given that the attributes are encoded in the manner of a Solidity function,

"selector" seems to be more accurate. Hence, consider updating the standard for

consistency.

   - The <u><mark>`[sendMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L26)`</mark></u> function currently returns a hardcoded 0 as the <mark>`outboxId`</mark> and

<u>[uses it](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L41)</u> when emitting the <mark>`MessageCreated`</mark> event. For improved clarity, consider

introducing an <mark>`outboxId`</mark> named return variable, explicitly initializing it to zero, and

using it as an argument for the event.


Consider applying the above recommendations to ensure a clearer and more maintainable

codebase that adheres to the implemented standard.


**_Update:_** _Resolved in_ _<u>[pull request #22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22)</u>_ _at commit_ _<u>[5edcfcb. The Contracts team stated:](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22/commits/5edcfcb37b3cf713f941309fc9daa66dee4153ab)</u>_


_The ERC was updated to mention bytes4 selector in the_ _<mark>`supportsAttribute`</mark>_

_function and the_ _<mark>`UnsupportedAttribute`</mark>_ _error._


OpenZeppelin Cross-Chain Messaging Audit − Notes & Additional

Information − 11


### **N-04 Misleading Documentation**

The <u>[documentation](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L55-L66)</u> for the <mark>`_execute`</mark> function is misleading regarding the <mark>`remoteAccount`</mark>

parameter. It first <u>[describes](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L61C29-L61C65)</u> <mark>`remoteAccount`</mark> as the sender of the cross-chain message, but

later contradicts this by suggesting <u>[the opposite.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L62C45-L62C85)</u>


For improved clarity, consider avoiding the term "sender" when describing both the Gateway

on the source chain and the user who requested the message to be sent. This would help

distinguish between the different entities involved and prevent confusion.


**_Update:_** _Resolved in_ _<u>[pull request #22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22)</u>_ _at commit_ _<u>[c31ff36.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22/commits/c31ff366a146a1d390b672752afadb562d41b3f4)</u>_

### **N-05 Lack of Post-Processing Support for Gas** **Payments**


In ERC-7786, after a sender invokes <u><mark>`[sendMessage](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L26)`</mark></u> <mark>,</mark> additional steps may be required by the

Gateways to make the message effective. This process, called <u>[post-processing, typically](https://github.com/ethereum/ERCs/blob/b84079aae1f27095df23e349922e71c7bb3552d4/ERCS/erc-7786.md#post-processing)</u>

includes actions such as processing a payment to cover the gas costs for executing the

message on the destination chain.


Currently, post-processing is not implemented in the <mark>`AxelarGatewaySource`</mark> contract. This

means that developers must interact with Axelar contracts directly to <u>[pay for the gas costs](https://docs.axelar.dev/dev/general-message-passing/overview/#on-source-chain)</u> on

the source chain. This is suboptimal, as it requires developers to navigate the adapter’s internal

logic and replicate the arguments <u>[used](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L51)</u> in the <mark>`callContract`</mark> function to <u>[pay for gas.](https://github.com/axelarnetwork/axelar-cgp-solidity/blob/c208d84cd5681976240e7e94ce5a77cca71325c6/contracts/gas-service/AxelarGasService.sol#L57)</u>


To improve the developer experience, consider implementing a post-processing function to

handle gas payments on the source chain. Alternatively, consider providing clear

documentation on how developers can use existing Axelar contracts directly to cover gas

costs.


**_Update:_** _Acknowledged, will resolve. Additional documentation around the adapter contracts_

_and gas payments is being prepared outside of the code. Furthermore, the Contracts team_

_stated:_


_The Axelar bridge is designed in such a way that the gas payment is handled by a third-_

_party contract (not the IAxelarGateway), and can be performed by anyone. The_

_<mark>`AxelarGatewaySource`</mark>_ _only passes the message details (intended by the sender) in_

_the_ _<mark>`IAxelarGateway.callContract`</mark>_


OpenZeppelin Cross-Chain Messaging Audit − Notes & Additional

Information − 12


_Gas payment is a separate operation that can be performed by anyone, either on-chain_

_or off-chain._


_Please note that ERC-7786 does not include any details about this post processing_

_step, other than leaving it open to the implementation. That is because many bridges_

_have very different ways to deal with that, and the ERC doesn't want to assume anything_

_about how this is handled by the underlying protocols._

### **N-06 Version Conflict With Custom Errors in** **require Statements**


In the <u><mark>`[AxelarGatewayBase](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayBase.sol#L15)`</mark></u> contract, the <u><mark>`[getEquivalentChain](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayBase.sol#L39)`</mark></u> and

<u><mark>`[getRemoteGateway](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayBase.sol#L45)`</mark></u> functions make use of a <mark>`require`</mark> statement that reverts with a custom

error on failure. However, this feature (using custom errors with <mark>`require`</mark> statements) has only

been available since <u>[Solidity version](https://soliditylang.org/blog/2024/05/21/solidity-0.8.26-release-announcement/#:~:text=Custom%20errors%20support%20in%20require)</u> <u><mark>`[0.8.26](https://soliditylang.org/blog/2024/05/21/solidity-0.8.26-release-announcement/#:~:text=Custom%20errors%20support%20in%20require)`</mark></u> <mark>,</mark> while the file's version has been specified as

<mark>`pragma solidity ^0.8.0`</mark> <mark>.</mark>


To be able to use custom errors with <mark>`require`</mark> statements, consider updating the pragma

statement to <mark>`^0.8.26`</mark> <mark>.</mark>


**_Update:_** _Resolved in_ _<u>[pull request #22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22)</u>_ _at commit_ _<u>[c07671e. The Contracts team stated:](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22/commits/c07671ec2e42516ea3199b7c694a4966aab5ef1b)</u>_


_The pragma was updated to 0.8.27._

### **N-07 Typographical Errors**


Throughout the codebase, multiple instances of typographical errors were identified:


   - In <mark>`draft-IERC7786.sol`</mark> <mark>:</mark>

      - In <u>[lines 13-14, "non standardized" should be "non-standardized".](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/interfaces/draft-IERC7786.sol#L13C114-L14C20)</u>

      - In <u>[line 25, "non zero" should be "non-zero".](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/interfaces/draft-IERC7786.sol#L25C100-L25C108)</u>

      - In <u>[line 65, "no-one" should be "no one".](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/interfaces/draft-IERC7786.sol#L65C80-L65C86)</u>

      - In <u>[line 81, "contracts" should be "contract".](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/interfaces/draft-IERC7786.sol#L81C43-L81C52)</u>




- In <mark>`draft-ERC7786Receiver.sol`</mark> <mark>:</mark>




- In <u>[line 11, "two function" should be "two functions".](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/utils/draft-ERC7786Receiver.sol#L11)</u>




- In <u>[line 51, "in" should be "is".](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/utils/draft-ERC7786Receiver.sol#L51C61-L51C63)</u>




- In <mark>`AxelarGatewaySource.sol`</mark> <mark>:</mark>




- In <u>[line 15, "using" should be "via" to avoid repetition.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L15C4-L15C9)</u>


OpenZeppelin Cross-Chain Messaging Audit − Notes & Additional

Information − 13


   - In <mark>`AxelarGatewayDestination.sol`</mark> <mark>:</mark>

      - In <u>[line 15, one occurrence of "implements" should be removed.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L15C17-L15C38)</u>


Consider fixing the above-listed typographical errors to improve the readability of the

codebase.


**_Update:_** _Resolved in_ _<u>[pull request #22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22)</u>_ _at commit_ _<u>[2501575.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22/commits/2501575c175e72468b735501a2a7e4b97239ef18)</u>_

### **N-08 Usage of require Messages Is Outdated**


Since Solidity version 0.8.4, custom errors provide a cleaner and more cost-efficient way to

explain to users why an operation failed. As such, it is generally cheaper to use custom errors

instead of <mark>`require`</mark> or <mark>`revert`</mark> strings. Throughout the codebase, multiple instances of

<mark>`require`</mark> strings were identified:


   - In <mark>`AxelarGatewayDestination.sol`</mark> <mark>,</mark> the <u><mark>`[require](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewayDestination.sol#L81)`</mark></u> statement with the "Invalid

origin gateway" string.

   - In <mark>`AxelarGatewaySource.sol`</mark> <mark>,</mark> the <u><mark>`[require](https://github.com/OpenZeppelin/openzeppelin-community-contracts/blob/12dd1d500030b9455aa70fdd5cda2c640df49399/contracts/crosschain/axelar/AxelarGatewaySource.sol#L32)`</mark></u> statement with the "Value not

supported" string.


For conciseness and gas savings, consider replacing <mark>`require`</mark> and <mark>`revert`</mark> strings with

custom errors.


**_Update:_** _Resolved in_ _<u>[pull request #22](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22)</u>_ _at commit_ _<u>[a67fa52.](https://github.com/OpenZeppelin/openzeppelin-community-contracts/pull/22/commits/a67fa5235f90f4936622c85a8ff5feb75f5ae66d)</u>_


OpenZeppelin Cross-Chain Messaging Audit − Notes & Additional

Information − 14


## **Conclusion**

ERC-7786 defines a standard interface and workflow for cross-chain communication,

extending beyond the Ethereum/EVM ecosystem. The adapter Gateway contracts for Axelar

were introduced to enable interoperability between existing Axelar Gateways and the new

standard.


During the audit, special attention was given to identifying potential risks for integrators to

ensure safe interaction with these contracts. These efforts aim to strengthen the codebase,

recognizing its importance as a foundational component of the blockchain ecosystem. The

Contracts team has shown a strong commitment to enhancing the library's utility and security,

and we appreciate the opportunity to collaborate with them on this milestone.


OpenZeppelin Cross-Chain Messaging Audit − Conclusion − 15


