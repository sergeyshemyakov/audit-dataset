# **GateSeals**

### **20-03-2023 - 20-04-2023**


## **Table of contents**

**3**
### **1. Project Brief**


**4**
### **2. Finding Severity breakdown**


**5**
### **3. Summary of findings**


**5**
### **4. Conclusion**


**6**
### **5. Findings report**



**High**


**Informational**



**Vyper compiler bug** **6**


**Creating a GateSeal with duplicate sealables prevents sealing** **7**


**The need to repeat the transaction** **8**


**Minimal pause duration** **8**



**9**
### **8. Appendix C. Tests**


## **1. Project Brief**

**Title** **Description**



**Client**


**Project name**


**Timeline**


**Initial commit**


**Final commit**

### **Short Overview**



**Lido**


**GateSeals**


**20-03-2023 - 24-03-2023**


**08a57c242f902a8a3bc526a851afc32e3f6b6275**


**7e9704d9f40cd17652480a15f2ca9519d6b532d2**



**A GateSeal is a contract that allows the designated account to instantly put a set of contracts on pause for a limited duration.**

**GateSeals are meant to be used as a panic button for crucial contracts in case of an emergency.**

### **Project Scope**


**The audit covered the following files:**


**<u>[GateSealFactory.vy](https://github.com/lidofinance/gate-seals/blob/08a57c242f902a8a3bc526a851afc32e3f6b6275/contracts/GateSealFactory.vy)</u>** **<u>[GateSeal.vy](https://github.com/lidofinance/gate-seals/blob/08a57c242f902a8a3bc526a851afc32e3f6b6275/contracts/GateSeal.vy)</u>**



3


## **2. Finding Severity breakdown**

**All vulnerabilities discovered during the audit are classified based on its potential severity and has the following classification:**


**Severity** **Description**



**Critical**


**High**


**Medium**


**Informational**



**Bugs leading to assets theft, fund access locking, or any other loss funds to be transferred to**

**any party.**


**Bugs that can trigger a contract failure. Further recovery is possible only by manual**

**modification of the contract state or replacement.**


**Bugs that can break the intended contract logic or expose it to DoS attacks, but do not cause**


**direct loss funds.**


**Bugs that do not have a significant immediate impact and could be easily fixed.**



**Based on the feedback received from the Customer regarding the list of findings discovered by the Contractor, they are**


**assigned the following statuses:**


**Status** **Description**



**Fixed**


**Acknowledged**



**Recommended fixes have been made to the project code and no longer affect its security.**


**The Customer is aware of the finding. Recommendations for the finding are planned to be**


**resolved in the future.**



4


## **3. Summary of findings**

**Severity** **# of Findings**



**Critical**


**High**


**Medium**


**Informational**


**Total**



**0 (0 fixed, 0 acknowledged)**


**1 (1 fixed, 0 acknowledged)**


**0 (0 fixed, 0 acknowledged)**


**3 (2 fixed, 1 acknowledged)**


**4 (3 fixed, 1 acknowledged)**


## **4. Conclusion**

### **Deployment**

**File name** **Contract deployed on mainnet**



**GateSealFactory.vy**


**GateSeal.vy (blueprint)**



**<u>[0x6c82877cac5a7a739f16ca0a89c0a328b8764a24](https://etherscan.io/address/0x6c82877cac5a7a739f16ca0a89c0a328b8764a24)</u>**


**<u>[0xEe06EA501f7d9DC6F4200385A8D910182D155d3e](https://etherscan.io/address/0xEe06EA501f7d9DC6F4200385A8D910182D155d3e)</u>**



5


## **5. Findings report**

#### **HIGH Vyper compiler bug Fixed at 399666** **Description**

In function **<u>[seal](https://github.com/lidofinance/gate-seals/blob/051593e74df01a4131c485b4fda52e691cd4b7d8/contracts/GateSeal.vy#L164)</u>** there's a compiler bug, that doesn't return bool value as call status. Instead it reads value from memory,

writing it to success variable.

#### **Recommendation**


We recommend replacing


success = raw_call(

sealable,

_abi_encode(SEAL_DURATION_SECONDS, method_id=method_id("pauseFor(uint256)")),

revert_on_failure=False

)


with


response: Bytes[32] = b""


success, response = raw_call(

sealable,
_abi_encode(SEAL_DURATION_SECONDS, method_id=method_id("pauseFor(uint256)")),

max_outsize=32,

revert_on_failure=False

)



6


#### **INFORMATIONAL Creating a GateSeal with duplicate sealables prevents sealing Fixed at e538a2** **Description**

The Constructor **<u>[__init__](https://github.com/lidofinance/gate-seals/blob/main/contracts/GateSeal.vy#L84)</u>** has checks only for empty sealables and zero address sealable. So it allows you to create

GateSeal with duplicated sealables.


@external

def __init__(

_sealing_committee: address,
_seal_duration_seconds: uint256,

_sealables: DynArray[address, MAX_SEALABLES],

_expiry_timestamp: uint256

):
...

assert len(_sealables) > 0, "sealables: empty list"

...


for sealable in _sealables:

assert sealable != empty(address), "sealables: includes zero address"

...


However, function **<u>[seal](https://github.com/lidofinance/gate-seals/blob/main/contracts/GateSeal.vy#L138)</u>** will be reverted if input param **_sealables** has duplicated address.


@external

@external
def seal(_sealables: DynArray[address, MAX_SEALABLES]):

...

for sealable in _sealables:

assert sealable in self.sealables, "sealables: includes a non-sealable"
assert not sealable in sealed, "sealables: includes duplicates"

...


So **<u>[seal](https://github.com/lidofinance/gate-seals/blob/main/contracts/GateSeal.vy#L138)</u>** and **<u>[__init__](https://github.com/lidofinance/gate-seals/blob/main/contracts/GateSeal.vy#L84)</u>** have non-consistent logic.

Also, the **SEALING_COMMITTEE** can filter input param **_sealables** by duplicated addresses for sealing of GateSeal, but this

behavior is unexpected, cause **sealables** may have contain duplicates.

#### **Recommendation**


Add a check of duplicate sealables for **<u>[__init__](https://github.com/lidofinance/gate-seals/blob/main/contracts/GateSeal.vy#L84)</u>**


@external

def __init__(

_sealing_committee: address,

_seal_duration_seconds: uint256,
_sealables: DynArray[address, MAX_SEALABLES],

_expiry_timestamp: uint256

):

...
for sealable in _sealables:

assert sealable != empty(address), "sealables: includes zero address"

assert not sealable in sealed, "sealables: includes duplicates"

...



7


#### **INFORMATIONAL The need to repeat the transaction Acknowledged** **Description**

If GatesSeal's **<u>[seal](https://github.com/lidofinance/gate-seals/blob/399666cc96eae5b9e314ae13fe2d0badd8eb5edc/contracts/GateSeal.vy#L138)</u>** function is called, and one or more **_sealables** reverted **pauseFor()** calls, than the whole tx would be

<u>[reverted. But after receiving error message you might want to pause all contracts, that can be paused. So, in this case you](https://github.com/lidofinance/gate-seals/blob/399666cc96eae5b9e314ae13fe2d0badd8eb5edc/contracts/GateSeal.vy#L182)</u>

need to repeat this tx excluding inaccessible **_sealables** . It will lead to lose of time in an emergency.

#### **Recommendation**


We recommend returning **string[78]** value in seal function instead of reverting whole tx. Empty string in case all **_sealables**

were paused and **uint2str()** result in case not.

#### **Client's comments**


We acknowledge this finding, but we won't be introducing the recommended fix because some situations may require

us to pause all the sealables at once or none at all. The current implementation reverts even if one sealable fails, so we

prefer to keep this behavior

#### **INFORMATIONAL Minimal pause duration Fixed at 22a072** **Description**


In GateSeal's **<u>[constructor](https://github.com/lidofinance/gate-seals/blob/08a57c242f902a8a3bc526a851afc32e3f6b6275/contracts/GateSeal.vy#L84)</u>** there's check, that pause time doesn't exceed **MAX_SEAL_DURATION_SECONDS**, but there's no

minimal limit on duration. This can lead to problems, if **_seal_duration_seconds** will be small enough for DAO to hold a vote,

implement solution or fix off-chain code.

#### **Recommendation**


We recommend to add check, that **_seal_duration_seconds** is at least bigger than time, needed to pass a vote with

solution.



8


## **8. Appendix C. Tests**

### **Tests result**

**31 passed in 18.68s**



9


