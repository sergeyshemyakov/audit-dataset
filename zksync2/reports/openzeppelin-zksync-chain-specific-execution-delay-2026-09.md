### | security

# **Chain-Specific** **Execution Delay** **Audit**

#### **September 9, 2026**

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


Security Model and Trust Assumptions _______________________________________________  5


Low Severity ______________________________________________________________________  7

L-01 Node May Not Observe Per-Chain Execution Delay 7


Notes & Additional Information ______________________________________________________  7

N-01 Undocumented Interaction Between Execution Delay and Priority Mode 7


Conclusion ________________________________________________________________________  9


Appendix _______________________________________________________________________ 10

Issue Classification 10


Chain-Specific Execution Delay Audit − Table of Contents − 2


## **Summary**

**Type** Layer 2 & Rollups


**Timeline** From 2026-09-01
To 2026-09-01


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



**Total Issues** 2 (1 resolved)



**Low Severity Issues** 1 (1 resolved)



**Notes & Additional**
**Information**


**Client Reported**
**Issues**



1 (0 resolved)


0 (0 resolved)



Chain-Specific Execution Delay Audit − Summary − 3


## **Scope**

[OpenZeppelin performed an audit of the pull request #2439](https://github.com/matter-labs/era-contracts/pull/2439) at the <u><mark>`[a73bb8a](https://github.com/matter-labs/era-contracts/pull/2439/changes/a73bb8a9f0155f52bf6011440385eb33e76c9f27)`</mark></u> commit in the

<u><mark>`[matter-labs/era-contracts](https://github.com/matter-labs/era-contracts)`</mark></u> repository.


In scope were the following files:

```
l1-contracts/
├── contracts/
├── common/
│  ├── Config.sol
│  └── L1ContractErrors.sol
└── state-transition/
├── L1StateTransitionErrors.sol
└── validators/
├── EraMultisigValidator.sol
├── ValidatorTimelock.sol
└── interfaces/
└── IValidatorTimelock.sol

```

Subsequently we also reviewed <u>[pull request #2484](https://github.com/matter-labs/era-contracts/pull/2484)</u> at commit <u>[621447a](https://github.com/matter-labs/era-contracts/pull/2484/changes/621447ae4dd9e57734d827e4e36d9bd58c77ec61)</u> in the same repository.


Chain-Specific Execution Delay Audit − Scope − 4


## **System Overview**

PR #2439 extends <mark>`ValidatorTimelock`</mark> with chain-specific execution delays. The existing

ecosystem-wide <mark>`executionDelay`</mark> remains controlled by the timelock owner and acts as a

minimum delay for every chain. A chain admin can independently increase its chain’s delay

through <mark>`increaseChainExecutionDelay()`</mark> <mark>,</mark> while decreasing or resetting a chain-specific

delay is also restricted to the ecosystem owner through <mark>`setChainExecutionDelay()`</mark> <mark>.</mark> The

effective delay is calculated as the maximum of the ecosystem-wide and chain-specific values.


<mark>`ValidatorTimelock.executeBatchesSharedBridge()`</mark> is updated to use this effective

per-chain delay when determining whether committed batches can be executed, making the

new configuration directly enforceable in the batch execution path.


Both ecosystem-wide and chain-specific delays are capped at 7 days. This cap is intended to

prevent accidental excessive configuration and is explicitly not a trust guarantee, as

governance can upgrade the timelock and other administrative actions may still affect chain

liveness.


For <mark>`EraMultisigValidator`</mark> <mark>,</mark> which does not enforce the timelock itself, the execution
delay getters now read directly from the downstream <mark>`ValidatorTimelock`</mark> <mark>.</mark> The

corresponding setters are disabled to prevent successful transactions that would modify

unused local state without changing the delay actually being enforced.


PR #2484 raises <mark>`Config.MAX_VALIDATOR_TIMELOCK_EXECUTION_DELAY`</mark> from 7 days to

30 days, so a chain admin can configure an execution delay of up to a month instead of a

week.

## **Security Model and Trust** **Assumptions**


The chain admin is a privileged role with access to set sensitive configuration:


   - The chain admin is assumed to act honestly and in the best interests of the protocol.


Chain-Specific Execution Delay Audit − System Overview − 5


The chain admin is trusted to account for the configured <mark>`PRIORITY_EXPIRATION`</mark>

value when setting the chain's specific <mark>`executionDelay`</mark> <mark>.</mark> In particular,

<mark>`executionDelay`</mark> is expected not to exceed <mark>`PRIORITY_EXPIRATION`</mark> under normal

circumstances, as doing so would allow users to trivially activate priority mode,

effectively transferring validation responsibility to the PermissionlessValidator.


Chain-Specific Execution Delay Audit − Security Model and Trust

Assumptions − 6


## **Low Severity**

### **L-01 Node May Not Observe Per-Chain Execution** **Delay**

In <mark>`ValidatorTimelock`</mark> <mark>,</mark> the <u><mark>`[executionDelay](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/validators/ValidatorTimelock.sol#L117)`</mark></u> variable continues to expose the

ecosystem-wide floor, while the <u><mark>`[getExecutionDelay](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/validators/ValidatorTimelock.sol#L158)`</mark></u> function is introduced as the chain
specific enforced value in <u><mark>`[executeBatchesSharedBridge](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/validators/ValidatorTimelock.sol#L337)`</mark></u> <mark>.</mark>


The <mark>`eth_sender`</mark> transaction aggregator <u>[appears to read the ecosystem-wide getter, and the](https://github.com/matter-labs/zksync-era/blob/ff5f519b11cff863edcfa0f75af10fea113806b0/core/node/eth_sender/src/eth_tx_aggregator.rs#L371-L383)</u>

[node documentation describes](https://github.com/matter-labs/zksync-era/blob/ff5f519b11cff863edcfa0f75af10fea113806b0/docs/src/specs/l1_smart_contracts.md#L277) that call as the source of the delay it uses.


If that is the value used to schedule execute transactions, then a chain that raises its delay

through <u><mark>`[ValidatorTimelock.increaseChainExecutionDelay](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/validators/ValidatorTimelock.sol#L134)`</mark></u> would have its node

schedule execution too early, and the resulting transactions would revert with

<mark>`TimeNotReached`</mark> until the enforced delay elapses.


Consider confirming whether the node should read

<mark>`getExecutionDelay(_chainAddress)`</mark> instead, and whether the corresponding server
side change is already tracked before per-chain delays are enabled on any chain.


**_Update:_** _Resolved in the_ _<mark>`zksync-era-private`</mark>_ _repository in_ _<u>[pull request #101.](https://github.com/matter-labs/zksync-era-private/pull/101)</u>_

## **Notes & Additional** **Information**

### **N-01 Undocumented Interaction Between** **Execution Delay and Priority Mode**


<u><mark>`[ValidatorTimelock.increaseChainExecutionDelay](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/validators/ValidatorTimelock.sol#L134)`</mark></u> allows a chain admin to raise its

chain's execution delay up to the <u><mark>`[MAX_EXECUTION_DELAY](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/validators/ValidatorTimelock.sol#L82)`</mark></u> of 7 days.


Chain-Specific Execution Delay Audit − Low Severity − 7


Separately, <u>[anyone can activate Priority Mode](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/chain-deps/facets/Admin.sol#L422)</u> once the oldest unprocessed priority transaction

is older than the <u><mark>`[PRIORITY_EXPIRATION](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/common/Config.sol#L42-L44)`</mark></u> of 4 days.


These two settings interact. A priority transaction only counts as processed once the batch

containing it is executed, and execution is what the delay holds back:











[The delay gates execution.](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/validators/ValidatorTimelock.sol#L337)


The unprocessed index advances only in <u><mark>`[PriorityTree.processBatch](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/libraries/PriorityTree.sol#L83)`</mark></u> <mark>,</mark> whose

single call site is inside <u><mark>`[Executor._executeOneBatch](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/chain-deps/facets/Executor.sol#L91)`</mark></u> <mark>.</mark>


[Activation compares](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/chain-deps/facets/Admin.sol#L441) that index's request timestamp against <mark>`PRIORITY_EXPIRATION`</mark> <mark>.</mark>



If a chain sets its delay above 4 days, priority transactions remain unprocessed past the 4-day

mark, no matter how promptly the operator commits. Consequently, anyone can activate

Priority Mode against a fully caught-up, honest operator. Activation then reverts all committed
but-unexecuted batches and restricts settlement to the <u><mark>`[PermissionlessValidator](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/validators/PermissionlessValidator.sol#L19)`</mark></u> until

the <u><mark>`[ChainTypeManager](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/ChainTypeManagerBase.sol#L571)`</mark></u> <u>owner deactivates it.</u>


This issue affects chains that have called <u><mark>`[permanentlyAllowPriorityMode](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/chain-deps/facets/Admin.sol#L387)`</mark></u> and are

<u>[permanent rollups.](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/state-transition/chain-deps/facets/Admin.sol#L426)</u>


[Consider adding a warning to the docstring of](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/common/Config.sol#L292-L295)

<u><mark>`[MAX_VALIDATOR_TIMELOCK_EXECUTION_DELAY](https://github.com/matter-labs/era-contracts/blob/a73bb8a9f0155f52bf6011440385eb33e76c9f27/l1-contracts/contracts/common/Config.sol#L292-L295)`</mark></u> in <mark>`Config.sol`</mark> <mark>,</mark> stating that for chains

with Priority Mode enabled, an enforced execution delay above <mark>`PRIORITY_EXPIRATION`</mark>

makes Priority Mode permanently activatable by anyone, and that such chains should keep

their delay below <mark>`PRIORITY_EXPIRATION`</mark> <mark>.</mark>


**_Update:_** _Acknowledged, will resolve._


Chain-Specific Execution Delay Audit − Notes & Additional Information − 8


## **Conclusion**

PR #2439 introduces chain-specific execution delays to <mark>`ValidatorTimelock`</mark> <mark>,</mark> allowing

individual chains to enforce stricter execution delays while preserving the ecosystem-wide

delay as a minimum.


No serious issues were identified during the review.


We are grateful to the Matter Labs team for their collaboration and responsiveness throughout

the engagement.


Chain-Specific Execution Delay Audit − Conclusion − 9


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


Chain-Specific Execution Delay Audit − Appendix − 10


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


Chain-Specific Execution Delay Audit − Appendix − 11


