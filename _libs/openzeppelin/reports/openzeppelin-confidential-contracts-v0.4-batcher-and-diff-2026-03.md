### | security

# **OpenZeppelin** **Confidential** **Contracts** **BatcherConfidential** **and Diff Audit**

#### **March 20, 2026**

_This document has been prepared solely for the named client and it may not be relied upon by any_
_third parties. The content in this document is provided for informational purposes only and does not_
_constitute professional advice of any kind. Security assessments are limited by factors such as scope,_
_time, and techniques used and therefore this document does not constitute a certification, guarantee,_
_or warranty regarding the proper functioning of any system or the absence of security vulnerabilities._


Copyright © 2026 Zeppelin Group Ltd.


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  3


Scope ____________________________________________________________________________  4


System Overview __________________________________________________________________  5

BatcherConfidential 5


Changes __________________________________________________________________________  6


Security Model and Trust Assumptions _______________________________________________  7

Privileged Roles 8


Medium Severity ___________________________________________________________________  9

M-01 dispatchBatchCallback Lacks Reentrancy Protection Despite External Calls in _executeRoute 9


Low Severity ____________________________________________________________________ 10

L-01 A Dispatched Batch Can Be Permanently Bricked With No In-Protocol Recovery 10

L-02 Undocumented Invariant in Partial Route Execution May Cause Cross-Batch Fund Loss 11

L-03 Zero-Deposit Batch Dispatch Creates a Permanently Unresolvable State 12


Notes & Additional Information ____________________________________________________ 13

N-01 Toolchain Mismatch Between Hardhat and Foundry 13

N-02 IERC7984ERC20Wrapper Interface Is Incomplete and Contains a Misplaced ACL Note 13

N-03 Missing and Misleading Documentation 14


Conclusion ______________________________________________________________________ 16


Appendix _______________________________________________________________________ 17

Issue Classification 17


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Table of Contents − 2


## **Summary**

**Type** Library


**Timeline** From 2026-02-24
To 2026-03-05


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



**Total Issues** 7 (7 resolved)



**Low Severity Issues** 3 (3 resolved)



**Notes & Additional**
**Information**



3 (3 resolved)



OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Summary − 3


## **Scope**

[OpenZeppelin audited the OpenZeppelin/openzeppelin-confidential-contracts](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts) repository at

[commit 9ceb3f0. In addition, a diff audit](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/tree/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586) <u>[comparing commit 14f20de with commit 136840e](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/compare/14f20de697573d815c1bf7cd7e67f386de08707f..136840e97e6ec7331642821a9bd51c61cca1ebf9)</u> was

also performed.


In scope were the following files:

```
contracts/
├── governance/
│  └── utils/
│    └── VotesConfidential.sol (diff)
├── interfaces/
│  ├── IERC7984ERC20Wrapper.sol (diff)
│  ├── IERC7984Receiver.sol (diff)
│  └── IERC7984Rwa.sol (diff)
├── token/
│  └── ERC7984/
│    └── extensions/
│      ├── ERC7984ERC20Wrapper.sol (diff)
│      ├── ERC7984Freezable.sol (diff)
│      ├── ERC7984Restricted.sol (diff)
│      ├── ERC7984Rwa.sol (diff)
│      └── ERC7984Votes.sol (diff)
└── utils/
├── BatcherConfidential.sol (full)
├── FHESafeMath.sol (diff)
└── HandleAccessManager.sol (diff)

```

**_Update_** _: The fixes for the findings highlighted in this report have all been merged at commit_

_<u>[c027469.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/c02746953c79c646e0bc5314613a97c7b93deae6)</u>_


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Scope − 4


## **System Overview**

OpenZeppelin Confidential Contracts is a Solidity library of confidential token primitives built

with Zama's FHEVM library. It extends the familiar OpenZeppelin Contracts architecture to

support encrypted token balances and transfers, where sensitive financial data is processed as

ciphertexts that are never exposed on-chain in plaintext without an explicit, gated decryption

step. One essential contract of the library is the ERC-7984 token standard, a confidential

analog to ERC-20, with a set of extensions and utilities that compose on top of it.

### **`BatcherConfidential`**


<mark>`BatcherConfidential`</mark> is an abstract contract that aggregates confidential deposits of a

<mark>`fromToken`</mark> from multiple users and routes them through a non-confidential swap to produce

a <mark>`toToken`</mark> <mark>,</mark> where both tokens are <mark>`ERC7984ERC20Wrapper`</mark> instances. The batching model

