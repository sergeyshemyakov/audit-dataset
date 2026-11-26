### | security

# **OpenZeppelin** **Uniswap Hooks** **v1.1.0 RC 1 Audit**

#### **July 3, 2025**


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  3


Scope ____________________________________________________________________________  4


System Overview __________________________________________________________________  5

AntiSandwichHook 5

LiquidityPenaltyHook 5

LimitOrderHook 6

Differences from the Previous Version 6


Critical Severity ____________________________________________________________________  8

C-01 JIT Liquidity Penalty Can Be Bypassed 8

C-02 Asymmetric First In-Block Swap Initialization Leads to Stale State 9


High Severity ____________________________________________________________________ 10

H-01 Limit Orders Can Be Incorrectly Filled 10

H-02 Accrued Limit Order Fees Can Be Stolen 12

H-03 Liquidity Penalty Can Be Circumvented Using Secondary Accounts 13

H-04 Incorrect Unspecified Amount Handling Breaks Anti-Sandwich Logic 14

H-05 Sandwich Attack Possible via JIT Attack in AntiSandwichHook 15

H-06 Incorrect Handling of unspecifiedAmount Leads to Overcharging 16

H-07 Integer Underflow in _getTargetOutput Due to Improper Type Casting 17

H-08 Missing Liquidity Total Update in withdraw 17

H-09 Incorrect Timing of removingAllLiquidity Flag Calculation in cancelOrder 19


Medium Severity _________________________________________________________________ 19

M-01 Block Number Dependency 19

M-02 Incorrect Usage of Returned Balance Delta 20

M-03 Anti-Sandwich Mechanism Also Breaks Price Reliability at the Start of a Block 21

M-04 Incorrect slot0 Persistence on !zeroForOne Swaps Causes Inconsistent Pricing Logic 21


Low Severity ____________________________________________________________________ 22

L-01 Incomplete Docstrings 22


Notes & Additional Information ____________________________________________________ 23

N-01 Missing Named Parameters in Mappings 23

N-02 Custom Errors in require Statements 23

N-03 Unused Error 24


Conclusion ______________________________________________________________________ 25


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Table of Contents − 2


## **Summary**

**Type** DeFi


**Timeline** From 2025-04-25
To 2025-05-12


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



2 (0 resolved)


9 (0 resolved)


4 (0 resolved)



**Total Issues** 19 (0 resolved)



**Low Severity Issues** 1 (0 resolved)



**Notes & Additional**
**Information**



3 (0 resolved)



OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Summary − 3


## **Scope**

This audit report details the comprehensive analysis performed on a set of custom Uniswap V4

hooks. These hooks have been specifically designed to enhance the functionality and security

of Uniswap V4 liquidity pools.


[The audit was performed on the release-v1.1.0-rc.1](https://github.com/OpenZeppelin/uniswap-hooks/blob/v1.1.0-rc.1/) [branch of the OpenZeppelin/uniswap-](https://github.com/OpenZeppelin/uniswap-hooks)

<u>[hooks](https://github.com/OpenZeppelin/uniswap-hooks)</u> repository at commit <u>[0879747.](https://github.com/OpenZeppelin/uniswap-hooks/commit/087974776fb7285ec844ca090eab860bd8430a11)</u>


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

of the scope has been audited on its diff against commit <u>[cb6d90c.](https://github.com/OpenZeppelin/uniswap-hooks/tree/cb6d90c363fa77a89410f9034b3b36875d108dc0)</u>


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Scope − 4


## **System Overview**

### **`AntiSandwichHook`**

The <mark>`AntiSandwichHook`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol)</u> implements a sandwich-resistant Automated Market

Maker (AMM) design intended to mitigate sandwich attacks, whereby malicious actors exploit

the transaction order within a block to extract value at the expense of ordinary users. This is

achieved by enforcing that no trade is executed at a more favorable price than what was

available at the start of the current block.


[At the beginning of each block, the hook records](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L88) a checkpoint of the pool’s price and state.

When the first swap of the block occurs, this checkpoint is saved and used as a baseline.

Subsequent swaps in the same block are then compared against this checkpoint. For <u>[certain](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L176)</u>

trade directions, the hook restricts users from receiving a better execution price than what was

available at the block’s start, effectively neutralizing the typical profit opportunities exploited in

sandwich strategies.


To enforce this, the hook uses a mechanism where excess output tokens, when a swap would

otherwise execute at a better price, are withheld and <u>[donated](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L222)</u> back to the pool, benefiting all

liquidity providers. This creates a fairer execution environment and significantly reduces the

economic incentives for front-running and back-running attacks.

### **`LiquidityPenaltyHook`**


The <mark>`LiquidityPenaltyHook`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol)</u> is designed to protect against Just-In-Time (JIT)

liquidity attacks, whereby sophisticated actors rapidly add and remove liquidity around large

trades to capture fees without taking on meaningful market risk. This form of behavior can

erode the returns of long-term liquidity providers and reduce the predictability and fairness of

fee distribution.


To mitigate this, the hook introduces a time-based penalty mechanism. Specifically, it <u>[tracks](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol#L92)</u>

the block number when liquidity is added and checks how many blocks have passed when

liquidity is removed. <u>[If liquidity is removed too soon, within a configurable block offset](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol#L115)</u>

<u>[threshold, the hook penalizes](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol#L61)</u> the position by donating a portion (up to 100%) of the earned

fees back to the pool. The penalty is linearly scaled depending on how soon the removal

occurs relative to the configured threshold.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − System Overview − 5


### **`LimitOrderHook`**

The <mark>`LimitOrderHook`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol)</u> is a hook meant to allow users to create limit orders

leveraging Uniswap v4 out-of-range liquidity positions. When a user creates an out-of-range

liquidity position with a tick range width of 1 <mark>`tickSpacing`</mark> <mark>,</mark> only one of the two assets is

required, effectively simulating the process of <u>[placing](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L221)</u> an order into an order book at a specific

price (the tick).


When swapping makes it so that the tick crosses the lower and upper tick of the _order_ tick

range, the order can be <u>[considered](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L209)</u> filled, since the swap effectively consumed the liquidity

present in that tick range and swapped it for the opposite asset. The contract also features

additional functionalities such as the following:











Users' orders are <u>[cumulated](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L248)</u> if they are within the same tick ranges, which is exactly how

an order book would do it.

Users can cancel their orders using the <mark>`cancelOrder`</mark> <u>[function](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L281)</u> if they have not been

filled. If an order is canceled, the fees that such liquidity position might have generated

are distributed pro bono to all members of the same liquidity position (the same order in

the order book) or withdrawn by the user if theirs is the last liquidity in that specific

range.

Users can withdraw the proceeds of their filled orders through the <mark>`withdraw`</mark> <u>[function.](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L342)</u>


### **Differences from the Previous Version**

Apart from the new contracts, some changes have also been made to the existing contracts:













The <mark>`IHooksEvents`</mark> <u>[interface](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/interfaces/IHookEvents.sol)</u> has been added, which defines some common event

emissions. In addition, the <u><mark>`[BaseAsyncSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/base/BaseAsyncSwap.sol)`</mark></u> <mark>,</mark> <u><mark>`[BaseCustomAccounting](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/base/BaseCustomAccounting.sol)`</mark></u> <mark>,</mark>

<u><mark>`[BaseCustomCurve](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/base/BaseCustomCurve.sol)`</mark></u> <mark>,</mark> and <u><mark>`[BaseDynamicAfterFee](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/fee/BaseDynamicAfterFee.sol)`</mark></u> <mark>c</mark> ontracts have been modified to

emit the corresponding events where appropriate.

The <mark>`CurrencySettler`</mark> <u>[library](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/utils/CurrencySettler.sol)</u> has been modified to include the usage of <mark>`SafeERC20`</mark> <mark>,</mark>

and to return early when amounts are 0 since some tokens might revert with such values.

The <mark>`BaseAsyncSwap`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/base/BaseAsyncSwap.sol)</u> now has an <mark>`internal`</mark> and <mark>`override`</mark> able

<mark>`_calculateSwapFee`</mark> function that can return the amount of swap fees to apply in

case it is needed (currently returning 0).

The <mark>`BaseCustomAccounting`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/base/BaseCustomAccounting.sol)</u> now supports the usage of <mark>`salt`</mark> <mark>s</mark> for liquidity

positions, so that users can mark their unique positions by providing a <mark>`salt`</mark> value. It

also features a new <mark>`_handleAccruedFees`</mark> function to handle fees accrued in liquidity

positions.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − System Overview − 6


Similarly, the <mark>`BaseCustomCurve`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/base/BaseCustomCurve.sol)</u> now has an <mark>`override`</mark> <mark>a</mark> ble

