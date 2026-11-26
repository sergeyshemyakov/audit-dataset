## v. 1.0 Uniswap

# v4-periphery | Universal router

## 5th September 2024


### **Contents**

**1** **Changelog** **5**


**2** **Introduction** **6**


**3** **Project** **scope** **7**


**4** **Methodology** **9**


**5** **Our** **findings** **10**


**6** **Major** **Issues** **11**


CVF-1. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11


CVF-2. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11


CVF-3. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11


CVF-4. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12


**7** **Moderate** **Issues** **13**


CVF-5. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-6. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-7. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-8. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


CVF-9. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


CVF-10. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15


CVF-11. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15


CVF-12. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-13. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-14. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-15. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-16. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-17. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-18. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-19. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-20. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


**8** **Minor** **Issues** **19**


CVF-21. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19


CVF-22. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19


CVF-23. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-24. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-25. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-26. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-27. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-28. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-29. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-30. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-31. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-32. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-33. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-34. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-35. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-36. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-37. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-38. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-39. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-40. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-41. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-42. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-43. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-44. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-45. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-46. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-47. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-48. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-49. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-50. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-51. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-52. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-53. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-54. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-55. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-56. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-57. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-58. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-59. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-60. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-61. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-62. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-63. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-64. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-65. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


CVF-66. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


CVF-67. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


CVF-68. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


CVF-69. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33


CVF-70. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33


CVF-71. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33


CVF-72. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-73. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-74. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-75. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-76. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-77. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-78. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-79. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-80. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-81. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-82. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-83. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37


CVF-84. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37


CVF-85. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37


CVF-86. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38


CVF-87. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38


CVF-88. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38


CVF-89. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38


CVF-90. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39


CVF-91. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39


CVF-92. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39


CVF-93. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39


CVF-94. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40


CVF-95. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40


CVF-96. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40


CVF-97. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40


CVF-98. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-99. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-100. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-101. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-102. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42


CVF-103. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42


CVF-104. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42


CVF-105. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43


CVF-106. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43


CVF-107. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43


CVF-108. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44


CVF-109. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44


### **1 Changelog**

# Date Author Description


0.1 05.09.24 D. Khovratovich Initial Draft


0.2 05.09.24 D. Khovratovich Minor revision


1.0 05.09.24 D. Khovratovich Release



5


### **2 Introduction**

**All** **modifications** **to** **this** **document** **are** **prohibited.** **Violators** **will** **be** **prosecuted** **to** **the**


**full** **extent** **of** **the** **U.S.** **law.**


The following document provides the result of the audit performed by ABDK Consulting


(Mikhail Vladimirov and Dmitry Khovratovich) at the customer request. The audit goal is a


general review of the smart contracts structure, critical/major bugs detection and issuing


the general recommendations.


Uniswap V4, the latest iteration of the Uniswap protocol, is a significant advancement in


decentralized exchanges (DEXs) and automated market makers (AMMs).


6


### **3 Project scope**