amortizes the cost of a swap across many users and provides a degree of confidentiality by

obscuring individual trade sizes within the aggregate.


A batch progresses through the following lifecycle:



1.


2.


3.


4.



**Pending** : The batch is open. Users deposit encrypted <mark>`fromToken`</mark> balances via the

<mark>`IERC7984Receiver`</mark> callback and can exit with their original deposit at any time.

**Dispatched** : The batch is closed. The encrypted total deposit is submitted for decryption

through the two-step unwrap mechanism of <mark>`ERC7984ERC20Wrapper`</mark> <mark>,</mark> yielding a

plaintext amount of underlying tokens held by the batcher.

**Route execution** : Once the unwrapping is finalized, <mark>`_executeRoute`</mark> is called with the

plaintext unwrap amount. Implementations perform the swap here. A <mark>`Partial`</mark> outcome

allows multi-step routes across repeated calls. A <mark>`Cancel`</mark> outcome rewraps the

underlying tokens, so depositors can reclaim their original balance.

**Finalized** : On a <mark>`Complete`</mark> outcome, the received underlying <mark>`toToken`</mark> is wrapped

back into the confidential token and an exchange rate is computed. Depositors can then

claim their proportional share of <mark>`toToken`</mark> <mark>.</mark>



Concrete deployments must implement <mark>`_executeRoute`</mark> to define the swap logic and

<mark>`routeDescription`</mark> to provide a human-readable description. The base contract places no

access controls on dispatch or callback entry points. Thus, restrictions are left to the

implementing contract.


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

System Overview − 5


## **Changes**

The following summarizes modifications to the in-scope files:
























**<mark>`IERC7984ERC20Wrapper`</mark>** <mark>:</mark> A new interface for <mark>`ERC7984ERC20Wrapper`</mark> defining

<mark>`wrap`</mark> <mark>,</mark> <mark>`unwrap`</mark> (with input proof variant), and <mark>`underlying`</mark> <mark>.</mark>

**<mark>`ERC7984ERC20Wrapper`</mark>** <mark>:</mark> Implements <mark>`IERC7984ERC20Wrapper`</mark> and <mark>`IERC165`</mark> . The

<mark>`wrap`</mark> and <mark>`unwrap`</mark> functions now return the encrypted amount sent. The <mark>`underlying`</mark>

function now returns <mark>`address`</mark> instead of <mark>`IERC20`</mark> <mark>.</mark> A <mark>`supportsInterface`</mark> override

has been added for ERC-165 detection. A public <mark>`unwrapRequester`</mark> <mark>`view`</mark> function

exposes the pending unwrap request mapping. The <mark>`wrap`</mark> function now calls

<mark>`FHE.allowTransient`</mark> to grant the caller transient access to the returned ciphertext.

The <mark>`_unwrap`</mark> <mark>`internal`</mark> function now returns the unwrap ciphertext handle. The

name of the <mark>`burntAmount`</mark> parameter has been updated to <mark>`unwrapAmount`</mark>

throughout the codebase. A developer warning about the ciphertext uniqueness

assumption in the unwrap request mapping has been added inline.

**<mark>`IERC7984Receiver`</mark>** <mark>:</mark> The <mark>`onConfidentialTransferReceived`</mark> documentation

has been updated to clarify that returning <mark>`false`</mark> causes the token contract to attempt a

refund. It also added a warning against manually refunding while also returning <mark>`false`</mark>

to prevent double refunds.

**<mark>`IERC7984Rwa`</mark>** <mark>:</mark> <mark>`isUserAllowed`</mark> has been renamed to <mark>`canTransact`</mark> .

**<mark>`ERC7984Restricted`</mark>** <mark>:</mark> <mark>`isUserAllowed`</mark> has been renamed to <mark>`canTransact`</mark>

throughout the codebase.

**<mark>`ERC7984Rwa`</mark>** <mark>:</mark> <mark>`isUserAllowed`</mark> has been renamed to <mark>`canTransact`</mark> <mark>.</mark> The swapped

inline comments on the two <mark>`forceConfidentialTransferFrom`</mark> selector values in

<mark>`_isForceTransfer`</mark> have been fixed.

**<mark>`ERC7984Freezable`</mark>** <mark>:</mark> Documentation has been updated by removing a reference to an

authorized account role.

**<mark>`ERC7984Votes`</mark>** <mark>:</mark> A typo in the NatSpec has been fixed.

**<mark>`HandleAccessManager`</mark>** <mark>:</mark> The pragma has been bumped to <mark>`^0.8.26`</mark> <mark>.</mark> In addition, the