<mark>`_getSwapFeeAmount`</mark> function to calculate the fees collected by a swap.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − System Overview − 7


## **Critical Severity**

### **C-01 JIT Liquidity Penalty Can Be Bypassed**

The <mark>`LiquidityPenaltyHook`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol)</u> implements a mechanism to penalize JIT liquidity

provision by imposing a <u>[penalty](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol#L119)</u> fee on positions that are added and removed within a short

[timeframe (defined](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol#L61) by <mark>`blockNumberOffset`</mark> <mark>)</mark> . This aims to prevent sandwich attacks where

traders add liquidity just before a large swap, collect fees from that swap, and then

immediately withdraw their liquidity.


When liquidity is removed before the configured <mark>`blockNumberOffset`</mark> number of blocks has

passed, the hook calculates a penalty based on the fees earned ( <mark>`feeDelta`</mark> <mark>)</mark> [and donates](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol#L121) this

penalty back to the pool, effectively reducing the profit from JIT liquidity tactics. However, there

is a vulnerability that allows a complete bypass of the penalty mechanism through a sequence

of operations leveraging Uniswap v4's fee collection behavior. In Uniswap v4, when an

<mark>`increaseLiquidity`</mark> operation is performed on an existing position, it automatically collects

all accrued fees and <u>[credits](https://github.com/Uniswap/v4-core/blob/main/src/libraries/Pool.sol#L189)</u> them to the user, resetting <mark>`feesOwed`</mark> to zero.


The <mark>`LiquidityPenaltyHook`</mark> calculates penalties based on <mark>`feeDelta`</mark> <u>[from](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol#L105)</u> the

<mark>`afterRemoveLiquidity`</mark> hook, which represents uncollected fees at the time of liquidity

removal. By strategically performing an <mark>`increaseLiquidity`</mark> operation with a minimal

amount before removing all liquidity, an attacker can collect all fees separately from the

removal action, resulting in a <mark>`feeDelta`</mark> of zero during the liquidity removal and, thus,

avoiding the intended penalty entirely.



1.

2.

3.


4.



Attacker adds substantial liquidity position to a pool.

Target swap executes, generating fees for the attacker's position.

Attacker calls <mark>`increaseLiquidity`</mark> with a minimal amount (e.g., 1 wei), which:

  - collects all accrued fees and transfers them to the attacker

  - calls <mark>`_afterAddLiquidity`</mark> hook (which only records the block number but

does not penalize)

  - resets <mark>`feesOwed`</mark> to zero

Attacker immediately removes all liquidity. This calls <mark>`_afterRemoveLiquidity`</mark> <mark>,</mark> but

since <mark>`feeDelta`</mark> is now zero, the penalty calculation yields zero.



This vulnerability completely undermines the core security mechanism of the

<mark>`LiquidityPenaltyHook`</mark> contract. It allows JIT liquidity providers to execute sandwich


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Critical Severity − 8


attacks with zero penalty, defeating the entire purpose of the contract. Since the penalty can

be fully bypassed, there is effectively no protection against JIT manipulation, leaving pools

vulnerable to the exact attacks that this hook was designed to prevent.


The economic impact is significant since attackers can extract value from ordinary traders

through JIT tactics without incurring the intended penalties, resulting in a direct transfer of

value from normal users to manipulators.


The simplest immediate fix would be to extend the hook permissions to also monitor

<mark>`beforeAddLiquidity`</mark> events and track fee collection that occurs during liquidity increases,

accounting for these collected fees when calculating penalties during eventual liquidity

removal.

### **C-02 Asymmetric First In-Block Swap** **Initialization Leads to Stale State**


The <u><mark>`[AntiSandwichHook](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L47)`</mark></u> contract aims to prevent sandwich attacks by ensuring that swaps

adhere to prices from the beginning of the block. It uses a checkpoint, stored in the

<u><mark>`[_lastCheckpoints](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L59)`</mark></u> mapping, to calculate an expected output in <u><mark>`[_getTargetOutput](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L167)`</mark></u> <mark>.</mark>


The primary issue is how the <u><mark>`[_lastCheckpoints[poolId].state](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L56)`</mark></u> (specifically its <mark>`ticks`</mark>

component) is populated, leading to potentially stale or incomplete data.



1.


2.


3.



In <u><mark>`[_beforeSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L77)`</mark></u> <mark>,</mark> for a new block, only <u><mark>`[_lastCheckpoints[poolId].slot0](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L88)`</mark></u>

(containing the initial tick and <mark>`sqrtPriceX96`</mark> <mark>)</mark> is updated from the pool's current state.

The more comprehensive <u><mark>`[_lastCheckpoints[poolId].state](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L56)`</mark></u> (which includes

<u><mark>`[state.ticks](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L131-L134)`</mark></u> <mark>,</mark> <u><mark>`[state.liquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L141)`</mark></u> <mark>,</mark> and its own <u><mark>`[state.slot0](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L138)`</mark></u> <mark>)</mark> is intended to be

initialized or updated in the <u><mark>`[_afterSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L106)`</mark></u> function, specifically after the first swap of the

block.

The logic in <u><mark>`[_afterSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L106)`</mark></u> to populate <u><mark>`[_lastCheckpoints[poolId].state.ticks](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L131-L134)`</mark></u>

iterates using <mark>`for (int24 tick = _lastCheckpoint.slot0.tick(); tick <`</mark>

<mark>`tickAfter; tick += key.tickSpacing)`</mark> <mark>.</mark> Here,

<u><mark>`[_lastCheckpoint.slot0.tick()](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L123)`</mark></u> refers to the tick at the start of the block

(captured in <mark>`_beforeSwap`</mark> <mark>)</mark>, while <u><mark>`[tickAfter](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L122)`</mark></u> is the tick _after_ the first swap has been

completed.



The problem arises if the first swap in a block does not result in <u><mark>`[tickAfter](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L122)`</mark></u> being strictly

greater than <u><mark>`[_lastCheckpoint.slot0.tick()](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L123)`</mark></u> (e.g., the tick remains the same or

decreases). In this scenario, the <mark>`for`</mark> [loop in line 123](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L123) will not execute. Consequently,


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Critical Severity − 9


<u><mark>`[_lastCheckpoints[poolId].state.ticks](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L131-L134)`</mark></u> will not be populated with fresh data for the

current block. It will retain stale tick data from a previous block or remain uninitialized.


Critically, even if this loop does not execute, <u><mark>`[_lastCheckpoint.blockNumber](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L54)`</mark></u> _is_ updated

to the current <mark>`block.number`</mark> [in line 119. This prevents any subsequent calls to](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L119)

<u><mark>`[_afterSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L106)`</mark></u> within the same block from re-attempting to initialize these tick values, as the

<mark>`_lastCheckpoint.blockNumber != blockNumber`</mark> [condition in line 118](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L118) will be <mark>`false`</mark> <mark>.</mark>


If the first swap in a block does not advance the tick (or moves it backward),

<u><mark>`[_lastCheckpoint.state.ticks](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L131-L134)`</mark></u> is not updated for that block. Subsequent swaps in the

same block will then call <u><mark>`[_getTargetOutput](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L167)`</mark></u> <mark>,</mark> which relies on this

<u><mark>`[_lastCheckpoint.state](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L183)`</mark></u> for its simulation. The simulation will use stale or uninitialized tick

data, leading to an incorrect <mark>`targetOutput`</mark> and potentially negating the anti-sandwich

protection.


Consider initializing the full start-of-block snapshot, including all necessary components of

<u><mark>`[_lastCheckpoints[poolId].state](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L56)`</mark></u> (such as <mark>`slot0`</mark> <mark>,</mark> <mark>`liquidity`</mark> <mark>,</mark> and a relevant range

of <mark>`ticks`</mark> <mark>)</mark>, within the <u><mark>`[_beforeSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/release-v1.1-rc.0/src/general/AntiSandwichHook.sol#L77)`</mark></u> hook when a new block is detected. This approach

would ensure that the checkpoint is based purely on the state at the beginning of the block,

independent of the effects or tick movements of the first swap. This would involve fetching tick

data around <mark>`_lastCheckpoint.slot0.tick()`</mark> at the beginning of the block.

## **High Severity**

### **H-01 Limit Orders Can Be Incorrectly Filled**


The <mark>`LimitOrderHook`</mark> <u>[contract uses](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol)</u> the <mark>`_getCrossedTicks`</mark> <u>[function](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L613)</u> to determine which

ticks were crossed during a swap by comparing the current pool tick with the previously stored

[tick. It then processes](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L209) any limit orders within that range as filled in the <mark>`_afterSwap`</mark> <u>[function.](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L191)</u>


However, there is an edge case where limit orders can be incorrectly filled when one of the

following happens:









A swap moves the tick into a limit order range (crossing the lower boundary but not the

upper boundary).

A subsequent swap moves the tick back in the opposite direction (crossing the lower

boundary again).


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − High Severity − 10


This is demonstrated by the following scenario:


Consider a pool with:

```
Current tick: -200
Tick spacing: 10
Limit order in range: [0, 10]

```

Sequence of events:



1.


2.


3.



A swap moves the tick to 5 (increasing tick, crosses the lower boundary at 0).

<mark>`tickLowerLast`</mark> <u>[is](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L203)</u> set <u>[to 0](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L618)</u> (the highest tick that was crossed).


A swap then moves the tick from 5 to -5 (decreasing tick, crosses the lower boundary

again).


<mark>`_getCrossedTicks`</mark> <u>[calculates:](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L613-L628)</u>


```
tickLower = -10 (current tick rounded down)
tickLowerLast = 0 (from previous swap)

```

and it returns (-10, 0, 0) as the range of crossed ticks.



4.



[The for loop](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L208) in <mark>`_afterSwap`</mark> iterates through this range exactly once, hitting tick 0. The

limit order at [0, 10] is marked as <u>[filled](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L563)</u> and deleted from the pool.



This is incorrect because the limit order was only partially filled (the price never crossed the

upper boundary at tick 10).


The limit order filling mechanism should be modified to properly track when an order is fully

filled by ensuring both boundaries of the order range have been crossed. One of the following

approaches could be taken to address this:









Track both the lower and upper boundaries of limit orders

Only mark an order as filled when both boundaries have been crossed

Alternatively, implement a mechanism to handle partial fills, allowing users to claim the

filled portion while keeping the remainder of the order active.



At minimum, consider revising the <mark>`_getCrossedTicks`</mark> function to properly handle the case

when a tick is crossed multiple times in opposite directions to avoid prematurely marking

orders as filled.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − High Severity − 11


### **H-02 Accrued Limit Order Fees Can Be Stolen**

In the <mark>`LimitOrderHook`</mark> <u>[contract, a limit order is](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol)</u> <u>[one](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L228)</u> <mark>`tickSpacing`</mark> wide and is <u>[considered](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L209)</u>

_filled_ <u>[when](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L198)</u> the tick goes from the lower tick of the <mark>`tickSpacing`</mark> to the upper tick.


In Uniswap, a tick is a small price difference, but the <mark>`tickSpacing`</mark> is multiple ticks. For

[example, the default tick spacing in a 1% fee pool is](https://arbiscan.io/address/0x80A9ae39310abf666A87C743d6ebBD0E8C42158E#readContract#F14) 200, which corresponds to a price

difference between <mark>`tickSpacings`</mark> of 2.02%. With this significant price range between

<mark>`tickSpacing`</mark> <mark>,</mark> the price can land within a limit order and multiple swaps can occur without

fully crossing over to the other side of <mark>`tickSpacing`</mark> <mark>,</mark> which would lead to significant accrual

of fees for the liquidity that makes up the limit order.


When limit orders are filled, the fees are added to the tokens that are claimable as part of <u>[the](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L569)</u>

<mark>`delta`</mark> <mark>.</mark> Upon withdrawal, the total token amount is divided based on how much liquidity a

user has <u>[provided.](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L362)</u>


Suppose that an unfilled limit order has accrued significant fees. The attacker can execute this

sequence in one block:



1.

2.

3.



Create a large limit order, capturing 90% of the limit order liquidity for that tick spacing.

Swap so that the <mark>`tickSpacing`</mark> is crossed and the limit order is filled.

Withdraw once filled the limit order.



Since all the fees collected by the limit order liquidity are split based on the share of liquidity

when the order is filled, regardless of how much of the fees they were _responsible for_ or how

long their position was active, the attacker captures the majority of fees despite providing

liquidity for less than 1 block. They capture fees that were accrued before they were ever an

active liquidity provider. Moreover, the <u>[comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L305)</u> on canceled orders mentions that the fee is

given to the existing order. It does not take into account that future liquidity providers can

claim/steal a portion of these fees.


Consider tracking the timestamp or block number when each user adds liquidity, and

distributing fees only based on the portion of fees accrued after that point. This would prevent

newly added liquidity, especially JIT additions, from unfairly claiming fees that were

accumulated before their participation. Alternatively, maintaining per-user fee snapshots would

allow precise and fair distribution of rewards.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − High Severity − 12


### **H-03 Liquidity Penalty Can Be Circumvented** **Using Secondary Accounts**

The <mark>`LiquidityPenaltyHook`</mark> <u>[contract](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol)</u> is designed to penalize JIT liquidity provision by

donating fees to the pool when liquidity is added and removed within a short time window

(defined by <mark>`blockNumberOffset`</mark> <mark>)</mark> . This discourages attackers from earning fees unfairly

from the swaps they anticipate. However, the penalty mechanism can be bypassed using a

coordinated attack involving two accounts, exploiting how fee donation rewards in-range

liquidity providers at the time of removal.


Below is an example simulating how an attacker could bypass the JIT protection using two

coordinated accounts:



1.

2.


3.


4.



**Setup:** Current tick is in a stable range (e.g., 10,000).

**Step 1 – Positioning:** Attacker’s secondary account (Account B or "B") adds a small

liquidity position in an out-of-range tick window (e.g., [-13,000, -12,000]) where no other

liquidity exists.

**Step 2 – Fee Capture:** In the next block:

  - Primary account (Account A or "A") adds large liquidity in the current tick.

  - Victim executes a large swap, generating fees for A.

**Step 3 – Fee Redirection:**




     - A swaps to move the price into B’s tick range.

     - A removes liquidity. Since removal happens within the offset window,

<mark>`LiquidityPenaltyHook`</mark> forcibly donates accrued fees back to the pool.

     - B, now the sole in-range provider, removes liquidity and receives the donated fees.

     - A swaps again to restore the original tick range.


This sequence allows Account B to collect fees originally earned by Account A, effectively

bypassing the penalty that would otherwise reduce A’s profits. Since the hook donates to

whoever is in range during removal, and has no mechanism to detect coordination between A

and B, this type of attack is feasible and profitable.


Consider enhancing the hook logic to monitor for abrupt and large tick changes, particularly

those occurring within a single block. If such behavior is detected, fee donations could be

withheld, delayed, or proportionally distributed over time to prevent their full capture by

opportunistically positioned accounts. In addition, donation eligibility could be conditioned on

the continuity and persistence of the beneficiary’s liquidity, reducing the incentive for short
lived, strategically placed positions that aim to exploit transient price shifts.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − High Severity − 13


### **H-04 Incorrect Unspecified Amount Handling** **Breaks Anti-Sandwich Logic**

The current implementation of the <mark>`AntiSandwichHook`</mark> [contract assumes](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L167-L198) that the

“unspecified amount” in a swap always refers to the output amount the user will receive.

However, it can also represent the input amount that the user is willing to pay. Due to this

flawed assumption, the anti-sandwich protection becomes ineffective in certain conditions,

allowing an attacker to successfully execute a sandwich attack.


**Exploit Scenario**



1.


2.


3.



Attacker initiates a swap from token₀ to 10,000 token₁ <mark>(</mark> <mark>`zeroForOne = true`</mark> <mark>)</mark> .



Victim follows up with a swap from 10,000 token₀ to 9,500 token₁ <mark>(</mark> <mark>`zeroForOne =`</mark>

<mark>`true`</mark> <mark>)</mark> .

Attacker performs the closing leg of the sandwich, swapping 10,000 token₁ back to

token₀ ( <mark>`zeroForOne = false`</mark> <mark>)</mark> .

  - The attacker specifies only how much they want to receive, e.g., 12,000 token₀.




- <mark>`unspecified amount`</mark> <mark>:</mark> the amount (input) the attacker must pay: 10,000

- <mark>`targetOutput`</mark> <mark>:</mark> set to 10,000, as that is what the attacker receives.




- <mark>`unspecified amount`</mark> <mark>:</mark> now represents how much token₁ the attacker is willing



to pay, say 10,000.

     - The code calculates <mark>`targetOutput`</mark> using the initial state from the first trade

(before the victim’s), which gives a value of 12,000.

     - Since <mark>`targetOutput > unspecified amount`</mark> <mark>,</mark> the hook incorrectly **caps**

**<mark>`targetOutput`</mark>** **to 10,000**, which does not trigger a fee or block the swap.


As a result, the attacker successfully extracts profit — swapping 10,000 token₁ for 12,000

token₀ — completing the sandwich attack.


A similar attack is also possible in the reverse direction, such as: <mark>`!zeroForOne → !`</mark>

<mark>`zeroForOne → zeroForOne`</mark> <mark>.</mark>


The vulnerability stems from treating the “unspecified amount” exclusively as the amount to be

received instead of handling both input and output cases correctly.


To prevent this class of sandwich attacks, the anti-sandwich hook must distinguish whether the

unspecified amount represents input or output. In case it represents the amount to be paid

(i.e., input), then:







if the unspecified amount is greater than <mark>`targetOutput`</mark> <mark>,</mark> then <mark>`targetOutput`</mark> must

be set equal to the unspecified amount


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − High Severity − 14


if the <mark>`targetOutput`</mark> is greater than the unspecified amount, then the user must end

up paying the <mark>`targetOutput`</mark> amount instead


### **H-05 Sandwich Attack Possible via JIT Attack in** **`AntiSandwichHook`**

The <u><mark>`[AntiSandwichHook](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L47)`</mark></u> contract attempts to mitigate sandwich attacks by ensuring that

swaps do not execute at prices better than those available at the beginning of the block. This

is <u>[enforced](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L167)</u> through an additional fee charged on the swap, which is then donated to the pool

[and distributed](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L206) to active liquidity providers (LPs) at the tick where the swap concludes.


However, a profitable sandwich strategy remains viable due to the ability of attackers to

manipulate liquidity positions within the same block. The vulnerability emerges from the fact

that liquidity provision and removal are permissionless and costless (excluding gas), and the

redistribution of the penalized amount is proportional to the LP share at the final tick of the

swap.


A possible attack scenario is as follows:



1.

2.

3.


4.


5.

6.



**Alice initiates a** **<mark>`!zeroForOne`</mark>** **swap**, <u>[setting](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L138)</u> the price checkpoint for the block.

**Bob (victim) performs a second** **<mark>`!zeroForOne`</mark>** **swap**, receiving a worse price.

**Alice adds a large, concentrated liquidity position** in the tick where the pool price will

land, acquiring ~99% of the active liquidity.

**Alice executes a** **<mark>`zeroForOne`</mark>** **swap**, triggering <mark>`_afterSwapHandler`</mark> <mark>,</mark> which donates

the fee to the pool.

**Alice receives 99% of the penalty** back via her dominant liquidity share.

**Alice withdraws the liquidity**, capturing a profit despite the intended penalty.



Consider implementing a protection mechanism against JIT liquidity attacks to prevent users

from briefly injecting large amounts of liquidity immediately before fee redistribution events.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − High Severity − 15


### **H-06 Incorrect Handling of unspecifiedAmount** **Leads to Overcharging**

The dynamic‐fee hooks ( <mark>`BaseDynamicAfterFee`</mark> **_→_** <mark>`AntiSandwichHook`</mark> <mark>)</mark> <u>[assume](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L167-L198)</u> that the

<mark>`unspecifiedAmount`</mark> in a swap is always the output that the user will receive. However, it

can also be the input that the user must pay.









**When** **<mark>`unspecifiedAmount`</mark>** **is output** : capping it by <mark>`_targetOutput`</mark> makes sense,

as it prevents the user from receiving more than the fair amount.

**When** **<mark>`unspecifiedAmount`</mark>** **is input** : capping by <mark>`_targetOutput`</mark> is incorrect. If the

user’s intended input exceeds <mark>`_targetOutput`</mark> <mark>,</mark> the code silently treats the difference

as a “fee,” minting extra tokens and charging the user more than intended.



**Illustrative scenario**



1.


2.



First swap in the block: user wants to receive 10,000 token₀

  - implies an unspecified input of 9,000 token₁

Second swap in the same block: user again wants 10 000 token₀, but now must pay 15

000 token₁.




- <mark>`_targetOutput`</mark> will be <mark>`9,000`</mark> <mark>,</mark> because of the initial state of the block.

- <mark>`unspecifiedAmount`</mark> will be <mark>`15,000`</mark>




- It calculates <mark>`fee = unspecifiedAmount – _targetOutput = 15,000 –`</mark>



<mark>`9,000 = 6,000`</mark> <mark>,</mark> mints 6,000 extra token₁, and effectively charges the user

21,000 instead of 15,000.


Consider adjusting the cap logic in <mark>`_afterSwap`</mark> to distinguish input vs. output cases. When

the <mark>`unspecifiedAmount`</mark> represents the user’s input (the amount they pay), then one of the

following must be done:









If the unspecified amount is greater than <mark>`targetOutput`</mark> <mark>,</mark> then <mark>`targetOutput`</mark> must

be set equal to the unspecified amount.

If <mark>`targetOutput`</mark> is greater than the unspecified amount, then the amount the user

pays must be equal to <mark>`targetOutput`</mark> <mark>.</mark>



This way, the fee will not be applied since <mark>`targetOutput == unspecifiedAmount`</mark> <mark>,</mark> and it

can always be ensured the user pays the highest amount.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − High Severity − 16


### **H-07 Integer Underflow in _getTargetOutput** **Due to Improper Type Casting**

In the <mark>`AntiSandwichHook`</mark> contract, an integer underflow may occur due to the improper

casting of a negative <mark>`int128`</mark> value to <mark>`uint128`</mark> in the <u><mark>`[_getTargetOutput](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L196)`</mark></u> function:

```
int128 target =
  (params.amountSpecified < 0 == params.zeroForOne) ? targetDelta.amount1() :
targetDelta.amount0();
targetOutput = uint256(uint128(target));

```

To understand the issue, consider the following example:

```
SwapParams({
  zeroForOne: true,
  amountSpecified: 10_000 * 1e18,
  sqrtPriceLimitX96: sqrtPriceLimitX96
});

```

In this scenario, the user specifies they want to _receive_ 10,000 units of token1. Since

<mark>`amountSpecified`</mark> is positive and <mark>`zeroForOne`</mark> is <mark>`true`</mark> <mark>,</mark> the swap direction is token0 **_→_**

token1, and the _unspecified amount_ - the amount of token0 that the user must pay — will be

negative.


The logic in <mark>`_getTargetOutput`</mark> selects this negative <mark>`int128`</mark> value ( <mark>`target`</mark> ), directly

casts it to <mark>`uint128`</mark> <mark>,</mark> and then to <mark>`uint256`</mark> <mark>,</mark> without correcting the sign. This results in an

underflow, setting <mark>`targetOutput`</mark> to a very large, incorrect value (e.g., <mark>`2**128 - 1`</mark> <mark>)</mark> .


An attacker could exploit this vulnerability to carry out a profitable sandwich attack.

Specifically, they could execute the final swap in a block with a positive <mark>`amountSpecified`</mark> <mark>,</mark>

which causes the <mark>`target`</mark> (the unspecified input amount) to be negative. As a result, the anti
sandwich mechanism would interpret this as an extremely high <mark>`targetOutput`</mark> <mark>,</mark> allowing the

attacker to extract the expected profits without penalties, completing the sandwich strategy

successfully.


Consider performing a sign check and normalizing before casting to unsigned integers.

### **H-08 Missing Liquidity Total Update in withdraw**


The <mark>`LimitOrderHook`</mark> contract contains an issue in its <mark>`withdraw`</mark> <u>[function](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L342)</u> where the <u>[total](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L359)</u>

<u>[liquidity counter](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L359)</u> is not properly updated when users withdraw their liquidity from filled orders.

When a user withdraws their funds, the contract correctly <u>[deletes](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L356)</u> the individual user's liquidity


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − High Severity − 17


entry with <mark>`delete orderInfo.liquidity[msg.sender]`</mark> <mark>,</mark> but fails to decrease

<mark>`orderInfo.liquidityTotal`</mark> accordingly.


This oversight means that the <mark>`liquidityTotal`</mark> variable continues to reflect an inflated value

that includes withdrawn liquidity. Since this value is <u>[used](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L362)</u> as the denominator when calculating

proportional token distribution for subsequent withdrawals <mark>(</mark> <mark>`amount0 =`</mark>

<mark>`FullMath.mulDiv(orderInfo.currency0Total, liquidity, liquidityTotal)`</mark> <mark>)</mark>,

users withdrawing later will receive systematically smaller amounts than they should. This is

mainly because <mark>`currencyXTotal`</mark> is also <u>[decreased](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L366)</u> at each withdrawal, losing the

percentage ratio of owned shares within the order.


The impact of this issue increases with each withdrawal. As more users withdraw their liquidity,

the discrepancy between the stored total liquidity and the actual remaining liquidity grows

larger. In the worst-case scenario, if a significant portion of users have withdrawn, but the total

has not been updated, the final users might receive substantially less than their fair share of

tokens. In addition, if all users eventually withdraw, some tokens will remain locked in the

contract due to division calculations using an artificially high denominator.


An example is as follows:








Two users have both deposited 500 of liquidity, so <mark>`totalLiquidity`</mark> is 1000.

The order is filled and there's now 1000 of <mark>`currency0`</mark> <mark>.</mark>



The expected outcome is that both users will receive 500 of <mark>`currency0`</mark> but let us see what

happens: when the first user withdraws, <mark>`amount0`</mark> is <mark>`1000 * 500 / 1000`</mark> which is 500.

After this withdrawal, <mark>`currency0Total`</mark> is 500 and <mark>`totalLiquidity`</mark> is 1000. If the second

user withdraws at this point, <mark>`amount0`</mark> will be calculated as <mark>`500 * 500 / 1000`</mark> which ends

up being 250 and not 500.


To address this issue, the <mark>`withdraw`</mark> function should be modified to update the total liquidity

counter whenever a user withdraws. A simple subtraction could be added after the individual

liquidity entry is deleted: <mark>`orderInfo.liquidityTotal -= liquidity;`</mark> <mark>.</mark>


This small change would ensure that the total liquidity accurately reflects the remaining liquidity

in the order at all times, maintaining proportional withdrawals for all participants.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − High Severity − 18


### **H-09 Incorrect Timing of removingAllLiquidity** **Flag Calculation in cancelOrder**

The <mark>`LimitOrderHook`</mark> contract contains a logical flaw in its <mark>`cancelOrder`</mark> <u>[function](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L281)</u>

[pertaining to the calculation](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L313) of the <mark>`removingAllLiquidity`</mark> <u>[flag. This flag determines how](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L105)</u>

fees are allocated in the <mark>`_handleCancelCallback`</mark> <u>[function, but it is being computed at the](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L466)</u>

wrong moment in the execution sequence.


In the current implementation, the contract first <u>[decrements](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L299)</u> the user's liquidity from

<mark>`orderInfo.liquidityTotal`</mark> [and then compares](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L313) the user's liquidity amount with the

updated total. Since the total has already been reduced by the user's contribution, this

comparison will always be evaluated to <mark>`false`</mark> <mark>.</mark> This means that even when a user cancels the

last remaining liquidity in an order, the <mark>`removingAllLiquidity`</mark> flag is incorrectly set to

<mark>`false`</mark> <mark>.</mark>


This issue impacts fee distribution, as <u>[explained](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L490)</u> in the <mark>`_handleCancelCallback`</mark> function.

When a user cancels the last of an order's liquidity, the fees should go to them instead of being

allocated to non-existent remaining liquidity providers. However, the current implementation

incorrectly holds these fees in the contract where they become apparently inaccessible. There

is also a second issue that allows these fees to be stolen: at the order key in the <mark>`orders`</mark>

mapping, the ID is not being reset to <mark>`ORDER_ID_DEFAULT`</mark> <mark>.</mark> This means that someone can

place an order, fill it, and place it again using the same order key as before. This will cause the

order to be effectively fillable again, and the stuck fees would become available to be taken.


To fix this issue, the <mark>`removingAllLiquidity`</mark> check should be performed before reducing

the total liquidity, and the <mark>`cancelOrder`</mark> or its callback should also reset the <mark>`orderId`</mark> inside

the <mark>`orders`</mark> mapping. These changes ensure that when the last user cancels their liquidity,

they correctly receive any accrued fees, maintaining proper accounting within the contract and

preventing funds from being locked indefinitely.

## **Medium Severity**

### **M-01 Block Number Dependency**


The <u><mark>`[AntiSandwhichHook](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol)`</mark></u> and <u><mark>`[LiquidityPenaltyHook](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol)`</mark></u> hooks both rely on

<mark>`block.number`</mark> to establish whether the price should be taken as the one at the beginning of


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Medium Severity − 19


[the block in](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L118) the former and whether the liquidity provider should receive a penalty for liquidity

provisioning on a very short <u>[timeframe](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LiquidityPenaltyHook.sol#L115)</u> in the latter.


Generally, relying on <mark>`block.number`</mark> is a good decision. However, some blockchains,

especially L2s like <u>[Arbitrum, will return the L1 block number within the EVM. This means that](https://docs.arbitrum.io/build-decentralized-apps/arbitrum-vs-ethereum/block-numbers-and-time#example)</u>

on chains like Arbitrum, the <mark>`block.number`</mark> constraints enforced by both hooks can extend

for several L2 blocks, since many of them will reflect the same L1 block when accessed

through <mark>`block.number`</mark> <mark>.</mark>


This means that the fixed price of the <mark>`AntiSandwichHook`</mark> and the liquidity penalty for the

<mark>`LiquidityPenaltyHook`</mark> will last for several L2 blocks instead even when meant to last for

just 1 block. In such cases, the hooks would be unexpectedly over-constrained. In the specific

case of Arbitrum, one can access the L2 block by using

<mark>`ArbSys(100).arbBlockNumber()`</mark> <mark>,</mark> but, in general, one could also think about using

<mark>`block.timestamp`</mark> instead.


Consider clarifying, both from a design perspective and at the implementation level, how the

contracts should behave in such cases.

### **M-02 Incorrect Usage of Returned Balance Delta**


In the <mark>`_handlePlaceCallback`</mark> <u>[function](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L425)</u> of the <mark>`LimitOrderHook`</mark> contract, the contract

<u>[uses](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L430)</u> the raw <mark>`delta`</mark> values returned from <mark>`modifyLiquidity`</mark> [to determine](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L442-L458) whether the limit

order is correctly placed out of range. The issue is that the returned delta <u>[represents](https://github.com/Uniswap/v4-core/blob/main/src/PoolManager.sol#L171)</u> the sum of

principal amount and any accrued fees from the position. Since accrued fees are non-negative,

they can potentially change the sign of the delta value from what would be expected based on

the principal alone.


When placing an order in a tick that has accumulated fees, the principal component would be

negative (providing liquidity), but the accumulated fees could be positive. If the accumulated

fees exceed the principal amount, the sign of the total delta could flip. This would trigger a

revert when <u>[trying](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L457)</u> to convert the positive delta into a negative value, before casting to a <mark>`uint`</mark> <mark>.</mark>


Consider modifying the <mark>`_handlePlaceCallback`</mark> function to properly account for fees in the

balance delta. The most reliable approach is to get the principal by subtracting the fee

component from the value returned by the pool manager.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Medium Severity − 20


### **M-03 Anti-Sandwich Mechanism Also Breaks** **Price Reliability at the Start of a Block**

<u><mark>`[AntiSandwichHook](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L47)`</mark></u> tries to stop sandwich attacks by making sure that swaps cannot

happen at a better price than what was available at the start of the block. This only works if

that starting price is fair. In regular Uniswap pools, it is hard to manipulate the price at the start

of a block because doing so would leave the pool exposed to arbitrage. So, normally, the price

at the start of a block is close to the real market price.


However, this assumption becomes invalid once the anti-sandwich mechanism is applied.

Since the hook makes any within-block price improvements non-arbitrageable (by

redistributing the excess back to LPs), external arbitrageurs are disincentivized from restoring

the price to its fair market level after an imbalance-causing swap. As a result, it is entirely

plausible that the price at the beginning of a block reflects a manipulated or stale state rather

than true market conditions. This leads to the enforcement of swaps against an inaccurate

"anchor price".


Consider whether this can be solved at the design level. If it is an assumption that must be

made when using such contracts, consider reflecting it in the contract's docstrings.

### **M-04 Incorrect slot0 Persistence on !** **zeroForOne Swaps Causes Inconsistent Pricing** **Logic**


In the <mark>`AntiSandwichHook`</mark> contract, the logic within <u><mark>`[_getTargetOutput](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L167)`</mark></u> introduces an

unintended side effect when handling <mark>`!zeroForOne`</mark> swaps (i.e., swaps from token1 to

token0). Specifically, <u>[this line](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/AntiSandwichHook.sol#L176-L178)</u> is problematic:

```
if (!params.zeroForOne) {
  _lastCheckpoint.state.slot0 = _lastCheckpoint.slot0;
}

```

The intention is to lock the pool price at the beginning-of-block value, ensuring consistent

execution pricing. However, this operation modifies <mark>`_lastCheckpoint.state.slot0`</mark>

persistently. Since this storage is not reset later, it means that the next <mark>`zeroForOne`</mark> swap will

base its logic on a <mark>`slot0`</mark> value from a previous <mark>`!zeroForOne`</mark> swap instead of using the

current, accurate pool state.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Medium Severity − 21


This breaks the asymmetry and expected behavior that:









<mark>`zeroForOne = true`</mark> swaps (token0 **_→_** token1) should behave according to the

current <mark>`xy=k`</mark> curve

<mark>`zeroForOne = false`</mark> swaps (token1 **_→_** token0) should use the price at the beginning

of the block



**Example Scenario**



1.

2.

3.



Three sequential <mark>`zeroForOne`</mark> swaps occur using current pool prices.

A <mark>`!zeroForOne`</mark> swap happens, modifying <mark>`_lastCheckpoint.state.slot0`</mark> <mark>.</mark>

The next <mark>`zeroForOne`</mark> swap uses the now stale <mark>`slot0`</mark> value from step 2, leading to a

miscalculated <mark>`targetOutput`</mark> <mark>.</mark>



If the system design intends to handle swaps asymmetrically, consider adjusting the

<mark>`_getTargetOutput`</mark> function so that, whenever the swap direction is <mark>`zeroForOne`</mark> <mark>,</mark> it

explicitly sets <mark>`slot0`</mark> to the current state of the pool to ensure that the most recent price is

always used.

## **Low Severity**

### **L-01 Incomplete Docstrings**


Throughout the codebase, multiple instances of incomplete docstrings were identified:









In <mark>`IHookEvents.sol`</mark> <mark>,</mark> the <u><mark>`[HookSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/interfaces/IHookEvents.sol#L15-L22)`</mark></u> <mark>,</mark> <u><mark>`[HookFee](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/interfaces/IHookEvents.sol#L27)`</mark></u> <mark>,</mark> <u><mark>`[HookModifyLiquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/interfaces/IHookEvents.sol#L32)`</mark></u> <mark>,</mark> and

<u><mark>`[HookBonus](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/interfaces/IHookEvents.sol#L37)`</mark></u> events do not have any explanation regarding the purpose of each

parameter.

The same is true for the <u><mark>`[Place](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L154-L161)`</mark></u> <mark>,</mark> <u><mark>`[Fill](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L164)`</mark></u> <mark>,</mark> <u><mark>`[Cancel](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L167-L174)`</mark></u> <mark>,</mark> and <u><mark>`[Withdraw](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L177)`</mark></u> events of the

<mark>`LimitOrderHook.sol`</mark> contract. Moreover, many function parameters and return

values are also not documented.



Consider thoroughly documenting all functions/events (and their parameters or return values)

that are part of a contract's public API. When writing docstrings, consider following the

<u>[Ethereum Natural Specification Format](https://docs.soliditylang.org/en/latest/natspec-format.html)</u> (NatSpec).


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Low Severity − 22


## **Notes & Additional** **Information**

### **N-01 Missing Named Parameters in Mappings**

[Since Solidity 0.8.18, mappings can include named parameters to provide more clarity about](https://github.com/ethereum/solidity/blob/develop/Changelog.md#0818-2023-02-01)

their purpose. Named parameters allow mappings to be declared in the form

<mark>`mapping(KeyType KeyName? => ValueType ValueName?)`</mark> <mark>.</mark> This feature enhances

code readability and maintainability.


Within <mark>`LimitOrderHook.sol`</mark> <mark>,</mark> multiple instances of mappings without named parameters

were identified:










The <u><mark>`[liquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L74)`</mark></u> <u>state variable</u>

The <u><mark>`[tickLowerLasts](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L127)`</mark></u> <u>state variable</u>

The <u><mark>`[orders](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L130)`</mark></u> <u>[state variable](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L130)</u>

The <u><mark>`[orderInfos](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L133)`</mark></u> <u>state variable</u>



Consider adding named parameters to mappings in order to improve the readability and

maintainability of the codebase.

### **N-02 Custom Errors in require Statements**


Since Solidity <u>version</u> <u><mark>`[0.8.26](https://github.com/OpenZeppelin/uniswap-hooks/tree/9d1d623d4638d6c30392e1604587173a204e3afa/https)`</mark></u> <mark>,</mark> custom error support has been added to <mark>`require`</mark>

statements. While initially this feature was only available through the IR pipeline, Solidity

<u><mark>`[0.8.27](https://github.com/OpenZeppelin/uniswap-hooks/tree/9d1d623d4638d6c30392e1604587173a204e3afa/https)`</mark></u> extended support to the legacy pipeline as well.


Throughout the codebase, multiple instances of <mark>`if-revert`</mark> statements that could be

replaced with <mark>`require`</mark> statements were identified:












```
LimitOrderHook
LiquidityPenaltyHook
BaseOverrideFee
BaseHook
BaseDynamicFee
BaseDynamicAfterFee
BaseCustomAccounting

```


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Notes & Additional

Information − 23


For conciseness and gas savings, consider replacing <mark>`if-revert`</mark> statements with <mark>`require`</mark>

ones.

### **N-03 Unused Error**


In <mark>`LimitOrderHook.sol`</mark> <mark>,</mark> the <u><mark>`[AlreadyInitialized](https://github.com/OpenZeppelin/uniswap-hooks/blob/087974776fb7285ec844ca090eab860bd8430a11/src/general/LimitOrderHook.sol#L145)`</mark></u> <u>error</u> is unused.


To improve the overall clarity, intentionality, and readability of the codebase, consider either

using or removing any currently unused errors.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Notes & Additional

Information − 24


## **Conclusion**

The audited codebase introduces three new hook contracts: <mark>`AntiSandwichHook`</mark> to protect

from sandwich attacks, <mark>`LimitOrderHook`</mark> for placing limit orders, and

<mark>`LiquidityPenaltyHook`</mark> to handle potential penalties for JIT attacks. In addition, some

small changes introduced since the previous release were also included in the scope.


Multiple high- and critical-severity vulnerabilities were identified, mainly related to the nuances

of the inner mechanisms of Uniswap v4. Given the fact that fixing these issues requires a

substantial refactoring of the current codebase, the Uniswap team is encouraged to fix the

outstanding vulnerabilities and then go for another round of audits for the post-fix version of

the codebase.


The Uniswap team is appreciated for being responsive and helpful throughout the audit period.

The supplied documentation was also enough to provide the audit team with the necessary

context.


OpenZeppelin Uniswap Hooks v1.1.0 RC 1 Audit − Conclusion − 25


