### | security

# **Zama** **Confidential** **Vesting Wallet** **and Voting Audit**

#### **August 12, 2025**


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  4


Scope ____________________________________________________________________________  5


System Overview __________________________________________________________________  6


Security Model and Trust Assumptions _______________________________________________  6

Assumptions When Using the Library 7


Critical Severity ____________________________________________________________________  8

C-01 Invalid Return Value on Transfers With Callback 8


High Severity ______________________________________________________________________  9

H-01 Wallet Can Vest Ahead of Schedule Due to Overflow 9


Medium Severity _________________________________________________________________ 10

M-01 Inconsistent and Error-Prone Initialization Functions 10

M-02 Over-Minting When Wrapping Fee-on-Transfer Tokens 10

M-03 Underflow in Releasable Calculation When Combined with Executor‑Based Staking 11

M-04 Delegatees Can Deduce the Balances of Their Delegators 11


Low Severity ____________________________________________________________________ 12

L-01 Flipped Event Parameter 12

L-02 User Unable to View Vesting Amount Without Release 12

L-03 Lack of Checks-Effects-Interactions (CEI) Ordering 13

L-04 Wallet Factory Lacks Support for Custom Wallet Implementations 13

L-05 Lack of Overflow and Underflow Checks in _transferVotingUnits 14

L-06 Different Pragma Directives Being Used 14

L-07 Missing and Misleading Documentation 15

L-08 Ambiguous Call to Parent Contract 16

L-09 Funds Can Be Lost Due to Incorrect Input Parameters 16

L-10 Potential Lack of Uniqueness of Salt 17


Notes & Additional Information ____________________________________________________ 17

N-01 Assembly Blocks Can Be Marked as memory-safe 17

N-02 Inconsistency in Data Types 18

N-03 Unused Error 18

N-04 Use Bit Shifting Instead of Multiplication 19

N-05 ConfidentialFungibleTokenERC20Wrapper Assumes 18 Decimals for Tokens 19


Zama Confidential Vesting Wallet and Voting Audit − Table of Contents − 2


Conclusion ______________________________________________________________________ 20


Zama Confidential Vesting Wallet and Voting Audit − Table of Contents − 3


## **Summary**

**Type** Library


**Timeline** From 2025-07-14
To 2025-07-25


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



1 (1 resolved)


1 (1 resolved)


4 (4 resolved)



**Total Issues** 21 (15 resolved, 1 partially resolved)



**Low Severity Issues** 10 (6 resolved)



**Notes & Additional**
**Information**



5 (3 resolved, 1 partially resolved)



Zama Confidential Vesting Wallet and Voting Audit − Summary − 4


## **Scope**

[OpenZeppelin audited the OpenZeppelin/openzeppelin-confidential-contracts](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts) repository at

[commit 432762c. This commit was diffed against commit](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/tree/432762c667f68c34bb759838e460601d603300d5) <u>[71202e4](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/tree/71202e4b38786097fbe2e2d190940d32eda1fd69)</u> and all new files were fully

audited. The contents of the <mark>`temporary-Checkpoints.sol`</mark> file had been copied over from

