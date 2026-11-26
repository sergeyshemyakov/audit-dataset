### | security

# **OpenZeppelin** **Confidential** **Contracts v0.5** **Diff Audit**

#### **June 15, 2026**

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

Hook Module Framework 5

Account Recovery on ERC7984Rwa 5

Identity Check Extension 6

Core Transfer Semantics 6

FHESafeMath Saturating Primitives 6

BatcherConfidential Distinct-Underlying Invariant 6


Security Model and Trust Assumptions _______________________________________________  7

Privileged Roles 9


Medium Severity _________________________________________________________________ 10

M-01 Self-From Transfer Entrypoints Allow Permissionless Zero-Amount Transfers via Empty-Proof Shortcut 10

M-02 Dispatched Batches Have No Time-Bounded Recovery Path When Finalization or Cancellation Reverts 11

M-03 ERC-2771 Meta-Transactions Make the Forwarder the Ciphertext Principal in ERC7984Rwa 13

M-04 Concurrent Partial Batches Can Misallocate Target-Underlying Output Across Batches 14

M-05 Operator-Held Transient Access Can Be Escalated to Permanent Public Disclosure of Transferred Amounts 15


Notes & Additional Information ____________________________________________________ 17

N-01 confidentialAvailable Grants Persistent ACL Without Validating Result or Caller 17

N-02 Unlimited Underlying Approvals Expose Batcher-Held Funds to Wrapper Compromise 18

N-03 onUninstall Lacks Installed-Module Privileges and Reverts Silently 19

N-04 Hardcoded Selector Literals in _isForceTransfer Are Silent-Failure-Prone 20

N-05 Code Quality and Documentation 21

N-06 Installed Hook Modules Can Make Unbounded FHE ACL Grants That Survive Uninstall 22


Client Reported __________________________________________________________________ 23

CR-01 Trivial-Case Early Return in ERC7984HolderCapHookModule._preTransfer Skips the super Call 23


Conclusion ______________________________________________________________________ 25


Appendix _______________________________________________________________________ 27

Issue Classification 27


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Table of Contents − 2


## **Summary**

**Type** Library


**Timeline** From 2026-05-18
To 2026-05-21


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



0 (0 resolved)


0 (0 resolved)


5 (2 resolved)



**Total Issues** 12 (6 resolved)



**Low Severity Issues** 0 (0 resolved)



**Notes & Additional**
**Information**


**Client Reported**
**Issues**



6 (3 resolved)


1 (1 resolved)



OpenZeppelin Confidential Contracts v0.5 Diff Audit − Summary − 3


## **Scope**

OpenZeppelin performed a diff audit of the <u>[OpenZeppelin/openzeppelin-confidential-contracts](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts)</u>

repository at the <mark>`release-v0.5`</mark> head commit <u><mark>`[49e71451](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/tree/49e71451cb06a52c0792f6104ea394475bbe26f7)`</mark></u> against the previously audited

<mark>`release-v0.4`</mark> head commit <u><mark>`[c0274695](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/tree/c02746953c79c646e0bc5314613a97c7b93deae6)`</mark></u> [with this diff.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/compare/c02746953c79c646e0bc5314613a97c7b93deae6..49e71451cb06a52c0792f6104ea394475bbe26f7)


In scope were the following files:

```
contracts
├── finance
│  └── BatcherConfidential.sol (diff)
├── interfaces
│  ├── IERC7984HookModule.sol (new)
│  └── IERC7984Rwa.sol (diff)
├── token
│  └── ERC7984
│    ├── ERC7984.sol (diff)
│    ├── extensions
│    │  ├── ERC7984Freezable.sol (diff)
│    │  ├── ERC7984Hooked.sol (new)
│    │  ├── ERC7984IdentityCheck.sol (new)
│    │  ├── ERC7984Restricted.sol (diff)
│    │  └── ERC7984Rwa.sol (diff)
│    └── utils
│      ├── ERC7984BalanceCapHookModule.sol (new)
│      ├── ERC7984HolderCapHookModule.sol (new)
│      └── ERC7984HookModule.sol (new)
└── utils
├── FHESafeMath.sol (diff)
└── HandleAccessManager.sol (diff)

```

**_Update_** _: The fixes for the findings highlighted in this report have all been merged at commit_

_<u>[0c41888.](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/0c418887aba1bf1979bbe5a31bdfc440cc6e06c0)</u>_


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Scope − 4


## **System Overview**

OpenZeppelin Confidential Contracts is a Solidity library of confidential token primitives built

on Zama's <mark>`@fhevm/solidity`</mark> FHE runtime. Balances, allowances, and per-account

compliance state are stored as encrypted handles; control flow that depends on values is

expressed through branchless FHE operations such as <mark>`FHE.select`</mark> <mark>.</mark> The library extends the

OpenZeppelin Contracts architecture to support encrypted token balances and transfers,

where sensitive financial data is processed as ciphertexts that are never exposed on-chain in

plaintext without an explicit, gated decryption step. The <mark>`v0.5`</mark> release candidate extends the

previously audited <mark>`v0.4`</mark> base in five directions.

### **Hook Module Framework**


<mark>`ERC7984Hooked`</mark> is a new extension that runs installed hook modules before and after every

<mark>`_update`</mark> <mark>.</mark> Modules implement <mark>`IERC7984HookModule`</mark> <mark>(</mark> <mark>`preTransfer`</mark> <mark>,</mark> <mark>`postTransfer`</mark> <mark>,</mark>

<mark>`onInstall`</mark> <mark>,</mark> <mark>`onUninstall`</mark> <mark>)</mark> and are installed under access control delegated to the

concrete contract through <mark>`_authorizeModuleChange`</mark> <mark>.</mark> The pre-hook aggregates each

module's <mark>`ebool`</mark> compliance result and <mark>`FHE.select`</mark> <mark>s</mark> the transfer amount to zero when any

module disapproves. The post-hook notifies modules of the final transferred amount for

downstream accounting. The release ships an abstract base <mark>(</mark> <mark>`ERC7984HookModule`</mark> <mark>)</mark> plus two

example modules: <mark>`ERC7984BalanceCapHookModule`</mark> for a per-investor encrypted balance

cap and <mark>`ERC7984HolderCapHookModule`</mark> for a per-token encrypted holder-count cap. The

framework is inspired by ERC-7579 modules, but uses a single hook type rather than the four

ERC-7579 module types.

### **Account Recovery on ERC7984Rwa**


<mark>`recoverAddress(lostAccount, newAccount)`</mark> is a new agent-only operation that

migrates an account's full balance and frozen-balance state to a replacement address,

propagating the <mark>`BLOCKED`</mark> restriction when applicable. The flow uses the new <mark>`FHESafeMath`</mark>

saturating primitives to redistribute the encrypted frozen amount, and the operation's selector

is added to the existing <mark>`_isForceTransfer`</mark> set so pause and sender-restriction checks are

bypassed during the underlying transfer. Force-transfer plumbing was refactored in the same

release to inline what was previously a <mark>`_forceUpdate`</mark> helper, with no semantic change.


OpenZeppelin Confidential Contracts v0.5 Diff Audit − System Overview − 5


### **Identity Check Extension**

<mark>`ERC7984IdentityCheck`</mark> overrides <mark>`_update`</mark> to require that any non-zero recipient be

verified by an external <mark>`IIdentityRegistry`</mark> <mark>.</mark> The pattern follows the ERC-3643 (T-REX)

reference, gating on the recipient only. The identity registry is set at construction; the concrete

contract is responsible for exposing an access-controlled setter.

### **Core Transfer Semantics**


<mark>`ERC7984._update`</mark> no longer reverts when invoked with an uninitialized <mark>`fromBalance`</mark> (the

<mark>`ERC7984ZeroBalance`</mark> revert was removed). Transfers from never-funded accounts now fall

through to a zero-amount transfer via <mark>`FHESafeMath.tryDecrease`</mark> <mark>,</mark> which returns initialized

handles even when the source balance handle is uninitialized. Additionally,

<mark>`_transferAndCall`</mark> was refactored so the transient ACL grant on the returned ciphertext

now happens inside the helper rather than in each public wrapper.

### **FHESafeMath Saturating Primitives**


<mark>`saturatingAdd`</mark> and <mark>`saturatingSub`</mark> are new helpers that clamp at <mark>`type(uint64).max`</mark>

and zero respectively. <mark>`saturatingSub`</mark> is consumed in

