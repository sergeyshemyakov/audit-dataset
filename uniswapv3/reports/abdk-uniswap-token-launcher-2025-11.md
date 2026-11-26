## v. 1.0 Uniswap

# Token Launcher

## 14th November 2025


### **Contents**

**1** **Changelog** **4**


**2** **Summary** **5**


**3** **System** **overview** **6**


**4** **Methodology** **9**


**5** **Our** **findings** **10**


**6** **Moderate** **Issues** **11**


CVF-1. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11


CVF-2. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11


CVF-3. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11


CVF-4. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12


CVF-5. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12


CVF-6. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-7. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-8. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-9. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


CVF-10. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


CVF-11. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


CVF-12. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15


**7** **Recommendations** **16**


CVF-13. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-14. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-15. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-16. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-17. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-18. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-19. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-20. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-21. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-22. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-23. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-24. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19


CVF-25. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19


CVF-26. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19


CVF-27. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-28. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-29. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-30. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-31. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-32. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-33. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-34. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-35. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-36. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-37. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-38. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-39. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-40. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-41. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-42. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-43. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-44. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-45. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-46. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-47. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-48. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-49. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-50. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-51. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-52. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-53. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-54. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-55. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-56. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-57. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-58. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-59. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-60. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-61. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-62. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-63. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-64. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-65. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-66. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-67. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-68. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-69. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-70. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-71. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-72. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-73. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


### **1 Changelog**

# Date Author Description


0.1 14.11.25 A. Zveryanskaya Initial Draft


0.2 14.11.25 A. Zveryanskaya Minor revision


1.0 14.11.25 A. Zveryanskaya Release



4


### **2 Summary**

**All** **modifications** **to** **this** **document** **are** **prohibited.** **Violators** **will** **be** **prosecuted** **to** **the**


**full** **extent** **of** **the** **U.S.** **law.**


This document presents the results of a smart contract audit performed by ABDK

Consulting for Uniswap on the Token Launcher system. The audit was conducted from


20th October to 14th November 2025 by Mikhail Vladimirov and Dmitry Khovratovich.


The goal of the audit was to assess the security, correctness, and code quality of the


smart contract system, with particular focus on token creation mechanisms, distribution


strategies, and integration with Uniswap v4 protocol.


Our conclusion is that the system demonstrates a mature implementation with solid code


quality. The codebase implements token factories, distribution strategies including


Liquidity Bootstrapping Pool mechanisms and Merkle-based claims, as well as libraries


for tick calculations and token pricing within the Uniswap v4 ecosystem. The system


integrates with Permit2 for enhanced token approvals and provides flexible distribution


mechanisms for newly created tokens.


Overall, the system exhibits a well-structured architecture with comprehensive


functionality for token launching and distribution. The absence of critical or major


vulnerabilities indicates that the smart contract system has been developed with attention


to security best practices.


**It** **is** **important** **to** **note** **that** **a** **security** **audit** **is** **not** **a** **guarantee** **of** **absolute** **security** **but**


**rather** **a** **snapshot** **of** **the** **system’s** **security** **posture** **at** **a** **specific** **point** **in** **time.** **While** **we**


**strive** **to** **uncover** **all** **potential** **issues,** **the** **evolving** **nature** **of** **blockchain** **technology** **and**


**DeFi** **means** **new** **vulnerabilities** **can** **emerge.**


5


### **3 System overview**

This section provides a high-level overview of the system designed to facilitate the


creation and distribution of tokens within the Uniswap v4 ecosystem. The system enables


users to launch new tokens, configure their initial distribution mechanisms, and establish


liquidity positions on decentralized exchanges. It serves as a comprehensive platform for


token deployment, combining token factory capabilities with sophisticated distribution


strategies and automated liquidity management.


