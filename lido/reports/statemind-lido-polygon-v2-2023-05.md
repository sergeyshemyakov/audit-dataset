# **Lido on Polygon v2**

### **20-03-2023 - 17-05-2023**


## **Table of contents**

**3**
### **1. Project Brief**


**4**
### **2. Finding Severity breakdown**


**5**
### **3. Summary of findings**


**5**
### **4. Conclusion**


**7**
### **5. Findings report**



**High**


**Medium**



**Incorrect minimum calculation** **7**


**Broken delegated flag** **8**


**Excessive return data** **8**


**Insufficient input validation** **9**


**Wrong calculation of the minAmount variable** **9**


**Incorrect delegate allocation** **10**


**Informational**



**Optimize mint function** **10**


**Bad comments** **11**


**Differences in naming of Matic** **11**


**Zero-valued activeValidators during requestWithdraw** **12**


**Excessive memory usage** **13**


**Gas optimization via trimming memory arrays** **13**


**Redundant SLOADs** **14**


**Excessive SLOAD** **15**


**Variable mismatching** **15**


**Code duplication for a minimum of two values** **15**


**Zero check** **16**


**Extra calculations** **16**


**Storage clearing** **16**


**Wrong return value** **16**


**Gas optimization** **17**


**Code duplication** **17**


**The minAmount variable can be bigger than the actual amount** **18**


**Unclear naming** **18**


**Better naming of global variables** **18**


**Redundant inheritance** **19**



**20**
### **6. Appendix A. Linter**


**22**
### **7. Appendix B. Slither**


**27**
### **8. Appendix C. Tests**


## **1. Project Brief**

**Title** **Description**



**Client**


**Project name**


**Timeline**


**Initial commit**


**Final commit**

### **Short Overview** **Overview**



**Lido**


**Lido on Polygon v2**


**20-03-2023 - 17-05-2023**


**da2e7ee19ab8552ed278f9e3a3a25be57b8068cc**


**eb197c6c189a07c1f30b72206ccb41ae02b639fc**



**The LIDO contracts on the Polygon blockchain are for liquid staking. Because the Polygon's consensus layer works in the**


**Ethereum network, the central LIDO contracts are located in it too.**


**Users can stake their ERC20 Matic tokens in the Ethereum network to receive stMatic tokens.**

### **Project Scope**


**The audit covered the following files:**


**<u>[StMATIC.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/StMATIC.sol)</u>** **<u>[NodeOperatorRegistry.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/NodeOperatorRegistry.sol)</u>** **<u>[PoLidoNFT.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/PoLidoNFT.sol)</u>**


**<u>[RateProvider.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/state-transfer/RateProvider.sol)</u>** **<u>[FxStateRootTunnel.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/state-transfer/FxStateRootTunnel.sol)</u>** **<u>[FxStateChildTunnel.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/state-transfer/FxStateChildTunnel.sol)</u>**


**<u>[FxBaseRootTunnel.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/tunnel/FxBaseRootTunnel.sol)</u>** **<u>[FxBaseChildTunnel.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/tunnel/FxBaseChildTunnel.sol)</u>** **<u>[ExitPayloadReader.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/lib/ExitPayloadReader.sol)</u>**