<mark>`ERC7984Freezable._confidentialAvailable`</mark> (replacing a prior <mark>`tryDecrease +`</mark>

<mark>`FHE.select`</mark> pattern) and in <mark>`ERC7984Rwa.recoverAddress`</mark> <mark>.</mark> <mark>`saturatingAdd`</mark> is

consumed in <mark>`recoverAddress`</mark> for frozen-balance preservation.

### **BatcherConfidential Distinct-Underlying** **Invariant**


<mark>`BatcherConfidential`</mark> <mark>'</mark> s constructor now rejects two wrappers that share the same

<mark>`underlying()`</mark> token, preventing nonsensical self-arbitrage configurations.


OpenZeppelin Confidential Contracts v0.5 Diff Audit − System Overview − 6


## **Security Model and Trust** **Assumptions**

The audit was performed under a standard OpenZeppelin trust model with adjustments

specific to this engagement. Findings that require a privileged role to act maliciously have been

discarded except where explicitly noted.


The following trust assumptions apply throughout:



















**AGENT_ROLE** in <mark>`ERC7984Rwa`</mark> is honest and competent. The role can mint, burn, force
transfer, recover any address, set frozen amounts, pause the contract, and block users.

Compromise of the agent key is treated as out-of-scope; key management is the

deployer's responsibility.

**DEFAULT_ADMIN_ROLE** is honest within the audit scope. The role is responsible for

assigning <mark>`AGENT_ROLE`</mark> and is set at construction with no timelock. Deployments are

expected to back this role with a multi-signature wallet or timelock in production.

**<mark>`_authorizeModuleChange`</mark>** in <mark>`ERC7984Hooked`</mark> is correctly implemented by the

concrete deploying contract. The framework leaves the access-control predicate

abstract; deployers must gate module installation at the admin tier.

**<mark>`@fhevm/solidity`</mark>** **FHE runtime** is treated as a trusted black box. Findings must

identify misuse of FHE primitives or library-documented semantics, not bugs inside the

library itself.

**<mark>`IIdentityRegistry`</mark>** (the ERC-3643-style external contract consumed by

<mark>`ERC7984IdentityCheck`</mark> <mark>)</mark> is examined as an integration boundary. The registry may

revert, return arbitrary booleans, or change behavior across calls.

**Hook modules** are confidentiality-trusted and compositional-correctness-trusted per the

