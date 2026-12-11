# TRP vesting escrow

### 24-01-2023 - 27-01-2023


## Table of contents

3
### 1. Project Brief


4
### 2. Finding Severity breakdown


5
### 3. Summary of findings


5
### 4. Conclusion


6
### 5. Findings report


Redundant argument 6


Gas optimization 6



Informational



The function claim() doesn't return value claimed 6


No check if amount to be vested is bigger than 0 7


Inline block.timestamp 7



8
### 8. Appendix C. Tests


## 1. Project Brief

Title Description



Client


Project name


Timeline


Initial commit


Final commit

### Short Overview



Lido


TRP vesting escrow


24-01-2023 - 27-01-2023


dfe7bde8911382525819048b3beda524b2c3a3bf


69dd13adcd9c5a88da8c134b221209ccded04121



Token reward program (TRP) escrow contracts should allow transparent on-chain distribution and vesting of the

token rewards for the Lido DAO contributors.

### Project Scope


The audit covered the following files:


<u>[VestingEscrow.vy](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy)</u> <u>[VestingEscrowFactory.vy](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrowFactory.vy)</u> <u>[VotingAdapter.vy](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VotingAdapter.vy)</u>



3


## 2. Finding Severity breakdown

All vulnerabilities discovered during the audit are classified based on its potential severity and has the following


classification:


Severity Description



Critical


High


Medium


Informational



Bugs leading to assets theft, fund access locking, or any other loss funds to be

transferred to any party.


Bugs that can trigger a contract failure. Further recovery is possible only by manual

modification of the contract state or replacement.


Bugs that can break the intended contract logic or expose it to DoS attacks, but do not
cause direct loss funds.


Bugs that do not have a significant immediate impact and could be easily fixed.



Based on the feedback received from the Customer regarding the list of findings discovered by the Contractor, they are


assigned the following statuses:


Status Description



Fixed


Acknowledged



Recommended fixes have been made to the project code and no longer affect its

security.


The Customer is aware of the finding. Recommendations for the finding are planned to
be resolved in the future.



4


## 3. Summary of findings

Severity # of Findings



Critical


High


Medium


Informational



0


0


0


5


## 4. Conclusion

Commit with all fixes: `69dd13adcd9c5a88da8c134b221209ccded04121`

No critical, high or medium severity issues were found.
5 informational severity issue were found, 4 out of 5 issues were fixed, 1 acknowledged.

### Deployment


File name Contract deployed on mainnet



VestingEscrow.sol


VestingEscrowFactory.sol


VotingAdapter.sol



