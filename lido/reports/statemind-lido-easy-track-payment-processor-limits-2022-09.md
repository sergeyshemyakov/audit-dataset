# Easy Track

### 19-09-2022 - 30-09-2022


## Table of contents

3
### 1. Project Brief


5
### 2. Finding Severity breakdown


6
### 3. Summary of findings


6
### 4. Conclusion


8
### 5. Findings report



High


Informational



Possible griefing attack to cancel motions 8


Inconsistent naming of function parameters 8


Variables can be immutable 9


No checks for address zero 9


Incorrect NatSpec comments 9


Possible to create a motion with transfer amount bigger than single transfer limit 10


Event parameter can be indexed 10


Gas optimization by replacing memory with calldata 11


Node operator can spam 11



12
### 6. Appendix A. Linter


19
### 7. Appendix B. Slither


26
### 8. Appendix C. Tests


## 1. Project Brief

Title Description



Client


Project name


Timeline


Number of auditors


Initial commit


Final commit

### Short Overview



Lido


Easy Track


19-09-2022 - 30-09-2022


4


22c955540e6b9fb5cb46b2ea40bebf367d38eb24


cf5e7887b60a3043f92f6cc0c25b5b4034431556



Easy Track motion is a lightweight voting considered to have passed if the minimum objections threshold hasn’t been
reached. EasyTrack contract uses standalone EVMScript factory contracts to create EVMScripts which are executed if

the motion passes.
#### Context

As opposed to regular Aragon votings, Easy Track motions are cheaper (no need to vote ‘pro’, token holders only have
to vote ‘contra’ if they have objections) and easier to manage (no need to ask broad DAO community vote on

proposals that spark no debate).
#### Usage and purpose

There are three types of votings run periodically by the Lido DAO wrapped into the Easy Track motions:

Node Operators increasing staking limits

Funds being allocated to LEGO program
Funds being allocated to allowed recipients

### Project Scope


The audit covered the following files:


<u>[AddAllowedRecipient.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddAllowedRecipient.sol)</u> <u>[AddRewardProgram.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddRewardProgram.sol)</u>


<u>[IncreaseNodeOperatorStakingLimit.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol)</u> <u>[RemoveAllowedRecipient.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveAllowedRecipient.sol)</u>


<u>[RemoveRewardProgram.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveRewardProgram.sol)</u> <u>[TopUpAllowedRecipients.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol)</u>


<u>[TopUpLegoProgram.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpLegoProgram.sol)</u> <u>[TopUpRewardPrograms.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol)</u>


<u>[IBokkyPooBahsDateTimeContract.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IBokkyPooBahsDateTimeContract.sol)</u> <u>[IEVMScriptExecutor.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IEVMScriptExecutor.sol)</u>



3


<u>[IEVMScriptFactory.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IEVMScriptFactory.sol)</u> <u>[IFinance.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IFinance.sol)</u>


<u>[BytesUtils.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol)</u> <u>[EVMScriptCreator.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol)</u>


<u>[EVMScriptPermissions.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptPermissions.sol)</u> <u>[AllowedRecipientsRegistry.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/AllowedRecipientsRegistry.sol)</u>


<u>[EVMScriptExecutor.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol)</u> <u>[EVMScriptFactoriesRegistry.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactoriesRegistry.sol)</u>


<u>[EasyTrack.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol)</u> <u>[LimitsChecker.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol)</u>


<u>[MotionSettings.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/MotionSettings.sol)</u> <u>[RewardProgramsRegistry.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol)</u>


<u>[TrustedCaller.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/TrustedCaller.sol)</u>



4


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



5


## 3. Summary of findings

Severity # of Findings



Critical


High


Medium


Informational



0


1


0


8


## 4. Conclusion

Commit with all fixes: `cf5e7887b60a3043f92f6cc0c25b5b4034431556`

1 high and 8 informational severity issue was found, 9 out of 9 issues were acknowledged.

### Deployment


File name Contract deployed on mainnet



AllowedRecipientsRegistry.sol


AddAllowedRecipient.sol


RemoveAllowedRecipient.sol


TopUpAllowedRecipients.sol


AllowedRecipientsRegistry.sol (LEGO LDO)


TopUpAllowedRecipients.sol (LEGO LDO)


TopUpAllowedRecipients.sol (LEGO DAI)


AllowedRecipientsRegistry.sol (LEGO DAI)



