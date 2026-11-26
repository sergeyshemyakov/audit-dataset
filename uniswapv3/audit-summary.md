# Audit source summary: uniswapv3

Generated from [audit-summary.json](audit-summary.json). Do not edit manually.
Commit dates use Git committer timestamps (UTC). Paths are EVM contracts unless marked zk, cairo or other.

## Uniswap V3 Core Security Assessment

- Report: [audit.md](<reports/audit.md>)
- Auditor: Trail of Bits
- Date: 2021-03-12
- Description: Trail of Bits manual review, Echidna fuzzing, Manticore verification and Slither analysis of the Uniswap V3 core contracts (factory, pool, pool deployer and arithmetic/tick/position/oracle libraries) at commit 99223f3 of uniswap-v3-core. Ten findings were reported, including two High-severity issues: TOB-UNI-005 (free swaps via an incorrect balance comparison) is already fixed at the audited commit 99223f3 (commit a4fb75c, &#x27;fix swap underpayment bug&#x27;, precedes it), so it is not recorded as open there; TOB-UNI-009 (missing contract existence check in TransferHelper) remains open.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/v3-core"><code>Uniswap/v3-core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/v3-core/blob/99223f33fd69a9e024f00bd8eea17b029d3f8f2d/contracts/NoDelegateCall.sol"><code>99223f33fd69a9e024f00bd8eea17b029d3f8f2d</code></a> | March 1, 2021 | <code>contracts/NoDelegateCall.sol</code><br><code>contracts/UniswapV3Factory.sol</code><br><code>contracts/UniswapV3Pool.sol</code><br><code>contracts/UniswapV3PoolDeployer.sol</code><br><code>contracts/libraries/BitMath.sol</code><br><code>contracts/libraries/FullMath.sol</code><br><code>contracts/libraries/LiquidityMath.sol</code><br><code>contracts/libraries/LowGasSafeMath.sol</code><br><code>contracts/libraries/Oracle.sol</code><br><code>contracts/libraries/Position.sol</code><br><code>contracts/libraries/SafeCast.sol</code><br><code>contracts/libraries/SecondsOutside.sol</code><br><code>contracts/libraries/SqrtPriceMath.sol</code><br><code>contracts/libraries/SwapMath.sol</code><br><code>contracts/libraries/Tick.sol</code><br><code>contracts/libraries/TickBitmap.sol</code><br><code>contracts/libraries/TickMath.sol</code><br><code>contracts/libraries/TransferHelper.sol</code><br><code>contracts/libraries/UnsafeMath.sol</code> |

## ABDK Consulting Smart Contract Audit: Uniswap V3

- Report: [audit-2.md](<reports/audit-2.md>)
- Auditor: ABDK Consulting
- Date: 2021-03-23
- Description: ABDK Consulting code review of the Uniswap V3 core contracts, libraries and interfaces at tag v1.0.0-beta.3 of uniswap-v3-core, with fixes tracked to specific pull requests and commits. 159 findings were reported, none Major or Critical; two Moderate issues (one FullMath overflow, fixed) and the rest Minor.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/v3-core"><code>Uniswap/v3-core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/v3-core/blob/v1.0.0-beta.3/contracts/NoDelegateCall.sol"><code>e8de69a550d579c475f52d59a6fb2f7ef9e7f364</code></a> (tag <code>v1.0.0-beta.3</code>) | February 23, 2021 | <code>contracts/NoDelegateCall.sol</code><br><code>contracts/UniswapV3Factory.sol</code><br><code>contracts/UniswapV3Pool.sol</code><br><code>contracts/UniswapV3PoolDeployer.sol</code><br><code>contracts/interfaces/IERC20Minimal.sol</code><br><code>contracts/interfaces/IUniswapV3Factory.sol</code><br><code>contracts/interfaces/IUniswapV3Pool.sol</code><br><code>contracts/interfaces/IUniswapV3PoolDeployer.sol</code><br><code>contracts/interfaces/callback/IUniswapV3FlashCallback.sol</code><br><code>contracts/interfaces/callback/IUniswapV3MintCallback.sol</code><br><code>contracts/interfaces/callback/IUniswapV3SwapCallback.sol</code><br><code>contracts/interfaces/pool/IUniswapV3PoolActions.sol</code><br><code>contracts/interfaces/pool/IUniswapV3PoolDerivedState.sol</code><br><code>contracts/interfaces/pool/IUniswapV3PoolEvents.sol</code><br><code>contracts/interfaces/pool/IUniswapV3PoolImmutables.sol</code><br><code>contracts/interfaces/pool/IUniswapV3PoolOwnerActions.sol</code><br><code>contracts/interfaces/pool/IUniswapV3PoolState.sol</code><br><code>contracts/libraries/BitMath.sol</code><br><code>contracts/libraries/FixedPoint128.sol</code><br><code>contracts/libraries/FixedPoint96.sol</code><br><code>contracts/libraries/FullMath.sol</code><br><code>contracts/libraries/LiquidityMath.sol</code><br><code>contracts/libraries/LowGasSafeMath.sol</code><br><code>contracts/libraries/Oracle.sol</code><br><code>contracts/libraries/Position.sol</code><br><code>contracts/libraries/SafeCast.sol</code><br><code>contracts/libraries/SecondsOutside.sol</code><br><code>contracts/libraries/SqrtPriceMath.sol</code><br><code>contracts/libraries/SwapMath.sol</code><br><code>contracts/libraries/Tick.sol</code><br><code>contracts/libraries/TickBitmap.sol</code><br><code>contracts/libraries/TickMath.sol</code><br><code>contracts/libraries/TransferHelper.sol</code><br><code>contracts/libraries/UnsafeMath.sol</code> |
| <a href="https://github.com/Uniswap/v3-core/blob/fc783807986595e33cdfc6ac82479535a42b955b/contracts/libraries/FullMath.sol"><code>fc783807986595e33cdfc6ac82479535a42b955b</code></a> | March 5, 2021 | <code>contracts/libraries/FullMath.sol</code> |
| <a href="https://github.com/Uniswap/v3-core/blob/7445e61f17a7c1233bcabcdc920f0473793f6d78/contracts/interfaces/pool/IUniswapV3PoolEvents.sol"><code>7445e61f17a7c1233bcabcdc920f0473793f6d78</code></a> | March 16, 2021 | <code>contracts/interfaces/pool/IUniswapV3PoolEvents.sol</code><br><code>contracts/libraries/SqrtPriceMath.sol</code><br><code>contracts/libraries/SwapMath.sol</code> |
| <a href="https://github.com/Uniswap/v3-core/blob/c3e2b3c938f50892b413422901cdac99a27c43a2/contracts/interfaces/IUniswapV3Factory.sol"><code>c3e2b3c938f50892b413422901cdac99a27c43a2</code></a> | March 22, 2021 | <code>contracts/interfaces/IUniswapV3Factory.sol</code> |
| <a href="https://github.com/Uniswap/v3-core/blob/d6fe02aaa6b4e30e03b5a0efa51b200e3c7e6bdc/contracts/interfaces/IUniswapV3PoolDeployer.sol"><code>d6fe02aaa6b4e30e03b5a0efa51b200e3c7e6bdc</code></a> | March 22, 2021 | <code>contracts/interfaces/IUniswapV3PoolDeployer.sol</code><br><code>contracts/interfaces/callback/IUniswapV3FlashCallback.sol</code><br><code>contracts/interfaces/callback/IUniswapV3MintCallback.sol</code><br><code>contracts/interfaces/pool/IUniswapV3PoolActions.sol</code><br><code>contracts/interfaces/pool/IUniswapV3PoolState.sol</code><br><code>contracts/libraries/Oracle.sol</code><br><code>contracts/libraries/SecondsOutside.sol</code><br><code>contracts/libraries/SqrtPriceMath.sol</code><br><code>contracts/libraries/Tick.sol</code><br><code>contracts/libraries/TickMath.sol</code> |

## ABDK Consulting Smart Contract Audit: Uniswap V3 Peripheral, Part 1

- Report: [audit-3.md](<reports/audit-3.md>)
- Auditor: ABDK Consulting
- Date: 2021-05-04
- Description: ABDK Consulting review of the Uniswap V3 periphery contracts NonfungiblePositionManager.sol and SwapRouter.sol in uniswap-v3-periphery, with fixes applied in two named periphery commits. Two Critical findings (SwapRouter exact-input payer bug and NonfungiblePositionManager liquidity theft via unchecked decreaseLiquidity) were fixed, and one Major finding remained open.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/v3-periphery"><code>Uniswap/v3-periphery</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/v3-periphery/blob/8ad273f45cd42e04b5f8f15b6f4da57827122273/contracts/NonfungiblePositionManager.sol"><code>8ad273f45cd42e04b5f8f15b6f4da57827122273</code></a> | April 12, 2021 | <code>contracts/NonfungiblePositionManager.sol</code><br><code>contracts/SwapRouter.sol</code><br><code>contracts/base/ERC721Permit.sol</code> (explicitly not audited)<br><code>contracts/base/LiquidityManagement.sol</code> (explicitly not audited)<br><code>contracts/base/Multicall.sol</code> (explicitly not audited)<br><code>contracts/base/PeripheryImmutableState.sol</code> (explicitly not audited)<br><code>contracts/base/PeripheryPayments.sol</code> (explicitly not audited)<br><code>contracts/base/PeripheryValidation.sol</code> (explicitly not audited)<br><code>contracts/base/SelfPermit.sol</code> (explicitly not audited)<br><code>contracts/interfaces/INonfungiblePositionManager.sol</code> (explicitly not audited)<br><code>contracts/interfaces/INonfungibleTokenPositionDescriptor.sol</code> (explicitly not audited)<br><code>contracts/interfaces/ISwapRouter.sol</code> (explicitly not audited)<br><code>contracts/interfaces/external/IWETH9.sol</code> (explicitly not audited)<br><code>contracts/libraries/CallbackValidation.sol</code> (explicitly not audited)<br><code>contracts/libraries/Path.sol</code> (explicitly not audited)<br><code>contracts/libraries/PoolAddress.sol</code> (explicitly not audited)<br><code>contracts/libraries/PositionKey.sol</code> (explicitly not audited) |
| <a href="https://github.com/Uniswap/v3-periphery/blob/987842552ede76d428e60116672fb0ff67fe551e/contracts/NonfungiblePositionManager.sol"><code>987842552ede76d428e60116672fb0ff67fe551e</code></a> | April 14, 2021 | <code>contracts/NonfungiblePositionManager.sol</code> |
| <a href="https://github.com/Uniswap/v3-periphery/blob/2353765fe799b987ac5236971398fcb0be2bc5c0/contracts/SwapRouter.sol"><code>2353765fe799b987ac5236971398fcb0be2bc5c0</code></a> | April 14, 2021 | <code>contracts/SwapRouter.sol</code> |

## Uniswap Permit2 Audit

- Report: [abdk-uniswap-permit2-2022-11.md](<reports/abdk-uniswap-permit2-2022-11.md>)
- Auditor: ABDK Consulting
- Date: 2022-11-16
- Description: ABDK Consulting review of the Uniswap Permit2 contracts, interfaces and libraries (AllowanceTransfer, SignatureTransfer, EIP712, Permit2Lib, PermitHash and others) at commit 748ea14 of Uniswap/permit2, with fixes checked at commit 16958a2. One Critical and twelve Major findings were reported; all were fixed except two Major findings (CVF-21, CVF-24) that the client chose not to change.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/permit2"><code>Uniswap/permit2</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/permit2/blob/748ea1439c74c85f98e19b89f4f194567f1b26b5/src/AllowanceTransfer.sol"><code>748ea1439c74c85f98e19b89f4f194567f1b26b5</code></a> | October 24, 2022 | <code>src/AllowanceTransfer.sol</code><br><code>src/EIP712.sol</code><br><code>src/Permit2.sol</code><br><code>src/PermitErrors.sol</code><br><code>src/SignatureTransfer.sol</code><br><code>src/interfaces/IAllowanceTransfer.sol</code><br><code>src/interfaces/IDAIPermit.sol</code><br><code>src/interfaces/IERC1271.sol</code><br><code>src/interfaces/ISignatureTransfer.sol</code><br><code>src/libraries/Allowance.sol</code><br><code>src/libraries/Permit2Lib.sol</code><br><code>src/libraries/PermitHash.sol</code><br><code>src/libraries/SignatureVerification.sol</code> |
| <a href="https://github.com/Uniswap/permit2/blob/16958a2e1a87d18bf88a49e88727e9ccb0c4b295/src/AllowanceTransfer.sol"><code>16958a2e1a87d18bf88a49e88727e9ccb0c4b295</code></a> | November 11, 2022 | <code>src/AllowanceTransfer.sol</code><br><code>src/Permit2.sol</code><br><code>src/PermitErrors.sol</code><br><code>src/SignatureTransfer.sol</code><br><code>src/interfaces/IAllowanceTransfer.sol</code><br><code>src/interfaces/IDAIPermit.sol</code><br><code>src/interfaces/IERC1271.sol</code><br><code>src/interfaces/ISignatureTransfer.sol</code><br><code>src/libraries/Allowance.sol</code><br><code>src/libraries/Permit2Lib.sol</code><br><code>src/libraries/PermitHash.sol</code><br><code>src/libraries/SignatureVerification.sol</code> |

## Uniswap Universal Router Audit

- Report: [abdk-uniswap-universal-router-2022-11.md](<reports/abdk-uniswap-universal-router-2022-11.md>)
- Auditor: ABDK Consulting
- Date: 2022-11-17
- Description: ABDK Consulting review of the Uniswap Universal Router contracts (Router, Dispatcher, RewardsCollector, payment modules and the Uniswap v2/v3 swap modules) at commit 5a953d5 of Uniswap/universal-router, with fixes checked at the head of pull request #161. Three Critical and eleven Major findings were reported; all were fixed except two Major findings (CVF-32, CVF-67) left unchanged by the client.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/universal-router"><code>Uniswap/universal-router</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/universal-router/blob/5a953d5d2f61ece2e7879c2c35c1617c8c09df15/contracts/Router.sol"><code>5a953d5d2f61ece2e7879c2c35c1617c8c09df15</code></a> | November 1, 2022 | <code>contracts/Router.sol</code><br><code>contracts/base/Dispatcher.sol</code><br><code>contracts/base/RewardsCollector.sol</code><br><code>contracts/base/RouterCallbacks.sol</code><br><code>contracts/interfaces/IRewardsCollector.sol</code><br><code>contracts/interfaces/IRouter.sol</code><br><code>contracts/interfaces/external/ICryptoPunksMarket.sol</code><br><code>contracts/interfaces/external/IWETH9.sol</code><br><code>contracts/libraries/Commands.sol</code><br><code>contracts/libraries/Constants.sol</code><br><code>contracts/modules/Payments.sol</code><br><code>contracts/modules/Permit2Payments.sol</code><br><code>contracts/modules/uniswap/UniswapPoolHelper.sol</code><br><code>contracts/modules/uniswap/v2/UniswapV2Library.sol</code><br><code>contracts/modules/uniswap/v2/V2SwapRouter.sol</code><br><code>contracts/modules/uniswap/v3/BytesLib.sol</code><br><code>contracts/modules/uniswap/v3/V3Path.sol</code><br><code>contracts/modules/uniswap/v3/V3SwapRouter.sol</code> |
| <a href="https://github.com/Uniswap/universal-router/blob/53a4ebb19e69e923cf40b3d0fd7be97112f0cbfb/contracts/Router.sol"><code>53a4ebb19e69e923cf40b3d0fd7be97112f0cbfb</code></a> | November 15, 2022 | <code>contracts/Router.sol</code><br><code>contracts/base/Dispatcher.sol</code><br><code>contracts/base/RewardsCollector.sol</code><br><code>contracts/base/RouterCallbacks.sol</code><br><code>contracts/libraries/Commands.sol</code><br><code>contracts/libraries/Constants.sol</code><br><code>contracts/modules/Payments.sol</code><br><code>contracts/modules/Permit2Payments.sol</code><br><code>contracts/modules/uniswap/v2/UniswapV2Library.sol</code><br><code>contracts/modules/uniswap/v2/V2SwapRouter.sol</code><br><code>contracts/modules/uniswap/v3/BytesLib.sol</code><br><code>contracts/modules/uniswap/v3/V3Path.sol</code><br><code>contracts/modules/uniswap/v3/V3SwapRouter.sol</code> |

## UniswapX Audit

- Report: [abdk-uniswap-uniswapx-2023-07.md](<reports/abdk-uniswap-uniswapx-2023-07.md>)
- Auditor: ABDK Consulting
- Date: 2023-07-17
- Description: ABDK Consulting review of the UniswapX reactors, order libraries, fee logic, lens and sample executor/validation contracts at commit 83e47f7 of Uniswap/UniswapX, followed by a review of the update 83e47f7..87a6547 and of the code with fixes at the head of pull request #159. Fourteen Major findings were reported, seven fixed and seven left unchanged by the client; the imported solmate files were not reviewed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/UniswapX"><code>Uniswap/UniswapX</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/UniswapX/blob/83e47f7f4d6be61c3a3f9ac9c3f161a8a7826f21/src/base/IPSFees.sol"><code>83e47f7f4d6be61c3a3f9ac9c3f161a8a7826f21</code></a> | April 7, 2023 | <code>src/base/IPSFees.sol</code><br><code>src/base/ReactorEvents.sol</code><br><code>src/base/ReactorStructs.sol</code><br><code>src/external/ISwapRouter02.sol</code><br><code>src/external/IUniV3SwapRouter.sol</code><br><code>src/interfaces/IReactor.sol</code><br><code>src/interfaces/IReactorCallback.sol</code><br><code>src/interfaces/IValidationCallback.sol</code><br><code>src/lens/OrderQuoter.sol</code><br><code>src/lib/CurrencyLibrary.sol</code><br><code>src/lib/DutchDecayLib.sol</code><br><code>src/lib/DutchLimitOrderLib.sol</code><br><code>src/lib/ExclusiveDutchLimitOrderLib.sol</code><br><code>src/lib/ExclusivityOverrideLib.sol</code><br><code>src/lib/ExpectedBalanceLib.sol</code><br><code>src/lib/LimitOrderLib.sol</code><br><code>src/lib/Permit2Lib.sol</code><br><code>src/lib/ResolvedOrderLib.sol</code><br><code>src/reactors/BaseReactor.sol</code><br><code>src/reactors/DutchLimitOrderReactor.sol</code><br><code>src/reactors/ExclusiveDutchLimitOrderReactor.sol</code><br><code>src/reactors/LimitOrderReactor.sol</code><br><code>src/sample-executors/SwapRouter02Executor.sol</code><br><code>src/sample-executors/UniswapV3Executor.sol</code><br><code>src/sample-validation-contracts/ExclusiveFillerValidation.sol</code> |
| <a href="https://github.com/Uniswap/UniswapX/blob/87a65476a0f15a4cbe9c9c3467b40bc74d4016cd/src/base/ProtocolFees.sol"><code>87a65476a0f15a4cbe9c9c3467b40bc74d4016cd</code></a> | June 5, 2023 | <code>src/base/ProtocolFees.sol</code><br><code>src/base/ReactorEvents.sol</code><br><code>src/base/ReactorStructs.sol</code><br><code>src/external/ISwapRouter02.sol</code><br><code>src/external/IUniV3SwapRouter.sol</code><br><code>src/interfaces/IProtocolFeeController.sol</code><br><code>src/interfaces/IReactor.sol</code><br><code>src/interfaces/IReactorCallback.sol</code><br><code>src/interfaces/IValidationCallback.sol</code><br><code>src/lens/OrderQuoter.sol</code><br><code>src/lib/CurrencyLibrary.sol</code><br><code>src/lib/DutchDecayLib.sol</code><br><code>src/lib/DutchLimitOrderLib.sol</code><br><code>src/lib/ExclusiveDutchLimitOrderLib.sol</code><br><code>src/lib/ExclusivityOverrideLib.sol</code><br><code>src/lib/ExpectedBalanceLib.sol</code><br><code>src/lib/LimitOrderLib.sol</code><br><code>src/lib/OrderInfoLib.sol</code><br><code>src/lib/Permit2Lib.sol</code><br><code>src/lib/ResolvedOrderLib.sol</code><br><code>src/reactors/BaseReactor.sol</code><br><code>src/reactors/DutchLimitOrderReactor.sol</code><br><code>src/reactors/ExclusiveDutchLimitOrderReactor.sol</code><br><code>src/reactors/LimitOrderReactor.sol</code><br><code>src/sample-executors/SwapRouter02Executor.sol</code><br><code>src/sample-validation-contracts/ExclusiveFillerValidation.sol</code> |
| <a href="https://github.com/Uniswap/UniswapX/blob/101001bada9ca68f9e40795b9a311f5168ab26a7/src/base/ProtocolFees.sol"><code>101001bada9ca68f9e40795b9a311f5168ab26a7</code></a> | June 22, 2023 | <code>src/base/ProtocolFees.sol</code><br><code>src/base/ReactorStructs.sol</code><br><code>src/interfaces/IProtocolFeeController.sol</code><br><code>src/lens/OrderQuoter.sol</code><br><code>src/lib/CurrencyLibrary.sol</code><br><code>src/lib/DutchDecayLib.sol</code><br><code>src/lib/ExclusivityOverrideLib.sol</code><br><code>src/lib/OrderInfoLib.sol</code><br><code>src/lib/ResolvedOrderLib.sol</code><br><code>src/reactors/BaseReactor.sol</code><br><code>src/reactors/LimitOrderReactor.sol</code><br><code>src/sample-executors/SwapRouter02Executor.sol</code><br><code>src/sample-validation-contracts/ExclusiveFillerValidation.sol</code> |

### Repository: <a href="https://github.com/transmissions11/solmate"><code>transmissions11/solmate</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/transmissions11/solmate/blob/d155ee8d58f96426f57c015b34dee8a410c1eacc/src/auth/Owned.sol"><code>d155ee8d58f96426f57c015b34dee8a410c1eacc</code></a> | July 21, 2022 | <code>src/auth/Owned.sol</code> (explicitly not audited)<br><code>src/tokens/ERC20.sol</code> (explicitly not audited)<br><code>src/tokens/WETH.sol</code> (explicitly not audited)<br><code>src/utils/FixedPointMathLib.sol</code> (explicitly not audited)<br><code>src/utils/SafeTransferLib.sol</code> (explicitly not audited) |

## UniswapX v.1.1 Audit

- Report: [abdk-uniswap-uniswapx-v1.1-2023-07.md](<reports/abdk-uniswap-uniswapx-v1.1-2023-07.md>)
- Auditor: ABDK Consulting
- Date: 2023-07-27
- Description: ABDK Consulting review of the UniswapX v1.1 update (reactor callback and fill-data handling in BaseReactor, FillDataLib, ExpectedBalanceLib, CurrencyLibrary, OrderQuoter and SwapRouter02Executor), originally submitted as pull request #1 of the non-public Uniswap/uniswapx-fork repository, with fixes checked at commit cf53fc7 of Uniswap/UniswapX. Three Major findings were reported and all were fixed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/uniswapx-fork"><code>Uniswap/uniswapx-fork</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/uniswapx-fork/pull/1"><code>#1</code></a> (unresolved pull request) | — | <code>src/interfaces/IReactor.sol</code><br><code>src/interfaces/IReactorCallback.sol</code><br><code>src/lens/OrderQuoter.sol</code><br><code>src/lib/CurrencyLibrary.sol</code><br><code>src/lib/ExpectedBalanceLib.sol</code><br><code>src/lib/FillDataLib.sol</code><br><code>src/reactors/BaseReactor.sol</code><br><code>src/sample-executors/SwapRouter02Executor.sol</code> |

### Repository: <a href="https://github.com/Uniswap/UniswapX"><code>Uniswap/UniswapX</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/UniswapX/blob/cf53fc7dd48029a9189d26812d676a4ea9d08d6c/src/interfaces/IReactor.sol"><code>cf53fc7dd48029a9189d26812d676a4ea9d08d6c</code></a> | July 26, 2023 | <code>src/interfaces/IReactor.sol</code><br><code>src/interfaces/IReactorCallback.sol</code><br><code>src/lens/OrderQuoter.sol</code><br><code>src/lib/CurrencyLibrary.sol</code><br><code>src/reactors/BaseReactor.sol</code><br><code>src/sample-executors/SwapRouter02Executor.sol</code> |

## Uniswap v4-core Audit

- Report: [abdk-uniswap-v4-core-2024-09.md](<reports/abdk-uniswap-v4-core-2024-09.md>)
- Auditor: ABDK Consulting
- Date: 2024-09-05
- Description: ABDK Consulting review of the Uniswap v4 core contracts (PoolManager, ProtocolFees, ERC6909, Extsload/Exttload, interfaces, libraries and types) at commit 4caac19 of Uniswap/v4-core. Seventeen Major findings were reported and, per the report, all found issues were left as is.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/v4-core"><code>Uniswap/v4-core</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/v4-core/blob/4caac19fcecbe99e830c93d4022c5acbc22ecea2/src/ERC6909.sol"><code>4caac19fcecbe99e830c93d4022c5acbc22ecea2</code></a> | June 18, 2024 | <code>src/ERC6909.sol</code><br><code>src/ERC6909Claims.sol</code><br><code>src/Extsload.sol</code><br><code>src/Exttload.sol</code><br><code>src/NoDelegateCall.sol</code><br><code>src/PoolManager.sol</code><br><code>src/ProtocolFees.sol</code><br><code>src/interfaces/IExtsload.sol</code><br><code>src/interfaces/IExttload.sol</code><br><code>src/interfaces/IHooks.sol</code><br><code>src/interfaces/IPoolManager.sol</code><br><code>src/interfaces/IProtocolFeeController.sol</code><br><code>src/interfaces/IProtocolFees.sol</code><br><code>src/interfaces/callback/IUnlockCallback.sol</code><br><code>src/interfaces/external/IERC20Minimal.sol</code><br><code>src/interfaces/external/IERC6909Claims.sol</code><br><code>src/libraries/BitMath.sol</code><br><code>src/libraries/CurrencyDelta.sol</code><br><code>src/libraries/CustomRevert.sol</code><br><code>src/libraries/FixedPoint128.sol</code><br><code>src/libraries/FixedPoint96.sol</code><br><code>src/libraries/FullMath.sol</code><br><code>src/libraries/Hooks.sol</code><br><code>src/libraries/LPFeeLibrary.sol</code><br><code>src/libraries/LiquidityMath.sol</code><br><code>src/libraries/Lock.sol</code><br><code>src/libraries/NonZeroDeltaCount.sol</code><br><code>src/libraries/ParseBytes.sol</code><br><code>src/libraries/Pool.sol</code><br><code>src/libraries/Position.sol</code><br><code>src/libraries/ProtocolFeeLibrary.sol</code><br><code>src/libraries/Reserves.sol</code><br><code>src/libraries/SafeCast.sol</code><br><code>src/libraries/SqrtPriceMath.sol</code><br><code>src/libraries/StateLibrary.sol</code><br><code>src/libraries/SwapMath.sol</code><br><code>src/libraries/TickBitmap.sol</code><br><code>src/libraries/TickMath.sol</code><br><code>src/libraries/TransientStateLibrary.sol</code><br><code>src/libraries/UnsafeMath.sol</code><br><code>src/types/BalanceDelta.sol</code><br><code>src/types/BeforeSwapDelta.sol</code><br><code>src/types/Currency.sol</code><br><code>src/types/PoolId.sol</code><br><code>src/types/PoolKey.sol</code><br><code>src/types/Slot0.sol</code> |

## Uniswap v4-periphery and Universal Router Audit

- Report: [abdk-uniswap-v4-periphery-universal-router-2024-09.md](<reports/abdk-uniswap-v4-periphery-universal-router-2024-09.md>)
- Auditor: ABDK Consulting
- Date: 2024-09-05
- Description: ABDK Consulting review of the Uniswap v4 periphery contracts (PositionManager, V4Router, Quoter, base contracts, interfaces and libraries) at commit df47aa9 of Uniswap/v4-periphery and of the v4-related Universal Router contracts (UniversalRouter, Dispatcher, Callbacks, Lock, Locker, V4SwapRouter and the V3-to-V4 migrator) at commit 4ce107d of Uniswap/universal-router. Four Major findings were reported and, per the report, all found issues were left as is; several imported files were explicitly not reviewed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/v4-periphery"><code>Uniswap/v4-periphery</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/v4-periphery/blob/df47aa9ba521fc15ffd339dc773d32f5fc4c91fc/src/PositionManager.sol"><code>df47aa9ba521fc15ffd339dc773d32f5fc4c91fc</code></a> | August 5, 2024 | <code>src/PositionManager.sol</code><br><code>src/V4Router.sol</code><br><code>src/base/BaseActionsRouter.sol</code><br><code>src/base/DeltaResolver.sol</code><br><code>src/base/EIP712_v4.sol</code><br><code>src/base/ERC721Permit_v4.sol</code><br><code>src/base/ImmutableState.sol</code><br><code>src/base/Multicall_v4.sol</code><br><code>src/base/Notifier.sol</code><br><code>src/base/Permit2Forwarder.sol</code><br><code>src/base/PoolInitializer.sol</code><br><code>src/base/ReentrancyLock.sol</code><br><code>src/base/SafeCallback.sol</code><br><code>src/base/UnorderedNonce.sol</code><br><code>src/interfaces/IEIP712_v4.sol</code><br><code>src/interfaces/IERC721Permit_v4.sol</code><br><code>src/interfaces/IMulticall_v4.sol</code><br><code>src/interfaces/INotifier.sol</code><br><code>src/interfaces/IPositionManager.sol</code><br><code>src/interfaces/IQuoter.sol</code><br><code>src/interfaces/ISubscriber.sol</code><br><code>src/interfaces/IV4Router.sol</code><br><code>src/lens/Quoter.sol</code><br><code>src/libraries/ActionConstants.sol</code><br><code>src/libraries/Actions.sol</code><br><code>src/libraries/BipsLibrary.sol</code><br><code>src/libraries/CalldataDecoder.sol</code><br><code>src/libraries/ERC721PermitHash.sol</code><br><code>src/libraries/Locker.sol</code><br><code>src/libraries/PathKey.sol</code><br><code>src/libraries/PoolTicksCounter.sol</code><br><code>src/libraries/PositionConfig.sol</code><br><code>src/libraries/SafeCast.sol</code><br><code>src/libraries/SlippageCheck.sol</code> |

### Repository: <a href="https://github.com/Uniswap/universal-router"><code>Uniswap/universal-router</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/universal-router/blob/4ce107d6387558b97816293fe2c0d4d7c4cadef4/contracts/UniversalRouter.sol"><code>4ce107d6387558b97816293fe2c0d4d7c4cadef4</code></a> | August 5, 2024 | <code>contracts/UniversalRouter.sol</code><br><code>contracts/base/Callbacks.sol</code><br><code>contracts/base/Dispatcher.sol</code><br><code>contracts/base/Lock.sol</code><br><code>contracts/base/RouterImmutables.sol</code> (explicitly not audited)<br><code>contracts/interfaces/IUniversalRouter.sol</code> (explicitly not audited)<br><code>contracts/libraries/Commands.sol</code> (explicitly not audited)<br><code>contracts/libraries/Locker.sol</code><br><code>contracts/modules/MigratorImmutables.sol</code><br><code>contracts/modules/Payments.sol</code> (explicitly not audited)<br><code>contracts/modules/PaymentsImmutables.sol</code> (explicitly not audited)<br><code>contracts/modules/Permit2Payments.sol</code> (explicitly not audited)<br><code>contracts/modules/V3ToV4Migrator.sol</code><br><code>contracts/modules/uniswap/UniswapImmutables.sol</code> (explicitly not audited)<br><code>contracts/modules/uniswap/v2/V2SwapRouter.sol</code> (explicitly not audited)<br><code>contracts/modules/uniswap/v3/BytesLib.sol</code> (explicitly not audited)<br><code>contracts/modules/uniswap/v3/V3SwapRouter.sol</code> (explicitly not audited)<br><code>contracts/modules/uniswap/v4/V4SwapRouter.sol</code> |

### Repository: <a href="https://github.com/transmissions11/solmate"><code>transmissions11/solmate</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/transmissions11/solmate/blob/4b47a19038b798b4a33d9749d25e570443520647/src/tokens/ERC20.sol"><code>4b47a19038b798b4a33d9749d25e570443520647</code></a> | November 23, 2023 | <code>src/tokens/ERC20.sol</code> (explicitly not audited)<br><code>src/tokens/ERC721.sol</code> (explicitly not audited)<br><code>src/utils/SafeTransferLib.sol</code> (explicitly not audited) |

## Uniswap Token Launcher Audit

- Report: [abdk-uniswap-token-launcher-2025-11.md](<reports/abdk-uniswap-token-launcher-2025-11.md>)
- Auditor: ABDK Consulting
- Date: 2025-11-14
- Description: ABDK Consulting review of the Uniswap Token Launcher system (TokenLauncher, Permit2Forwarder, Multicall, LBP and Merkle-claim distribution strategies, UERC20 token factories, libraries, types and interfaces) in the repository now named Uniswap/liquidity-launcher, with fixes checked in pull request #55. No Critical or Major findings were reported; the original code is linked without a commit, and the imported solady ERC20 and MerkleDistributorWithDeadline files were not reviewed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/liquidity-launcher"><code>Uniswap/liquidity-launcher</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/liquidity-launcher/blob/25b1bce6e08364696a25cacb38d45b01855c8850/src/distributionContracts/LBPStrategyBasic.sol"><code>25b1bce6e08364696a25cacb38d45b01855c8850</code></a> | October 23, 2025 | <code>src/distributionContracts/LBPStrategyBasic.sol</code><br><code>src/libraries/ActionsBuilder.sol</code><br><code>src/libraries/ParamsBuilder.sol</code><br><code>src/libraries/StrategyPlanner.sol</code> |
| <a href="https://github.com/Uniswap/liquidity-launcher/blob/main/src/Multicall.sol"><code>main</code></a> (mutable branch) | — | <code>src/Multicall.sol</code><br><code>src/Permit2Forwarder.sol</code><br><code>src/TokenLauncher.sol</code><br><code>src/distributionContracts/LBPStrategyBasic.sol</code><br><code>src/distributionContracts/MerkleClaim.sol</code><br><code>src/distributionStrategies/LBPStrategyBasicFactory.sol</code><br><code>src/distributionStrategies/MerkleClaimFactory.sol</code><br><code>src/interfaces/IDistributionContract.sol</code><br><code>src/interfaces/IDistributionStrategy.sol</code><br><code>src/interfaces/ILBPStrategyBasic.sol</code><br><code>src/interfaces/IMulticall.sol</code><br><code>src/interfaces/IPermit2Forwarder.sol</code><br><code>src/interfaces/ITokenLauncher.sol</code><br><code>src/libraries/ActionsBuilder.sol</code><br><code>src/libraries/ParamsBuilder.sol</code><br><code>src/libraries/StrategyPlanner.sol</code><br><code>src/libraries/TickCalculations.sol</code><br><code>src/libraries/TokenPricing.sol</code><br><code>src/token-factories/uerc20-factory/factories/UERC20Factory.sol</code><br><code>src/token-factories/uerc20-factory/factories/USUPERC20Factory.sol</code><br><code>src/token-factories/uerc20-factory/interfaces/ITokenFactory.sol</code><br><code>src/token-factories/uerc20-factory/interfaces/IUERC20Factory.sol</code><br><code>src/token-factories/uerc20-factory/interfaces/IUSUPERC20Factory.sol</code><br><code>src/token-factories/uerc20-factory/libraries/UERC20MetadataLibrary.sol</code><br><code>src/token-factories/uerc20-factory/tokens/BaseUERC20.sol</code><br><code>src/token-factories/uerc20-factory/tokens/UERC20.sol</code><br><code>src/token-factories/uerc20-factory/tokens/USUPERC20.sol</code><br><code>src/types/Distribution.sol</code><br><code>src/types/MigrationData.sol</code><br><code>src/types/MigratorParams.sol</code><br><code>src/types/PositionTypes.sol</code><br><code>src/utils/HookBasic.sol</code> |

### Repository: <a href="https://github.com/Vectorized/solady"><code>Vectorized/solady</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Vectorized/solady/blob/33b4b98e350bbcba6aa85642957c313e98b5f911/src/tokens/ERC20.sol"><code>33b4b98e350bbcba6aa85642957c313e98b5f911</code></a> | August 18, 2025 | <code>src/tokens/ERC20.sol</code> (explicitly not audited) |

### Repository: <a href="https://github.com/Uniswap/merkle-distributor"><code>Uniswap/merkle-distributor</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/merkle-distributor/blob/25a79e8ec8c22076a735b1a675b961c8184e7931/contracts/MerkleDistributorWithDeadline.sol"><code>25a79e8ec8c22076a735b1a675b961c8184e7931</code></a> | November 21, 2022 | <code>contracts/MerkleDistributorWithDeadline.sol</code> (explicitly not audited) |

## Uniswap TWAP Auction Audit

- Report: [abdk-uniswap-twap-auction-2025-11.md](<reports/abdk-uniswap-twap-auction-2025-11.md>)
- Auditor: ABDK Consulting
- Date: 2025-11-14
- Description: ABDK Consulting review of the Uniswap TWAP Auction system (Auction, AuctionFactory, storage contracts, libraries and interfaces) at tag v1.0.0-audit of the repository now named Uniswap/continuous-clearing-auction, with fixes checked at the head of pull request #256. Two Major findings were reported and both were fixed; the imported solady files were not reviewed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/Uniswap/continuous-clearing-auction"><code>Uniswap/continuous-clearing-auction</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Uniswap/continuous-clearing-auction/blob/v1.0.0-audit/src/Auction.sol"><code>93c0c780ed33d07191c07fe0752db1c29bbcb8f7</code></a> (tag <code>v1.0.0-audit</code>) | October 20, 2025 | <code>src/Auction.sol</code><br><code>src/AuctionFactory.sol</code><br><code>src/AuctionStepStorage.sol</code><br><code>src/BidStorage.sol</code><br><code>src/CheckpointStorage.sol</code><br><code>src/PermitSingleForwarder.sol</code><br><code>src/TickStorage.sol</code><br><code>src/TokenCurrencyStorage.sol</code><br><code>src/interfaces/IAuction.sol</code><br><code>src/interfaces/IAuctionFactory.sol</code><br><code>src/interfaces/IAuctionStepStorage.sol</code><br><code>src/interfaces/IBidStorage.sol</code><br><code>src/interfaces/ICheckpointStorage.sol</code><br><code>src/interfaces/IPermitSingleForwarder.sol</code><br><code>src/interfaces/ITickStorage.sol</code><br><code>src/interfaces/ITokenCurrencyStorage.sol</code><br><code>src/interfaces/IValidationHook.sol</code><br><code>src/interfaces/external/IDistributionContract.sol</code><br><code>src/interfaces/external/IDistributionStrategy.sol</code><br><code>src/interfaces/external/IERC20Minimal.sol</code><br><code>src/libraries/AuctionStepLib.sol</code><br><code>src/libraries/BidLib.sol</code><br><code>src/libraries/CheckpointLib.sol</code><br><code>src/libraries/ConstantsLib.sol</code><br><code>src/libraries/CurrencyLibrary.sol</code><br><code>src/libraries/FixedPoint128.sol</code><br><code>src/libraries/FixedPoint96.sol</code><br><code>src/libraries/ValidationHookLib.sol</code><br><code>src/libraries/ValueX7Lib.sol</code> |
| <a href="https://github.com/Uniswap/continuous-clearing-auction/blob/ed8854612c583dcbd21803b6b2b8cb790018ede3/src/Auction.sol"><code>ed8854612c583dcbd21803b6b2b8cb790018ede3</code></a> | October 31, 2025 | <code>src/Auction.sol</code><br><code>src/AuctionFactory.sol</code><br><code>src/AuctionStepStorage.sol</code><br><code>src/BidStorage.sol</code><br><code>src/CheckpointStorage.sol</code><br><code>src/TickStorage.sol</code><br><code>src/TokenCurrencyStorage.sol</code><br><code>src/interfaces/IAuction.sol</code><br><code>src/interfaces/IAuctionFactory.sol</code><br><code>src/interfaces/IAuctionStepStorage.sol</code><br><code>src/interfaces/IBidStorage.sol</code><br><code>src/interfaces/ICheckpointStorage.sol</code><br><code>src/interfaces/ITickStorage.sol</code><br><code>src/interfaces/ITokenCurrencyStorage.sol</code><br><code>src/interfaces/IValidationHook.sol</code><br><code>src/libraries/AuctionStepLib.sol</code><br><code>src/libraries/BidLib.sol</code><br><code>src/libraries/CheckpointLib.sol</code><br><code>src/libraries/ConstantsLib.sol</code><br><code>src/libraries/CurrencyLibrary.sol</code><br><code>src/libraries/ValidationHookLib.sol</code><br><code>src/libraries/ValueX7Lib.sol</code> |

### Repository: <a href="https://github.com/Vectorized/solady"><code>Vectorized/solady</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Vectorized/solady/blob/2af06408b6a204824c2ecb245779ed400b535fb5/src/utils/FixedPointMathLib.sol"><code>2af06408b6a204824c2ecb245779ed400b535fb5</code></a> | June 27, 2025 | <code>src/utils/FixedPointMathLib.sol</code> (explicitly not audited)<br><code>src/utils/SSTORE2.sol</code> (explicitly not audited)<br><code>src/utils/SafeCastLib.sol</code> (explicitly not audited)<br><code>src/utils/SafeTransferLib.sol</code> (explicitly not audited) |
