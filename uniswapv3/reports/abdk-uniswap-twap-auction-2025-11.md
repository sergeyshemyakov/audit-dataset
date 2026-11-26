## v. 1.0 Uniswap

# TWAP Auction

## 14th November 2025


### **Contents**

**1** **Changelog** **5**


**2** **Summary** **6**


**3** **System** **overview** **7**


**4** **Methodology** **10**


**5** **Our** **findings** **11**


**6** **Major** **Issues** **12**


CVF-1. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12


CVF-2. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12


**7** **Moderate** **Issues** **13**


CVF-3. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-4. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-5. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


CVF-6. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


CVF-7. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


CVF-8. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15


CVF-9. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15


CVF-10. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15


CVF-11. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-12. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-13. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-14. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-15. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-16. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-17. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-18. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-19. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-20. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19


**8** **Recommendations** **20**


CVF-21. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-22. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-23. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-24. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-25. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-26. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-27. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-28. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-29. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-30. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-31. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-32. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-33. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-34. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-35. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-36. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-37. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-38. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-39. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-40. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-41. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-42. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-43. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-44. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-45. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-46. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-47. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-48. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-49. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-50. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-51. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-52. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-53. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-54. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-55. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-56. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-57. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-58. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-59. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-60. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-61. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-62. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-63. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


CVF-64. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


CVF-65. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


CVF-66. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33


CVF-67. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33


CVF-68. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33


CVF-69. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-70. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-71. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-72. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-73. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-74. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-75. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-76. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-77. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-78. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-79. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-80. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37


CVF-81. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37


### **1 Changelog**

# Date Author Description


0.1 14.11.25 A. Zveryanskaya Initial Draft


0.2 14.11.25 A. Zveryanskaya Minor revision


1.0 14.11.25 A. Zveryanskaya Release



5


### **2 Summary**

**All** **modifications** **to** **this** **document** **are** **prohibited.** **Violators** **will** **be** **prosecuted** **to** **the**


**full** **extent** **of** **the** **U.S.** **law.**


This document presents the results of a smart contract audit performed by ABDK

Consulting for Uniswap, specifically for their TWAP Auction system. The audit was


conducted between 20th October and 14th November 2025 by Mikhail Vladimirov and


Dmitry Khovratovich. The primary objective of this audit was to assess the security,


correctness, and efficiency of the TWAP auction mechanism, with particular focus on the


pricing logic, bid processing, checkpoint management, and token distribution


mechanisms.


Our conclusion is that the system demonstrates a reasonable level of maturity, with


well-structured contract architecture and comprehensive functionality. The codebase


leverages established third-party libraries from Solady and Uniswap v4-core, indicating


adherence to industry best practices. However, several critical areas required attention to


ensure the system operates as intended under all conditions.


Our examination revealed two major issues that required immediate attention. The first

major finding CVF-1 identified a flaw in the Auction.sol contract where setting the


clearing price to the minimum clearing price could result in incorrect calculation of the


demand above the clearing price. This issue was particularly concerning as it affects the


core auction mechanics. The second major issue CVF-2 found in
CheckpointStorage.sol revealed unclear behavior where there was no validation to


ensure that new checkpoint block numbers are higher than the last checkpointed block,


potentially leading to checkpoint overwrites or non-monotonic ordering. Both issues have


been addressed by the development team.


Beyond these major findings, we identified several moderate issues related to scalability


concerns with loop iterations that could potentially exceed block gas limits, suboptimal


number format conversions throughout the codebase, and various efficiency


improvements in the fixed-point arithmetic implementations. Overall, with the major


issues resolved the system demonstrates solid engineering and is approaching


production readiness.


**It** **is** **important** **to** **note** **that** **a** **security** **audit** **is** **not** **a** **guarantee** **of** **absolute** **security** **but**


**rather** **a** **snapshot** **of** **the** **system’s** **security** **posture** **at** **a** **specific** **point** **in** **time.** **While** **we**


**strive** **to** **uncover** **all** **potential** **issues,** **the** **evolving** **nature** **of** **blockchain** **technology** **and**


**DeFi** **means** **new** **vulnerabilities** **can** **emerge.**


6


### **3 System overview**

This section provides a high-level overview of the TWAP Auction system developed by


Uniswap. The System implements a time-weighted average price auction mechanism


designed to facilitate fair and efficient token distribution. The primary purpose is to enable


projects to conduct token sales through a gradual price discovery process that spans


multiple blocks, allowing participants to submit bids at various price points while the


system dynamically calculates a clearing price based on supply and demand dynamics.