We were asked to review:


  - [Original](https://github.com/Uniswap/token-launcher) Code


  - Code [with](https://github.com/Uniswap/token-launcher/pull/55) Fixes


TokenLauncher files:


**/**


TokenLauncher.sol Permit2Forwarder.sol Multicall.sol


**utils/**


HookBasic.sol


**types/**


PositionTypes.sol MigratorParams.sol MigrationData.sol


Distribution.sol


**libraries/**


TokenPricing.sol TickCalculations.sol StrategyPlanner.sol


ParamsBuilder.sol ActionsBuilder.sol


**interfaces/**


ITokenLauncher.sol IPermit2Forwarder.sol IMulticall.sol


ILBPStrategyBasic.sol IDistributionStrategy.sol IDistributionContract.sol


**token-factories/uerc20-factory/factories/**


USUPERC20Factory.sol UERC20Factory.sol


6


**distributionStrategies/**


MerkleClaimFactory.sol


LBPStrategyBasic.sol



LBPStrategyBasic


Factory.sol



MerkleClaim.sol



**token-factories/uerc20-factory/tokens/**


USUPERC20.sol UERC20.sol BaseUERC20.sol


**token-factories/uerc20-factory/libraries/**


UERC20Metadata


Library.sol


**token-factories/uerc20-factory/interfaces/**


IUSUPERC20Factory.sol IUSUPERC20Factory.sol ITokenFactory.sol


At the core of the system is the TokenLauncher contract, which orchestrates the entire


token creation and distribution workflow. This central component coordinates interactions


between multiple subsystems, managing the lifecycle from initial token deployment


through distribution execution. The launcher integrates with external permission


management systems to enable gasless approvals, providing a seamless user experience


for token operations. It implements a multicall pattern that allows batching multiple


operations into a single transaction, improving efficiency and reducing transaction costs.


The token creation functionality is handled by specialized factory contracts, specifically
UERC20Factory and USUPERC20Factory. These factories enable deterministic


deployment of token contracts with customizable parameters including name, symbol,


total supply, and extended metadata. The token implementations extend a base contract


that inherits from an external token library, providing standard functionality for transfers,


approvals, and balance tracking. The metadata library supports rich token information


including descriptions, website URLs, and image references, encoded in a structured


format for compatibility with decentralized applications and wallets.


Distribution strategies form a critical component of the system architecture. The
LBPStrategyBasic implements a Liquidity Bootstrapping Pool mechanism that enables


price discovery through a controlled token sale process. This strategy manages the


transition from an initial auction phase to a stable liquidity pool on Uniswap v4. The


strategy coordinates with an external auction factory to create auction contracts,


allocates a specified percentage of the token supply to the auction, and prepares the


remaining tokens for liquidity provision. Upon completion, it facilitates migration to a


Uniswap v4 pool by calculating appropriate tick ranges, determining liquidity amounts,


and executing the necessary actions to establish trading pairs.


An alternative distribution approach is provided through MerkleClaimFactory, which


creates contracts that allow users to claim tokens based on cryptographic proofs. This


mechanism leverages merkle tree data structures to efficiently verify eligibility for token


allocations without requiring on-chain storage of all recipient addresses. The claim


contracts incorporate time constraints to define distribution windows and provide


administrative functions for managing unclaimed tokens after the distribution period ends.


The system includes several computational libraries that handle complex mathematical

operations required for integration with Uniswap v4. The TickCalculations library


7


performs tick arithmetic, converting between price points and tick indices, calculating


maximum liquidity per tick based on spacing parameters, and ensuring that position

boundaries align with valid tick multiples. The TokenPricing library handles price


conversions between different representations, managing the fixed-point arithmetic


required for accurate price quotations across varying token decimals and pool


configurations.


Liquidity position management is facilitated through the StrategyPlanner library, which


determines optimal position parameters based on available token amounts and desired


distribution patterns. The planner supports multiple position types including full range


positions that provide liquidity across the entire price spectrum, and one-sided positions


that concentrate capital at specific price points. When a requested position exceeds the


maximum liquidity constraints for a given tick range, the system implements fallback logic


to ensure transaction success by adjusting to alternative position configurations.


The ActionsBuilder and ParamsBuilder libraries work in tandem to construct the


action sequences and parameter sets required for interacting with the Uniswap v4 pool


manager. These libraries encode operations such as settling token transfers, minting


liquidity positions based on token deltas, and clearing or withdrawing excess amounts.


The structured approach ensures that complex multi-step operations are executed


atomically and correctly.


Integration with external systems is a fundamental aspect of the architecture. The system


interfaces with the Uniswap v4 pool manager for all liquidity operations, utilizing the


protocol’s hook mechanism to enable custom logic during pool interactions. The
HookBasic utility provides a foundation for implementing hook callbacks that can


execute before or after swaps, liquidity modifications, and other pool events. Additionally,


the system integrates with a permission management protocol to enable token approvals


without requiring separate approval transactions, streamlining the user interaction flow.


The use of external token standards and merkle distribution libraries demonstrates the


system’s commitment to leveraging proven, audited components where appropriate while


focusing development efforts on the unique token launching and distribution logic.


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


9


### **5 Our findings**

We provided the client with some recommendations.



**10** **2**



10


### **6 Moderate Issues**

**CVF-1** **INFO**


   - **Category** Unclear behavior    - **Source** StrategyPlanner.sol


**Description** Here we silently fallback to the full range position plan, which makes contract


behavior less predictable.


**Recommendation** Revert in case one side position cannot be minted.


**Client** **Comment** _We_ _think_ _this_ _is_ _more_ _secure_ _since_ _migration_ _won’t_ _be_ _totally_ _bricked_ _then_


_-_ _at_ _least_ _a_ _full_ _range_ _position_ _can_ _still_ _be_ _created._

~~<mark>�</mark>~~ <mark>�</mark>

91 **<mark>if</mark>** <mark>(baseParams.liquidity</mark> <mark>+</mark> <mark>newLiquidity</mark> <mark>></mark> <mark>baseParams.poolTickSpacing</mark>

_<mark>�→</mark>_ <mark>.tickSpacingToMaxLiquidityPerTick())</mark> <mark>{</mark>
**<mark>return</mark>** <mark>(existingActions,</mark> <mark>ParamsBuilder.truncateParams(</mark>

_<mark>�→</mark>_ <mark>existingParams));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-2** **INFO**


   - **Category** Unclear behavior    - **Source** MerkleClaimFactory.sol


**Description** The requirements for the salt value are not listed.


**Recommendation** Provide explicit requirements such as randomness/entropy, uniqueness,


length, etc.


**Client** **Comment** _Won’t_ _fix_ _because_ _not_ _using_ _this_ _at_ _deployment_ _time._

~~<mark>�</mark>~~ <mark>�</mark>

17 <mark>///</mark> <mark>@param</mark> <mark>salt</mark> <mark>The</mark> <mark>salt</mark> <mark>for</mark> <mark>deterministic</mark> <mark>deployment</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

37 <mark>///</mark> <mark>@param</mark> <mark>salt</mark> <mark>The</mark> <mark>salt</mark> <mark>for</mark> <mark>deterministic</mark> <mark>deployment</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-3** **INFO**


   - **Category** Procedural    - **Source** BaseUERC20.sol


**Recommendation** While Solidity doesn’t support immutable variables of type string, it is


possible to store short strings as immutable “bytes32” variables. See the following gist for


details: https://gist.github.com/3sGgpQ8H/567354534170905e047b299286697e19


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

26 **<mark>string</mark>** **<mark>internal</mark>** <mark>_name;</mark>
**<mark>string</mark>** **<mark>internal</mark>** <mark>_symbol;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


11


**CVF-4** **INFO**


   - **Category** Suboptimal    - **Source** UERC20MetadataLibrary.sol


**Description** The data is copied several times.


**Recommendation** Refactor the code to produce JSON in one pass without copying.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

30 **<mark>bytes</mark>** **<mark>memory</mark>** <mark>json</mark> <mark>=</mark> <mark>abi.encodePacked("{");</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

34 <mark>json</mark> <mark>=</mark> <mark>abi.encodePacked(json,</mark> <mark>'"description":"',</mark> <mark>metadata.</mark>

_<mark>�→</mark>_ <mark>description.escapeJSON(),</mark> <mark>'"');</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

39 <mark>json</mark> <mark>=</mark> <mark>abi.encodePacked(json,</mark> <mark>'"website":"',</mark> <mark>metadata.website.</mark>

_<mark>�→</mark>_ <mark>escapeJSON(),</mark> <mark>'"');</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

44 <mark>json</mark> <mark>=</mark> <mark>abi.encodePacked(json,</mark> <mark>'"image":"',</mark> <mark>metadata.image.</mark>

_<mark>�→</mark>_ <mark>escapeJSON(),</mark> <mark>'"');</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

47 **<mark>return</mark>** <mark>abi.encodePacked(json,</mark> <mark>"}");</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-5** **INFO**


   - **Category** Suboptimal    - **Source** TickCalculations.sol


**Description** This could be optimized, taking into account that MIN_TICK = -MAX_TICK.


So, in case MAX_TICK % tickSpacing is zero, numTicks = MAX_TICK / tickSpacing   - 2 +


1. Otherwise, numTicks = MAX_TICK / tockSpacing   - 2 + 2.


**Recommendation** Optimize this calculation.


**Client** **Comment** _Taken_ _right_ _from_ _v4_ _so_ _won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

19 <mark>let</mark> <mark>minTick</mark> <mark>:=</mark> <mark>sub(sdiv(MIN_TICK,</mark> <mark>tickSpacing),</mark> <mark>slt(smod(MIN_TICK,</mark>

_<mark>�→</mark>_ <mark>tickSpacing),</mark> <mark>0))</mark>

20 <mark>let</mark> <mark>maxTick</mark> <mark>:=</mark> <mark>sdiv(MAX_TICK,</mark> <mark>tickSpacing)</mark>
<mark>let</mark> <mark>numTicks</mark> <mark>:=</mark> <mark>add(sub(maxTick,</mark> <mark>minTick),</mark> <mark>1)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


12


**CVF-6** **FIXED**


   - **Category** Suboptimal    - **Source** TickCalculations.sol


**Recommendation** This calculation seems subotimal. It could be optimized like this:


unchecked { int24 reminder = tick % tickSpacing; return reminder >= 0 ? tick  - re

minder : tick   - reminder   - tickSpace; }

~~<mark>�</mark>~~ <mark>�</mark>

31 **<mark>int24</mark>** <mark>compressed</mark> <mark>=</mark> <mark>tick</mark> <mark>/</mark> <mark>tickSpacing;</mark>
**<mark>if</mark>** <mark>(tick</mark> <mark><</mark> <mark>0</mark> <mark>&&</mark> <mark>tick</mark> <mark>%</mark> <mark>tickSpacing</mark> <mark>!=</mark> <mark>0)</mark> <mark>compressed--;</mark>
**<mark>return</mark>** <mark>compressed</mark> <mark>*</mark> <mark>tickSpacing;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-7** **FIXED**


   - **Category** Suboptimal    - **Source** TickCalculations.sol


**Recommendation** This calculation seems suboptimal. It could be optimized like this:


unchecked { int24 reminder = tick % tickSpacing; return reminder >= 0 ? tick + tickSpacing


  - reminder : tick  - reminder; }

~~<mark>�</mark>~~ <mark>�</mark>

41 **<mark>int24</mark>** <mark>compressed</mark> <mark>=</mark> <mark>tick</mark> <mark>/</mark> <mark>tickSpacing;</mark>
**<mark>if</mark>** <mark>(tick</mark> <mark>%</mark> <mark>tickSpacing</mark> <mark>!=</mark> <mark>0)</mark> <mark>{</mark>

**<mark>if</mark>** <mark>(tick</mark> <mark>>=</mark> <mark>0)</mark> <mark>{</mark>

<mark>compressed++;</mark> <mark>//</mark> <mark>For</mark> <mark>positive</mark> <mark>ticks,</mark> <mark>add</mark> <mark>1</mark> <mark>to</mark> <mark>round</mark> <mark>up</mark>
<mark>}</mark>
<mark>//</mark> <mark>For</mark> <mark>negative</mark> <mark>ticks,</mark> <mark>integer</mark> <mark>division</mark> <mark>already</mark> <mark>rounds</mark> <mark>towards</mark>

_<mark>�→</mark>_ <mark>zero</mark> <mark>(up)</mark>
<mark>}</mark> **<mark>else</mark>** <mark>{</mark>

<mark>compressed++;</mark> <mark>//</mark> <mark>If</mark> <mark>already</mark> <mark>a</mark> <mark>multiple,</mark> <mark>go</mark> <mark>to</mark> <mark>next</mark> <mark>one</mark>
<mark>}</mark>

50 **<mark>return</mark>** <mark>compressed</mark> <mark>*</mark> <mark>tickSpacing;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-8** **INFO**


   - **Category** Suboptimal    - **Source** TokenPricing.sol


**Recommendation** The precision could be improved by using larger numerator when


inverting the price, such as 2^255, or even 2^256-1. Something like this: if (currencyIs

Currency0) { price = ~uint (0) / price; require (price » 224 == 0); priceX192 = price « 32;


} else { require (price » 160 == 0); priceX192 = price « 96; }

~~<mark>�</mark>~~ <mark>�</mark>

35 <mark>price</mark> <mark>=</mark> <mark>(1</mark> <mark><<</mark> <mark>(FixedPoint96.RESOLUTION</mark> <mark>*</mark> <mark>2))</mark> <mark>/</mark> <mark>price;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

44 <mark>priceX192</mark> <mark>=</mark> <mark>price</mark> <mark><<</mark> <mark>FixedPoint96.RESOLUTION;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


13


**CVF-9** **INFO**


   - **Category** Procedural    - **Source** IMulticall.sol


**Recommendation** In case one of the calls reverts, this function should revert either with


an error message, that includes the index of the failed call as well as the error message


received from it. This error should be declared in this interface.


**Client** **Comment** _Taken_ _right_ _from_ _v4_ _so_ _won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

10 **<mark>function</mark>** <mark>multicall(</mark> **<mark>bytes</mark>** <mark>[]</mark> <mark>calldata</mark> **<mark>data</mark>** <mark>)</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>bytes</mark>** <mark>[]</mark>

_<mark>�→</mark>_ **<mark>memory</mark>** <mark>results);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-10** **INFO**


   - **Category** Procedural    - **Source** IPermit2Forwarder.sol


**Description** Returning an error message from inner call as a normal returned value is a


bad practice.


**Recommendation** Revert in case the inner call reverted, and wrap the original error


message into a higher-level error.


**Client** **Comment** _Taken_ _right_ _from_ _v4_ _so_ _won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>///</mark> <mark>@return</mark> <mark>err</mark> <mark>the</mark> <mark>error</mark> <mark>returned</mark> <mark>by</mark> <mark>a</mark> <mark>reverting</mark> <mark>permit</mark> <mark>call,</mark> <mark>empty</mark>

_<mark>�→</mark>_ <mark>if</mark> <mark>successful</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-11** **INFO**


   - **Category** Suboptimal    - **Source** Multicall.sol


**Description** Forwarding the original error message as is makes it harder to know which


particular operation failed.


**Recommendation** Wrap the original error message into a higher-level error and include


the index of the failed operation into this error as an additional parameter.


**Client** **Comment** _Taken_ _right_ _from_ _v4_ _so_ _won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

16 <mark>//</mark> <mark>bubble</mark> <mark>up</mark> <mark>the</mark> <mark>revert</mark> <mark>reason</mark>
**<mark>assembly</mark>** <mark>{</mark>

**<mark>revert</mark>** <mark>(add(result,</mark> <mark>0x20),</mark> <mark>mload(result))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


14


**CVF-12** **INFO**


   - **Category** Procedural    - **Source** Permit2Forwarder.sol


**Description** Returning onhte the revert reason makes it impossible to distinguish successful


“permit2” call from a failed one that returned no error.


**Recommendation** Return the success flag along with the error.


**Client** **Comment** _Taken_ _right_ _from_ _v4_ _so_ _won’t_ _fix._

~~<mark>�</mark>~~ <mark>�</mark>

23 **<mark>catch</mark>** <mark>(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>reason)</mark> <mark>{</mark>

<mark>err</mark> <mark>=</mark> <mark>reason;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


15


### **7 Recommendations**

**CVF-13** **FIXED**


   - **Category** Procedural    - **Source** HookBasic.sol


**Description** Specifying a particular compiler version makes it harder migrating to newer


versions.


**Recommendation** Specify as “^0.8.0” or as “^0.8.26” is there is something special


regarding this particular version. See also: UERC20.sol, UERC20Factory.sol, USU

PERC20Factory.sol, IPermit2Forwarder.sol, ITokenLauncher.sol, LBPStrategyBasicFac

tory.sol, MerkleClaimFactory.sol, MerkleClaim.sol, LBPStrategyBasic.sol, TickStorage.sol,


AuctionStepStorage.sol, BidStorage.sol, PermitSingleForwarder.sol, TokenCurrencyStor

age.sol, AuctionFactory.sol, Auction.sol, CheckpointStorage.sol.

~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>0.8.26;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-14** **INFO**


   - **Category** Procedural    - **Source** HookBasic.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.

~~<mark>�</mark>~~ <mark>�</mark>

18 **<mark>constructor</mark>** <mark>(IPoolManager</mark> <mark>_poolManager)</mark> <mark>BaseHook(_poolManager)</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-15** **FIXED**


   - **Category** Procedural    - **Source** MigratorParams.sol


**Description** The structure name is similar but not exactly equal to the file name. This make


harder navigating through code.


**Recommendation** Make the structure name and the file name equal to each other.

~~<mark>�</mark>~~ <mark>�</mark>

6 **<mark>struct</mark>** <mark>MigratorParameters</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


16


**CVF-16** **INFO**


   - **Category** Bad datatype    - **Source** MigratorParams.sol


**Recommendation** The type for this field should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>address</mark>** <mark>currency;</mark> <mark>//</mark> <mark>the</mark> <mark>currency</mark> <mark>that</mark> <mark>the</mark> <mark>token</mark> <mark>will</mark> <mark>be</mark> <mark>paired</mark> <mark>with</mark>

_<mark>�→</mark>_ <mark>in</mark> <mark>the</mark> <mark>v4</mark> <mark>pool</mark> <mark>(currency</mark> <mark>that</mark> <mark>the</mark> <mark>auction</mark> <mark>raised</mark> <mark>funds</mark> <mark>in)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-17** **FIXED**


   - **Category** Documentation    - **Source** MigratorParams.sol


**Description** The number format for this field is unclear.


**Recommendation** Explain in a documentation comment.

~~<mark>�</mark>~~ <mark>�</mark>

11 **<mark>uint24</mark>** <mark>tokenSplitToAuction;</mark> <mark>//</mark> <mark>the</mark> <mark>percentage</mark> <mark>of</mark> <mark>the</mark> <mark>total</mark> <mark>supply</mark> <mark>of</mark>

_<mark>�→</mark>_ <mark>the</mark> <mark>token</mark> <mark>that</mark> <mark>will</mark> <mark>be</mark> <mark>sent</mark> <mark>to</mark> <mark>the</mark> <mark>auction</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-18** **INFO**


   - **Category** Bad datatype    - **Source** MigratorParams.sol


**Recommendation** The type for this field should be more specific.

~~<mark>�</mark>~~ <mark>�</mark>

12 **<mark>address</mark>** <mark>auctionFactory;</mark> <mark>//</mark> <mark>the</mark> <mark>Auction</mark> <mark>factory</mark> <mark>that</mark> <mark>will</mark> <mark>be</mark> <mark>used</mark> <mark>to</mark>

_<mark>�→</mark>_ <mark>create</mark> <mark>the</mark> <mark>auction</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-19** **INFO**


   - **Category** Bad naming    - **Source** PositionTypes.sol


**Description** The names of these structures are not directly related to the name of the file


they are declared in. This makes it harder navigating through code.


**Recommendation** Rename to file to better describe its content.

~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>struct</mark>** <mark>BasePositionParams</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

19 **<mark>struct</mark>** <mark>FullRangeParams</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

25 **<mark>struct</mark>** <mark>OneSidedParams</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

31 **<mark>struct</mark>** <mark>TickBounds</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


17


**CVF-20** **INFO**


   - **Category** Bad datatype   - **Source** PositionTypes.sol


**Recommendation** The type for these fields should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>address</mark>** <mark>currency;</mark>
**<mark>address</mark>** <mark>token;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-21** **INFO**


   - **Category** Bad datatype   - **Source** Distribution.sol


**Recommendation** The type for this field should be more specific.

~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>address</mark>** <mark>strategy;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-22** **INFO**


   - **Category** Procedural   - **Source** UERC20.sol


**Description** This version requirement is inconsistent with other files in the same code


base.


**Recommendation** Use consistent version requirements across code base. See also: USU

PERC20.sol, UERC20Factory.sol, USUPERC20Factory.sol, IPermit2Forwarder.sol, ITo

kenLauncher.sol, LBPStrategyBasicFactory.sol, MerkleClaimFactory.sol, MerkleClaim.sol,


LBPStrategyBasic.sol.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>0.8.26;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-23** **INFO**


   - **Category** Procedural   - **Source** BaseUERC20.sol


**Description** We didn’t review this file.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"@solady/src/tokens/ERC20.sol";</mark>

~~<mark>�</mark>~~ <mark>�</mark>


18


**CVF-24** **INFO**


   - **Category** Procedural    - **Source** UERC20MetadataLibrary.sol


**Description** Declaring a top-level structure in a file named after a library makes it harder


navigating through code.


**Recommendation** Move the structure declaration into the library or move it into a separate


file.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>struct</mark>** <mark>UERC20Metadata</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-25** **INFO**


   - **Category** Bad naming    - **Source** UERC20MetadataLibrary.sol


**Description** The function name suggests that the output format is JSON while actually it


is bae64 encoded JSON which is not the same.


**Recommendation** Rename to function properly.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

19 <mark>///</mark> <mark>@notice</mark> <mark>Generates</mark> <mark>a</mark> <mark>base64</mark> <mark>encoded</mark> <mark>JSON</mark> <mark>string</mark> <mark>of</mark> <mark>the</mark> <mark>token</mark>

_<mark>�→</mark>_ <mark>metadata</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

22 **<mark>function</mark>** <mark>toJSON(UERC20Metadata</mark> **<mark>memory</mark>** <mark>metadata)</mark> **<mark>internal</mark>** **<mark>pure</mark>**

_<mark>�→</mark>_ **<mark>returns</mark>** <mark>(</mark> **<mark>string</mark>** **<mark>memory</mark>** <mark>)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-26** **INFO**


   - **Category** Bad naming    - **Source** ITokenFactory.sol


**Recommendation** Events are usually named via nouns, such as “Token”.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>event</mark>** <mark>TokenCreated(</mark> **<mark>address</mark>** <mark>tokenAddress);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


19


**CVF-27** **INFO**


   - **Category** Bad datatype    - **Source** ITokenFactory.sol


**Recommendation** The parameter type should be “IERC20”.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>event</mark>** <mark>TokenCreated(</mark> **<mark>address</mark>** <mark>tokenAddress);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-28** **INFO**


   - **Category** Bad datatype    - **Source** ITokenFactory.sol


**Recommendation** The return type should be “IERC20”.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

33 <mark>)</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>tokenAddress);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-29** **INFO**


   - **Category** Bad datatype    - **Source** IUERC20Factory.sol


**Recommendation** The return type should be “IERC20”.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

35 <mark>)</mark> **<mark>external</mark>** **<mark>view</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-30** **INFO**


   - **Category** Bad datatype    - **Source** IUSUPERC20Factory.sol


**Recommendation** The return type should be “IERC20”.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

41 <mark>)</mark> **<mark>external</mark>** **<mark>view</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


20


**CVF-31** **INFO**


   - **Category** Bad datatype    - **Source** UERC20Factory.sol


**Recommendation** The return type should be “IERC20”.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

23 <mark>)</mark> **<mark>external</mark>** **<mark>view</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

43 <mark>)</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>tokenAddress)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-32** **INFO**


   - **Category** Bad datatype    - **Source** UERC20Factory.sol


**Recommendation** The return type should be “IERC20”.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

43 <mark>)</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>tokenAddress)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-33** **INFO**


   - **Category** Suboptimal    - **Source** UERC20Factory.sol


**Description** This check is redundant, as it is anyway possible to pass a dead recipient


address.


**Recommendation** Remove this check.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

46 **<mark>if</mark>** <mark>(recipient</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0))</mark> <mark>{</mark>

**<mark>revert</mark>** <mark>RecipientCannotBeZeroAddress();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-34** **INFO**


   - **Category** Readability    - **Source** UERC20Factory.sol


**Description** This like looks like a plain assignment, while actually it returns value from the


function.


**Recommendation** Use an explicit return statement.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

69 <mark>tokenAddress</mark> <mark>=</mark> **<mark>address</mark>** <mark>(</mark> **<mark>new</mark>** <mark>UERC20{salt:</mark> <mark>salt}());</mark>

~~<mark>�</mark>~~ <mark>�</mark>


21


**CVF-35** **INFO**


   - **Category** Bad datatype    - **Source** USUPERC20Factory.sol


**Recommendation** The return type should be “IERC20”.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

24 <mark>)</mark> **<mark>external</mark>** **<mark>view</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

44 <mark>)</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>tokenAddress)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-36** **INFO**


   - **Category** Suboptimal    - **Source** USUPERC20Factory.sol


**Description** This check is redundant, as it is anyway possible to pass a dead recipient


address.


**Recommendation** Remove this check.


**Client** **Comment** _Not_ _changing_ _anything_ _in_ _factories_ _folder._

~~<mark>�</mark>~~ <mark>�</mark>

54 **<mark>if</mark>** <mark>(recipient</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0))</mark> <mark>{</mark>

**<mark>revert</mark>** <mark>RecipientCannotBeZeroAddress();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-37** **INFO**


   - **Category** Suboptimal    - **Source** TickCalculations.sol


**Recommendation** This assembly block seems redundant, as the same logic could be


implemented in pure Solidity.


**Client** **Comment** _Taken_ _right_ _from_ _v4_ _so_ _won’t_ _fix_

~~<mark>�</mark>~~ <mark>�</mark>

17 **<mark>assembly</mark>** <mark>("memory-safe")</mark> <mark>{</mark>

<mark>tickSpacing</mark> <mark>:=</mark> <mark>signextend(2,</mark> <mark>tickSpacing)</mark>
<mark>let</mark> <mark>minTick</mark> <mark>:=</mark> <mark>sub(sdiv(MIN_TICK,</mark> <mark>tickSpacing),</mark> <mark>slt(smod(</mark>

_<mark>�→</mark>_ <mark>MIN_TICK,</mark> <mark>tickSpacing),</mark> <mark>0))</mark>

20 <mark>let</mark> <mark>maxTick</mark> <mark>:=</mark> <mark>sdiv(MAX_TICK,</mark> <mark>tickSpacing)</mark>
<mark>let</mark> <mark>numTicks</mark> <mark>:=</mark> <mark>add(sub(maxTick,</mark> <mark>minTick),</mark> <mark>1)</mark>
<mark>result</mark> <mark>:=</mark> <mark>div(sub(shl(128,</mark> <mark>1),</mark> <mark>1),</mark> <mark>numTicks)</mark>
<mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


22


**CVF-38** **FIXED**


   - **Category** Documentation    - **Source** TokenPricing.sol


**Description** The number format of the parameter is unclear.


**Recommendation** Explain in a documentation comment.

~~<mark>�</mark>~~ <mark>�</mark>

14 <mark>error</mark> <mark>InvalidPrice(</mark> **<mark>uint256</mark>** <mark>price);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-39** **FIXED**


   - **Category** Suboptimal    - **Source** TokenPricing.sol


**Recommendation** This error could be made more useful by adding certain parameters


into it.

~~<mark>�</mark>~~ <mark>�</mark>

17 <mark>error</mark> <mark>AmountOverflow();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-40** **FIXED**


   - **Category** Procedural    - **Source** ParamsBuilder.sol


**Recommendation** These imports should be merged together.

~~<mark>�</mark>~~ <mark>�</mark>

6 **<mark>import</mark>** <mark>{FullRangeParams,</mark> <mark>OneSidedParams}</mark> <mark>from</mark> <mark>"../types/</mark>

_<mark>�→</mark>_ <mark>PositionTypes.sol";</mark>
**<mark>import</mark>** <mark>{TickBounds}</mark> <mark>from</mark> <mark>"../types/PositionTypes.sol";</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-41** **INFO**


   - **Category** Procedural    - **Source** ActionsBuilder.sol


**Recommendation** This could be merged into a single bytes5 value.

~~<mark>�</mark>~~ <mark>�</mark>

15 **<mark>uint8</mark>** <mark>(Actions.SETTLE),</mark>
**<mark>uint8</mark>** <mark>(Actions.SETTLE),</mark>
**<mark>uint8</mark>** <mark>(Actions.MINT_POSITION_FROM_DELTAS),</mark>
**<mark>uint8</mark>** <mark>(Actions.CLEAR_OR_TAKE),</mark>
**<mark>uint8</mark>** <mark>(Actions.CLEAR_OR_TAKE)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


23


**CVF-42** **INFO**


   - **Category** Procedural    - **Source** ActionsBuilder.sol


**Recommendation** This could be merged into a single bytes3 values.

~~<mark>�</mark>~~ <mark>�</mark>

31 **<mark>uint8</mark>** <mark>(Actions.SETTLE),</mark>
**<mark>uint8</mark>** <mark>(Actions.MINT_POSITION_FROM_DELTAS),</mark>
**<mark>uint8</mark>** <mark>(Actions.CLEAR_OR_TAKE)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-43** **INFO**


   - **Category** Suboptimal    - **Source** StrategyPlanner.sol


**Description** The same condition is checked twice.


**Recommendation** Refactor the code to check only once.

~~<mark>�</mark>~~ <mark>�</mark>

87 <mark>currencyIsCurrency0</mark> <mark>==</mark> <mark>oneSidedParams.inToken</mark> <mark>?</mark> <mark>0</mark> <mark>:</mark> <mark>oneSidedParams.</mark>

_<mark>�→</mark>_ <mark>amount,</mark>
<mark>currencyIsCurrency0</mark> <mark>==</mark> <mark>oneSidedParams.inToken</mark> <mark>?</mark> <mark>oneSidedParams.</mark>

_<mark>�→</mark>_ <mark>amount</mark> <mark>:</mark> <mark>0</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-44** **INFO**


   - **Category** Suboptimal    - **Source** StrategyPlanner.sol


**Description** Here the position liquidity is compared to the maximum liquidity per tick, even


though the position can be wider than one tick.


**Recommendation** Compare to the maximum liquidity of a position with the same width


and the current position.

~~<mark>�</mark>~~ <mark>�</mark>

91 **<mark>if</mark>** <mark>(baseParams.liquidity</mark> <mark>+</mark> <mark>newLiquidity</mark> <mark>></mark> <mark>baseParams.poolTickSpacing</mark>

_<mark>�→</mark>_ <mark>.tickSpacingToMaxLiquidityPerTick())</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


24


**CVF-45** **INFO**


   - **Category** Suboptimal    - **Source** StrategyPlanner.sol


**Description** The same expreion is check twice.


**Recommendation** Refactor the code to check only once.

~~<mark>�</mark>~~ <mark>�</mark>

96 <mark>currency0:</mark> <mark>Currency.wrap(currencyIsCurrency0</mark> <mark>?</mark> <mark>baseParams.currency</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>baseParams.token),</mark>
<mark>currency1:</mark> <mark>Currency.wrap(currencyIsCurrency0</mark> <mark>?</mark> <mark>baseParams.token</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>baseParams.currency),</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-46** **INFO**


   - **Category** Bad naming    - **Source** ILBPStrategyBasic.sol


**Recommendation** Event are usually named via nouns, such as “Migration” or “Auction”.

~~<mark>�</mark>~~ <mark>�</mark>

13 **<mark>event</mark>** <mark>Migrated(PoolKey</mark> **<mark>indexed</mark>** <mark>key,</mark> **<mark>uint160</mark>** <mark>initialSqrtPriceX96);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

17 **<mark>event</mark>** <mark>AuctionCreated(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>auction);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

25 **<mark>event</mark>** <mark>TokensSwept(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>operator,</mark> **<mark>uint256</mark>** <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

28 **<mark>event</mark>** <mark>CurrencySwept(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>operator,</mark> **<mark>uint256</mark>** <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-47** **INFO**


   - **Category** Bad datatype    - **Source** ILBPStrategyBasic.sol


**Recommendation** The parameter type should be more specific.

~~<mark>�</mark>~~ <mark>�</mark>

17 **<mark>event</mark>** <mark>AuctionCreated(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>auction);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-48** **INFO**


   - **Category** Bad datatype    - **Source** ITokenLauncher.sol


**Recommendation** The type for the “tokenAddress” parameters shold be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

15 **<mark>event</mark>** <mark>TokenCreated(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>tokenAddress);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

21 **<mark>event</mark>** <mark>TokenDistributed(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>tokenAddress,</mark> **<mark>address</mark>** **<mark>indexed</mark>**

_<mark>�→</mark>_ <mark>distributionContract,</mark> **<mark>uint256</mark>** <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


25


**CVF-49** **INFO**


   - **Category** Bad naming    - **Source** ITokenLauncher.sol


**Recommendation** Events are usually named via nouns, such as “Token” or “Distribution”.

~~<mark>�</mark>~~ <mark>�</mark>

15 **<mark>event</mark>** <mark>TokenCreated(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>tokenAddress);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

21 **<mark>event</mark>** <mark>TokenDistributed(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>tokenAddress,</mark> **<mark>address</mark>** **<mark>indexed</mark>**

_<mark>�→</mark>_ <mark>distributionContract,</mark> **<mark>uint256</mark>** <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-50** **INFO**


   - **Category** Bad datatype    - **Source** ITokenLauncher.sol


**Recommendation** The type for this argument should be more specific.

~~<mark>�</mark>~~ <mark>�</mark>

37 **<mark>address</mark>** <mark>factory,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-51** **INFO**


   - **Category** Bad datatype    - **Source** ITokenLauncher.sol


**Recommendation** The return type should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

44 <mark>)</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>tokenAddress);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-52** **INFO**


   - **Category** Bad datatype    - **Source** ITokenLauncher.sol


**Recommendation** The type for the “tokenAddress” argument should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

52 **<mark>function</mark>** <mark>distributeToken(</mark> **<mark>address</mark>** <mark>tokenAddress,</mark> <mark>Distribution</mark> **<mark>memory</mark>**

_<mark>�→</mark>_ <mark>distribution,</mark> **<mark>bool</mark>** <mark>payerIsUser,</mark> **<mark>bytes32</mark>** <mark>salt)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


26


**CVF-53** **INFO**


   - **Category** Bad datatype    - **Source**


LBPStrategyBasicFactory.sol


**Recommendation** The type for the “token” argument should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

27 **<mark>function</mark>** <mark>initializeDistribution(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>totalSupply,</mark>

_<mark>�→</mark>_ **<mark>bytes</mark>** <mark>calldata</mark> <mark>configData,</mark> **<mark>bytes32</mark>** <mark>salt)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

53 **<mark>function</mark>** <mark>getLBPAddress(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>totalSupply,</mark> **<mark>bytes</mark>**

_<mark>�→</mark>_ <mark>calldata</mark> <mark>configData,</mark> **<mark>bytes32</mark>** <mark>salt,</mark> **<mark>address</mark>** **<mark>sender</mark>** <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-54** **INFO**


   - **Category** Bad datatype    - **Source**


LBPStrategyBasicFactory.sol


**Recommendation** The return type should be more specific.

~~<mark>�</mark>~~ <mark>�</mark>

56 **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-55** **INFO**


   - **Category** Bad datatype    - **Source** MerkleClaimFactory.sol


**Recommendation** The type for the “token” argument should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

19 **<mark>function</mark>** <mark>initializeDistribution(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>uint256</mark>** <mark>totalSupply,</mark>

_<mark>�→</mark>_ **<mark>bytes</mark>** <mark>calldata</mark> <mark>configData,</mark> **<mark>bytes32</mark>** <mark>salt)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

40 **<mark>function</mark>** <mark>getMerkleClaimAddress(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>bytes</mark>** <mark>calldata</mark>

_<mark>�→</mark>_ <mark>configData,</mark> **<mark>bytes32</mark>** <mark>salt,</mark> **<mark>address</mark>** **<mark>sender</mark>** <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-56** **INFO**


   - **Category** Procedural    - **Source** MerkleClaim.sol


**Description** We didn’t review this file.

~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>import</mark>** <mark>{MerkleDistributorWithDeadline}</mark> <mark>from</mark> <mark>"merkle-distributor/</mark>

_<mark>�→</mark>_ <mark>contracts/MerkleDistributorWithDeadline.sol";</mark>

~~<mark>�</mark>~~ <mark>�</mark>


27


**CVF-57** **INFO**


   - **Category** Bad datatype    - **Source** MerkleClaim.sol


**Recommendation** The type for the “_token” argument should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

11 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_token,</mark> **<mark>bytes32</mark>** <mark>_merkleRoot,</mark> **<mark>address</mark>** <mark>_owner,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>_endTime)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-58** **INFO**


   - **Category** Suboptimal    - **Source** MerkleClaim.sol


**Description** This check is redundant, as it is anyway possible to pass a dead token.


**Recommendation** Remove this check.

~~<mark>�</mark>~~ <mark>�</mark>

14 **<mark>if</mark>** <mark>(_token</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0))</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-59** **INFO**


   - **Category** Procedural    - **Source** MerkleClaim.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.

~~<mark>�</mark>~~ <mark>�</mark>

22 **<mark>function</mark>** <mark>onTokensReceived()</mark> **<mark>external</mark>** <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-60** **INFO**


   - **Category** Suboptimal    - **Source** LBPStrategyBasic.sol


**Description** This denominator is unconventional.


**Recommendation** Consider using more conventional denominator, such as 1e8 or 1e18.

~~<mark>�</mark>~~ <mark>�</mark>

41 <mark>///</mark> <mark>@notice</mark> <mark>The</mark> <mark>maximum</mark> <mark>percentage</mark> <mark>of</mark> <mark>the</mark> <mark>supply</mark> <mark>for</mark> <mark>distribution</mark>

_<mark>�→</mark>_ <mark>that</mark> <mark>can</mark> <mark>be</mark> <mark>sent</mark> <mark>to</mark> <mark>the</mark> <mark>auction,</mark> <mark>expressed</mark> <mark>in</mark> <mark>mps</mark> <mark>(1e7</mark> <mark>=</mark> <mark>100%)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


28


**CVF-61** **INFO**


   - **Category** Bad datatype    - **Source** LBPStrategyBasic.sol


**Recommendation** The type for these variables should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

45 **<mark>address</mark>** **<mark>public</mark>** <mark>immutable</mark> <mark>token;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

47 **<mark>address</mark>** **<mark>public</mark>** <mark>immutable</mark> <mark>currency;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-62** **FIXED**


   - **Category** Documentation    - **Source** LBPStrategyBasic.sol


**Description** The number format for this variable is unclear.


**Recommendation** Explain in the documentation comment.

~~<mark>�</mark>~~ <mark>�</mark>

49 <mark>///</mark> <mark>@notice</mark> <mark>The</mark> <mark>LP</mark> <mark>fee</mark> <mark>that</mark> <mark>the</mark> <mark>v4</mark> <mark>pool</mark> <mark>will</mark> <mark>use</mark>

50 **<mark>uint24</mark>** **<mark>public</mark>** <mark>immutable</mark> <mark>poolLPFee;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-63** **INFO**


   - **Category** Bad datatype    - **Source** LBPStrategyBasic.sol


**Recommendation** The type for this argument should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

80 **<mark>address</mark>** <mark>_token,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-64** **FIXED**


   - **Category** Suboptimal    - **Source** LBPStrategyBasic.sol


**Description** This “mulDiv” call is performed twice: once here, and another time inside the


“_validateMigratorParams” call above.


**Recommendation** Refactor the code to avoid calculating the same number twice.

~~<mark>�</mark>~~ <mark>�</mark>

98 <mark>_totalSupply</mark> <mark>-</mark> <mark>FullMath.mulDiv(_totalSupply,</mark> <mark>_migratorParams.</mark>

_<mark>�→</mark>_ <mark>tokenSplitToAuction,</mark> <mark>MAX_TOKEN_SPLIT);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


29


**CVF-65** **INFO**


    - **Category** Suboptimal    - **Source** LBPStrategyBasic.sol


**Description** The comparison to zero address is redundant, as it is anyway possible to


pass a dead token address.


**Recommendation** Remove redundant check.

~~<mark>�</mark>~~ <mark>�</mark>

189 <mark>//</mark> <mark>token</mark> <mark>validation</mark> <mark>(cannot</mark> <mark>be</mark> <mark>zero</mark> <mark>address</mark> <mark>or</mark> <mark>the</mark> <mark>same</mark> <mark>as</mark> <mark>the</mark>

_<mark>�→</mark>_ <mark>currency)</mark>

190 **<mark>else</mark>** **<mark>if</mark>** <mark>(_token</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0)</mark> <mark>||</mark> <mark>_token</mark> <mark>==</mark> <mark>migratorParams.currency)</mark>

_<mark>�→</mark>_ <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-66** **INFO**


    - **Category** Procedural    - **Source** LBPStrategyBasic.sol


**Description** The current currency balance is queried twice.


**Recommendation** Refactor the code to query it once and reuse.

~~<mark>�</mark>~~ <mark>�</mark>

251 **<mark>if</mark>** <mark>(Currency.wrap(currency).balanceOf(</mark> **<mark>address</mark>** <mark>(</mark> **<mark>this</mark>** <mark>))</mark> <mark><</mark>

_<mark>�→</mark>_ <mark>currencyAmount)</mark> <mark>{</mark>
**<mark>revert</mark>** <mark>InsufficientCurrency(currencyAmount,</mark> <mark>Currency.wrap(</mark>

_<mark>�→</mark>_ <mark>currency).balanceOf(</mark> **<mark>address</mark>** <mark>(</mark> **<mark>this</mark>** <mark>)));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-67** **INFO**


    - **Category** Procedural    - **Source** LBPStrategyBasic.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.

~~<mark>�</mark>~~ <mark>�</mark>

452 <mark>receive()</mark> **<mark>external</mark>** **<mark>payable</mark>** <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-68** **FIXED**


    - **Category** Procedural    - **Source** Multicall.sol


**Description** Consider specifying as “^0.8.0” unless there is something special regarding


this particular version.

~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.23;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


30


**CVF-69** **INFO**


   - **Category** Procedural    - **Source** TokenLauncher.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.

~~<mark>�</mark>~~ <mark>�</mark>

20 **<mark>constructor</mark>** <mark>(IAllowanceTransfer</mark> <mark>_permit2)</mark> <mark>Permit2Forwarder(_permit2)</mark>

_<mark>�→</mark>_ <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-70** **INFO**


   - **Category** Bad datatype    - **Source** TokenLauncher.sol


**Recommendation** The type for this argument should be “ITokenFactory”.

~~<mark>�</mark>~~ <mark>�</mark>

24 **<mark>address</mark>** <mark>factory,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-71** **INFO**


   - **Category** Bad datatype    - **Source** TokenLauncher.sol


**Recommendation** The return type should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

31 <mark>)</mark> **<mark>external</mark>** <mark>override</mark> **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>tokenAddress)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-72** **INFO**


   - **Category** Suboptimal    - **Source** TokenLauncher.sol


**Description** This check is redundant, as it is anyway possible to pass a dead recipient


address.


**Recommendation** Remove this check.

~~<mark>�</mark>~~ <mark>�</mark>

32 **<mark>if</mark>** <mark>(recipient</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0))</mark> <mark>{</mark>

**<mark>revert</mark>** <mark>RecipientCannotBeZeroAddress();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


31


**CVF-73** **INFO**


   - **Category** Bad datatype    - **Source** TokenLauncher.sol


**Recommendation** The type for the “token” argument should be “IERC20”.

~~<mark>�</mark>~~ <mark>�</mark>

43 **<mark>function</mark>** <mark>distributeToken(</mark> **<mark>address</mark>** <mark>token,</mark> <mark>Distribution</mark> <mark>calldata</mark>

_<mark>�→</mark>_ <mark>distribution,</mark> **<mark>bool</mark>** <mark>payerIsUser,</mark> **<mark>bytes32</mark>** <mark>salt)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

74 **<mark>function</mark>** <mark>_transferToken(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>from,</mark> **<mark>address</mark>** <mark>to,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>amount)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


32


dmitry@abdkconsulting.com


<u>[twitter.com/ABDKconsulting](https://twitter.com/ABDKconsulting)</u>



<u>[abdk.consulting](https://abdk.consulting/)</u>


<u>[linkedin.com/company/abdk-consulting](https://linkedin.com/company/abdk-consulting)</u>


