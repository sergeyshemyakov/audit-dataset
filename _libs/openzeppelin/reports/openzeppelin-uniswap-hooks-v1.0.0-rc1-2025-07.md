### | security

# **OpenZeppelin** **Uniswap Hooks** **v1.0.0 RC 1 Audit**

#### **July 3, 2025**


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  4


Scope ____________________________________________________________________________  5


System Overview __________________________________________________________________  6

BaseHook 6

BaseDynamicFee 6

BaseOverrideFee 6

DynamicAfterFee 6

BaseAsyncSwap 7

BaseCustomAccounting 7

BaseCustomCurve 7


Security Model and Trust Assumptions _______________________________________________  8


Integration Guide __________________________________________________________________  8

Single Pool vs. Multiple Pools 8

Skipped Callbacks 9

Crafting unlock Calldata 9

Hooks Modify Liquidity 9

Hooks Manage Liquidity 9

Dynamic Fee Hooks 10

Custom Swapping Logic 10

Specific In-Scope Hook Notes 10


Critical Severity __________________________________________________________________ 11

C-01 Non-Explicit Multiple-Pool Support Allows Overwriting Hook State 11


High Severity ____________________________________________________________________ 11

H-01 Hooks Do Not Support Native Tokens 11

H-02 Insufficient Slippage Check 12


Medium Severity _________________________________________________________________ 13

M-01 Misleading Comments 13

M-02 Dynamic After Swap Fees May Not Work as Intended 14

M-03 Unsafe Casting Due to Accrued Fees 14

M-04 BaseDynamicFee Hook Can Be Poked Arbitrarily 15

M-05 BaseAsyncSwap Operation Is Unclear 16

M-06 Unintuitive Return Delta 16


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Table of Contents − 2


Low Severity ____________________________________________________________________ 17

L-01 Redundant virtual Function Modifier 17

L-02 Insufficient Documentation 17

L-03 Insufficient Arguments 19

L-04 BaseHook's unlockCallback Not Needed 19


Notes & Additional Information ____________________________________________________ 20

N-01 Typographical Errors 20

N-02 Non-Existent Named Return Variable 20

N-03 Optimizable State Reads 20

N-04 Unused Modifier 21

N-05 Lack of Security Contact 21

N-06 Different Pragma Version From PoolManager 22

N-07 Naming Suggestions 22

N-08 Functions Are Updating the State Without Event Emissions 23

N-09 Unnecessary Restriction On the _getAmount virtual Function 23


Conclusion ______________________________________________________________________ 25


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Table of Contents − 3


## **Summary**

**Type** DeFi


**Timeline** From 2025-01-07
To 2025-01-17


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



1 (1 resolved)


2 (2 resolved)


6 (5 resolved, 1 partially resolved)



**Total Issues** 22 (16 resolved, 2 partially resolved)



**Low Severity Issues** 4 (3 resolved, 1 partially resolved)



**Notes & Additional**
**Information**



9 (5 resolved)



OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Summary − 4


## **Scope**