We were asked to review:


  - [Original](https://github.com/Uniswap/twap-auction/releases/tag/v1.0.0-audit) Code


  - Code [with](https://github.com/Uniswap/twap-auction/pull/256) Fixes


TWAPAuction files:


**/**



TokenCurrency


Storage.sol



TickStorage.sol



PermitSingle


Forwarder.sol



**libraries/**



CheckpointStorage.sol BidStorage.sol AuctionStepStorage.sol


AuctionFactory.sol Auction.sol


ValueX7Lib.sol ValidationHookLib.sol FixedPoint96.sol


FixedPoint128.sol CurrencyLibrary.sol ConstantsLib.sol


CheckpointLib.sol BidLib.sol AuctionStepLib.sol



**interfaces/**


IValidationHook.sol


IPermitSingle


Forwarder.sol



ITokenCurrency


Storage.sol



ITickStorage.sol



ICheckpointStorage.sol IBidStorage.sol



IAuctionStepStorage.sol IAuctionFactory.sol IAuction.sol


**interfaces/external/**


IERC20Minimal.sol IDistributionStrategy.sol IDistributionContract.sol


The System is implemented entirely in Solidity and leverages well-established


development practices for Ethereum smart contracts. The codebase follows a modular


7


architecture with clear separation of concerns between core logic, storage management,


and external interfaces. The System integrates several third-party libraries from Solady,


including fixed-point mathematical operations, safe type casting utilities, and safe


transfer mechanisms. Additionally, the System utilizes SSTORE2 for efficient off-chain


data storage and retrieval, which is particularly relevant for storing packed auction step


configurations.


At the architectural level, the System consists of several interconnected components that

work together to manage the auction lifecycle. The Auction contract serves as the


central orchestrator, coordinating bid submissions, price calculations, and token

distributions. The AuctionFactory contract provides a standardized deployment


mechanism, allowing for consistent creation of new auction instances with customizable


parameters. This factory pattern ensures that each auction maintains its own isolated


state while sharing common implementation logic.


The System employs a sophisticated storage architecture divided into specialized

contracts. The BidStorage contract maintains records of all participant bids, tracking

amounts, prices, and ownership information. The CheckpointStorage contract


captures the auction state at specific block heights, enabling historical lookups and

settlement calculations. The TickStorage contract organizes price levels into discrete


ticks, similar to order book structures, allowing efficient traversal of bid prices. The
AuctionStepStorage contract manages the temporal progression of the auction


through predefined steps, each specifying the quantity of tokens to be sold per block.

Finally, the TokenCurrencyStorage contract handles the dual-asset nature of the


auction, managing both the token being distributed and the currency being raised,


whether native ether or standard tokens.


The System implements extensive mathematical operations through specialized libraries.


The fixed-point arithmetic libraries provide precision-safe calculations using 96-bit and


128-bit scaling factors, which are essential for accurately computing token allocations

and currency requirements without losing precision to integer division. The ValueX7


library introduces a custom scaling factor based on milli-bips, representing one


ten-millionth as a precision unit for percentage calculations. This unconventional


denominator provides fine-grained control over auction parameters while maintaining


computational efficiency.


The auction mechanism itself operates through a multi-block process where tokens are


gradually released according to a predetermined schedule. Participants submit bids


specifying their maximum acceptable price and desired token quantity. As the auction


progresses block by block, the System continuously recalculates a clearing price based


on the cumulative demand at various price levels compared to the available token supply.


The clearing price represents the threshold at which supply meets demand, and all bids at


or above this price receive proportional allocations.


Integration with external systems occurs through several well-defined interfaces. The

System connects to the Permit2 protocol through the PermitSingleForwarder


contract, enabling gasless approvals where users can authorize token transfers through


signed messages rather than separate transactions. The validation hook interface allows


auction creators to implement custom logic that executes before each bid is accepted,


enabling use cases such as allowlist enforcement, contribution limits, or other


participation criteria. The distribution strategy interface provides flexibility in how tokens


8


are ultimately distributed after the auction concludes, whether through immediate


transfers, vesting schedules, or other custom mechanisms.


The System handles both native ether and standard tokens as the currency for raising

funds. The CurrencyLibrary provides a unified abstraction over these two asset types,


treating the zero address as a special case representing native ether while other


addresses represent token contracts. This design allows auction creators to configure


their preferred fundraising currency without requiring separate contract implementations.


Participants interact with the System primarily through the bid submission functions

exposed by the Auction contract. After tokens are received and the auction begins,


users can submit bids specifying their maximum price and desired amount. The System


validates these bids, updates internal data structures, and recalculates the clearing price


as necessary. Once the auction concludes and all blocks are processed, participants can


claim their allocated tokens or retrieve refunds for any unfilled portions of their bids. The


System ensures that all settlements are calculated fairly based on the final clearing price


and the chronological order of bid submissions.


The System architecture prioritizes gas efficiency, deterministic behavior, and


mathematical precision. The use of packed data structures, optimized storage patterns,


and carefully designed iteration loops reflects a focus on minimizing transaction costs


while maintaining the complex logic required for fair price discovery. The checkpoint


mechanism provides transparency by permanently recording auction state at key


moments, allowing participants to verify their allocations and understand how the clearing


price evolved over time.


9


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


correctness and efficiency. We check whether the code actually does what it is


supposed to do, whether the algorithms are optimal and correct, and whether


proper data types are used. We also make sure that external libraries used in the


code are up to date and relevant to the tasks they solve in the code. At this phase


we also understand data structures used and the purposes they are used for.


We classify issues by the following severity levels:


  - **Critical** **issue** directly affects the smart contract functionality and may cause a


significant loss.


  - **Major** **issue** is either a solid performance problem or a sign of misuse: a slight code


modification or environment change may lead to loss of funds or data. Sometimes it


is an abuse of unclear code behaviour which should be double checked.


  - **Moderate** **issue** is not an immediate problem, but rather suboptimal performance in


edge cases, an obviously bad code practice, or a situation where the code is


correct only in certain business flows.


  - **Recommendations** cover code style, best practices and general improvements.


10


### **5 Our findings**

We found 2 major, and a few less important issues. All identified Major issues have been


fixed.


**0** **2**


Fixed 2 out of 2 issues


11


### **6 Major Issues**

**CVF-1** **FIXED**


    - **Category** Flaw    - **Source** Auction.sol


**Description** Setting clearing price to the minimum clearing price could make the calculated


demand above clearing price incorrect.


**Recommendation** Properly update the demand above the clearing price, or clearly explain


why it is fine not to update it.


**Client** **Comment** _Fix_ _with_ _inline_ _comment._

~~<mark>�</mark>~~ <mark>�</mark>

291 **<mark>if</mark>** <mark>(updateStateVariables)</mark> <mark>{</mark>

<mark>$sumCurrencyDemandAboveClearingQ96</mark> <mark>=</mark>

_<mark>�→</mark>_ <mark>sumCurrencyDemandAboveClearingQ96_;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

299 **<mark>if</mark>** <mark>(clearingPrice</mark> <mark><</mark> <mark>minimumClearingPrice)</mark> <mark>{</mark>

300 <mark>clearingPrice</mark> <mark>=</mark> <mark>minimumClearingPrice;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-2** **FIXED**


    - **Category** Unclear behavior    - **Source** CheckpointStorage.sol


**Description** There is no check to ensure the provided block number is higher than the last


checkpointed block. This could lead to a situation when the last checkpoint is overwritten


or when checkpoint blocks doesn’t go in acesnding order.


**Recommendation** Add an explicit check to ensure the new checkpoint block number is


higher then the last checkpoint block number.


**Client** **Comment** _This_ _doesn’t_ _necessarily_ _break_ _anything_ _but_ _there_ _is_ _an_ _assumption_ _that_


_checkpoints_ _should_ _be_ _monotonic_ _so_ _this_ _should_ _be_ _fixed._ _The_ _cost_ _of_ _adding_ _a_ _guard_ _is_


_~52_ _gas_ _on_ _first_ _write_ _and_ _~130_ _thereafter._

~~<mark>�</mark>~~ <mark>�</mark>

52 <mark>$_checkpoints[blockNumber]</mark> <mark>=</mark> <mark>checkpoint;</mark>
<mark>$lastCheckpointedBlock</mark> <mark>=</mark> <mark>blockNumber;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


12


### **7 Moderate Issues**

**CVF-3** **INFO**


    - **Category** Flaw    - **Source** AuctionStepLib.sol


**Description** The length of “data” is ignored, so memory outside of “data” could be read


here.


**Recommendation** Add a proper length check.


**Client** **Comment** _Won’t_ _fix_ _because_ _this_ _is_ _checked_ _by_ _caller._

~~<mark>�</mark>~~ <mark>�</mark>

23 <mark>let</mark> <mark>packedValue</mark> <mark>:=</mark> <mark>mload(add(add(</mark> **<mark>data</mark>** <mark>,</mark> <mark>0x20),</mark> <mark>offset))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-4** **INFO**


    - **Category** Suboptimal    - **Source** Auction.sol


**Description** These loops don’t scale and could exceed the block gas limit.


**Recommendation** Refactor the code to process blocks in logarithmic time or allow pro

cessing pending blocks in multiple transactions.


**Client** **Comment** _Won’t_ _fix_ _because_ _it_ _is_ _not_ _feasible_ _to_ _cause_ _this_ _iteration_ _to_ _revert_ _with_


_OOG,_ _and_ _we_ _don’t_ _believe_ _that_ _it_ _is_ _worth_ _a_ _refactoring_ _for_ _preformance_ _reasons_ _at_ _this_


_point_ _in_ _time._

~~<mark>�</mark>~~ <mark>�</mark>

230 **<mark>while</mark>** <mark>(blockNumber</mark> <mark>></mark> <mark>end)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

270 **<mark>while</mark>** <mark>(</mark>

<mark>//</mark> <mark>Loop</mark> <mark>while</mark> <mark>the</mark> <mark>currency</mark> <mark>amount</mark> <mark>above</mark> <mark>the</mark> <mark>clearing</mark> <mark>price</mark> <mark>is</mark>

_<mark>�→</mark>_ <mark>greater</mark> <mark>than</mark> <mark>the</mark> <mark>required</mark> <mark>currency</mark> <mark>at</mark> <mark>`</mark>
_<mark>�→</mark>_ <mark>nextActiveTickPrice_`</mark>
<mark>(</mark>

<mark>nextActiveTickPrice_</mark> <mark>!=</mark> <mark>MAX_TICK_PTR</mark>

<mark>&&</mark> <mark>sumCurrencyDemandAboveClearingQ96_</mark> <mark>>=</mark> <mark>TOTAL_SUPPLY</mark> <mark>*</mark>

_<mark>�→</mark>_ <mark>nextActiveTickPrice_</mark>
<mark>)</mark>
<mark>//</mark> <mark>If</mark> <mark>the</mark> <mark>demand</mark> <mark>above</mark> <mark>clearing</mark> <mark>rounds</mark> <mark>up</mark> <mark>to</mark> <mark>the</mark> <mark>`</mark>

_<mark>�→</mark>_ <mark>nextActiveTickPrice`,</mark> <mark>we</mark> <mark>need</mark> <mark>to</mark> <mark>keep</mark> <mark>iterating</mark> <mark>over</mark> <mark>ticks</mark>
<mark>//</mark> <mark>This</mark> <mark>ensures</mark> <mark>that</mark> <mark>the</mark> <mark>`nextActiveTickPrice`</mark> <mark>is</mark> <mark>always</mark> <mark>the</mark>

_<mark>�→</mark>_ <mark>next</mark> <mark>initialized</mark> <mark>tick</mark> <mark>strictly</mark> <mark>above</mark> <mark>the</mark> <mark>clearing</mark> <mark>price</mark>
<mark>||</mark> <mark>clearingPrice</mark> <mark>==</mark> <mark>nextActiveTickPrice_</mark>
<mark>)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


13


**CVF-5** **INFO**


   - **Category** Suboptimal    - **Source** IDistributionContract.sol


**Recommendation** It would be more efficient to pass distribution details as arguments to


the function, so the contract won’t need to figure them out on its own, querying for token


balances and doing other expensive stuff.

~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>function</mark>** <mark>onTokensReceived()</mark> **<mark>external</mark>** <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-6** **FIXED**


   - **Category** Suboptimal    - **Source** ConstantsLib.sol


**Description** This limit appears quite low. Many high-quality DeFi protocols allow token


amounts up to 2^256-1, but de-facto standard is to at least support amounts as high as


2^128-1. Here the maximum amount is 10 million times smaller.


**Recommendation** Refactor the code to at least support amounts as high as 2^128-1.


**Client** **Comment** _This_ _constant_ _is_ _unused_ _and_ _removed._

~~<mark>�</mark>~~ <mark>�</mark>

11 <mark>///</mark> <mark>@notice</mark> <mark>The</mark> <mark>maximum</mark> <mark>allowable</mark> <mark>amount</mark> <mark>for</mark> <mark>currency</mark> <mark>or</mark> <mark>token</mark>

_<mark>�→</mark>_ <mark>related</mark> <mark>values</mark>
**<mark>uint128</mark>** **<mark>constant</mark>** <mark>MAX_AMOUNT</mark> <mark>=</mark> <mark>type(</mark> **<mark>uint128</mark>** <mark>).max</mark> <mark>/</mark> <mark>1e7;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-7** **INFO**


   - **Category** Unclear behavior    - **Source** BidLib.sol


**Description** It is unclear why amount has to be scaled, as token amounts usually already


have decimals.


**Recommendation** Use unscaled amount.


**Client** **Comment** _Need_ _to_ _scale_ _to_ _prevent_ _wei_ _level_ _precision_ _loss._ _By_ _multiplying_ _by_ _Q96_


_we_ _lose_ _precision_ _in_ _the_ _fractional_ _bits._

~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>uint256</mark>** <mark>amountQ96;</mark> <mark>//</mark> <mark>User's</mark> <mark>demand</mark>

~~<mark>�</mark>~~ <mark>�</mark>


14


**CVF-8** **INFO**


   - **Category** Unclear behavior    - **Source** CurrencyLibrary.sol


**Description** The original error message from the failed transfer is dropped here.


**Recommendation** Return the original error message to the caller.


**Client** **Comment** _Won’t_ _fix,_ _this_ _was_ _previously_ _audited_ _as_ _a_ _part_ _of_ _v4-core._

~~<mark>�</mark>~~ <mark>�</mark>

34 **<mark>if</mark>** <mark>(!success)</mark> <mark>{</mark>

**<mark>revert</mark>** <mark>NativeTransferFailed();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

65 **<mark>if</mark>** <mark>(!success)</mark> <mark>{</mark>

**<mark>revert</mark>** <mark>ERC20TransferFailed();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-9** **INFO**


   - **Category** Suboptimal    - **Source** CurrencyLibrary.sol


**Description** Clearing free memory is redundant, as Solidity tolerates garbage in free


memory.


**Recommendation** Don’t clear free memory.


**Client** **Comment** _Won’t_ _fix,_ _this_ _was_ _previously_ _audited_ _as_ _a_ _part_ _of_ _v4-core._

~~<mark>�</mark>~~ <mark>�</mark>

59 <mark>//</mark> <mark>Now</mark> <mark>clean</mark> <mark>the</mark> <mark>memory</mark> <mark>we</mark> <mark>used</mark>

60 <mark>mstore(fmp,</mark> <mark>0)</mark> <mark>//</mark> <mark>4</mark> <mark>byte</mark> <mark>`selector`</mark> <mark>and</mark> <mark>28</mark> <mark>bytes</mark> <mark>of</mark> <mark>`to`</mark> <mark>were</mark> <mark>stored</mark>

_<mark>�→</mark>_ <mark>here</mark>
<mark>mstore(add(fmp,</mark> <mark>0x20),</mark> <mark>0)</mark> <mark>//</mark> <mark>4</mark> <mark>bytes</mark> <mark>of</mark> <mark>`to`</mark> <mark>and</mark> <mark>28</mark> <mark>bytes</mark> <mark>of</mark> <mark>`amount</mark>

_<mark>�→</mark>_ <mark>`</mark> <mark>were</mark> <mark>stored</mark> <mark>here</mark>
<mark>mstore(add(fmp,</mark> <mark>0x40),</mark> <mark>0)</mark> <mark>//</mark> <mark>4</mark> <mark>bytes</mark> <mark>of</mark> <mark>`amount`</mark> <mark>were</mark> <mark>stored</mark> <mark>here</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-10** **FIXED**


   - **Category** Suboptimal    - **Source** ValidationHookLib.sol


**Recommendation** This could be rewritten using a try...catch(bytes) block.

~~<mark>�</mark>~~ <mark>�</mark>

24 <mark>(</mark> **<mark>bool</mark>** <mark>success,</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>reason)</mark> <mark>=</mark> **<mark>address</mark>** <mark>(hook).</mark> **<mark>call</mark>** <mark>(</mark>

<mark>abi.encodeWithSelector(IValidationHook.validate.selector,</mark>

_<mark>�→</mark>_ <mark>maxPrice,</mark> <mark>amount,</mark> <mark>owner,</mark> **<mark>sender</mark>** <mark>,</mark> <mark>hookData)</mark>
<mark>);</mark>
**<mark>if</mark>** <mark>(!success)</mark> **<mark>revert</mark>** <mark>ValidationHookCallFailed(reason);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


15


**CVF-11** **INFO**


   - **Category** Bad naming    - **Source** AuctionStepLib.sol


**Description** The name is confusing, as it gives no clue this value is per block.


**Recommendation** Rename to “mpsPerBlock”.


**Client** **Comment** _Won’t_ _fix,_ _too_ _big_ _of_ _a_ _refactor._

~~<mark>�</mark>~~ <mark>�</mark>

5 **<mark>uint24</mark>** <mark>mps;</mark> <mark>//</mark> <mark>Mps</mark> <mark>to</mark> <mark>sell</mark> <mark>per</mark> <mark>block</mark> <mark>in</mark> <mark>the</mark> <mark>step</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-12** **INFO**


   - **Category** Suboptimal    - **Source** IDistributionContract.sol


**Recommendation** This function should take the received amount as an argument to save


on the “balanceOf” call and also to distinguish legitimate tokens from tokens that ended


up on the contract’s balance by mistake.

~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>function</mark>** <mark>onTokensReceived()</mark> **<mark>external</mark>** <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-13** **FIXED**


   - **Category** Suboptimal    - **Source** IAuctionStepStorage.sol


**Description** Indexing block number parameters seems odd, as indexes only support strict


equality.


**Recommendation** Don’t index block number parameters or clearly explain the reasonng.

~~<mark>�</mark>~~ <mark>�</mark>

39 **<mark>event</mark>** <mark>AuctionStepRecorded(</mark> **<mark>uint256</mark>** **<mark>indexed</mark>** <mark>startBlock,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ **<mark>indexed</mark>** <mark>endBlock,</mark> **<mark>uint24</mark>** <mark>mps);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-14** **INFO**


   - **Category** Suboptimal    - **Source** AuctionStepStorage.sol


**Description** This read the data back from the deployed contract just to validate it.


**Recommendation** Validate data before writing. Trust the SSTORE2 library to revert in case


data wasn’t written successfully.


**Client** **Comment** _Fine_ _with_ _the_ _gas_ _overhead_ _from_ _reading_ _it_ _back_ _from_ _SSTORE2_ _as_ _its_


_only_ _done_ _on_ _deployment._ _Feels_ _much_ _more_ _explicit_ _to_ _validate_ _that_ _it_ _was_ _stored_ _correctly._

~~<mark>�</mark>~~ <mark>�</mark>

38 <mark>_validate(_pointer);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


16


**CVF-15** **INFO**


    - **Category** Suboptimal    - **Source** TokenCurrencyStorage.sol


**Description** Wrapping token as a currency is inefficient (due to zero address check in


transfer) and also is not strictly correct, as zero token address will be interpreted as plain


ether.


**Recommendation** Use plain IERC20 transfer call.


**Client** **Comment** _Won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

76 <mark>Currency.wrap(</mark> **<mark>address</mark>** <mark>(TOKEN)).</mark> **<mark>transfer</mark>** <mark>(TOKENS_RECIPIENT,</mark> <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-16** **INFO**


    - **Category** Suboptimal    - **Source** Auction.sol


**Description** This check doesn’t allow receiving tokens in several separate transfers.


**Recommendation** Allow receiving less than TOTAL_SUPPLY, but don’t set the “$_token

sReceived” flag in such a case.


**Client** **Comment** _It_ _does_ _support_ _this,_ _there_ _is_ _no_ _requirement_ _that_ _‘onTokensReceived‘_


_must_ _be_ _called_ _after_ _each_ _ERC20_ _transfer._ _This_ _is_ _called_ _manually._

~~<mark>�</mark>~~ <mark>�</mark>

118 **<mark>if</mark>** <mark>(TOKEN.balanceOf(</mark> **<mark>address</mark>** <mark>(</mark> **<mark>this</mark>** <mark>))</mark> <mark><</mark> <mark>TOTAL_SUPPLY)</mark> <mark>{</mark>

**<mark>revert</mark>** <mark>InvalidTokenAmountReceived();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-17** **FIXED**


    - **Category** Suboptimal    - **Source** Auction.sol


**Description** This function uses a mixture of number formats and constantly converts


between them. This makes code less efficient, more error prone and less readable.


**Recommendation** This function uses a mixture of number formats and constantly converts


between them. This makes code less efficient, more error prone and less readable.

~~<mark>�</mark>~~ <mark>�</mark>

153 **<mark>function</mark>** <mark>_sellTokensAtClearingPrice(Checkpoint</mark> **<mark>memory</mark>** <mark>_checkpoint,</mark>

_<mark>�→</mark>_ **<mark>uint24</mark>** <mark>deltaMps)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


17


**CVF-18** **FIXED**


    - **Category** Documentation    - **Source** Auction.sol


**Description** The semantics of the “prevTickPrice” argument is unclear.


**Recommendation** Explain in the documentation comment and/or rename the argument to


“prevTickPriceHint”.


**Client** **Comment** _Fixed_ _via_ _documentation._

~~<mark>�</mark>~~ <mark>�</mark>

347 **<mark>function</mark>** <mark>_submitBid(</mark> **<mark>uint256</mark>** <mark>maxPrice,</mark> **<mark>uint128</mark>** <mark>amount,</mark> **<mark>address</mark>** <mark>owner,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>prevTickPrice,</mark> **<mark>bytes</mark>** <mark>calldata</mark> <mark>hookData)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

411 **<mark>function</mark>** <mark>submitBid(</mark> **<mark>uint256</mark>** <mark>maxPrice,</mark> **<mark>uint128</mark>** <mark>amount,</mark> **<mark>address</mark>** <mark>owner,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>prevTickPrice,</mark> **<mark>bytes</mark>** <mark>calldata</mark> <mark>hookData)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-19** **FIXED**


    - **Category** Procedural    - **Source** CheckpointStorage.sol


**Description** These functions contain too much business logic for a single storage contract.


**Recommendation** Move them away from storage contract into a business-logic contract


or library.


**Client** **Comment** _Valid,_ _business_ _logic_ _should_ _not_ _live_ _here._

~~<mark>�</mark>~~ <mark>�</mark>

64 **<mark>function</mark>** <mark>_accountFullyFilledCheckpoints(Checkpoint</mark> **<mark>memory</mark>** <mark>upper,</mark>

_<mark>�→</mark>_ <mark>Checkpoint</mark> **<mark>memory</mark>** <mark>startCheckpoint,</mark> <mark>Bid</mark> **<mark>memory</mark>** <mark>bid)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

82 **<mark>function</mark>** <mark>_accountPartiallyFilledCheckpoints(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

110 **<mark>function</mark>** <mark>_calculateFill(Bid</mark> **<mark>memory</mark>** <mark>bid,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ <mark>cumulativeMpsPerPriceDelta,</mark> **<mark>uint24</mark>** <mark>cumulativeMpsDelta)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


18


**CVF-20** **INFO**


    - **Category** Procedural    - **Source** CheckpointStorage.sol


**Description** Such a complicated logic is a result of using multiple number formats and a


hybrid fixed-point format, where the denominator is 2^96   - 10^7, i.e. neither a power of


2 no a power of 10.


**Recommendation** Stick to a single number format, such as WAD or X96.


**Client** **Comment** _Won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

89 <mark>//</mark> <mark>tickDemandQ96</mark> <mark>is</mark> <mark>a</mark> <mark>summation</mark> <mark>of</mark> <mark>bid</mark> <mark>effective</mark> <mark>amounts,</mark> <mark>so</mark> <mark>we</mark> <mark>must</mark>

_<mark>�→</mark>_ <mark>scale</mark> <mark>up</mark> <mark>the</mark> <mark>bid</mark>

90 <mark>//</mark> <mark>by</mark> <mark>1e7</mark> <mark>and</mark> <mark>divide</mark> <mark>by</mark> <mark>`mpsRemainingInAuctionAfterSubmission`</mark> <mark>such</mark>

_<mark>�→</mark>_ <mark>that</mark> <mark>we</mark> <mark>can</mark>
<mark>//</mark> <mark>apply</mark> <mark>the</mark> <mark>ratio</mark> <mark>of</mark> <mark>the</mark> <mark>bid</mark> <mark>demand</mark> <mark>to</mark> <mark>the</mark> <mark>tick</mark> <mark>demand</mark> <mark>to</mark> <mark>the</mark>

_<mark>�→</mark>_ <mark>currencyRaisedAtClearingPriceQ96_X7</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

121 <mark>//</mark> <mark>The</mark> <mark>tokens</mark> <mark>filled</mark> <mark>from</mark> <mark>the</mark> <mark>bid</mark> <mark>are</mark> <mark>calculated</mark> <mark>from</mark> <mark>its</mark> <mark>effective</mark>

_<mark>�→</mark>_ <mark>amount,</mark> <mark>not</mark> <mark>the</mark> <mark>raw</mark> <mark>amount</mark> <mark>in</mark> <mark>the</mark> <mark>Bid</mark> <mark>struct</mark>
<mark>//</mark> <mark>As</mark> <mark>such,</mark> <mark>we</mark> <mark>need</mark> <mark>to</mark> <mark>multiply</mark> <mark>it</mark> <mark>by</mark> <mark>1e7</mark> <mark>and</mark> <mark>divide</mark> <mark>by</mark> <mark>`</mark>

_<mark>�→</mark>_ <mark>mpsRemainingInAuctionAfterSubmission`.</mark>
<mark>//</mark> <mark>We</mark> <mark>also</mark> <mark>know</mark> <mark>that</mark> <mark>`cumulativeMpsPerPriceDelta`</mark> <mark>is</mark> <mark>over</mark> <mark>`mps`</mark>

_<mark>�→</mark>_ <mark>terms,</mark> <mark>and</mark> <mark>has</mark> <mark>not</mark> <mark>bee</mark> <mark>divided</mark> <mark>by</mark> <mark>100%</mark> <mark>(1e7)</mark> <mark>yet.</mark>
<mark>//</mark> <mark>Thus,</mark> <mark>we</mark> <mark>can</mark> <mark>cancel</mark> <mark>out</mark> <mark>the</mark> <mark>1e7</mark> <mark>terms</mark> <mark>and</mark> <mark>just</mark> <mark>divide</mark> <mark>by</mark> <mark>`</mark>

_<mark>�→</mark>_ <mark>mpsRemainingInAuctionAfterSubmission`.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


19


### **8 Recommendations**

**CVF-21** **INFO**


   - **Category** Bad datatype    - **Source** IDistributionContract.sol


**Recommendation** The parameter type should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>error</mark> <mark>InvalidToken(</mark> **<mark>address</mark>** <mark>token);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-22** **INFO**


   - **Category** Bad datatype    - **Source** IDistributionStrategy.sol


**Recommendation** The type for the “distributionContract” parameter should be “IDistribu

tionContract”.

~~<mark>�</mark>~~ <mark>�</mark>

13 **<mark>event</mark>** <mark>DistributionInitialized(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>distributionContract,</mark>

_<mark>�→</mark>_ **<mark>address</mark>** **<mark>indexed</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>totalSupply);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-23** **INFO**


   - **Category** Bad datatype    - **Source** IDistributionStrategy.sol


**Recommendation** The type for the “token” parameter should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

13 **<mark>event</mark>** <mark>DistributionInitialized(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>distributionContract,</mark>

_<mark>�→</mark>_ **<mark>address</mark>** **<mark>indexed</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>totalSupply);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-24** **INFO**


   - **Category** Bad datatype    - **Source** IDistributionStrategy.sol


**Recommendation** Events are usually named via nouns, such as “Distribution”.

~~<mark>�</mark>~~ <mark>�</mark>

13 **<mark>event</mark>** <mark>DistributionInitialized(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>distributionContract,</mark>

_<mark>�→</mark>_ **<mark>address</mark>** **<mark>indexed</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>totalSupply);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


20


**CVF-25** **INFO**


   - **Category** Bad datatype    - **Source** IDistributionStrategy.sol


**Recommendation** The type for the “token” argument should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

25 **<mark>function</mark>** <mark>initializeDistribution(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>totalSupply,</mark>

_<mark>�→</mark>_ **<mark>bytes</mark>** <mark>calldata</mark> <mark>configData,</mark> **<mark>bytes32</mark>** <mark>salt)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-26** **INFO**


   - **Category** Procedural    - **Source** ValueX7Lib.sol


**Description** We didn’t review this file.

~~<mark>�</mark>~~ <mark>�</mark>

5 **<mark>import</mark>** <mark>{FixedPointMathLib}</mark> <mark>from</mark> <mark>'solady/utils/FixedPointMathLib.sol'</mark>

_<mark>�→</mark>_ <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-27** **FIXED**


   - **Category** Suboptimal    - **Source** ValueX7Lib.sol


**Description** Usage of “divUint256” here is misleading, as the result is actually not a X7


value.


**Recommendation** Rewrite as: return ValueX7.unwrap(value)/X7;

~~<mark>�</mark>~~ <mark>�</mark>

70 **<mark>return</mark>** <mark>ValueX7.unwrap(</mark> **<mark>value</mark>** <mark>.divUint256(X7));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-28** **FIXED**


   - **Category** Documentation    - **Source** ValueX7Lib.sol


**Description** This note is confusing.


**Recommendation** Elaborate more or remove.

~~<mark>�</mark>~~ <mark>�</mark>

74 <mark>///</mark> <mark>@dev</mark> <mark>Ensure</mark> <mark>that</mark> <mark>`b`</mark> <mark>and</mark> <mark>`c`</mark> <mark>should</mark> <mark>be</mark> <mark>compared</mark> <mark>against</mark> <mark>the</mark>

_<mark>�→</mark>_ <mark>ValueX7</mark> <mark>value</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

80 <mark>///</mark> <mark>@dev</mark> <mark>Ensure</mark> <mark>that</mark> <mark>`b`</mark> <mark>and</mark> <mark>`c`</mark> <mark>should</mark> <mark>be</mark> <mark>compared</mark> <mark>against</mark> <mark>the</mark>

_<mark>�→</mark>_ <mark>ValueX7</mark> <mark>value</mark>

~~<mark>�</mark>~~ <mark>�</mark>


21


**CVF-29** **INFO**


   - **Category** Procedural    - **Source** CheckpointLib.sol


**Description** We didn’t review this file.

~~<mark>�</mark>~~ <mark>�</mark>

9 **<mark>import</mark>** <mark>{FixedPointMathLib}</mark> <mark>from</mark> <mark>'solady/utils/FixedPointMathLib.sol'</mark>

_<mark>�→</mark>_ <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-30** **INFO**


   - **Category** Procedural    - **Source** CheckpointLib.sol


**Description** Declaring a top-level structure in a file named after a library makes it harder


navigating through code.


**Recommendation** Move the structure declaration into the library or move it into a separate


file.

~~<mark>�</mark>~~ <mark>�</mark>

11 **<mark>struct</mark>** <mark>Checkpoint</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-31** **FIXED**


   - **Category** Suboptimal    - **Source** CheckpointLib.sol


**Recommendation** Binary shift would be more efficient than multiplication here.

~~<mark>�</mark>~~ <mark>�</mark>

41 **<mark>return</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>(mps)</mark> <mark>*</mark> <mark>(FixedPoint96.Q96</mark> <mark><<</mark> <mark>FixedPoint96.RESOLUTION)</mark>

_<mark>�→</mark>_ <mark>)</mark> <mark>/</mark> <mark>price;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-32** **INFO**


   - **Category** Suboptimal    - **Source** ConstantsLib.sol


**Description** This denominator is quite unusual.


**Recommendation** Consider using more conventional denominator, such as 1e6 or 1e18.

~~<mark>�</mark>~~ <mark>�</mark>

7 <mark>///</mark> <mark>@notice</mark> <mark>we</mark> <mark>use</mark> <mark>milli-bips,</mark> <mark>or</mark> <mark>one</mark> <mark>thousandth</mark> <mark>of</mark> <mark>a</mark> <mark>basis</mark> <mark>point</mark>
**<mark>uint24</mark>** **<mark>constant</mark>** <mark>MPS</mark> <mark>=</mark> <mark>1e7;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


22


**CVF-33** **FIXED**


   - **Category** Suboptimal    - **Source** ConstantsLib.sol


**Recommendation** Outer brackets are redundant.

~~<mark>�</mark>~~ <mark>�</mark>

10 **<mark>uint256</mark>** **<mark>constant</mark>** <mark>X7_UPPER_BOUND</mark> <mark>=</mark> <mark>(type(</mark> **<mark>uint256</mark>** <mark>).max)</mark> <mark>/</mark> <mark>1e7;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-34** **INFO**


   - **Category** Procedural    - **Source** BidLib.sol


**Description** We didn’t review this file.

~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>import</mark>** <mark>{FixedPointMathLib}</mark> <mark>from</mark> <mark>'solady/utils/FixedPointMathLib.sol'</mark>

_<mark>�→</mark>_ <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-35** **INFO**


   - **Category** Procedural    - **Source** BidLib.sol


**Description** Declaring a top-level structure in a file named after a library makes it harder


navigating through code.


**Recommendation** Move the structure declaration into the library of move it into a separate


file.


**Client** **Comment** _Code_ _style_ _related._

~~<mark>�</mark>~~ <mark>�</mark>

10 **<mark>struct</mark>** <mark>Bid</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-36** **FIXED**


   - **Category** Procedural    - **Source** BidLib.sol


**Recommendation** Brackets are redundant.

~~<mark>�</mark>~~ <mark>�</mark>

46 **<mark>return</mark>** <mark>(bid.amountQ96</mark> <mark>*</mark> <mark>ConstantsLib.MPS)</mark> <mark>/</mark> <mark>mpsRemainingInAuction;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


23


**CVF-37** **INFO**


   - **Category** Procedural    - **Source** CurrencyLibrary.sol


**Recommendation** The original errors message should be included into these errors as a


parameter.


**Client** **Comment** _Previously_ _audited_ _as_ _part_ _of_ _v4-core._

~~<mark>�</mark>~~ <mark>�</mark>

15 <mark>error</mark> <mark>NativeTransferFailed();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

18 <mark>error</mark> <mark>ERC20TransferFailed();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-38** **INFO**


   - **Category** Procedural    - **Source** AuctionStepLib.sol


**Description** Declaring a top-level structure in a file named after a library makes it harder


navigating through code.


**Recommendation** Move the structure declaration into the library of move it into a separate


file.


**Client** **Comment** _Code_ _style_ _related._

~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>struct</mark>** <mark>AuctionStep</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-39** **INFO**


   - **Category** Suboptimal    - **Source** AuctionStepLib.sol


**Description** This bitwise “and” operation is redundant, as Solidity tolerates garbage in


unused bits of narrow types.


**Recommendation** Remove redundant operation.


**Client** **Comment** _Won’t_ _fix,_ _prefer_ _the_ _explict_ _operation._

~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>blockDelta</mark> <mark>:=</mark> <mark>and(packedValue,</mark> <mark>0xFFFFFFFFFF)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


24


**CVF-40** **INFO**


   - **Category** Bad datatype    - **Source** IDistributionStrategy.sol


**Recommendation** The type for the “token” argument should be “IERC20”.


**Client** **Comment** _Won’t_ _fix,_ _part_ _of_ _larger_ _system._

~~<mark>�</mark>~~ <mark>�</mark>

19 **<mark>function</mark>** <mark>initializeDistribution(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>amount,</mark> **<mark>bytes</mark>**

_<mark>�→</mark>_ <mark>calldata</mark> <mark>configData,</mark> **<mark>bytes32</mark>** <mark>salt)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-41** **INFO**


   - **Category** Suboptimal    - **Source** IERC20Minimal.sol


**Description** It is unclear why one would prefer this minimal interface versus the standard


IERC20.


**Recommendation** Explain the potential use cases for this interface in the documentation


comment.


**Client** **Comment** _Won’t_ _fix_ _for_ _now._

~~<mark>�</mark>~~ <mark>�</mark>

4 <mark>///</mark> <mark>@notice</mark> <mark>Minimal</mark> <mark>ERC20</mark> <mark>interface</mark>
**<mark>interface</mark>** <mark>IERC20Minimal</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-42** **FIXED**


   - **Category** Suboptimal    - **Source** IAuctionStepStorage.sol


**Recommendation** These errors could be made more useful by adding certain parameters


into them.


**Client** **Comment** _Fixed,_ _added_ _params_ _to_ _InvalidStepDataMps_ _and_ _InvalidEndBlockGiven-_


_StepData._

~~<mark>�</mark>~~ <mark>�</mark>

9 <mark>error</mark> <mark>InvalidEndBlock();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

11 <mark>error</mark> <mark>AuctionIsOver();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>error</mark> <mark>InvalidAuctionDataLength();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

15 <mark>error</mark> <mark>StepBlockDeltaCannotBeZero();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

17 <mark>error</mark> <mark>InvalidStepDataMps();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

19 <mark>error</mark> <mark>InvalidEndBlockGivenStepData();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


25


**CVF-43** **INFO**


   - **Category** Bad datatype    - **Source** IAuctionStepStorage.sol


**Recommendation** The return type should be more specific.

~~<mark>�</mark>~~ <mark>�</mark>

30 **<mark>function</mark>** <mark>pointer()</mark> **<mark>external</mark>** **<mark>view</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-44** **INFO**


   - **Category** Bad naming    - **Source** IAuctionStepStorage.sol


**Recommendation** Events are usually named via nouns, such as “AuctionStep”.

~~<mark>�</mark>~~ <mark>�</mark>

39 **<mark>event</mark>** <mark>AuctionStepRecorded(</mark> **<mark>uint256</mark>** **<mark>indexed</mark>** <mark>startBlock,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ **<mark>indexed</mark>** <mark>endBlock,</mark> **<mark>uint24</mark>** <mark>mps);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-45** **FIXED**


   - **Category** Suboptimal    - **Source** IBidStorage.sol


**Recommendation** This error could be made more useful by adding certain parameters


into it.

~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>error</mark> <mark>BidIdDoesNotExist();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-46** **FIXED**


   - **Category** Documentation    - **Source** ICheckpointStorage.sol


**Description** The number format for this argument is unclear.


**Recommendation** Explain in a documentation comment.

~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>///</mark> <mark>@return</mark> <mark>The</mark> <mark>current</mark> <mark>clearing</mark> <mark>price</mark>

~~<mark>�</mark>~~ <mark>�</mark>


26


**CVF-47** **INFO**


   - **Category** Suboptimal    - **Source** ITickStorage.sol


**Recommendation** These errors could be made more useful by adding certain parameters


into them.


**Client** **Comment** _Not_ _much_ _benefit_ _from_ _adding_ _params._

~~<mark>�</mark>~~ <mark>�</mark>

11 <mark>error</mark> <mark>TotalSupplyIsTooLarge();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

15 <mark>error</mark> <mark>TokenAndCurrencyCannotBeTheSame();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

23 <mark>error</mark> <mark>CannotSweepCurrency();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

25 <mark>error</mark> <mark>CannotSweepTokens();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

27 <mark>error</mark> <mark>NotGraduated();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

29 <mark>error</mark> <mark>RequiredCurrencyRaisedIsTooLarge();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-48** **FIXED**


   - **Category** Suboptimal    - **Source** ITokenCurrencyStorage.sol


**Recommendation** These errors could be made more useful by adding certain parameters


into them.


**Client** **Comment** _Won’t_ _fix,_ _but_ _remove_ _unused_ _error._


**CVF-49** **INFO**


   - **Category** Bad naming    - **Source** ITokenCurrencyStorage.sol


**Recommendation** Events are usually named via nouns, such as “TokensSweep” or “Cur

rencySweep”.

~~<mark>�</mark>~~ <mark>�</mark>

34 **<mark>event</mark>** <mark>TokensSwept(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>tokensRecipient,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ <mark>tokensAmount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

39 **<mark>event</mark>** <mark>CurrencySwept(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>fundsRecipient,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ <mark>currencyAmount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


27


**CVF-50** **INFO**


   - **Category** Procedural    - **Source** IAuction.sol


**Description** Declaring a top-level structure in a file named after an interface makes it


harder navigating through code.


**Recommendation** Move the structure declaration into the interface or move it into a


separate file.


**Client** **Comment** _Code_ _style._

~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>struct</mark>** <mark>AuctionParameters</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-51** **INFO**


   - **Category** Bad datatype    - **Source** IAuction.sol


**Recommendation** The type for this field should be “Currency”.

~~<mark>�</mark>~~ <mark>�</mark>

17 **<mark>address</mark>** <mark>currency;</mark> <mark>//</mark> <mark>token</mark> <mark>to</mark> <mark>raise</mark> <mark>funds</mark> <mark>in.</mark> <mark>Use</mark> <mark>address(0)</mark> <mark>for</mark> <mark>ETH</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-52** **INFO**


   - **Category** Bad datatype    - **Source** IAuction.sol


**Recommendation** The type for this field should be “IValidationHook”.


**Client** **Comment** _Won’t_ _fix_

~~<mark>�</mark>~~ <mark>�</mark>

24 **<mark>address</mark>** <mark>validationHook;</mark> <mark>//</mark> <mark>Optional</mark> <mark>hook</mark> <mark>called</mark> <mark>before</mark> <mark>a</mark> <mark>bid</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-53** **INFO**


   - **Category** Suboptimal    - **Source** IAuction.sol


**Recommendation** These errors could be made more useful by adding certain parameters


into them.


**Client** **Comment** _Won’t_ _fix._


28


**CVF-54** **INFO**


    - **Category** Bad naming    - **Source** IAuction.sol


**Recommendation** Events are usually named via nous, such as “Tokens” or “Bid”.

~~<mark>�</mark>~~ <mark>�</mark>

87 **<mark>event</mark>** <mark>TokensReceived(</mark> **<mark>uint256</mark>** <mark>totalSupply);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

94 **<mark>event</mark>** <mark>BidSubmitted(</mark> **<mark>uint256</mark>** **<mark>indexed</mark>** <mark>id,</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>owner,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>price,</mark> **<mark>uint256</mark>** <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

101 **<mark>event</mark>** <mark>CheckpointUpdated(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

107 **<mark>event</mark>** <mark>ClearingPriceUpdated(</mark> **<mark>uint256</mark>** **<mark>indexed</mark>** <mark>blockNumber,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ <mark>clearingPrice);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

114 **<mark>event</mark>** <mark>BidExited(</mark> **<mark>uint256</mark>** **<mark>indexed</mark>** <mark>bidId,</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>owner,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>tokensFilled,</mark> **<mark>uint256</mark>** <mark>currencyRefunded);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

120 **<mark>event</mark>** <mark>TokensClaimed(</mark> **<mark>uint256</mark>** **<mark>indexed</mark>** <mark>bidId,</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>owner,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>tokensFilled);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-55** **INFO**


    - **Category** Bad naming    - **Source** IAuctionFactory.sol


**Recommendation** Event are usually named via nouns, such as “Auction”.

~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>event</mark>** <mark>AuctionCreated(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>auction,</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ <mark>amount,</mark> **<mark>bytes</mark>** <mark>configData);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-56** **INFO**


    - **Category** Bad datatype    - **Source** IAuctionFactory.sol


**Recommendation** The type for the “auction” parameter should be “IAuction”.


**Client** **Comment** _Won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>event</mark>** <mark>AuctionCreated(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>auction,</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ <mark>amount,</mark> **<mark>bytes</mark>** <mark>configData);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


29


**CVF-57** **INFO**


   - **Category** Bad datatype    - **Source** IAuctionFactory.sol


**Recommendation** The type for the “token” parameter should be “IERC20”.


**Client** **Comment** _Won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>event</mark>** <mark>AuctionCreated(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>auction,</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ <mark>amount,</mark> **<mark>bytes</mark>** <mark>configData);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-58** **INFO**


   - **Category** Bad datatype    - **Source** IAuctionFactory.sol


**Recommendation** The type for the “token” argument should be “IERC20”.


**Client** **Comment** _Won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

25 **<mark>function</mark>** <mark>getAuctionAddress(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>amount,</mark> **<mark>bytes</mark>**

_<mark>�→</mark>_ <mark>calldata</mark> <mark>configData,</mark> **<mark>bytes32</mark>** <mark>salt,</mark> **<mark>address</mark>** **<mark>sender</mark>** <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-59** **INFO**


   - **Category** Bad datatype    - **Source** IAuctionFactory.sol


**Recommendation** The return type should be “IAuction”.


**Client** **Comment** _Won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

28 **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-60** **INFO**


   - **Category** Procedural    - **Source** TickStorage.sol


**Description** Declaring a top-level structure in a file named after a contract makes it harder


navigating through code.


**Recommendation** Move the structure declaration into the contract or move it into a


separate file.


**Client** **Comment** _Code_ _style_ _related._

~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>struct</mark>** <mark>Tick</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


30


**CVF-61** **INFO**


   - **Category** Suboptimal    - **Source** TickStorage.sol


**Description** Using the dollar sign in the name of a storage variable looks weird. Dollar is


commonly used for temporary variables.


**Recommendation** Don’t use the dollar sign here. See also: AuctionStepStorage.sol,


BidStorage.sol, CheckpointStorage.sol.


**Client** **Comment** _Code_ _style_ _related._

~~<mark>�</mark>~~ <mark>�</mark>

17 **<mark>mapping</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>price</mark> <mark>=></mark> <mark>Tick)</mark> **<mark>private</mark>** <mark>$_ticks;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

25 **<mark>address</mark>** **<mark>private</mark>** <mark>immutable</mark> <mark>$_pointer;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

27 **<mark>uint256</mark>** **<mark>private</mark>** <mark>$_offset;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

29 <mark>AuctionStep</mark> **<mark>internal</mark>** <mark>$step;"</mark>


30 <mark>`␣␣␣␣␣␣`</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

10 **<mark>uint256</mark>** **<mark>private</mark>** <mark>$_nextBidId;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

12 **<mark>mapping</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>bidId</mark> <mark>=></mark> <mark>Bid</mark> <mark>bid)</mark> **<mark>private</mark>** <mark>$_bids;"</mark>

```
  ␣␣␣␣␣␣
```

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

26 **<mark>mapping</mark>** <mark>(</mark> **<mark>uint64</mark>** <mark>blockNumber</mark> <mark>=></mark> <mark>Checkpoint)</mark> **<mark>private</mark>** <mark>$_checkpoints;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

28 **<mark>uint64</mark>** **<mark>internal</mark>** <mark>$lastCheckpointedBlock;"</mark>

```
  ␣␣␣␣␣␣
```

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-62** **INFO**


   - **Category** Procedural    - **Source** TickStorage.sol


**Recommendation** This check should be performed earlier.


**Client** **Comment** _Can’t_ _move_ _this_ _earlier_ _because_ _we_ _don’t_ _want_ _to_ _require_ _that_ _‘prevPrice‘_


_is_ _submitted_ _by_ _the_ _caller_ _if_ _the_ _‘price‘_ _is_ _already_ _initialized._

~~<mark>�</mark>~~ <mark>�</mark>

71 **<mark>if</mark>** <mark>(prevPrice</mark> <mark>>=</mark> <mark>price)</mark> **<mark>revert</mark>** <mark>TickPreviousPriceInvalid();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


31


**CVF-63** **INFO**


   - **Category** Procedural    - **Source** AuctionStepStorage.sol


**Description** We didn’t review this file.

~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>import</mark>** <mark>{SSTORE2}</mark> <mark>from</mark> <mark>'solady/utils/SSTORE2.sol';</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-64** **INFO**


   - **Category** Suboptimal    - **Source** PermitSingleForwarder.sol


**Recommendation** This constant is not used and should be removed, as hardcoding mainnet


addresses is a bad practice in general.


**Client** **Comment** _The_ _constant_ _is_ _used_ _(initialized_ _in_ _Auction.sol:constructor)_ _and_ _this_ _is_ _a_


_common_ _pattern_ _we_ _use_ _across_ _repos,_ _Permit2_ _has_ _a_ _constant_ _address_

~~<mark>�</mark>~~ <mark>�</mark>

10 **<mark>address</mark>** **<mark>public</mark>** **<mark>constant</mark>** <mark>PERMIT2</mark> <mark>=</mark> <mark>0</mark>

_<mark>�→</mark>_ <mark>x000000000022D473030F116dDEE9F6B43aC78BA3;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-65** **INFO**


   - **Category** Procedural    - **Source** TokenCurrencyStorage.sol


**Description** We didn’t review this file.

~~<mark>�</mark>~~ <mark>�</mark>

12 **<mark>import</mark>** <mark>{FixedPointMathLib}</mark> <mark>from</mark> <mark>'solady/utils/FixedPointMathLib.sol'</mark>

_<mark>�→</mark>_ <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


32


**CVF-66** **INFO**


   - **Category** Procedural    - **Source** TokenCurrencyStorage.sol


**Description** UPPER_CASE identifiers are commonly used for constants, not for immutable


variables.


**Recommendation** Use camelCase instead.


**Client** **Comment** _Code_ _style_ _related._

~~<mark>�</mark>~~ <mark>�</mark>

22 <mark>Currency</mark> **<mark>internal</mark>** <mark>immutable</mark> <mark>CURRENCY;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

24 <mark>IERC20Minimal</mark> **<mark>internal</mark>** <mark>immutable</mark> <mark>TOKEN;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

26 **<mark>uint128</mark>** **<mark>internal</mark>** <mark>immutable</mark> <mark>TOTAL_SUPPLY;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

28 **<mark>uint256</mark>** **<mark>internal</mark>** <mark>immutable</mark> <mark>TOTAL_SUPPLY_Q96;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

30 **<mark>address</mark>** **<mark>internal</mark>** <mark>immutable</mark> <mark>TOKENS_RECIPIENT;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

32 **<mark>address</mark>** **<mark>internal</mark>** <mark>immutable</mark> <mark>FUNDS_RECIPIENT;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

34 **<mark>uint256</mark>** **<mark>internal</mark>** <mark>immutable</mark> <mark>REQUIRED_CURRENCY_RAISED_Q96;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-67** **INFO**


   - **Category** Bad datatype    - **Source** TokenCurrencyStorage.sol


**Recommendation** The type for this argument should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

42 **<mark>address</mark>** <mark>_token,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-68** **INFO**


   - **Category** Bad datatype    - **Source** TokenCurrencyStorage.sol


**Recommendation** The type for this argument should be “Currency”.

~~<mark>�</mark>~~ <mark>�</mark>

43 **<mark>address</mark>** <mark>_currency,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


33


**CVF-69** **FIXED**


   - **Category** Procedural    - **Source** TokenCurrencyStorage.sol


**Recommendation** This check should be performed earlier.


**Client** **Comment** _This_ _error_ _is_ _removed_ _as_ _it_ _can’t_ _be_ _hit._

~~<mark>�</mark>~~ <mark>�</mark>

56 **<mark>if</mark>** <mark>(_requiredCurrencyRaised</mark> <mark>*</mark> <mark>FixedPoint96.Q96</mark> <mark>></mark> <mark>ConstantsLib.</mark>

_<mark>�→</mark>_ <mark>X7_UPPER_BOUND)</mark> <mark>{</mark>
**<mark>revert</mark>** <mark>RequiredCurrencyRaisedIsTooLarge();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-70** **FIXED**


   - **Category** Suboptimal    - **Source** TokenCurrencyStorage.sol


**Description** The value “_requiredCurrencyRaised   - FixedPoint96.Q96 is calculated twice.


**Recommendation** Calculate once and reuse.


**Client** **Comment** _The_ _error_ _is_ _removed_ _so_ _only_ _calcualted_ _once._

~~<mark>�</mark>~~ <mark>�</mark>

56 **<mark>if</mark>** <mark>(_requiredCurrencyRaised</mark> <mark>*</mark> <mark>FixedPoint96.Q96</mark> <mark>></mark> <mark>ConstantsLib.</mark>

_<mark>�→</mark>_ <mark>X7_UPPER_BOUND)</mark> <mark>{</mark>
**<mark>revert</mark>** <mark>RequiredCurrencyRaisedIsTooLarge();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

59 <mark>REQUIRED_CURRENCY_RAISED_Q96</mark> <mark>=</mark> <mark>_requiredCurrencyRaised</mark> <mark>*</mark>

_<mark>�→</mark>_ <mark>FixedPoint96.Q96;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-71** **FIXED**


   - **Category** Procedural    - **Source** TokenCurrencyStorage.sol


**Recommendation** These checks should be performed earlier.

~~<mark>�</mark>~~ <mark>�</mark>

61 **<mark>if</mark>** <mark>(_token</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0))</mark> **<mark>revert</mark>** <mark>TokenIsAddressZero();</mark>
**<mark>if</mark>** <mark>(_token</mark> <mark>==</mark> **<mark>address</mark>** <mark>(_currency))</mark> **<mark>revert</mark>**

_<mark>�→</mark>_ <mark>TokenAndCurrencyCannotBeTheSame();</mark>
**<mark>if</mark>** <mark>(TOKENS_RECIPIENT</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0))</mark> **<mark>revert</mark>** <mark>TokensRecipientIsZero();</mark>
**<mark>if</mark>** <mark>(FUNDS_RECIPIENT</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0))</mark> **<mark>revert</mark>** <mark>FundsRecipientIsZero();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


34


**CVF-72** **INFO**


   - **Category** Suboptimal    - **Source** TokenCurrencyStorage.sol


**Recommendation** These checks are redundant as it is anyway possible to pass dead


addresses.


**Client** **Comment** _Won’t_ _fix,_ _these_ _are_ _extra_ _safeguards_ _for_ _uninitialized_ _values._

~~<mark>�</mark>~~ <mark>�</mark>

61 **<mark>if</mark>** <mark>(_token</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0))</mark> **<mark>revert</mark>** <mark>TokenIsAddressZero();</mark>
**<mark>if</mark>** <mark>(_token</mark> <mark>==</mark> **<mark>address</mark>** <mark>(_currency))</mark> **<mark>revert</mark>**

_<mark>�→</mark>_ <mark>TokenAndCurrencyCannotBeTheSame();</mark>
**<mark>if</mark>** <mark>(TOKENS_RECIPIENT</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0))</mark> **<mark>revert</mark>** <mark>TokensRecipientIsZero();</mark>
**<mark>if</mark>** <mark>(FUNDS_RECIPIENT</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0))</mark> **<mark>revert</mark>** <mark>FundsRecipientIsZero();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-73** **INFO**


   - **Category** Bad datatype    - **Source** AuctionFactory.sol


**Recommendation** The type for the “token” argument should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>function</mark>** <mark>initializeDistribution(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>amount,</mark> **<mark>bytes</mark>**

_<mark>�→</mark>_ <mark>calldata</mark> <mark>configData,</mark> **<mark>bytes32</mark>** <mark>salt)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

36 **<mark>function</mark>** <mark>getAuctionAddress(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>amount,</mark> **<mark>bytes</mark>**

_<mark>�→</mark>_ <mark>calldata</mark> <mark>configData,</mark> **<mark>bytes32</mark>** <mark>salt,</mark> **<mark>address</mark>** **<mark>sender</mark>** <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-74** **INFO**


   - **Category** Bad datatype    - **Source** AuctionFactory.sol


**Recommendation** The return type should be “IAuction”.

~~<mark>�</mark>~~ <mark>�</mark>

39 **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-75** **INFO**


   - **Category** Procedural    - **Source** Auction.sol


**Description** We didn’t review these files.

~~<mark>�</mark>~~ <mark>�</mark>

24 **<mark>import</mark>** <mark>{FixedPointMathLib}</mark> <mark>from</mark> <mark>'solady/utils/FixedPointMathLib.sol'</mark>

_<mark>�→</mark>_ <mark>;</mark>
**<mark>import</mark>** <mark>{SafeCastLib}</mark> <mark>from</mark> <mark>'solady/utils/SafeCastLib.sol';</mark>
**<mark>import</mark>** <mark>{SafeTransferLib}</mark> <mark>from</mark> <mark>'solady/utils/SafeTransferLib.sol';</mark>

~~<mark>�</mark>~~ <mark>�</mark>


35


**CVF-76** **INFO**


    - **Category** Bad datatype    - **Source** Auction.sol


**Recommendation** The type for the “_token” address should be “IERC20”.


**Client** **Comment** _Won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

67 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_token,</mark> **<mark>uint128</mark>** <mark>_totalSupply,</mark> <mark>AuctionParameters</mark>

_<mark>�→</mark>_ **<mark>memory</mark>** <mark>_parameters)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-77** **INFO**


    - **Category** Suboptimal    - **Source** Auction.sol


**Description** Here the value is scaled twice, which is inefficient.


**Recommendation** Refactor the code to scale once.


**Client** **Comment** _Prefer_ _explicitness._

~~<mark>�</mark>~~ <mark>�</mark>

144 **<mark>return</mark>** <mark>$currencyRaisedQ96_X7.scaleDownToUint256()</mark> <mark>>></mark> <mark>FixedPoint96.</mark>

_<mark>�→</mark>_ <mark>RESOLUTION;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-78** **FIXED**


    - **Category** Readability    - **Source** Auction.sol


**Recommendation** Should be “else return”.

~~<mark>�</mark>~~ <mark>�</mark>

406 **<mark>return</mark>** <mark>_unsafeCheckpoint(</mark> **<mark>uint64</mark>** <mark>(</mark> **<mark>block</mark>** <mark>.</mark> **<mark>number</mark>** <mark>));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-79** **INFO**


    - **Category** Suboptimal    - **Source** Auction.sol


**Description** The ame condition is checked twice.


**Recommendation** Refactor the code to avoid checking the same condition twice.


**Client** **Comment** _Won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

526 **<mark>if</mark>** <mark>(upperCheckpoint.clearingPrice</mark> <mark>!=</mark> <mark>bidMaxPrice)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

548 **<mark>if</mark>** <mark>(upperCheckpoint.clearingPrice</mark> <mark>==</mark> <mark>bidMaxPrice)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


36


**CVF-80** **FIXED**


    - **Category** Documentation    - **Source** Auction.sol


**Description** These diagrams are confusing.


**Recommendation** Elaborate more in the comment.

~~<mark>�</mark>~~ <mark>�</mark>

532 <mark>*</mark> <mark>Account</mark> **<mark>for</mark>** <mark>partially</mark> <mark>filled</mark> <mark>checkpoints</mark>

<mark>*</mark>

<mark>*</mark> <mark><--</mark> <mark>fully</mark> <mark>filled</mark> <mark>-></mark> <mark><-</mark> <mark>partially</mark> <mark>filled</mark>
_<mark>�→</mark>_ <mark>----------></mark> <mark>INACTIVE</mark>

<mark>*</mark> <mark>|</mark> <mark>-----------------</mark> <mark>|</mark> <mark>--------</mark> <mark>|</mark>
_<mark>�→</mark>_ <mark>-------------------</mark> <mark>|</mark> <mark>------</mark> <mark>|</mark>

<mark>*</mark> <mark>^</mark> <mark>^</mark> <mark>^</mark>
_<mark>�→</mark>_ <mark>^</mark> <mark>^</mark>

<mark>*</mark> <mark>start</mark> <mark>lastFullyFilled</mark> <mark>lastFullyFilled.next</mark>
_<mark>�→</mark>_ <mark>upper</mark> <mark>outbid</mark>

<mark>*</mark>

<mark>*</mark> <mark>Instantly</mark> <mark>partial</mark> <mark>fill</mark> **<mark>case</mark>** <mark>:</mark>

540 <mark>*</mark>

<mark>*</mark> <mark><-</mark> <mark>partially</mark> <mark>filled</mark> <mark>-----------------------------></mark>
_<mark>�→</mark>_ <mark>INACTIVE</mark>

<mark>*</mark> <mark>|</mark> <mark>-----------------</mark> <mark>|</mark> <mark>---------------------------</mark> <mark>|</mark>
_<mark>�→</mark>_ <mark>------</mark> <mark>|</mark>

<mark>*</mark> <mark>^</mark> <mark>^</mark> <mark>^</mark>
_<mark>�→</mark>_ <mark>^</mark>

<mark>*</mark> <mark>start</mark> <mark>lastFullyFilled.next</mark>
_<mark>�→</mark>_ <mark>upper</mark> <mark>outbid</mark>

<mark>*</mark> <mark>lastFullyFilled</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-81** **INFO**


    - **Category** Procedural    - **Source** CheckpointStorage.sol


**Description** We didn’t review this file.

~~<mark>�</mark>~~ <mark>�</mark>

11 **<mark>import</mark>** <mark>{FixedPointMathLib}</mark> <mark>from</mark> <mark>'solady/utils/FixedPointMathLib.sol'</mark>

_<mark>�→</mark>_ <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


37


dmitry@abdkconsulting.com


<u>[twitter.com/ABDKconsulting](https://twitter.com/ABDKconsulting)</u>



<u>[abdk.consulting](https://abdk.consulting/)</u>


<u>[linkedin.com/company/abdk-consulting](https://linkedin.com/company/abdk-consulting)</u>