<mark>`_validateHandleAllowance`</mark> function documentation has been changed from

reverting to returning a <mark>`bool`</mark> <mark>.</mark> A dedicated <mark>`HandleAccessManagerNotAllowed`</mark> error

has been added, and <mark>`getHandleAllowance`</mark> now uses a <mark>`require`</mark> check against the

return value.

**<mark>`VotesConfidential`</mark>** <mark>:</mark> The pragma has been bumped to <mark>`^0.8.26`</mark> <mark>.</mark>

**<mark>`FHESafeMath`</mark>** <mark>:</mark> A grammar error in the NatSpec has been fixed.


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Changes − 6


## **Security Model and Trust** **Assumptions**

The security of this system is grounded in the correctness guarantees of the underlying FHEVM

and its associated access control layer. Encrypted values are processed by co-processors that

enforce well-formed operations, and decryptions require valid proofs issued by the FHEVM

oracle. The on-chain contracts validate these proofs before acting on any plaintext value.

Beyond the cryptographic layer, the system inherits the role-based access assumptions

common to the OpenZeppelin Contracts ecosystem.


Critical trust assumptions include the following:



















**FHEVM oracle integrity** : The decryption oracle is trusted to produce correct and timely

cleartext values with valid proofs. A compromised or unavailable oracle permanently

blocks all unwrapping and batch finalization flows.

**Ciphertext uniqueness** : <mark>`ERC7984ERC20Wrapper`</mark> stores pending unwrap requests in a

mapping keyed by ciphertext handle, assuming that ciphertexts produced by <mark>`_burn`</mark> are

unique within the contract. This holds under the current FHEVM implementation but is

not a universal FHE guarantee.

**Route implementation correctness** : The security of a deployed batcher entirely depends

on the correctness of <mark>`_executeRoute`</mark> <mark>.</mark> A buggy or malicious implementation can

cause permanent loss of user deposits.

**Route termination** : If <mark>`_executeRoute`</mark> returns <mark>`Partial`</mark> indefinitely without resolving

to <mark>`Complete`</mark> or <mark>`Cancel`</mark> <mark>,</mark> user deposits will be permanently locked. The base contract

provides no timeout or forced-cancel mechanism.

**No confidentiality guarantees by default** : Individual deposit sizes and batch

compositions can be inferred from events and public state. Confidentiality properties are

application-specific and require additional restrictions imposed by the implementing

contract.

**Underlying ERC-20 token assumptions** : The wrapper does not support fee-on-transfer

or deflationary tokens. Deploying with such tokens will result in the contract holding less

underlying collateral than what the encrypted supply implies.

**<mark>`HandleAccessManager`</mark>** **authorization** : The <mark>`_validateHandleAllowance`</mark> hook is

unimplemented by design. The security of handle access grants depends entirely on the

correctness of this override in each consuming contract.


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Security Model and Trust Assumptions − 7


### **Privileged Roles**

The <mark>`BatcherConfidential`</mark> contract does not define any privileged roles. The

<mark>`dispatchBatch`</mark> and <mark>`dispatchBatchCallback`</mark> entry points are permissionless, and any

access restrictions are left to the implementing contract.


<mark>`ERC7984Rwa`</mark> defines two roles via OpenZeppelin <mark>`AccessControl`</mark> <mark>.</mark> The

<mark>`DEFAULT_ADMIN_ROLE`</mark> has been granted to the address passed to the constructor and is

responsible for granting and revoking the <mark>`AGENT_ROLE`</mark> <mark>.</mark> Accounts holding the <mark>`AGENT_ROLE`</mark>

have broad operational capabilities: minting and burning tokens, pausing and unpausing the

contract, blocking and unblocking accounts, setting confidential frozen balances, and

executing force transfers that bypass pause and sender restriction checks. The security of the

system depends on the integrity of these role holders.


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Security Model and Trust Assumptions − 8


## **Medium Severity**

### **M-01 dispatchBatchCallback Lacks Reentrancy** **Protection Despite External Calls in** **`_executeRoute`**

Unlike <mark>`claim`</mark> and <mark>`quit`</mark> <mark>,</mark> <u><mark>`[dispatchBatchCallback](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L188)`</mark></u> does not have a reentrancy guard. All

state-finalizing writes, setting <u><mark>`[exchangeRate](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L226)`</mark></u> on the Complete path and <u><mark>`[canceled](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L233)`</mark></u> on the