<u>[0x484FD04c598A095360DF89bF85AB34c37127AA39](https://etherscan.io/address/0x484FD04c598A095360DF89bF85AB34c37127AA39)</u>


<u>[0xDA1DF6442aFD2EC36aBEa91029794B9b2156ADD0](https://etherscan.io/address/0xDA1DF6442aFD2EC36aBEa91029794B9b2156ADD0)</u>


<u>[0xCFda8aB0AE5F4Fa33506F9C51650B890E4871Cc1](https://etherscan.io/address/0xCFda8aB0AE5F4Fa33506F9C51650B890E4871Cc1)</u>



5


## 5. Findings report

### Informational

Redundant argument Acknowledged


Description


In all contracts in the function <u>`[recover_erc20](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy#L241)`</u> argument `amount` can be removed. The function can transfer all

balances like in the function <u>`[recover_ether](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy#L261)`</u> <u>.</u>


Recommendation


Argument `amount` can be removed in the function `recover_erc20`, but this will add one additional external call to the

token of function `balanceOf` .


Client's comments


`amount` arg is crucial due to the existence of the "non-canonical" ERC20 tokens (https://github.com/d
xo/weird-erc20). For some implementations of the ERC20 `token.transfer(recipient, token.balanceOf(this))`

might always fail. Nothing to fix or improve here.


Gas optimization [Fixed at c6de73](https://github.com/lidofinance/lido-vesting-escrow/commit/c6de73b0c38650df936c0ce315b15a4c004bb4d1)


Description


[There are some items in the VestingEscrow](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy) contract:

1. In the function <u>`[initialize](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy#L80)`</u> <u>, there is a read of variable</u> <u>`[self.token](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy#L112)`</u> after write

2. In the function <u>`[recover_erc20](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy#L241)`</u> global variable `self.token` [is read twice (here](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy#L248) and <u>[here).](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy#L249)</u>


Recommendation


<u>[Here](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy#L112)</u> and <u>[here](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy#L249)</u> replace `self.token` with `ERC20(token)` .


The function claim() doesn't return value claimed [Fixed at def810](https://github.com/lidofinance/lido-vesting-escrow/commit/def81081543a32b1f1a4968a5215e47c5f131619)


Description


[At the line contracts/VestingEscrow.vy#L179.](https://github.com/lidofinance/lido-vesting-escrow/blob/dfe7bde8911382525819048b3beda524b2c3a3bf/contracts/VestingEscrow.vy#L179)
The function `claim()` transfers `claimable` amount of tokens to the beneficiary, but `claimable` can be smaller than

`amount` parameter. If the recipient is a contract, it may be useful to return `claimable` value.


Recommendation


Consider returning `claimable` value in the function `claim()` .



6


No check if amount to be vested is bigger than 0 [Fixed at 69dd13](https://github.com/lidofinance/lido-vesting-escrow/commit/69dd13adcd9c5a88da8c134b221209ccded04121)


Description


In the function `deploy_vesting_contract()` [at the line contracts/VestingEscrowFactory.vy#L89.](https://github.com/lidofinance/lido-vesting-escrow/blob/def81081543a32b1f1a4968a5215e47c5f131619/contracts/VestingEscrowFactory.vy#L89)

The function parameter `amount` is not checked to be bigger than `0` . Therefore, it is possible to create escrows with

no tokens.

Recommendation


It is recommended to check if `amount > 0` .


Inline block.timestamp [Fixed at aa55fb](https://github.com/lidofinance/lido-vesting-escrow/commit/aa55fb8192f624bde517efa1cc6c14e98efce200)


Description


Internal function parameter `time` [is never passed(_unclaimed](https://github.com/lidofinance/lido-vesting-escrow/blob/7991a27bdc6d2ed533d11f045389171f6ff6daa5/contracts/VestingEscrow.vy#L145) and <u>[_locked).](https://github.com/lidofinance/lido-vesting-escrow/blob/7991a27bdc6d2ed533d11f045389171f6ff6daa5/contracts/VestingEscrow.vy#L163)</u>


Recommendation


Default value `block.timestamp` can be used instead of variable to optimize gas.



7


## 8. Appendix C. Tests

### Tests result

```
 131 passed, 26 warnings in 88.09s (0:01:28)

### Tests coverage

```

Contracts


Contract Coverage


VestingEscrow 88.9%


VestingEscrowFactory 100.0%


VotingAdapter 0%


Functions


Function Coverage


VestingEscrow._check_sender_is_owner 100.0%


VestingEscrow._check_sender_is_owner_or_manager 100.0%


VestingEscrow._check_sender_is_recipient 100.0%


VestingEscrow._check_voting_adapter_is_set 100.0%


VestingEscrow._locked 100.0%


VestingEscrow._total_vested_at 100.0%


VestingEscrow._unclaimed 100.0%


VestingEscrow.revoke_all 93.8%


VestingEscrow.recover_erc20 91.7%


VestingEscrow.initialize 87.5%


VestingEscrow.revoke_unvested 87.5%


VestingEscrow.claim 75.0%


VestingEscrow.recover_ether 75.0%



8


Function Coverage


VestingEscrow._safe_send_ether 37.5%


VestingEscrowFactory.deploy_vesting_contract 100.0%



9


