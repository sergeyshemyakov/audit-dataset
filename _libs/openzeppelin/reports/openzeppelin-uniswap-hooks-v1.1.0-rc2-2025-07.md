### | security

# **OpenZeppelin** **Uniswap Hooks** **v1.1.0 RC 2 Audit**

#### **July 9, 2025**


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  3


Scope ____________________________________________________________________________  4


System Overview __________________________________________________________________  5

AntiSandwichHook 5

LiquidityPenaltyHook 5

LimitOrderHook 6

Differences from v1.0 6

Differences from v1.1.0-rc.1 7


High Severity ______________________________________________________________________  9

H-01 Infinite Loop in Tick Iteration Due to Misaligned Current Tick 9


Medium Severity _________________________________________________________________ 10

M-01 Incorrect Fee Application When unspecifiedAmount Represents Input Instead of Output 10


Low Severity ____________________________________________________________________ 11

L-01 Missing Docstrings 11

L-02 Liquidity Penalty Can Be Circumvented Using Secondary Accounts 11

L-03 Misleading Naming in getTargetOutput Can Cause Developer Confusion 12


Notes & Additional Information ____________________________________________________ 13

N-01 Documentation Mismatch in getLastAddedLiquidityBlock Function 13

N-02 Variables Initialized With Their Default Values 13

N-03 Missing Return Statement in Withdraw Callback Branch 14


Conclusion ______________________________________________________________________ 15


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − Table of Contents − 2


## **Summary**

**Type** DeFi


**Timeline** From 2025-06-16
To 2025-06-26


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



0 (0 resolved)


1 (1 resolved)


1 (1 resolved)



**Total Issues** 8 (8 resolved)



**Low Severity Issues** 3 (3 resolved)



**Notes & Additional**
**Information**



3 (3 resolved)



OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − Summary − 3


## **Scope**

This audit report details the comprehensive analysis performed on a set of custom Uniswap V4

hooks. These hooks have been specifically designed to enhance the functionality and security

of Uniswap V4 liquidity pools.