Cancel path, occur after the invocation of <u><mark>`[_executeRoute](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L206)`</mark></u> <mark>,</mark> which will perform an external

call. A child contract that routes through an untrusted contract could expose the batcher to

reentrancy at this point.


If a contract invoked by <mark>`_executeRoute`</mark> re-enters <mark>`dispatchBatchCallback`</mark> for the same

batch, the batch is still in <mark>`Dispatched`</mark> state at that point, so the state check passes. The

reentrant call runs <mark>`_executeRoute`</mark> a second time and, if it returns <mark>`Complete`</mark> <mark>,</mark> sets

<mark>`exchangeRate`</mark> and emits <mark>`BatchFinalized`</mark> <mark>.</mark> When control returns to the outer call,

<mark>`_executeRoute`</mark> completes and the outer call overwrites <mark>`exchangeRate`</mark> with a value

computed on a now-depleted batcher balance, potentially setting it to zero or triggering the

<mark>`InvalidExchangeRate`</mark> revert. This would leave the batch in a finalized-but-broken state

with the exchange rate already written by the inner call.


Consider adding a <mark>`nonReentrant`</mark> modifier to <mark>`dispatchBatchCallback`</mark> <mark>,</mark> consistent with

the reentrancy protection already applied to <mark>`claim`</mark> and <mark>`quit`</mark> <mark>.</mark>


**_Update:_** _[Resolved at commit 683010e. The OpenZeppelin Zama development team stated:](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/683010e4979396cf178f91584cd5b537241bb983)_


_Reentrancy protection has been added._


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Medium Severity − 9


## **Low Severity**

### **L-01 A Dispatched Batch Can Be Permanently** **Bricked With No In-Protocol Recovery**

Once a batch is dispatched, <mark>`dispatchBatchCallback`</mark> must succeed for deposited funds

to be recoverable. <mark>`ERC7984ERC20Wrapper`</mark> enforces a hard capacity ceiling on the

confidential total supply: any <mark>`wrap`</mark> call that would push it past <mark>`type(uint64).max`</mark> reverts

with <mark>`ERC7984TotalSupplyOverflow`</mark> (or <mark>`SafeCastOverflowedUintDowncast`</mark> for a

single-mint overflow). When <mark>`dispatchBatchCallback`</mark> hits this ceiling, or any other revert

condition is met, the batch gets stuck in the <mark>`Dispatched`</mark> state with no in-protocol transition

available.


Several conditions cause <mark>`dispatchBatchCallback`</mark> to revert irrecoverably:



1.


2.


3.


4.



An attacker fills the <mark>`toToken`</mark> wrapper to capacity before <mark>`dispatchBatchCallback`</mark>

is called, causing <u>[the wrap call](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L214)</u> to revert.

The route produces fewer underlying tokens than <mark>`toToken().rate()`</mark> <mark>,</mark> so the wrapped

output rounds to zero. No subsequent call can finalize the batch.

The exchange rate rounds to zero when <mark>`wrappedAmount * 10^6 <`</mark>

<mark>`unwrapAmountCleartext`</mark> <mark>,</mark> [causing the exchange rate require](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L222) to fire.

An attacker fills the <mark>`fromToken`</mark> wrapper to capacity when the route returns

<mark>`ExecuteOutcome.Cancel`</mark> <mark>,</mark> [causing the re-wrap on the cancel path](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L232) to revert.



In all four cases, the batch is stuck in the <mark>`Dispatched`</mark> state with no transition available. At

the moment of dispatch, both token amounts sit in unwrapped form. So, an attacker can fill

both wrappers simultaneously, blocking finalization and cancellation in a single coordinated

action.


Consider a confidentiality-breaking emergency recovery path that does not rely on re-wrapping

either token. Since <mark>`finalizeUnwrap`</mark> is permissionless, anyone can call it directly on the

<mark>`fromToken`</mark> wrapper to land the unwrapped underlying in the batcher contract. From there,

an emergency withdrawal function can let each depositor prove their deposit cleartext by

supplying the plaintext value and a <mark>`FHE.checkSignatures`</mark> proof over their

<mark>`_batches[batchId].deposits[msg.sender]`</mark> handle. A corresponding proof over the

<mark>`totalDeposits(batchId)`</mark> handle is needed to verify the denominator used in the

proportional share calculation. With both values verified, the function calculates the depositor's

share of the underlying balance and transfers it directly, bypassing both wrappers entirely. This


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Low Severity − 10


breaks deposit confidentiality for participants who invoke the emergency path, which is an