We audited the <u>[OpenZeppelin/uniswap-hooks](https://github.com/OpenZeppelin/uniswap-hooks)</u> repository at commit <u>[1db9646.](https://github.com/OpenZeppelin/uniswap-hooks/commit/1db96464698ee567521bd2dd65833ff1e1864ac7)</u>


In scope were the following files:

```
src/
├── base/
│  ├── BaseCustomAccounting.sol
│  ├── BaseCustomCurve.sol
│  ├── BaseHook.sol
│  └── BaseAsyncSwap.sol (renamed from BaseNoOp.sol)
├── fee/
│  ├── BaseDynamicFee.sol
│  ├── BaseOverrideFee.sol
│  └── DynamicAfterFee.sol
└── lib/
└── CurrencySettler.sol

```

OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Scope − 5


## **System Overview**

The OpenZeppelin Uniswap Hooks library offers various abstract contracts that can be

inherited and used as a base to implement hooks, offering a structured foundation for

performing specific actions across one or more Uniswap V4 liquidity pools.

### **`BaseHook`**


This hook consists of the entire hook interface that is only callable from the <mark>`PoolManager`</mark>

contract. In addition, it requires the inheriting contract to specify the permitted hook calls in the

<mark>`getHookPermissions()`</mark> function and override the corresponding internal hook call

functions. The last 14 bits of the deployed address need to have the right flags on for each

hook permission granted. All of the following hooks inherit this base hook.

### **`BaseDynamicFee`**


This hook consists of a single permission on <mark>`afterInitialize`</mark> callbacks to update the

dynamic LPFee inside the underlying pools to a value specified by the inheriting contract.

Inheriting contracts need to override the <mark>`_getFee`</mark> function in order to return a fee for each

supported pool. In addition, anyone can poke pools that have been initialized with this hook

contract to update its dynamic LPFee to the value returned by <mark>`_getFee`</mark> <mark>.</mark>

### **`BaseOverrideFee`**


This hook has permissions for the <mark>`afterInitialize`</mark> and <mark>`beforeSwap`</mark> callbacks.

Initialization will be reverted if the pool is not set to have dynamic fees. Before each swap, an

overridden fee value is provided to be used as the LPFee for that swap. Inheriting contracts

specify the new fee amount in their <mark>`_getFee`</mark> function.

### **`DynamicAfterFee`**


This hook has the <mark>`afterSwap`</mark> and <mark>`afterSwapReturnDelta`</mark> permissions. After each

exact-input swap, a fee denominated in the output token is donated to the pool. The amount of


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − System Overview − 6


the donation is the difference between the output amount and a pre-specified target amount.

Inheriting contracts need to have a way to set the target amount for each supported pool

before each swap as this hook will reset the target amount each time.

### **`BaseAsyncSwap`**


This hook, renamed from <mark>`BaseNoOp`</mark> <mark>,</mark> has the <mark>`beforeSwap`</mark> and <mark>`beforeSwapReturnDelta`</mark>

permissions. Prior to each exact-input swap, the entire specified amount will be taken by the

hook and the swap logic in the underlying Uniswap V4 pool, including charging the LPFee and

the protocol fee is completely skipped.

### **`BaseCustomAccounting`**


This hook is expected to be used with only one pool. As a result, it has the permission for the

<mark>`beforeInitialize`</mark> callback, where it initializes its <mark>`poolKey`</mark> state variable to the pool's

address. This hook is meant to own the entire liquidity in the underlying pool and the liquidity

modifications are only possible through this hook. In order to achieve that, the hook specifies

the permissions for the <mark>`beforeAddLiquidity`</mark> and <mark>`beforeRemoveLiquidity`</mark> callbacks,

which revert every time when anyone other than the hook itself tries to modify the liquidity

through the <mark>`PoolManager`</mark> contract.


Users can only provide liquidity through the hook directly, by calling either the <mark>`addLiquidity`</mark>

or the <mark>`removeLiquidity`</mark> functions. Inheriting contracts need to override the

<mark>`_getAddLiquidity`</mark> and <mark>`_getRemoveLiquidity`</mark> functions which allow for custom

calculation logic to convert input amounts to liquidity. Inheriting contracts also need to override

the <mark>`_mint`</mark> and <mark>`_burn`</mark> functions which allow custom logic to convert Uniswap amounts/

liquidity to hook shares for hook users.

### **`BaseCustomCurve`**


This hook inherits the <mark>`BaseCustomAccounting`</mark> hook but overrides some of its already

implemented internal functions such as <mark>`_modifyLiquidity`</mark> and <mark>`_unlockCallback`</mark> <mark>.</mark> In

this hook, when liquidity is being added, the hook calls the <mark>`mint`</mark> function of the

<mark>`PoolManager`</mark> contract to convert a custom amount of an ERC-20 token (specified by the

virtual <mark>`_getAmountIn`</mark> function) supplied by the caller to underlying ERC-6909 claim tokens

in the hook's account and then mints shares for the caller. Similarly, when liquidity is being

removed, it calls the <mark>`PoolManager.burn`</mark> function to burn a custom amount (specified by the


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − System Overview − 7


virtual <mark>`_getAmountOut`</mark> function) of ERC-6909 tokens it owns, after which it withdraws the

underlying ERC-20 tokens to the caller from the pool and finally burns the shares from the

caller.


The inheriting contracts need to put custom calculations and access control for share

conversion in the <mark>`_mint`</mark> and <mark>`_burn`</mark> functions. In addition, this hook has the <mark>`beforeSwap`</mark>

and <mark>`beforeSwapReturnDelta`</mark> permissions, which allow the hook to zero out the specified

amount for every swap and return a custom unspecified amount via the virtual <mark>`_getAmount`</mark>

function, hence achieving the effect of a custom curve on the swaps. The swaps are settled

using the claim tokens owned by the hook contract.

## **Security Model and Trust** **Assumptions**


The OpenZeppelin Uniswap Hooks library consists mostly of abstract contracts that are not

meant to be deployed on their own. As such, the burden of security eventually falls on the

inheriting contracts to add access control to sensitive functions, impose guards on external

permissionless functions, and implement correct logic in overridden functions.

## **Integration Guide**


There are several general security considerations that inheriting contracts should pay attention

to.

### **Single Pool vs. Multiple Pools**


A hook address can be used by any pool without the hook's consent unless it is rejected

deliberately. If the hook intends to only interact with a single pool, consider explicitly restricting

other pools from using the hook. If the hook intends to support multiple pools, particular care

needs to be taken to avoid overriding pool states from multiple allowed pools. This would

require the inheriting contract to separate the <mark>`poolId`</mark> space for the relevant hook states.


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Security Model and Trust

Assumptions − 8


### **Skipped Callbacks**

The hooks library skips some permissioned hook callbacks when the caller is the hook itself.

For example, if a hook initiates a call to the <mark>`PoolManager.modifyLiquidity`</mark> function, the

<mark>`beforeAddLiquidity`</mark> and <mark>`beforeRemoveLiquidity`</mark> hook callbacks will be skipped. If a

hook initiates a swap, the <mark>`beforeSwap`</mark> and <mark>`beforeSwapReturnsDelta`</mark> callbacks will be

skipped. Thus, if the inheriting contract intends to allow initiating calls to the <mark>`PoolManager`</mark> <mark>,</mark>

some of its permissioned callbacks may be skipped. However, its permissioned callbacks

would still be active for other users calling <mark>`PoolManager`</mark> directly.

### **Crafting unlock Calldata**


Hooks that intend to interact with the <mark>`poolManager`</mark> contain an <mark>`unlockCallback`</mark> function

with user-defined input. This function will be called by the <mark>`poolManager`</mark> on the hook

contract. Depending on the calldata of the unlock function, this could be used to call any

function on the hook. Hence, any inheriting contract should limit their users from being able to

craft the <mark>`unlock`</mark> calldata, which could expose unintended functions on the hook.

### **Hooks Modify Liquidity**


When a hook attempts to modify liquidity inside a position in a pool, the returned delta

contains fees accrued from that position. This affects the usual signs one would assume when

adding liquidity. Hence, any logic processing the returned delta should consider all possible

returned values. Furthermore, since the pool's current tick could be updated unfavorably

before the liquidity actions, consider also having slippage protection in both cases. If the hook

supports native token pools, it should be able to accept and settle native tokens.

### **Hooks Manage Liquidity**


When a hook manages tokens with shares, it is particularly important to differentiate Uniswap

liquidity from hook shares. Consider reserving the "liquidity" naming to refer to Uniswap

liquidity exclusively and use other terms, such as "shares" to refer to any hook-owned share

tokens. If a hook contract owns liquidity, there should exist functions to allow for the removal of

locked tokens with either access control or correct accounting.


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Integration Guide − 9


### **Dynamic Fee Hooks**

Hooks supporting dynamic fees have to implement a function, which allows for setting a new

fee for the swaps. If such a function relies on some external factors, which could be

temporarily manipulated (e.g., liquidity or the amount of tokens inside a pool), it should have

access control so that it is not possible to maliciously manipulate the fee.

### **Custom Swapping Logic**


Since Uniswap V4 supports pools with native tokens, it introduces a possibility of reentrancy,

either to the <mark>`PoolManager`</mark> contract or to the hook itself. These scenarios should be taken

into account while designing any custom swapping logic that may depend on the underlying

token balance to avoid potential price manipulation.

### **Specific In-Scope Hook Notes**


The <mark>`DynamicAfterFee`</mark> hook donates the entire after-swap fee to the underlying pool. Since

the donations are provided to all the positions including the current tick, it allows arbitragers to

provide just-in-time liquidity before the swap to the pool, narrowly around the final price tick

after the swap. As such, they would benefit from the donations, although the liquidity they

provided was barely involved (or not involved at all) in the swap. This should be taken into

account while inheriting from the <mark>`DynamicAfterFee`</mark> hook.


Contracts inheriting from the <mark>`BaseCustomAccounting`</mark> hook need to correctly implement the

functions responsible for calculating the shares and liquidity modification parameters, such as

<mark>`_getRemoveLiquidity`</mark> and <mark>`_getAddLiquidity`</mark> <mark>.</mark> These functions should take into

account that the amounts of tokens in the underlying pool may change over time, which can

introduce rounding errors.


The <mark>`BaseAsyncSwap`</mark> and <mark>`DynamicAfterFee`</mark> hooks only apply the special logic on the

exact input swaps. On exact output swaps, they perform normal swaps, according to the

Uniswap V4 logic. This could change the price and token amounts inside the underlying pool. If

this is not the desired behavior, the inheriting contracts should also apply the custom logic to

the exact output swaps.


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Integration Guide − 10


## **Critical Severity**

### **C-01 Non-Explicit Multiple-Pool Support Allows** **Overwriting Hook State**

The <u><mark>`[BaseCustomAccounting](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L35)`</mark></u> <u>hook</u> is meant to only support a single UniswapV4 pool

defined by the <mark>`poolKey`</mark> hook state variable. The <mark>`poolKey`</mark> is <u>[initialized](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L220)</u> in the

<mark>`_beforeInitialize`</mark> hook function when the pool is created and is the only place where the

<mark>`poolKey`</mark> variable may be set.


However, the <mark>`poolKey`</mark> variable can be overwritten when this hook contract instance is

registered for another pool. Due to the underlying asymmetry between pool-hook awareness,

anyone can use any valid hook address to any pool without the hook's consent unless it is

deliberately rejected by the hook. As a result, all the liquidity provided by users via the hook to

the initial pool will be locked, as the <mark>`BaseCustomAccounting`</mark> [contract will now only operate](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L196)

<u>[on a newly registered pool, which can be again overwritten in the future.](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L196)</u>


In the <mark>`_beforeInitialize`</mark> function, consider ensuring that only one pool can be registered,

and revert for any subsequent calls if a hook intends to support only one pool. In addition, for

each hook, consider clearly documenting the underlying non-explicit multiple pool support

whereby a hook is allowed to be registered for multiple pools. This could help the inheriting

contracts be cautious about any hook states being unintentionally overwritten from multiple

linked pools.


**_Update:_** _[Resolved in pull request #31](https://github.com/OpenZeppelin/uniswap-hooks/pull/31)_ _[at commit 388fcfb.](https://github.com/OpenZeppelin/uniswap-hooks/pull/31/commits/388fcfbf92c9bdca01530e279868ed72bf2d3387)_

## **High Severity**

### **H-01 Hooks Do Not Support Native Tokens**


Uniswap V4 pools support native tokens, such as ETH, without needing to wrap them. The

<u><mark>`[CurrencySettler](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/lib/CurrencySettler.sol#L19)`</mark></u> <u>library</u> also supports native-token transfer inside its <u><mark>`[settle](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/lib/CurrencySettler.sol#L28)`</mark></u> <u>function</u>

which is called by the hooks whenever there is a need to transfer tokens to the Uniswap V4's


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Critical Severity − 11


<mark>`PoolManager`</mark> contract. In the case of native token transfers, the specified amount of native

[token is transferred](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/lib/CurrencySettler.sol#L34) using the <mark>`payable`</mark> <mark>`PoolManager.settle`</mark> function.


However, none of the hook contracts is capable of receiving native currency. This means that

the hook contract will always have 0 native token balance. As a result, pools containing ETH as

one of the tokens will not be supported. For example, it will not be possible to provide liquidity

to pools through the <mark>`BaseCustomAccounting`</mark> hook.


Consider allowing hooks to receive correct amounts of native currency so that it can be used

for the <mark>`settle`</mark> calls to the <mark>`PoolManager`</mark> contract.


**_Update:_** _[Resolved in pull request #32](https://github.com/OpenZeppelin/uniswap-hooks/pull/32)_ _[at commit 4be1870.](https://github.com/OpenZeppelin/uniswap-hooks/commit/4be187035d82c3aff9ddf14ecc25a7249124553e)_

### **H-02 Insufficient Slippage Check**


The <u><mark>`[BaseCustomAccounting](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L35)`</mark></u> <u>hook</u> requires users to modify the associated UniswapV4

pool's liquidity only via the hook itself. The liquidity may be modified by using the

permissionless external <mark>`addLiquidity`</mark> and <mark>`removeLiquidity`</mark> functions which interact

with the UniswapV4 <mark>`PoolManager`</mark> <mark>'</mark> s <mark>`modifyLiquidity`</mark> function. The slippage checks on

these two functions are insufficient because such liquidity-altering functions can be front-run

by swaps which could change the pool's current tick, affecting the amount of <mark>`currency0`</mark> and

<mark>`currency1`</mark> required or returned for the liquidity action.


In particular, there is <u>[no slippage check](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L151-L162)</u> when removing liquidity. Furthermore, while there is a

<u>[slippage check](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L132)</u> when adding liquidity, it also includes the fees accrued from existing positions,

as the <u>[delta](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L199)</u> returned by the <mark>`PoolManager.modifyLiquidity`</mark> [function is a sum](https://github.com/Uniswap/v4-core/blob/4e41c837ab5b84d935d11227231d967d339355f6/src/PoolManager.sol#L168) of the

principal delta and the fees accrued. In the case when the fees accrued are greater than the

absolute value of the principal delta, the resulting delta amount may be positive. Thus, unsafe

casting of the negation would result in a large positive value, entirely bypassing the slippage

check.


Consider performing a slippage check when adding or removing liquidity using only the

principal delta.


**_Update:_** _[Resolved in pull request #33](https://github.com/OpenZeppelin/uniswap-hooks/pull/33)_ _[at commit 6887feb.](https://github.com/OpenZeppelin/uniswap-hooks/commit/6887feb3ed363c614c27429c34d188f60ddc8508)_


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − High Severity − 12


## **Medium Severity**

### **M-01 Misleading Comments**

Throughout the codebase, multiple instances of misleading comments were identified:





















[This comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/BaseDynamicFee.sol#L35) [along with this comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/BaseOverrideFee.sol#L49) suggests that the fee returned by the <mark>`_getFee`</mark>

function should be denominated in hundredths of a percent. However, inside Uniswap

V4, the fee is represented <u>[in hundredths of a bip, which is a unit 100 times smaller than](https://github.com/Uniswap/v4-core/blob/19833c4951439bbf6ef09dee573a62127601440b/src/libraries/LPFeeLibrary.sol#L24)</u>

the one specified in the comment.

[This comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseHook.sol#L81) implies that the <mark>`onlyValidPools`</mark> modifier ensures that a function using

it is only callable by valid pools, whereas, in reality, it does not validate <mark>`msg.sender`</mark> <mark>.</mark>

Instead, it verifies that such a function is called _for_ a valid pool.

[This comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseHook.sol#L42) states that the <mark>`LockFailure`</mark> error is thrown when the hook is not

unlocked. However, it is not clear what unlocking means in terms of a hook, and the error

<u>[is thrown](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseHook.sol#L121)</u> [when a call](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseHook.sol#L119) inside the <mark>`unlockCallback`</mark> fails with no error data. The

description of the <mark>`LockFailure`</mark> error could be changed to better reflect this use case.

[This comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L128) suggests that in the <mark>`_mint`</mark> function, the liquidity units are minted to the

sender. However, the <mark>`params`</mark> argument passed to that function contains the <u><mark>`[to](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L64)`</mark></u>

<u>[member, which is meant to be used as the liquidity units' recipient instead of the](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L64)</u>

<mark>`msg.sender`</mark> <mark>.</mark> The comment could be changed to reflect that the liquidity units are

minted to the <mark>`params.to`</mark> address, or alternatively, that <mark>`AddLiquidityParams.to`</mark>

could be removed if it is not meant to be used.

[This comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/BaseOverrideFee.sol#L72) [and this comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L296) do not mention all the permissions of the underlying

hooks.

The overriding <mark>`_getAddLiquidity`</mark> [function does not return](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L57) an encoded version of

<mark>`ModifyLiquidityParams`</mark> as specified by the comments above the

<u><mark>`[_getAddLiquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L255)`</mark></u> <mark>`virtual`</mark> function. The same is true for the

<u><mark>`[_getRemoveLiquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L71)`</mark></u> <u>function.</u>

[This comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L153) suggests that liquidity is either added or removed from the pool in the

<mark>`BaseCustomCurve._unlockCallback`</mark> function. However, no Uniswap V4 pool

liquidity is involved in the process, only the tokens are being sent to and from the

<mark>`PoolManager`</mark> contract.

[This comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L132) states that the delta returned by the

<mark>`BaseCustomCurve._modifyLiquidity`</mark> function originates from the <mark>`PoolManager`</mark> <mark>.</mark>

However, the delta is determined without any interaction with the <mark>`PoolManager`</mark> <mark>.</mark>


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Medium Severity − 13


[This comment](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L114) implies that upon exact-input swaps, <mark>`amount0`</mark> is specified and

<mark>`amount1`</mark> is unspecified. However, this is not necessarily true as it also depends on the

value of <mark>`zeroToOne`</mark> <mark>.</mark> [The same thing is also true for this comment.](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L120)



Consider correcting the aforementioned comments to improve the clarity and maintainability of

the codebase.


**_Update:_** _[Resolved in pull request #34](https://github.com/OpenZeppelin/uniswap-hooks/pull/34)_ _[at commit a40dd63.](https://github.com/OpenZeppelin/uniswap-hooks/commit/a40dd636cb56ed32e0d9ac027e71b614ef56098c)_

### **M-02 Dynamic After Swap Fees May Not Work as** **Intended**


The <u><mark>`[DynamicAfterFee](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/DynamicAfterFee.sol#L28)`</mark></u> <u>contract</u> introduces an after-swap fee, which is <u>[calculated](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/DynamicAfterFee.sol#L59-L74)</u> based on

the swap delta and on the target delta specified before the swap. However, users can easily

avoid paying the fee by specifying the desired output token amount, as the fee-charging logic

only works <u>[for the exact-input swaps.](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/DynamicAfterFee.sol#L48-L49)</u>


Furthermore, the target delta is <u>[reset](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/DynamicAfterFee.sol#L56)</u> after each swap and there is no built-in way of updating it

on this contract. There could be some unintended consequences if it is not updated promptly.

For example, it is possible to front-run a swap with a tiny input amount, which would result in

[the entire output amount](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/DynamicAfterFee.sol#L60-L69) of the swap made by the subsequent user being consumed as a fee.

When the <mark>`targetDelta`</mark> is updated in a transparent manner before each swap (e.g., in a

<mark>`beforeSwap`</mark> hook), it is possible to set a swap amount to be less than the target delta in

order to entirely avoid paying the after-swap fee.


Consider imposing a fee on exact-output swaps as well, possibly via a <mark>`beforeSwap`</mark> hook

function. Moreover, consider providing comprehensive documentation about the target delta,

particularly about when and how it should be updated.


**_Update:_** _[Resolved in pull request #34](https://github.com/OpenZeppelin/uniswap-hooks/pull/34)_ _[at commit 081d92a.](https://github.com/OpenZeppelin/uniswap-hooks/commit/081d92a90a21c6b027d49939be1551364d0cd630)_

### **M-03 Unsafe Casting Due to Accrued Fees**


When adding or removing liquidity from the <u><mark>`[BaseCustomAccounting](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L35)`</mark></u> <u>hook, the hook</u>

initiates calls to the <mark>`PoolManager.modifyLiquidity`</mark> [function. The returned delta](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L199) is a <u>[sum](https://github.com/Uniswap/v4-core/blob/4e41c837ab5b84d935d11227231d967d339355f6/src/PoolManager.sol#L168)</u>

of both <mark>`principalDelta`</mark> and <mark>`feesAccrued`</mark> <mark>.</mark> Hence, it is a legitimate scenario that when

adding liquidity to an existing position, the returned <mark>`delta`</mark> does not necessarily have negative

values for both <mark>`amount0`</mark> and <mark>`amount1`</mark> <mark>.</mark> Depending on the amount of accrued fees as well as

the liquidity to be minted, one can end up with <mark>`amount0`</mark> and <mark>`amount1`</mark> either being positive


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Medium Severity − 14


[or negative. Hence, when one of these amounts is positive, this casting](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L208) will result in wrong

values. Two scenarios may occur:









The wrongly cast <mark>`uint256(int256(-amount))`</mark> to be settled can be very large when

<mark>`amount`</mark> is a small positive value, and it may revert when transferring this large amount

fails.

When the accrued fee is large enough (for a large amount of liquidity) and the wrongly

cast value can be transferred, this will result in users paying way more instead of

receiving a handsome fee.



[Consider adding additional logic to accommodate this legitimate scenario without assuming it.](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L184)

This can be achieved by checking the sign of the returned delta amount directly, and calling

<mark>`take`</mark> when it is positive and calling <mark>`settle`</mark> when it is negative.


**_Update:_** _[Resolved in pull request #33](https://github.com/OpenZeppelin/uniswap-hooks/pull/33)_ _[at commit 6d1e94b.](https://github.com/OpenZeppelin/uniswap-hooks/commit/6d1e94ba58ff11be76446f3bb4da98f785a292f0)_

### **M-04 BaseDynamicFee Hook Can Be Poked** **Arbitrarily**


The <u><mark>`[BaseDynamicFee](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/BaseDynamicFee.sol#L21)`</mark></u> <u>hook contract</u> has a <mark>`virtual`</mark> <mark>`external`</mark> <u><mark>`[poke](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/BaseDynamicFee.sol#L59)`</mark></u> <u>[function](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/BaseDynamicFee.sol#L59)</u> that allows

any pool initiated with this hook to (re)set an updated LPFee by anyone at any time. The

updated LPFee comes from the <u><mark>`[_getFee(poolKey)](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/BaseDynamicFee.sol#L37)`</mark></u> <u>virtual function, which could return any</u>

fee based on either the current pool state or any other external conditions. However, if the

<mark>`_getFee`</mark> implementation depends on some external factors, it opens up the possibility of

manipulating the LPFee and swapping in a single transaction.


For example, suppose that <mark>`_getFee`</mark> for a V4 pool is dependent on the token balance of a

Uniswap V3 pool having the same token pair. Suppose also that the returned fee for the V4

pool is inversely correlated to the corresponding V3 pool token balance. That is, <mark>`_getFee`</mark>

returns a lower value when the V3 pool has a large balance and otherwise returns a higher

value. Now, an attacker could take a flash loan, deposit into the V3 pool temporarily, and then

call <mark>`poke`</mark> on the V4 pool. Since the V3 pool balance would have increased, the swap fee will

drop and the attacker can pay lesser fees for subsequent swaps. If the subsequent users do

not <mark>`poke`</mark> in advance, they can enjoy cheap fees without having to do any manipulation.


Consider imposing access control on the <mark>`poke`</mark> function so that it cannot be called arbitrarily.

Otherwise, the <mark>`poke`</mark> function can be made <mark>`internal`</mark> <mark>,</mark> allowing the inheriting contracts to

decide how to appropriately incorporate it with their logic. Alternatively, consider updating the

documentation of the <mark>`poke`</mark> function so that the risk described above is clear to the inheriting

contracts.


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Medium Severity − 15


**_Update:_** _[Resolved in pull request #34](https://github.com/OpenZeppelin/uniswap-hooks/pull/34)_ _[at commit 7e81272.](https://github.com/OpenZeppelin/uniswap-hooks/pull/34/commits/7e812726b392af7376de78d31453f82fecc072f3)_

### **M-05 BaseAsyncSwap Operation Is Unclear**


The <u><mark>`[BaseAsyncSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseNoOp.sol#L27)`</mark></u> <u>hook</u> skips any swap actions in the Uniswap pool by <u>[minting](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseNoOp.sol#L54)</u> the

corresponding ERC-6909 claim tokens to itself. However, this only applies to exact input

swaps. There is no documentation describing how this amount in the hook can be distributed,

used, withdrawn, or refunded back to the user. Consider adding more documentation

regarding this or indicating a clear intention for <mark>`virtual`</mark> functions to be overridden by

inheriting contracts.


Furthermore, the <mark>`BaseAsyncSwap`</mark> [hook can receive](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseNoOp.sol#L54) ERC-6909 tokens on each exact input

swap from multiple pools. However, it does not implement any mechanism to separate the

same tokens received from different pools for different users. For example, it could record the

amount of tokens, the address of the pool, and the address of the user who initiated the swap

in order to be able to perform subsequent logic related to the owned tokens.


In addition, the <mark>`BaseAsyncSwap`</mark> hook can be skipped by specifying the output amount in a

swap. Thus, to implement the corresponding logic for exact-output swap, the

<mark>`beforeSwapDelta`</mark> callback needs to return a negative amount to zero out the output

amount. In this case, the hook has to settle the corresponding amount. This may require some

additional mechanism to correctly account for the inflow and outflow of the tokens involved.


Consider having a clearer utility for the <mark>`BaseAsyncSwap`</mark> hook so that the inheriting contracts

can clearly identify the use case for incorporating their own logic.


**_Update:_** _Partially resolved in_ _<u>[pull request #34](https://github.com/OpenZeppelin/uniswap-hooks/pull/34)</u>_ _[at commit 1605117. The documentation has been](https://github.com/OpenZeppelin/uniswap-hooks/commit/16051177ada59f450346c7c324420fa173baa71e)_

_extended, but the address of the user who initiates a swap is still not recorded and the hook still_

_works only on exact input swaps. There are plans to modify this contract in the future in order_

_to resolve these concerns._

### **M-06 Unintuitive Return Delta**


The <u><mark>`[BaseCustomCurve](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L31)`</mark></u> <u>hook</u> allows users to add and remove liquidity for a particular pool,

but only via the hook itself. It also only allows swapping with the available liquidity in the hook.

[This hook inherits](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L31) the <mark>`BaseCustomAccounting`</mark> and overrides its implementations of the

<mark>`_modifyLiquidity`</mark> and <mark>`_unlockCallback`</mark> functions in order to reuse the logic in the

<mark>`addLiquidity`</mark> and <mark>`removeLiquidity`</mark> functions.


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Medium Severity − 16


The overridden <u><mark>`[_unlockCallback](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L147)`</mark></u> <u>function</u> always <u>[returns two negative amounts](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L157-L181)</u> in its delta

regardless of whether it is called from <mark>`addLiquidity`</mark> or <mark>`removeLiquidity`</mark> <mark>.</mark> This behavior

[is unintuitive and could lead to mistakes when the delta](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L129) is consumed by the to-be
implemented <mark>`_mint`</mark> or <mark>`_burn`</mark> functions. In fact, the <u><mark>`[_mint](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L129)`</mark></u> <u>function</u> expects the returned

delta to have the same sign as <mark>`poolManager.modifyLiquidity`</mark> (i.e., negative amounts if

not considering fees) while the <u><mark>`[_burn](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L162)`</mark></u> function expects the returned delta to have positive

amounts.


[Consider returning positive amounts](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L157-L167) when removing liquidity to be consistent with the signs

expected by the inheriting contracts. This is so that any inheriting contracts can implement the

<mark>`_mint`</mark> and <mark>`_burn`</mark> functions in a more intuitive way.


**_Update:_** _[Resolved in pull request #36](https://github.com/OpenZeppelin/uniswap-hooks/pull/36)_ _[at commit 45edf24.](https://github.com/OpenZeppelin/uniswap-hooks/pull/36/commits/45edf2493782092052e2fd34ea92d717a875a504)_

## **Low Severity**

### **L-01 Redundant virtual Function Modifier**


The <u><mark>`[validateHookAddress](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseHook.sol#L100)`</mark></u> <u>function</u> of the <mark>`BaseHook`</mark> contract ensures that the hook has

the expected permissions. This function is based on the <u><mark>`[validateHookAddress](https://github.com/Uniswap/v4-periphery/blob/5d5dbf9d4bcf3ed14676f9f3b4b91ca80f3caae9/src/base/hooks/BaseHook.sol#L44)`</mark></u> <u>function</u>

from Uniswap's <mark>`v4-periphery`</mark> repository and has the <mark>`virtual`</mark> modifier. This allows the

contracts inheriting from the <mark>`BaseHook`</mark> to override the function. However, the <mark>`virtual`</mark>

function modifier was introduced to the <mark>`validateHookAddress`</mark> function from the <mark>`v4-`</mark>

<mark>`periphery`</mark> repository <u>[in order to facilitate testing](https://github.com/Uniswap/v4-periphery/blob/5d5dbf9d4bcf3ed14676f9f3b4b91ca80f3caae9/src/base/hooks/BaseHook.sol#L41-L43)</u> and is not necessary otherwise.


Consider removing the <mark>`virtual`</mark> modifier from the <mark>`validateHookAddress`</mark> function in

order to improve the readability of the codebase and avoid situations where the function is

incorrectly overridden.


**_Update:_** _[Resolved in pull request #35](https://github.com/OpenZeppelin/uniswap-hooks/pull/35)_ _[at commit 1c1f186.](https://github.com/OpenZeppelin/uniswap-hooks/pull/35/commits/1c1f186e3e880f38cd28617ce4ae7b7ae9022015)_

### **L-02 Insufficient Documentation**


Throughout the codebase, multiple instances of insufficient documentation were identified:







The values returned by the <u><mark>`[_getAddLiquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L248-L275)`</mark></u> <u>[and](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L248-L275)</u> <u><mark>`[_getRemoveLiquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L248-L275)`</mark></u>

<u>[functions](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L248-L275)</u> of the <mark>`BaseCustomAccounting`</mark> contract are <u>[passed to the](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L199)</u>

<u><mark>`[PoolManager.modifyLiquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L199)`</mark></u> <u>function</u> as arguments. In order to prevent users


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Low Severity − 17


from being able to withdraw liquidity specified by different users, these arguments

(specifically, the <u><mark>`[ModifyLiquidityParams](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L175)`</mark></u> <u>object) should contain the salt uniquely set</u>

for each liquidity provider. Otherwise, when the liquidity is removed, anyone could

specify the liquidity to remove and the tick range, and as long as they have enough

liquidity units inside the hook, they could remove liquidity provided by someone else,

possibly stealing the accrued fees. This fact could be documented in the documentation

for the <mark>`_getAddLiquidity`</mark> and <mark>`_getRemoveLiquidity`</mark> functions.

The <u><mark>`[DynamicAfterFee](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/DynamicAfterFee.sol#L28)`</mark></u> <u>contract</u> allows for imposing an additional fee which will be

accounted for after the swaps. The fee is based on the target and actual tokens' delta

values and is <u>[donated](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/DynamicAfterFee.sol#L59-L73)</u> to the underlying pool. Whenever a donation is made to the pool,

it is awarded for all the in-range liquidity providers. It could be exploited by an attacker,

who could provide just-in-time liquidity to a narrow range around the final tick after the

swap. Such liquidity would barely be involved (or not involved at all) in a swap, but the

attacker would receive a huge part of the donation. Consider documenting this

possibility, perhaps in a way similar to how it is <u>[done in Uniswap V4.](https://github.com/Uniswap/v4-core/blob/19833c4951439bbf6ef09dee573a62127601440b/src/interfaces/IPoolManager.sol#L168-L169)</u>

The <mark>`BaseCustomCurve`</mark> contract would benefit from additional documentation. In

particular, the <mark>`take`</mark> and <mark>`settle`</mark> operations inside the <u><mark>`[_beforeSwap](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L82)`</mark></u> and

<u><mark>`[_unlockCallback](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L158-L177)`</mark></u> functions could be explained in more detail so that the operations

they perform are easier to understand.

The <u><mark>`[unlockCallback](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseHook.sol#L109)`</mark></u> <u>function</u> of the <mark>`BaseHook`</mark> contract does not provide any

documentation for its returned value. Furthermore, several <mark>`internal`</mark> functions, such

as the <u><mark>`[_getAmountOutFromExactInput](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L208)`</mark></u> <u>function</u> of the <mark>`BaseCustomCurve`</mark> <mark>,</mark>

contract do not document their parameters or their return values.

The intended use cases for the <mark>`BaseAsyncSwap`</mark> and <mark>`DynamicAfterFee`</mark> hooks are

not included in their documentation, and in order to use them properly, the implementing

contracts will need to define additional functions. Consider documenting the intended

use cases of these contracts, possibly providing a tangible example of how they could

be used. Moreover, consider providing example implementations of the functions that

will need to be implemented by inheriting contracts.



Consider fixing all the instances of insufficient documentation listed above in order to improve

the clarity and maintainability of the codebase.


**_Update:_** _[Resolved in pull request #35](https://github.com/OpenZeppelin/uniswap-hooks/pull/35)_ _[at commit 315e0e4.](https://github.com/OpenZeppelin/uniswap-hooks/commit/315e0e40cf19269ea88d8d12b9bd0aea554eb773)_


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Low Severity − 18


### **L-03 Insufficient Arguments**

As all the hooks from the library are meant to be general-purpose template hooks, some

<mark>`virtual`</mark> functions from these hooks that are meant to be overridden by inheriting contracts

can benefit from having more arguments. Some examples are:











In the <u><mark>`[BaseDynamicFee](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/BaseDynamicFee.sol#L21)`</mark></u> <u>hook, the</u> <u><mark>`[_getFee](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/BaseDynamicFee.sol#L37)`</mark></u> <u><mark>`[virtual](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/BaseDynamicFee.sol#L37)`</mark></u> <u>function</u> could have

<mark>`currentTick`</mark> and <mark>`sqrtPricex96`</mark> parameters.

The <mark>`feesAccrued`</mark> delta returned from the <u><mark>`[PoolManager.modifyLiquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L199)`</mark></u> <u>call</u>

could be returned by the <mark>`_modifyLiquidity`</mark> function and passed on to the <u><mark>`[_mint](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L129)`</mark></u>

and <u><mark>`[_burn](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L162)`</mark></u> <mark>`virtual`</mark> functions.

In the <u><mark>`[BaseCustomAccounting](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L35)`</mark></u> <u>hook, a</u> <mark>`salt`</mark> value could be added to the

<u><mark>`[AddLiquidityParams](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L59)`</mark></u> <u>struct</u> so that it could be passed to the <u><mark>`[_getAddLiquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L123C58-L123C74)`</mark></u>

<u>[function](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L123C58-L123C74)</u> in order to allow multiple positions on the same tick range for the same user.

Similarly, a <mark>`salt`</mark> member could be added to the <u><mark>`[RemoveLiquidityParams](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L70)`</mark></u> <u>struct.</u>



Consider implementing the changes suggested above in order to provide a broader and more

general functionality for the hooks.


**_Update:_** _Partially resolved in_ _<u>[pull request #35](https://github.com/OpenZeppelin/uniswap-hooks/pull/35)</u>_ _[at commit 4be1870. The first suggestion hasn't](https://github.com/OpenZeppelin/uniswap-hooks/commit/4be187035d82c3aff9ddf14ecc25a7249124553e)_

_been implemented as the_ _<mark>`currentTick`</mark>_ _and_ _<mark>`sqrtPricex96`</mark>_ _values can be fetched from the_

_pool._

### **L-04 BaseHook's unlockCallback Not Needed**


A minimal hook does not need to have an <mark>`unlockCallback`</mark> function since only the hooks

intending to initiate calls to the <mark>`PoolManager`</mark> contract would need to unlock it. Hence, it is

not necessary to have the <u><mark>`[unlockCallback](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseHook.sol#L109)`</mark></u> <u>function</u> and the <mark>`internal`</mark>

<mark>`_unlockCallback`</mark> function in the <mark>`BaseHook`</mark> implementation.


In addition, the <u><mark>`[_unlockCallback](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseHook.sol#L118)`</mark></u> function uses a generic low-level call and is overridden by

all contracts in scope, as it is hard to use it without utilities for encoding/decoding arguments

to interact with the Pool Manager. Furthermore, leaving the current default <mark>`unlockCallback`</mark>

implementation may have unintended consequences of opening up a way to re-enter the hook

for inheriting contracts.


Consider removing the <mark>`unlockCallback`</mark> function from the <mark>`BaseHook`</mark> contract and instead

allowing the inheriting contracts to add this function if needed.


**_Update:_** _[Resolved in pull request #35](https://github.com/OpenZeppelin/uniswap-hooks/pull/35)_ _[at commit 9ee7d09.](https://github.com/OpenZeppelin/uniswap-hooks/pull/35/commits/9ee7d0965f20ced916ed8bc95dbd1ef665b36737)_


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Low Severity − 19


## **Notes & Additional** **Information**

### **N-01 Typographical Errors**

Throughout the codebase, multiple instances of typographical errors were identified:










[In line 22](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L22) of <mark>`BaseCustomAccounting.sol`</mark> <mark>,</mark> "implementator" should be "implementer"

and "Aditionally" should be "Additionally".

[In line 40](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L40) of <mark>`BaseCustomAccounting.sol`</mark> <mark>,</mark> "An" should be changed to "A".

[In line 13](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/lib/CurrencySettler.sol#L13) of <mark>`CurrencySettler.sol`</mark> <mark>,</mark> "make" should be changed to "may" or "may

make".



Consider correcting all instances of typographical errors in order to improve the clarity and

readability of the codebase.


**_Update:_** _[Resolved in pull request #36](https://github.com/OpenZeppelin/uniswap-hooks/pull/36)_ _[at commit 130875c.](https://github.com/OpenZeppelin/uniswap-hooks/pull/36/commits/130875cac14b97a910f6fe6642b6d3191ad33a00)_

### **N-02 Non-Existent Named Return Variable**


The documentation of the <u><mark>`[unlockCallback](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L147)`</mark></u> <u>function</u> refers to the <u><mark>`[delta](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L145)`</mark></u> <u>[return parameter,](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L145)</u>

but such a return parameter does not exist in this function.


Consider introducing a return parameter named <mark>`delta`</mark> to the <mark>`unlockCallback`</mark> function in

order to comply with the documentation.


**_Update:_** _[Resolved in pull request #35](https://github.com/OpenZeppelin/uniswap-hooks/pull/35)_ _[at commit 9ee7d09. This item was addressed by](https://github.com/OpenZeppelin/uniswap-hooks/pull/35/commits/9ee7d0965f20ced916ed8bc95dbd1ef665b36737)_

_removing_ _<mark>`unlockCallback`</mark>_ _in finding L-04._

### **N-03 Optimizable State Reads**


In the <mark>`BaseCustomCurve`</mark> contract, the <u><mark>`[poolKey](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L158-L177)`</mark></u> <u>[storage reads](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L158-L177)</u> could be optimized by

caching the <mark>`poolKey`</mark> and operating on a <mark>`memory`</mark> object instead.


Consider reducing unnecessary SLOAD operations and saving gas by caching the value of the

<mark>`poolKey`</mark> variable in a <mark>`memory`</mark> variable.


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Notes & Additional

Information − 20


**_Update:_** _[Resolved in pull request #36](https://github.com/OpenZeppelin/uniswap-hooks/pull/36)_ _[at commit 24d8c6c.](https://github.com/OpenZeppelin/uniswap-hooks/pull/36/commits/24d8c6c9d4872d5bebf101a53622275bda11a368)_

### **N-04 Unused Modifier**


The <u><mark>`[onlySelf](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseHook.sol#L75-L78)`</mark></u> modifier that is defined in the <mark>`BaseHook`</mark> contract is not used anywhere in the

codebase.


To improve the overall clarity, intentionality, and readability of the codebase, consider either

using or removing any unused modifier.


**_Update:_** _Acknowledged, not resolved. The team stated:_


This was implemented as helpers, similar to the functionality found in

<mark>`onlyValidPools`</mark> <mark>.</mark>

### **N-05 Lack of Security Contact**


Providing a specific security contact (such as an email or ENS name) within a smart contract

significantly simplifies the process for individuals to communicate if they identify a vulnerability

in the code. This practice is quite beneficial as it permits the code owners to dictate the

communication channel for vulnerability disclosure, eliminating the risk of miscommunication

or failure to report due to a lack of knowledge on how to do so. In addition, if the contract

incorporates third-party libraries and a bug surfaces in those, it becomes easier for their

maintainers to contact the appropriate person about the problem and provide mitigation

instructions.


Throughout the codebase, none of the contracts has a security contact.


Consider adding a NatSpec comment containing a security contact above each contract

definition. Using the <mark>`@custom:security-contact`</mark> convention is recommended as it has

[been adopted by the OpenZeppelin Wizard](https://wizard.openzeppelin.com/) [and the ethereum-lists.](https://github.com/ethereum-lists/contracts#tracking-new-deployments)


**_Update:_** _Acknowledged, not resolved. The team stated:_


Implementers should add their own security contacts.


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Notes & Additional

Information − 21


### **N-06 Different Pragma Version From** **`PoolManager`**

The all the base contracts in scope use a floating pragma ( <mark>`^0.8.24`</mark> <mark>)</mark> .


Consider having a fixed pragma version that is the same as the one used in the

<mark>`PoolManager`</mark> [contract, which is 0.8.26. This will help improve consistency and avoid](https://github.com/Uniswap/v4-core/blob/4e41c837ab5b84d935d11227231d967d339355f6/src/PoolManager.sol#L2)

unexpected compiler behavior.


**_Update:_** _Acknowledged, not resolved. The team stated:_


This codebase is using <mark>`IPoolManager`</mark> which has ^0.8.24, matching our pragma

versions.

### **N-07 Naming Suggestions**


Throughout the codebase, multiple opportunities for improved naming were identified:













[The manager variables](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/lib/CurrencySettler.sol#L28-L55) inside the <mark>`CurrencySettler`</mark> library could be renamed to

<mark>`poolManager`</mark> <mark>,</mark> as that name is used to refer to the Uniswap V4 monolithic

<mark>`PoolManager`</mark> contract in other in-scope contracts.

The <u><mark>`[DynamicAfterFee](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/fee/DynamicAfterFee.sol#L28)`</mark></u> <u>contract name</u> could be changed to <mark>`BaseDynamicAfterFee`</mark>

to better reflect the fact that it refers to an abstract contract and to be consistent with

other abstract contracts' names.

[The variables named](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L123-L156) <u><mark>`[liquidity](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L123-L156)`</mark></u> related to the internal hook's liquidity units could be

renamed to <mark>`shares`</mark> and the relevant comments updated in order to make a clear

distinction from the Uniswap V4 liquidity.

The <u><mark>`[amountIn](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L195C33-L195C41)`</mark></u> <u>parameter</u> of the <mark>`_getAmount`</mark> function refers to the amount of the

specified token, which does not necessarily have to be the input token. In fact, the same

parameter is called <mark>`amountOut`</mark> in the <u><mark>`[_getAmountInForExactOutput](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L216)`</mark></u> <u>function.</u>

Consider renaming the <mark>`amountIn`</mark> parameter of the <mark>`_getAmount`</mark> function to

<mark>`amountSpecified`</mark> <mark>.</mark>



Consider implementing the above-mentioned naming suggestions to improve the readability

and clarity of the codebase.


**_Update:_** _[Resolved in pull request #36](https://github.com/OpenZeppelin/uniswap-hooks/pull/36)_ _[at commit 9cef475.](https://github.com/OpenZeppelin/uniswap-hooks/commit/9cef4757999b5bca92967854ba25196e80e6aace)_


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Notes & Additional

Information − 22


### **N-08 Functions Are Updating the State Without** **Event Emissions**

Throughout the codebase, multiple instances of functions updating the state without an event

emission were identified:








The <u><mark>`[_beforeInitialize](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomAccounting.sol#L218-L222)`</mark></u> <u>function</u> in <mark>`BaseCustomAccounting.sol`</mark> <mark>.</mark>

The <u><mark>`[constructor](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseHook.sol#L59-L62)`</mark></u> <u>function</u> in <mark>`BaseHook.sol`</mark> <mark>.</mark>



Consider emitting events whenever there are state changes to improve the readability of the

codebase and make it less error-prone.


**_Update:_** _Acknowledged, not resolved. The team stated:_


This will not be fixed in this codebase in order to allow implementers to add their own

events, if necessary.

### **N-09 Unnecessary Restriction On the** **_getAmount virtual Function**


The <u><mark>`[_getAmount](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L195)`</mark></u> <u>function</u> of the <mark>`BaseCustomCurve`</mark> hook contains the entire logic for

calculating the swap amounts, which should also include logic for the fee mechanism, input

amount, token computation, swap direction, etc. Thus, this function could be complex in its

general form. However, the impact of the parameters and internal restrictions on how to

implement this <mark>`virtual`</mark> function may cause unnecessary confusion.


The parameters of the <mark>`_getAmount`</mark> function are not succinct. If the <mark>`input`</mark> and <mark>`output`</mark>

currencies are specified, there is no need to specify <mark>`zeroForOne`</mark> <mark>.</mark> In fact, it is not necessary

to specify <mark>`input`</mark> and <mark>`output`</mark> currencies at all as this contract, by inheriting the

<mark>`BaseCustomAccounting`</mark> <mark>,</mark> is meant to only work with one Uniswap V4 pool. Thus, it is

enough to only have the <mark>`zeroForOne`</mark> parameter to determine the swap direction. It would be

enough to have all the original swap parameters passed in. Furthermore, it is unnecessary to

impose restrictions on the logic by splitting the function based on <u><mark>`[exactInput](https://github.com/OpenZeppelin/uniswap-hooks/blob/f051c147dbf296b2b854de92970905a880cd1d51/src/base/BaseCustomCurve.sol#L200-L202)`</mark></u> <mark>.</mark> As a complex

function, the inheriting contracts may need to break it down anyway according to how it suits

the implementation.


Consider passing in the original <mark>`IPoolManager.SwapParams`</mark> directly to the <mark>`_getAmount`</mark>

function and remove the unnecessary restrictions (i.e., the

<mark>`_getAmountOutFromExactInput`</mark> and <mark>`_getAmountInForExactOutput`</mark> <mark>`virtual`</mark>


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Notes & Additional

Information − 23


functions). Consider also documenting the need for fee mechanism since the swapping needs

to happen inside the hook.


**_Update:_** _[Resolved in pull request #36](https://github.com/OpenZeppelin/uniswap-hooks/pull/36)_ _[at commit 31a8430.](https://github.com/OpenZeppelin/uniswap-hooks/commit/31a84302dc3e1a4815e6c748bbdf2cb84cffa8e6)_


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Notes & Additional

Information − 24


## **Conclusion**

The audited codebase provides base contracts that can be inherited to implement customized

hooks for UniswapV4 pools. As such, it is important for the inheriting contracts to implement all

the required <mark>`virtual`</mark> functions correctly. The guidelines and potential risk areas have been

included in the introduction of this report.


The codebase could benefit from further development and additional documentation aimed at

improving the utility, clarity, and security of the current and any additional hook archetypes. In

particular, a more comprehensive testing suite could be implemented in order to test a wider

range of interactions between the hooks and the PoolManager. Furthermore, the

<mark>`BaseAsyncSwap`</mark> and <mark>`DynamicAfterFee`</mark> hook contracts could be extended with an

additional code, responsible for handling all use cases, such as swaps specifying the exact

output amount, in order to provide a complete base functionality for the inheriting contracts.

Finally, example practical hook implementations utilizing the base hook contracts could be

provided in order to demonstrate their potential use cases and the way on how their virtual

functions could be overridden in a safe way.


OpenZeppelin Uniswap Hooks v1.0.0 RC 1 Audit − Conclusion − 25