the <mark>`Checkpoints.sol`</mark> [file in OpenZeppelin/openzeppelin-contracts](https://github.com/OpenZeppelin/openzeppelin-contracts) repository, and the diff

[for this file at commit b84db20](https://github.com/OpenZeppelin/openzeppelin-contracts/commit/b84db20fb2e3fe69837903cedb7bb374204152e6) was audited.


In scope were the following files:

```
contracts
├── finance
│  ├── ERC7821WithExecutor.sol
│  ├── VestingWalletCliffConfidential.sol
│  ├── VestingWalletConfidential.sol
│  └── VestingWalletConfidentialFactory.sol
├── governance
│  └── utils/VotesConfidential.sol
├── interfaces
│  ├── IConfidentialFungibleToken.sol
│  └── IConfidentialFungibleTokenReceiver.sol
├── token
│  ├── extensions
│  │  ├── ConfidentialFungibleTokenERC20Wrapper.sol
│  │  └── ConfidentialFungibleTokenVotes.sol
│  ├── utils
│  │  └── ConfidentialFungibleTokenUtils.sol
│  └── ConfidentialFungibleToken.sol
└── utils
├── structs
│  ├── CheckpointsConfidential.sol
│  └── temporary-Checkpoints.sol
└── TFHESafeMath.sol

```

The final state of the audited codebase, including all implemented resolutions, is reflected in

[commit edda7dd.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/edda7dd2c318fc736f022e47b03c00ad52af4312)


Zama Confidential Vesting Wallet and Voting Audit − Scope − 5


## **System Overview**

Zama's architecture integrates a Fully Homomorphic Encryption (FHE) coprocessor with an

EVM-compatible blockchain to bring confidentiality to smart contracts. This audit focuses on

updates to the confidential fungible token and a new suite of confidential contracts for vesting

and voting, all built using Zama's FHE technology. Key changes to the confidential fungible

token include a reduction in decimal precision from 9 to 6 and the integration of the latest

Zama library and system.


The vesting contracts enable the creation of confidential vesting schedules, where the token

amount is encrypted and released to the beneficiary over time. The base contract supports

linear vesting by default, while the <mark>`VestingWalletCliffConfidential`</mark> variant introduces

a cliff-based release mechanism. These contracts have been designed to be deployed as

clones via the <mark>`VestingWalletConfidentialFactory`</mark> contract. Although optional, they

are intended to support the staking functionality. To facilitate this, the

<mark>`ERC7821WithExecutor`</mark> contract permits a privileged entity to transfer tokens from the

vesting wallet to a staking contract.


The audit also covers confidential voting contracts. The <mark>`VotesConfidential`</mark> contract

tracks encrypted vote balances, including delegated votes. It is designed to work alongside a

token contract, such as <mark>`ConfidentialFungibleTokenVotes`</mark> <mark>,</mark> which inherits from the

<mark>`ConfidentialFungibleToken`</mark> contract. Supporting libraries and interfaces were also

reviewed as part of this audit.

## **Security Model and Trust** **Assumptions**


As noted in previous audits, the Zama architecture depends on trust assumptions regarding

the Zama coprocessors and the KMS nodes. Specifically, it is assumed that the coprocessors

have correctly updated the Gateway (on the Arbitrum chain) with all permanent permissions on

L1. Additionally, there is an implicit assumption that the coprocessors correctly verify the zero

Zama Confidential Vesting Wallet and Voting Audit − System Overview − 6


knowledge proofs (ZKPs) of encryption for all user inputs, ensuring that only properly

encrypted inputs are allowed to be submitted on-chain.


Regarding the vesting contracts, it is assumed that the executor is a trusted party that can

move tokens from the vesting wallet to a staking contract. The executor is trusted to only

perform staking and unstaking and not to make arbitrary transfers to bypass the vesting

schedule.

### **Assumptions When Using the Library**


The confidential contracts under review have been designed as a library for other projects to

build upon. As a result, it is important for any project looking to use these contracts to be able

to use them in the manner that they have been designed, paying particular attention to Zama's

FHE coprocessing architecture. As mentioned previously, the coprocessor architecture involves

symbolic execution, meaning that the FHE operations are not conducted synchronously in a

transaction, but later on off-chain. Consequently, oftentimes the design patterns for a failure do

not include a <mark>`revert`</mark> during the transaction (as the actual computation is performed later off
chain), but rather an <mark>`FHE.select`</mark> that will perform a no-op.


This must be taken into careful consideration, as "failed transactions" still often result in a

completed transaction. Special care must be taken when calling multiple functions or

performing multiple operations in the same transaction. For example, it is possible that the first

operation succeeds, while the second one fails, and it is important to rollback the first

operation (or any previous operations if more than two) in order to maintain a consistent state.


Furthermore, it is important to consider the role of allowance when using these contracts. Any

contracts that require permission to perform FHE operations on any handles owned by other

contracts must be granted permission. For example, the <mark>`VotesConfidential`</mark> contract

keeps track of the voting power for different addresses and has an allowance on all of these

handles. However, a governance contract that would need to access the voting power stored

in this <mark>`VotesConfidential`</mark> contract would need allowance for these handles as well to be

able to sum up the total amount of votes for a certain proposal. If this is the desired behavior,

this granting of allowance must be explicitly handled in the child contract that is inheriting from

<mark>`VotesConfidential`</mark> <mark>.</mark>


Zama Confidential Vesting Wallet and Voting Audit − Security Model and

Trust Assumptions − 7


## **Critical Severity**

### **C-01 Invalid Return Value on Transfers With** **Callback**

The <mark>`confidentialTransferAndCall`</mark> and <mark>`confidentialTransferFromAndCall`</mark>

functions use the <mark>`internal`</mark> <u><mark>`[_transferAndCall](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L259-L277)`</mark></u> <u>function. This function incorrectly returns</u>

zero on successful non-zero transfers if the recipient transfers tokens out during the on
received call. This results in the external-facing functions also incorrectly returning zero.


This happens because <mark>`_transferAndCall`</mark> first <u>[optimistically transfers the tokens](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L266)</u> before

invoking <u><mark>`[checkOnTransferReceived](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L270)`</mark></u> <mark>,</mark> which in turn calls the

<u><mark>`[onConfidentialTransferReceived](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/utils/ConfidentialFungibleTokenUtils.sol#L30)`</mark></u> <u>function of the recipient. The recipient then returns a</u>

boolean value of their choosing. If the returned boolean is <mark>`false`</mark> <mark>,</mark> [the computed transferred](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L272)

<u>[amount is zero, and the initial transferred amount is](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L272)</u> <u>[refunded.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L276)</u>


The issue arises when the recipient transfers the tokens out in the middle of the

<mark>`onConfidentialTransferReceived`</mark> call to another address (possibly one that they

control) and returns <mark>`false`</mark> <mark>.</mark> As such, the computed transferred amount will be zero, and the

refund will be attempted to be processed. However, as the recipient's balance is now less than

the initial transferred amount since they have already transferred out their tokens, the <u>[refund](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L290)</u>

<u>[will silently fail](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L290)</u> (in other words, will refund 0 tokens).


The code, as it is currently written, assumes that the refund can never fail. Hence, it does not

check if the refund was successful. Since the tokens are not refunded to the sender, the

recipient is able to keep the tokens (in the other address), while <u>[returning zero as the](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L296)</u>

<u>[transferred amount, which is then propagated to the](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L296)</u> <u>[calling functions. This behavior can be](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L264)</u>

abused if any contract relies on the return value of the transfer functions.


Consider checking the return value from the refund and setting the <mark>`transferred`</mark> amount to

the original <mark>`sent`</mark> value if there was nothing refunded.


**_Update:_** _[Resolved in pull request #118](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/118)_ _[and applied at commit 2100c93.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/2100c9360bd8f62fcc095d60289a1a2790ec4207)_


Zama Confidential Vesting Wallet and Voting Audit − Critical Severity − 8


## **High Severity**

### **H-01 Wallet Can Vest Ahead of Schedule Due to** **Overflow**

This <mark>`VestingWalletConfidential`</mark> contract tracks the cumulative released amount of

each token in a storage variable of type <mark>`euint64`</mark> <mark>.</mark> When the released tokens are sent back

into the vesting wallet (for example, by the owner) and released again, the contract <u>[blindly](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L79)</u>

<u>[increments](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L79)</u> the released counter without detecting overflow.


As <mark>`euint64`</mark> can wrap around its maximum value, an owner can cycle tokens back into the

wallet and trigger multiple <mark>`release()`</mark> calls to overflow the released counter. Once the

counter wraps, subsequent vesting calculations treat the released amount as a small number,

allowing tokens to vest ahead of schedule.


Consider the following scenario:



1.

2.


3.


4.


5.



At 75% elapsed time, the wallet holds its max <mark>`euint64`</mark> balance and has released zero.

Calling <mark>`release()`</mark> moves 75% of the tokens out (the wallet now has 25% of the

tokens, with 75% still released).

Owner transfers 35% back in (the wallet now has 60% of the tokens, with 75% having

been released).

Calling <mark>`release()`</mark> again computes (60% + 75%) × 75% - 75% = 26.25%, updating

released to 101.25%, which overflows to 1.25%.

A third <mark>`release()`</mark> then vests (33.75% + 1.25%) × 75% - 1.25% = 25%, giving the

owner a total of 91%—far above the intended 75%.



By wrapping the released counter, the owner gains an extra 16% of tokens ahead of schedule.


Consider storing and manipulating the released amount in a <mark>`euint128`</mark> container. This change

ensures that the released counter remains monotonic and preserves the integrity of the vesting

schedule.


**_Update:_** _[Resolved in pull request #120](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/120)_ _[and applied at commit 54e322d](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/54e322d555917e21b68042c755e91b02060bba48)_ _[and in pull request](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/149)_

_<u>[#149](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/149)</u>_ _[and applied at commit edda7dd.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/edda7dd2c318fc736f022e47b03c00ad52af4312)_


Zama Confidential Vesting Wallet and Voting Audit − High Severity − 9


## **Medium Severity**

### **M-01 Inconsistent and Error-Prone Initialization** **Functions**

<u>[The base wallet initializer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L103)</u> performs chained initialization by invoking the initializer of the

inherited <mark>`OwnableUpgradeable`</mark> [contract. In contrast, the cliff wallet initializer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletCliffConfidential.sol#L36) performs

unchained initialization and does not invoke the initializer of the inherited base wallet contract.

Furthermore, both initializers (the one in the base wallet and the cliff wallet) use identical

naming conventions (do not contain the word "unchained") even though they have different

behaviors. This inconsistency creates both limitations and potential errors.


The lack of a chained initialization function in the cliff wallet contract is particularly problematic

because the initialization behavior is order-dependent. As such, if a wallet implementation were

to call the cliff wallet initializer before the base wallet initializer, it would result in a revert <u>[due to](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletCliffConfidential.sol#L38)</u>

<u>[unset variables. While the mock wallet implementation calls the initializers in the correct order,](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletCliffConfidential.sol#L38)</u>

other implementations could easily mix up the sequence.


Consider implementing both chained and unchained initializers in both abstract wallet

contracts, with explicit names that differentiate between the two approaches. Also consider

using and recommending the use of the chained initializer in contracts that inherit from the cliff

wallet.


**_Update:_** _[Resolved in pull request #119](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/119)_ _[and applied at commit 6531d44.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/6531d44c678ecb99bc791c85ff7c5d9f6a5c8e2f)_

### **M-02 Over-Minting When Wrapping Fee-on-** **Transfer Tokens**


In the <u><mark>`[wrap](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L92)`</mark></u> <u>function of</u> <u><mark>`[ConfidentialFungibleTokenERC20Wrapper.sol](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L92)`</mark></u> <mark>,</mark> the contract

transfers <mark>`amount - (amount % rate())`</mark> underlying tokens from the user to the wrapper

contract. However, later on in the same function, tokens are minted as if the <u>[full amount had](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L95)</u>

<u>[been received. While this logic may hold for standard tokens, in the case of fee-on-transfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L95)</u>

tokens, the wrapper will receive fewer underlying tokens than it is minting. This would break

the peg and render the wrapper insolvent if everyone tried to unwrap.


Consider adding documentation that fee-on-transfer or other deflationary-type tokens are not

supported by this wrapper.


Zama Confidential Vesting Wallet and Voting Audit − Medium Severity − 10


**_Update:_** _[Resolved in pull request #134](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/134)_ _[and applied at commit d17caee.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/d17caee1432e315c90a23327f986608cd3439a81)_

### **M-03 Underflow in Releasable Calculation When** **Combined with Executor‑Based Staking**


This <mark>`VestingWalletConfidential`</mark> contract is intended to operate alongside

<u><mark>`[ERC7821WithExecutor](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/ERC7821WithExecutor.sol#L11)`</mark></u> <mark>,</mark> which grants an executor permission to move tokens out of the

vesting wallet for activities such as staking. When the executor withdraws tokens that have not

yet vested, the on‑chain balance decreases while the vesting schedule’s historical allocation

remains unchanged.


[The linear vesting schedule computes vested tokens by multiplying the total allocation by the](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L121)

<u>[fraction of elapsed time. If an executor withdrawal or negative rebase reduces the balance](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L121)</u>

below the already released amount, the computed vested amount becomes smaller than the

released amount, <u>[resulting in an underflow.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L66)</u>


Underflow in this context always yields a result that exceeds the contract's actual balance.

[This means that the confidential token contract transfers zero, leaving all state unchanged.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L77)

While this behavior prevents unintended token movements, relying on the token transfer failure

undermines the semantic guarantee of a non‑negative releasable amount and could mask

genuine balance inconsistencies.


To enforce correct behavior at the point of calculation, consider performing the <u>[subtraction](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L66)</u>

using the <mark>`tryDecrease`</mark> function from the <mark>`TFHESafeMath`</mark> library.


**_Update:_** _[Resolved in pull request #122](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/122)_ _[and applied at commit 2606fc2.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/2606fc2e99a72165c66460c03939ac85e01e2425)_

### **M-04 Delegatees Can Deduce the Balances of** **Their Delegators**


The <mark>`VotesConfidential`</mark> contract records encrypted vote balances and checkpoints for

each delegate. When delegation changes occur, whether via token transfers or explicit

<mark>`delegate`</mark> calls, the contract updates both the old and new delegate checkpoints and

automatically grants each party the permission to decrypt its own updated balance. Since a

delegatee can decrypt its checkpoint after every move, it can observe exactly how much its

own balance has changed. In the context of <mark>`ConfidentialFungibleTokenVotes`</mark> <mark>,</mark> this

means that the delegatee would know all the balances and balance changes of its delegators.


Zama Confidential Vesting Wallet and Voting Audit − Medium Severity − 11


Consider removing both <mark>`FHE.allow()`</mark> invocations in the <u><mark>`[_moveDelegateVotes](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/governance/utils/VotesConfidential.sol#L164-L184)`</mark></u> <u>function</u>

and deferring any decision to reveal individual or aggregate balances to the inheriting contract.


**_Update:_** _[Resolved in pull request #143](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/143)_ _[and applied at commit a713b1f. The team stated:](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/a713b1f2fdba134526e0ed9c5cee649ce7ca6782)_


_Default allowances have been removed and can be re-added as necessary by the_

_developer via the_ _<mark>`HandleAccessManager`</mark>_ _<mark>.</mark>_

## **Low Severity**

### **L-01 Flipped Event Parameter**


The <u><mark>`[VestingWalletConfidentialCreated](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L38-L45)`</mark></u> <u>event</u> takes in six parameters, starting with

<mark>`vestingWalletConfidential`</mark> and <mark>`beneficiary`</mark> <mark>.</mark> However, in the

<mark>`createVestingWalletConfidential`</mark> function, the event is emitted starting with

<u><mark>`[beneficiary](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L142-L143)`</mark></u> <u>followed by the</u> <u><mark>`[vestingWalletConfidentialAddress](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L142-L143)`</mark></u> <mark>,</mark> which might

mislead a service reading the events as the two fields are flipped.


Consider switching the order in the event emission to have the first input be

<mark>`vestingWalletConfidentialAddress`</mark> and the second one <mark>`beneficiary`</mark> <mark>.</mark>


**_Update:_** _[Resolved in pull request #121](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/121)_ _[and applied at commit 4ffb93a. The team stated:](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/4ffb93a05ec42addccca7d3d196c014b4f1b0356)_


_Note that the event was modified later--it now only has 2 parameters._

### **L-02 User Unable to View Vesting Amount** **Without Release**


The <u><mark>`[VestingWalletConfidential](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol)`</mark></u> <u>contract</u> is meant to be deployed using a clone, which

sends it tokens that are then slowly able to be released to a user according to a vesting

schedule. Since the vesting wallet is the address that is <u>[funded with tokens using](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L90-L94)</u>

<u><mark>`[confidentialTransferFrom](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L90-L94)`</mark></u> <mark>,</mark> it will have allow permissions for the tokens. However, since

the user (owner) will be at a different address, they do not have allow permissions and will be

unable to decrypt the total balance of the vesting wallet. This means that the user has no way

of knowing if the vesting wallet was funded with the correct amount as intended.


Consider implementing a separate function in <mark>`VestingWalletConfidential`</mark> that performs

an <mark>`FHE.allow`</mark> call to give the owner allow permissions for any arbitrary handle.


Zama Confidential Vesting Wallet and Voting Audit − Low Severity − 12


**_Update:_** _[Resolved in pull request #143](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/143)_ _[and applied at commit a713b1f. The team stated:](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/a713b1f2fdba134526e0ed9c5cee649ce7ca6782)_


_The_ _<mark>`HandleAccessManager`</mark>_ _can be used if this is a needed feature._

### **L-03 Lack of Checks-Effects-Interactions (CEI)** **Ordering**


The <u><mark>`[onTransferReceived](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L64-L83)`</mark></u> <u>function of</u>

<u><mark>`[ConfidentialFungibleTokenERC20Wrapper.sol](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L64-L83)`</mark></u> first performs a check, followed by a

transfer of the excess (if there is any), and then a mint. The external call in this function is

<u><mark>`[SafeERC20.safeTransfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L75)`</mark></u> <mark>,</mark> which is a defined function in the OpenZeppelin Contracts

library that involves calling the <u><mark>`[transfer](https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.4.0/contracts/token/ERC20/utils/SafeERC20.sol#L34)`</mark></u> <u>function</u> of the underlying token. This <mark>`transfer`</mark>

function could be arbitrarily malicious and cause reentrancy. However, it is assumed that the

wrapper contract trusts that the underlying contract is not malicious, as its sole purpose is to

be used as a confidential version of the underlying token.


Consider adopting the CEI pattern by minting the tokens prior to transferring the excess back

to the sender.


**_Update:_** _[Resolved in pull request #125](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/125)_ _[and applied at commit ba873f0.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/ba873f04fe30c616614f2bf419b35202ce0d1371)_

### **L-04 Wallet Factory Lacks Support for Custom** **Wallet Implementations**


The <mark>`VestingWalletConfidentialFactory`</mark> contract allows adding an arbitrary address

for the wallet implementation. To support a variety of wallet implementations, <u>[the](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L176-L183)</u>

<u><mark>`[_initializeVestingWallet](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L176-L183)`</mark></u> <u>function</u> is left to be implemented by the inheriting contract.

However, this unimplemented function only accepts a fixed set of arguments used by the

<mark>`VestingWalletCliffConfidential`</mark> initializer. This design does not accommodate

potential wallet implementations that might require different arguments in their initializers.


Consider adding a <mark>`bytes`</mark> argument to the <mark>`_initializeVestingWallet`</mark> function, such

that the overriding function can decode it to support any extra arguments for initialization. This

change also requires including the <mark>`bytes`</mark> [argument when generating the salt.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L195-L203)


**_Update:_** _[Resolved in pull request #135](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/135)_ _[and applied at commit 3988842](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/3988842e683d90d6dba6ab1b295698a8533e8b32)_ _[and in pull request](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/150)_

_<u>[#150](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/150)</u>_ _[and applied at commit dce017a. The team stated:](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/dce017a72f08412cbfe84ca4a92bb80629544a85)_


_We opted to wrap all parameters into this single bytes arg._


Zama Confidential Vesting Wallet and Voting Audit − Low Severity − 13


### **L-05 Lack of Overflow and Underflow Checks in** **`_transferVotingUnits`**

The <u><mark>`[_transferVotingUnits](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/governance/utils/VotesConfidential.sol#L154-L159)`</mark></u> <u>[function of the](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/governance/utils/VotesConfidential.sol#L154-L159)</u> <u><mark>`[VotesConfidential](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/governance/utils/VotesConfidential.sol#L154-L159)`</mark></u> <u>contract</u> is intended to

be called by a <u>[child contract after an update. When the update is caused by a mint or a burn,](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/extensions/ConfidentialFungibleTokenVotes.sol#L20-L24)</u>

the vote checkpoint is updated by calling the <u><mark>`[confidentialTokenSupply](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/governance/utils/VotesConfidential.sol#L156)`</mark></u> <u>function, which</u>

assumes that the supply is updated prior to this call. Subsequently, for any mint, burn, or

transfer, the <u><mark>`[_moveDelegateVotes](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/governance/utils/VotesConfidential.sol#L158)`</mark></u> <u>function is called</u> as well. While the <u>[warning in the](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/governance/utils/VotesConfidential.sol#L152)</u>

<u>[comment](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/governance/utils/VotesConfidential.sol#L152)</u> is helpful, and the supply is updated properly in the

<mark>`ConfidentialFungibleTokenVotes`</mark> contract, the warning still does not provide

assurance that others using the library will perform the required updates prior to this function

call, which could lead to over or underflows.


Consider using the <u><mark>`[tryIncrease](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/utils/TFHESafeMath.sol#L17-L26)`</mark></u> or <u><mark>`[tryDecrease](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/utils/TFHESafeMath.sol#L33-L36)`</mark></u> functions instead of <mark>`add`</mark> and <mark>`sub`</mark> to

prevent overflow and underflow. Additionally, consider returning the actual transferred voting

units to allow the inheriting contracts to use it.


**_Update:_** _Acknowledged, not resolved. The team stated:_


_We opt not to implement the suggested fix--when integrated correctly, the additional_

_code is unnecessary and consumes additional gas. Note that even if the suggested fix is_

_implemented, integrators who update their token state after moving delegations will still_

_be breaking the total supply checkpoints._

### **L-06 Different Pragma Directives Being Used**


In order to clearly identify the Solidity version with which the contracts will be compiled,

pragma directives should be fixed and consistent across file imports.


Throughout the codebase, multiple instances of different pragma directives being used were

identified. Most notably, some directives that state <mark>`pragma solidity ^0.8.27;`</mark> while

others state <mark>`pragma solidity ^0.8.24;`</mark> <mark>.</mark> In order to leverage the use of custom errors in

<mark>`require`</mark> [statements, which has been supported since Solidity version 0.8.26, consider](https://soliditylang.org/blog/2024/05/21/solidity-0.8.26-release-announcement/)

updating all files to have the pragma version <mark>`^0.8.27;`</mark> <mark>.</mark>


**_Update:_** _Acknowledged, not resolved. The team stated:_


_Pragmas are intentionally chosen to indicate the earliest version of solc which will_

_properly compile the given contract. One out of scope contract had the incorrect_

_pragma according to this rule and was fixed._


Zama Confidential Vesting Wallet and Voting Audit − Low Severity − 14


### **L-07 Missing and Misleading Documentation**

Throughout the codebase, multiple instances of misleading comments were identified:















The comment above the <u><mark>`[finalizeDiscloseEncryptedAmount](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/ConfidentialFungibleToken.sol#L223)`</mark></u> <u>function</u> in

<mark>`ConfidentialFungibleToken.sol`</mark> states that

<mark>`finalizeDiscloseEncryptedAmount`</mark> "may only be called by the gateway

contract". However, this function can be called by any address.

The comment above the <u><mark>`[finalizeUnwrap](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L128)`</mark></u> <u>function</u> in

<mark>`ConfidentialFungibleTokenERC20Wrapper.sol`</mark> states that this function is

"called by the fhEVM gateway". However, this is no longer necessarily true.

The comment above the interface <u><mark>`[IConfidentialFungibleToken](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/e17ebd112df228fac6ba392f04f504480b90f77b/contracts/interfaces/IConfidentialFungibleToken.sol#L6)`</mark></u> states that the

token contract utilizes the Zama TFHE library. However, this library has been renamed to

FHE.

The file and corresponding library <u><mark>`[TFHESafeMath.sol](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/utils/TFHESafeMath.sol)`</mark></u> could be renamed to

<mark>`FHESafeMath.sol`</mark> to reflect the name change of the Zama library.

[The comment in line 86](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L86) states that the <mark>`vestedAmount`</mark> function "calculates the amount

of tokens that have already vested". However, it should say "calculates the amount of

tokens that have been vested at the given timestamp", as this function can be called at

any timestamp that is provided as input.



Furthermore, multiple instances of missing docstrings were identified:

















In <mark>`VestingWalletConfidential.sol`</mark> <mark>,</mark> the

<u><mark>`[VestingWalletConfidentialTokenReleased](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/finance/VestingWalletConfidential.sol#L39)`</mark></u> <u>event</u> does not have any

accompanying docstrings.

In <mark>`VestingWalletConfidential.sol`</mark> <mark>,</mark> the fact that this contract is meant to be

deployed as a clone is not mentioned.

In <mark>`VestingWalletConfidentialFactory.sol`</mark> <mark>,</mark> the

<u><mark>`[VestingWalletConfidentialFunded](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/finance/VestingWalletConfidentialFactory.sol#L28-L37)`</mark></u> <u>event</u> does not have any accompanying

docstrings.

In <mark>`VestingWalletConfidentialFactory.sol`</mark> <mark>,</mark> the

<u><mark>`[VestingWalletConfidentialCreated](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/finance/VestingWalletConfidentialFactory.sol#L38-L45)`</mark></u> <u>event</u> does not have any accompanying

docstrings.

In <mark>`VotesConfidential.sol`</mark> <mark>,</mark> the <u><mark>`[VotesConfidential](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/governance/utils/VotesConfidential.sol#L14-L202)`</mark></u> <u>abstract contract</u> does not

have any accompanying docstrings.

In <mark>`ConfidentialFungibleTokenVotes.sol`</mark> <mark>,</mark> the

<u><mark>`[ConfidentialFungibleTokenVotes](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/token/extensions/ConfidentialFungibleTokenVotes.sol#L9-L29)`</mark></u> <u>abstract contract</u> does not have any

accompanying docstrings.


Zama Confidential Vesting Wallet and Voting Audit − Low Severity − 15


In <mark>`ConfidentialFungibleTokenVotes.sol`</mark> <mark>,</mark> the <u><mark>`[confidentialTotalSupply](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/token/extensions/ConfidentialFungibleTokenVotes.sol#L10-L18)`</mark></u>

<u>[function](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/token/extensions/ConfidentialFungibleTokenVotes.sol#L10-L18)</u> does not have any accompanying docstrings.



Consider adding or revising the aforementioned comments to improve consistency and more

accurately reflect the implemented logic, making it easier for auditors and other parties

examining the code to understand what each section of code is designed to do.


**_Update:_** _[Resolved in pull request #137](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/137)_ _[and applied at commit 5ef0b81.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/5ef0b8167204069799004e98b9bd72952b67e9c3)_

### **L-08 Ambiguous Call to Parent Contract**


Within the <mark>`ConfidentialFungibleTokenVotes`</mark> contract, the

<u><mark>`[super.confidentialTotalSupply](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/token/extensions/ConfidentialFungibleTokenVotes.sol#L17)`</mark></u> function call is ambiguous. In this case, the <mark>`super`</mark>

refers to the <mark>`ConfidentialFungibleToken`</mark> contract because the function is not

implemented in <mark>`VotesConfidential`</mark> <mark>.</mark> However, if the function were implemented in

<mark>`VotesConfidential`</mark> then <mark>`super`</mark> would refer to <mark>`VotesConfidential`</mark> <mark>,</mark> even without any

other changes to the code.


Consider avoiding ambiguous calls to parent contracts. Instead, explicitly specifying which

parent contract's function is being called.


**_Update:_** _Nullified as super is used on purpose. The team stated:_


_We utilize super instead of an explicit parent call to ensure that we don't miss any logic_

_in the function within the inheritance chain. If a function were added to_

_<mark>`VotesConfidential`</mark>_ _at a later point in time, we would want that function to be_

_called._

### **L-09 Funds Can Be Lost Due to Incorrect Input** **Parameters**


The <mark>`batchFundVestingWalletConfidential`</mark> function of the

<mark>`VestingWalletConfidentialFactory`</mark> [contract predicts the wallet addresses](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L77-L83) based on

<mark>`create2`</mark> address derivation. If any input parameter is slightly incorrect, the derived address

will not point to the intended wallet address. In that case, the derived address is likely to be an

empty address, in which case the transferred tokens would become locked.


To reduce the risk of transferring funds to incorrect addresses, consider checking the code size

of the derived addresses prior to transferring tokens and reverting if they have no code.


Zama Confidential Vesting Wallet and Voting Audit − Low Severity − 16


**_Update:_** _Nullified as a use case for funding wallets prior to deployment exists. The team stated:_


_The derived vesting wallet address can be deployed at any point using the initialization_

_data. Users should be sending tokens to uninitialized accounts for their clients to claim_

_them at a later point in time._

### **L-10 Potential Lack of Uniqueness of Salt**


In the <u><mark>`[_getCreate2VestingWalletConfidentialSalt](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L196-L200)`</mark></u> <u>function</u> of the

<mark>`VestingWalletConfidentialFactory`</mark> contract, the parameters for the salt are the

<mark>`beneficiary`</mark> <mark>,</mark> <mark>`startTimestamp`</mark> <mark>,</mark> <mark>`durationSeconds`</mark> <mark>,</mark> <mark>`cliffSeconds`</mark> <mark>,</mark> and

<mark>`executor`</mark> <mark>.</mark> These parameters help determine the vesting wallet address. In the event that

someone deploying multiple vesting wallets would like to create two or more vesting wallets

with the same parameters, they would not be able to.


Consider having an extra parameter (e.g., <mark>`uniqueId`</mark> <mark>)</mark> that can be set to an arbitrary value to

serve as a nonce in the event that multiple vesting wallets with the same parameters have to

be created.


**_Update:_** _[Resolved in pull request #135](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/135)_ _[and applied at commit 3988842](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/3988842e683d90d6dba6ab1b295698a8533e8b32)_ _[and in pull request](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/150)_

_<u>[#150](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/150)</u>_ _[and applied at commit dce017a. The team stated:](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/dce017a72f08412cbfe84ca4a92bb80629544a85)_


_Users can add entropy to the end of the initialization now._

## **Notes & Additional** **Information**

### **N-01 Assembly Blocks Can Be Marked as** **`memory-safe`**


Several assembly blocks in the codebase only perform slot assignment operations that do not

interact with the memory, making them candidates for the <mark>`memory-safe`</mark> annotation. This

annotation allows the Solidity compiler to perform additional optimizations by indicating that

the assembly block does not read from or write to memory in ways that could interfere with

Solidity's memory management.


Zama Confidential Vesting Wallet and Voting Audit − Notes & Additional

Information − 17


The following assembly blocks only assign storage slot values and can be safely marked as

<mark>`memory-safe`</mark> <mark>:</mark>









<u>[VestingWalletCliffConfdential.sol:58i](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletCliffConfidential.sol#L58)</u>

<u>[VestingWalletConfidential.sol:126](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L126)</u>

<u>[ERC7821WithExecutor.sol:42](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/ERC7821WithExecutor.sol#L42)</u>



Consider adding the <mark>`memory-safe`</mark> annotation to the above-listed assembly blocks to enable

compiler optimizations. In addition, consider clearly documenting their memory safety

properties.


**_Update:_** _[Resolved in pull request #132](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/132)_ _[and applied at commit 480b2af.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/480b2afdc32c3e27f16daa3aca5c2493e0d0ff26)_

### **N-02 Inconsistency in Data Types**


In the <mark>`VestingWalletConfidential`</mark> contract, the <u><mark>`[VestingWalletStorage](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L28-L32)`</mark></u> struct has

<mark>`_start`</mark> and <mark>`_duration`</mark> fields that are <mark>`uint64`</mark> <mark>.</mark> [In the initializer, the corresponding](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L105-L106)

<u>[parameters](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidential.sol#L105-L106)</u> are of type <mark>`uint48`</mark> <mark>.</mark>


While the implicit cast prevents any overflow issue, consider using a consistent type to prevent

any subtle errors in the future. Furthermore, consider updating the <u>[factory contract](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletConfidentialFactory.sol#L21-L23)</u> to match

the type, as the <mark>`startTimestamp`</mark> and <mark>`durationSeconds`</mark> are also of type <mark>`uint48`</mark> .

Similarly, the <mark>`cliffSeconds`</mark> field is of type <mark>`uint48`</mark> <mark>,</mark> while in

<mark>`VestingWalletCliffConfidential`</mark> <mark>,</mark> the <u><mark>`[_cliff](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/finance/VestingWalletCliffConfidential.sol#L15)`</mark></u> <u>feldi</u> is of type <mark>`uint64`</mark> .


**_Update:_** _Partially resolved in_ _<u>[pull request #146](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/146)</u>_ _[and applied at commit 0d953c9. The team](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/0d953c9ca399b77722a0637ea3605e976cc4b144)_

_stated:_


_We've swapped data types to ensure that all timestamp function parameters are_

_<mark>`uint48`</mark>_ _<mark>s</mark>_ _. We left storage for these variables at uint64, given that there is 0 cost_

_involved, and it ensures overflows are impossible._

### **N-03 Unused Error**


In <mark>`CheckpointsConfidential.sol`</mark> <mark>,</mark> the <u><mark>`[CheckpointUnorderedInsertion](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/./contracts/utils/structs/CheckpointsConfidential.sol#L24)`</mark></u> <u>error</u> is

unused.


To improve the overall clarity, intentionality, and readability of the codebase, consider either

using or removing any currently unused errors.


Zama Confidential Vesting Wallet and Voting Audit − Notes & Additional

Information − 18


**_Update:_** _[Resolved in pull request #131](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/131)_ _[at commit 14f3e43.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/14f3e433da78f2c5e6c7bc3181c59b123d5cce00)_

### **N-04 Use Bit Shifting Instead of Multiplication**


The <u><mark>`[_unsafeAccess](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/utils/structs/temporary-Checkpoints.sol#L223)`</mark></u> <u>function</u> uses <mark>`mul(pos, 2)`</mark> instead of the more gas-efficient

<mark>`shl(1, pos)`</mark> operation. Left-shifting by 1 bit is equivalent to multiplying by 2 but consumes

less gas.


Consider replacing <mark>`mul(pos, 2)`</mark> with <mark>`shl(1, pos)`</mark> to reduce gas consumption.


**_Update:_** _Acknowledged, will resolve. The team stated:_


_This file is copied exactly from the vanilla repo, so we will not change it here. We will_

_consider this change in vanilla at a later point in time._

### **N-05** **`ConfidentialFungibleTokenERC20Wrapper`** **Assumes 18 Decimals for Tokens**


The <mark>`ConfidentialFungibleTokenERC20Wrapper`</mark> [contract assumes](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/432762c667f68c34bb759838e460601d603300d5/contracts/token/extensions/ConfidentialFungibleTokenERC20Wrapper.sol#L173) that the underlying

token has 18 decimals when the token does not implement the optional <mark>`decimals`</mark> view

function. This can lead to unexpected rates and to the fractionalizing of zero-decimal tokens.


Consider documenting this feature and additionally allowing the inheriting contract to explicitly

set the underlying token decimals by updating the visibility of the <mark>`_tryGetAssetDecimals`</mark>

function from <mark>`private`</mark> to <mark>`internal`</mark> <mark>.</mark>


**_Update:_** _[Resolved in pull request #133](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/133)_ _[at commit 124894b.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/124894b9f70713217c3a949daa0bb0971f8c88d7)_


Zama Confidential Vesting Wallet and Voting Audit − Notes & Additional

Information − 19


## **Conclusion**

The reviewed changes update the Zama vesting and voting contracts to introduce the ability to

have confidentiality in two major areas. The Solidity Contracts team and the Zama team are

commended for addressing user needs by incorporating confidentiality into these protocols

and their tokens.


During the audit, particular care was taken to document edge cases, ensuring that integrators

are informed of potential risks when interacting with these contracts. Furthermore, the code

was found to grant permissions in a granular yet strict way, allowing only the necessary parties

to be able to decrypt and re-encrypt data. Such efforts aim to create a more resilient

codebase, recognizing the role of these contracts as a foundational component within the

blockchain ecosystem.


The Solidity Contracts team and the Zama team have demonstrated a strong commitment to

maximizing the security of these contracts. The audit team is glad to have collaborated with

them on working towards this milestone.


Zama Confidential Vesting Wallet and Voting Audit − Conclusion − 20