acceptable trade-off when finalization and all re-wrap-based recovery paths are permanently

blocked.


Alternatively, consider clearly documenting the fact that wrappers need to be carefully chosen.

Furthermore, implementers should monitor the capacity of both wrappers and users should

desist from joining a batch when the capacity is close to being reached.


**_Update:_** _[Resolved at commit 5d1ed4a](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/5d1ed4a12949b99f78f4a2623b06a61dee1fefef)_ _[and at commit 32bf966. The OpenZeppelin Zama](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/32bf9663fcafe9061190ced6e355da433d387747)_

_development team stated:_


_An explicit warning of this situation was added._

### **L-02 Undocumented Invariant in Partial Route** **Execution May Cause Cross-Batch Fund Loss**


<u><mark>`[BatcherConfidential](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol)`</mark></u> intentionally uses a full <u><mark>`[balanceOf(toToken.underlying)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L209)`</mark></u>

snapshot in the <mark>`Complete`</mark> branch to collect dust left over from prior wrap operations. This

design is correct in isolation, but it introduces a silent invariant that <u><mark>`[_executeRoute](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L351)`</mark></u>

implementations must never deposit any <mark>`toToken`</mark> underlying to the batcher during a

<mark>`Partial`</mark> step. This invariant is not documented anywhere in the codebase.


If a <mark>`Partial`</mark> implementation violates this (for example, a multi-hop route that receives partial

<mark>`toToken`</mark> output before the final step settles) and a second batch is concurrently in

<mark>`Dispatched`</mark> state, the consequences are severe. The concurrent batch's <mark>`Complete`</mark>

callback sweeps the entire shared balance including the other batch's prematurely deposited

output, inflating its exchange rate. The affected batch then has insufficient output to produce a

valid exchange rate on its next call, reverting permanently with <u><mark>`[InvalidExchangeRate](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L222)`</mark></u> and

locking all depositors' funds in the <mark>`Dispatched`</mark> state indefinitely.


Consider adding explicit NatSpec to <mark>`_executeRoute`</mark> stating that <mark>`Partial`</mark> steps must not

transfer any <mark>`toToken`</mark> underlying to the batcher, and that all <mark>`toToken`</mark> output must be

deferred until the step that returns <mark>`Complete`</mark> <mark>.</mark> Given the severity of a violation, also consider

adding a note to the <mark>`Partial`</mark> enum value itself and to the <mark>`dispatchBatchCallback`</mark>

NatSpec.


**_Update:_** _[Resolved at commit f5a6ecd. The OpenZeppelin Zama development team stated:](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/f5a6ecdc083735ed611b822c64e76ef15fcad74d)_


_Additional documents have been added._


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Low Severity − 11


### **L-03 Zero-Deposit Batch Dispatch Creates a** **Permanently Unresolvable State**

The <u><mark>`[dispatchBatch](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L171)`</mark></u> function is permissionless and does not place a guard on the deposit

state of the current batch before advancing it. It can therefore be called on a batch that

decrypts to zero total deposits, either because no user has joined or because the only joins

carried a zero amount. In both cases, <mark>`_calculateUnwrapAmount`</mark> produces a valid non-zero

FHE handle encoding encrypted zero, the batch ID is incremented, and <mark>`BatchDispatched`</mark> is

emitted. The batch is correctly classified as <mark>`Dispatched`</mark> by <u><mark>`[batchState](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L296)`</mark></u> but has no path

to resolution.


When <u><mark>`[dispatchBatchCallback](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L188)`</mark></u> is subsequently called with <mark>`unwrapAmountCleartext`</mark>

<mark>`== 0`</mark> <mark>,</mark> the call passes state validation and finalizes the unwrap. It then reaches the <u>[exchange](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L217)</u>

<u>[rate calculation, which divides by](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L217)</u> <mark>`unwrapAmountCleartext`</mark> <mark>,</mark> reverting with a division by

zero. The batch is permanently stuck in <mark>`Dispatched`</mark> with no transition to <mark>`Finalized`</mark> or

<mark>`Canceled`</mark> possible, violating the lifecycle invariant stipulating that every dispatched batch

must eventually reach a terminal state.


Consider two complementary fixes. First, in <mark>`dispatchBatch`</mark> <mark>,</mark> add a guard requiring that

<mark>`totalDeposits`</mark> is initialized before proceeding. This is a weak guard: it rejects batches

where no user has joined at all, but a user joining with a zero amount leaves <mark>`totalDeposits`</mark>