**<u>[Merkle.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/lib/Merkle.sol)</u>** **<u>[MerklePatriciaProof.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/lib/MerklePatriciaProof.sol)</u>** **<u>[RLPReader.sol](https://github.com/lidofinance/polygon-contracts/tree/eb197c6c189a07c1f30b72206ccb41ae02b639fc/contracts/lib/RLPReader.sol)</u>**



**3**


## **2. Finding Severity breakdown**

**All vulnerabilities discovered during the audit are classified based on their potential severity and have the following**


**classification:**


**Severity** **Description**



**Critical**


**High**


**Medium**


**Informational**



**Bugs leading to assets theft, fund access locking, or any other loss of funds to be transferred**

**to any party.**


**Bugs that can trigger a contract failure. Further recovery is possible only by manual**


**modification of the contract state or replacement.**


**Bugs that can break the intended contract logic or expose it to DoS attacks, but do not cause**


**direct loss of funds.**


**Bugs that do not have a significant immediate impact and could be easily fixed.**



**Based on the feedback received from the Customer regarding the list of findings discovered by the Contractor, they are**


**assigned the following statuses:**


**Status** **Description**



**Fixed**


**Acknowledged**



**Recommended fixes have been made to the project code and no longer affect its security.**


**The Customer is aware of the finding. Recommendations for the finding are planned to be**


**resolved in the future.**



**4**


## **3. Summary of findings**

**Severity** **# of Findings**



**Critical**


**High**


**Medium**


**Informational**


**Total**



**0 (0 fixed, 0 acknowledged)**


**1 (1 fixed, 0 acknowledged)**


**5 (5 fixed, 0 acknowledged)**


**21 (19 fixed, 2 acknowledged)**


**27 (25 fixed, 2 acknowledged)**


## **4. Conclusion**

### **Deployment**

**File name** **Contract deployed on mainnet**



**PoLidoNFT (Proxy)**


**PoLidoNFT (Implementation)**


**StMATIC (Proxy)**


**StMATIC (Implementation)**


**NodeOperatorRegistry (Proxy)**


**NodeOperatorRegistry (Implementation)**


**FxStateRootTunnel**


**FxStateChildTunnel**



**<u>[0x60a91E2B7A1568f0848f3D43353C453730082E46](https://etherscan.io/address/0x60a91E2B7A1568f0848f3D43353C453730082E46)</u>**


**<u>[0x41912d95d040ecc7d715e5115173d37e4e7cb24e](https://etherscan.io/address/0x41912d95d040ecc7d715e5115173d37e4e7cb24e)</u>**


**<u>[0x9ee91F9f426fA633d227f7a9b000E28b9dfd8599](https://etherscan.io/address/0x9ee91F9f426fA633d227f7a9b000E28b9dfd8599)</u>**


**<u>[0x6c25aebd494a9984a3d7c8cf395c8713e0c74d98](https://etherscan.io/address/0x6c25aebd494a9984a3d7c8cf395c8713e0c74d98)</u>**


**<u>[0x216B8b78e0632138dc38907dd089aAB601ED6EDC](https://etherscan.io/address/0x216B8b78e0632138dc38907dd089aAB601ED6EDC)</u>**


**<u>[0xdafa0332e904d5d1f2f1cdc2a3cad636a120f72d](https://etherscan.io/address/0xdafa0332e904d5d1f2f1cdc2a3cad636a120f72d)</u>**


**<u>[0xc7dd5c30DcA04f487c9ede0c5AC580c91587fc66](https://etherscan.io/address/0xc7dd5c30DcA04f487c9ede0c5AC580c91587fc66)</u>**


**<u>[0x0833f5bD45803E05ef54E119a77E463cE6b1a963](https://polygonscan.com/address/0x0833f5bD45803E05ef54E119a77E463cE6b1a963)</u>**



**5**


**File name** **Contract deployed on mainnet**



**RateProvider**



**<u>[0xdEd6C522d803E35f65318a9a4d7333a22d582199](https://polygonscan.com/address/0xdEd6C522d803E35f65318a9a4d7333a22d582199)</u>**



**6**


## **5. Findings report**

#### **HIGH-01 Incorrect minimum calculation Fixed at 24a0e6** **Description**

The **NodeOperatorRegistry** contract has several places, where the minimum value **minAmount** might be calculated wrong.

If an input **array** has **0** value with an **index** where **index < array.length - 1**, then the algorithm essentially would return a

minimum of **array[index + 1:array.length]** .


if (minAmount > amount || minAmount == 0) {

minAmount = amount;

}


E.g. **[20, 33, 0, 100, 51]** -> **51**

1. **<u>[_getValidatorsDelegationInfos](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L457)</u>**

2. **<u>[_getValidatorsRequestWithdraw](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L668)</u>**

3. **<u>[getProtocolStats](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L940)</u>**

Those functions are part of the main protocol flow (deposits & withdrawals) and could lead to significant calculation errors.

#### **Recommendation**


We recommend setting **minAmount = type(uint256).max** before the loop and checking if each value is less than

**minAmount** .



**7**


#### **MEDIUM-01 Broken delegated flag Fixed at e47dd3** **Description**

[if function we check if system balanced or not code](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L597) but in other function we calculate it's as


uint256 distanceThresholdPercents = DISTANCE_THRESHOLD_PERCENTS;

bool isTheSystemBalanced = distanceThreshold <=

distanceThresholdPercents;


In result in some configurations **getValidatorsRebalanceAmount** and **getValidatorsDelegationAmount** would recognize both

Balanced and Not balanced. Example:


number = [1, 2, 3]

totalStaked = [120, 100, 113]


As an example of rebalance when it's not needed


number = [1, 2, 3, 4]
totalStaked = [12, 10, 10, 10]


rebalance target would be 10 and we withdraw from 1 operator 2 matic when system is balanced.

#### **Recommendation**


We recommend changing this require to


require(

distanceThreshold > distanceThresholdPercents && totalStaked > 0,
"The system is balanced"
);

#### **MEDIUM-02 Excessive return data Fixed at eee9d6** **Description**


**<u>[NodeOperatorRegistry::_getValidatorsRequestWithdraw](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L635)</u>** should return only non **Inactive** validators. At the same time, there

[is no check for status value](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L655) during a loop combining return data

#### **Recommendation**


We recommend skipping inactive validators during the loop:


(validatorStatus, validator) = _getOperatorStatusAndValidator(validatorId);


if (validatorStatus == NodeOperatorRegistryStatus.INACTIVE)

continue;



**8**


#### **MEDIUM-03 Insufficient input validation Fixed at 534556** **Description**

Validator could brake contract logic by passing his own address to the **NodeOperatorRegistry** 's **<u>[setRewardAddress](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L239)</u>** function.

#### **Recommendation**


We recommend adding a new input check:


require(_newRewardAddress != msg.sender, "Invalid reward address");


Or changing the order of mapping modifications:


delete validatorRewardAddressToId[msg.sender]; // move up
validatorIdToRewardAddress[validatorId] = _newRewardAddress;

validatorRewardAddressToId[_newRewardAddress] = validatorId;

#### **MEDIUM-04 Wrong calculation of the minAmount variable Fixed at 5efe1d** **Description**


In the contract **<u>[NodeOperatorRegistry](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol)</u>** in the function **<u>[_getValidatorsRequestWithdraw](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L650)</u>** <u>, the contract sometimes</u>

miscalculates the variable **minAmount** .

[The problem is in the if-clauses here. For example, in case there are](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L689) **[0, 1000]** amounts of validators, the return parameters

**minAmount** and maxAmount will be equal to **1000** . But the problem with this wrong calculation occurs in the

**<u>[getValidatorsRequestWithdraw](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L710)</u>** function in cases when **totalDelegated != 0** [. There are two possible scenarios: return here](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L777)

and at the end of the function.
In the first scenario, the contract will count that the system is balanced when it is not, and the first

**totalValidatorToWithdrawFrom** validators have at least **min(_withdrawAmount, totalDelegated) /**

**totalValidatorToWithdrawFrom** amounts. In the case above, when validators' amounts are **[0, 1000]** and a user wants to

withdraw the amount in the StMatic token equivalent to **100** Matic tokens, the contract will assume that the first validator will

have at least **100** Matic tokens, which is wrong. This wrong calculation will lead to an error in the **StMATIC** contract in the

function **<u>[requestWithdraw](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L191)</u>** <u>. The contract will</u> <u>[call](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L242)</u> the **<u>[_requestWithdrawBalanced](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L299)</u>** function because it assumes the system is

[balanced. This assumption will lead to a revert of a transaction (calling](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L375) in the **validatorShare** contract the function

**sellVoucher_new** ) because the contract will ask a validator to withdraw tokens that it doesn't have.

In the second scenario, there will be no significant errors in the following calculations and actions because of this wrong

value.

#### **Recommendation**


In the contract **<u>[NodeOperatorRegistry](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol)</u>** in the function **<u>[_getValidatorsRequestWithdraw](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L650)</u>** <u>, in</u> <u>[if-clause](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L689)</u> remove condition **&&**

**amount != 0** . In order not to break if-statement at <u>[Lines 773 - 776, because there could be division by zero, it is](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L773)</u>

recommended to change the order of conditions or during division check if **minAmount** is zero.



**9**


#### **MEDIUM-05 Incorrect delegate allocation Fixed at 2f2196** **Description**

In the function <u>[delegate](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L400)</u> the condition **if (totalRatio == 0)** is used to check that the system is in a balanced state. However,

this is an incorrect check and there may be cases where the system is unbalanced but tokens will be delegated as the
system is balanced. Here is an example of such a case.


distanceThresholdPercents = 120

stakePerOperator = [1000, 1000, 1000, 1300]
totalDelegated = 1000 + 1000 + 1000 + 1300 = 4300
isTheSystemBalanced = False

amountToDelegate = 100
rebalanceTarget = (4300 + 100) / 4 = 1100

operatorRatioToDelegate = [0, 0, 0, 0]
totalRatio = 0

#### **Recommendation**


We recommend adding variable **isTheSystemBalanced** to return for function <u>[getValidatorsDelegationAmount](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L496)</u> and use it in

**delegate** .

#### **Client's comments**


It’s a known issue and is included in a fix - https://github.com/lidofinance/polygon
<u>contracts/blob/main/audits/v2/Shardlabs/LoP-v2-delegation.pdf</u>

#### **INFORMATIONAL-01 Optimize mint function Fixed at dd232f** **Description**


In this <u>[function](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/PoLidoNFT.sol#L63)</u> variable **currentIndex** is created. But it possible to only change **tokenIdIndex** once.

UPDATE: This version is better readable, but previous implementation was consuming less gas. If gas usage is important, it
is better to leave previous version.

#### **Recommendation**


We recommend rewriting **mint** to


function mint(address _to) external override isLido returns (uint256) {
_mint(_to, ++tokenIdIndex);
return tokenIdIndex;

}



**10**


#### **INFORMATIONAL-02 Bad comments Fixed at c868eb** **Description**

<u>[1](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L633)</u> minAmount the distance between the min and max amount staked in a validator
<u>[2](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L634)</u> maxAmount the distance between the min and max amount staked in a validator
Same comments for different varibales.

#### **Recommendation**


We recommend changing it:
1 - minimum amount staked in a validator
2 - maximum amount staked in a validator

#### **INFORMATIONAL-03 Differences in naming of Matic Fixed at b33f19** **Description**


<u>[there](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/state-transfer/FxStateChildTunnel.sol#L33)</u> is two variables **stMATIC, MATIC**, but in <u>[RateProvider.sol](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/state-transfer/RateProvider.sol#L19)</u> they named **uint256 stMatic, uint256 matic**

#### **Recommendation**


We recommend to unify those variables ( better with second variant )



**11**


#### **INFORMATIONAL-04 Zero-valued activeValidators during requestWithdraw Fixed at b3c4b6** **Description**

The **<u>[getValidatorsRequestWithdraw](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L710)</u>** function gets a list of all active validators via the internal

**<u>[_getValidatorsRequestWithdraw](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L650)</u>** call. **_getValidatorsRequestWithdraw** iterates over all validators and skips invalid ones.

Since the list is not altered even if we skip during a **for** loop, we would have inside it a zero-valued **<u>[struct ValidatorData](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/interfaces/INodeOperatorRegistry.sol#L15)</u>** <u>.</u>

E.g.: [ **ACTIVE**, **INACTIVE**, **ACTIVE**, **ACTIVE** ] -> [{ **shareAddr**, **rewardAddr** }, { **0**, **0** }, { **shareAddr**, **rewardAddr** }, { **shareAddr**,

**rewardAddr** }]

Which, if stakes are balanced, ultimately would lead to reverting during **<u>[_requestWithdrawBalanced](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L299)</u>** in an attempt to call

zero-address ( **<u>[_calculateValidatorShares](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L1199)</u>** <u>).</u>


uint256 exchangeRatePrecision = _getExchangeRatePrecision(
validatorShare.validatorId() // <- will revert

);
uint256 rate = validatorShare.exchangeRate();


Furthermore, <u>the</u> **<u>length</u>** <u>[value would be incorrect, which affects](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L762)</u> **<u>balanced or unbalanced</u>** <u>calculations.</u>


(
validators,
stakePerOperator,

totalDelegated,
minAmount,

maxAmount
) = _getValidatorsRequestWithdraw();


...


uint256 length = validators.length; // <-- The length value is more than it has to be.

uint256 withdrawAmountPercentage = (_withdrawAmount * 100) /
totalDelegated;


totalValidatorToWithdrawFrom =
(((withdrawAmountPercentage + MIN_REQUEST_WITHDRAW_RANGE_PERCENTS) *

length) / 100) +
1;


totalValidatorToWithdrawFrom = min(totalValidatorToWithdrawFrom, length);


if (
(maxAmount * 100) / minAmount <= DISTANCE_THRESHOLD_PERCENTS &&
minAmount * totalValidatorToWithdrawFrom >= _withdrawAmount

) {
...

#### **Recommendation**


We recommend using a new counter variable to populate the **activeValidators** list as well as trimming it afterward.



**12**


#### **INFORMATIONAL-05 Excessive memory usage Fixed at 9b75be** **Description**

In the **<u>[getValidatorsDelegationAmount](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L521)</u>** function, **<u>[DISTANCE_THRESHOLD_PERCENTS](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L543)</u>** storage variable is saved into the

memory variable and used only one time.

The same optimization could be applied in the **<u>[getProtocolStats](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L934)</u>** and **<u>[getStats](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L980)</u>** functions with

**validatorIdToRewardAddress[validatorId]** variable.

#### **Recommendation**


We recommend using storage value if saving into memory is unnecessary.

#### **INFORMATIONAL-06 Gas optimization via trimming memory arrays Fixed at 613926** **Description**


If a return array has more allocated size than it uses, then we can reduce gas consumption by trimming such an array.

1. **<u>[listDelegatedNodeOperators::activeValidators](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L342)</u>**

2. **<u>[listWithdrawNodeOperators::withdrawValidators](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L375)</u>**

3. **<u>[_getValidatorsDelegationInfos::validators and _getValidatorsDelegationInfos::stakePerOperator](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L410)</u>**

UPDATE: Trimming could be optimized further by removing redundant operations. New length's value could be set as

**realLength** value. Also arrays **<u>[bigNodeOperatorIds](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L798)</u>** and **<u>[smallNodeOperatorIds](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L799)</u>** should be trimmed.


if (realLength < fullLength) {
assembly {

mstore(array, realLength)
}
}

#### **Recommendation**


We recommend using the same trimming technique as **<u>[Lido on Ethereum](https://github.com/lidofinance/lido-dao/blob/ac06171909b752124069671e9676507c1f733a72/contracts/0.8.9/StakingRouter.sol#L1032)</u>** <u>.</u>


if (realLength < fullLength) {
uint256 trim = fullLength - realLength;
assembly {

mstore(array, sub(mload(array), trim))
}

}



**13**


#### **INFORMATIONAL-07 Redundant SLOADs Fixed at 5b4747** **Description**

The internal **<u>[_removeApproval](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/PoLidoNFT.sol#L234)</u>** function reads **<u>[_tokenApprovals](https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/blob/47b6bf69e61b47fd1a483db186fa71305f6855b6/contracts/token/ERC721/ERC721Upgradeable.sol#L37)</u>** mapping to get an approved address using **<u>[getApproved](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/PoLidoNFT.sol#L236)</u>** <u>.</u>

At the same time, every **_removeApproval** is called inside an if statement **getApproved(_tokenId) != address(0)** . Essentially,

if **getApproved(_tokenId) != address(0)** then we would make two **SLOAD** operations consecutively for the same slot.


if (getApproved(tokenId) != address(0)) {

_removeApproval(tokenId);
}


function _removeApproval(uint256 _tokenId) internal {

uint256[] storage approvedTokens = address2Approved[
getApproved(_tokenId)

];


1. **<u>[approve](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/PoLidoNFT.sol#L87)</u>**

2. **<u>[_beforeTokenTransfer::Burning](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/PoLidoNFT.sol#L146)</u>**

3. **<u>[_beforeTokenTransfer::Transferring](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/PoLidoNFT.sol#L152)</u>**

The same approach could be used to optimize **_getOperatorStatusAndValidator(uint256 _validatorId)** with **SLOAD** of

**validatorIdToRewardAddress[_validatorId]** .

1. <u>[removeInvalidNodeOperator](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L173)</u>

2. <u>[listDelegatedNodeOperators](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L342)</u>
3. <u>[listWithdrawNodeOperators](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L375)</u>
4. <u>[_getValidatorsDelegationInfos](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L410)</u>

5. <u>[_getValidatorsRequestWithdraw](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L635)</u>
6. <u>[getNodeOperator](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L807)</u>

UPDATE:
The <u>[getNodeOperator](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L821)</u> function reads the storage variable **validatorIdToRewardAddress[_validatorId]** twice.


(

NodeOperatorRegistryStatus operatorStatus,
IStakeManager.Validator memory validator

) = _getOperatorStatusAndValidator(
_validatorId,
validatorIdToRewardAddress[_validatorId] // <-- SLOAD

);
nodeOperator.validatorShare = validator.contractAddress;
nodeOperator.validatorId = _validatorId;

nodeOperator.rewardAddress = validatorIdToRewardAddress[_validatorId]; // <-- SLOAD
...

#### **Recommendation**


We recommend saving the result of the **getApproved** call to memory and passing it to the **_removeApproval** function.


address approvedAddress = getApproved(tokenId);

if (approvedAddress != address(0)) {
_removeApproval(tokenId, approvedAddress);

}



**14**


#### **INFORMATIONAL-08 Excessive SLOAD Fixed at c1f3f9** **Description**

The internal **<u>[_beforeTokenTransfer](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/PoLidoNFT.sol#L100)</u>** function saves **<u>ownerTokens[lastOwnerTokensIndex]</u>** <u>into the memory as</u>

**<u>lastOwnerTokenId</u>** <u>, but reads the same slot while saving</u> **ownerTokens[burnedTokenIndexInOwnerTokens]** .


uint256 lastOwnerTokenId = ownerTokens[lastOwnerTokensIndex];


token2Index[lastOwnerTokenId] = burnedTokenIndexInOwnerTokens;


ownerTokens[burnedTokenIndexInOwnerTokens] = ownerTokens[lastOwnerTokensIndex]; // same as lastOwnerTokenId

#### **Recommendation**


We recommend reusing the memory variable.


uint256 lastOwnerTokenId = ownerTokens[lastOwnerTokensIndex];


token2Index[lastOwnerTokenId] = burnedTokenIndexInOwnerTokens;


ownerTokens[burnedTokenIndexInOwnerTokens] = lastOwnerTokenId;

#### **INFORMATIONAL-09 Variable mismatching Fixed at a53eb9** **Description**


There is a couple of instances where an expression used 2 variables with the same value, but different name
**<u>[amountCanBeRequested = allowedAmountToRequestFromOperators[id];](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L343)</u>**


amount2WithdrawFromValidator = amountCanBeRequested > currentAmount2WithdrawInMatic
? currentAmount2WithdrawInMatic
: allowedAmountToRequestFromOperators[id];

#### **Recommendation**


We recommend using one variable to denote one value

#### **INFORMATIONAL-10 Code duplication for a minimum of two values Fixed at 29819e** **Description**


The protocol calculates a minimum of two values using a ternary operator, which could be replaced with a simple function
call.


totalValidatorToWithdrawFrom = totalValidatorToWithdrawFrom > length
? length
: totalValidatorToWithdrawFrom;


<u>[StMATIC.sol#L305](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L305)</u> <u>[StMATIC.sol#L348](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L348)</u>

<u>[NodeOperatorRegistry.sol#L751](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L751)</u> <u>[NodeOperatorRegistry.sol#L779](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L779)</u>

#### **Recommendation**


We recommend introducing a new internal **min(uint256, uint256)** function to improve code quality and readability.



**15**


#### **INFORMATIONAL-11 Zero check Fixed at a02118** **Description**

At <u>[Lines 610 - 614](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L610)</u> **operatorRatioToRebalance** is calculated, but if **operatorRatioToRebalance** is zero there is no sense in

calculations.

#### **Recommendation**


It is recommended to add zero check for **operatorRatioToRebalance** variable before calculation.

#### INFORMATIONAL-12 С alculation of an unnecessary variable Fixed at e06127 **Description**


At <u>[Lines 772 - 774](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L772)</u> **withdrawAmountPercentage** is recalculated, but then it is never used.

#### **Recommendation**


It is recommended to leave same value for **withdrawAmountPercentage** variable.

#### **INFORMATIONAL-13 Extra calculations Fixed at 203951** **Description**


At <u>[Lines 434 - 437](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L434)</u> in case of **tatolRatio** equals 0, variable **amountToDelegatePerOperator** is calculated every iteration, but it

can be calculated once.

#### **Recommendation**


It is recommended to calculate once variable **amountToDelegatePerOperator** before cycle if case of **totalRatio** equals zero.

#### **INFORMATIONAL-14 Storage clearing Fixed at 2e4571** **Description**


At <u>[Line 492](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L492)</u> **poLidoNFT** is burned, but **token2WithdrawRequests[_tokenId]** is still in storage.

#### **Recommendation**


It is recommended to clear storage after burning NFT and claiming tokens.

#### **INFORMATIONAL-15 Wrong return value Fixed at 1a5505** **Description**


In the contract **<u>[NodeOperatorRegistry](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol)</u>** in the function **<u>[getProtocolStats](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L934)</u>** in some cases there can be a wrong return value

**minAmount** . In case there are no validators return value **minAmount** will be equal to the **type(uint256).max** value.

#### **Recommendation**


It is recommended to handle this case properly.



**16**


#### **INFORMATIONAL-16 Gas optimization Fixed at 4fa8a3** **Description**

In this contracts there are some non-optimal work with global variables that leads to waste of gas:


**<u>[NodeOperatorRegistry](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol)</u>**

In the function **_removeOperator** on the <u>[L201](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L201)</u> and <u>[L204](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L204)</u> the global variable is read multiple times

In the function **listDelegatedNodeOperators** on the <u>[L353](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L353)</u> the global variable **validatorIds.length** is read multiple

times. Also, the global variable **validatorIds[i]** is read multiple times too

In the function **_getValidatorsDelegationInfos** on the <u>[L449](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L449)</u> the global variable **stMATIC** is read multiple times.

Also, the global variable **validatorIds[i]** is read multiple times too. The same in the function


**_getValidatorsRequestWithdraw**


**<u>[PoLidoNFT](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/PoLidoNFT.sol)</u>**

In the function **_beforeTokenTransfer** the global variable **ownerTokens[lastOwnerTokensIndex]** is read multiple

[times (here](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/PoLidoNFT.sol#L132) and <u>[here)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/PoLidoNFT.sol#L139)</u>

**<u>[StMATIC](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol)</u>**

In the functions **<u>[delegate](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L400)</u>** <u>,</u> **<u>[_claimTokensV2](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L483)</u>** <u>,</u> **<u>[_claimTokensV1](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L525)</u>** <u>,</u> **<u>[distributeRewards](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L564)</u>** <u>, and</u>

**<u>[claimTokensFromValidatorToContract](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L730)</u>** the global variable **token** is read multiple times

In the function **<u>[requestWithdraw](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L191)</u>** global variables **totalBuffered** and **reservedFunds** are read multiple times

UPDATE:
In this contracts there left some non-optimal work with global variables that leads to waste of gas:


**<u>[NodeOperatorRegistry](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol)</u>**

In the function **_getValidatorsDelegationInfos** on the <u>[L467](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L467)</u> the global variable **stMATIC** is read multiple times.

In the function **_getValidatorsRequestWithdraw** on the <u>[L680](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L680)</u> the global variable **stMATIC** is read multiple times.

Also, the global variable **validatorIds[i]** [is read multiple times too (L672](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L672) and <u>[L673).](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/NodeOperatorRegistry.sol#L673)</u>


**<u>[StMATIC](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol)</u>**

In the function **<u>[distributeRewards](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L560)</u>** the global variable **token** is <u>[read](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L602)</u> multiple times

In the function **<u>[delegate](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L395)</u>** the global variable **stakeManager** [is read (here](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L419) and <u>[here) twice](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L421)</u>

In the function **<u>[_createWithdrawRequest](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L691)</u>** the global variable **stakeManager** is <u>[read](https://github.com/lidofinance/polygon-contracts/blob/7a42b9b160ebb422621fb3d932a81122ccb9110b/contracts/StMATIC.sol#L699)</u> multiple times

#### **Recommendation**


It is recommended to use variables in the stack or in the memory to optimize the work with global variables.

#### **INFORMATIONAL-17 Code duplication Fixed at 7bcf10** **Description**


This contracts have parts in their's code that are similar and can be replaced with one helper function.


**<u>[NodeOperatorRegistry](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol)</u>**

The functions **<u>[listDelegatedNodeOperators](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L342)</u>** and **<u>[listWithdrawNodeOperators](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L375)</u>**

The functions **getNodeOperator** <u>[(this](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L807)</u> and <u>[this)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L827)</u>

#### **Recommendation**


It is recommended to add helper functions that will replace similar parts of codes. This will reduce code repeating.



**17**


#### **INFORMATIONAL-18 The minAmount variable can be bigger than the actual amount Fixed at 058edd** **Description**

In the contract **<u>[NodeOperatorRegistry](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol)</u>** in the function **_getValidatorsRequestWithdraw** on the <u>[L677](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L677)</u> there is a conversion of

the **minAmount** variable. This variable can be equal to **1** even the minimum amount is **0** . The problem is that this value is

passed to the **getValidatorsRequestWithdraw** [function and is used on the L757. On that line the contract checks if the](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L757)

contract **StMATIC** can withdraw **_withdrawAmount** amount of tokens from the first **totalValidatorToWithdrawFrom**

validators. The problem is that the contract may tell that **minAmount * totalValidatorToWithdrawFrom >=**

**_withdrawAmount**, but the contract won't be able to withdraw **_withdrawAmount** amount of tokens, because some validator

may have zero balance.

#### **Recommendation**


It is recommneded to remove the <u>[conversion](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L677)</u> of the **minAmount** variable in the **_getValidatorsRequestWithdraw** function

and use it on the <u>[L756](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L756)</u> for calculating **distanceThreshold** .

#### **INFORMATIONAL-19 Unclear naming Fixed at 733dc0** **Description**


There are several strange naming for variables

<u>[distanceThreshold](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L484)</u> actually not a threshold and can be confused with **distanceThresholdPercents**

<u>[operatorRatios](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L493)</u> actually not ratios and can be incorrectly treated as ratios.

<u>[totalValidatorToWithdrawFrom](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L689)</u> consider **totalValidatorsToWithdrawFrom**

<u>[nonInactiveValidators](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L647)</u> consider **activeValidators**

#### **Recommendation**


We recommend making clear naming for the described variables.

#### **INFORMATIONAL-20 Better naming of global variables Acknowledged** **Description**


<u>[1, 2, 3](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L40)</u>
All of that - global variables, not constants.
In third case variable each time cast to uint8, it's more expensive.

#### **Recommendation**


We recommend to rename variables to **distance_threshold_percents**, **max_withdraw_percentage_per_rebalance**,

**min_request_withdraw_range_percents** and setting <u>[3](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L47)</u> to uint256 instead of uint8. ( Little gas optimisation )



**18**


#### **INFORMATIONAL-21 Redundant inheritance Acknowledged** **Description**

The **PoLidoNFT** contract inherits **ERC721Upgradeable** and **ERC721PausableUpgradeable** while

**<u>[ERC721PausableUpgradeable](https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/blob/47b6bf69e61b47fd1a483db186fa71305f6855b6/contracts/token/ERC721/extensions/ERC721PausableUpgradeable.sol#L17)</u>** inherits **ERC721Upgradeable** .

#### **Recommendation**


We recommend removing **ERC721Upgradeable** inheritance from the **PoLidoNFT** contract.

#### **Client's comments**


As the contract is already deployed, and to not risk modifying the storage we decided to not fix this issue.



**19**


## **6. Appendix A. Linter**

#### **Error/ordering**

**<u>[interfaces/INodeOperatorRegistry.sol:252](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/interfaces/INodeOperatorRegistry.sol#L252)</u>** **- Function order is incorrect, event definition can not go after external**

**view function (line 232)**


**<u>[interfaces/IPoLidoNFT.sol#L31](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/interfaces/IPoLidoNFT.sol#L31)</u>** **- Function order is incorrect, external function can not go after external view function**


**(line 24)**


**<u>[interfaces/IStakeManager.sol:42](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/interfaces/IStakeManager.sol#L42)</u>** **- Function order is incorrect, external function can not go after external view**

**function (line 36)**


**<u>[interfaces/IStMATIC.sol:129](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/interfaces/IStMATIC.sol#L129)</u>** **- Function order is incorrect, external function can not go after external view function**

**(line 120)**


**<u>[interfaces/IValidatorShare.sol:22](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/interfaces/IValidatorShare.sol#L22)</u>** **- Function order is incorrect, external function can not go after external view**


**function (line 20)**


**<u>[NodeOperatorRegistry.sol:223](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#223)</u>** **- Function order is incorrect, external function can not go after private function (line**

**196)**

#### **Warning/no-global-import**


**<u>[interfaces/IStMATIC.sol:7](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/interfaces/IStMATIC.sol#L7)</u>** **- global import of path ./IValidatorShare.sol is not allowed. Specify names to import**

**individually or bind all exports of the module into a name (import "path" as Name)**


**<u>[interfaces/IStMATIC.sol:8](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/interfaces/IStMATIC.sol#L8)</u>** **- global import of path ./INodeOperatorRegistry.sol is not allowed. Specify names to**


**import individually or bind all exports of the module into a name (import "path" as Name)**


**[interfaces/IStMATIC.sol:9](https://github.com/lidofinance/polygon-**

**contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/interfaces/IStMATIC.sol#L9 - global**

**import of path ./IStakeManager.sol is not allowed. Specify names to import individually or bind all exports of the**

**module into a name (import "path" as Name)**


**[interfaces/IStMATIC.sol:10](https://github.com/lidofinance/polygon-**


**contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/interfaces/IStMATIC.sol#L10 - global**

**import of path ./IPoLidoNFT.sol is not allowed. Specify names to import individually or bind all exports of the module**

**into a name (import "path" as Name)**


**<u>[interfaces/IStMATIC.sol:11](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/interfaces/IStMATIC.sol#L11)</u>** **- global import of path ./IFxStateRootTunnel.sol is not allowed. Specify names to import**

**individually or bind all exports of the module into a name (import "path" as Name)**


**<u>[NodeOperatorRegistry.sol:8](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L8)</u>** **- global import of path ./interfaces/IValidatorShare.sol is not allowed. Specify names to**

**import individually or bind all exports of the module into a name (import "path" as Name)**


**[NodeOperatorRegistry.sol:9](https://github.com/lidofinance/polygon-**

**contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L9 - global**



**20**


**import of path ./interfaces/INodeOperatorRegistry.sol is not allowed. Specify names to import individually or bind all**

**exports of the module into a name (import "path" as Name)**


**[NodeOperatorRegistry.sol:10](https://github.com/lidofinance/polygon-**

**contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L10 -**

**global import of path ./interfaces/IStMATIC.sol is not allowed. Specify names to import individually or bind all**

**exports of the module into a name (import "path" as Name)**

#### **Error/function-max-lines**


**<u>[NodeOperatorRegistry.sol:90](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L90)</u>** **- Function body contains 41 lines but allowed no more than 40 lines**


**<u>[NodeOperatorRegistry.sol:410](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L410)</u>** **- Function body contains 74 lines but allowed no more than 40 lines**


**<u>[NodeOperatorRegistry.sol:496](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L496)</u>** **- Function body contains 57 lines but allowed no more than 40 lines**


**<u>[NodeOperatorRegistry.sol:566](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L566)</u>** **- Function body contains 60 lines but allowed no more than 40 lines**


**<u>[NodeOperatorRegistry.sol:635](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L635)</u>** **- Function body contains 42 lines but allowed no more than 40 lines**


**<u>[NodeOperatorRegistry.sol:690](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L690)</u>** **- Function body contains 111 lines but allowed no more than 40 lines**

#### **Error/code-complexity**


**<u>[NodeOperatorRegistry.sol:410](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L410)</u>** **- Function has cyclomatic complexity 6 but allowed no more than 5**


**<u>[NodeOperatorRegistry.sol:690](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L690)</u>** **- Function has cyclomatic complexity 6 but allowed no more than 5**


**<u>[NodeOperatorRegistry.sol:956](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L956)</u>** **- Function has cyclomatic complexity 6 but allowed no more than 5**



**21**


## **7. Appendix B. Slither**

#### **High/High/uninitialized-state**

**<u>[StMATIC.token2WithdrawRequest](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L77)</u>** **is never initialized. It is used in:
-** **<u>[StMATIC.claimTokens(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L467-L480)</u>** **-**


**<u>[StMATIC._claimTokensV1(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L525-L560)</u>** **-** **<u>[StMATIC.getMaticFromTokenId(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1139-L1158)</u>**

#### **Informational/High/unused-state**


**<u>[StMATIC.recovered](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L102)</u>** **is never used in** **<u>[StMATIC](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L20-L1217)</u>**

#### **Informational/Medium/similar-names**


**Variable** **<u>[NodeOperatorRegistry.getNodeOperatorStatus(uint256)._validatorId](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L849)</u>** **is too similar to**

**<u>[NodeOperatorRegistry.validatorIds](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L50)</u>**


**Variable** **<u>[NodeOperatorRegistry._getOperatorStatusAndValidator(uint256)._validatorId](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L862)</u>** **is too similar to**

**<u>[NodeOperatorRegistry.validatorIds](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L50)</u>**


**Variable**


**<u>[NodeOperatorRegistry.setMaxWithdrawPercentagePerRebalance(uint256)._newMaxWithdrawPercentagePerRebalance](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L296)</u>**

**is too similar to**

**<u>[NodeOperatorRegistry.setMaxWithdrawPercentagePerRebalance(uint256)._oldMaxWithdrawPercentagePerRebalance](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L302)</u>**


**Variable** **<u>[NodeOperatorRegistry.addNodeOperator(uint256,address)._validatorId](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L90)</u>** **is too similar to**

**<u>[NodeOperatorRegistry.validatorIds](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L50)</u>**


**Variable** **<u>[NodeOperatorRegistry.getNodeOperator(uint256)._validatorId](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L807)</u>** **is too similar to**

**<u>[NodeOperatorRegistry.validatorIds](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L50)</u>**


**Variable** **<u>[NodeOperatorRegistry.removeInvalidNodeOperator(uint256)._validatorId](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L173)</u>** **is too similar to**

**<u>[NodeOperatorRegistry.validatorIds](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L50)</u>**


**Variable** **<u>[NodeOperatorRegistry.removeNodeOperator(uint256)._validatorId](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L152)</u>** **is too similar to**

**<u>[NodeOperatorRegistry.validatorIds](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L50)</u>**


**Variable** **<u>[NodeOperatorRegistry._removeOperator(uint256,address,address)._validatorId](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L197)</u>** **is too similar to**

**<u>[NodeOperatorRegistry.validatorIds](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L50)</u>**

#### **Low/Medium/calls-loop**


**<u>[StMATIC._calculateValidatorShares(address,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1201-L1211)</u>** **has external calls inside a loop:** **<u>exchangeRatePrecision =</u>**

**<u>_getExchangeRatePrecision(validatorShare.validatorId())</u>**


**<u>[StMATIC._calculateValidatorShares(address,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1201-L1211)</u>** **has external calls inside a loop:** **<u>rate =</u>**

**<u>validatorShare.exchangeRate()</u>**



**22**


**<u>[StMATIC.getTotalStake(IValidatorShare)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L844-L851)</u>** **has external calls inside a loop:** **<u>[_validatorShare.getTotalStake(address(this))](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L850)</u>**


**<u>[StMATIC._createWithdrawRequest(address,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L697-L709)</u>** **has external calls inside a loop:**

**<u>stMaticWithdrawRequest.push(RequestWithdraw(0,IValidatorShare(_validatorShare).unbondNonces(address(this)),stake</u>**

**<u>Manager.epoch() + stakeManager.withdrawalDelay(),_validatorShare))</u>**


**<u>[StMATIC._getMaticFromRequestData(IStMATIC.RequestWithdraw)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1160-L1179)</u>** **has external calls inside a loop:** **<u>unbond =</u>**


**<u>validatorShare.unbonds_new(address(this),requestData.validatorNonce)</u>**


**<u>[StMATIC._getMaticFromRequestData(IStMATIC.RequestWithdraw)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1160-L1179)</u>** **has external calls inside a loop:**

**<u>[withdrawExchangeRate = validatorShare.withdrawExchangeRate()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1174)</u>**


**<u>[StMATIC.distributeRewards()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L564-L625)</u>** **has external calls inside a loop:** **<u>stMaticReward =</u>**

**<u>validatorShare.getLiquidRewards(address(this))</u>**


**<u>[StMATIC.distributeRewards()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L564-L625)</u>** **has external calls inside a loop:** **<u>[rewardThreshold = validatorShare.minAmount()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L577)</u>**


**<u>[StMATIC.distributeRewards()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L564-L625)</u>** **has external calls inside a loop:** **<u>[validatorShare.withdrawRewards()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L579)</u>**


**<u>[StMATIC.buyVoucher(address,uint256,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L803-L814)</u>** **has external calls inside a loop:** **<u>amountSpent =</u>**

**<u>IValidatorShare(_validatorShare).buyVoucher(_amount,_minSharesToMint)</u>**


**<u>[StMATIC._getMaticFromRequestData(IStMATIC.RequestWithdraw)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1160-L1179)</u>** **has external calls inside a loop:** **<u>exchangeRatePrecision</u>**

**<u>= _getExchangeRatePrecision(validatorShare.validatorId())</u>**


**<u>[StMATIC.sellVoucher_new(address,uint256,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L830-L839)</u>** **has external calls inside a loop:**


**<u>[IValidatorShare(_validatorShare).sellVoucher_new(_claimAmount,_maximumSharesToBurn)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L835-L838)</u>**


**<u>[NodeOperatorRegistry.getProtocolStats()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L914-L948)</u>** **has external calls inside a loop:** **<u>(amount) =</u>**

**<u>IValidatorShare(validator.contractAddress).getTotalStake(address(stMATIC))</u>**


**<u>[NodeOperatorRegistry.listDelegatedNodeOperators()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L342-L369)</u>** **has external calls inside a loop:** **<u>!</u>**

**<u>IValidatorShare(validator.contractAddress).delegation()</u>**


**<u>[NodeOperatorRegistry._getOperatorStatusAndValidator(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L862-L897)</u>** **has external calls inside a loop:** **<u>validator =</u>**

**<u>stakeManager.validators(_validatorId)</u>**

#### **Low/Medium/missing-zero-check**


**<u>[StMATIC.initialize(address,address,address,address,address,address,address)._dao](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L122)</u>** **lacks a zero-check on :
-** **<u>[dao = _dao](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L141)</u>**


**<u>[StMATIC.initialize(address,address,address,address,address,address,address)._insurance](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L123)</u>** **lacks a zero-check on :
-**

**<u>[insurance = _insurance](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L143)</u>**


**<u>[StMATIC.setDaoAddress(address)._newDAO](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1048)</u>** **lacks a zero-check on :
-** **<u>[dao = _newDAO](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1050)</u>**


**<u>[StMATIC.setInsuranceAddress(address)._address](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1057)</u>** **lacks a zero-check on :
-** **<u>[insurance = _address](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1062)</u>**


**<u>[StMATIC.initialize(address,address,address,address,address,address,address)._token](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L121)</u>** **lacks a zero-check on :
-** **<u>token =</u>**

**<u>_token</u>**



**23**


#### **Low/Medium/reentrancy-benign**

**Reentrancy in** **<u>[StMATIC._createWithdrawRequest(address,uint256):
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L697-L709)</u>**

**<u>[sellVoucher_new(_validatorShare,amount,type()(uint256).max)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L700)</u>** **-**

**<u>[IValidatorShare(_validatorShare).sellVoucher_new(_claimAmount,_maximumSharesToBurn)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L835-L838)</u>** **State variables written after**

**the call(s):
-**

**<u>stMaticWithdrawRequest.push(RequestWithdraw(0,IValidatorShare(_validatorShare).unbondNonces(address(this)),stake</u>**


**<u>Manager.epoch() + stakeManager.withdrawalDelay(),_validatorShare))</u>**


**Reentrancy in** **<u>[StMATIC.claimTokensFromValidatorToContract(uint256):
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L730-L771)</u>**

**<u>[unstakeClaimTokens_new(lidoRequest.validatorAddress,lidoRequest.validatorNonce)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L749-L752)</u>** **-**

**<u>[IValidatorShare(_validatorShare).unstakeClaimTokens_new(_unbondNonce)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L823)</u>** **State variables written after the call(s):
-**

**<u>[totalBuffered += claimedAmount](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L758)</u>**


**Reentrancy in** **<u>[StMATIC._claimTokensV1(uint256):
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L525-L560)</u>** **<u>[poLidoNFT.burn(_tokenId)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L533)</u>** **State variables written after**


**the call(s):
-** **<u>[reservedFunds -= amountToClaim](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L553)</u>** **-** **<u>[totalBuffered -= amountToClaim](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L554)</u>**


**Reentrancy in** **<u>[StMATIC._requestWithdraw(uint256,address,uint256,uint256):
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L374-L396)</u>**

**<u>[sellVoucher_new(validatorShare,amount2WithdrawFromValidator,type()(uint256).max)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L380-L384)</u>** **-**

**<u>[IValidatorShare(_validatorShare).sellVoucher_new(_claimAmount,_maximumSharesToBurn)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L835-L838)</u>** **State variables written after**

**the call(s):
-**


**<u>token2WithdrawRequests[tokenId].push(RequestWithdraw(0,IValidatorShare(validatorShare).unbondNonces(address(this</u>**

**<u>)),stakeManager.epoch() + stakeManager.withdrawalDelay(),validatorShare))</u>**


**Reentrancy in** **<u>[NodeOperatorRegistry._removeOperator(uint256,address,address):
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L196-L212)</u>**

**<u>[stMATIC.withdrawTotalDelegated(_contractAddress)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L209)</u>** **State variables written after the call(s):
-** **<u>delete</u>**

**<u>validatorIdToRewardAddress[_validatorId]</u>** **-** **<u>[delete validatorRewardAddressToId[_rewardAddress]](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L211)</u>**

#### **Low/Medium/reentrancy-events**


**Reentrancy in** **<u>[StMATIC._claimTokensV2(uint256):
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L483-L522)</u>** **<u>[poLidoNFT.burn(_tokenId)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L492)</u>** **-**


**<u>[unstakeClaimTokens_new(usersRequest[idx].validatorAddress,usersRequest[idx].validatorNonce)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L502-L505)</u>** **-**

**<u>[IValidatorShare(_validatorShare).unstakeClaimTokens_new(_unbondNonce)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L823)</u>** **-**

**<u>[IERC20Upgradeable(token).safeTransfer(msg.sender,amountToClaim)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L519)</u>** **Event emitted after the call(s):
-**

**<u>[ClaimTokensEvent(msg.sender,_tokenId,amountToClaim,0)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L521)</u>**


**Reentrancy in** **<u>[StMATIC._claimTokensV1(uint256):
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L525-L560)</u>** **<u>[poLidoNFT.burn(_tokenId)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L533)</u>** **-**


**<u>[unstakeClaimTokens_new(usersRequest.validatorAddress,usersRequest.validatorNonce)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L542-L545)</u>** **-**

**<u>[IValidatorShare(_validatorShare).unstakeClaimTokens_new(_unbondNonce)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L823)</u>** **-**

**<u>[IERC20Upgradeable(token).safeTransfer(msg.sender,amountToClaim)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L557)</u>** **Event emitted after the call(s):
-**

**<u>[ClaimTokensEvent(msg.sender,_tokenId,amountToClaim,0)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L559)</u>**

#### **Medium/High/incorrect-equality**


**<u>[StMATIC._convertMaticToStMatic(uint256,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L989-L999)</u>** **uses a dangerous strict equality:
-** **<u>[totalStMaticSupply == 0](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L994)</u>**


**<u>[StMATIC._convertStMaticToMatic(uint256,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L942-L952)</u>** **uses a dangerous strict equality:
-** **<u>[totalStMaticSupply == 0](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L947)</u>**


**<u>[StMATIC._convertMaticToStMatic(uint256,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L989-L999)</u>** **uses a dangerous strict equality:
-** **<u>[_totalPooledMatic == 0](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L995)</u>**


**<u>[StMATIC.rebalanceDelegatedTokens()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L659-L695)</u>** **uses a dangerous strict equality:
-** **<u>[shares == 0](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L688)</u>**



**24**


**<u>StMATIC._requestWithdrawUnbalanced(uint256,INodeOperatorRegistry.ValidatorData[],uint256,uint256[],uint256[],uint2</u>**

**<u>56)</u>** **uses a dangerous strict equality:
-** **<u>[currentAmount2WithdrawInMatic == 0](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L369)</u>**


**<u>[StMATIC._convertStMaticToMatic(uint256,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L942-L952)</u>** **uses a dangerous strict equality:
-** **<u>[_totalPooledMatic == 0](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L948)</u>**


**<u>[StMATIC.withdrawTotalDelegated(address)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L630-L655)</u>** **uses a dangerous strict equality:
-** **<u>[shares == 0](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L649)</u>**


**<u>[StMATIC.delegate()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L400-L462)</u>** **uses a dangerous strict equality:
-** **<u>[shares == 0](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L451)</u>**

#### **Medium/Medium/divide-before-multiply**


**<u>[StMATIC.distributeRewards()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L564-L625)</u>** **performs a multiplication on the result of a division:
-** **<u>protocolRewards = totalRewards *</u>**

**<u>protocolFee / 100</u>** **-** **<u>[operatorsRewards = (protocolRewards * entityFees.operators) / 100](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L600)</u>**


**<u>[StMATIC.distributeRewards()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L564-L625)</u>** **performs a multiplication on the result of a division:
-** **<u>protocolRewards = totalRewards *</u>**

**<u>protocolFee / 100</u>** **-** **<u>[insuranceRewards = (protocolRewards * entityFees.insurance) / 100](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L599)</u>**


**<u>[StMATIC.distributeRewards()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L564-L625)</u>** **performs a multiplication on the result of a division:
-** **<u>protocolRewards = totalRewards *</u>**


**<u>protocolFee / 100</u>** **-** **<u>[daoRewards = (protocolRewards * entityFees.dao) / 100](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L598)</u>**


**<u>[NodeOperatorRegistry.getValidatorsDelegationAmount(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L496-L554)</u>** **performs a multiplication on the result of a division:
-**

**<u>[rebalanceTarget = (totalStaked + _amountToDelegate) / totalActiveNodeOperator](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L533-L534)</u>** **-** **<u>(rebalanceTarget * 100) /</u>**

**<u>stakePerOperator[idx] >= distanceThresholdPercents</u>**

#### **Medium/Medium/reentrancy-no-eth**


**Reentrancy in** **<u>[StMATIC.claimTokensFromValidatorToContract(uint256):
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L730-L771)</u>**

**<u>[unstakeClaimTokens_new(lidoRequest.validatorAddress,lidoRequest.validatorNonce)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L749-L752)</u>** **-**


**<u>[IValidatorShare(_validatorShare).unstakeClaimTokens_new(_unbondNonce)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L823)</u>** **State variables written after the call(s):
-**

**<u>[stMaticWithdrawRequest[_index] = stMaticWithdrawRequest[length - 1]](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L761)</u>** **<u>[StMATIC.stMaticWithdrawRequest](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L88)</u>** **can be used in**

**cross function reentrancies:
-** **<u>[StMATIC._createWithdrawRequest(address,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L697-L709)</u>** **-**

**<u>[StMATIC.calculatePendingBufferedTokens()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L713-L727)</u>** **-** **<u>[StMATIC.getTotalWithdrawRequest()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L790-L796)</u>** **-** **<u>[StMATIC.stMaticWithdrawRequest](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L88)</u>** **-**

**<u>[stMaticWithdrawRequest.pop()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L763)</u>** **<u>[StMATIC.stMaticWithdrawRequest](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L88)</u>** **can be used in cross function reentrancies:
-**


**<u>[StMATIC._createWithdrawRequest(address,uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L697-L709)</u>** **-** **<u>[StMATIC.calculatePendingBufferedTokens()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L713-L727)</u>** **-**

**<u>[StMATIC.getTotalWithdrawRequest()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L790-L796)</u>** **-** **<u>[StMATIC.stMaticWithdrawRequest](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L88)</u>**


**Reentrancy in** **<u>[StMATIC.delegate():
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L400-L462)</u>** **<u>[IERC20Upgradeable(token).safeApprove(address(stakeManager),0)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L423)</u>** **-**

**<u>[IERC20Upgradeable(token).safeApprove(address(stakeManager),amountToDelegate)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L424-L427)</u>** **-**

**<u>[buyVoucher(_validatorAddress,amountToDelegatePerOperator,0)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L453)</u>** **-** **<u>amountSpent =</u>**

**<u>IValidatorShare(_validatorShare).buyVoucher(_amount,_minSharesToMint)</u>** **State variables written after the call(s):
-**


**<u>[totalBuffered = remainder + lreservedFunds](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L459)</u>** **<u>[StMATIC.totalBuffered](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L59)</u>** **can be used in cross function reentrancies:
-**

**<u>[StMATIC._claimTokensV1(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L525-L560)</u>** **-** **<u>[StMATIC._claimTokensV2(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L483-L522)</u>** **-** **<u>[StMATIC._getTotalPooledMatic(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L903-L913)</u>** **-**

**<u>[StMATIC.rebalanceDelegatedTokens()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L659-L695)</u>** **-** **<u>[StMATIC.totalBuffered](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L59)</u>**


**Reentrancy in** **<u>[StMATIC.distributeRewards():
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L564-L625)</u>** **<u>[validatorShare.withdrawRewards()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L579)</u>** **-**

**<u>[IERC20Upgradeable(token).safeTransfer(dao,daoRewards)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L603)</u>** **-**


**<u>[IERC20Upgradeable(token).safeTransfer(insurance,insuranceRewards)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L604)</u>** **-**

**<u>[IERC20Upgradeable(token).safeTransfer(operatorInfos[i_scope_0].rewardAddress,operatorReward)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L607-L610)</u>** **State variables**

**written after the call(s):
-** **<u>[totalBuffered = currentBalance](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L620)</u>** **<u>[StMATIC.totalBuffered](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L59)</u>** **can be used in cross function**



**25**


**reentrancies:
-** **<u>[StMATIC._claimTokensV1(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L525-L560)</u>** **-** **<u>[StMATIC._claimTokensV2(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L483-L522)</u>** **-**

**<u>[StMATIC._getTotalPooledMatic(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L903-L913)</u>** **-** **<u>[StMATIC.rebalanceDelegatedTokens()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L659-L695)</u>** **-** **<u>[StMATIC.totalBuffered](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L59)</u>**


**Reentrancy in** **<u>[StMATIC.requestWithdraw(uint256,address):
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L191-L294)</u>** **<u>[tokenId = poLidoNFT.mint(msg.sender)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L236)</u>** **-**


**<u>currentAmount2WithdrawInMatic =</u>**

**<u>[_requestWithdrawUnbalanced(tokenId,activeNodeOperators,bigNodeOperatorLength,bigNodeOperatorIds,allowedAmoun](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L250-L257)</u>**

**<u>tToRequestFromOperators,currentAmount2WithdrawInMatic)</u>** **-**

**<u>[IValidatorShare(_validatorShare).sellVoucher_new(_claimAmount,_maximumSharesToBurn)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L835-L838)</u>** **-**

**<u>currentAmount2WithdrawInMatic =</u>**


**<u>[_requestWithdrawUnbalanced(tokenId,activeNodeOperators,smallNodeOperatorLength,smallNodeOperatorIds,allowedA](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L261-L268)</u>**

**<u>mountToRequestFromOperators,currentAmount2WithdrawInMatic)</u>** **-**

**<u>[IValidatorShare(_validatorShare).sellVoucher_new(_claimAmount,_maximumSharesToBurn)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L835-L838)</u>** **State variables written after**

**the call(s):
-** **<u>currentAmount2WithdrawInMatic =</u>**

**<u>[_requestWithdrawUnbalanced(tokenId,activeNodeOperators,smallNodeOperatorLength,smallNodeOperatorIds,allowedA](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L261-L268)</u>**


**<u>mountToRequestFromOperators,currentAmount2WithdrawInMatic)</u>** **-**

**<u>token2WithdrawRequests[tokenId].push(RequestWithdraw(0,IValidatorShare(validatorShare).unbondNonces(address(this</u>**

**<u>)),stakeManager.epoch() + stakeManager.withdrawalDelay(),validatorShare))</u>** **<u>[StMATIC.token2WithdrawRequests](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L91)</u>** **can be**

**used in cross function reentrancies:
-** **<u>[StMATIC._claimTokensV2(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L483-L522)</u>** **-** **<u>[StMATIC.claimTokens(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L467-L480)</u>** **-**

**<u>[StMATIC.getMaticFromTokenId(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L1139-L1158)</u>** **-** **<u>[StMATIC.getToken2WithdrawRequests(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L978-L984)</u>** **-**


**<u>[StMATIC.token2WithdrawRequests](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L91)</u>**


**Reentrancy in** **<u>[StMATIC._claimTokensV2(uint256):
External calls:
-](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L483-L522)</u>** **<u>[poLidoNFT.burn(_tokenId)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L492)</u>** **-**

**<u>[unstakeClaimTokens_new(usersRequest[idx].validatorAddress,usersRequest[idx].validatorNonce)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L502-L505)</u>** **-**

**<u>[IValidatorShare(_validatorShare).unstakeClaimTokens_new(_unbondNonce)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L823)</u>** **State variables written after the call(s):
-**

**<u>[reservedFunds -= _amountToClaim](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L509)</u>** **<u>[StMATIC.reservedFunds](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L68)</u>** **can be used in cross function reentrancies:
-**

**<u>[StMATIC._claimTokensV1(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L525-L560)</u>** **-** **<u>[StMATIC._claimTokensV2(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L483-L522)</u>** **-** **<u>[StMATIC._getTotalPooledMatic(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L903-L913)</u>** **-**


**<u>[StMATIC.rebalanceDelegatedTokens()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L659-L695)</u>** **-** **<u>[StMATIC.reservedFunds](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L68)</u>** **-** **<u>[totalBuffered -= _amountToClaim](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L510)</u>**

**<u>[StMATIC.totalBuffered](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L59)</u>** **can be used in cross function reentrancies:
-** **<u>[StMATIC._claimTokensV1(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L525-L560)</u>** **-**

**<u>[StMATIC._claimTokensV2(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L483-L522)</u>** **-** **<u>[StMATIC._getTotalPooledMatic(uint256)](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L903-L913)</u>** **-** **<u>[StMATIC.rebalanceDelegatedTokens()](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L659-L695)</u>** **-**

**<u>[StMATIC.totalBuffered](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L59)</u>**

#### **Medium/Medium/uninitialized-local**


**<u>[StMATIC._claimTokensV2(uint256).amountToClaim](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L494)</u>** **is a local variable never initialized**


**<u>[NodeOperatorRegistry._getValidatorsDelegationInfos().maxAmount](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L429)</u>** **is a local variable never initialized**


**<u>[NodeOperatorRegistry._getValidatorsDelegationInfos().minAmount](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/NodeOperatorRegistry.sol#L430)</u>** **is a local variable never initialized**

#### **Optimization/High/constable-states**


**<u>[StMATIC.recovered](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L102)</u>** **should be constant**


**<u>[StMATIC.submitThreshold](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L71)</u>** **should be constant**


**<u>[StMATIC.lastWithdrawnValidatorId](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L56)</u>** **should be constant**


**<u>[StMATIC.submitHandler](https://github.com/lidofinance/polygon-contracts/blob/da2e7ee19ab8552ed278f9e3a3a25be57b8068cc/contracts/StMATIC.sol#L74)</u>** **should be constant**



**26**


## **8. Appendix C. Tests**

#### **Tests result**

**169 passing (2m)**

#### **Tests coverage**


**Solc version: 0.8.7**

**Optimizer enabled: true**


**Runs: 200**

**Block limit: 30000000 gas**


**Contract** **Method** **Min** **Max** **Avg** **# calls**


**ERC20Upgradeable** **approve** **31692** **106190** **59552** **76**


**ERC20Upgradeable** **transferFrom** **93893** **130984** **106707** **6**


**NodeOperatorRegistry** **addNodeOperator** **145641** **162753** **152418** **288**


**NodeOperatorRegistry** **exitNodeOperatorRegistry** **-** **-** **75870** **3**


**NodeOperatorRegistry** **grantRole** **58464** **58860** **58761** **4**


**NodeOperatorRegistry** **pause** **54322** **54346** **54328** **4**


**NodeOperatorRegistry** **removeInvalidNodeOperator** **78480** **86658** **82583** **8**


**NodeOperatorRegistry** **removeNodeOperator** **77819** **296362** **188269** **47**


**NodeOperatorRegistry** **revokeRole** **36433** **36829** **36730** **4**


**NodeOperatorRegistry** **setDistanceThreshold** **34878** **37690** **37383** **114**


**NodeOperatorRegistry** **setMaxWithdrawPercentagePerRebalance** **34821** **37621** **37310** **9**


**NodeOperatorRegistry** **setMinRequestWithdrawRange** **-** **-** **37682** **14**


**NodeOperatorRegistry** **setRewardAddress** **-** **-** **60847** **2**


**NodeOperatorRegistry** **setStMaticAddress** **37945** **37957** **37956** **80**


**NodeOperatorRegistry** **setVersion** **43256** **98946** **61819** **3**


**NodeOperatorRegistry** **unpause** **-** **-** **32422** **1**



**27**


**Contract** **Method** **Min** **Max** **Avg** **# calls**


**PoLidoNFT** **burn** **50937** **85284** **60910** **6**


**PoLidoNFT** **mint** **118106** **149506** **130392** **23**


**PoLidoNFT** **setStMATIC** **36370** **53482** **53265** **79**


**PoLidoNFT** **togglePause** **-** **-** **54228** **1**


**Polygon** **approve** **46196** **46268** **46260** **155**


**Polygon** **mint** **33659** **67931** **56565** **298**


**Polygon** **transfer** **29714** **51614** **50568** **118**


**SelfDestructor** **selfdestruct** **-** **-** **29289** **1**


**StakeManagerMock** **setEpoch** **26440** **43540** **41310** **23**


**StakeManagerMock** **slash** **-** **-** **31735** **17**


**StakeManagerMock** **stakeFor** **1025920** **1043032** **1032839** **292**


**StakeManagerMock** **unjail** **-** **-** **26873** **1**


**StakeManagerMock** **unstake** **-** **-** **43711** **16**


**StakeManagerMock** **unstakeClaim** **-** **-** **42409** **5**


**StakeManagerMock** **updateCommissionRate** **-** **-** **43823** **2**


**StMATIC** **claimTokens** **129549** **290144** **167278** **36**


**StMATIC** **claimTokensFromValidatorToContract** **115503** **198234** **147988** **23**


**StMATIC** **delegate** **200119** **1188178** **399633** **57**


**StMATIC** **distributeRewards** **217296** **607087** **380485** **10**


**StMATIC** **rebalanceDelegatedTokens** **618950** **783893** **701422** **2**


**StMATIC** **recover** **-** **-** **144041** **1**


**StMATIC** **requestWithdraw** **282588** **1546441** **546862** **124**


**StMATIC** **setDaoAddress** **-** **-** **37966** **1**


**StMATIC** **setDelegationLowerBound** **34657** **54785** **47692** **14**



**28**


**Contract** **Method** **Min** **Max** **Avg** **# calls**


**StMATIC** **setFxStateRootTunnel** **55031** **55043** **55042** **78**


**StMATIC** **setInsuranceAddress** **-** **-** **37796** **2**


**StMATIC** **setNodeOperatorRegistryAddress** **-** **-** **37722** **2**


**StMATIC** **setProtocolFee** **37853** **54953** **53923** **83**


**StMATIC** **setRewardDistributionLowerBound** **-** **-** **54824** **2**


**StMATIC** **submit** **115120** **478810** **235254** **155**


**StMATICMock** **setOperator** **43844** **43856** **43855** **75**


**ValidatorShareMock** **increaseStakeFor** **23670** **43666** **42684** **103**


**ValidatorShareMock** **setExchangeRate** **26599** **26611** **26606** **5**


**ValidatorShareMock** **slash** **47814** **67714** **54633** **15**


**ValidatorShareMock** **updateDelegation** **-** **-** **26618** **9**


**Deployments** **% of limit**


**ERC721Test** **-** **-** **1149674** **3.8 %**


**FxBaseRootMock** **-** **-** **119047** **0.4 %**


**NodeOperatorRegistry** **-** **-** **3703135** **12.3 %**


**PoLidoNFT** **-** **-** **2211492** **7.4 %**


**Polygon** **-** **-** **653392** **2.2 %**


**SelfDestructor** **-** **-** **93135** **0.3 %**


**StakeManagerMock** **1749030** **1749042** **1749041** **5.8 %**


**StMATIC** **-** **-** **5349662** **17.8 %**


**StMATICMock** **-** **-** **151885** **0.5 %**



**29**