[The audit was performed on the release-v1.1.0-rc.2](https://github.com/OpenZeppelin/uniswap-hooks/tree/v1.1.0-rc.2) [branch of the OpenZeppelin/uniswap-](https://github.com/OpenZeppelin/uniswap-hooks)

<u>[hooks](https://github.com/OpenZeppelin/uniswap-hooks)</u> repository at commit <u>[3e9fa22. While the same scope had already been](https://github.com/OpenZeppelin/uniswap-hooks/commit/3e9fa228ec0f7fe05a95e09e25442466b459a712)</u> <u>[audited](https://github.com/OpenZeppelin/uniswap-hooks/blob/38a6e5ae27abdec1a99423be338854777c3062fc/audits/OpenZeppelin%20Uniswap%20Hooks%20v1.1.0%20RC%201%20Audit.pdf)</u> on the

<u>[release-v1.1-rc.1](https://github.com/OpenZeppelin/uniswap-hooks/tree/v1.1.0-rc.1)</u> [branch at commit 0879747, due to the number of important issues uncovered](https://github.com/OpenZeppelin/uniswap-hooks/commit/087974776fb7285ec844ca090eab860bd8430a11)

and the consequent refactor needed, a simple fix review was deemed insufficient and instead a

re-audit was suggested.


Findings that were present in the <u>[previous report](https://github.com/OpenZeppelin/uniswap-hooks/blob/38a6e5ae27abdec1a99423be338854777c3062fc/audits/OpenZeppelin%20Uniswap%20Hooks%20v1.1.0%20RC%201%20Audit.pdf)</u> but that are not present in this report have

been resolved during the codebase refactor.


In scope were the following files:

```
src
├── base
│  ├── BaseAsyncSwap.sol
│  ├── BaseCustomAccounting.sol
│  ├── BaseCustomCurve.sol
│  └── BaseHook.sol
├── fee
│  └── BaseDynamicAfterFee.sol
├── general
│  ├── AntiSandwichHook.sol
│  ├── LimitOrderHook.sol
│  └── LiquidityPenaltyHook.sol
└── interfaces
└── IHookEvents.sol
└── utils
└── CurrencySettler.sol

```

Outside the <mark>`general`</mark> directory, for which a full line-by-line audit has been performed, the rest

[of the scope has been audited on its diff](https://github.com/OpenZeppelin/uniswap-hooks/compare/cb6d90c363fa77a89410f9034b3b36875d108dc0...3e9fa228ec0f7fe05a95e09e25442466b459a712) [against commit cb6d90c.](https://github.com/OpenZeppelin/uniswap-hooks/tree/cb6d90c363fa77a89410f9034b3b36875d108dc0)


**_Update:_** _All of the fixes for the findings addressed in this report have been merged at commit_

_<u>[67ddcdf](https://github.com/OpenZeppelin/uniswap-hooks/commit/67ddcdf5182e777389a63f7a7b1c7095dda966c6)</u>_ _in the_ _<mark>`main`</mark>_ _branch._


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − Scope − 4


## **System Overview**

### **`AntiSandwichHook`**

The <mark>`AntiSandwichHook`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/AntiSandwichHook.sol)</u> implements a sandwich-resistant Automated Market

Maker (AMM) design intended to mitigate sandwich attacks, where malicious actors exploit

transaction ordering within a block to extract value at the expense of honest users. This is

achieved by enforcing the condition that no swap is executed at a price more favorable than

the one available at the beginning of the current block.


At the beginning of each block, the hook records a checkpoint of the pool’s price and state.

When the first swap of the block occurs, this checkpoint is saved and used as a reference.

Subsequent swaps within the same block are then compared against this initial checkpoint.

For trades in the <u><mark>`[!zeroForOne](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/AntiSandwichHook.sol#L179)`</mark></u> direction, the hook restricts execution to ensure that no

better-than-baseline prices are obtained. When a trade would yield a more favorable output

than the checkpoint price allows, the excess tokens are withheld and processed to prevent

value extraction by the swapper.

### **`LiquidityPenaltyHook`**


The <mark>`LiquidityPenaltyHook`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LiquidityPenaltyHook.sol)</u> is designed to defend Uniswap V4 pools against

Just-In-Time (JIT) liquidity attacks. These attacks involve adversaries briefly injecting liquidity

immediately before a large trade, collecting fees, and withdrawing liquidity within the same or

following block, effectively extracting value without taking on market risk. This behavior harms

long-term liquidity providers (LPs) and undermines fair fee distribution.


To combat this, the hook enforces a time-based penalty mechanism based on the block

number at which liquidity is added and subsequently removed. When liquidity is removed too

soon (before a configurable <u><mark>`[blockNumberOffset](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LiquidityPenaltyHook.sol#L137-L139)`</mark></u> has elapsed), a penalty is <u>[applied. This](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LiquidityPenaltyHook.sol#L141)</u>

penalty takes the form of a fee donation: part (or all) of the collected fees are <u>[redirected back](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LiquidityPenaltyHook.sol#L147-L149)</u> to

the pool and distributed among the in-range LPs, discouraging abusive short-term liquidity

provision.


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − System Overview − 5


### **`LimitOrderHook`**

The <mark>`LimitOrderHook`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LimitOrderHook.sol)</u> allows users to express limit orders by creating out-of-range

liquidity positions in Uniswap V4 pools. When a user creates an out-of-range liquidity position

with a tick range width of 1 <mark>`tickSpacing`</mark> <mark>,</mark> only one of the two assets is required, effectively

simulating a one-sided limit order at a specific price level (the tick).


Once the pool price crosses that tick (i.e., it becomes in-range), the liquidity is consumed by a

swap and the order is considered <u>[flledi](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LimitOrderHook.sol#L233)</u> <u>. The hook listens to swaps and, upon detecting a price</u>

crossing, it automatically removes the liquidity and mints the received tokens to itself for later

withdrawal.


The contract includes the following features:













**Order Aggregation** : Orders <u>[placed](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LimitOrderHook.sol#L245)</u> at the same tick and in the same direction are

grouped into a single order ID. Each participant’s liquidity is tracked individually but

contributes to a shared pool of proceeds.

**Order Cancellation** : Users can cancel their unfilled orders via the <u><mark>`[cancelOrder](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LimitOrderHook.sol#L325)`</mark></u>

function. If the user is the last remaining LP for that order, any fees earned are returned

to them. Otherwise, accrued fees are <u>[allocated](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LimitOrderHook.sol#L561)</u> to the shared order pool, benefitting the

remaining participants.

**Withdrawals** : After an order is filled, participants can claim their proportional share of the

output tokens via the <u><mark>`[withdraw](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LimitOrderHook.sol#L391)`</mark></u> function.

**Fee Sniping Prevention** : To prevent new participants from unfairly claiming previously

accrued fees, the contract implements per-user fee checkpoints at the moment liquidity

is added. Only fees accrued after a user's checkpoint are <u>[considered](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LimitOrderHook.sol#L415-L416)</u> in their withdrawal.


### **Differences from v1.0**

Apart from adding new contracts, some changes have also been made to the existing

contracts:









The <mark>`IHooksEvents`</mark> <u>[interface](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/interfaces/IHookEvents.sol)</u> has been added, which defines some common event

emissions. In addition, the <u><mark>`[BaseAsyncSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/base/BaseAsyncSwap.sol)`</mark></u> <mark>,</mark> <u><mark>`[BaseCustomAccounting](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/base/BaseCustomAccounting.sol)`</mark></u> <mark>,</mark>

<u><mark>`[BaseCustomCurve](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/base/BaseCustomCurve.sol)`</mark></u> <mark>,</mark> and <u><mark>`[BaseDynamicAfterFee](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/fee/BaseDynamicAfterFee.sol)`</mark></u> <mark>c</mark> ontracts have been modified to

emit the corresponding events where appropriate.

The <mark>`CurrencySettler`</mark> <u>[library](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/utils/CurrencySettler.sol)</u> has been modified to include the usage of <mark>`SafeERC20`</mark> <mark>,</mark>

and to return early when amounts are 0 since some tokens might revert with such values.


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − System Overview − 6


The <mark>`BaseAsyncSwap`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/base/BaseAsyncSwap.sol)</u> now has an <mark>`internal`</mark> and <mark>`override`</mark> able

<mark>`_calculateSwapFee`</mark> function that can return the amount of swap fees to apply in

case it is needed (currently returning 0).

The <mark>`BaseCustomAccounting`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/base/BaseCustomAccounting.sol)</u> now supports the usage of <mark>`salt`</mark> <mark>s</mark> for liquidity

positions, so that users can mark their unique positions by providing a <mark>`salt`</mark> value. It

also features a new <mark>`_handleAccruedFees`</mark> function to handle fees accrued in liquidity

positions.

Similarly, the <mark>`BaseCustomCurve`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/base/BaseCustomCurve.sol)</u> now has an <mark>`override`</mark> <mark>a</mark> ble

<mark>`_getSwapFeeAmount`</mark> function to calculate the fees collected by a swap.


### **Differences from v1.1.0-rc.1**

The audited hooks already exist in the <u>[release-v1.1.0-rc.1](https://github.com/OpenZeppelin/uniswap-hooks/blob/v1.1.0-rc.1/)</u> version of the codebase. However,

their implementations have since been refactored to improve the robustness and security of

the hooks. Below are the main changes introduced between release-v1.1-rc.1 and the audited

release-v1.1-rc.2.

```
LiquidityPenaltyHook

```










**Fee Withholding During Additions** [: Unlike the previous version, which only applied](https://github.com/OpenZeppelin/uniswap-hooks/blob/rv1.1.0-rc.1/src/general/LiquidityPenaltyHook.sol)

penalties at the time of liquidity removal, the updated contract <u>[withholds](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LiquidityPenaltyHook.sol#L95)</u> accrued fees at

the time of liquidity addition if the position had been created recently. These fees are held

within the hook itself, disabling premature collection and preventing attackers from

circumventing the penalty by repeatedly adding/removing small amounts.

**Unified Fee Accounting and Settlement** : The new logic unifies fee management by

<u>[summing](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LiquidityPenaltyHook.sol#L132)</u> both <mark>`feeDelta`</mark> (generated during removal) and <mark>`withheldFees`</mark> (from

additions) to compute the total amount subject to penalty. This ensures that the entire

lifecycle of the position is taken into account and prevents manipulation through

fragmented liquidity provision.

**Fail-Safe for Empty Pools** : If a penalty is due but the pool has zero active liquidity, the

[hook reverts](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LiquidityPenaltyHook.sol#L145) to avoid donating fees into an empty pool (which could otherwise cause

unexpected behavior or result in permanent loss of withheld funds). This enforces

economic correctness even in edge cases.


```
AntiSandwichHook

```






**Custom Fee Handling via** **<mark>`_handleCollectedFees`</mark>** <mark>:</mark> A major change in the new

version is the introduction of a <mark>`virtual`</mark> function, <u><mark>`[_handleCollectedFees](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/AntiSandwichHook.sol#L235)`</mark></u> <mark>,</mark> which

delegates the responsibility of processing the excess collected amount to the inheriting


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − System Overview − 7


contract. This change provides developers with flexibility in determining how excess fees

should be treated (whether they should be donated, redistributed, sent to a treasury, or

otherwise handled).

**Input Adjustment for Fixed Output Swaps** : In scenarios where a user specifies an **exact**

**output** [(i.e., fixed output swaps), the hook now adjusts](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/AntiSandwichHook.sol#L141) the input amount upwards if the

execution would have resulted in a better-than-checkpoint price, ensuring that the user

pays at least the target price.

**Explicit Scope of Protection** : It is now clearly documented and enforced that only swaps

with <mark>`zeroForOne == false`</mark> (typically selling token1 for token0) are protected. In the

other direction, swaps behave normally under the AMM curve and are not constrained by

the checkpoint.


```
LimitOrderHook

```








**Checkpoints** : In order to prevent edge-case scenarios where fees are subjected to be

stolen and to make a more robust accounting, checkpoints have been added to better

track order placement. This change affected how fees are managed when placing orders

and when withdrawing.

**Cancel Cleanup Improvement** : Changes have been introduced in the cancel process to

better reflect when the entire liquidity in an order is being removed.


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − System Overview − 8


## **High Severity**

### **H-01 Infinite Loop in Tick Iteration Due to** **Misaligned Current Tick**

The <u><mark>`[AntiSandwichHook](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/AntiSandwichHook.sol)`</mark></u> contract implements an anti-MEV mechanism by storing a

snapshot of the pool state at the beginning of each block. As part of this process, the

<u><mark>`[_beforeSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/AntiSandwichHook.sol#L76)`</mark></u> [function iterates](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/AntiSandwichHook.sol#L98-L105) over tick indices from the last checkpoint to the current tick to

update liquidity and fee data. This iteration is performed in a <mark>`for`</mark> loop using a fixed <u><mark>`[step](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/AntiSandwichHook.sol#L96)`</mark></u>

equal to the pool's <mark>`tickSpacing`</mark> <mark>,</mark> and continues as long as <mark>`tick != currentTick`</mark> <mark>.</mark>


However, <mark>`currentTick`</mark> may not always be aligned with the pool's configured

<mark>`tickSpacing`</mark> <mark>.</mark> This misalignment occurs naturally due to the dynamics of price movement in

the pool, which can cause the current tick to land on any arbitrary value rather than on a

multiple of the tick spacing. When this happens, the loop condition <mark>`tick != currentTick`</mark>

will never be satisfied, because the increment or decrement using <mark>`tickSpacing`</mark> will skip

over the misaligned current tick. As a result, the loop becomes infinite, consuming all available

gas and rendering the transaction invalid. This creates a denial-of-service (DoS) vector, as

users can no longer execute swaps in the affected pool.


Consider modifying the tick iteration logic to compute the step dynamically based on the

direction and difference between the current tick and the checkpoint tick, ensuring that the

loop reliably reaches the current tick even when it is not aligned with the tick spacing.


**_Update:_** _[Resolved in pull request #80](https://github.com/OpenZeppelin/uniswap-hooks/pull/80)_ _[at commit 5e42129. The team stated:](https://github.com/OpenZeppelin/uniswap-hooks/commit/5e4212978e55eb5507a639034b69328e8f017774)_


_In order to solve the infinite loop iteration, we now cache the_ _<mark>`lastTick`</mark>_ _value before_

_<mark>`_lastCheckpoint.state.slot0`</mark>_ _is updated and instead of comparing_

_<mark>`currentTick != lastTick`</mark>_ _<mark>,</mark>_ _which could cause the misalignment, we check if_

_<mark>`currentTick <= lastTick`</mark>_ _or_ _<mark>`currentTick >= lastTick`</mark>_ _<mark>.</mark>_ _We also added a_

_comment on the natspec with a warning on the possibility of a large tick difference_

_which could lead to a large for loop (although not infinite) which could lead to_

_<mark>`MemoryOOG`</mark>_ _error in extreme cases (small tick spacing and really large tick difference)._


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − High Severity − 9


## **Medium Severity**

### **M-01 Incorrect Fee Application When** **unspecifiedAmount Represents Input Instead of** **Output**

The <u><mark>`[BaseDynamicAfterFee](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.2/src/fee/BaseDynamicAfterFee.sol)`</mark></u> contract enables dynamic fee enforcement by comparing the

swap’s <mark>`unspecifiedAmount`</mark> with a target value and <u>[charging](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.2/src/fee/BaseDynamicAfterFee.sol#L111)</u> the difference as a fee. This

logic assumes that <mark>`unspecifiedAmount`</mark> always represents the output of the swap.

However, if the user performs an exact output swap, <mark>`unspecifiedAmount`</mark> will actually

represent the input amount the user must pay <mark>(</mark> <mark>`unspecifiedAmount < 0`</mark> <mark>)</mark> .


In cases where <mark>`unspecifiedAmount`</mark> corresponds to the input, the current implementation

incorrectly <u>[applies](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.2/src/fee/BaseDynamicAfterFee.sol#L111)</u> a fee if the input exceeds the target output, leading to users being

overcharged. This occurs because the fee is always calculated as <mark>`feeAmount =`</mark>

<mark>`uint128(unspecifiedAmount) - targetOutput`</mark> <mark>,</mark> even when <mark>`unspecifiedAmount`</mark> is

an input. As a result, users may pay unnecessary additional fees unrelated to any received

output.


No clear way to exploit this issue has been identified within the current <mark>`AntiSandwichHook`</mark>

implementation. However, since <mark>`BaseDynamicAfterFee`</mark> is an abstract contract designed to

be extended by future hooks, consider modifying the logic in <mark>`BaseDynamicAfterFee`</mark> to only

apply the fee when <mark>`unspecifiedAmount`</mark> represents the output side of the swap. This

ensures that users are not charged fees based on their input amounts and preserves the

intended semantics of post-swap fee enforcement.


**_Update:_** _[Resolved in pull request #86](https://github.com/OpenZeppelin/uniswap-hooks/pull/86)_ _[at commit 2678eb9. The team stated:](https://github.com/OpenZeppelin/uniswap-hooks/commit/2678eb92ab15270837e6be5972bedf314636c529)_


_We updated the_ _<mark>`BaseDynamicAfterFee`</mark>_ _logic to differentiate between_ _<mark>`exactInput`</mark>_

_or_ _<mark>`exactOutput`</mark>_ _swaps, being more explicit about handling_ _<mark>`unspecifiedAmount`</mark>_

_instead of only outputs. In order to be more explicit, we renamed_ _<mark>`_getTargetOutput`</mark>_

_to_ _<mark>`_getTargetUnspecified`</mark>_ _<mark>.</mark>_ _In the_ _<mark>`AntiSandwichHook`</mark>_ _level, we removed the_

_<mark>`_handleCollectedFees`</mark>_ _functions, leaving the handling of tokens to be written_

_directly on_ _<mark>`_afterSwapHandler`</mark>_ _<mark>.</mark>_


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − Medium Severity − 10


## **Low Severity**

### **L-01 Missing Docstrings**

Throughout the codebase, multiple instances of missing docstrings were identified:








In <mark>`BaseHook.sol`</mark> <mark>,</mark> the <u><mark>`[poolManager](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/./src/base/BaseHook.sol#L30)`</mark></u> <u>state variable</u>

In <mark>`LiquidityPenaltyHook.sol`</mark> <mark>,</mark> all state variables



Consider thoroughly documenting all functions (and their parameters) that are part of any

contract's public API. Functions implementing sensitive functionality, even if not public, should

[be clearly documented as well. When writing docstrings, consider following the Ethereum](https://solidity.readthedocs.io/en/latest/natspec-format.html)

<u>[Natural Specification Format](https://solidity.readthedocs.io/en/latest/natspec-format.html)</u> (NatSpec).


**_Update:_** _[Resolved in pull request #85](https://github.com/OpenZeppelin/uniswap-hooks/pull/85)_ _[at commit 933feb7.](https://github.com/OpenZeppelin/uniswap-hooks/commit/933feb7471bbb1a7ec838bfac46da1feb30a7b78)_

### **L-02 Liquidity Penalty Can Be Circumvented** **Using Secondary Accounts**


<u><mark>`[LiquidityPenaltyHook](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LiquidityPenaltyHook.sol)`</mark></u> is designed to mitigate JIT liquidity attacks by penalizing fee

collection when liquidity is added and removed within a short window

( <u><mark>`[blockNumberOffset](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LiquidityPenaltyHook.sol#L63)`</mark></u> <mark>)</mark> . Fees accrued during this window are redirected to active in-range

LPs, thereby not giving incentives to opportunistic liquidity provision around swaps. However, a

coordinated attack involving multiple accounts can still be used to bypass this penalty

mechanism under specific conditions.


The core of this exploit lies in the ability to manipulate who receives the penalty donation.

Because the donated fees are distributed to whoever is in-range at the time of liquidity

removal, an attacker can use a secondary account to strategically position liquidity in an

otherwise empty tick range. The attack proceeds as follows:



1.


2.



**Setup:** The attacker (Account B) provides a small amount of liquidity in a distant or low
traffic tick range where no other liquidity exists.

**JIT Execution:** After some blocks, the main attacker account (Account A) adds a large

liquidity position around the current tick, anticipating incoming user swaps. These swaps

generate fees that accrue to A, but are withheld by the hook due to the JIT window.


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − Low Severity − 11


3.


4.



**Fee Redirection:** After fees are generated, A moves the pool’s price into B’s tick range

via a swap. When A removes liquidity, the hook penalizes the action by donating fees to

the in-range position (B’s position). B can then immediately withdraw the donated fees.

**Optional Reversion:** A can optionally swap again to return the pool to its original state.



Although this strategy is technically feasible, it is rarely practical in real-world conditions. The

attack relies on the attacker being able to move the price into a specific tick range, something

that becomes significantly more costly and difficult as pool liquidity increases. In highly liquid

pools, the cost of such manipulation often outweighs the potential gain from the collected fees.

Furthermore, to extract meaningful profit, the attacker would need to intercept a large volume

of user swaps within the JIT window, which introduces additional uncertainty and complexity.


Due to these constraints, while the mechanism remains exploitable in theory, it is of low

practical viability. The attacker must incur high costs to control price movement and depend on

timing a substantial amount of user activity, both of which reduce the profitability and feasibility

of the exploit. As such, this issue has been categorized as having a low severity. It highlights a

subtle limitation in the fee donation logic of the hook but does not pose a realistic threat under

normal market conditions. Nonetheless, developers and protocol designers should remain

aware of the potential for fee redirection through coordinated account behavior, especially in

low-liquidity pools.


Consider expanding the hook’s docstrings to explicitly mention the possibility of coordinated

multi-account strategies redirecting penalties, particularly in low-liquidity environments, to

ensure that downstream integrators are aware of this edge case.


**_Update:_** _[Resolved in pull request #89](https://github.com/OpenZeppelin/uniswap-hooks/pull/89)_ _[at commit bd7b885.](https://github.com/OpenZeppelin/uniswap-hooks/pull/89/commits/bd7b885da11b954b062b641056a7110422d18f4f)_

### **L-03 Misleading Naming in getTargetOutput Can** **Cause Developer Confusion**


The <u><mark>`[getTargetOutput](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/AntiSandwichHook.sol#L173)`</mark></u> function calculates the unspecified amount in a swap based on the

beginning-of-block pool state. This value can represent either the input or output of the trade,

depending on the swap direction and whether it is an exact input or exact output swap.

Despite this, the function name implies it that always returns an output amount, which does not

accurately reflect its behavior.


Consider renaming the function to <mark>`getTargetUnspecifiedAmount`</mark> to more clearly convey

that the returned value may be either the input or the output. This would reduce potential

confusion for developers and improve the overall clarity and maintainability of the code.


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − Low Severity − 12


**_Update:_** _[Resolved in pull request #86. The team stated:](https://github.com/OpenZeppelin/uniswap-hooks/pull/86)_


_We renamed_ _<mark>`_getTargetOutput`</mark>_ _to_ _<mark>`_getTargetUnspecified`</mark>_ _<mark>.</mark>_

## **Notes & Additional** **Information**

### **N-01 Documentation Mismatch in** **getLastAddedLiquidityBlock Function**


The comment above the <mark>`getLastAddedLiquidityBlock`</mark> function within the

<u><mark>`[LiquidityPenaltyHook](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LiquidityPenaltyHook.sol#L266)`</mark></u> contract incorrectly indicates that it tracks the <mark>`withheldFees`</mark>

for a liquidity position. In reality, the function returns the block number corresponding to the

last liquidity addition from <mark>`_lastAddedLiquidityBlock`</mark> <mark>.</mark>


This inconsistency between the documentation and the actual code behavior can lead to

developer confusion and should be corrected to accurately reflect the function's purpose.


**_Update:_** _[Resolved in pull request #85](https://github.com/OpenZeppelin/uniswap-hooks/pull/85)_ _[at commit 86facc4.](https://github.com/OpenZeppelin/uniswap-hooks/commit/86facc4c54e69ea5492f99126f259822923f6a16)_

### **N-02 Variables Initialized With Their Default** **Values**


Throughout the codebase, multiple instances of variables being initialized with their default

values were identified:








In <mark>`BaseCustomCurve.sol`</mark> <mark>,</mark> the <u><mark>`[amount0](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/./src/base/BaseCustomCurve.sol#L191)`</mark></u> and <u><mark>`[amount1](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/./src/base/BaseCustomCurve.sol#L192)`</mark></u> variables

In <mark>`LimitOrderHook.sol`</mark> <mark>,</mark> the <u><mark>`[amount0](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/./src/general/LimitOrderHook.sol#L650)`</mark></u> and <u><mark>`[amount1](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/./src/general/LimitOrderHook.sol#L651)`</mark></u> variables



To avoid wasting gas, consider not initializing variables with their default values.


**_Update:_** _[Resolved in pull request #85](https://github.com/OpenZeppelin/uniswap-hooks/pull/85)_ _[at commit 9cb169c.](https://github.com/OpenZeppelin/uniswap-hooks/commit/9cb169c0539b7489023afa4016caa242b8ce9a34)_


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − Notes & Additional

Information − 13


### **N-03 Missing Return Statement in Withdraw** **Callback Branch**

Within the <mark>`unlockCallback`</mark> function of the <u><mark>`[LimitOrderHook](https://github.com/OpenZeppelin/uniswap-hooks/blob/3e9fa228ec0f7fe05a95e09e25442466b459a712/src/general/LimitOrderHook.sol#L474)`</mark></u> contract, the branch

handling the <mark>`Withdraw`</mark> callback type decodes the withdrawal data and calls

<mark>`_handleWithdrawCallback(withdrawData)`</mark> but does not return any value. The function

is declared to return <mark>`bytes memory`</mark> <mark>,</mark> so all branches are expected to return an encoded byte

array.


This omission can lead to undefined behavior at runtime and is inconsistent with the function’s

signature. Consider returning the necessary value in the branch handling the <mark>`Withdraw`</mark>

callback type.


**_Update:_** _[Resolved in pull request #85](https://github.com/OpenZeppelin/uniswap-hooks/pull/85)_ _[at commit 66231a1. The team stated:](https://github.com/OpenZeppelin/uniswap-hooks/commit/66231a10ef27098178b29f311bdf1cab8b6d6cea)_


_The specific branch doesn't have any value to return, but in order to prevent undefined_

_behavior, we updated the function to return_ _<mark>`ZERO_BYTES`</mark>_ _in that branch_


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − Notes & Additional

Information − 14


## **Conclusion**

The audited codebase introduces three new hook contracts: <mark>`AntiSandwichHook`</mark> to protect

from sandwich attacks, <mark>`LimitOrderHook`</mark> for placing limit orders, and

<mark>`LiquidityPenaltyHook`</mark> to handle potential penalties for JIT attacks. In addition, some

small changes introduced since the previous release were also included in the scope.


After an initial audit of release <mark>`v1.1.0-rc.1`</mark> <mark>,</mark> multiple high- and critical-severity vulnerabilities

were identified, mainly related to the nuances of the inner mechanisms of Uniswap v4. The

codebase was refactored and previously identified issues were tackled, as such the codebase

went through another audit, the output of which is this report. The audit identified one high
severity issue, while the previously reported issues have been resolved.


The Uniswap Foundation team is appreciated for being responsive and helpful throughout the

audit period. The supplied documentation was also enough to provide the audit team with the

necessary context.


OpenZeppelin Uniswap Hooks v1.1.0 RC 2 Audit − Conclusion − 15