initialized while still decrypting to zero, bypassing the check. Second, and more robustly,

handle <mark>`unwrapAmountCleartext == 0`</mark> explicitly in <mark>`dispatchBatchCallback`</mark>

immediately after the <mark>`try`</mark> <mark>/</mark> <mark>`catch`</mark> block, at which point <mark>`unwrapAmountCleartext`</mark> has

already been validated against the cipher-text in both branches. Set

<mark>`_batches[batchId].canceled = true`</mark> <mark>,</mark> emit <mark>`BatchCanceled`</mark> <mark>,</mark> and return early. This

covers both trigger scenarios and ensures that every dispatched batch can reach a terminal

state.


**_Update:_** _[Resolved at commit eb23ca3. The OpenZeppelin Zama development team stated:](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/eb23ca3983ccafaedb4b83bdceb7402776cbfebe)_


_The batch shortcuts to canceled if the amount is revealed to be 0 upon batch callback._


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Low Severity − 12


## **Notes & Additional** **Information**

### **N-01 Toolchain Mismatch Between Hardhat and** **Foundry**

The codebase currently specifies different Solidity compiler versions and EVM targets in

<u><mark>`[foundry.toml](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/foundry.toml#L2-L3)`</mark></u> and <u><mark>`[hardhat.config.ts](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/hardhat.config.ts#L17-L25)`</mark></u> <mark>.</mark> Using different compiler versions and EVM

targets across toolchains can result in divergent bytecode output between Foundry and

Hardhat, even when compiling the same source code. Differences between Solidity 0.8.27 and

0.8.29 may include bug fixes, regressions, or backend code generation changes that subtly

affect contract behavior. Additionally, targeting different EVM versions (prague vs cancun) can

influence opcode availability and code generation assumptions. Together, these discrepancies

increase the likelihood of inconsistent test results depending on the framework used and

introduce a risk that deployed artifacts are compiled under different assumptions than those

validated during testing.


Consider unifying the Solidity compiler version and EVM target across both configurations to

ensure deterministic builds and consistent testing.