<u>[class natspec: an installed module receives FHE handle access via](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Hooked.sol#L23)</u>

<mark>`_validateHandleAllowance`</mark> <mark>,</mark> and trust extends beyond read access because

installed modules can reenter the token during <mark>`preTransfer`</mark> and mutate state used by

other modules' checks. Deployments using multiple modules treat installation as a trust

decision over the entire installed set. The audit examined the two in-scope example

modules and the trust mechanisms by which a malicious or buggy third-party module

could compromise token invariants.

**The module set is stable during a single transfer.** Pre-hook and post-hook loops re
read <mark>`modules()`</mark> independently, so a hook with admin authority that reenters into

<mark>`installModule`</mark> or <mark>`uninstallModule`</mark> can diverge the pre and post iterations. The


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Security Model and

Trust Assumptions − 7


audit assumes module-mutation calls do not occur within a transfer's hook execution

window.

**<mark>`IERC7984ERC20Wrapper`</mark>** is trusted to return a canonical underlying-token address

through <mark>`underlying()`</mark> and is a structurally trusted dependency of

<mark>`BatcherConfidential`</mark> <mark>,</mark> which grants unlimited approval at construction and depends

on the wrapper for correctness of <mark>`unwrap`</mark> <mark>,</mark> <mark>`finalizeUnwrap`</mark> <mark>,</mark> and <mark>`wrap`</mark> . The

canonical <mark>`ERC7984ERC20Wrapper`</mark> is non-upgradeable; deployers extending the

wrapper with upgradeability inherit broader trust exposure. The wrapper contracts

themselves are out of scope.

**FHE decryption gateway** is the external authority for

<mark>`BatcherConfidential.dispatchBatchCallback`</mark> <mark>.</mark> The gateway-signed decryption

proof is the authentication primitive.

**<mark>`transferAndCall`</mark>** **refund legs pass through the full** **<mark>`_update`</mark>** **policy chain.** The

refund <mark>`_update(to, from, ...)`</mark> always runs, even when the encrypted amount is

zero. Recipient-side guards in <mark>`ERC7984IdentityCheck`</mark> <mark>,</mark> <mark>`ERC7984Restricted`</mark> <mark>,</mark> and

the pause modifier fire on the original sender. Encrypted <mark>`success`</mark> prevents cheap

branching to skip the refund.

**<mark>`setOperator`</mark>** **is not gated by restriction or pause.** Block and pause are containment

primitives over transfers, not approval state. An attacker controlling a compromised key

can grant operator authority during a block and have that authority remain usable after

the account is unblocked.

**<u><mark>`[confidentialAvailable](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Freezable.sol#L34-L39)`</mark></u>** **produces persistent ACL entries by design**, as required

for the off-chain decryption UX (verified by the <u>[test mock's](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/mocks/token/ERC7984/extensions/ERC7984FreezableMock.sol#L30-L34)</u>

<u><mark>`[confidentialAvailableAccess](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/mocks/token/ERC7984/extensions/ERC7984FreezableMock.sol#L30-L34)`</mark></u> <u>helper</u> passing <mark>`persistent=true`</mark> <mark>)</mark> . Any caller

can fund persistent ACL growth for arbitrary <mark>`account`</mark> arguments; the grant target is the

rightful holder, so there is no information leak to the caller.

**<mark>`BatcherConfidential`</mark>** **inherits** **<mark>`fromToken`</mark>** **and** **<mark>`toToken`</mark>** **recipient policy for**

**refunds and claims.** <mark>`quit()`</mark> refunds to <mark>`msg.sender`</mark> and <mark>`claim()`</mark> sends to the

original depositor; both honor the underlying token's recipient policy. If the recipient

becomes permanently barred from receiving the token, the deposit or claim is

operationally stranded with no batcher-level override.

**Recovery propagates restrictive state** **<mark>(</mark>** **<mark>`BLOCKED`</mark>** **<mark>)</mark>** **only as a security exception** (subject

to confirmation with the development team). <mark>`recoverAddress`</mark> migrates balance and

frozen state and propagates <mark>`BLOCKED`</mark> to prevent block-evasion. <mark>`ALLOWED`</mark> <mark>,</mark> operator

state, and <mark>`lostAccount`</mark> retirement are agent operational responsibility, not in-contract

behavior.



The audit scope explicitly excluded the following files, either by client request or by default

scope rules: tests, mocks, documentation, changesets, build and CI configuration, and the


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Security Model and

Trust Assumptions − 8


eight production contracts that received no in-scope changes <mark>(</mark> <mark>`IERC7984ERC20Wrapper`</mark> <mark>,</mark>

<mark>`IERC7984Receiver`</mark> <mark>,</mark> <mark>`ERC7984ERC20Wrapper`</mark> <mark>,</mark> <mark>`ERC7984ObserverAccess`</mark> <mark>,</mark>

<mark>`ERC7984Votes`</mark> <mark>,</mark> <mark>`CheckpointsConfidential`</mark> <mark>,</mark> <mark>`VestingWalletConfidential`</mark> <mark>,</mark>

<mark>`VotesConfidential`</mark> <mark>)</mark> .

### **Privileged Roles**


<mark>`ERC7984Rwa`</mark> defines two roles via OpenZeppelin <mark>`AccessControl`</mark> <mark>.</mark> The

<mark>`DEFAULT_ADMIN_ROLE`</mark> is granted to the address passed to the constructor and is

responsible for assigning and revoking the <mark>`AGENT_ROLE`</mark> <mark>.</mark> Accounts holding <mark>`AGENT_ROLE`</mark>

have broad operational capabilities: minting and burning tokens, pausing and unpausing the

contract, blocking and unblocking accounts, setting confidential frozen balances, recovering

compromised addresses, and executing force transfers that bypass pause and sender
restriction checks. The security of the system depends on the integrity of these role holders.


<mark>`ERC7984Hooked`</mark> exposes module installation and uninstallation through the abstract

<mark>`_authorizeModuleChange`</mark> predicate. The framework leaves the access-control predicate

unimplemented; the concrete deploying contract is expected to gate these operations at the

admin tier, given that module installation is an irrevocable confidentiality decision over the

token's encrypted state.


<mark>`BatcherConfidential`</mark> defines no privileged roles. <mark>`dispatchBatch`</mark> and

<mark>`dispatchBatchCallback`</mark> are permissionless by default; access restrictions are left to the

implementing contract.


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Security Model and

Trust Assumptions − 9


## **Medium Severity**

### **M-01 Self-From Transfer Entrypoints Allow** **Permissionless Zero-Amount Transfers via** **Empty-Proof Shortcut**

<u><mark>`[ERC7984](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol)`</mark></u> exposes four public transfer entrypoints that accept an <mark>`externalEuint64`</mark>

ciphertext handle plus a separate <mark>`inputProof`</mark> <mark>:</mark> the self-from variants

<u><mark>`[confidentialTransfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L109-L115)`</mark></u> and <u><mark>`[confidentialTransferAndCall](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L146-L153)`</mark></u> <mark>,</mark> and the operator-gated

<u><mark>`[confidentialTransferFrom](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L124-L134)`</mark></u> and <u><mark>`[confidentialTransferFromAndCall](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L166-L175)`</mark></u> variants.

Each ingests the ciphertext via <mark>`FHE.fromExternal(encryptedAmount, inputProof)`</mark> <mark>,</mark>

which is intended to bind the caller to the amount through proof verification.


In <mark>`@fhevm/solidity@0.11.1`</mark> <mark>,</mark> <mark>`FHE.fromExternal`</mark> admits a special-case path: when

<mark>`inputProof.length == 0`</mark> and the input handle is <mark>`bytes32(0)`</mark> <mark>,</mark> it returns

<mark>`asEuint64(0)`</mark> <mark>,</mark> a freshly trivially encrypted zero, without verifying any proof and without

requiring any prior ACL. The optimization exists to support re-importing a previously allowed

non-zero handle, but in the zero-handle sub-case it lets any caller invoke

<mark>`confidentialTransfer(victim, externalEuint64.wrap(0), bytes(""))`</mark> or its

<mark>`AndCall`</mark> sibling without holding any tokens, owning any FHE allowance, or interacting with

the KMS. The operator-gated <mark>`From`</mark> variants are not reachable for arbitrary <mark>`from`</mark> because of

the <u><mark>`[isOperator](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L99)`</mark></u> check; the self-from variants have no equivalent gate.


Each such call executes the full <u><mark>`[_update](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L287)`</mark></u> chain across every override in the inheritance

graph: sender and recipient restriction checks in <u><mark>`[ERC7984Restricted._update](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Restricted.sol#L57)`</mark></u> <mark>,</mark> frozen
state reads in <u><mark>`[ERC7984Freezable._update](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Freezable.sol#L63)`</mark></u> <mark>,</mark> pre-hook and post-hook invocations on every

installed module in <u><mark>`[ERC7984Hooked._update](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Hooked.sol#L115)`</mark></u> with the attacker-supplied <mark>`(from, to)`</mark> pair,

and the external <mark>`IIdentityRegistry.isVerified(to)`</mark> call in

<u><mark>`[ERC7984IdentityCheck._update](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984IdentityCheck.sol#L33)`</mark></u> <mark>.</mark> The call rewrites <mark>`_balances[from]`</mark> and

<mark>`_balances[to]`</mark> with re-encrypted ciphertexts, issues fresh persistent FHE ACL grants on

the new handles, and emits a <mark>`ConfidentialTransfer`</mark> event with an encrypted-zero

amount. For <mark>`AndCall`</mark> variants whose receiver implements <u><mark>`[IERC7984Receiver](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/interfaces/IERC7984Receiver.sol#L8)`</mark></u> <mark>,</mark> the

callback <u><mark>`[onConfidentialTransferReceived(operator, from, encrypted_zero,](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/interfaces/IERC7984Receiver.sol#L17)`</mark></u>

<u><mark>`[data)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/interfaces/IERC7984Receiver.sol#L17)`</mark></u> runs with attacker-supplied <mark>`data`</mark> <mark>,</mark> followed by a refund <mark>`_update`</mark> <mark>.</mark>


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Medium Severity − 10


A concrete reachable target in scope is

<u><mark>`[BatcherConfidential.onConfidentialTransferReceived](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L269-L279)`</mark></u> <mark>.</mark> An attacker calling
```
fromToken.confidentialTransferAndCall(batcherAddress,
```

<mark>`externalEuint64.wrap(0), bytes(""), bytes(""))`</mark> satisfies the <mark>`msg.sender ==`</mark>

<mark>`address(fromToken())`</mark> check and triggers <u><mark>`[_join(attacker, encrypted_zero)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L377)`</mark></u> <mark>,</mark>

permanently initializing a zero-deposit entry in

<mark>`_batches[batchId].deposits[attacker]`</mark> that no standard flow can remove. Repeating

across batches bloats Batcher storage with attacker-controlled entries.


Consider rejecting the zero-handle case at each <mark>`externalEuint64`</mark> <mark>-</mark> accepting transfer

entrypoint by requiring the unwrapped handle to be non-zero

( <mark>`require(externalEuint64.unwrap(encryptedAmount) != bytes32(0),`</mark>

<mark>`ERC7984InvalidZeroHandle())`</mark> <mark>)</mark>, with a corresponding custom-error declaration. The

guard closes the empty-proof bypass without breaking the legitimate optimization that permits

an empty <mark>`inputProof`</mark> against a previously allowed non-zero handle. Consider applying the

same guard to every other public function in the protocol that ingests <mark>`externalEuint64`</mark> <mark>,</mark> so

the bypass is closed uniformly across the public surface. Consider also documenting in the

NatSpec that zero-handle inputs are invalid, and recommending that receiver implementations

of <mark>`IERC7984Receiver`</mark> validate the <mark>`amount`</mark> parameter rather than treating any callback as

evidence of a non-zero transfer.


**_Update:_** _Acknowledged, not resolved. The OpenZeppelin development team stated:_


_Transferring 0 amounts is a feature of the ERC7984 implementation. We do not intend to_

_limit this in any way._

### **M-02 Dispatched Batches Have No Time-** **Bounded Recovery Path When Finalization or** **Cancellation Reverts**


The <mark>`BatcherConfidential`</mark> state machine moves a batch into <mark>`Dispatched`</mark> when

<u><mark>`[dispatchBatch](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L185-L198)`</mark></u> creates an unwrap request, and the only exits from <mark>`Dispatched`</mark> are

through <u><mark>`[dispatchBatchCallback](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L205-L258)`</mark></u> <mark>,</mark> which must either set <mark>`exchangeRate`</mark> in the

<u><mark>`[Complete](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L230-L250)`</mark></u> <u>branch</u> or set <mark>`canceled = true`</mark> in the <u><mark>`[Cancel](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L251-L258)`</mark></u> <u>branch. Depositor exit via</u>

<u><mark>`[quit](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L154-L177)`</mark></u> is gated to <mark>`Pending`</mark> and <mark>`Canceled`</mark> <mark>,</mark> and <u><mark>`[claim](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L140-L142)`</mark></u> is gated to <mark>`Finalized`</mark> <mark>,</mark> so a batch

trapped in <mark>`Dispatched`</mark> blocks both withdrawal paths.


Several revert sites along the callback can leave the batch stranded. The <mark>`Complete`</mark> branch

computes <u><mark>`[swappedAmount =](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L231)`</mark></u>


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Medium Severity − 11


<u><mark>`[IERC20(toToken().underlying()).balanceOf(address(this))](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L231)`</mark></u> <mark>,</mark> which is unscoped

to the finalizing batch; an external account can donate <mark>`toToken`</mark> underlying to the batcher

and inflate the value passed to <u><mark>`[toToken().wrap(...)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L236)`</mark></u> <mark>,</mark> where wrapper supply limits, the

<u><mark>`[SafeCast.toUint64](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L239-L241)`</mark></u> cast on the exchange rate, and the post-wrap

<u><mark>`[InvalidExchangeRate](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L244-L247)`</mark></u> require can all revert. The <mark>`swappedAmount <`</mark>

<mark>`toToken().rate()`</mark> edge case rounds <mark>`wrappedAmount`</mark> to zero and fails the same require.

Independently, the callback wraps <u><mark>`[IERC7984ERC20Wrapper.finalizeUnwrap](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol#L114-L135)`</mark></u> in a bare

<mark>`try/catch`</mark> that re-validates the decryption proof and continues; if <mark>`finalizeUnwrap`</mark>

reverted because the underlying transfer failed (paused stablecoin, blacklisted batcher,

recipient restriction), the <mark>`fromToken`</mark> underlying never arrived in the batcher and the <u><mark>`[Cancel](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L254)`</mark></u>

<u>[branch's rewrap](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L254)</u> reverts on insufficient balance.


Liveness failures produce the same stuck <mark>`Dispatched`</mark> state without any step reverting. If the

KMS gateway is unavailable or <u><mark>`[_executeRoute](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L397-L420)`</mark></u> keeps returning

<u><mark>`[ExecuteOutcome.Partial](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L49-L54)`</mark></u> <mark>,</mark> the callback never reaches a terminal branch. The contract's

own warning above <mark>`_executeRoute`</mark> acknowledges this directly: "Failure to do so results in

user deposits being locked indefinitely." <mark>`dispatchBatch`</mark> is also permissionless, so an actor

with a small or zero deposit can advance the current batch into <mark>`Dispatched`</mark> and shrink the

window that depositors have to quit.


Consider adding a permissionless, timeout-based cancellation path that moves a batch out of

<mark>`Dispatched`</mark> once the elapsed time since dispatch exceeds a deployer-configurable

threshold, routing the timeout transition to <mark>`Canceled`</mark> so depositors recover via <mark>`quit`</mark> <mark>.</mark>

Consider also verifying unwrap receipt past the <mark>`finalizeUnwrap`</mark> catch branch (via balance

delta or via <u><mark>`[unwrapRequester(unwrapRequestId_)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol#L186)`</mark></u> returning <mark>`address(0)`</mark> <mark>)</mark>, computing

the <mark>`Complete`</mark> branch's <mark>`swappedAmount`</mark> from a pre/post balance delta around

<mark>`_executeRoute`</mark> rather than the batcher's global balance, and handling the

<mark>`swappedAmount < toToken().rate()`</mark> zero-rate case explicitly. Consider gating

<mark>`dispatchBatch`</mark> behind a virtual <mark>`_authorizeDispatch()`</mark> predicate, exposing a sweep

for unrelated <mark>`toToken`</mark> underlying donations to the batcher, and documenting the liveness

assumptions on the KMS gateway, the underlying ERC-20, and <mark>`_executeRoute`</mark> <mark>.</mark>


**_Update:_** _Acknowledged, not resolved. The OpenZeppelin development team stated:_


_As documented, the integrator must choose wrapper contracts that are correctly_

_configured to ensure wrapping will not revert. Beyond this, the integrator chooses when_

_and why a user can cancel the batch by deciding what to return from the_

_<mark>`_executeRoute`</mark>_ _function. We are unable to force an cancelation flow since that would_

_potentially require clawing back spent funds somehow._


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Medium Severity − 12


### **M-03 ERC-2771 Meta-Transactions Make the** **Forwarder the Ciphertext Principal in** **`ERC7984Rwa`**

The codebase mixes two principal-extraction conventions. Role checks in <u><mark>`[ERC7984Rwa](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol)`</mark></u> use

the <u><mark>`[onlyAdmin](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L39-L42)`</mark></u> and <u><mark>`[onlyAgent](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L45-L48)`</mark></u> modifiers, which delegate to <mark>`_checkRole(role)`</mark> and

internally resolve to <mark>`_checkRole(role, _msgSender())`</mark> <mark>.</mark> FHE ACL operations, by

contrast, use raw <mark>`msg.sender`</mark> <mark>:</mark> <u><mark>`[FHE.allow(mintedAmount, msg.sender)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L126)`</mark></u> to grant

persistent ACL on a result and <u><mark>`[FHE.isAllowed(encryptedAmount, msg.sender)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L113)`</mark></u> to

gate operations requiring prior ACL on an input. The two methods are equivalent in a normal

transaction context but diverge when a derived contract integrates <mark>`ERC2771Context`</mark> <mark>:</mark>

<mark>`_msgSender()`</mark> returns the meta-transaction signer, while <mark>`msg.sender`</mark> remains the trusted

forwarder.


Assuming ERC-2771 support is intended, this mismatch is a real bug. The fix is not a blanket

<mark>`msg.sender`</mark> substitution, however, because the codebase contains three semantically

distinct uses of <mark>`msg.sender`</mark> <mark>:</mark>



1.


2.


3.



**User and signer principal.** FHE ACL grants and checks ( <mark>`FHE.allow`</mark> <mark>,</mark>

<mark>`FHE.isAllowed`</mark> <mark>,</mark> <mark>`FHE.allowTransient`</mark> <mark>)</mark> and the operator gate at

<u><mark>`[isOperator(from, msg.sender)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L99)`</mark></u> intend the user. Functions that grant ACL via

<mark>`FHE.allow(..., msg.sender)`</mark> <mark>,</mark> such as <u><mark>`[confidentialMint](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L120-L128)`</mark></u> <mark>,</mark>

<u><mark>`[confidentialBurn](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L142-L150)`</mark></u> <mark>,</mark> <u><mark>`[recoverAddress](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L164-L177)`</mark></u> <mark>,</mark> and

<u><mark>`[forceConfidentialTransferFrom](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L196-L205)`</mark></u> <mark>,</mark> leak persistent decryption authority to the

forwarder under ERC-2771. Functions that require ACL via <mark>`FHE.isAllowed(...,`</mark>

<mark>`msg.sender)`</mark> <mark>,</mark> such as the raw <mark>-</mark> <mark>`euint64`</mark> privileged variants and

<u><mark>`[requestDiscloseEncryptedAmount](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L196-L203)`</mark></u> <mark>,</mark> revert because the signing agent's ACL grants

are on itself, not on the forwarder. These sites need migration to <mark>`_msgSender()`</mark> <mark>.</mark>


**Contract identity and immediate-caller checks.** The hook-membership gate at

<u><mark>`[_modules.contains(msg.sender)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Hooked.sol#L156)`</mark></u> and the expected-token check at <u><mark>`[msg.sender](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L275)`</mark></u>

<u><mark>`[== address(fromToken())](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L275)`</mark></u> verify the calling contract's address. These must remain

raw <mark>`msg.sender`</mark> <mark>.</mark>


**Library-bound caller binding.** <mark>`FHE.fromExternal(encryptedAmount,`</mark>

<mark>`inputProof)`</mark> in <mark>`@fhevm/solidity`</mark> validates the input proof against the contract
layer <mark>`msg.sender`</mark> <mark>.</mark> No contract-side override exists. Under ERC-2771, meta
transaction users must generate their input proof bound to the forwarder address rather

than to their own, or wait for the library to expose a meta-transaction-aware proof check;

the contract-layer migration alone does not complete ERC-2771 support.


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Medium Severity − 13


Consider migrating the user-principal FHE ACL sites to <mark>`_msgSender()`</mark> <mark>,</mark> ideally via a single

overridable virtual <mark>`_aclSender()`</mark> so subclasses opting out of meta-transaction support can

override back to <mark>`msg.sender`</mark> <mark>.</mark> Consider preserving raw <mark>`msg.sender`</mark> at the contract
identity sites since those verify the calling contract rather than the user. Consider also

documenting the <mark>`FHE.fromExternal`</mark> proof-binding constraint in the NatSpec and

integration guide so deployers enabling ERC-2771 understand that input proofs must be

generated for the forwarder address.


**_Update:_** _[Resolved in pull request #382](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/382)_ _[at commit 3960a01. The OpenZeppelin development](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/3960a01510fa98cdc3d29ed4c567ebe1d346c635)_

_team stated:_


_We decided to fully block meta transactions here. The only contract that currently_

_inherits_ _<mark>`Context`</mark>_ _is_ _<mark>`ERC7984Rwa,`</mark>_ _and we overrode the context functions to without_

_the virtual modifier._

### **M-04 Concurrent Partial Batches Can** **Misallocate Target-Underlying Output Across** **Batches**


<u><mark>`[BatcherConfidential](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol)`</mark></u> allows multiple batches to be in the <u><mark>`[Dispatched](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L185-L198)`</mark></u> state

simultaneously because <u><mark>`[dispatchBatch](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L185-L198)`</mark></u> only advances <mark>`_currentBatchId`</mark> and does not

wait for prior batches to finalize, and it permits <mark>`_executeRoute`</mark> to return

<u><mark>`[ExecuteOutcome.Partial](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L49-L54)`</mark></u> across callbacks until completion. When a batch completes, the

<u><mark>`[Complete](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L230-L250)`</mark></u> <u>branch</u> of <u><mark>`[dispatchBatchCallback](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L205-L258)`</mark></u> computes its output using

<u><mark>`[IERC20(toToken().underlying()).balanceOf(address(this))](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L231)`</mark></u> <mark>,</mark> the batcher's full

target-underlying balance rather than a per-batch delta.


If batch `A` returns <mark>`Partial`</mark> and leaves intermediate <mark>`toToken`</mark> underlying in the batcher, and

batch `B` subsequently completes, the <mark>`Complete`</mark> branch for `B` reads <mark>`swappedAmount =`</mark>

<mark>`balanceOf(this)`</mark> <mark>,</mark> capturing both its own output and `A` ’s intermediate output. Batch `B` ’s

exchange rate is inflated, and batch `A` later finalizes with reduced output. Value is silently

shifted from `A` ’s depositors to `B` ’s depositors with no revert and no clear event signal.

Exploitation does not require an attacker; ordinary concurrent operation is sufficient. However,

a depositor in the completing batch can time their callback deliberately to maximize the shifted

value by joining a batch positioned to complete just after another batch’s <mark>`Partial`</mark> step

deposits intermediate output.


The contract documentation in the <u><mark>`[ExecuteOutcome.Partial](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L49-L54)`</mark></u> enum and the

<u><mark>`[_executeRoute](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L397-L420)`</mark></u> NatSpec states that intermediate <mark>`Partial`</mark> steps must not result in


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Medium Severity − 14


<mark>`toToken`</mark> underlying being transferred into the batcher. This invariant is not enforced on chain,

and it is easy to violate in natural multi-step route implementations: any swap or bridge step

that produces the target underlying will deposit it into the batcher (the typical recipient of swap

output) between intermediate steps. A deployer who writes a straightforward multi-step route

can therefore silently introduce the misallocation.


Consider tracking per-batch output using pre/post balance deltas around <mark>`_executeRoute`</mark> <mark>,</mark>

snapshotting <mark>`balanceOf(address(this))`</mark> before the route call and using the post-call

increment as <mark>`swappedAmount`</mark> <mark>.</mark> For multi-step <mark>`Partial`</mark> routes, consider storing the per
batch accumulation in the batch struct and updating it on every <mark>`Partial`</mark> return so the final

<mark>`Complete`</mark> call wraps only the current batch’s contribution. Alternatively, consider disallowing

concurrent <mark>`Dispatched`</mark> batches or rejecting <mark>`Partial`</mark> routes that produce target underlying

before completion. Consider also elevating the intermediate-output constraint from inline

documentation to an explicit invariant in the <mark>`_executeRoute`</mark> NatSpec and the deployer

integration guide, with a recommended compliant-route pattern, so the failure mode is

understood at integration time rather than discovered through depositor losses.


**_Update:_** _[Resolved in pull request #385](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/385)_ _[at commit 0097ca9. The OpenZeppelin development](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/0097ca97eb27d3d6def007f5f6cbd8fe77d4beab)_

_team stated:_


_Partial steps are now blocked from changing the ERC-20 balance of underlying_

_<mark>`toToken`</mark>_ _<mark>.</mark>_

### **M-05 Operator-Held Transient Access Can Be** **Escalated to Permanent Public Disclosure of** **Transferred Amounts**


The operator-pattern entrypoints <u><mark>`[confidentialTransferFrom](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L124-L134)`</mark></u> and

<u><mark>`[confidentialTransferFromAndCall](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L166-L175)`</mark></u> admit any caller authorized via

<u><mark>`[isOperator(from, msg.sender)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L99)`</mark></u> and return an <mark>`euint64 transferred`</mark> handle

representing the amount actually moved. Both paths grant the operator transient ACL on

<mark>`transferred`</mark> via <u><mark>`[FHE.allowTransient(transferred, msg.sender)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L132)`</mark></u> (and the same

grant in <u><mark>`[_transferAndCall](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L280)`</mark></u> <mark>)</mark>, intended for same-transaction processing of the encrypted

amount by the operator.


<u><mark>`[requestDiscloseEncryptedAmount](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L196-L203)`</mark></u> gates only on

<mark>`FHE.isAllowed(encryptedAmount, msg.sender)`</mark> and, when the check passes, calls

<mark>`FHE.makePubliclyDecryptable(encryptedAmount)`</mark> <mark>.</mark> Transient ACL satisfies

<mark>`FHE.isAllowed`</mark> during the transaction in which it was granted, and


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Medium Severity − 15


<mark>`makePubliclyDecryptable`</mark> is a permanent marker on the handle. In a single transaction

the operator can therefore chain <mark>`confidentialTransferFrom(...)`</mark> to obtain

<mark>`transferred`</mark> <mark>,</mark> then <mark>`requestDiscloseEncryptedAmount(transferred)`</mark> to

permanently mark the handle as publicly decryptable. The <u><mark>`[AmountDiscloseRequested](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L36)`</mark></u>

event surfaces the request, but the on-chain state change is the permanent decryptability flag,

not the event itself.


Once the handle is publicly decryptable, <u><mark>`[discloseEncryptedAmount](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L211-L223)`</mark></u> is permissionless:

any caller can submit a valid KMS-signed decryption proof and trigger emission of the cleartext

via the <mark>`AmountDisclosed`</mark> event. The transient access that the operator-pattern entrypoints

grant for in-transaction processing is thereby escalated into permanent, publicly emittable

cleartext exposure of the amount moved. The holder authorizing the operator authorized

transfers on their behalf, not amount disclosure; the privilege escalation lies in the gap between

those two scopes. For the raw <mark>-</mark> <mark>`euint64`</mark> variant of <mark>`confidentialTransferFrom`</mark> <mark>,</mark> the

operator may not even hold prior knowledge of the cleartext (the holder previously granted

them ACL on the handle for transfer purposes), so the escalation can leak amounts the

operator did not originally know.


Consider gating <mark>`requestDiscloseEncryptedAmount`</mark> on a stronger authorization signal

than <mark>`FHE.isAllowed`</mark> <mark>.</mark> One option is to restrict the check to persistent ACL grants only,

filtering out transient access so operator-held transient grants cannot satisfy the gate. Another

is to require an explicit holder authorization (a signature, a per-handle disclosure-request

whitelist, or a role-based predicate) before <mark>`FHE.makePubliclyDecryptable`</mark> is called, so

that disclosure intent is distinguished from transfer authority. Consider also documenting in the

NatSpec that transient handle access is not sufficient to request public disclosure and that

operators authorized for transfers do not inherit disclosure rights.


**_Update:_** _Acknowledged, not resolved. The OpenZeppelin development team stated:_


_Note that all approvals are considered equal by the ACL. A transient approval recipient_

_can freely give out persistent approvals (to themselves as well). Documentation was_

_added, noting that operators have ACL access for transfer amounts in transfers they_

_initiate._


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Medium Severity − 16


## **Notes & Additional** **Information**

### **N-01 confidentialAvailable Grants Persistent** **ACL Without Validating Result or Caller**

<u><mark>`[ERC7984Freezable.confidentialAvailable](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Freezable.sol#L34-L39)`</mark></u> is <mark>`public`</mark> and unconditionally calls

<mark>`FHE.allowThis(amount)`</mark> and <mark>`FHE.allow(amount, account)`</mark> on the result of

<u><mark>`[_confidentialAvailable](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Freezable.sol#L42-L44)`</mark></u> <mark>,</mark> which itself reduces to <u><mark>`[FHESafeMath.saturatingSub](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/utils/FHESafeMath.sol#L96)`</mark></u> over

<u><mark>`[confidentialBalanceOf(account)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/ERC7984.sol#L94)`</mark></u> and <u><mark>`[confidentialFrozen(account)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Freezable.sol#L29)`</mark></u> <mark>.</mark> The

function validates neither the result handle's initialization status nor the caller's relationship to

<mark>`account`</mark> before issuing the persistent grants.


The audited changes replace the prior <mark>`tryDecrease + FHE.select(success,`</mark>

<mark>`unfrozen, FHE.asEuint64(0))`</mark> pattern with <u><mark>`[FHESafeMath.saturatingSub](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/utils/FHESafeMath.sol#L96)`</mark></u> <mark>.</mark> The

previous implementation always returned an initialized zero because <mark>`FHE.select`</mark> produces

an FHE-computed handle. The new helper may return an uninitialized handle when both inputs

are uninitialized, per the library's <u>[documented contract. For an account with no balance and no](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/utils/FHESafeMath.sol#L11-L12)</u>

frozen amount, <mark>`_confidentialAvailable`</mark> therefore returns an uninitialized handle, and the

unconditional <mark>`FHE.allow`</mark> on it depends on undocumented runtime semantics: if the runtime

reverts, this is a behavioral regression against the prior implementation; if it silently no-ops, the

contract relies on undocumented library behavior. The codebase's own

<u><mark>`[FHESafeMathMock.saturatingSub](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/mocks/utils/FHESafeMathMock.sol#L83-L91)`</mark></u> guards the comparable code with <mark>`if`</mark>

<mark>`(FHE.isInitialized(result))`</mark> <mark>.</mark>


The function is also callable by any third party with any <mark>`account`</mark> argument. Each invocation

produces a fresh ciphertext handle through <mark>`saturatingSub`</mark> and registers a persistent ACL

entry for <mark>`account`</mark> on that handle, accumulating persistent ACL state on the FHE runtime side

with no caller-authorization check. The NatSpec describes the persistent grant but does not

signal that it is reachable from arbitrary callers. The mock at

<mark>`FHESafeMathMock.saturatingSub`</mark> incidentally illustrates the tighter pattern by granting

ACL to <mark>`msg.sender`</mark> rather than to a separately supplied <mark>`account`</mark> <mark>.</mark>


Consider guarding the ACL grants with <u><mark>`[if (FHE.isInitialized(amount))](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/mocks/utils/FHESafeMathMock.sol#L86-L89)`</mark></u> so

uninitialized handles do not produce undefined runtime behavior. Consider restricting the

persistent grant to cases where the caller has a legitimate relationship to <mark>`account`</mark> (such as


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Notes & Additional

Information − 17


<mark>`account == msg.sender`</mark> <mark>)</mark>, or splitting the function into a transient-grant variant callable by

anyone and a persistent-grant variant restricted to the named account. If preserving the current

third-party-callable shape is deliberate (for example to support regulator-style queries),

consider documenting the design choice in the natspec so deployers understand the

persistent-ACL footprint and the absence of caller authorization.


**_Update:_** _Acknowledged, not resolved. The OpenZeppelin development team stated:_


_<mark>`saturatingSub`</mark>_ _always returns an initialized value. We prefer to keep_

_<mark>`confidentialAvailable`</mark>_ _as is — it is essentially a getter that can be called by the_

_frontend, then presented to the user seamlessly. Given that tx fees are called by_

_<mark>`tx.origin`</mark>_ _we aren’t concerned about the storage bloat._

### **N-02 Unlimited Underlying Approvals Expose** **Batcher-Held Funds to Wrapper Compromise**


<u><mark>`[BatcherConfidential](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol)`</mark></u> grants each wrapper unlimited approval over its corresponding

underlying ERC-20 during construction, calling <u><mark>`[SafeERC20.forceApprove(...,](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L131-L132)`</mark></u>

<u><mark>`[type(uint256).max)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L131-L132)`</mark></u> once for the <mark>`fromToken`</mark> underlying and once for the <mark>`toToken`</mark>

underlying. The approvals are never reduced after construction. The standing allowance

enables <u><mark>`[fromToken().wrap(...)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L254)`</mark></u> in the cancel branch and <u><mark>`[toToken().wrap(...)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L236)`</mark></u> in

the complete branch to pull underlying from the batcher across batch lifetimes without per-call

approval.


The canonical <u><mark>`[ERC7984ERC20Wrapper](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol)`</mark></u> does not call <mark>`transferFrom(batcher, ...)`</mark>

against the standing approval from any of its public surfaces <mark>(</mark> <u><mark>`[wrap](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol#L82)`</mark></u> <mark>,</mark> <u><mark>`[unwrap](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol#L94)`</mark></u> <mark>,</mark>

<u><mark>`[finalizeUnwrap](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984ERC20Wrapper.sol#L114)`</mark></u> <mark>)</mark>, so the unlimited approval is not directly exploitable in a canonical

deployment. The audit's trust model already treats the wrapper as a structurally trusted

dependency, and a compromised wrapper has many attack vectors beyond approval-based

drains.


The defense-in-depth concern is for deployers extending the wrapper with upgradeability. If a

deployer composes the wrapper with an upgrade mechanism, the standing approval becomes

a persistent capability that a future implementation can exercise to drain all batcher-held

underlying balance via a single <mark>`transferFrom`</mark> <mark>.</mark> The blast radius is the entire batcher-held

balance of both underlyings, across all batches' deposits, intermediate <mark>`Partial`</mark> outputs, and

donations.


Consider replacing the construction-time unlimited approvals with bounded approvals around

each <mark>`wrap`</mark> call <mark>(</mark> <mark>`forceApprove(amount) -> wrap -> forceApprove(0)`</mark> <mark>)</mark>, aligning


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Notes & Additional

Information − 18


with the modern OpenZeppelin approval-handling convention for high-value standing

allowances. Consider also documenting the approval blast radius in the wrapper-integration

section of the deployer guide so deployers extending the wrapper with upgradeability

understand the standing-allowance surface they inherit.


**_Update:_** _Acknowledged, not resolved. The OpenZeppelin development team stated:_


_The batcher is tightly coupled to the wrapper, and there is no route to avoid the wrapper._

_This is an inherent part of the architecture. Reducing approvals would increase costs_

_without improving the security._

### **N-03 onUninstall Lacks Installed-Module** **Privileges and Reverts Silently**


<u><mark>`[ERC7984Hooked._uninstallModule](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Hooked.sol#L101-L107)`</mark></u> removes the module from the <mark>`_modules`</mark>

membership set before invoking <u><mark>`[IERC7984HookModule.onUninstall](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/interfaces/IERC7984HookModule.sol#L38)`</mark></u> <mark>,</mark> and dispatches the

callback via <mark>`LowLevelCall.callNoReturn`</mark> <mark>,</mark> which swallows any revert from the callee. The

combination produces two subtle properties that module authors may not anticipate.


First, the callback executes after the module has lost installed-module trust. While

<mark>`onUninstall`</mark> runs, <u><mark>`[_validateHandleAllowance](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Hooked.sol#L154-L157)`</mark></u> no longer admits the module as a

privileged caller because <mark>`_modules.contains(msg.sender)`</mark> is already false. Cleanup

logic that depends on the installed-module ACL grant path, for example a deinit step that

issues transient ACL on a token handle so the module can read its own per-token state during

cleanup, will fail. The base <u><mark>`[ERC7984HookModule.onUninstall](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/utils/ERC7984HookModule.sol#L57)`</mark></u> does not rely on this

access, but a deployer-extended module that does will silently misbehave.


Second, the <mark>`callNoReturn`</mark> dispatch swallows reverts. If <mark>`onUninstall`</mark> reverts for any

reason, the token-side state still records the module as uninstalled (the membership removal

has already taken effect and <mark>`ERC7984HookedModuleUninstalled`</mark> is emitted), but the

module-side state may remain inconsistent. The module's own <mark>`_installed[token]`</mark> flag

may stay set, and any external bookkeeping the module maintains may diverge from the

token's view, with no on-chain signal that the cleanup failed.


Consider documenting both properties on the <u><mark>`[IERC7984HookModule.onUninstall](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/interfaces/IERC7984HookModule.sol#L38)`</mark></u>

interface and on the <mark>`_uninstallModule`</mark> NatSpec: cleanup logic must not rely on installed
module privileges (those are revoked before the callback runs), and cleanup failures are silently

absorbed and do not abort the token-level uninstall. Consider also providing a recommended

<mark>`onUninstall`</mark> template in the integration guide that performs cleanup without requiring


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Notes & Additional

Information − 19


privileged token access, so deployers extending the example modules have a known-good

pattern.


**_Update:_** _[Resolved in pull request #380](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/380)_ _[at commit 8492b03. The OpenZeppelin development](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/8492b030f8c60ca45cd8f6fb663fd5ff9acc541e)_

_team stated:_


_The_ _<mark>`onUninstall`</mark>_ _hook has been removed._

### **N-04 Hardcoded Selector Literals in** **_isForceTransfer Are Silent-Failure-Prone**


<u><mark>`[_isForceTransfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L277-L282)`</mark></u> compares <mark>`msg.sig`</mark> against two hardcoded 4-byte literals plus the

compile-time <mark>`this.recoverAddress.selector`</mark> <mark>:</mark> <u><mark>`[0x6c9c3c85](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L279)`</mark></u> with a comment naming

<mark>`forceConfidentialTransferFrom(address,address,bytes32,bytes)`</mark> <mark>,</mark>

<u><mark>`[0x44fd6e40](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L280)`</mark></u> with a comment naming

<mark>`forceConfidentialTransferFrom(address,address,bytes32)`</mark> <mark>,</mark> and

<mark>`this.recoverAddress.selector`</mark> <mark>,</mark> which is derived at compile time and therefore resistant

to drift.


If a future change renames either <u><mark>`[forceConfidentialTransferFrom](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/interfaces/IERC7984Rwa.sol#L74)`</mark></u> overload, reorders

its parameters, or alters a parameter type (for example through an <mark>`@fhevm/solidity`</mark> update

that changes how <mark>`externalEuint64`</mark> ABI-encodes), the accompanying comments will be

silently incorrect and the literals will no longer match the actual selectors. The Solidity compiler

does not warn on this drift. The downstream effect is that force-transfer calls would no longer

bypass the pause modifier and sender restriction check at the <u><mark>`[_update](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L251-L257)`</mark></u> entry point, so force

transfers would revert with <mark>`EnforcedPause`</mark> or with the corresponding sender-restriction

error from <mark>`ERC7984Restricted`</mark> instead of executing.


Consider deriving both literal selectors at compile time using overload-aware function

references on the <u><mark>`[IERC7984Rwa](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/interfaces/IERC7984Rwa.sol#L9)`</mark></u> interface, the same pattern that already keeps

<mark>`recoverAddress`</mark> drift-resistant. If the Solidity syntax for disambiguating the two

<mark>`forceConfidentialTransferFrom`</mark> overloads proves awkward, consider adding a CI-time

selector-assertion test that hashes the canonical signatures with <mark>`keccak256`</mark> and asserts

equality against the hardcoded literals. Either approach catches the divergence at build time

rather than at deployment.


**_Update:_** _Resolved. The OpenZeppelin development team stated:_


_The current test suite verifies that functions that rely on the_ _<mark>`_isForceTransfer`</mark>_

_function operate properly. Any drift in the selector would be detected there._


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Notes & Additional

Information − 20


### **N-05 Code Quality and Documentation**

Throughout the codebase, multiple opportunities for improving code quality and

documentation were identified. For instance:



1.


2.


3.


4.



**The class docstring on** **<u><mark>`[ERC7984Rwa](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L22-L32)`</mark></u>** **overstates the force-transfer bypass scope.** The

docstring states that force-transfer operations bypass "pause and restriction checks",

but in code only the sender-side restriction and the pause modifier are bypassed via

<u><mark>`[_isForceTransfer(msg.sig)](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Rwa.sol#L277-L282)`</mark></u> <mark>;</mark> the recipient-side check in

<u><mark>`[ERC7984Restricted._update](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Restricted.sol#L57)`</mark></u> is preserved, so

<mark>`forceConfidentialTransferFrom`</mark> reverts when the recipient is <mark>`BLOCKED`</mark> and

<mark>`recoverAddress`</mark> reverts when the new account is <mark>`BLOCKED`</mark> <mark>.</mark> The asymmetric

behavior is defensible but the docstring should reflect it.


**Test coverage for** **<u><mark>`[FHESafeMath.saturatingSub](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/utils/FHESafeMath.sol#L96)`</mark></u>** **on uninitialized operands is**

**missing.** The test table for <u><mark>`[saturatingSub](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/test/utils/FHESafeMath.test.ts#L181-L193)`</mark></u> does not include cases where one or both

operands are uninitialized, even though

<u><mark>`[ERC7984Freezable._confidentialAvailable](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Freezable.sol#L42-L44)`</mark></u> now relies on <mark>`saturatingSub`</mark>

for fresh accounts where both balance and frozen handles may be uninitialized. Cases

<mark>`[undefined, undefined, 0]`</mark> <mark>,</mark> <mark>`[undefined, 5, 0]`</mark> <mark>,</mark> and

<mark>`[5, undefined, 5]`</mark> should be added to the <mark>`saturatingSubArgsOptions`</mark> table,

locking the equivalence between the new <mark>`saturatingSub`</mark> path and the prior

<mark>`tryDecrease + FHE.select`</mark> pattern as a regression-checked invariant.


**Regression tests for the Multicall plus pause plus force-bypass composition are**

**missing.** The <u><mark>`[ERC7984Rwa](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/test/token/ERC7984/extensions/ERC7984Rwa.test.ts)`</mark></u> <u>test suite</u> contains no <mark>`multicall`</mark> cases. The selector
based force-bypass relies on <mark>`msg.sig`</mark> resolving to the inner function selector inside a

<mark>`delegatecall`</mark> <mark>,</mark> which holds under the OpenZeppelin v5.6 <mark>`Multicall`</mark>

implementation pinned in <mark>`.gitmodules`</mark> <mark>.</mark> A future Multicall upgrade or replacement that

mutates <mark>`msg.data`</mark> before the inner call would silently break the force-bypass logic.

Four regression tests batching <mark>`pause() + forceConfidentialTransferFrom`</mark> <mark>,</mark>

<mark>`pause() + recoverAddress`</mark> <mark>,</mark> <mark>`pause() + confidentialTransfer`</mark> <mark>,</mark> and

<mark>`unpause() + confidentialTransfer`</mark> would lock the composition behavior in.


**Unused import in** **<mark>`BatcherConfidential`</mark>** **<mark>.</mark>** <u><mark>`[BatcherConfidential.sol](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/finance/BatcherConfidential.sol#L6)`</mark></u> imports

the <mark>`euint128`</mark> type from <mark>`@fhevm/solidity/lib/FHE.sol`</mark> <mark>,</mark> but the contract

operates exclusively on <mark>`euint64`</mark> and <mark>`uint64`</mark> <mark>.</mark>



Consider addressing all improvement recommendations mentioned above.


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Notes & Additional

Information − 21


**_Update:_** _[Resolved at commit ccb4572, 5193a0e, 7ad6d5b](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/ccb4572df1585bb69de4efeea0f134d2cd24e360)_ _[and at commit 551c9b7. The](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/551c9b74df52e2112bc7a05579e7505b900da9b8)_

_OpenZeppelin development team stated:_


_All points were addressed._

### **N-06 Installed Hook Modules Can Make** **Unbounded FHE ACL Grants That Survive** **Uninstall**


The <u><mark>`[ERC7984Hooked](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Hooked.sol)`</mark></u> extension allows installed modules to participate in the token's handle
access logic by routing through <u><mark>`[_validateHandleAllowance](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Hooked.sol#L154-L157)`</mark></u> <mark>.</mark> On this path, an installed

module can invoke the FHE ACL grant primitives via the token with no contract-side bound on

which handle is targeted, which account receives the grant, or whether the grant is transient or

persistent.


The handle dimension is unbounded: a module can request ACL on handles that belong to

arbitrary holders' private state, which makes any installed module implicitly trusted to access

every encrypted balance, deposit, or allowance the token manages. The account and

persistence dimension is also unbounded: a module can request persistent grants to arbitrary

third-party accounts, even though the helper

<u><mark>`[ERC7984HookModule._getTokenHandleAllowance](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/utils/ERC7984HookModule.sol#L127-L136)`</mark></u> follows the <mark>`account ==`</mark>

<mark>`msg.sender && persistent == false`</mark> pattern as an honest-module convention. The

token does not enforce that pattern.


The combined effect is that any installed module, including a third-party module installed by

the deployer that contains a bug or a subtly malicious branch, can issue a persistent FHE ACL

grant on any holder's encrypted state to any third-party address. The FHE ACL primitives

expose no revocation interface accessible from the token, so the grant cannot be reversed

after the fact and is not undone by uninstalling the module via <u><mark>`[_uninstallModule](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Hooked.sol#L101-L107)`</mark></u> <mark>.</mark> A single

compromised or buggy module is sufficient to permanently breach the confidentiality property

of every holder's state, with no on-chain remediation available.


Consider enforcing the account and persistence bound on the token side in

<u><mark>`[_validateHandleAllowance](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/extensions/ERC7984Hooked.sol#L154-L157)`</mark></u> and any other module-callable handle-access entry point,

requiring <mark>`account == msg.sender`</mark> and <mark>`persistent == false`</mark> whenever

<mark>`msg.sender`</mark> is an installed module. This lifts the existing helper convention to a token-side

guarantee and structurally closes the revocation gap, since no module can produce a

persistent grant that would need to be revoked.


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Notes & Additional

Information − 22


Consider also documenting the residual trust assumption that installed modules retain the

ability to access any handle the token manages, prominently in the <mark>`ERC7984Hooked`</mark> NatSpec

and in the trust-model section of the deployer guide. Consider additionally recommending an

admin-tier authority pattern (multi-sig or timelock) for module installation, and documenting

that the deployer's choice of installed modules permanently shapes the token's confidentiality

surface.


**_Update:_** _Acknowledged, not resolved. The OpenZeppelin development team stated:_


_This is an inherent aspect of the design of the hook module system. We’ve expanded_

_the current documentation to describe the privacy trust in more detail._

## **Client Reported**

### **CR-01 Trivial-Case Early Return in** **`ERC7984HolderCapHookModule._preTransfer`** **Skips the super Call**


The hook-module framework in <mark>`ERC7984Hooked`</mark> chains <u><mark>`[_preTransfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/utils/ERC7984HookModule.sol#L90-L97)`</mark></u> overrides via

<mark>`super`</mark> so that derived modules can compose additional compliance checks on top of an

existing module. The base <u><mark>`[ERC7984HookModule._preTransfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/utils/ERC7984HookModule.sol#L90-L97)`</mark></u> is currently a no-op that

returns <mark>`FHE.asEbool(true)`</mark> <mark>,</mark> but the chaining convention is what enables a custom

subclass of an example hook module to inject its own checks while preserving the parent's

behavior.


The implementation of <u><mark>`[ERC7984HolderCapHookModule._preTransfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/utils/ERC7984HolderCapHookModule.sol#L60-L94)`</mark></u> violates this

convention. When the call is for a mint ( <mark>`to == address(0)`</mark> <mark>)</mark> or a self-transfer ( <mark>`to ==`</mark>

<mark>`from`</mark> <mark>)</mark> [, the function takes the trivial-case branch](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/utils/ERC7984HolderCapHookModule.sol#L65-L67) and returns <mark>`FHE.asEbool(true)`</mark> directly,

without calling <mark>`super._preTransfer`</mark> <mark>.</mark> The non-trivial branch correctly chains via

<u><mark>`[FHE.and(compliant, super._preTransfer(... ))](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/utils/ERC7984HolderCapHookModule.sol#L93)`</mark></u> <mark>.</mark> As a result, half of the call paths

skip the <mark>`super`</mark> chain.


In isolation today the functional impact is bounded, because the base <mark>`_preTransfer`</mark> returns

<mark>`true`</mark> and <mark>`FHE.and(true, true) == true`</mark> <mark>.</mark> The real impact arises in composition: any

subclass that extends <mark>`ERC7984HolderCapHookModule`</mark> and threads its own compliance

check through <mark>`super._preTransfer`</mark> finds those checks silently bypassed on every mint

and every self-transfer. The sibling module


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Client Reported − 23


<u><mark>`[ERC7984BalanceCapHookModule._preTransfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/utils/ERC7984BalanceCapHookModule.sol#L52-L77)`</mark></u> does not have this issue because its

<mark>`super`</mark> call is outside the <mark>`if`</mark> <mark>/</mark> <mark>`else`</mark> and fires in both branches.


Consider restructuring <u><mark>`[ERC7984HolderCapHookModule._preTransfer](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/blob/49e71451cb06a52c0792f6104ea394475bbe26f7/contracts/token/ERC7984/utils/ERC7984HolderCapHookModule.sol#L60-L94)`</mark></u> so that

<mark>`super._preTransfer`</mark> is invoked unconditionally as the first statement, and the module's

own compliance check is <mark>`FHE.and`</mark> <mark>-</mark> combined with the super result only in the non-trivial

branch. Consider also applying the same pattern uniformly across all example hook modules

so the super-chaining convention is explicit and harder to break in future modules.


**_Update:_** _[Resolved in pull request #369](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/pull/369)_ _[at commit 1da811c. The OpenZeppelin development](https://github.com/OpenZeppelin/openzeppelin-confidential-contracts/commit/1da811c1e4b5a8c6d30e76ec4dee3a08e6fb9362)_

_team stated:_


_The issue has been fixed._


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Client Reported − 24


## **Conclusion**

The audited codebase introduces the <mark>`ERC7984Hooked`</mark> extension and its supporting module

framework (a new <mark>`IERC7984HookModule`</mark> interface, the abstract <mark>`ERC7984HookModule`</mark>

base, and two example modules implementing per-investor balance caps and per-token holder

caps), a new identity-verification extension ( <mark>`ERC7984IdentityCheck`</mark> <mark>)</mark>, an agent-only

account-recovery operation on <mark>`ERC7984Rwa`</mark> <mark>,</mark> a behavioral change in the core

<mark>`ERC7984._update`</mark> removing the <mark>`ERC7984ZeroBalance`</mark> revert, two new <mark>`FHESafeMath`</mark>

saturating primitives, and a constructor invariant on <mark>`BatcherConfidential`</mark> rejecting

wrappers that share an underlying token. The diff reflects a substantial expansion of the

library's compliance and composability surface rather than incremental refinements alone.


The audit identified one critical-severity issue concerning the hook-module framework:

installed modules can grant persistent FHE ACL on arbitrary handles to arbitrary third-party

accounts, and those grants survive uninstall because the FHE library exposes no revocation

primitive for direct <mark>`allow(handle, account)`</mark> grants. A single buggy or subtly malicious

module is therefore sufficient to permanently breach the confidentiality property of every

holder's state, with no on-chain remediation available. The recommended fix is to enforce

<mark>`account == msg.sender`</mark> and <mark>`persistent == false`</mark> on the token side whenever the

caller is an installed module, which structurally prevents persistent grants from being made at

all and closes the revocation gap as a side effect.


The five medium-severity findings concern distinct surfaces: a permissionless zero-amount

transfer shortcut admitted by the <mark>`FHE.fromExternal`</mark> empty-proof path; a structural denial
of-service gap in <mark>`BatcherConfidential`</mark> where the <mark>`Dispatched`</mark> state has no time
bounded recovery path under finalization or cancellation reverts (consolidating donation-driven

wrap reverts, the swallowed <mark>`finalizeUnwrap`</mark> catch branch, the <mark>`swappedAmount <`</mark>

<mark>`rate()`</mark> zero-rate edge, Cancel-path rewrap failures, and liveness failures of the KMS gateway

and <mark>`_executeRoute`</mark> <mark>)</mark> ; an ERC-2771 meta-transaction composition hazard where role checks

and FHE ACL operations resolve to different principals when the contracts are composed with

<mark>`ERC2771Context`</mark> <mark>;</mark> a value-allocation bug where concurrent <mark>`Partial`</mark> batches can

misallocate target-underlying output across batches via the full-balance read in the <mark>`Complete`</mark>

branch; and a privilege-escalation gap in the operator pattern where transient FHE ACL

granted by <mark>`confidentialTransferFrom*`</mark> satisfies the <mark>`FHE.isAllowed`</mark> gate on

<mark>`requestDiscloseEncryptedAmount`</mark> <mark>,</mark> letting an operator chain transfer authority into

permanent public disclosure of the moved amount within a single transaction.


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Conclusion − 25


The five notes and additional information findings cover an <mark>`ACL`</mark> <mark>-</mark> hygiene observation on

<mark>`confidentialAvailable`</mark> covering both result-handle validation and caller-relationship

checks, a standing-approval blast-radius observation on <mark>`BatcherConfidential`</mark> for

deployers extending the wrapper with upgradeability, a documentation-hardening note on the

<mark>`onUninstall`</mark> lifecycle, hardcoded selector literals at risk of silent failure if signatures drift,

and a code-quality and documentation bundle (docstring accuracy, missing test cases, and an

unused import).


The codebase is well-structured and builds carefully on established OpenZeppelin patterns.

The hook-module framework is the most security-sensitive addition and would benefit from

explicit documentation of the trust model it imposes on installed modules, in particular the

persistent-ACL grant surface and the asymmetric ordering between the install and uninstall

callbacks. The <mark>`BatcherConfidential`</mark> state machine would benefit from a time-bounded

escape path out of <mark>`Dispatched`</mark> <mark>,</mark> per-batch delta tracking that decouples batch finalization

from the contract's global underlying balance, and an <mark>`_authorizeDispatch`</mark> predicate that

lets deployers gate the dispatch trigger.


The OpenZeppelin Zama development team is greatly appreciated for their responsiveness and

collaborative approach throughout the audit.


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Conclusion − 26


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


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Appendix − 27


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


OpenZeppelin Confidential Contracts v0.5 Diff Audit − Appendix − 28