<u>[0xAa47c268e6b2D4ac7d7f7Ffb28A39484f5212c2A](https://etherscan.io/address/0xAa47c268e6b2D4ac7d7f7Ffb28A39484f5212c2A)</u>


<u>[0x1dCFc37719A99d73a0ce25CeEcbeFbF39938cF2C](https://etherscan.io/address/0x1dCFc37719A99d73a0ce25CeEcbeFbF39938cF2C)</u>


<u>[0x00BB68a12180a8f7E20D8422ba9F81c07A19A79E](https://etherscan.io/address/0x00BB68a12180a8f7E20D8422ba9F81c07A19A79E)</u>


<u>[0x85d703B2A4BaD713b596c647badac9A1e95bB03d](https://etherscan.io/address/0x85d703B2A4BaD713b596c647badac9A1e95bB03d)</u>


<u>[0x97615f72c3428A393d65A84A3ea6BBD9ad6C0D74](https://etherscan.io/address/0x97615f72c3428A393d65A84A3ea6BBD9ad6C0D74)</u>


<u>[0x00caAeF11EC545B192f16313F53912E453c91458](https://etherscan.io/address/0x00caAeF11EC545B192f16313F53912E453c91458)</u>


<u>[0x0535a67ea2D6d46f85fE568B7EaA91Ca16824FEC](https://etherscan.io/address/0x0535a67ea2D6d46f85fE568B7EaA91Ca16824FEC)</u>


<u>[0xb0FE4D300334461523D9d61AaD90D0494e1Abb43](https://etherscan.io/address/0xb0FE4D300334461523D9d61AaD90D0494e1Abb43)</u>



6


File name Contract deployed on mainnet



AllowedRecipientsRegistry.sol (RCC DAI)


TopUpAllowedRecipients.sol (RCC DAI)


AllowedRecipientsRegistry.sol (PML DAI)


TopUpAllowedRecipients.sol (PML DAI)


AllowedRecipientsRegistry.sol (ATC DAI)


TopUpAllowedRecipients.sol (ATC DAI)


AllowedRecipientsRegistry.sol (Gas Funder ETH)


TopUpAllowedRecipients.sol (Gas Funder ETH)



<u>[0xDc1A0C7849150f466F07d48b38eAA6cE99079f80](https://etherscan.io/address/0xDc1A0C7849150f466F07d48b38eAA6cE99079f80)</u>


<u>[0x84f74733ede9bFD53c1B3Ea96338867C94EC313e](https://etherscan.io/address/0x84f74733ede9bFD53c1B3Ea96338867C94EC313e)</u>


<u>[0xDFfCD3BF14796a62a804c1B16F877Cf7120379dB](https://etherscan.io/address/0xDFfCD3BF14796a62a804c1B16F877Cf7120379dB)</u>


<u>[0x4E6D3A5023A38cE2C4c5456d3760357fD93A22cD](https://etherscan.io/address/0x4E6D3A5023A38cE2C4c5456d3760357fD93A22cD)</u>


<u>[0xe07305F43B11F230EaA951002F6a55a16419B707](https://etherscan.io/address/0xe07305F43B11F230EaA951002F6a55a16419B707)</u>


<u>[0x67Fb97ABB9035E2e93A7e3761a0d0571c5d7CD07](https://etherscan.io/address/0x67Fb97ABB9035E2e93A7e3761a0d0571c5d7CD07)</u>


<u>[0xCf46c4c7f936dF6aE12091ADB9897E3F2363f16F](https://etherscan.io/address/0xCf46c4c7f936dF6aE12091ADB9897E3F2363f16F)</u>


<u>[0x41F9daC5F89092dD6061E59578A2611849317dc8](https://etherscan.io/address/0x41F9daC5F89092dD6061E59578A2611849317dc8)</u>



7


## 5. Findings report

### High

Possible griefing attack to cancel motions Acknowledged


Description


[At the line EasyTrack.sol#L146, the motion snapshot block is set as the current](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L146) `block.number` . An attacker can

backrun the create motion transaction, take a flashloan of the governance token and object the motion multiple

times from different addresses until the objections threshold is reached.

Recommendation


It is recommended to set the snapshot block to `block.number - 1` .


Client's comments


We accept this risk, because the costs of redeployment of EasyTrack is higher than the possible benefits.
Now

we mitigate the risk as follows:

Have monitoring for unusual on-chain activities (single-block objections occurred within the block of the
motion creation)

Once someone decides to exploit the behavior, the possibility of front-running could be circumvented by
using the private communication channels with block proposers (e.g., Flashbots) to prevent tx
interception and front-running inside the mempool.

Full-fledged Aragon voting can still perform the necessary actions
We created an issue and PR for this improvement:
https://github.com/lidofinance/easy-track/issues/26

https://github.com/lidofinance/easy-track/pull/25

### Informational


Inconsistent naming of function parameters Acknowledged


Description


At the lines:

<u>[AllowedRecipientsRegistry.sol#L143](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/AllowedRecipientsRegistry.sol#L143)</u>
<u>[AllowedRecipientsRegistry.sol#L130](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/AllowedRecipientsRegistry.sol#L130)</u>
<u>[RewardProgramsRegistry.sol#L115](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol#L115)</u>

It is recommended to rename the function parameters `_evmScriptFactory` and `_address` to improve readability.


Recommendation


Consider renaming these function parameters to be more in line with the context of each contract.

Client's comments


Fixed for AllowedRecipientsRegistry.sol
We plan to replace the deployed reward program factories with new
corresponding factories for allowed recipients. Reward factories will never deploy again



8


Variables can be immutable Acknowledged


Description


At the lines:

<u>[TopUpAllowedRecipients.sol#L35](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L35)</u>
<u>[TopUpAllowedRecipients.sol#L38](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L38)</u>

<u>[AddAllowedRecipient.sol#L25](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddAllowedRecipient.sol#L25)</u>
<u>[RemoveAllowedRecipient.sol#L24](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveAllowedRecipient.sol#L24)</u>

The variables `token` and `allowedRecipientsRegistry` can be declared as `immutable` since they are set in the

constructor and do not change.

Recommendation


It is recommended to declare these variables as `immutable` .


Client's comments


We deliberately do not use immutable variables for the `token` and `AllowedRecipientsRegistry` for the following

reason: we plan to deploy a set of factories for allowed recipients many times for different committees. To
save time on deployment and verification, and for security purposes, we want the contract bytecode be the
same for different `token` and `allowedRecipientsRegistry` values.


No checks for address zero Acknowledged


Description


[At the line AddAllowedRecipient.sol#L51, the](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddAllowedRecipient.sol#L51) `recipientAddress` is not checked for `address(0)` .

[At the line AddRewardProgram.sol#L50, the](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddRewardProgram.sol#L50) `rewardProgramAddress` is not checked for `address(0)` .

[At the line EVMScriptFactoriesRegistry.sol#L57, the](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactoriesRegistry.sol#L57) `_evmScriptFactory` is not checked for `address(0)` .

[At the line EasyTrack.sol#L258, the](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L258) `_evmScriptExecutor` is not checked for `address(0)` .


Recommendation


It is recommended to ensure these variables are not `address(0)` .


Client's comments


Added check for AddAllowedRecipient.sol.
Other contracts will not be redeployed anytime soon


Incorrect NatSpec comments Acknowledged


Description


[At the line AddAllowedRecipient.sol#L43, the encoded tuple should be](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddAllowedRecipient.sol#L43) `(address recipientAddress, string title)` .

[At the line AddRewardProgram.sol#L42, the encoded tuple should be](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddRewardProgram.sol#L42) `(address _rewardProgram, string _title)` .


Recommendation


It is recommended to fix these comments.

Client's comments


Fixed for AddAllowedRecipient.sol



9


Possible to create a motion with transfer amount bigger than single transfer limit Acknowledged


Description


At the lines:

<u>[TopUpAllowedRecipients.sol#L134](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L134)</u>
<u>[TopUpLegoProgram.sol#L107](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpLegoProgram.sol#L107)</u>
<u>[TopUpRewardPrograms.sol#L114](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L114)</u>

The variables `_amounts[i]` are not checked for max limit, so it is possible to create a motion with transfer amount

[bigger than single transfer limit implemented in LIP-13. If such a motion is created it has to be cancelled since it](https://github.com/lidofinance/lido-improvement-proposals/blob/develop/LIPS/lip-13.md)
cannot be enacted.

Recommendation


Consider not allowing to create such motions.

Client's comments


We accept this risk, there is no possibility of losing funds. The check implemented in LIP-13 is a safety check

and should not be part of the logic for EasyTrack factories


Event parameter can be indexed Acknowledged


Description


[At the line EasyTrack.sol#L39, the event parameter](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L39) `_creator` can be set as `indexed` .


Recommendation


Consider setting the parameter `_creator` as `indexed` .


Client's comments


while the cost of EasyTrack redeploy is high, we will postpone these improvements



10


Gas optimization by replacing memory with calldata Acknowledged


Description


Files:

<u>[contracts/EVMScriptFactories/AddAllowedRecipient.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddAllowedRecipient.sol)</u>
<u>[contracts/EVMScriptFactories/AddRewardProgram.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddRewardProgram.sol)</u>

<u>[contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol)</u>
<u>[contracts/EVMScriptFactories/RemoveAllowedRecipient.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveAllowedRecipient.sol)</u>
<u>[contracts/EVMScriptFactories/RemoveRewardProgram.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveRewardProgram.sol)</u>

<u>[contracts/EVMScriptFactories/TopUpAllowedRecipients.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol)</u>
<u>[contracts/EVMScriptFactories/TopUpLegoProgram.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpLegoProgram.sol)</u>

<u>[contracts/EVMScriptFactories/TopUpRewardPrograms.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol)</u>
<u>[contracts/EVMScriptExecutor.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol)</u>
<u>[contracts/EVMScriptFactoriesRegistry.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactoriesRegistry.sol)</u>

<u>[contracts/EasyTrack.sol](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol)</u>
External calls to functions with `memory` parameters can be made more gas efficient by replacing `memory` with

`calldata`, as long as the memory parameters are not modified.


Recommendation


Consider replacing `memory` with `calldata` .


Client's comments


To implement these changes, a redeploy of EasyTrack is required. Overrun gas cost is insignificant in terms
of DAO payments, and it does not add any risks.


Node operator can spam Acknowledged


Description


[The node operator can spam motions until he is disabled EasyTrack.sol#L133](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L133)
<u>[IncreaseNodeOperatorStakingLimit.sol#L118-L119](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L118-L119)</u>

Recommendation


We recommend limiting the motion amount for a single operator.

Client's comments


Indeed, there is such a risk. But EasyTrack’s redeploy is high cost.
If a Node Operator starts spamming
motions, there are two options for responding to the situation:

1. we can either deactivate NO through Aragon voting

2. or remove all the IncreaseNodeOperatorStakingLimit Factory
from EVMScriptFactoriesRegistry and then
increase NO’s staking limits through Aragon votings



11


## 6. Appendix A. Linter

### Error/compiler-version

<u>[contracts/AllowedRecipientsRegistry.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/AllowedRecipientsRegistry.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver

requirement


<u>[contracts/EasyTrack.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver requirement


<u>[contracts/EVMScriptExecutor.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptExecutor.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver requirement


<u>[contracts/EVMScriptFactories/AddAllowedRecipient.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/AddAllowedRecipient.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the
0.8.13 semver requirement


<u>[contracts/EVMScriptFactories/AddRewardProgram.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/AddRewardProgram.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the
0.8.13 semver requirement


<u>[contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L4)</u>    - Compiler version ^0.8.4 does not

satisfy the 0.8.13 semver requirement


<u>[contracts/EVMScriptFactories/RemoveAllowedRecipient.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/RemoveAllowedRecipient.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the
0.8.13 semver requirement


<u>[contracts/EVMScriptFactories/RemoveRewardProgram.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/RemoveRewardProgram.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the
0.8.13 semver requirement


<u>[contracts/EVMScriptFactories/TopUpAllowedRecipients.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the

0.8.13 semver requirement


<u>[contracts/EVMScriptFactories/TopUpLegoProgram.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpLegoProgram.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the
0.8.13 semver requirement


<u>[contracts/EVMScriptFactories/TopUpRewardPrograms.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the
0.8.13 semver requirement


<u>[contracts/EVMScriptFactoriesRegistry.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactoriesRegistry.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver
requirement


<u>[contracts/interfaces/IBokkyPooBahsDateTimeContract.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/interfaces/IBokkyPooBahsDateTimeContract.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the

0.8.13 semver requirement


<u>[contracts/interfaces/IEVMScriptExecutor.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/interfaces/IEVMScriptExecutor.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver
requirement


<u>[contracts/interfaces/IEVMScriptFactory.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/interfaces/IEVMScriptFactory.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver
requirement


<u>[contracts/interfaces/IFinance.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/interfaces/IFinance.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver requirement


<u>[contracts/libraries/BytesUtils.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/libraries/BytesUtils.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver requirement



12


<u>[contracts/libraries/EVMScriptCreator.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/libraries/EVMScriptCreator.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver

requirement


<u>[contracts/libraries/EVMScriptPermissions.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/libraries/EVMScriptPermissions.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver
requirement


<u>[contracts/LimitsChecker.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver requirement


<u>[contracts/MotionSettings.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/MotionSettings.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver requirement


<u>[contracts/RewardProgramsRegistry.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/RewardProgramsRegistry.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver

requirement


<u>[contracts/TrustedCaller.sol:4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/TrustedCaller.sol#L4)</u>    - Compiler version ^0.8.4 does not satisfy the 0.8.13 semver requirement

### Error/ordering


<u>[contracts/AllowedRecipientsRegistry.sol:21](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/AllowedRecipientsRegistry.sol#L21)</u>    - Function order is incorrect, state variable declaration can not go
after event definition (line 16)


<u>[contracts/EasyTrack.sol:16](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L16)</u>    - Function order is incorrect, external view function can not go after external pure

function (line 14)


<u>[contracts/EasyTrack.sol:59](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L59)</u>    - Function order is incorrect, state variable declaration can not go after event

definition (line 54)


<u>[contracts/EVMScriptExecutor.sol:31](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptExecutor.sol#L31)</u>    - Function order is incorrect, state variable declaration can not go after
event definition (line 26)


<u>[contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol:23](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L23)</u>    - Function order is incorrect,
external function can not go after external view function (line 10)


<u>[contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol:111](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L111)</u>    - Function order is incorrect,

private view function can not go after private pure function (line 103)


<u>[contracts/EVMScriptFactories/TopUpAllowedRecipients.sol:153](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L153)</u>    - Function order is incorrect, private view
function can not go after private pure function (line 145)


<u>[contracts/EVMScriptFactoriesRegistry.sol:29](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactoriesRegistry.sol#L29)</u>    - Function order is incorrect, state variable declaration can not
go after event definition (line 22)


<u>[contracts/LimitsChecker.sol:47](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L47)</u>    - Function order is incorrect, state variable declaration can not go after event

definition (line 43)


<u>[contracts/MotionSettings.sol:22](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/MotionSettings.sol#L22)</u>    - Function order is incorrect, state variable declaration can not go after event

definition (line 16)


<u>[contracts/RewardProgramsRegistry.sol:21](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/RewardProgramsRegistry.sol#L21)</u>    - Function order is incorrect, state variable declaration can not go
after event definition (line 16)



13


<u>[contracts/TrustedCaller.sol:20](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/TrustedCaller.sol#L20)</u>    - Function order is incorrect, modifier definition can not go after constructor
(line 15)

### Error/private-vars-leading-underscore


<u>[contracts/AllowedRecipientsRegistry.sol:29](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/AllowedRecipientsRegistry.sol#L29)</u>    'ERROR_RECIPIENT_ALREADY_ADDED_TO_ALLOWED_LIST' should start with _


<u>[contracts/AllowedRecipientsRegistry.sol:31](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/AllowedRecipientsRegistry.sol#L31)</u>    - 'ERROR_RECIPIENT_NOT_FOUND_IN_ALLOWED_LIST'

should start with _


<u>[contracts/AllowedRecipientsRegistry.sol:43](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/AllowedRecipientsRegistry.sol#L43)</u>    - 'allowedRecipientIndices' should start with _


<u>[contracts/EasyTrack.sol:59](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L59)</u>    - 'ERROR_ALREADY_OBJECTED' should start with _


<u>[contracts/EasyTrack.sol:60](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L60)</u>    - 'ERROR_NOT_ENOUGH_BALANCE' should start with _


<u>[contracts/EasyTrack.sol:61](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L61)</u>    - 'ERROR_NOT_CREATOR' should start with _


<u>[contracts/EasyTrack.sol:62](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L62)</u>    - 'ERROR_MOTION_NOT_PASSED' should start with _


<u>[contracts/EasyTrack.sol:63](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L63)</u>    - 'ERROR_UNEXPECTED_EVM_SCRIPT' should start with _


<u>[contracts/EasyTrack.sol:64](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L64)</u>    - 'ERROR_MOTION_NOT_FOUND' should start with _


<u>[contracts/EasyTrack.sol:65](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L65)</u>    - 'ERROR_MOTIONS_LIMIT_REACHED' should start with _


<u>[contracts/EasyTrack.sol:79](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L79)</u>    - 'HUNDRED_PERCENT' should start with _


<u>[contracts/EasyTrack.sol:89](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L89)</u>    - 'lastMotionId' should start with _


<u>[contracts/EasyTrack.sol:99](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L99)</u>    - 'motionIndicesByMotionId' should start with _


<u>[contracts/EVMScriptExecutor.sol:31](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptExecutor.sol#L31)</u>    - 'ERROR_CALLER_IS_FORBIDDEN' should start with _


<u>[contracts/EVMScriptExecutor.sol:32](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptExecutor.sol#L32)</u>    - 'ERROR_EASY_TRACK_IS_NOT_CONTRACT' should start with _


<u>[contracts/EVMScriptExecutor.sol:33](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptExecutor.sol#L33)</u>    - 'ERROR_CALLS_SCRIPT_IS_NOT_CONTRACT' should start with _


<u>[contracts/EVMScriptExecutor.sol:42](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptExecutor.sol#L42)</u>    - 'INITIALIZATION_BLOCK_POSITION' should start with _


<u>[contracts/EVMScriptFactories/AddAllowedRecipient.sol:17](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/AddAllowedRecipient.sol#L17)</u>    
'ERROR_ALLOWED_RECIPIENT_ALREADY_ADDED' should start with _


<u>[contracts/EVMScriptFactories/AddRewardProgram.sol:17](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/AddRewardProgram.sol#L17)</u>    'ERROR_REWARD_PROGRAM_ALREADY_ADDED' should start with _


<u>[contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol:41](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L41)</u>    'ERROR_NODE_OPERATOR_DISABLED' should start with _



14


<u>[contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol:42](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L42)</u> 
'ERROR_CALLER_IS_NOT_NODE_OPERATOR' should start with _


<u>[contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol:43](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L43)</u> 'ERROR_STAKING_LIMIT_TOO_LOW' should start with _


<u>[contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol:44](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L44)</u> 'ERROR_NOT_ENOUGH_SIGNING_KEYS' should start with _


<u>[contracts/EVMScriptFactories/RemoveAllowedRecipient.sol:17](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/RemoveAllowedRecipient.sol#L17)</u> 
'ERROR_ALLOWED_RECIPIENT_NOT_FOUND' should start with _


<u>[contracts/EVMScriptFactories/RemoveRewardProgram.sol:17](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/RemoveRewardProgram.sol#L17)</u> 'ERROR_REWARD_PROGRAM_NOT_FOUND' should start with _


<u>[contracts/EVMScriptFactories/TopUpAllowedRecipients.sol:18](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L18)</u> - 'ERROR_LENGTH_MISMATCH' should
start with _


<u>[contracts/EVMScriptFactories/TopUpAllowedRecipients.sol:19](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L19)</u> - 'ERROR_EMPTY_DATA' should start with _


<u>[contracts/EVMScriptFactories/TopUpAllowedRecipients.sol:20](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L20)</u> - 'ERROR_ZERO_AMOUNT' should start
with _


<u>[contracts/EVMScriptFactories/TopUpAllowedRecipients.sol:21](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L21)</u> - 'ERROR_RECIPIENT_NOT_ALLOWED'
should start with _


<u>[contracts/EVMScriptFactories/TopUpAllowedRecipients.sol:22](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L22)</u> 
'ERROR_SUM_EXCEEDS_SPENDABLE_BALANCE' should start with _


<u>[contracts/EVMScriptFactories/TopUpLegoProgram.sol:17](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpLegoProgram.sol#L17)</u> - 'ERROR_LENGTH_MISMATCH' should start
with _


<u>[contracts/EVMScriptFactories/TopUpLegoProgram.sol:18](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpLegoProgram.sol#L18)</u> - 'ERROR_EMPTY_DATA' should start with _


<u>[contracts/EVMScriptFactories/TopUpLegoProgram.sol:19](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpLegoProgram.sol#L19)</u> - 'ERROR_ZERO_AMOUNT' should start with _


<u>[contracts/EVMScriptFactories/TopUpRewardPrograms.sol:18](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L18)</u> - 'ERROR_LENGTH_MISMATCH' should start

with _


<u>[contracts/EVMScriptFactories/TopUpRewardPrograms.sol:19](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L19)</u> - 'ERROR_EMPTY_DATA' should start with _


<u>[contracts/EVMScriptFactories/TopUpRewardPrograms.sol:20](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L20)</u> - 'ERROR_ZERO_AMOUNT' should start
with _


<u>[contracts/EVMScriptFactories/TopUpRewardPrograms.sol:21](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L21)</u> 'ERROR_REWARD_PROGRAM_NOT_ALLOWED' should start with _


<u>[contracts/EVMScriptFactoriesRegistry.sol:33](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactoriesRegistry.sol#L33)</u> - 'evmScriptFactoryIndices' should start with _


<u>[contracts/libraries/EVMScriptCreator.sol:11](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/libraries/EVMScriptCreator.sol#L11)</u> - 'SPEC_ID' should start with _


<u>[contracts/libraries/EVMScriptPermissions.sol:20](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/libraries/EVMScriptPermissions.sol#L20)</u> - 'SPEC_ID_SIZE' should start with _



15


<u>[contracts/libraries/EVMScriptPermissions.sol:23](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/libraries/EVMScriptPermissions.sol#L23)</u>    - 'ADDRESS_SIZE' should start with _


<u>[contracts/libraries/EVMScriptPermissions.sol:26](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/libraries/EVMScriptPermissions.sol#L26)</u>    - 'CALLDATA_LENGTH_SIZE' should start with _


<u>[contracts/libraries/EVMScriptPermissions.sol:29](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/libraries/EVMScriptPermissions.sol#L29)</u>    - 'METHOD_SELECTOR_SIZE' should start with _


<u>[contracts/libraries/EVMScriptPermissions.sol:32](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/libraries/EVMScriptPermissions.sol#L32)</u>    - 'PERMISSION_SIZE' should start with _


<u>[contracts/LimitsChecker.sol:47](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L47)</u>    - 'ERROR_INVALID_PERIOD_DURATION' should start with _


<u>[contracts/LimitsChecker.sol:48](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L48)</u>    - 'ERROR_SUM_EXCEEDS_SPENDABLE_BALANCE' should start with _


<u>[contracts/LimitsChecker.sol:49](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L49)</u>    - 'ERROR_TOO_LARGE_LIMIT' should start with _


<u>[contracts/LimitsChecker.sol:68](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L68)</u>    - 'periodDurationMonths' should start with _


<u>[contracts/LimitsChecker.sol:71](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L71)</u>    - 'currentPeriodEndTimestamp' should start with _


<u>[contracts/LimitsChecker.sol:74](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L74)</u>    - 'limit' should start with _


<u>[contracts/LimitsChecker.sol:77](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L77)</u>    - 'spentAmount' should start with _


<u>[contracts/MotionSettings.sol:22](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/MotionSettings.sol#L22)</u>    - 'ERROR_VALUE_TOO_SMALL' should start with _


<u>[contracts/MotionSettings.sol:23](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/MotionSettings.sol#L23)</u>    - 'ERROR_VALUE_TOO_LARGE' should start with _


<u>[contracts/RewardProgramsRegistry.sol:27](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/RewardProgramsRegistry.sol#L27)</u>    - 'ERROR_REWARD_PROGRAM_ALREADY_ADDED' should

start with _


<u>[contracts/RewardProgramsRegistry.sol:28](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/RewardProgramsRegistry.sol#L28)</u>    - 'ERROR_REWARD_PROGRAM_NOT_FOUND' should start
with _


<u>[contracts/RewardProgramsRegistry.sol:39](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/RewardProgramsRegistry.sol#L39)</u>    - 'rewardProgramIndices' should start with _


<u>[contracts/TrustedCaller.sol:10](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/TrustedCaller.sol#L10)</u>    - 'ERROR_TRUSTED_CALLER_IS_ZERO_ADDRESS' should start with _


<u>[contracts/TrustedCaller.sol:11](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/TrustedCaller.sol#L11)</u>    - 'ERROR_CALLER_IS_FORBIDDEN' should start with _

### Error/max-states-count


<u>[contracts/EasyTrack.sol:21](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L21)</u>    - Contract has 6 states declarations but allowed no more than 3


<u>[contracts/LimitsChecker.sol:32](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L32)</u>    - Contract has 4 states declarations but allowed no more than 3

### Error/not-rely-on-time


<u>[contracts/EasyTrack.sol:145](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L145)</u>    - Avoid to make time-based decisions in your business logic


<u>[contracts/EasyTrack.sol:174](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L174)</u>    - Avoid to make time-based decisions in your business logic



16


<u>[contracts/LimitsChecker.sol:116](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L116)</u>    - Avoid to make time-based decisions in your business logic


<u>[contracts/LimitsChecker.sol:132](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L132)</u>    - Avoid to make time-based decisions in your business logic


<u>[contracts/LimitsChecker.sol:133](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L133)</u>    - Avoid to make time-based decisions in your business logic


<u>[contracts/LimitsChecker.sol:183](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L183)</u>    - Avoid to make time-based decisions in your business logic

### Error/max-line-length


<u>[contracts/EasyTrack.sol:167](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L167)</u>    - Line length must be no more than 100 but current length is 104.


<u>[contracts/EasyTrack.sol:168](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L168)</u>    - Line length must be no more than 100 but current length is 102.


<u>[contracts/EasyTrack.sol:273](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L273)</u>    - Line length must be no more than 100 but current length is 108.


<u>[contracts/EasyTrack.sol:298](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EasyTrack.sol#L298)</u>    - Line length must be no more than 100 but current length is 108.


<u>[contracts/EVMScriptExecutor.sol:20](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptExecutor.sol#L20)</u>    - Line length must be no more than 100 but current length is 144.


<u>[contracts/EVMScriptExecutor.sol:40](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptExecutor.sol#L40)</u>    - Line length must be no more than 100 but current length is 122.


<u>[contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol:67](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L67)</u>    - Line length must be no more than
100 but current length is 103.


<u>[contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol:86](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L86)</u>    - Line length must be no more than
100 but current length is 103.


<u>[contracts/EVMScriptFactories/TopUpAllowedRecipients.sol:13](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L13)</u>    - Line length must be no more than 100 but
current length is 105.


<u>[contracts/EVMScriptFactories/TopUpRewardPrograms.sol:57](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L57)</u>    - Line length must be no more than 100 but
current length is 102.


<u>[contracts/EVMScriptFactories/TopUpRewardPrograms.sol:90](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L90)</u>    - Line length must be no more than 100 but
current length is 102.


<u>[contracts/EVMScriptFactoriesRegistry.sol:49](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactoriesRegistry.sol#L49)</u>    - Line length must be no more than 100 but current length is
109.


<u>[contracts/EVMScriptFactoriesRegistry.sol:50](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/EVMScriptFactoriesRegistry.sol#L50)</u>    - Line length must be no more than 100 but current length is
104.


<u>[contracts/LimitsChecker.sol:16](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L16)</u>    - Line length must be no more than 100 but current length is 102.


<u>[contracts/LimitsChecker.sol:27](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L27)</u>    - Line length must be no more than 100 but current length is 106.


<u>[contracts/LimitsChecker.sol:107](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L107)</u>    - Line length must be no more than 100 but current length is 104.


<u>[contracts/LimitsChecker.sol:172](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L172)</u>    - Line length must be no more than 100 but current length is 104.



17


<u>[contracts/LimitsChecker.sol:274](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L274)</u> - Line length must be no more than 100 but current length is 101.


<u>[contracts/LimitsChecker.sol:278](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L278)</u> - Line length must be no more than 100 but current length is 102.


<u>[contracts/LimitsChecker.sol:300](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/LimitsChecker.sol#L300)</u> - Line length must be no more than 100 but current length is 115.


<u>[contracts/MotionSettings.sol:9](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/MotionSettings.sol#L9)</u> - Line length must be no more than 100 but current length is 119.


<u>[contracts/RewardProgramsRegistry.sol:81](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/RewardProgramsRegistry.sol#L81)</u> - Line length must be no more than 100 but current length is 129.


<u>[contracts/TrustedCaller.sol:7](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24//contracts/TrustedCaller.sol#L7)</u> - Line length must be no more than 100 but current length is 114.



18


## 7. Appendix B. Slither

### High/Medium/controlled-delegatecall

<u>[EVMScriptExecutor.executeEVMScript(bytes)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L72-L93)</u> uses delegatecall to a input-controlled function id


<u><mark>[(success,output) = callsScript.delegatecall(execScriptCallData)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L82)</mark></u>

### Informational/High/assembly


<u>[EVMScriptExecutor.executeEVMScript(bytes)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L72-L93)</u> uses assembly


<u><mark>[INLINE ASM](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L84-L89)</mark></u>


<u>[BytesUtils.bytes24At(bytes,uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L9-L14)</u> uses assembly


<u><mark>[INLINE ASM](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L11-L13)</mark></u>


<u>[BytesUtils.addressAt(bytes,uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L16-L24)</u> uses assembly


<u><mark>[INLINE ASM](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L18-L23)</mark></u>


<u>[BytesUtils.uint32At(bytes,uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L26-L35)</u> uses assembly


<u><mark>[INLINE ASM](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L29-L34)</mark></u>


<u>[BytesUtils.uint256At(bytes,uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L37-L41)</u> uses assembly


<u><mark>[INLINE ASM](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L38-L40)</mark></u>

### Informational/High/low-level-calls


[Low level call in EVMScriptExecutor.executeEVMScript(bytes):](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L72-L93)


<u>[(success,output) = callsScript.delegatecall(execScriptCallData)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L82)</u>

### Informational/High/missing-inheritance


<u>[EVMScriptExecutor](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L21-L105)</u> [should inherit from IEVMScriptExecutor](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IEVMScriptExecutor.sol#L7-L9)

### Informational/High/naming-convention


[Parameter LimitsChecker.isUnderSpendableBalance(uint256,uint256)._payoutAmount](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L111) is not in mixedCase


[Parameter LimitsChecker.isUnderSpendableBalance(uint256,uint256)._motionDuration](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L111) is not in mixedCase


[Parameter LimitsChecker.updateSpentAmount(uint256)._payoutAmount](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L125) is not in mixedCase


[Parameter LimitsChecker.setLimitParameters(uint256,uint256)._limit](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L175) is not in mixedCase



19


[Parameter LimitsChecker.setLimitParameters(uint256,uint256)._periodDurationMonths](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L175) is not in mixedCase


[Parameter AddAllowedRecipient.createEVMScript(address,bytes)._creator](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddAllowedRecipient.sol#L44) is not in mixedCase


[Parameter AddAllowedRecipient.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddAllowedRecipient.sol#L44) is not in mixedCase


[Parameter AddAllowedRecipient.decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddAllowedRecipient.sol#L69) is not in mixedCase


[Parameter EVMScriptExecutor.executeEVMScript(bytes)._evmScript](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L72) is not in mixedCase


[Parameter EVMScriptExecutor.setEasyTrack(address)._easyTrack](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L95) is not in mixedCase


[Parameter AddRewardProgram.createEVMScript(address,bytes)._creator](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddRewardProgram.sol#L43) is not in mixedCase


[Parameter AddRewardProgram.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddRewardProgram.sol#L43) is not in mixedCase


[Parameter AddRewardProgram.decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddRewardProgram.sol#L67) is not in mixedCase


[Parameter MotionSettings.setMotionDuration(uint256)._motionDuration](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/MotionSettings.sol#L72) is not in mixedCase


[Parameter MotionSettings.setObjectionsThreshold(uint256)._objectionsThreshold](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/MotionSettings.sol#L77) is not in mixedCase


[Parameter MotionSettings.setMotionsCountLimit(uint256)._motionsCountLimit](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/MotionSettings.sol#L85) is not in mixedCase


[Parameter RemoveAllowedRecipient.createEVMScript(address,bytes)._creator](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveAllowedRecipient.sol#L43) is not in mixedCase


[Parameter RemoveAllowedRecipient.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveAllowedRecipient.sol#L43) is not in mixedCase


[Parameter RemoveAllowedRecipient.decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveAllowedRecipient.sol#L67) is not in mixedCase


[Parameter EVMScriptFactoriesRegistry.addEVMScriptFactory(address,bytes)._evmScriptFactory](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactoriesRegistry.sol#L52) is not in
mixedCase


[Parameter EVMScriptFactoriesRegistry.addEVMScriptFactory(address,bytes)._permissions](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactoriesRegistry.sol#L52) is not in mixedCase


[Parameter EVMScriptFactoriesRegistry.removeEVMScriptFactory(address)._evmScriptFactory](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactoriesRegistry.sol#L68) is not in mixedCase


[Parameter EVMScriptFactoriesRegistry.isEVMScriptFactory(address)._maybeEVMScriptFactory](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactoriesRegistry.sol#L93) is not in

mixedCase


[Parameter EVMScriptCreator.createEVMScript(address,bytes4,bytes)._to](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L15) is not in mixedCase


[Parameter EVMScriptCreator.createEVMScript(address,bytes4,bytes)._methodId](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L16) is not in mixedCase


[Parameter EVMScriptCreator.createEVMScript(address,bytes4,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L17) is not in mixedCase


[Parameter EVMScriptCreator.createEVMScript(address,bytes4,bytes[])._to](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L31) is not in mixedCase


[Parameter EVMScriptCreator.createEVMScript(address,bytes4,bytes[])._methodId](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L32) is not in mixedCase


[Parameter EVMScriptCreator.createEVMScript(address,bytes4,bytes[])._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L33) is not in mixedCase


[Parameter EVMScriptCreator.createEVMScript(address,bytes4[],bytes[])._to](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L51) is not in mixedCase



20


[Parameter EVMScriptCreator.createEVMScript(address,bytes4[],bytes[])._methodIds](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L52) is not in mixedCase


[Parameter EVMScriptCreator.createEVMScript(address,bytes4[],bytes[])._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L53) is not in mixedCase


[Parameter EVMScriptCreator.createEVMScript(address[],bytes4[],bytes[])._to](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L73) is not in mixedCase


[Parameter EVMScriptCreator.createEVMScript(address[],bytes4[],bytes[])._methodIds](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L74) is not in mixedCase


[Parameter EVMScriptCreator.createEVMScript(address[],bytes4[],bytes[])._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L75) is not in mixedCase


[Parameter IncreaseNodeOperatorStakingLimit.createEVMScript(address,bytes)._creator](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L70) is not in mixedCase


[Parameter IncreaseNodeOperatorStakingLimit.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L70) is not in
mixedCase


[Parameter IncreaseNodeOperatorStakingLimit.decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L91) is not in
mixedCase


[Parameter AllowedRecipientsRegistry.addRecipient(address,string)._recipient](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/AllowedRecipientsRegistry.sol#L93) is not in mixedCase


[Parameter AllowedRecipientsRegistry.addRecipient(address,string)._title](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/AllowedRecipientsRegistry.sol#L93) is not in mixedCase


[Parameter AllowedRecipientsRegistry.removeRecipient(address)._recipient](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/AllowedRecipientsRegistry.sol#L111) is not in mixedCase


[Parameter AllowedRecipientsRegistry.isRecipientAllowed(address)._address](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/AllowedRecipientsRegistry.sol#L130) is not in mixedCase


[Parameter RemoveRewardProgram.createEVMScript(address,bytes)._creator](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveRewardProgram.sol#L43) is not in mixedCase


[Parameter RemoveRewardProgram.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveRewardProgram.sol#L43) is not in mixedCase


[Parameter RemoveRewardProgram.decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveRewardProgram.sol#L65) is not in mixedCase


[Parameter RewardProgramsRegistry.addRewardProgram(address,string)._rewardProgram](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol#L69) is not in mixedCase


[Parameter RewardProgramsRegistry.addRewardProgram(address,string)._title](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol#L69) is not in mixedCase


[Parameter RewardProgramsRegistry.removeRewardProgram(address)._rewardProgram](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol#L83) is not in mixedCase


[Parameter RewardProgramsRegistry.isRewardProgram(address)._maybeRewardProgram](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol#L102) is not in mixedCase


[Parameter BytesUtils.uint32At(bytes,uint256)._data](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L26) is not in mixedCase


[Parameter BytesUtils.uint32At(bytes,uint256)._location](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L26) is not in mixedCase


[Parameter EVMScriptPermissions.canExecuteEVMScript(bytes,bytes)._permissions](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptPermissions.sol#L40) is not in mixedCase


[Parameter EVMScriptPermissions.canExecuteEVMScript(bytes,bytes)._evmScript](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptPermissions.sol#L40) is not in mixedCase


[Parameter EVMScriptPermissions.isValidPermissions(bytes)._permissions](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptPermissions.sol#L61) is not in mixedCase


[Parameter TopUpLegoProgram.createEVMScript(address,bytes)._creator](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpLegoProgram.sol#L53) is not in mixedCase


[Parameter TopUpLegoProgram.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpLegoProgram.sol#L53) is not in mixedCase



21


[Parameter TopUpLegoProgram.decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpLegoProgram.sol#L88) is not in mixedCase


[Parameter EasyTrack.createMotion(address,bytes)._evmScriptFactory](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L133) is not in mixedCase


[Parameter EasyTrack.createMotion(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L133) is not in mixedCase


[Parameter EasyTrack.enactMotion(uint256,bytes)._motionId](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L169) is not in mixedCase


[Parameter EasyTrack.enactMotion(uint256,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L169) is not in mixedCase


[Parameter EasyTrack.objectToMotion(uint256)._motionId](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L191) is not in mixedCase


[Parameter EasyTrack.cancelMotion(uint256)._motionId](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L223) is not in mixedCase


[Parameter EasyTrack.cancelMotions(uint256[])._motionIds](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L232) is not in mixedCase


[Parameter EasyTrack.setEVMScriptExecutor(address)._evmScriptExecutor](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L254) is not in mixedCase


[Parameter EasyTrack.canObjectToMotion(uint256,address)._motionId](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L276) is not in mixedCase


[Parameter EasyTrack.canObjectToMotion(uint256,address)._objector](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L276) is not in mixedCase


[Parameter EasyTrack.getMotion(uint256)._motionId](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L289) is not in mixedCase


[Parameter TopUpAllowedRecipients.createEVMScript(address,bytes)._creator](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L73) is not in mixedCase


[Parameter TopUpAllowedRecipients.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L73) is not in mixedCase


[Parameter TopUpAllowedRecipients.decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L113) is not in mixedCase


[Parameter TopUpRewardPrograms.createEVMScript(address,bytes)._creator](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L60) is not in mixedCase


[Parameter TopUpRewardPrograms.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L60) is not in mixedCase


[Parameter TopUpRewardPrograms.decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L95) is not in mixedCase

### Informational/High/pragma


Different versions of Solidity is used:


Version used: ['^0.8.0', '^0.8.4']
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IBokkyPooBahsDateTimeContract.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddAllowedRecipient.sol#L4)</u>

<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IEVMScriptExecutor.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/AddRewardProgram.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/MotionSettings.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveAllowedRecipient.sol#L4)</u>

<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactoriesRegistry.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptCreator.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/TrustedCaller.sol#L4)</u>



22


<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/IncreaseNodeOperatorStakingLimit.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/AllowedRecipientsRegistry.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/RemoveRewardProgram.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/EVMScriptPermissions.sol#L4)</u>

<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IEVMScriptFactory.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpLegoProgram.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L4)</u>
<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L4)</u>

<u>[^0.8.4](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IFinance.sol#L4)</u>

### Informational/High/solc-version


solc-mit.11564f7 is not recommended for deployment

### Informational/Medium/costly-loop


<u>[EasyTrack._deleteMotion(uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L300-L312)</u> has costly operations inside a loop:


<u><mark>[motions.pop()](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L310)</mark></u>


<u>[EasyTrack._deleteMotion(uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L300-L312)</u> has costly operations inside a loop:


<u><mark>[delete motionIndicesByMotionId[_motionId]](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L311)</mark></u>

### Informational/Medium/similar-names


[Variable RewardProgramsRegistry.removeRewardProgram(address)._rewardProgram](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol#L83) is too similar to
<u>[RewardProgramsRegistry.rewardPrograms](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol#L35)</u>


[Variable RewardProgramsRegistry.addRewardProgram(address,string)._rewardProgram](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol#L69) is too similar to
<u>[RewardProgramsRegistry.rewardPrograms](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/RewardProgramsRegistry.sol#L35)</u>


[Variable TopUpAllowedRecipients._decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L145) is too similar to
<u>[TopUpAllowedRecipients.createEVMScript(address,bytes).evmScriptsCalldata](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L87)</u>


[Variable IEVMScriptFactory.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IEVMScriptFactory.sol#L9) is too similar to
<u>[TopUpAllowedRecipients.createEVMScript(address,bytes).evmScriptsCalldata](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L87)</u>


[Variable TopUpAllowedRecipients.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L73) is too similar to
<u>[TopUpAllowedRecipients.createEVMScript(address,bytes).evmScriptsCalldata](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L87)</u>


[Variable TopUpAllowedRecipients.decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L113) is too similar to
<u>[TopUpAllowedRecipients.createEVMScript(address,bytes).evmScriptsCalldata](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L87)</u>


[Variable TopUpRewardPrograms.decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L95) is too similar to

<u>[TopUpRewardPrograms.createEVMScript(address,bytes).evmScriptsCalldata](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L72)</u>



23


[Variable IEVMScriptFactory.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/interfaces/IEVMScriptFactory.sol#L9) is too similar to
<u>[TopUpRewardPrograms.createEVMScript(address,bytes).evmScriptsCalldata](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L72)</u>


[Variable TopUpRewardPrograms.createEVMScript(address,bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L60) is too similar to

<u>[TopUpRewardPrograms.createEVMScript(address,bytes).evmScriptsCalldata](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L72)</u>


[Variable TopUpRewardPrograms._decodeEVMScriptCallData(bytes)._evmScriptCallData](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L122) is too similar to
<u>[TopUpRewardPrograms.createEVMScript(address,bytes).evmScriptsCalldata](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L72)</u>

### Informational/Medium/too-many-digits


<u>[BytesUtils.addressAt(bytes,uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L16-L24)</u> uses literals with too many digits:


<u><mark>[result = word & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 >> 96](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L19-L22)</mark></u>


<u>[BytesUtils.uint32At(bytes,uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/libraries/BytesUtils.sol#L26-L35)</u> uses literals with too many digits:


<u>result = word &</u>
<u>0xffffffff00000000000000000000000000000000000000000000000000000000 >> 224</u>

### Low/Medium/missing-zero-check


<u>[TopUpLegoProgram.constructor(address,IFinance,address)._legoProgram](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpLegoProgram.sol#L38)</u> lacks a zero-check on :


<u><mark>[legoProgram = _legoProgram](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpLegoProgram.sol#L41)</mark></u>


<u>[TopUpAllowedRecipients.constructor(address,address,address,address,address)._token](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L54)</u> lacks a zero-check on :


<u><mark>[token = _token](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpAllowedRecipients.sol#L58)</mark></u>


<u>[TopUpRewardPrograms.constructor(address,address,address,address)._rewardToken](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L44)</u> lacks a zero-check on :


<u>[rewardToken = _rewardToken](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactories/TopUpRewardPrograms.sol#L47)</u>

### Low/Medium/reentrancy-events


[Reentrancy in EasyTrack.createMotion(address,bytes):
External calls:](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L133-L163)


<u>[evmScript = _createEVMScript(_evmScriptFactory,msg.sender,_evmScriptCallData)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L152-L153)</u>
<u>[_evmScript = IEVMScriptFactory(_evmScriptFactory).createEVMScript(_creator,_evmScriptCallData)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptFactoriesRegistry.sol#L110-L113)</u> Event
emitted after the call(s):
<u>[MotionCreated(_newMotionId,msg.sender,_evmScriptFactory,_evmScriptCallData,evmScript)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L156-L162)</u>


[Reentrancy in EVMScriptExecutor.executeEVMScript(bytes):
External calls:](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L72-L93)


<u>[(success,output) = callsScript.delegatecall(execScriptCallData)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L82)</u> Event emitted after the call(s):

<u>[ScriptExecuted(msg.sender,_evmScript)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EVMScriptExecutor.sol#L91)</u>

### Low/Medium/timestamp


<u>[LimitsChecker.isUnderSpendableBalance(uint256,uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L111-L121)</u> uses timestamp for comparisons
Dangerous
comparisons:



24


<u><mark>[block.timestamp + _motionDuration >= currentPeriodEndTimestamp](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L116)</mark></u>


<u>[LimitsChecker.updateSpentAmount(uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L125-L161)</u> uses timestamp for comparisons
Dangerous comparisons:


<u><mark>[block.timestamp >= currentPeriodEndTimestampLocal](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L132)</mark></u>


<u>[EasyTrack.enactMotion(uint256,bytes)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L169-L187)</u> uses timestamp for comparisons
Dangerous comparisons:


<u><mark>[require(bool,string)(motion.startDate + motion.duration <= block.timestamp,ERROR_MOTION_NOT_PASSED)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L174)</mark></u>

### Medium/Medium/divide-before-multiply


<u>[LimitsChecker._getFirstMonthInPeriodFromMonth(uint256,uint256)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L288-L301)</u> performs a multiplication on the result of a
division:


<u>[periodNumber = (_month - 1) / _periodDurationMonths](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L297)</u>

<u>[_firstMonthInPeriod = periodNumber * _periodDurationMonths + 1](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/LimitsChecker.sol#L299)</u>

### Medium/Medium/unused-return


<u>[EasyTrack.enactMotion(uint256,bytes)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L169-L187)</u> [ignores return value by evmScriptExecutor.executeEVMScript(evmScript)](https://github.com/lidofinance/easy-track/blob/22c955540e6b9fb5cb46b2ea40bebf367d38eb24/contracts/EasyTrack.sol#L186)



25


## 8. Appendix C. Tests

### Tests result

```
 171 passed, 1 skipped, 24 warnings in 285.42s

```

tests/test_vote_for_reward_programs.py::test_vote_for_reward_programs SKIPPED
BrownieEnvironmentWarning: 'Agent' defines a 'balance' function, 'Agent.balance' is available as
Agent.wei_balance

### Tests coverage


Function Coverage


EVMScriptFactoriesRegistry._getEVMScriptFactoryIndex 100.0%


EVMScriptFactoriesRegistry.addEVMScriptFactory 100.0%


EVMScriptFactoriesRegistry.removeEVMScriptFactory 100.0%


EVMScriptFactoriesRegistry._createEVMScript 100.0%


EasyTrack._deleteMotion 100.0%


EasyTrack._getMotion 100.0%


EasyTrack.cancelMotion 100.0%


EasyTrack.cancelMotions 100.0%


EasyTrack.enactMotion 100.0%


EasyTrack.objectToMotion 100.0%


EVMScriptFactoriesRegistry.addEVMScriptFactory 75.0%


MotionSettings._setMotionsCountLimit 75.0%


EVMScriptFactoriesRegistry._getEVMScriptFactoryIndex 0.0%


EVMScriptFactoriesRegistry.removeEVMScriptFactory 0.0%


MotionSettings._setMotionDuration 0.0%


MotionSettings._setObjectionsThreshold 0.0%



26


Function Coverage


MotionSettings._setMotionDuration 100.0%


MotionSettings._setMotionsCountLimit 100.0%


MotionSettings._setObjectionsThreshold 100.0%


RewardProgramsRegistry._getRewardProgramIndex 100.0%


RewardProgramsRegistry.addRewardProgram 100.0%


RewardProgramsRegistry.removeRewardProgram 100.0%



27