**_Update:_** _[Resolved in pull request #315](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/315)_ _[at commit 47dd453. The OpenZeppelin Zama](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/47dd4539cb3f4df5bf04ca29cccd6f63b7aa1092)_

_development team stated:_


_Foundry and hardhat solc versions were synchronized._

### **N-02 IERC7984ERC20Wrapper Interface Is** **Incomplete and Contains a Misplaced ACL Note**


<mark>`IERC7984ERC20Wrapper`</mark> is a new interface introduced to represent the public API of

<mark>`ERC7984ERC20Wrapper`</mark> <mark>.</mark> Two issues reduce its accuracy:







[The ACL note](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/136840e97e6ec7331642821a9bd51c61cca1ebf9/contracts/interfaces/IERC7984ERC20Wrapper.sol#L23) on <mark>`unwrap`</mark> states "The caller must already be approved by ACL for the

given <mark>`amount`</mark> <mark>"</mark> . This note is attached to the <mark>`externalEuint64`</mark> overload, for which it

does not apply: the caller provides an <mark>`inputProof`</mark> that grants ACL access

automatically via <mark>`FHE.fromExternal`</mark> <mark>.</mark> The note belongs to the <mark>`euint64`</mark> overload,

which requires pre-existing ACL approval but is not declared in the interface.


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Notes & Additional Information − 13


<u><mark>`[finalizeUnwrap](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/136840e97e6ec7331642821a9bd51c61cca1ebf9/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol#L117)`</mark></u> and <u><mark>`[unwrapRequester](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/136840e97e6ec7331642821a9bd51c61cca1ebf9/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol#L185)`</mark></u> are absent from the interface. The

implementation's <mark>`unwrap`</mark> NatSpec explicitly states that the request <u>[must be finalized](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/136840e97e6ec7331642821a9bd51c61cca1ebf9/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol#L105)</u>

by calling <mark>`finalizeUnwrap`</mark> <mark>,</mark> yet a caller holding only an <mark>`IERC7984ERC20Wrapper`</mark>

reference has no interface-level way to look up pending requests or complete the

unwrap flow.



Consider moving the ACL note to the <mark>`euint64`</mark> overload (or adding that overload to the

interface), and adding <mark>`finalizeUnwrap`</mark> and <mark>`unwrapRequester`</mark> to

<mark>`IERC7984ERC20Wrapper`</mark> <mark>.</mark> Doing so will ensure that the interface fully covers the unwrap

lifecycle.


**_Update:_** _[Resolved in pull request #323](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/323)_ _[at commit 59f4f51. The](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/59f4f510df35372d05db3db1228b9b12843924e3)_ _<mark>`unwrapRequester`</mark>_ _and_

_<mark>`unwrap`</mark>_ _(with_ _<mark>`euint64`</mark>_ _type) functions were not added to the interface because they are_

_considered non-core functionality and obsolete, respectively. The OpenZeppelin Zama_

_development team stated:_


_We decided to add more functions to_ _<mark>`IERC7984ERC20Wrapper,`</mark>_ _which makes it fully_

_useable independently. This may be the foundation for a new ERC. Thank you for this_

_feedback._

### **N-03 Missing and Misleading Documentation**


Throughout the codebase, the following instances of missing and/or misleading documentation

were identified:













<u><mark>`[BatchCanceled](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L61)`</mark></u> and <u><mark>`[BatchFinalized](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L65)`</mark></u> reference <mark>`{_cancel}`</mark> and

<mark>`{_setExchangeRate}`</mark> <mark>,</mark> respectively. However, neither function exists. Both events are

emitted inside <mark>`dispatchBatchCallback`</mark> <mark>.</mark>

The <u><mark>`[InvalidExchangeRate](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L91)`</mark></u> error description states that <mark>`exchangeRate *`</mark>

<mark>`totalDeposits / 10 ** exchangeRateDecimals`</mark> must fit in <mark>`uint64`</mark> . This

describes the per-user claim calculation, not the conditions that trigger the error. The

error fires when the computed exchange rate rounds to zero or when <mark>`wrappedAmount`</mark>

exceeds <mark>`type(uint64).max`</mark> <mark>.</mark>

<u><mark>`[dispatchBatchCallback](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L184)`</mark></u> does not document the fact that it can be called repeatedly

when <mark>`_executeRoute`</mark> returns <mark>`Partial`</mark> <mark>.</mark>

The <u><mark>`[_join](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L317)`</mark></u> parameter is named <mark>`to`</mark> despite receiving the depositor address, which is

named <mark>`from`</mark> at every call site. The name conflicts with the <mark>`to = recipient`</mark>

convention used throughout the rest of the contract.


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Notes & Additional Information − 14


<u><mark>`[ERC7984ERC20Wrapper.onTransferReceived](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/136840e97e6ec7331642821a9bd51c61cca1ebf9/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol#L55)`</mark></u> contains a typo: "See {wrap} **from**

more details on wrapping tokens" should read "See {wrap} **for** more details on wrapping

tokens".

The <u><mark>`[_unwrap](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/136840e97e6ec7331642821a9bd51c61cca1ebf9/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol#L222)`</mark></u> inline comment states "cipher-texts are unique--this holds here but is not

always true" without explaining why it holds. The comment should note that uniqueness

is guaranteed here because in <mark>`_burn`</mark> and <mark>`_update`</mark> an always changing

<mark>`totalSupply`</mark> produces a distinct ciphertext handle each time.

The <u><mark>`[getHandleAllowance](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/136840e97e6ec7331642821a9bd51c61cca1ebf9/contracts/utils/HandleAccessManager.sol#L14)`</mark></u> NatSpec states "This function call is gated by

<mark>`msg.sender`</mark> <mark>"</mark>, but the function itself performs no <mark>`msg.sender`</mark> check. The caller

validation is entirely delegated to the abstract <mark>`_validateHandleAllowance`</mark> <mark>.</mark> The

NatSpec should instead direct implementors to enforce <mark>`msg.sender`</mark> authorization

inside <mark>`_validateHandleAllowance`</mark> <mark>.</mark>

The <u><mark>`[BatcherConfidential](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L27)`</mark></u> contract-level NatSpec comment "developers should

consider restricting certain functions to increase confidentiality" is vague and could be

more explicit, for instance, suggesting to guard <mark>`dispatchBatch`</mark> with access control,

or introducing a counter of users who have already joined a batch.

While <mark>`toToken`</mark> underlying dust is handled via <mark>`balanceOf`</mark> accounting, additional dust

is introduced during claiming due to truncation from the <mark>`uint128(10) **`</mark>

<mark>`exchangeRateDecimals()`</mark> <u>[division. This may leave residual unclaimable amounts](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/9ceb3f09ccfd809b76c4c649d95ec2d8e6ddb586/contracts/utils/BatcherConfidential.sol#L116-L117)</u>

and can cause very small deposits to yield zero output tokens. However, this behavior is

not documented anywhere.



Consider updating the documentation to correct the identified inaccuracies and omissions.


**_Update:_** _[Resolved in pull request #316](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/316)_ _[at commit 4323555, 417c7dd](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/432355596fdcee7e5e60635d75ba9f685e58b773)_ _[and at commit c027469.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/c02746953c79c646e0bc5314613a97c7b93deae6)_

_The OpenZeppelin Zama development team stated:_


_Most findings here were fixed. Some were not for the following reasons:_


_-_ _<mark>`_join`</mark>_ _parameter name: we don’t currently support joining on behalf of a different_

_account yet, but that is essentially what the naming allows for here. Elsewhere, we_

_understand who the funds are coming from, here we decide who the future claim is_

_going to._


_- We intentionally left the details on how the handle uniqueness holds vague. This is an_

_anti-pattern that we don’t encourage in general. Users should dig deeply to be able to_

_understand the nuance of it._


_- We didn’t add specific recommendations as to how to make batcher actually_

_confidential, as it is such an application-specific solution. We don’t want to point users_

_in the wrong direction and be at fault if they leak data._


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Notes & Additional Information − 15


## **Conclusion**

The audited codebase introduces <mark>`BatcherConfidential`</mark> <mark>,</mark> an abstract contract that

aggregates encrypted deposits from multiple users and routes them through a non-confidential

swap. In addition to the new batching component, the audit covered targeted modifications to

in-scope files, including interface additions, consistent renaming, documentation

improvements, minor behavioral adjustments, ERC-165 support, explicit custom errors, and

pragma bumps. Overall, the diff reflects incremental refinements and clarity improvements

rather than architectural changes.


The audit findings were limited to low-severity issues and notes, covering topics such as

documentation clarity, missing NatSpec coverage, implicit trust assumptions, and the absence

of protective mechanisms against edge-case lifecycle scenarios. These observations are

consistent with a mature codebase that builds carefully on established OpenZeppelin patterns.

The codebase is well-structured, though the documentation could benefit from more explicit

guidance on the responsibilities and security considerations left to concrete deployments of

<mark>`BatcherConfidential`</mark> <mark>.</mark>


The OpenZeppelin Zama development team is greatly appreciated for their responsiveness and

collaborative approach throughout the audit.


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Conclusion − 16


## **Appendix**

### **Issue Classification**

OpenZeppelin classifies smart contract vulnerabilities on a 5-level scale:











Critical

High

Medium

Low

Note/Information



**Critical Severity**


This classification is applied when the issue’s impact is catastrophic, threatening extensive

damage to the client's reputation and/or causing severe financial loss to the client or users.

The likelihood of exploitation can be high, warranting a swift response. Critical issues typically

involve significant risks such as the permanent loss or locking of a large volume of users'

sensitive assets or the failure of core system functionalities without viable mitigations. These

issues demand immediate attention due to their potential to compromise system integrity or

user trust significantly.


**High Severity**


These issues are characterized by the potential to substantially impact the client’s reputation

and/or result in considerable financial losses. The likelihood of exploitation is significant,

warranting a swift response. Such issues might include temporary loss or locking of a

significant number of users' sensitive assets or disruptions to critical system functionalities,

albeit with potential, yet limited, mitigations available. The emphasis is on the significant but

not always catastrophic effects on system operation or asset security, necessitating prompt

and effective remediation.


**Medium Severity**


Issues classified as being of medium severity can lead to a noticeable negative impact on the

client's reputation and/or moderate financial losses. Such issues, if left unattended, have a

moderate likelihood of being exploited or may cause unwanted side effects in the system.


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Appendix − 17


These issues are typically confined to a smaller subset of users' sensitive assets or might

involve deviations from the specified system design that, while not directly financial in nature,

compromise system integrity or user experience. The focus here is on issues that pose a real

but contained risk, warranting timely attention to prevent escalation.


**Low Severity**


Low-severity issues are those that have a low impact on the client's operations and/or

reputation. These issues may represent minor risks or inefficiencies to the client's specific

business model. They are identified as areas for improvement that, while not urgent, could

enhance the security and quality of the codebase if addressed.


**Notes & Additional Information Severity**


This category is reserved for issues that, despite having a minimal impact, are still important to

resolve. Addressing these issues contributes to the overall security posture and code quality

improvement but does not require immediate action. It reflects a commitment to maintaining

high standards and continuous improvement, even in areas that do not pose immediate risks.


OpenZeppelin Confidential Contracts BatcherConfidential and Diff Audit −

Appendix − 18


