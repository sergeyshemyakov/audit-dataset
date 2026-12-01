# Compound Finance

* [Audit history and current scope](#audit-history-and-current-scope)
* [High-level overview of the changes](#high-level-overview-of-the-changes)
* [Critical severity](#critical-severity)
* [High severity](#high-severity)
* [Medium severity](#medium-severity)
* [Low severity](#low-severity)
* [Notes](#notes)
* [Conclusion](#conclusion)

Feb 9, 2020February 9, 2020

* ![](/openzeppelin-logo.png)OpenZeppelin Security

[Compound Finance](https://compound.finance/) is a protocol, currently deployed on the Ethereum network, for automatic, permissionless loans of Ether and various ERC20 tokens. It is one of the most widely used decentralized finance systems in the ecosystem.

## Audit history and current scope

We [originally audited](https://blog.openzeppelin.com/compound-audit/) a subset of Compound’s contracts at [commit `f385d71983ae5c5799faae9b2dfea43e5cf75262`](https://github.com/compound-finance/compound-protocol/tree/f385d71983ae5c5799faae9b2dfea43e5cf75262) of their public repo. We then [audited a patch](https://blog.openzeppelin.com/compound-finance-patch-audit/) that introduced a time delay for critical admin functions and pauseability to some other functions. That patch is reflected in [commit `681833a557a282fba5441b7d49edb05153bb28ec`](https://github.com/compound-finance/compound-protocol/tree/681833a557a282fba5441b7d49edb05153bb28ec) of Compound’s public repo.

Next, [we audited a refactor](https://blog.openzeppelin.com/compound-finance-fee-accommodation-audit/) of the core `CToken` contract whose purpose is to accommodate underlying tokens that may extract a fee when transferring tokens (e.g., USDT). This refactor is presented [in commit `2535734126c7c26e9bc452f27f45c5408acff71f`](https://github.com/compound-finance/money-market/tree/2535734126c7c26e9bc452f27f45c5408acff71f/contracts) of Compound’s private repository.

Then [we audited](https://blog.openzeppelin.com/compound-finance-upgradable-tokens-audit/) the difference between the code at [commit `2535734126c7c26e9bc452f27f45c5408acff71f`](https://github.com/compound-finance/money-market/tree/2535734126c7c26e9bc452f27f45c5408acff71f/contracts) of Compound’s private repository and [commit `bcf0bc7b00e289f9b661a0ae934626e018188040`](https://github.com/compound-finance/compound-protocol/tree/bcf0bc7b00e289f9b661a0ae934626e018188040/contracts) of their public repository. These changes introduced the ability for Compound to handle underlying ERC20 tokens whose implementations can be upgraded (e.g., DAI).

In this audit, we are auditing only the difference between [commit `bcf0bc7b00e289f9b661a0ae934626e018188040`](https://github.com/compound-finance/compound-protocol/tree/bcf0bc7b00e289f9b661a0ae934626e018188040/contracts) and [commit `9ea64ddd166a78b264ba8006f688880085eeed13`](https://github.com/compound-finance/compound-protocol/tree/9ea64ddd166a78b264ba8006f688880085eeed13) in Compound’s public repository.

In particular, we are auditing all contracts in the [`contracts/`](https://github.com/compound-finance/compound-protocol/tree/9ea64ddd166a78b264ba8006f688880085eeed13/contracts) directory that have been added or changed between the above two commits. These include the changes to [the `JumpRateModel` contract](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/JumpRateModel.sol) and the two newly added files [`CDaiDelegate.sol`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol) and [`DAIInterestRateModel.sol`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol).

We did not audit Maker’s contracts.

**Here we present only the new issues that we found when auditing this latest difference between commits. Issues found in our previous reports may still apply.**

## High-level overview of the changes

This code introduces changes to accommodate Multi-collateral DAI and the new DAI Savings Rate contracts. It allows Compound to introduce a new CToken backed by DAI that will allow suppliers of DAI to earn both the DAI Savings Rate (DSR) *and* interest paid by borrowers of DAI. This is achieved by automatically sweeping all user-supplied DAI into Maker’s DSS contract, so that any DAI in Compound that has not been loaned out to borrowers will be earning the DSR. Income from the DSR is distributed *pro-rata* to DAI suppliers. This logic is handled by the new [`CDaiDelegate` contract](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol).

The `CDaiDelegate` contract uses the new [`DAIInterestRateModel` contract](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol) to determine the borrow rates and supply rates. The minimum value of the supply rate is equal to the DSR, with the intention being that users will always earn at least as much (non-risk-adjusted) interest by supplying their DAI to Compound as they would by supplying their DAI directly to Maker’s DSS.

Additionally, the new interest rate model ensures that the borrow rate will always be strictly greater than Maker’s stability fee when Compound’s DAI utilization rate (the percentage of Compound’s DAI that has been loaned out) meets or exceeds a value called the `kink`. The intention here is to ensure that borrowers are better off borrowing DAI directly from Maker whenever the utilization rate is above the `kink`. This provides some economic pressure on the utilization rate in the hope that it will not grow much larger than `kink`. Assuming the `kink` parameter is set prudently, there should always be some DAI in Compound so suppliers can exit.

This analysis assumes:

* An honest/uncompromised and live price oracle.
* For all `CToken` contracts, the `CToken` [`admin`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CTokenInterfaces.sol#L41) is an instance of `Timelock`.
* The `CToken` [`comptroller`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CTokenInterfaces.sol#L51) is an instance of `Unitroller`.
* The `Unitroller` [`admin`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/ComptrollerStorage.sol#L10) is an instance of `Timelock`.
* The `Unitroller` [`comptrollerImplementation`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/ComptrollerStorage.sol#L20) is an instance of `Comptroller`.
* The `Comptroller` [`admin`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/ComptrollerStorage.sol#L10) is an instance of `Timelock`.
* The `Comptroller` [`pauseGuardian`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/ComptrollerStorage.sol#L87) is not an instance of `Timelock`.
* The `Timelock` [`admin`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/Timelock.sol#L19) is not an instance of `Timelock`.
* The [Maker contracts](https://github.com/makerdao/dss/tree/master/src) are secure, bug free, and work as intended. Note that we did not audit any of Maker’s contracts!

Here we present our findings.

## Critical severity

None. 🙂

## High severity

None. 🙂

## Medium severity

### [M01] daiJoin.cage prevents withdrawals

Part of the functionality of the DSS system is the ability of the Maker admins to call the function [`cage` in join.sol](https://github.com/makerdao/dss/blob/870d6fddb75090eb177290b1db4e255d2c31075e/src/join.sol#L157), which sets `live = 0`. If this happens, the call to [`daiJoin.exit` within CDaiDelegate’s `doTransferOut` function](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L166) will revert upon reaching the [`require` statement on line 169 of join.sol](https://github.com/makerdao/dss/blob/870d6fddb75090eb177290b1db4e255d2c31075e/src/join.sol#L169). Users would not be able to withdraw their funds.

Consider informing users of the risk associated with using Compound’s DAI market. Also consider a course of action for the `pauseGuardian` and/or `admin` roles should the `DaiJoin` contract ever be “caged”.

### [M02] Negative DSR causes unexpected reverts

[On line 66 of `DAIInterestRateModel.sol`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol#L66), `1e27` is subtracted from `dsr`. If for any reason, `dsr` is less than `1e27` (which corresponds to a “negative” interest rate), any calls to [the `dsrPerBlock` function](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol#L64) will revert. This includes all calls to [the `poke` function](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol#L74) and [the `getSupplyRate` function](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol#L48).

While the Maker developers have said they do not have plans to ever allow `dsr` to be less than `1e27`, this could still happen via the Maker governance system.

Reverting on `poke` could prevent updating the `baseRatePerBlock` and `multiplierPerBlock` state variables.

Consider modifying `dsrPerBlock` such that it returns `0` when `dsr &lt; 1e27` (corresponding to a DSR of 0%). Also consider implementing a mechanism to remove DAI from the DSR contract, and to stop deposits into the DSR contract, just in case `dsr` is ever made less than `1e27`.

### [M03] Unnecessary calls to drip function of pot contract

When `rho == now`, [`pot.drip`](https://github.com/makerdao/dss/blob/effdda3657f71fd6efc3465dc661b375d1bacc3e/src/pot.sol#L137) is a gas-intensive no-op. This means every call to the [`CDaiDelegate` `accrueInterest` function](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L101) (within a given Ethereum block and after `pot.drip` has been called) calls [`pot.drip`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L103) unnecessarily. Consider wrapping [line 103 of `CDaiDelegate.sol`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L103) in an `if (PotLike(potAddress).rho() != now) { ... }` statement. This could provide gas savings (on average) when cDai and/or the DSR is getting a lot of use. See [this GitHub issue](https://github.com/makerdao/dss/issues/87) for more information.

## Low severity

None. 🙂

## Notes

### [N01] Negligible error in getCashPrior function

[As noted](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L145) in the code comments of the `CDaiDelegate` contract’s `doTransferIn` function, there can be a small amount of “dust” DAI — in the rage of `[0, chi)` — left in the `Vat` contract after the call to `doTransferIn`. This is not taken into consideration in [the `CDaiDelegate` contract’s `getCashPrior` function](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L116). That is, the return value of the `getCashPrior` function could be off by up to `chi / 1e27`. This error is negligible and should have no meaningful effect on the economics of Compound. However, developers of other projects interfacing with Compound contracts should be aware that if `chi &gt;= 1e27` then the `getCashPrior` function may not return the exact value they expect. For example, they should avoid using strict equality checks with the output of `getCashPrior` and the input parameter `amount` in `doTransferIn`.

If reducing this error is important, consider adding the balance of `vat.dai(address(this))` to the value `mul(pot.chi(), pie)` before dividing by `RAY` on [line 119 of `CDaiDelegate`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L119).

### [N02] Superfluous return

The `return` at the beginning of [line 34 of `CDaiDelegate.sol`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L34) is not needed. This doesn’t cause any problems but may confuse readers. To improve readability, consider removing `return` from the beginning of the line calling `_becomeImplementation(daiJoinAddress_, potAddress_);`.

### [N03] Superfluous functions in GemLike abstract contract

[The `GemLike` abstract contract](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L194) in `CDaiDelegate.sol` includes the two undefined functions [`deposit` and `withdraw`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L199-L200). However, the only contract that is ever cast as `GemLike` is the [`dai` contract](https://github.com/makerdao/dss/blob/master/src/dai.sol), which does not implement a `deposit` or `withdraw` function.

If this is not intentional, consider removing the `deposit` and `withdraw` functions from the `GemLike` abstract contract to improve readability.

### [N04] Supply rate can exceed borrow rate

Unlike previous interest rate models, it is possible for the supply rate to be greater than the borrow rate with the new [`DAIInterestRateModel` contract](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol). This can happen when the reserves grow large enough.

Reserves earn interest via the DSR and that interest is given to suppliers (which increases the supply rate). But utilization rate is effectively independent of reserves, and thus they don’t have any effect on the borrow rate. With enough reserves, the supply rate can become greater than the borrow rate.

When this occurs, users are incentivized to arbitrage the rates — borrowing DAI from Compound and immediately re-supplying it back into Compound to earn a net-positive interest rate. This may be unintended behavior but is not a serious problem. As users arbitrage the rates, the utilization rate (and thus the borrow rate) increases until the supply rate is no longer greater than the borrow rate.

This seemingly “free money” would actually be coming from the DSR interest earned by the reserves. It would not come at a loss for any Compound users. We note this behavior only because it is a possibility that did not exist with previous interest rate models, and may be unintended. If this behavior is undesirable, then consider reducing the reserves whenever the supply rate approaches the borrow rate.

### [N05] Typos

* On [line 144 of `CDaiDelegate.sol`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L144), “th” should say “the”.
* On [line 44 of `DAIInterestRateModel.sol`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol#L44), “amnount” should say “amount”.
* On [line 66 of `DAIInterestRateModel.sol`](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol#L66), “subraction” should be “subtraction”.

### [N06] Misleading code comments

* On [line 15 of the `DAIInterestRateModel` contract](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol#L15), the comment suggests that `gapPerBlock` is set to correspond to a rate of `0.05%` per block. However, [the code on line 17](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol#L17) sets `gapPerBlock` to correspond to a rate of `0.05%` per *year*. Consider adjusting the comment to reflect the actual value of `gapPerBlock`.

On [line 81 of the `DAIInterestRateModel` contract](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/DAIInterestRateModel.sol#L81), the comment states that the max borrow rate is determined and set by the code below. However, the code below does not set the maximum borrow rate, but rather the borrow rate when utilization rate equals `kink`. Consider changing the comment to reflect this.

### [N07] Inconsistent capitalization

`CDaiDelegate` and `DAIInterestRateModel` both exist. To match the capitalization on both, consider changing `DAIInterestRateModel` to `DaiInterestRateModel`.

### [N08] doTransferOut function may fail in an edge case

[On line 163 of the `CDaiDelegate` contract’s `doTransferOut` function](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L163) a `1` is added when computing `pie`. This ensures that enough internal DAI will be taken from the `Pot` contract and given to the `CToken` contract that the call to [`daiJoin.exit` on line 166](https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/CDaiDelegate.sol#L166) will succeed.

However, in the edge case where the `CToken` contract has no reserves and the last existing user attempts to withdraw their entire balance (e.g., via a call to `redeem`), the call to `doTransferOut` could unexpectedly revert at line 164 as the CToken’s call to `pot.exit` may try to [subtract a value greater than the `pot` contract’s `pie[msg.sender]`](https://github.com/makerdao/dss/blob/870d6fddb75090eb177290b1db4e255d2c31075e/src/pot.sol#L158).

This is not a serious problem, even for CToken users that are contracts (which may be hard coded to only be able to redeem their entire balances at once). Since anyone can add reserves, they can always be sure there is enough internal DAI associated with the `CDaiDelegate` contract for this call to complete.

Consider making sure there is always at least a small amount (dust) of internal DAI in the reserves.

## Conclusion

No critical or high severity issues were found. Recommendations were made to improve readability and handle cases where decisions by the Maker governance system may impact Compound users.