We were asked to review:


  - [Periphery](https://github.com/Uniswap/v4-periphery/commit/df47aa9ba521fc15ffd339dc773d32f5fc4c91fc) code


  - Universal [router](https://github.com/Uniswap/universal-router/tree/4ce107d6387558b97816293fe2c0d4d7c4cadef4) code


Files:


**unirouter/base/**


Callbacks.sol Dispatcher.sol Lock.sol


**unirouter/libraries**


Locker.sol


**unirouter/modules/uniswap/v4/**


V4SwapRouter.sol MigratorImmutables.sol V3ToV4Migrator.sol


**unirouter/**


UniversalRouter.sol


**v4peri/base/**


BaseActionsRouter.sol DeltaResolver.sol EIP712_v4.sol


ERC721Permit_v4.sol ImmutableState.sol Multicall_v4.sol


Notifier.sol Permit2Forwarder.sol PoolInitializer.sol


ReentrancyLock.sol SafeCallback.sol UnorderedNonce.sol


**v4peri/interfaces/**


IEIP712_v4.sol IERC721Permit_v4.sol IMulticall_v4.sol


INotifier.sol IPositionManager.sol IQuoter.sol


ISubscriber.sol IV4Router.sol


**v4peri/lens/**


Quoter.sol



7


**v4peri/libraries/**


ActionConstants.sol Actions.sol BipsLibrary.sol


CalldataDecoder.sol ERC721PermitHash.sol Locker.sol


PathKey.sol PoolTicksCounter.sol PositionConfig.sol


SafeCast.sol SlippageCheck.sol


**v4peri/**


PositionManager.sol V4Router.sol


**All** **found** **issues** **were** **left** **as** **is.**


**After** **fixing** **the** **indicated** **issues,** **the** **smart** **contracts** **should** **be** **re-audited.**



8


### **4 Methodology**

The methodology is not a strict formal procedure, but rather a selection of methods and


tactics combined differently and tuned for each particular project, depending on the


project structure and technologies used, as well as on client expectations from the audit.


  - **General** **Code** **Assessment** . The code is reviewed for clarity, consistency, style,


and for whether it follows best code practices applicable to the particular


programming language used. We check indentation, naming convention,


commented code blocks, code duplication, confusing names, confusing, irrelevant,


or missing comments etc. At this phase we also understand overall code structure.


  - **Entity** **Usage** **Analysis** . Usages of various entities defined in the code are analysed.


This includes both: internal usages from other parts of the code as well as potential


external usages. We check that entities are defined in proper places as well as their


visibility scopes and access levels are relevant. At this phase, we understand overall


system architecture and how different parts of the code are related to each other.


  - **Access** **Control** **Analysis** . For those entities, that could be accessed externally,


access control measures are analysed. We check that access control is relevant


and done properly. At this phase, we understand user roles and permissions, as


well as what assets the system ought to protect.


  - **Code** **Logic** **Analysis** . The code logic of particular functions is analysed for


correctness and efficiency. We check if code actually does what it is supposed to


do, if that algorithms are optimal and correct, and if proper data types are used. We


also make sure that external libraries used in the code are up to date and relevant to


the tasks they solve in the code. At this phase we also understand data structures


used and the purposes they are used for.


We classify issues by the following severity levels:


  - **Critical** **issue** directly affects the smart contract functionality and may cause a


significant loss.


  - **Major** **issue** is either a solid performance problem or a sign of misuse: a slight code


modification or environment change may lead to loss of funds or data. Sometimes it


is an abuse of unclear code behaviour which should be double checked.


  - **Moderate** **issue** is not an immediate problem, but rather suboptimal performance in


edge cases, an obviously bad code practice, or a situation where the code is


correct only in certain business flows.


  - **Recommendations** contain code style, best practices and other suggestions.


9


### **5 Our findings**

We found 4 major, and a few less important issues.



**4** **0**



10


### **6 Major Issues**

**CVF-1** **Reported**


   - **Category** Overflow/Underflow    - **Source** SlippageCheck.sol


**Description** Underflow is possible when converting “int128” to “uint128”.


**Recommendation** Use safe conversion.


~~<mark>�</mark>~~ <mark>�</mark>

15 **<mark>if</mark>** <mark>(</mark> **<mark>uint128</mark>** <mark>(delta.amount0())</mark> <mark><</mark> <mark>amount0Min</mark> <mark>||</mark> **<mark>uint128</mark>** <mark>(delta.amount1()</mark>

_<mark>�→</mark>_ <mark>)</mark> <mark><</mark> <mark>amount1Min)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

23 **<mark>if</mark>** <mark>(</mark> **<mark>uint128</mark>** <mark>(-delta.amount0())</mark> <mark>></mark> <mark>amount0Max</mark> <mark>||</mark> **<mark>uint128</mark>** <mark>(-delta.amount1</mark>

_<mark>�→</mark>_ <mark>())</mark> <mark>></mark> <mark>amount1Max)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-2** **Reported**


   - **Category** Procedural    - **Source** Locker.sol


**Description** Solidity permits junk in unused bits of narrow types.


**Recommendation** Explicitly clear unused buts of “locker” before storing.


~~<mark>�</mark>~~ <mark>�</mark>

14 <mark>tstore(LOCKER_SLOT,</mark> <mark>locker)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-3** **Reported**


   - **Category** Flaw    - **Source** Lock.sol


**Description** There is no check to ensure “msg.value” isn’t zero, while zero address has a


special meaning of “not locked”.


**Recommendation** Add an explicit check to ensure “msg.value” isn’t zero, or store an


additional bit, along with a locker’s address, to signal locked state.


~~<mark>�</mark>~~ <mark>�</mark>

14 <mark>Locker.set(</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


11


**CVF-4** **Reported**


    - **Category** Flaw    - **Source** Dispatcher.sol


**Description** This isn’t enforced.


**Recommendation** Perform an appropriate selector check to enforce this.


~~<mark>�</mark>~~ <mark>�</mark>

258 <mark>//</mark> <mark>should</mark> <mark>only</mark> <mark>call</mark> <mark>modifyLiquidities()</mark> <mark>to</mark> <mark>mint</mark> <mark>or</mark> <mark>increase</mark>

_<mark>�→</mark>_ <mark>liquidity</mark>

~~<mark>�</mark>~~ <mark>�</mark>


12


### **7 Moderate Issues**

**CVF-5** **Reported**


    - **Category** Unclear behavior    - **Source** CalldataDecoder.sol


**Description** There is no check to ensure “actions” is within “bytes”.


**Recommendation** Implement proper bounds checks.


~~<mark>�</mark>~~ <mark>�</mark>

30 <mark>actions.</mark> **<mark>length</mark>** <mark>:=</mark> <mark>calldataload(actionsPtr)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

34 <mark>actions.offset</mark> <mark>:=</mark> <mark>add(actionsPtr,</mark> <mark>0x20)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-6** **Reported**


    - **Category** Overflow/Underflow    - **Source** CalldataDecoder.sol


**Description** Underflow is possible here.


**Recommendation** Revert on underflow.


~~<mark>�</mark>~~ <mark>�</mark>

38 <mark>let</mark> <mark>relativeOffset</mark> <mark>:=</mark> <mark>sub(params.offset,</mark> <mark>_bytes.offset)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

259 <mark>relativeOffset</mark> <mark>:=</mark> <mark>sub(offset,</mark> <mark>_bytes.offset)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-7** **Reported**


    - **Category** Overflow/Underflow    - **Source** CalldataDecoder.sol


**Description** Overflow is possible here.


**Recommendation** Revert on overflow.


~~<mark>�</mark>~~ <mark>�</mark>

40 **<mark>if</mark>** <mark>lt(_bytes.</mark> **<mark>length</mark>** <mark>,</mark> <mark>add(params.</mark> **<mark>length</mark>** <mark>,</mark> <mark>relativeOffset))</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


13


**CVF-8** **Reported**


    - **Category** Unclear behavior    - **Source** CalldataDecoder.sol


**Description** There are no checks to ensure “swapParams” are within “params”.


**Recommendation** Implement proper bounds checks.


~~<mark>�</mark>~~ <mark>�</mark>

122 <mark>swapParams</mark> <mark>:=</mark> <mark>add(params.offset,</mark> <mark>calldataload(params.offset))</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

134 <mark>swapParams</mark> <mark>:=</mark> <mark>add(params.offset,</mark> <mark>calldataload(params.offset))</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

146 <mark>swapParams</mark> <mark>:=</mark> <mark>add(params.offset,</mark> <mark>calldataload(params.offset))</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

158 <mark>swapParams</mark> <mark>:=</mark> <mark>add(params.offset,</mark> <mark>calldataload(params.offset))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-9** **Reported**


    - **Category** Suboptimal    - **Source** PoolTicksCounter.sol


**Description** In other words, we don’t want to count the lowest of tickBefore and tickAfter,


but we do want to count the highest of them.


**Recommendation** Use this fact to simplify the function: set tickFrom = min(tickBefore,


tickAfter) + 1, tickTo = max(tickBefore, tickAfter), and then count bits from tickFrom to


tickTo.


~~<mark>�</mark>~~ <mark>�</mark>

24 <mark>///</mark> <mark>direction</mark> <mark>of</mark> <mark>the</mark> <mark>swap.</mark> <mark>If</mark> <mark>we</mark> <mark>are</mark> <mark>swapping</mark> <mark>upwards</mark> <mark>(tickAfter</mark> <mark>></mark>

_<mark>�→</mark>_ <mark>tickBefore)</mark> <mark>we</mark> <mark>don't</mark> <mark>want</mark> <mark>to</mark> <mark>count</mark> <mark>tickBefore</mark> <mark>but</mark> <mark>we</mark> <mark>do</mark>
<mark>///</mark> <mark>want</mark> <mark>to</mark> <mark>count</mark> <mark>tickAfter.</mark> <mark>The</mark> <mark>opposite</mark> <mark>is</mark> <mark>true</mark> <mark>if</mark> <mark>we</mark> <mark>are</mark> <mark>swapping</mark>

_<mark>�→</mark>_ <mark>downwards.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


14


**CVF-10** **Reported**


   - **Category** Suboptimal    - **Source** PoolTicksCounter.sol


**Description** The mask logic is only needed only on the first and last iteration. Performing


it on every iteration is inefficient.


**Recommendation** Refactor like this: if (cache.wordPosLower == cache.wordPosHigher) {


// Count the only word taking into account cache.bitPosLower and cache.bit\PosHigher


} else { // Count the first word taking into account cache.bitPosLower // Iterate through


middle words and count them completely // Count the last word taking into account


cache.bitPosHiger }


~~<mark>�</mark>~~ <mark>�</mark>

70 **<mark>uint256</mark>** <mark>mask</mark> <mark>=</mark> <mark>type(</mark> **<mark>uint256</mark>** <mark>).max</mark> <mark><<</mark> <mark>cache.bitPosLower;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

74 **<mark>if</mark>** <mark>(cache.wordPosLower</mark> <mark>==</mark> <mark>cache.wordPosHigher)</mark> <mark>{</mark>

<mark>mask</mark> <mark>=</mark> <mark>mask</mark> <mark>&</mark> <mark>(type(</mark> **<mark>uint256</mark>** <mark>).max</mark> <mark>>></mark> <mark>(255</mark> <mark>-</mark> <mark>cache.</mark>

_<mark>�→</mark>_ <mark>bitPosHigher));</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

79 **<mark>uint256</mark>** <mark>masked</mark> <mark>=</mark> <mark>bmLower</mark> <mark>&</mark> <mark>mask;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

83 <mark>mask</mark> <mark>=</mark> <mark>type(</mark> **<mark>uint256</mark>** <mark>).max;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-11** **Reported**


   - **Category** Suboptimal    - **Source** PoolTicksCounter.sol


**Description** This function is inefficient.


**Recommendation** Here is an efficient implementation: https://github.com/Vectorized/so

lady/blob/main/src/utils/LibBit.sol#L71-L82


~~<mark>�</mark>~~ <mark>�</mark>

97 **<mark>function</mark>** <mark>countOneBits(</mark> **<mark>uint256</mark>** <mark>x)</mark> **<mark>private</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>uint16</mark>** <mark>)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


15


**CVF-12** **Reported**


    - **Category** Unclear behavior    - **Source** IMulticall_v4.sol


**Description** It is unclear how a method could known whether it is called from “multicall”.


**Recommendation** Elaborate more on how to safely implement methods compatible with


multicall.


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>///</mark> <mark>@dev</mark> <mark>The</mark> <mark>`msg.value`</mark> <mark>should</mark> <mark>not</mark> <mark>be</mark> <mark>trusted</mark> <mark>for</mark> <mark>any</mark> <mark>method</mark>

_<mark>�→</mark>_ <mark>callable</mark> <mark>from</mark> <mark>multicall.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-13** **Reported**


    - **Category** Procedural    - **Source** DeltaResolver.sol


**Recommendation** This should be surrounded with an “unchecked” block to save gas and


to support the -(2^255) value.


~~<mark>�</mark>~~ <mark>�</mark>

59 <mark>amount</mark> <mark>=</mark> **<mark>uint256</mark>** <mark>(-_amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-14** **Reported**


    - **Category** Flaw    - **Source** ERC721Permit_v4.sol


**Description** Such TODOs are quite dangerous.


**Recommendation** Pass the URI as a constructor argument. Note that short


strings could be efficiently packed as bytes32 and stored in immutable variables:


https://gist.github.com/3sGgpQ8H/567354534170905e047b299286697e19


~~<mark>�</mark>~~ <mark>�</mark>

104 <mark>//</mark> <mark>TODO:</mark> <mark>to</mark> <mark>be</mark> <mark>implemented</mark> <mark>after</mark> <mark>audits</mark>
**<mark>function</mark>** <mark>tokenURI(</mark> **<mark>uint256</mark>** <mark>)</mark> **<mark>public</mark>** **<mark>pure</mark>** <mark>override</mark> **<mark>returns</mark>** <mark>(</mark> **<mark>string</mark>**

_<mark>�→</mark>_ **<mark>memory</mark>** <mark>)</mark> <mark>{</mark>
**<mark>return</mark>** <mark>"https://example.com";</mark>
<mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


16


**CVF-15** **Reported**


   - **Category** Suboptimal    - **Source** Multicall_v4.sol


**Description** This function is payable, but there is no clear way to distribute the ether,


provided along with the call among subcalls.


**Recommendation** Implement some mechanism for the subcalls to know how much in

coming ether is not yet “consumed” by previously executed subcalls, and to “consume”


this unconsumed ether.


~~<mark>�</mark>~~ <mark>�</mark>

10 **<mark>function</mark>** <mark>multicall(</mark> **<mark>bytes</mark>** <mark>[]</mark> <mark>calldata</mark> **<mark>data</mark>** <mark>)</mark> **<mark>public</mark>** **<mark>payable</mark>** <mark>override</mark>

_<mark>�→</mark>_ **<mark>returns</mark>** <mark>(</mark> **<mark>bytes</mark>** <mark>[]</mark> **<mark>memory</mark>** <mark>results)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-16** **Reported**


   - **Category** Procedural    - **Source** Multicall_v4.sol


**Description** Error message emitted here doesn’t include if index of the failed subcallm


which could make problem investigations harder.


**Recommendation** Wrap the raw message from a subcall into a error, and include ths


subcall index into this error as an extra parameter.


~~<mark>�</mark>~~ <mark>�</mark>

18 **<mark>revert</mark>** <mark>(add(result,</mark> <mark>0x20),</mark> <mark>mload(result))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-17** **Reported**


   - **Category** Unclear behavior    - **Source** Notifier.sol


**Description** There is no check to ensure “_subscriber” is not zero, i.e. that a subscription


for given token actually exists.


**Recommendation** Explicitly require “_subscriber” to be not zero.


~~<mark>�</mark>~~ <mark>�</mark>

47 <mark>ISubscriber</mark> <mark>_subscriber</mark> <mark>=</mark> <mark>subscriber[tokenId];</mark>

~~<mark>�</mark>~~ <mark>�</mark>


17


**CVF-18** **Reported**


    - **Category** Suboptimal    - **Source** ReentrancyLock.sol


**Description** This cannot properly handle situation when “msg.sender” is zero. While this


is very unlikely at the current time, future Ethereum updates could make this possible.


**Recommendation** Explicitly require “msg.sender” not not be zero or properly handle zero


“msg.sender”, e.g. by storing an extra bit along with the locker’s address in the same


storage slot.


~~<mark>�</mark>~~ <mark>�</mark>

12 <mark>Locker.set(</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-19** **Reported**


    - **Category** Procedural    - **Source** PositionManager.sol


**Description** There is no “_beforeModify” function anywhere around, nor calls to it.


**Recommendation** Remove this comment.


~~<mark>�</mark>~~ <mark>�</mark>

254 <mark>//</mark> <mark>_beforeModify</mark> <mark>is</mark> <mark>not</mark> <mark>called</mark> <mark>here</mark> <mark>because</mark> <mark>the</mark> <mark>tokenId</mark> <mark>is</mark> <mark>newly</mark>

_<mark>�→</mark>_ <mark>minted</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-20** **Reported**


    - **Category** Procedural    - **Source** Lock.sol


**Description** According to Solidity documentation (https://docs.solidity

lang.org/en/v0.8.26/contracts.html#modifiers): “The _ symbol can appear in the


modifier multiple times. Each occurrence is replaced with the function body, and the


function returns the return value of the final occurrence.” So using “_” twice in a modifier


effectively duplicates the function code.


**Recommendation** Refactor the modifier to use “_” only once.


~~<mark>�</mark>~~ <mark>�</mark>

15 <mark>_;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

19 <mark>_;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


18


### **8 Minor Issues**

**CVF-21** **Reported**


   - **Category** Procedural   - **Source** PositionConfig.sol


**Description** Consider specifying as “^0.8.0” unless there is something special regarding


this particular version.


**Recommendation** Also relevant for: PathKey.sol, Actions.sol, ActionConstants.sol,


ERC721PermitHash.sol, BipsLibrary.sol, Locker.sol, PoolTicksCounter.sol, Quoter.sol,


IV4Router.sol, IMulticall_v4.sol, ISubscriber.sol, INotifier.sol, IPositionManager.sol,


IQuoter.sol, ImmutableState.sol, SafeCallback.sol,BaseActionsRouter.sol, DeltaRe

solver.sol, EIP712_v4.sol, UnorderedNonce.sol, ERC721Permit_v4.sol,Multicall_v4.sol,


Notifier.sol, Permit2Forwarder.sol, PoolInitializer.sol, ReentrancyLock.sol, V4Router.sol,


PositionManager.sol, V4SwapRouter.sol, V3ToV4Migrator.sol, MigratorImmutables.sol,


Locker.sol, Callbacks.sol, Lock.sol, Dispatcher.sol, UniversalRouter.sol.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.24;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-22** **Reported**


   - **Category** Procedural   - **Source** PositionConfig.sol


**Description** Declaring a top-level structure in a file named after a library makes it harder


navigating through code.


**Recommendation** Put the structure declaration into the library or move it into a separate


file.


~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>struct</mark>** <mark>PositionConfig</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


19


**CVF-23** **Reported**


   - **Category** Suboptimal    - **Source** PositionConfig.sol


**Description** Is the assembly block below really significantly more efficient than the hash


expression in this comment?


**Recommendation** Replace assembly block with hash expression, if there are no significant


benefit in using assembly block.


~~<mark>�</mark>~~ <mark>�</mark>

57 <mark>//</mark> <mark>id</mark> <mark>=</mark> <mark>keccak256(abi.encodePacked(currency0,</mark> <mark>currency1,</mark> <mark>fee,</mark>

_<mark>�→</mark>_ <mark>tickSpacing,</mark> <mark>hooks,</mark> <mark>tickLower,</mark> <mark>tickUpper)))</mark> <mark>>></mark> <mark>1</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-24** **Reported**


   - **Category** Suboptimal    - **Source** PositionConfig.sol


**Description** This code is redundant, as Solidity permits junk in free memory https://

docs.soliditylang.org/en/v0.8.26/internals/layout_in_memory.html


**Recommendation** Remove this code.


~~<mark>�</mark>~~ <mark>�</mark>

70 <mark>//</mark> <mark>now</mark> <mark>clean</mark> <mark>the</mark> <mark>memory</mark> <mark>we</mark> <mark>used</mark>
<mark>mstore(add(fmp,</mark> <mark>0x40),</mark> <mark>0)</mark> <mark>//</mark> <mark>fmp+0x40</mark> <mark>held</mark> <mark>hooks</mark> <mark>(14</mark> <mark>bytes),</mark>

_<mark>�→</mark>_ <mark>tickLower,</mark> <mark>tickUpper</mark>
<mark>mstore(add(fmp,</mark> <mark>0x20),</mark> <mark>0)</mark> <mark>//</mark> <mark>fmp+0x20</mark> <mark>held</mark> <mark>currency1,</mark> <mark>fee,</mark>

_<mark>�→</mark>_ <mark>tickSpacing,</mark> <mark>hooks</mark> <mark>(6</mark> <mark>bytes)</mark>
<mark>mstore(fmp,</mark> <mark>0)</mark> <mark>//</mark> <mark>fmp</mark> <mark>held</mark> <mark>currency0</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-25** **Reported**


   - **Category** Procedural    - **Source** PathKey.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


20


**CVF-26** **Reported**


   - **Category** Procedural    - **Source** PathKey.sol


**Description** Declaring a top-level structure in a file named after a library makes it harder


navigating through code.


**Recommendation** Put the structure declaration into the library or move it into a separate


file.


~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>struct</mark>** <mark>PathKey</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-27** **Reported**


   - **Category** Procedural    - **Source** CalldataDecoder.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-28** **Reported**


   - **Category** Suboptimal    - **Source** CalldataDecoder.sol


**Recommendation** This error could be made more useful by adding certain parameters


into it.


~~<mark>�</mark>~~ <mark>�</mark>

12 <mark>error</mark> <mark>SliceOutOfBounds();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-29** **Reported**


   - **Category** Procedural    - **Source** Actions.sol


**Recommendation** This library could be turned into a enum.


~~<mark>�</mark>~~ <mark>�</mark>

6 **<mark>library</mark>** <mark>Actions</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


21


**CVF-30** **Reported**


   - **Category** Procedural    - **Source** ActionConstants.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-31** **Reported**


   - **Category** Procedural    - **Source** ActionConstants.sol


**Description** This comment is useless, as it just describes the constant value.


**Recommendation** Change the comment to describe the role of the constant.


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>///</mark> <mark>This</mark> <mark>value</mark> <mark>is</mark> <mark>equivalent</mark> <mark>to</mark> <mark>1<<255,</mark> <mark>i.e.</mark> <mark>a</mark> <mark>singular</mark> <mark>1</mark> <mark>in</mark> <mark>the</mark>

_<mark>�→</mark>_ <mark>most</mark> <mark>significant</mark> <mark>bit.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-32** **Reported**


   - **Category** Procedural    - **Source** ERC721PermitHash.sol


**Description** Solidity compiler is smart enough to precompute constant hash expressions.


**Recommendation** Use the hash expression instead of a hardcoded hash value.


~~<mark>�</mark>~~ <mark>�</mark>

5 <mark>///</mark> <mark>@dev</mark> <mark>Value</mark> <mark>is</mark> <mark>equal</mark> <mark>to</mark> <mark>keccak256("Permit(address</mark> <mark>spender,uint256</mark>

_<mark>�→</mark>_ <mark>tokenId,uint256</mark> <mark>nonce,uint256</mark> <mark>deadline)");</mark>
**<mark>bytes32</mark>** **<mark>constant</mark>** <mark>PERMIT_TYPEHASH</mark> <mark>=</mark>
<mark>0x49ecf333e5b8c95c40fdafc95c1ad136e8914a8fb55e9dc8bb01eaa83a2df9ad;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>///</mark> <mark>@dev</mark> <mark>Value</mark> <mark>is</mark> <mark>equal</mark> <mark>to</mark> <mark>keccak256("PermitForAll(address</mark> <mark>operator,</mark>

_<mark>�→</mark>_ <mark>bool</mark> <mark>approved,uint256</mark> <mark>nonce,uint256</mark> <mark>deadline)");</mark>
**<mark>bytes32</mark>** **<mark>constant</mark>** <mark>PERMIT_FOR_ALL_TYPEHASH</mark> <mark>=</mark>

10 <mark>0x6673cb397ee2a50b6b8401653d3638b4ac8b3db9c28aa6870ffceb7574ec2f76;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


22


**CVF-33** **Reported**


   - **Category** Procedural    - **Source** BipsLibrary.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-34** **Reported**


   - **Category** Suboptimal    - **Source** BipsLibrary.sol


**Recommendation** This error could be made more useful by adding certain parameters


into it.


~~<mark>�</mark>~~ <mark>�</mark>

10 <mark>error</mark> <mark>InvalidBips();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-35** **Reported**


   - **Category** Procedural    - **Source** BipsLibrary.sol


**Recommendation** Brackets around multiplication are redundant.


~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>return</mark>** <mark>(amount</mark> <mark>*</mark> <mark>bips)</mark> <mark>/</mark> <mark>BPS_DENOMINATOR;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-36** **Reported**


   - **Category** Overflow/Underflow    - **Source** BipsLibrary.sol


**Description** Phantom overflow is possible here, i.e. a situation when the final calculation


result would fit into the destination type, while some intermediary calculation overflows.


**Recommendation** Prevent phantom overflow is some way, for example in a way de

scribed here: https://medium.com/coinmonks/math-in-solidity-part-3-percents-and

proportions-4db014e080b1#4821


~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>return</mark>** <mark>(amount</mark> <mark>*</mark> <mark>bips)</mark> <mark>/</mark> <mark>BPS_DENOMINATOR;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


23


**CVF-37** **Reported**


   - **Category** Procedural    - **Source** Locker.sol


**Description** Solidity compiler is smart enough to precompute constant hash expressions.


**Recommendation** Use the hash expression instead of a hardcoded hash value.


~~<mark>�</mark>~~ <mark>�</mark>

7 <mark>//</mark> <mark>The</mark> <mark>slot</mark> <mark>holding</mark> <mark>the</mark> <mark>locker</mark> <mark>state,</mark> <mark>transiently.</mark> <mark>bytes32(uint256(</mark>

_<mark>�→</mark>_ <mark>keccak256("LockedBy"))</mark> <mark>-</mark> <mark>1)</mark>
**<mark>bytes32</mark>** **<mark>constant</mark>** <mark>LOCKED_BY_SLOT</mark> <mark>=</mark>
<mark>0x0aedd6bde10e3aa2adec092b02a3e3e805795516cda41f27aa145b8f300af87a;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-38** **Reported**


   - **Category** Procedural    - **Source** PoolTicksCounter.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-39** **Reported**


   - **Category** Procedural    - **Source** PoolTicksCounter.sol


**Description** The value “tickBefore / key.tickSpacing” is calculated twice.


**Recommendation** Calculate once and reuse.


~~<mark>�</mark>~~ <mark>�</mark>

35 **<mark>int16</mark>** <mark>wordPos</mark> <mark>=</mark> **<mark>int16</mark>** <mark>((tickBefore</mark> <mark>/</mark> <mark>key.tickSpacing)</mark> <mark>>></mark> <mark>8);</mark>
**<mark>uint8</mark>** <mark>bitPos</mark> <mark>=</mark> **<mark>uint8</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>((tickBefore</mark> <mark>/</mark> <mark>key.tickSpacing)</mark> <mark>%</mark> <mark>256));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


24


**CVF-40** **Reported**


   - **Category** Suboptimal    - **Source** PoolTicksCounter.sol


**Recommendation** Bitwise “AND” would be more efficient than reminder operator.


~~<mark>�</mark>~~ <mark>�</mark>

36 **<mark>uint8</mark>** <mark>bitPos</mark> <mark>=</mark> **<mark>uint8</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>((tickBefore</mark> <mark>/</mark> <mark>key.tickSpacing)</mark> <mark>%</mark> <mark>256));</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

39 **<mark>uint8</mark>** <mark>bitPosAfter</mark> <mark>=</mark> **<mark>uint8</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>((tickAfter</mark> <mark>/</mark> <mark>key.tickSpacing)</mark> <mark>%</mark>

_<mark>�→</mark>_ <mark>256));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-41** **Reported**


   - **Category** Procedural    - **Source** PoolTicksCounter.sol


**Description** The value “tickAfter / key.tickSpacing” is calculated twice.


**Recommendation** Calculate once and reuse.


~~<mark>�</mark>~~ <mark>�</mark>

38 **<mark>int16</mark>** <mark>wordPosAfter</mark> <mark>=</mark> **<mark>int16</mark>** <mark>((tickAfter</mark> <mark>/</mark> <mark>key.tickSpacing)</mark> <mark>>></mark> <mark>8);</mark>
**<mark>uint8</mark>** <mark>bitPosAfter</mark> <mark>=</mark> **<mark>uint8</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>((tickAfter</mark> <mark>/</mark> <mark>key.tickSpacing)</mark> <mark>%</mark>

_<mark>�→</mark>_ <mark>256));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-42** **Reported**


   - **Category** Procedural    - **Source** SafeCast.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


25


**CVF-43** **Reported**


   - **Category** Procedural   - **Source** SafeCast.sol


**Description** Such TODOs are quite dangerous.


**Recommendation** Don’t forget to resolve it.


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>///</mark> <mark>TODO</mark> <mark>after</mark> <mark>audits</mark> <mark>move</mark> <mark>this</mark> <mark>function</mark> <mark>to</mark> <mark>core's</mark> <mark>SafeCast.sol!</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-44** **Reported**


   - **Category** Procedural   - **Source** SafeCast.sol


**Description** The library name doesn’t match the file name.


**Recommendation** Rename ether the library of the file.


~~<mark>�</mark>~~ <mark>�</mark>

9 **<mark>library</mark>** <mark>SafeCastTemp</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-45** **Reported**


   - **Category** Procedural   - **Source** SlippageCheck.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-46** **Reported**


   - **Category** Procedural   - **Source** SlippageCheck.sol


**Description** The library name doesn’t match the file name.


**Recommendation** Remane either the library of the file.


~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>library</mark>** <mark>SlippageCheckLibrary</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


26


**CVF-47** **Reported**


   - **Category** Suboptimal    - **Source** SlippageCheck.sol


**Recommendation** These errors could be made more useful be adding certain parameters


into them.


~~<mark>�</mark>~~ <mark>�</mark>

9 <mark>error</mark> <mark>MaximumAmountExceeded();</mark>

10 <mark>error</mark> <mark>MinimumAmountInsufficient();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-48** **Reported**


   - **Category** Procedural    - **Source** SlippageCheck.sol


**Description** The expressions “delta.amount0()” and “delta.amount1()” are are calculated


twice.


**Recommendation** Calculate once and reuse.


~~<mark>�</mark>~~ <mark>�</mark>

33 <mark>delta.amount0()</mark> <mark><</mark> <mark>0</mark> <mark>&&</mark> <mark>amount0Max</mark> <mark><</mark> **<mark>uint128</mark>** <mark>(-delta.amount0())</mark>

<mark>||</mark> <mark>delta.amount1()</mark> <mark><</mark> <mark>0</mark> <mark>&&</mark> <mark>amount1Max</mark> <mark><</mark> **<mark>uint128</mark>** <mark>(-delta.amount1())</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-49** **Reported**


   - **Category** Procedural    - **Source** Quoter.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-50** **Reported**


   - **Category** Procedural    - **Source** Quoter.sol


**Recommendation** This import should be grouped together with other Uniswap imports.


~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>import</mark>** <mark>{StateLibrary}</mark> <mark>from</mark> <mark>"@uniswap/v4-core/src/libraries/</mark>

_<mark>�→</mark>_ <mark>StateLibrary.sol";</mark>

~~<mark>�</mark>~~ <mark>�</mark>


27


**CVF-51** **Reported**


    - **Category** Procedural    - **Source** Quoter.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.


~~<mark>�</mark>~~ <mark>�</mark>

55 **<mark>constructor</mark>** <mark>(IPoolManager</mark> <mark>_poolManager)</mark> <mark>SafeCallback(_poolManager)</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-52** **Reported**


    - **Category** Suboptimal    - **Source** Quoter.sol


**Recommendation** Just assign “params.exactAmount” to “cache.prevAmount” before the


loop, to make this ternary operator unnecessary.


~~<mark>�</mark>~~ <mark>�</mark>

176 <mark>-</mark> **<mark>int256</mark>** <mark>(</mark> **<mark>int128</mark>** <mark>(i</mark> <mark>==</mark> <mark>0</mark> <mark>?</mark> <mark>params.exactAmount</mark> <mark>:</mark> <mark>cache.prevAmount)),</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-53** **Reported**


    - **Category** Procedural    - **Source** IV4Router.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-54** **Reported**


    - **Category** Suboptimal    - **Source** IV4Router.sol


**Recommendation** These errors could be made more useful by adding certain parameters


into them.


~~<mark>�</mark>~~ <mark>�</mark>

12 <mark>error</mark> <mark>V4TooLittleReceived();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

14 <mark>error</mark> <mark>V4TooMuchRequested();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


28


**CVF-55** **Reported**


   - **Category** Procedural    - **Source** IEIP712_v4.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-56** **Reported**


   - **Category** Procedural    - **Source** IMulticall_v4.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-57** **Reported**


   - **Category** Suboptimal    - **Source** IPositionManager.sol


**Recommendation** This error could be made more useful by adding certain parameters


into it.


~~<mark>�</mark>~~ <mark>�</mark>

12 <mark>error</mark> <mark>DeadlinePassed();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-58** **Reported**


   - **Category** Procedural    - **Source** IERC721Permit_v4.sol


**Description** Specifying a compiler version range without an upper bound is a bad practice,


as it is impossible to guarantee compatibility with future major releases.


**Recommendation** Specify as “^0.7.0 || ^0.8.0’, or as “^0.7.5 || ^0.8.0” is there is something


special regarding this particular version.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.7.5;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


29


**CVF-59** **Reported**


   - **Category** Procedural    - **Source** IERC721Permit_v4.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.7.5;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-60** **Reported**


   - **Category** Procedural    - **Source** IQuoter.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-61** **Reported**


   - **Category** Suboptimal    - **Source** IQuoter.sol


**Recommendation** These errors could be made more useful by adding certain parameters


into them.


~~<mark>�</mark>~~ <mark>�</mark>

14 <mark>error</mark> <mark>InvalidLockCaller();</mark>
<mark>error</mark> <mark>InvalidQuoteBatchParams();</mark>
<mark>error</mark> <mark>InsufficientAmountOut();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


30


**CVF-62** **Reported**


   - **Category** Suboptimal    - **Source** IQuoter.sol


**Recommendation** It would be more efficient to return a single array of structs with three


fields, rather than three parallel arrays.


~~<mark>�</mark>~~ <mark>�</mark>

65 **<mark>int128</mark>** <mark>[]</mark> **<mark>memory</mark>** <mark>deltaAmounts,</mark>
**<mark>uint160</mark>** <mark>[]</mark> **<mark>memory</mark>** <mark>sqrtPriceX96AfterList,</mark>
**<mark>uint32</mark>** <mark>[]</mark> **<mark>memory</mark>** <mark>initializedTicksLoadedList</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

95 **<mark>int128</mark>** <mark>[]</mark> **<mark>memory</mark>** <mark>deltaAmounts,</mark>
**<mark>uint160</mark>** <mark>[]</mark> **<mark>memory</mark>** <mark>sqrtPriceX96AfterList,</mark>
**<mark>uint32</mark>** <mark>[]</mark> **<mark>memory</mark>** <mark>initializedTicksLoadedList</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-63** **Reported**


   - **Category** Procedural    - **Source** ImmutableState.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-64** **Reported**


   - **Category** Procedural    - **Source** SafeCallback.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.


~~<mark>�</mark>~~ <mark>�</mark>

11 **<mark>constructor</mark>** <mark>(IPoolManager</mark> <mark>_poolManager)</mark> <mark>ImmutableState(_poolManager)</mark>

_<mark>�→</mark>_ <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


31


**CVF-65** **Reported**


   - **Category** Suboptimal    - **Source** SafeCallback.sol


**Recommendation** The “by” preposition looks redundant here, as “onlyPoolManager” would


sound more conventional.


~~<mark>�</mark>~~ <mark>�</mark>

13 **<mark>modifier</mark>** <mark>onlyByPoolManager()</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-66** **Reported**


   - **Category** Suboptimal    - **Source** BaseActionsRouter.sol


**Recommendation** This error could be made more useful by adding certain parameters


into it.


~~<mark>�</mark>~~ <mark>�</mark>

16 <mark>error</mark> <mark>InputLengthMismatch();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-67** **Reported**


   - **Category** Procedural    - **Source** BaseActionsRouter.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.


~~<mark>�</mark>~~ <mark>�</mark>

21 **<mark>constructor</mark>** <mark>(IPoolManager</mark> <mark>_poolManager)</mark> <mark>SafeCallback(_poolManager)</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-68** **Reported**


   - **Category** Suboptimal    - **Source** BaseActionsRouter.sol


**Recommendation** Explicit conversion to “uint256” is redundant.


~~<mark>�</mark>~~ <mark>�</mark>

44 **<mark>uint256</mark>** <mark>action</mark> <mark>=</mark> **<mark>uint256</mark>** <mark>(</mark> **<mark>uint8</mark>** <mark>(actions[actionIndex]));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


32


**CVF-69** **Reported**


    - **Category** Readability    - **Source** DeltaResolver.sol


**Recommendation** Should be “else return”.


~~<mark>�</mark>~~ <mark>�</mark>

79 **<mark>return</mark>** <mark>amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

87 **<mark>return</mark>** <mark>amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

101 **<mark>return</mark>** <mark>amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-70** **Reported**


    - **Category** Procedural    - **Source** EIP712_v4.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-71** **Reported**


    - **Category** Procedural    - **Source** EIP712_v4.sol


**Description** Solidity compiler is smart enough to precompute constant hash expressions.


**Recommendation** Use the hash expression instead of a hardcoded hash value.


~~<mark>�</mark>~~ <mark>�</mark>

18 <mark>///</mark> <mark>@dev</mark> <mark>equal</mark> <mark>to</mark> <mark>keccak256("EIP712Domain(string</mark> <mark>name,uint256</mark>

_<mark>�→</mark>_ <mark>chainId,address</mark> <mark>verifyingContract)")</mark>
**<mark>bytes32</mark>** **<mark>private</mark>** **<mark>constant</mark>** <mark>_TYPE_HASH</mark> <mark>=</mark>

20 <mark>0x8cad95687ba82c2ce50e74f7b754645e5117c3a5bec8151c0726d5857980a866;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


33


**CVF-72** **Reported**


    - **Category** Procedural    - **Source** ERC721Permit_v4.sol


**Description** We didn’t review this file.


~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>import</mark>** <mark>{ERC721}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC721.sol";</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-73** **Reported**


    - **Category** Procedural    - **Source** ERC721Permit_v4.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.


~~<mark>�</mark>~~ <mark>�</mark>

18 **<mark>constructor</mark>** <mark>(</mark> **<mark>string</mark>** **<mark>memory</mark>** <mark>name_,</mark> **<mark>string</mark>** **<mark>memory</mark>** <mark>symbol_)</mark> <mark>ERC721(name_</mark>

_<mark>�→</mark>_ <mark>,</mark> <mark>symbol_)</mark> <mark>EIP712_v4(name_)</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-74** **Reported**


    - **Category** Documentation    - **Source** ERC721Permit_v4.sol


**Description** It is unclear what this comment is about.


**Recommendation** Remove or rephrase the comment.


~~<mark>�</mark>~~ <mark>�</mark>

77 <mark>///</mark> <mark>The</mark> <mark>zero</mark> <mark>address</mark> <mark>indicates</mark> <mark>there</mark> <mark>is</mark> <mark>no</mark> <mark>approved</mark> <mark>address</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-75** **Reported**


    - **Category** Suboptimal    - **Source** ERC721Permit_v4.sol


**Description** This function is too simple to be extracted.


**Recommendation** Remove the function and inline the check.


~~<mark>�</mark>~~ <mark>�</mark>

100 **<mark>function</mark>** <mark>_checkNoSelfPermit(</mark> **<mark>address</mark>** <mark>owner,</mark> **<mark>address</mark>** <mark>permitted)</mark>

_<mark>�→</mark>_ **<mark>internal</mark>** **<mark>pure</mark>** <mark>{</mark>
**<mark>if</mark>** <mark>(owner</mark> <mark>==</mark> <mark>permitted)</mark> **<mark>revert</mark>** <mark>NoSelfPermit();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


34


**CVF-76** **Reported**


   - **Category** Procedural    - **Source** Multicall_v4.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-77** **Reported**


   - **Category** Procedural    - **Source** Notifier.sol


**Recommendation** This TODO should be resolved or removed.


~~<mark>�</mark>~~ <mark>�</mark>

11 <mark>///</mark> <mark>TODO:</mark> <mark>Use</mark> <mark>CustomRevert</mark> <mark>library</mark> <mark>when</mark> <mark>it</mark> <mark>supports</mark> <mark>subcontext's</mark>

_<mark>�→</mark>_ <mark>addresss</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-78** **Reported**


   - **Category** Suboptimal    - **Source** Notifier.sol


**Recommendation** This error could be made more useful by adding the token ID as a


parameter.


~~<mark>�</mark>~~ <mark>�</mark>

16 <mark>error</mark> <mark>AlreadySubscribed(</mark> **<mark>address</mark>** <mark>subscriber);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-79** **Reported**


   - **Category** Procedural    - **Source** Notifier.sol


**Recommendation** The parameters of these events should be indexed.


~~<mark>�</mark>~~ <mark>�</mark>

18 **<mark>event</mark>** <mark>Subscribed(</mark> **<mark>uint256</mark>** <mark>tokenId,</mark> **<mark>address</mark>** <mark>subscriber);</mark>
**<mark>event</mark>** <mark>Unsubscribed(</mark> **<mark>uint256</mark>** <mark>tokenId,</mark> **<mark>address</mark>** <mark>subscriber);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


35


**CVF-80** **Reported**


   - **Category** Bad naming    - **Source** Notifier.sol


**Recommendation** Events are usually named via nouns, such as “Subscription” or “Un

subscription”.


~~<mark>�</mark>~~ <mark>�</mark>

18 **<mark>event</mark>** <mark>Subscribed(</mark> **<mark>uint256</mark>** <mark>tokenId,</mark> **<mark>address</mark>** <mark>subscriber);</mark>
**<mark>event</mark>** <mark>Unsubscribed(</mark> **<mark>uint256</mark>** <mark>tokenId,</mark> **<mark>address</mark>** <mark>subscriber);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-81** **Reported**


   - **Category** Readability    - **Source** Notifier.sol


**Recommendation** This value could be rendered as “0.01e4”.


~~<mark>�</mark>~~ <mark>�</mark>

26 **<mark>uint256</mark>** **<mark>private</mark>** **<mark>constant</mark>** <mark>BLOCK_LIMIT_BPS</mark> <mark>=</mark> <mark>100;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-82** **Reported**


   - **Category** Bad datatype    - **Source** Notifier.sol


**Recommendation** The type for the “newSubscriber” argument should be “ISubscriber”.


~~<mark>�</mark>~~ <mark>�</mark>

30 **<mark>function</mark>** <mark>_subscribe(</mark> **<mark>uint256</mark>** <mark>tokenId,</mark> <mark>PositionConfig</mark> **<mark>memory</mark>** <mark>config,</mark>

_<mark>�→</mark>_ **<mark>address</mark>** <mark>newSubscriber,</mark> **<mark>bytes</mark>** **<mark>memory</mark>** **<mark>data</mark>** <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


36


**CVF-83** **Reported**


   - **Category** Procedural    - **Source** Notifier.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.


~~<mark>�</mark>~~ <mark>�</mark>

38 **<mark>try</mark>** <mark>ISubscriber(newSubscriber).notifySubscribe(tokenId,</mark> <mark>config,</mark> **<mark>data</mark>**

_<mark>�→</mark>_ <mark>)</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

51 **<mark>try</mark>** <mark>_subscriber.notifyUnsubscribe{</mark> **<mark>gas</mark>** <mark>:</mark> <mark>subscriberGasLimit}(tokenId,</mark>

_<mark>�→</mark>_ <mark>config,</mark> **<mark>data</mark>** <mark>)</mark> <mark>{}</mark> **<mark>catch</mark>** <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

59 **<mark>try</mark>** <mark>_subscriber.notifyModifyLiquidity(tokenId,</mark> <mark>config,</mark>

_<mark>�→</mark>_ <mark>liquidityChange)</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

67 **<mark>try</mark>** <mark>_subscriber.notifyTransfer(tokenId,</mark> <mark>previousOwner,</mark> <mark>newOwner)</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-84** **Reported**


   - **Category** Unclear behavior    - **Source** Notifier.sol


**Description** This event is emitted even if there were no subscription.


~~<mark>�</mark>~~ <mark>�</mark>

54 **<mark>emit</mark>** <mark>Unsubscribed(tokenId,</mark> **<mark>address</mark>** <mark>(_subscriber));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-85** **Reported**


   - **Category** Bad naming    - **Source** PoolInitializer.sol


**Description** The semantics of the returned values is unclear.


**Recommendation** Give a descriptive name to the returned value and/or explain in a


documentation comment.


~~<mark>�</mark>~~ <mark>�</mark>

11 **<mark>returns</mark>** <mark>(</mark> **<mark>int24</mark>** <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


37


**CVF-86** **Reported**


   - **Category** Procedural    - **Source** V4Router.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use consistent version requirements across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-87** **Reported**


   - **Category** Procedural    - **Source** V4Router.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.


~~<mark>�</mark>~~ <mark>�</mark>

31 **<mark>constructor</mark>** <mark>(IPoolManager</mark> <mark>_poolManager)</mark> <mark>BaseActionsRouter(</mark>

_<mark>�→</mark>_ <mark>_poolManager)</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-88** **Reported**


   - **Category** Procedural    - **Source** PositionManager.sol


**Description** We didn’t review these files.


~~<mark>�</mark>~~ <mark>�</mark>

14 **<mark>import</mark>** <mark>{SafeTransferLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/SafeTransferLib.sol</mark>

_<mark>�→</mark>_ <mark>";</mark>
**<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC20.sol";</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-89** **Reported**


   - **Category** Suboptimal    - **Source** PositionManager.sol


**Recommendation** This variable doesn’t need to be public.


~~<mark>�</mark>~~ <mark>�</mark>

56 **<mark>uint256</mark>** **<mark>public</mark>** <mark>nextTokenId</mark> <mark>=</mark> <mark>1;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


38


**CVF-90** **Reported**


    - **Category** Procedural    - **Source** PositionManager.sol


**Recommendation** It is a good practice to put a comment into an empty bloc to explain


why the block is empty.


~~<mark>�</mark>~~ <mark>�</mark>

64 <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-91** **Reported**


    - **Category** Unclear behavior    - **Source** PositionManager.sol


**Description** When called not under lock, this function silently returns zero address.


**Recommendation** Revert or return the real message sender when called not under lock.


~~<mark>�</mark>~~ <mark>�</mark>

133 **<mark>function</mark>** <mark>msgSender()</mark> **<mark>public</mark>** **<mark>view</mark>** <mark>override</mark> **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>)</mark> <mark>{</mark>

**<mark>return</mark>** <mark>_getLocker();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-92** **Reported**


    - **Category** Unclear behavior    - **Source** PositionManager.sol


**Description** This function should return the minted token ID.


~~<mark>�</mark>~~ <mark>�</mark>

238 **<mark>function</mark>** <mark>_mint(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-93** **Reported**


    - **Category** Suboptimal    - **Source** PositionManager.sol


**Recommendation** The type conversion is redundant here, as Solidity compiler would


anyway do it automatically.


~~<mark>�</mark>~~ <mark>�</mark>

268 **<mark>uint256</mark>** <mark>liquidity</mark> <mark>=</mark> **<mark>uint256</mark>** <mark>(getPositionLiquidity(tokenId,</mark> <mark>config));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


39


**CVF-94** **Reported**


    - **Category** Procedural    - **Source** PositionManager.sol


**Description** The comment doesn’t add any information.


**Recommendation** Remove the comment.


~~<mark>�</mark>~~ <mark>�</mark>

278 <mark>//</mark> <mark>Burn</mark> <mark>the</mark> <mark>token.</mark>
<mark>_burn(tokenId);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-95** **Reported**


    - **Category** Procedural    - **Source** PositionManager.sol


**Recommendation** This TODO should be either resolved or removed.


~~<mark>�</mark>~~ <mark>�</mark>

353 <mark>//</mark> <mark>TODO:</mark> <mark>currency</mark> <mark>is</mark> <mark>guaranteed</mark> <mark>to</mark> <mark>not</mark> <mark>be</mark> <mark>eth</mark> <mark>so</mark> <mark>the</mark> <mark>native</mark> <mark>check</mark> <mark>in</mark>

_<mark>�→</mark>_ <mark>transfer</mark> <mark>is</mark> <mark>not</mark> <mark>optimal.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-96** **Reported**


    - **Category** Procedural    - **Source** V4SwapRouter.sol


**Description** We didn’t review these files.


~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>import</mark>** <mark>{UniswapImmutables}</mark> <mark>from</mark> <mark>'../UniswapImmutables.sol';</mark>
**<mark>import</mark>** <mark>{Permit2Payments}</mark> <mark>from</mark> <mark>'../../Permit2Payments.sol';</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-97** **Reported**


    - **Category** Bad datatype    - **Source** V4SwapRouter.sol


**Recommendation** The argument type should be “IPoolManager”.


~~<mark>�</mark>~~ <mark>�</mark>

12 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_poolManager)</mark> <mark>V4Router(IPoolManager(_poolManager</mark>

_<mark>�→</mark>_ <mark>))</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


40


**CVF-98** **Reported**


   - **Category** Procedural    - **Source** MigratorImmutables.sol


**Description** Declaring a top-level struct in a file named after a contract makes it harder


navigating through code.


**Recommendation** Put the struct declaration into the contract or move it into a separate


file.


~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>struct</mark>** <mark>MigratorParameters</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-99** **Reported**


   - **Category** Bad datatype    - **Source** MigratorImmutables.sol


**Recommendation** The type for this field should be “INonfungiblePositionManager”.


~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>address</mark>** <mark>v3PositionManager;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-100** **Reported**


   - **Category** Bad datatype    - **Source** MigratorImmutables.sol


**Recommendation** The type for this field should be “IPositionManager”.


~~<mark>�</mark>~~ <mark>�</mark>

9 **<mark>address</mark>** <mark>v4PositionManager;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-101** **Reported**


   - **Category** Procedural    - **Source** Locker.sol


**Description** Solidity compiler is smart enough to precompute constant hash expressions.


**Recommendation** Use the hash expression instead of a hardcoded hash value.


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>//</mark> <mark>The</mark> <mark>slot</mark> <mark>holding</mark> <mark>the</mark> <mark>locker</mark> <mark>state,</mark> <mark>transiently.</mark> <mark>bytes32(uint256(</mark>

_<mark>�→</mark>_ <mark>keccak256("Locker"))</mark> <mark>-</mark> <mark>1)</mark>
**<mark>bytes32</mark>** **<mark>constant</mark>** <mark>LOCKER_SLOT</mark> <mark>=</mark>

10 <mark>0x0e87e1788ebd9ed6a7e63c70a374cd3283e41cad601d21fbe27863899ed4a708;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


41


**CVF-102** **Reported**


   - **Category** Documentation    - **Source** Callbacks.sol


**Description** This contract actually implements functionality defined by a particular ERC,


namely ERC-165.


**Recommendation** Rephrase comment.


~~<mark>�</mark>~~ <mark>�</mark>

6 <mark>///</mark> <mark>@title</mark> <mark>ERC</mark> <mark>Callback</mark> <mark>Support</mark>
<mark>///</mark> <mark>@notice</mark> <mark>Implements</mark> <mark>various</mark> <mark>functions</mark> <mark>introduced</mark> <mark>by</mark> <mark>a</mark> <mark>variety</mark> <mark>of</mark>

_<mark>�→</mark>_ <mark>ERCs</mark> <mark>for</mark> <mark>security</mark> <mark>reasons.</mark>
<mark>///</mark> <mark>All</mark> <mark>are</mark> <mark>called</mark> <mark>by</mark> <mark>external</mark> <mark>contracts</mark> <mark>to</mark> <mark>ensure</mark> <mark>that</mark> <mark>this</mark>

_<mark>�→</mark>_ <mark>contract</mark> <mark>safely</mark> <mark>supports</mark> <mark>the</mark> <mark>ERC</mark> <mark>in</mark> <mark>question.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-103** **Reported**


   - **Category** Procedural    - **Source** Dispatcher.sol


**Description** We didn’t review these files.


~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>import</mark>** <mark>{V2SwapRouter}</mark> <mark>from</mark> <mark>'../modules/uniswap/v2/V2SwapRouter.sol';</mark>
**<mark>import</mark>** <mark>{V3SwapRouter}</mark> <mark>from</mark> <mark>'../modules/uniswap/v3/V3SwapRouter.sol';</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>import</mark>** <mark>{BytesLib}</mark> <mark>from</mark> <mark>'../modules/uniswap/v3/BytesLib.sol';</mark>
**<mark>import</mark>** <mark>{Payments}</mark> <mark>from</mark> <mark>'../modules/Payments.sol';</mark>
**<mark>import</mark>** <mark>{PaymentsImmutables}</mark> <mark>from</mark> <mark>'../modules/PaymentsImmutables.sol'</mark>

_<mark>�→</mark>_ <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

12 **<mark>import</mark>** <mark>{Commands}</mark> <mark>from</mark> <mark>'../libraries/Commands.sol';</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-104** **Reported**


   - **Category** Procedural    - **Source** Dispatcher.sol


**Recommendation** This file could be imported as “./Callbacks.sol”.


~~<mark>�</mark>~~ <mark>�</mark>

11 **<mark>import</mark>** <mark>{Callbacks}</mark> <mark>from</mark> <mark>'../base/Callbacks.sol';</mark>

~~<mark>�</mark>~~ <mark>�</mark>


42


**CVF-105** **Reported**


    - **Category** Suboptimal    - **Source** Dispatcher.sol


**Description** Conversion from “bytes1” to “uint8” involves a shift operation.


**Recommendation** Consider passing the comment type as “uint8” to avoid shifting.


~~<mark>�</mark>~~ <mark>�</mark>

36 **<mark>uint256</mark>** <mark>command</mark> <mark>=</mark> **<mark>uint8</mark>** <mark>(commandType</mark> <mark>&</mark> <mark>Commands.COMMAND_TYPE_MASK);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-106** **Reported**


    - **Category** Suboptimal    - **Source** Dispatcher.sol


**Description** Indentation doesn’t suggest, that the comment belongs to the “else” statement


below.


**Recommendation** Put the comment after the “else” statement like this: } else { // 008 <=


command < 0x10


~~<mark>�</mark>~~ <mark>�</mark>

135 <mark>//</mark> <mark>0x08</mark> <mark><=</mark> <mark>command</mark> <mark><</mark> <mark>0x10</mark>
<mark>}</mark> **<mark>else</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

220 <mark>//</mark> <mark>0x10</mark> <mark><=</mark> <mark>command</mark> <mark><</mark> <mark>0x18</mark>
<mark>}</mark> **<mark>else</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-107** **Reported**


    - **Category** Procedural    - **Source** Dispatcher.sol


**Recommendation** This check should be done earlier, before obtaining the token ID.


~~<mark>�</mark>~~ <mark>�</mark>

245 **<mark>if</mark>** <mark>(!isValidAction(selector))</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


43


**CVF-108** **Reported**


   - **Category** Procedural    - **Source** UniversalRouter.sol


**Description** We didn’t review these files.


~~<mark>�</mark>~~ <mark>�</mark>

6 **<mark>import</mark>** <mark>{RouterParameters}</mark> <mark>from</mark> <mark>'./base/RouterImmutables.sol';</mark>
**<mark>import</mark>** <mark>{PaymentsImmutables,</mark> <mark>PaymentsParameters}</mark> <mark>from</mark> <mark>'./modules/</mark>

_<mark>�→</mark>_ <mark>PaymentsImmutables.sol';</mark>
**<mark>import</mark>** <mark>{UniswapImmutables,</mark> <mark>UniswapParameters}</mark> <mark>from</mark> <mark>'./modules/</mark>

_<mark>�→</mark>_ <mark>uniswap/UniswapImmutables.sol';</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

10 **<mark>import</mark>** <mark>{Commands}</mark> <mark>from</mark> <mark>'./libraries/Commands.sol';</mark>
**<mark>import</mark>** <mark>{IUniversalRouter}</mark> <mark>from</mark> <mark>'./interfaces/IUniversalRouter.sol';</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-109** **Reported**


   - **Category** Procedural    - **Source** UniversalRouter.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.


~~<mark>�</mark>~~ <mark>�</mark>

27 <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


44


dmitry@abdkconsulting.com


<u>[twitter.com/ABDKconsulting](https://twitter.com/ABDKconsulting)</u>



<u>[abdk.consulting](https://abdk.consulting/)</u>


<u>[linkedin.com/company/abdk-consulting](https://linkedin.com/company/abdk-consulting)</u>


