## v. 0.9 Uniswap

# Uniswap. v4-core

## 5th September 2024


### **Contents**

**1** **Changelog** **7**


**2** **Introduction** **8**


**3** **Project** **scope** **9**


**4** **Methodology** **11**


**5** **Our** **findings** **12**


**6** **Major** **Issues** **13**


CVF-1. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-2. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


CVF-3. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


CVF-4. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15


CVF-5. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-6. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-7. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-8. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-9. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-10. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-11. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-12. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19


CVF-13. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19


CVF-14. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-15. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-16. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-17. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


**7** **Moderate** **Issues** **22**


CVF-18. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-19. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-20. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-21. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-22. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-23. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-24. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-25. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-26. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-27. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-28. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-29. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-30. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-31. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-32. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-33. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-34. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-35. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-36. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-37. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-38. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-39. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-40. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-41. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-42. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-43. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-44. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-45. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


CVF-46. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


CVF-47. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33


CVF-48. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33


CVF-49. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-50. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


**8** **Minor** **Issues** **35**


CVF-51. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-52. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-53. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-54. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-55. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-56. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-57. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37


CVF-58. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37


CVF-59. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37


CVF-60. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38


CVF-61. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38


CVF-62. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38


CVF-63. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39


CVF-64. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39


CVF-65. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39


CVF-66. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40


CVF-67. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40


CVF-68. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40


CVF-69. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-70. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-71. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-72. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-73. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42


CVF-74. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42


CVF-75. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42


CVF-76. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43


CVF-77. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43


CVF-78. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43


CVF-79. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43


CVF-80. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44


CVF-81. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44


CVF-82. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44


CVF-83. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45


CVF-84. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45


CVF-85. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45


CVF-86. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46


CVF-87. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46


CVF-88. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46


CVF-89. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46


CVF-90. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47


CVF-91. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47


CVF-92. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47


CVF-93. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47


CVF-94. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48


CVF-95. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48


CVF-96. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48


CVF-97. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49


CVF-98. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49


CVF-99. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49


CVF-100. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50


CVF-101. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50


CVF-102. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50


CVF-103. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51


CVF-104. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51


CVF-105. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51


CVF-106. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52


CVF-107. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52


CVF-108. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52


CVF-109. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53


CVF-110. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53


CVF-111. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53


CVF-112. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54


CVF-113. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54


CVF-114. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54


CVF-115. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55


CVF-116. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55


CVF-117. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55


CVF-118. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56


CVF-119. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56


CVF-120. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56


CVF-121. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56


CVF-122. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57


CVF-123. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57


CVF-124. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57


CVF-125. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58


CVF-126. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59


CVF-127. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60


CVF-128. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60


CVF-129. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60


CVF-130. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60


CVF-131. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61


CVF-132. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61


CVF-133. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61


CVF-134. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62


CVF-135. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62


CVF-136. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62


CVF-137. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63


CVF-138. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63


CVF-139. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63


CVF-140. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64


CVF-141. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64


CVF-142. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64


CVF-143. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64


CVF-144. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65


CVF-145. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65


CVF-146. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65


CVF-147. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66


CVF-148. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66


CVF-149. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66


CVF-150. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66


CVF-151. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67


CVF-152. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67


CVF-153. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67


CVF-154. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67


CVF-155. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68


CVF-156. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68


CVF-157. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68


CVF-158. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69


CVF-159. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69


CVF-160. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69


CVF-161. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70


CVF-162. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70


CVF-163. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70


CVF-164. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71


CVF-165. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71


CVF-166. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71


CVF-167. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72


CVF-168. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72


CVF-169. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72


CVF-170. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73


CVF-171. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73


CVF-172. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73


CVF-173. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73


CVF-174. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74


CVF-175. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74


CVF-176. Reported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74


### **1 Changelog**

# Date Author Description


0.1 05.09.24 D. Khovratovich Initial Draft


0.2 05.09.24 D. Khovratovich Minor revision


0.9 05.09.24 D. Khovratovich Release



7


### **2 Introduction**

**All** **modifications** **to** **this** **document** **are** **prohibited.** **Violators** **will** **be** **prosecuted** **to** **the**


**full** **extent** **of** **the** **U.S.** **law.**


The following document provides the result of the audit performed by ABDK Consulting


(Mikhail Vladimirov and Dmitry Khovratovich) at the customer request. The audit goal is a


general review of the smart contracts structure, critical/major bugs detection and issuing


the general recommendations.


Uniswap V4, the latest iteration of the Uniswap protocol, is a significant advancement in


decentralized exchanges (DEXs) and automated market makers (AMMs).


8


### **3 Project scope**

We were asked to review:


  - [Original](https://github.com/Uniswap/v4-core/blob/4caac19fcecbe99e830c93d4022c5acbc22ecea2) Code


Files:


**/**


ERC6909.sol ERC6909Claims.sol Extsload.sol


Exttload.sol NoDelegateCall.sol PoolManager.sol


ProtocolFees.sol


**interfaces/callback/**


IUnlockCallback.sol


**interfaces/external/**


IERC20Minimal.sol IERC6909Claims.sol


**interfaces/**


IExtsload.sol IExttload.sol IHooks.sol


IProtocolFeeCon


IPoolManager.sol



IProtocolFees.sol



**libraries/**



troller.sol


BitMath.sol CurrencyDelta.sol CustomRevert.sol


UnsafeMath.sol FixedPoint96.sol FixedPoint128.sol


FullMath.sol Hooks.sol LiquidityMath.sol


Lock.sol LPFeeLibrary.sol NonZeroDeltaCount.sol


ParseBytes.sol Pool.sol Position.sol


ProtocolFeeLibrary.sol Reserves.sol SafeCast.sol


SqrtPriceMath.sol StateLibrary.sol SwapMath.sol


TickBitmap.sol TickMath.sol TransientStateLibrary.sol



9


**types/**


BalanceDelta.sol BeforeSwapDelta.sol Currency.sol


PoolId.sol PoolKey.sol Slot0.sol


**All** **found** **issues** **were** **left** **as** **is.**


**After** **fixing** **the** **indicated** **issues,** **the** **smart** **contracts** **should** **be** **re-audited.**



10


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


11


### **5 Our findings**

We found 17 major, and a few less important issues.



**17** **0**



12


### **6 Major Issues**

**CVF-1** **Reported**


   - **Category** Flaw    - **Source** TickBitmap.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

22 <mark>sdiv(tick,</mark> <mark>tickSpacing),</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

24 <mark>slt(smod(tick,</mark> <mark>tickSpacing),</mark> <mark>0)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

36 <mark>wordPos</mark> <mark>:=</mark> <mark>sar(8,</mark> <mark>tick)</mark>
<mark>bitPos</mark> <mark>:=</mark> <mark>and(tick,</mark> <mark>0xff)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

53 **<mark>if</mark>** <mark>smod(tick,</mark> <mark>tickSpacing)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

55 <mark>mstore(0x20,</mark> <mark>tick)</mark>
<mark>mstore(0x40,</mark> <mark>tickSpacing)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

59 <mark>tick</mark> <mark>:=</mark> <mark>sdiv(tick,</mark> <mark>tickSpacing)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

62 <mark>mstore(0,</mark> <mark>sar(8,</mark> <mark>tick))</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

68 <mark>sstore(slot,</mark> <mark>xor(sload(slot),</mark> <mark>shl(and(tick,</mark> <mark>0xff),</mark> <mark>1)))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


13


**CVF-2** **Reported**


   - **Category** Flaw    - **Source** Position.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

44 <mark>mstore(0x06,</mark> <mark>tickUpper)</mark> <mark>//</mark> <mark>[0x23,</mark> <mark>0x26)</mark>
<mark>mstore(0x03,</mark> <mark>tickLower)</mark> <mark>//</mark> <mark>[0x20,</mark> <mark>0x23)</mark>
<mark>mstore(0,</mark> <mark>owner)</mark> <mark>//</mark> <mark>[0x0c,</mark> <mark>0x20)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-3** **Reported**


   - **Category** Flaw    - **Source** TickMath.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

55 <mark>let</mark> <mark>mask</mark> <mark>:=</mark> <mark>sar(255,</mark> <mark>tick)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

59 <mark>absTick</mark> <mark>:=</mark> <mark>xor(mask,</mark> <mark>add(mask,</mark> <mark>tick))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


14


**CVF-4** **Reported**


    - **Category** Flaw    - **Source** SqrtPriceMath.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

105 **<mark>if</mark>** <mark>iszero(gt(sqrtPX96,</mark> <mark>quotient))</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

131 **<mark>if</mark>** <mark>or(iszero(sqrtPX96),</mark> <mark>iszero(liquidity))</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

157 **<mark>if</mark>** <mark>or(iszero(sqrtPX96),</mark> <mark>iszero(liquidity))</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

187 **<mark>if</mark>** <mark>iszero(sqrtPriceAX96)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

205 <mark>let</mark> <mark>diff</mark> <mark>:=</mark> <mark>sub(a,</mark> <mark>b)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


15


**CVF-5** **Reported**


   - **Category** Flaw    - **Source** SwapMath.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

29 <mark>let</mark> <mark>nextOrLimit</mark> <mark>:=</mark> <mark>xor(lt(sqrtPriceNextX96,</mark> <mark>sqrtPriceLimitX96),</mark>

_<mark>�→</mark>_ <mark>zeroForOne)</mark>

30 <mark>let</mark> <mark>symDiff</mark> <mark>:=</mark> <mark>xor(sqrtPriceNextX96,</mark> <mark>sqrtPriceLimitX96)</mark>
<mark>sqrtPriceTargetX96</mark> <mark>:=</mark> <mark>xor(sqrtPriceLimitX96,</mark> <mark>mul(symDiff,</mark>

_<mark>�→</mark>_ <mark>nextOrLimit))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-6** **Reported**


   - **Category** Procedural    - **Source** SwapMath.sol


**Description** Underflow shouldn’t be possible here, but the logic that is supposed to


guarantee this is in other files. Relying on it introduces hidden relationship between distant


code parts.


**Recommendation** Use safe subtraction.


~~<mark>�</mark>~~ <mark>�</mark>

78 <mark>feeAmount</mark> <mark>=</mark> **<mark>uint256</mark>** <mark>(-amountRemaining)</mark> <mark>-</mark> <mark>amountIn;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


16


**CVF-7** **Reported**


    - **Category** Flaw    - **Source** ProtocolFeeLibrary.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

27 <mark>let</mark> <mark>isOneForZeroFeeOk</mark> <mark>:=</mark> <mark>lt(self,</mark> <mark>FEE_1_THRESHOLD)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

38 <mark>let</mark> <mark>numerator</mark> <mark>:=</mark> <mark>mul(self,</mark> <mark>lpFee)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

40 <mark>swapFee</mark> <mark>:=</mark> <mark>sub(add(self,</mark> <mark>lpFee),</mark> <mark>divRoundingUp)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-8** **Reported**


    - **Category** Overflow/Underflow    - **Source** Pool.sol


**Description** Phantom overflow is possible here.


**Recommendation** Use the “mulDiv” function.


~~<mark>�</mark>~~ <mark>�</mark>

384 **<mark>uint256</mark>** <mark>delta</mark> <mark>=</mark> <mark>(step.amountIn</mark> <mark>+</mark> <mark>step.feeAmount)</mark> <mark>*</mark> <mark>protocolFee</mark> <mark>/</mark>

_<mark>�→</mark>_ <mark>ProtocolFeeLibrary.PIPS_DENOMINATOR;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


17


**CVF-9** **Reported**


    - **Category** Flaw    - **Source** Pool.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

552 <mark>liquidityGrossAfter,</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

554 <mark>shl(128,</mark> <mark>liquidityNet)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-10** **Reported**


    - **Category** Overflow/Underflow    - **Source** NonZeroDeltaCount.sol


**Description** Relying on business-level constraints for preventing low-level problems,


such as underflow is a bid practice, as it introduces hidden relationships in the code.


**Recommendation** Add proper underflow check.


~~<mark>�</mark>~~ <mark>�</mark>

28 <mark>///</mark> <mark>Current</mark> <mark>usage</mark> <mark>ensures</mark> <mark>this</mark> <mark>will</mark> <mark>not</mark> <mark>happen</mark> <mark>because</mark> <mark>we</mark> <mark>call</mark>

_<mark>�→</mark>_ <mark>decrement</mark> <mark>with</mark> <mark>known</mark> <mark>boundaries</mark> <mark>(only</mark> <mark>up</mark> <mark>to</mark> <mark>the</mark> <mark>number</mark> <mark>of</mark>
_<mark>�→</mark>_ <mark>times</mark> <mark>we</mark> <mark>call</mark> <mark>increment).</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-11** **Reported**


    - **Category** Unclear behavior    - **Source** Reserves.sol


**Description** This doesn’t allow distinguishing value == 0 and value == ZERO_BALANCE.


**Recommendation** Explicitly forbid passing “ZERO_BALANCE” as “value”.


~~<mark>�</mark>~~ <mark>�</mark>

19 **<mark>if</mark>** <mark>(</mark> **<mark>value</mark>** <mark>==</mark> <mark>0)</mark> **<mark>value</mark>** <mark>=</mark> <mark>ZERO_BALANCE;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


18


**CVF-12** **Reported**


   - **Category** Flaw    - **Source** TransientStateLibrary.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

30 <mark>mstore(32,</mark> <mark>currency)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

47 <mark>mstore(0,</mark> <mark>caller_)</mark>
<mark>mstore(32,</mark> <mark>currency)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-13** **Reported**


   - **Category** Flaw    - **Source** CurrencyDelta.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

12 <mark>mstore(0,</mark> <mark>caller_)</mark>
<mark>mstore(32,</mark> <mark>currency)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


19


**CVF-14** **Reported**


   - **Category** Flaw    - **Source** LiquidityMath.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

12 <mark>z</mark> <mark>:=</mark> <mark>add(x,</mark> <mark>y)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-15** **Reported**


   - **Category** Flaw    - **Source** Extsload.sol


**Description** This assumes that the copied ABI offset is 0x20 which is not actually guar

anteed.


**Recommendation** Explicitly store the 0x20 value at the memory offset zero.


~~<mark>�</mark>~~ <mark>�</mark>

42 <mark>//</mark> <mark>Copy</mark> <mark>the</mark> <mark>abi</mark> <mark>offset</mark> <mark>of</mark> <mark>dynamic</mark> <mark>array</mark> <mark>and</mark> <mark>the</mark> <mark>length</mark> <mark>of</mark> <mark>the</mark> <mark>array</mark>

_<mark>�→</mark>_ <mark>to</mark> <mark>memory.</mark>
<mark>calldatacopy(0,</mark> <mark>0x04,</mark> <mark>0x40)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-16** **Reported**


   - **Category** Flaw    - **Source** Exttload.sol


**Description** This assumes that the copied ABI offset is 0x20 which is not actually guar

anteed.


**Recommendation** Explicitly store the 0x20 value at the memory offset zero.


~~<mark>�</mark>~~ <mark>�</mark>

23 <mark>//</mark> <mark>Copy</mark> <mark>the</mark> <mark>abi</mark> <mark>offset</mark> <mark>of</mark> <mark>dynamic</mark> <mark>array</mark> <mark>and</mark> <mark>the</mark> <mark>length</mark> <mark>of</mark> <mark>the</mark> <mark>array</mark>

_<mark>�→</mark>_ <mark>to</mark> <mark>memory.</mark>
<mark>calldatacopy(0,</mark> <mark>0x04,</mark> <mark>0x40)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


20


**CVF-17** **Reported**


   - **Category** Unclear behavior    - **Source** ProtocolFees.sol


**Description** As “data” is allowed to be shorter than 32 bytes, this could read after the


“data” contents.


**Recommendation** Require “data.length“ to be exactly 32 bytes.


~~<mark>�</mark>~~ <mark>�</mark>

80 <mark>returnData</mark> <mark>:=</mark> <mark>mload(add(_data,</mark> <mark>0x20))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


21


### **7 Moderate Issues**

**CVF-18** **Reported**


   - **Category** Procedural    - **Source** Currency.sol


**Description** Any data returned by the failed call is lost here.


**Recommendation** Included the data, returned by the failed call, into the error.


~~<mark>�</mark>~~ <mark>�</mark>

46 <mark>mstore(0x00,</mark> <mark>0xf4b3b1bc)</mark> <mark>//</mark> <mark>`NativeTransferFailed()`.</mark>
**<mark>revert</mark>** <mark>(0x1c,</mark> <mark>0x04)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-19** **Reported**


   - **Category** Procedural    - **Source** Currency.sol


**Description** Any data returned by the failed call is lost here.


**Recommendation** Included the data, returned by the failed call, into the error.


~~<mark>�</mark>~~ <mark>�</mark>

64 <mark>mstore(0x00,</mark> <mark>0xf27f64e4)</mark> <mark>//</mark> <mark>`ERC20TransferFailed()`.</mark>
**<mark>revert</mark>** <mark>(0x1c,</mark> <mark>0x04)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-20** **Reported**


   - **Category** Documentation    - **Source** Currency.sol


**Description** The comment is inaccurate, as this line doesn’t restore, but rather set to zero


the overwritten part of the free memory pointer. Such technic looks like a dirty hack.


**Recommendation** Use memory referred by the free memory pointer rather than the first


two memory slots. This would make memory access a bit more expensive, but will make


restoring the free memory pointer unnecessary.


~~<mark>�</mark>~~ <mark>�</mark>

67 <mark>mstore(0x34,</mark> <mark>0)</mark> <mark>//</mark> <mark>Restore</mark> <mark>the</mark> <mark>part</mark> <mark>of</mark> <mark>the</mark> <mark>free</mark> <mark>memory</mark> <mark>pointer</mark> <mark>that</mark>

_<mark>�→</mark>_ <mark>was</mark> <mark>overwritten.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


22


**CVF-21** **Reported**


   - **Category** Unclear behavior    - **Source** Slot0.sol


**Description** The maximum fee value looks arbitrary.


**Recommendation** Implement support for the full fees range, i.e. up to 100%.


~~<mark>�</mark>~~ <mark>�</mark>

20 <mark>*</mark> <mark>the</mark> <mark>maximum</mark> **<mark>is</mark>** <mark>1000</mark> <mark>-</mark> <mark>meaning</mark> <mark>the</mark> <mark>maximum</mark> <mark>protocol</mark> <mark>fee</mark> **<mark>is</mark>** <mark>0.1%</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-22** **Reported**


   - **Category** Suboptimal    - **Source** Slot0.sol


**Recommendation** The bitwise “and“ is redundant, as Solidity permits junk in unused bits


of narrow types.


~~<mark>�</mark>~~ <mark>�</mark>

42 <mark>_sqrtPriceX96</mark> <mark>:=</mark> <mark>and(MASK_160_BITS,</mark> <mark>_packed)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

54 <mark>_protocolFee</mark> <mark>:=</mark> <mark>and(MASK_24_BITS,</mark> <mark>shr(PROTOCOL_FEE_OFFSET,</mark> <mark>_packed))</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

60 <mark>_lpFee</mark> <mark>:=</mark> <mark>and(MASK_24_BITS,</mark> <mark>shr(LP_FEE_OFFSET,</mark> <mark>_packed))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-23** **Reported**


   - **Category** Suboptimal    - **Source** Slot0.sol


**Recommendation** The “signextend” opcode is redundant, as Solidity permits junk in


unused bits of narrow types.


~~<mark>�</mark>~~ <mark>�</mark>

48 <mark>_tick</mark> <mark>:=</mark> <mark>signextend(2,</mark> <mark>shr(TICK_OFFSET,</mark> <mark>_packed))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


23


**CVF-24** **Reported**


   - **Category** Suboptimal    - **Source** SafeCast.sol


**Recommendation** This could be simplified as: function toUint160(uint256 x) internal pure


returns (uint160 y) { if ((y = uint160(x)) != x) _revertOverflow(); }


~~<mark>�</mark>~~ <mark>�</mark>

21 **<mark>function</mark>** <mark>toUint160(</mark> **<mark>uint256</mark>** <mark>x)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>uint160</mark>** <mark>)</mark> <mark>{</mark>

**<mark>if</mark>** <mark>(x</mark> <mark>>=</mark> <mark>1</mark> <mark><<</mark> <mark>160)</mark> <mark>_revertOverflow();</mark>
**<mark>return</mark>** **<mark>uint160</mark>** <mark>(x);</mark>
<mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-25** **Reported**


   - **Category** Suboptimal    - **Source** SafeCast.sol


**Recommendation** This could be simplified as: function toUint128(uint256 x) internal pure


returns (uint128 y) { if ((y = uint128(x)) != x) _revertOverflow(); }


~~<mark>�</mark>~~ <mark>�</mark>

29 **<mark>function</mark>** <mark>toUint128(</mark> **<mark>uint256</mark>** <mark>x)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>uint128</mark>** <mark>)</mark> <mark>{</mark>

30 **<mark>if</mark>** <mark>(x</mark> <mark>>=</mark> <mark>1</mark> <mark><<</mark> <mark>128)</mark> <mark>_revertOverflow();</mark>
**<mark>return</mark>** **<mark>uint128</mark>** <mark>(x);</mark>
<mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-26** **Reported**


   - **Category** Suboptimal    - **Source** SafeCast.sol


**Recommendation** This could be simplified as: function toInt128(int256 x) internal pure


returns (int128 y) { if ((y = int128(x)) != x) _revertOverflow(); }


~~<mark>�</mark>~~ <mark>�</mark>

37 **<mark>function</mark>** <mark>toInt128(</mark> **<mark>int256</mark>** <mark>x)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>int128</mark>** <mark>)</mark> <mark>{</mark>

<mark>unchecked</mark> <mark>{</mark>

**<mark>if</mark>** <mark>(((1</mark> <mark><<</mark> <mark>127)</mark> <mark>+</mark> **<mark>uint256</mark>** <mark>(x))</mark> <mark>>></mark> <mark>128</mark> <mark>==</mark> **<mark>uint256</mark>** <mark>(0))</mark> **<mark>return</mark>**

_<mark>�→</mark>_ **<mark>int128</mark>** <mark>(x);</mark>

40 <mark>_revertOverflow();</mark>
<mark>}</mark>
<mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


24


**CVF-27** **Reported**


   - **Category** Suboptimal    - **Source** SafeCast.sol


**Recommendation** This could be simplified as: function toInt256(uint256 x) internal pure


returns (int256 y) { if ((y = int256(x)) < 0) _revertOverflow(); }


~~<mark>�</mark>~~ <mark>�</mark>

47 **<mark>function</mark>** <mark>toInt256(</mark> **<mark>uint256</mark>** <mark>x)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>int256</mark>** <mark>)</mark> <mark>{</mark>

**<mark>if</mark>** <mark>(</mark> **<mark>int256</mark>** <mark>(x)</mark> <mark>>=</mark> <mark>0)</mark> **<mark>return</mark>** **<mark>int256</mark>** <mark>(x);</mark>
<mark>_revertOverflow();</mark>

50 <mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-28** **Reported**


   - **Category** Suboptimal    - **Source** SafeCast.sol


**Recommendation** This could be simplified as: function toInt128(uint256 x) internal pure


returns (int128 y) { y = int128(int256(x)); if (y < 0 || uint128(y) != x) _revertOverflow(); }


~~<mark>�</mark>~~ <mark>�</mark>

55 **<mark>function</mark>** <mark>toInt128(</mark> **<mark>uint256</mark>** <mark>x)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>int128</mark>** <mark>)</mark> <mark>{</mark>

**<mark>if</mark>** <mark>(x</mark> <mark>>=</mark> <mark>1</mark> <mark><<</mark> <mark>127)</mark> <mark>_revertOverflow();</mark>
**<mark>return</mark>** **<mark>int128</mark>** <mark>(</mark> **<mark>int256</mark>** <mark>(x));</mark>
<mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-29** **Reported**


   - **Category** Suboptimal    - **Source** BitMath.sol


**Recommendation** This function could be significantly optimized. See this implementation:


https://github.com/Vectorized/solady/blob/main/src/utils/LibBit.sol#L12-L28


~~<mark>�</mark>~~ <mark>�</mark>

13 **<mark>function</mark>** <mark>mostSignificantBit(</mark> **<mark>uint256</mark>** <mark>x)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>uint8</mark>**

_<mark>�→</mark>_ <mark>r)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


25


**CVF-30** **Reported**


   - **Category** Suboptimal    - **Source** BitMath.sol


**Recommendation** This function could be significantly optimized. See this implementation:


https://github.com/Vectorized/solady/blob/main/src/utils/LibBit.sol#L47-L69


~~<mark>�</mark>~~ <mark>�</mark>

55 **<mark>function</mark>** <mark>leastSignificantBit(</mark> **<mark>uint256</mark>** <mark>x)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>uint8</mark>**

_<mark>�→</mark>_ <mark>r)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-31** **Reported**


   - **Category** Suboptimal    - **Source** FullMath.sol


**Description** While this function is very efficient in a general case, for specific cases better


approaches do exist. For example, when “a”, “b”, or “denominator“ is a known power of 2,


multiplication or division could be replace with shift. When “denominator” is known at the


compile time, its modular inverse and shift should be precomputer. Also, if “denominator”


fits into 128 bits, simple math tricks could be used: https://medium.com/coinmonks/math

in-solidity-part-3-percents-and-proportions-4db014e080b1#4821


**Recommendation** Implement efficient versions of this function for specific cases.


~~<mark>�</mark>~~ <mark>�</mark>

14 **<mark>function</mark>** <mark>mulDiv(</mark> **<mark>uint256</mark>** <mark>a,</mark> **<mark>uint256</mark>** <mark>b,</mark> **<mark>uint256</mark>** <mark>denominator)</mark> **<mark>internal</mark>**

_<mark>�→</mark>_ **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>result)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-32** **Reported**


   - **Category** Suboptimal    - **Source** TickBitmap.sol


**Recommendation** This function could be simplified by adding (tickSpacing « 24) to the


tick value before the division, and subtracting 2^24 from the division result. This would


make the division effectively unsigned, so no need to subtract one from the result in case


of a negative tick.


~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>function</mark>** <mark>compress(</mark> **<mark>int24</mark>** <mark>tick,</mark> **<mark>int24</mark>** <mark>tickSpacing)</mark> **<mark>internal</mark>** **<mark>pure</mark>**

_<mark>�→</mark>_ **<mark>returns</mark>** <mark>(</mark> **<mark>int24</mark>** <mark>compressed)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


26


**CVF-33** **Reported**


   - **Category** Unclear behavior    - **Source** TickBitmap.sol


**Description** This function permits negative tick spacings, which is weird.


**Recommendation** Make the “tickSpacing” argument unsigned or explicitly forbid negative


“tickSpacing” values.


~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>function</mark>** <mark>compress(</mark> **<mark>int24</mark>** <mark>tick,</mark> **<mark>int24</mark>** <mark>tickSpacing)</mark> **<mark>internal</mark>** **<mark>pure</mark>**

_<mark>�→</mark>_ **<mark>returns</mark>** <mark>(</mark> **<mark>int24</mark>** <mark>compressed)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-34** **Reported**


   - **Category** Unclear behavior    - **Source** TickBitmap.sol


**Description** This works correctly only when “tick” is a factor of “tickSpacing“.


**Recommendation** Explicitly forbid “tick” values that are not factors of “tickSpacing” or do


proper compression here.


~~<mark>�</mark>~~ <mark>�</mark>

59 <mark>tick</mark> <mark>:=</mark> <mark>sdiv(tick,</mark> <mark>tickSpacing)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


27


**CVF-35** **Reported**


   - **Category** Flaw    - **Source** CustomRevert.sol


**Description** Here local variables of a type narrower than 256 bits are accessed


as it they were 256 bit wide. Solidity documentation warns that: “if you access


variables of a type that spans less than 256 bits (for example uint64, address, or


bytes16), you cannot make any assumptions about bits not part of the encoding of


the type” (https://docs.soliditylang.org/en/v0.8.26/assembly.html#access-to-external

variables-functions-and-libraries).


**Recommendation** Properly clean extra bits between using narrow variables as recom

mended in the documentation: “to be safe, always clear the data properly before you use


it in a context where this is important”.


~~<mark>�</mark>~~ <mark>�</mark>

40 <mark>mstore(0x04,</mark> **<mark>value</mark>** <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

49 <mark>mstore(0x04,</mark> <mark>value1)</mark>

50 <mark>mstore(0x24,</mark> <mark>value2)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

59 <mark>mstore(0x04,</mark> <mark>value1)</mark>

60 <mark>mstore(0x24,</mark> <mark>value2)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-36** **Reported**


   - **Category** Procedural    - **Source** Position.sol


**Description** While the “mulDiv” function is very efficient in a generic case, for specific


cases better approaches do exist.


**Recommendation** Implement and use here the “mulShr” function similar to “mulDiv” but


doing right shift instead of division.


~~<mark>�</mark>~~ <mark>�</mark>

78 <mark>FullMath.mulDiv(feeGrowthInside0X128</mark> <mark>-</mark> <mark>self.feeGrowthInside0LastX128</mark>

_<mark>�→</mark>_ <mark>,</mark> <mark>liquidity,</mark> <mark>FixedPoint128.Q128);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

80 <mark>FullMath.mulDiv(feeGrowthInside1X128</mark> <mark>-</mark> <mark>self.feeGrowthInside1LastX128</mark>

_<mark>�→</mark>_ <mark>,</mark> <mark>liquidity,</mark> <mark>FixedPoint128.Q128);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


28


**CVF-37** **Reported**


    - **Category** Unclear behavior    - **Source** TickMath.sol


**Description** This assumes MIN_TICK = -MAX_TICK.


**Recommendation** Do not rely on that assumption and use both, the “MIN_TICK” and the


“MAX_TICK” constants.


~~<mark>�</mark>~~ <mark>�</mark>

63 **<mark>if</mark>** <mark>gt(absTick,</mark> <mark>MAX_TICK)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-38** **Reported**


    - **Category** Suboptimal    - **Source** TickMath.sol


**Description** It could make sense to perform a few more iterations estimating the logarithm,


in order to make the “getSqrtPriceAtTick” call more rare.


**Recommendation** Perform experiments to empirically find the optimal number of iterations.


~~<mark>�</mark>~~ <mark>�</mark>

269 <mark>tick</mark> <mark>=</mark> <mark>tickLow</mark> <mark>==</mark> <mark>tickHi</mark> <mark>?</mark> <mark>tickLow</mark> <mark>:</mark> <mark>getSqrtPriceAtTick(tickHi)</mark> <mark><=</mark>

_<mark>�→</mark>_ <mark>sqrtPriceX96</mark> <mark>?</mark> <mark>tickHi</mark> <mark>:</mark> <mark>tickLow;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-39** **Reported**


    - **Category** Unclear behavior    - **Source** SwapMath.sol


**Description** There is no range check for this argument.


**Recommendation** Add a check to ensure feePips <= MAX_FEE_PIPS.


~~<mark>�</mark>~~ <mark>�</mark>

51 **<mark>uint24</mark>** <mark>feePips</mark>

~~<mark>�</mark>~~ <mark>�</mark>


29


**CVF-40** **Reported**


    - **Category** Unclear behavior    - **Source** ProtocolFeeLibrary.sol


**Description** It seems that here “self” is not a tightly packed pair of fees, but rather just a


single fee. In other placed, the “uint16” is used for a single fee, while “uint24” is used for


a packed pair of fees.


**Recommendation** Use the “uint16” type for “self” here.


~~<mark>�</mark>~~ <mark>�</mark>

38 <mark>let</mark> <mark>numerator</mark> <mark>:=</mark> <mark>mul(self,</mark> <mark>lpFee)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-41** **Reported**


    - **Category** Unclear behavior    - **Source** Pool.sol


**Description** There are no range checks for the arguments.


**Recommendation** Add proper range checks.


~~<mark>�</mark>~~ <mark>�</mark>

100 **<mark>function</mark>** <mark>initialize(State</mark> **<mark>storage</mark>** <mark>self,</mark> **<mark>uint160</mark>** <mark>sqrtPriceX96,</mark> **<mark>uint24</mark>**

_<mark>�→</mark>_ <mark>protocolFee,</mark> **<mark>uint24</mark>** <mark>lpFee)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

112 **<mark>function</mark>** <mark>setProtocolFee(State</mark> **<mark>storage</mark>** <mark>self,</mark> **<mark>uint24</mark>** <mark>protocolFee)</mark>

_<mark>�→</mark>_ **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

118 **<mark>function</mark>** <mark>setLPFee(State</mark> **<mark>storage</mark>** <mark>self,</mark> **<mark>uint24</mark>** <mark>lpFee)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-42** **Reported**


    - **Category** Documentation    - **Source** Pool.sol


**Description** Despite the comment, this code doesn’t actually add fees somewhere, but


rather calculates the amounts that ought to be added.


**Recommendation** Rephrase the comment.


~~<mark>�</mark>~~ <mark>�</mark>

194 <mark>//</mark> <mark>Fees</mark> <mark>earned</mark> <mark>from</mark> <mark>LPing</mark> <mark>are</mark> <mark>added</mark> <mark>to</mark> <mark>the</mark> <mark>user's</mark> <mark>currency</mark> <mark>delta.</mark>
<mark>feeDelta</mark> <mark>=</mark> <mark>toBalanceDelta(feesOwed0.toInt128(),</mark> <mark>feesOwed1.toInt128()</mark>

_<mark>�→</mark>_ <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


30


**CVF-43** **Reported**


    - **Category** Suboptimal    - **Source** Pool.sol


**Description** This logic seems redundant, as the initial fee growth values for a tick doesn’t


matter.


**Recommendation** Remove this logic and leave zero initial values.


~~<mark>�</mark>~~ <mark>�</mark>

535 <mark>//</mark> <mark>by</mark> <mark>convention,</mark> <mark>we</mark> <mark>assume</mark> <mark>that</mark> <mark>all</mark> <mark>growth</mark> <mark>before</mark> <mark>a</mark> <mark>tick</mark> <mark>was</mark>

_<mark>�→</mark>_ <mark>initialized</mark> <mark>happened</mark> <mark>_below_</mark> <mark>the</mark> <mark>tick</mark>
**<mark>if</mark>** <mark>(tick</mark> <mark><=</mark> <mark>self.slot0.tick())</mark> <mark>{</mark>

<mark>Reported.feeGrowthOutside0X128</mark> <mark>=</mark> <mark>self.feeGrowthGlobal0X128;</mark>
<mark>Reported.feeGrowthOutside1X128</mark> <mark>=</mark> <mark>self.feeGrowthGlobal1X128;</mark>
<mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-44** **Reported**


    - **Category** Unclear behavior    - **Source** ParseBytes.sol


**Description** There is no length check for the “result” array, so data after the array could


be read here.


**Recommendation** Add proper length check.


~~<mark>�</mark>~~ <mark>�</mark>

12 <mark>selector</mark> <mark>:=</mark> <mark>mload(add(result,</mark> <mark>0x20))</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

19 <mark>lpFee</mark> <mark>:=</mark> <mark>mload(add(result,</mark> <mark>0x60))</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>hookReturn</mark> <mark>:=</mark> <mark>mload(add(result,</mark> <mark>0x40))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


31


**CVF-45** **Reported**


    - **Category** Suboptimal    - **Source** Hooks.sol


**Description** This way of error reporting doesn’t allow distinguishing the following two


situations: i) a call failed with no revert reason, and ii) a call failed with “FailedHookCall”


error.


**Recommendation** Consider either always bubbling up the unchanged revert reason re

turned by a call, or (preferred) to always wrap the revert reason, returned by a call, into a


named error.


~~<mark>�</mark>~~ <mark>�</mark>

132 **<mark>if</mark>** <mark>iszero(returndatasize())</mark> <mark>{</mark>

<mark>//</mark> <mark>if</mark> <mark>the</mark> <mark>call</mark> <mark>failed</mark> <mark>without</mark> <mark>a</mark> <mark>revert</mark> <mark>reason,</mark> <mark>revert</mark> <mark>with</mark> <mark>`</mark>

_<mark>�→</mark>_ <mark>FailedHookCall()`</mark>
<mark>mstore(0,</mark> <mark>0x36bc48c5)</mark>
**<mark>revert</mark>** <mark>(0x1c,</mark> <mark>0x04)</mark>
<mark>}</mark>
<mark>//</mark> <mark>bubble</mark> <mark>up</mark> <mark>revert</mark>
<mark>returndatacopy(0,</mark> <mark>0,</mark> <mark>returndatasize())</mark>
**<mark>revert</mark>** <mark>(0,</mark> <mark>returndatasize())</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-46** **Reported**


    - **Category** Suboptimal    - **Source** StateLibrary.sol


**Description** This zeros high bits of the free memory counter regardless of what was the


original value of these bits.


**Recommendation** Properly restore the original bits.


~~<mark>�</mark>~~ <mark>�</mark>

262 <mark>mstore(0x26,</mark> <mark>0)</mark> <mark>//</mark> <mark>rewrite</mark> <mark>0x26</mark> <mark>to</mark> <mark>0</mark>

~~<mark>�</mark>~~ <mark>�</mark>


32


**CVF-47** **Reported**


   - **Category** Bad naming    - **Source** IProtocolFees.sol


**Description** The semantics of the arguments and returned values is unclear.


**Recommendation** Give descriptive names to the unnamed arguments and returned values


and/or explain then in documentation comments.


~~<mark>�</mark>~~ <mark>�</mark>

23 **<mark>function</mark>** <mark>protocolFeesAccrued(Currency)</mark> **<mark>external</mark>** **<mark>view</mark>** **<mark>returns</mark>** <mark>(</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

26 **<mark>function</mark>** <mark>setProtocolFee(PoolKey</mark> **<mark>memory</mark>** <mark>key,</mark> **<mark>uint24</mark>** <mark>)</mark> **<mark>external</mark>** <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

32 **<mark>function</mark>** <mark>collectProtocolFees(</mark> **<mark>address</mark>** <mark>,</mark> <mark>Currency,</mark> **<mark>uint256</mark>** <mark>)</mark> **<mark>external</mark>**

_<mark>�→</mark>_ **<mark>returns</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-48** **Reported**


   - **Category** Procedural    - **Source** ERC6909.sol


**Description** Here a low-level underflow check is used to enforce a business-level con

straint, which is a bad practice, as it makes code more error-prone and harder to read.


**Recommendation** Implement explicit balance and allowance checks.


~~<mark>�</mark>~~ <mark>�</mark>

36 <mark>balanceOf[</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>][id]</mark> <mark>-=</mark> <mark>amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

48 **<mark>if</mark>** <mark>(allowed</mark> <mark>!=</mark> <mark>type(</mark> **<mark>uint256</mark>** <mark>).max)</mark> <mark>allowance[</mark> **<mark>sender</mark>** <mark>][</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>][</mark>

_<mark>�→</mark>_ <mark>id]</mark> <mark>=</mark> <mark>allowed</mark> <mark>-</mark> <mark>amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

51 <mark>balanceOf[</mark> **<mark>sender</mark>** <mark>][id]</mark> <mark>-=</mark> <mark>amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

96 <mark>balanceOf[</mark> **<mark>sender</mark>** <mark>][id]</mark> <mark>-=</mark> <mark>amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


33


**CVF-49** **Reported**


   - **Category** Procedural    - **Source** ERC6909Claims.sol


**Description** Here a low-level underflow check is used to enforce a business-level con

straint, which is a bad practice, as it makes code more error-prone and harder to read.


**Recommendation** Implement an explicit allowance check.


~~<mark>�</mark>~~ <mark>�</mark>

18 <mark>allowance[from][</mark> **<mark>sender</mark>** <mark>][id]</mark> <mark>=</mark> <mark>senderAllowance</mark> <mark>-</mark> <mark>amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-50** **Reported**


   - **Category** Procedural    - **Source** ProtocolFees.sol


**Description** Here a low-level underflow check is used to enforce a business-level con

straint, which is a bad practice, as it makes code more error-prone and harder to read.


**Recommendation** Implement an explicit balance check.


~~<mark>�</mark>~~ <mark>�</mark>

53 <mark>protocolFeesAccrued[currency]</mark> <mark>-=</mark> <mark>amountCollected;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


34


### **8 Minor Issues**

**CVF-51** **Reported**


   - **Category** Procedural    - **Source** Currency.sol


**Description** This version requirement looks arbitrary.


**Recommendation** Specify as “^0.8.0” unless there is something special regarding this


particular version. Also relevant for: PoolKey.sol, BalanceDelta.sol, Slot0.sol, PoolId.sol,


BeforeSwapDelta.sol, SafeCast.sol, BitMath.sol, FullMath.sol, FixedPoint128.sol,Tick

Bitmap.sol, Position.sol,TickMath.sol, UnsafeMath.sol, FixedPoint96.sol, SqrtPrice

Math.sol, SwapMath.sol, ProtocolFeeLibrary.sol, LPFeeLibrary.sol, Pool.sol, Parse

Bytes.sol, Hooks.sol, Lock.sol, NonZeroDeltaCount.sol, Reserves.sol, StateLibrary.sol,


TransientStateLibrary.sol, CurrencyDelta.sol, LiquidityMath.sol, IERC20Minimal.sol, IUn

lockCallback.sol, IExttload.sol, IHooks.sol, IProtocolFeeController.sol, IProtocolFees.sol,


IPoolManager.sol, Exttload.sol, NoDelegateCall.sol, ProtocolFees.sol, PoolManager.sol.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-52** **Reported**


   - **Category** Procedural    - **Source** Currency.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-53** **Reported**


   - **Category** Procedural    - **Source** Currency.sol


**Recommendation** This library should be moved into a separate file named “CurrencyLi

brary.sol”.


~~<mark>�</mark>~~ <mark>�</mark>

29 **<mark>library</mark>** <mark>CurrencyLibrary</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


35


**CVF-54** **Reported**


   - **Category** Suboptimal    - **Source** Currency.sol


**Recommendation** This errors could be made more useful by adding certain parameters


into them.


~~<mark>�</mark>~~ <mark>�</mark>

31 <mark>error</mark> <mark>NativeTransferFailed();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

34 <mark>error</mark> <mark>ERC20TransferFailed();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-55** **Reported**


   - **Category** Procedural    - **Source** PoolKey.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-56** **Reported**


   - **Category** Documentation    - **Source** PoolKey.sol


**Description** Here “the first bit” sounds ambiguous.


**Recommendation** Rephrase as “the highest bit”.


~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>///</mark> <mark>@notice</mark> <mark>The</mark> <mark>pool</mark> <mark>swap</mark> <mark>fee,</mark> <mark>capped</mark> <mark>at</mark> <mark>1_000_000.</mark> <mark>If</mark> <mark>the</mark> <mark>first</mark> <mark>bit</mark>

_<mark>�→</mark>_ <mark>is</mark> <mark>1,</mark> <mark>the</mark> <mark>pool</mark> <mark>has</mark> <mark>a</mark> <mark>dynamic</mark> <mark>fee</mark> <mark>and</mark> <mark>must</mark> <mark>be</mark> <mark>exactly</mark> <mark>equal</mark> <mark>to</mark>
_<mark>�→</mark>_ <mark>0x800000</mark>

~~<mark>�</mark>~~ <mark>�</mark>


36


**CVF-57** **Reported**


   - **Category** Procedural    - **Source** BalanceDelta.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-58** **Reported**


   - **Category** Suboptimal    - **Source** BalanceDelta.sol


**Recommendation** This could be simplified as: balanceDelta := or(shl(128, _amount0),


shr(128(shl(128, _amount1))))


~~<mark>�</mark>~~ <mark>�</mark>

16 <mark>balanceDelta</mark> <mark>:=</mark> <mark>or(shl(128,</mark> <mark>_amount0),</mark> <mark>and(sub(shl(128,</mark> <mark>1),</mark> <mark>1),</mark>

_<mark>�→</mark>_ <mark>_amount1))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-59** **Reported**


   - **Category** Procedural    - **Source** BalanceDelta.sol


**Recommendation** The functionality of these calls is quite simple and could be also incor

porated into the assembly blocks for efficiency.


~~<mark>�</mark>~~ <mark>�</mark>

31 **<mark>return</mark>** <mark>toBalanceDelta(res0.toInt128(),</mark> <mark>res1.toInt128());</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

45 **<mark>return</mark>** <mark>toBalanceDelta(res0.toInt128(),</mark> <mark>res1.toInt128());</mark>

~~<mark>�</mark>~~ <mark>�</mark>


37


**CVF-60** **Reported**


   - **Category** Procedural    - **Source** Slot0.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-61** **Reported**


   - **Category** Suboptimal    - **Source** Slot0.sol


**Description** So there are actually two fields for protocol fees, rather than one.


**Recommendation** Reflect this in the “layout” section above.


~~<mark>�</mark>~~ <mark>�</mark>

19 <mark>*</mark> <mark>Protocol</mark> <mark>fee,</mark> <mark>expressed</mark> **<mark>in</mark>** <mark>hundredths</mark> <mark>of</mark> <mark>a</mark> <mark>bip,</mark> <mark>upper</mark> <mark>12</mark> <mark>bits</mark> <mark>are</mark>
_<mark>�→</mark>_ **<mark>for</mark>** <mark>1->0,</mark> <mark>and</mark> <mark>the</mark> <mark>lower</mark> <mark>12</mark> <mark>are</mark> **<mark>for</mark>** <mark>0->1</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-62** **Reported**


   - **Category** Documentation    - **Source** Slot0.sol


**Description** The number format for thsi value is unclear.


**Recommendation** Explain in the documentation comment.


~~<mark>�</mark>~~ <mark>�</mark>

24 <mark>*</mark> <mark>Used</mark> **<mark>for</mark>** <mark>the</mark> <mark>lp</mark> <mark>fee,</mark> <mark>either</mark> <mark>static</mark> <mark>at</mark> <mark>initialize</mark> <mark>or</mark> <mark>dynamic</mark> <mark>via</mark>
_<mark>�→</mark>_ <mark>hook</mark>

<mark>*</mark> **<mark>uint24</mark>** <mark>lpFee;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


38


**CVF-63** **Reported**


   - **Category** Readability    - **Source** Slot0.sol


**Recommendation** This value could be rendered as “type(uint160).max”.


~~<mark>�</mark>~~ <mark>�</mark>

32 **<mark>uint160</mark>** **<mark>internal</mark>** **<mark>constant</mark>** <mark>MASK_160_BITS</mark> <mark>=</mark> <mark>0</mark>

_<mark>�→</mark>_ <mark>x00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-64** **Reported**


   - **Category** Readability    - **Source** Slot0.sol


**Recommendation** This value could be rendered as “type(uint24).max”.


~~<mark>�</mark>~~ <mark>�</mark>

33 **<mark>uint24</mark>** **<mark>internal</mark>** **<mark>constant</mark>** <mark>MASK_24_BITS</mark> <mark>=</mark> <mark>0xFFFFFF;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-65** **Reported**


   - **Category** Suboptimal    - **Source** Slot0.sol


**Description** A protocol fee value is actually a pair of numbers, so using the “uint24” type


for it is confusing.


**Recommendation** Use a user-defined type wrapping “uint24”.


~~<mark>�</mark>~~ <mark>�</mark>

52 **<mark>function</mark>** <mark>protocolFee(Slot0</mark> <mark>_packed)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>uint24</mark>**

_<mark>�→</mark>_ <mark>_protocolFee)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

77 **<mark>function</mark>** <mark>setProtocolFee(Slot0</mark> <mark>_packed,</mark> **<mark>uint24</mark>** <mark>_protocolFee)</mark> **<mark>internal</mark>**

_<mark>�→</mark>_ **<mark>pure</mark>** **<mark>returns</mark>** <mark>(Slot0</mark> <mark>_result)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


39


**CVF-66** **Reported**


   - **Category** Suboptimal    - **Source** Slot0.sol


**Description** The value “not(MAX_160_BITS” is constant.


**Recommendation** Don’t calculate it in run time.


~~<mark>�</mark>~~ <mark>�</mark>

67 <mark>_result</mark> <mark>:=</mark> <mark>or(and(not(MASK_160_BITS),</mark> <mark>_packed),</mark> <mark>and(MASK_160_BITS,</mark>

_<mark>�→</mark>_ <mark>_sqrtPriceX96))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-67** **Reported**


   - **Category** Suboptimal    - **Source** Slot0.sol


**Description** The value “not(shl(TICK_OFFSET, MASK_24_BITS))” is constant.


**Recommendation** Don’t calculate it in run time.


~~<mark>�</mark>~~ <mark>�</mark>

73 <mark>_result</mark> <mark>:=</mark> <mark>or(and(not(shl(TICK_OFFSET,</mark> <mark>MASK_24_BITS)),</mark> <mark>_packed),</mark> <mark>shl</mark>

_<mark>�→</mark>_ <mark>(TICK_OFFSET,</mark> <mark>and(MASK_24_BITS,</mark> <mark>_tick)))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-68** **Reported**


   - **Category** Suboptimal    - **Source** Slot0.sol


**Description** The value “not(shl(PROTOCOL_FEE_OFFSET, MASK_24_BITS))” is constant.


**Recommendation** Don’t calculate it in run time.


~~<mark>�</mark>~~ <mark>�</mark>

81 <mark>and(not(shl(PROTOCOL_FEE_OFFSET,</mark> <mark>MASK_24_BITS)),</mark> <mark>_packed),</mark>

~~<mark>�</mark>~~ <mark>�</mark>


40


**CVF-69** **Reported**


   - **Category** Suboptimal    - **Source** Slot0.sol


**Description** The value “not(shl(LP_FEE_OFFSET, MASK_24_BITS))” is constant.


**Recommendation** Don’t calculate it in run time.


~~<mark>�</mark>~~ <mark>�</mark>

90 <mark>or(and(not(shl(LP_FEE_OFFSET,</mark> <mark>MASK_24_BITS)),</mark> <mark>_packed),</mark> <mark>shl(</mark>

_<mark>�→</mark>_ <mark>LP_FEE_OFFSET,</mark> <mark>and(MASK_24_BITS,</mark> <mark>_lpFee)))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-70** **Reported**


   - **Category** Procedural    - **Source** PoolId.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-71** **Reported**


   - **Category** Suboptimal    - **Source** PoolId.sol


**Description** The value “mul(32, 5)” is constant.


**Recommendation** Don’t calculate it in run time.


~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>poolId</mark> <mark>:=</mark> **<mark>keccak256</mark>** <mark>(poolKey,</mark> <mark>mul(32,</mark> <mark>5))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-72** **Reported**


   - **Category** Procedural    - **Source** BeforeSwapDelta.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


41


**CVF-73** **Reported**


   - **Category** Suboptimal    - **Source** BeforeSwapDelta.sol


**Description** As this type actually encapsulates two values, using the “int256” type for


internal representation doesn’t make much sense.


**Recommendation** Use “bytes32” instead.


~~<mark>�</mark>~~ <mark>�</mark>

7 <mark>//</mark> <mark>Upper</mark> <mark>128</mark> <mark>bits</mark> <mark>is</mark> <mark>the</mark> <mark>delta</mark> <mark>in</mark> <mark>specified</mark> <mark>tokens.</mark> <mark>Lower</mark> <mark>128</mark> <mark>bits</mark>

_<mark>�→</mark>_ <mark>is</mark> <mark>delta</mark> <mark>in</mark> <mark>unspecified</mark> <mark>tokens</mark> <mark>(to</mark> <mark>match</mark> <mark>the</mark> <mark>afterSwap</mark> <mark>hook)</mark>
<mark>type</mark> <mark>BeforeSwapDelta</mark> **<mark>is</mark>** **<mark>int256</mark>** <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-74** **Reported**


   - **Category** Suboptimal    - **Source** BeforeSwapDelta.sol


**Description** The value “sub(shl(128, 1), 1)” is constant.


**Recommendation** Don’t calculate it in run time.


~~<mark>�</mark>~~ <mark>�</mark>

16 <mark>beforeSwapDelta</mark> <mark>:=</mark> <mark>or(shl(128,</mark> <mark>deltaSpecified),</mark> <mark>and(sub(shl(128,</mark> <mark>1),</mark>

_<mark>�→</mark>_ <mark>1),</mark> <mark>deltaUnspecified))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-75** **Reported**


   - **Category** Procedural    - **Source** SafeCast.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


42


**CVF-76** **Reported**


    - **Category** Procedural    - **Source** BitMath.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-77** **Reported**


    - **Category** Procedural    - **Source** FullMath.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-78** **Reported**


    - **Category** Suboptimal    - **Source** FullMath.sol


**Description** The value “mulmod(a, b, denominator)” was already calculated inside the


“mulDiv” function.


**Recommendation** Reuse the already calculated value.


~~<mark>�</mark>~~ <mark>�</mark>

112 **<mark>if</mark>** <mark>(</mark> **<mark>mulmod</mark>** <mark>(a,</mark> <mark>b,</mark> <mark>denominator)</mark> <mark>!=</mark> <mark>0)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-79** **Reported**


    - **Category** Procedural    - **Source** FixedPoint128.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


43


**CVF-80** **Reported**


   - **Category** Procedural    - **Source** FixedPoint128.sol


**Description** This library consists only of a constant.


**Recommendation** Move the constant to the top level and remove the library.


~~<mark>�</mark>~~ <mark>�</mark>

6 **<mark>library</mark>** <mark>FixedPoint128</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-81** **Reported**


   - **Category** Procedural    - **Source** TickBitmap.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-82** **Reported**


   - **Category** Suboptimal    - **Source** TickBitmap.sol


**Description** The subexpression “1 « bitPos” is calculated twice.


**Recommendation** Calculate once and reuse or calculate like this: unchecked{ mask = (1 «


uint256(bitPos) + 1)   - 1; }


~~<mark>�</mark>~~ <mark>�</mark>

92 **<mark>uint256</mark>** <mark>mask</mark> <mark>=</mark> <mark>(1</mark> <mark><<</mark> <mark>bitPos)</mark> <mark>-</mark> <mark>1</mark> <mark>+</mark> <mark>(1</mark> <mark><<</mark> <mark>bitPos);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


44


**CVF-83** **Reported**


    - **Category** Procedural    - **Source** TickBitmap.sol


**Recommendation** Multiplication by “tickSpacing” should be done in one place outside the


ternary operator.


~~<mark>�</mark>~~ <mark>�</mark>

99 <mark>?</mark> <mark>(compressed</mark> <mark>-</mark> **<mark>int24</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>(bitPos</mark> <mark>-</mark> <mark>BitMath.mostSignificantBit(</mark>

_<mark>�→</mark>_ <mark>masked))))</mark> <mark>*</mark> <mark>tickSpacing</mark>

100 <mark>:</mark> <mark>(compressed</mark> <mark>-</mark> **<mark>int24</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>(bitPos)))</mark> <mark>*</mark> <mark>tickSpacing;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

112 <mark>?</mark> <mark>(compressed</mark> <mark>+</mark> **<mark>int24</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>(BitMath.leastSignificantBit(masked)</mark> <mark>-</mark>

_<mark>�→</mark>_ <mark>bitPos)))</mark> <mark>*</mark> <mark>tickSpacing</mark>
<mark>:</mark> <mark>(compressed</mark> <mark>+</mark> **<mark>int24</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>(type(</mark> **<mark>uint8</mark>** <mark>).max</mark> <mark>-</mark> <mark>bitPos)))</mark> <mark>*</mark>

_<mark>�→</mark>_ <mark>tickSpacing;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-84** **Reported**


    - **Category** Procedural    - **Source** TickBitmap.sol


**Recommendation** Subtraction from “compressed” should be done in one place outside


the ternary operator.


~~<mark>�</mark>~~ <mark>�</mark>

99 <mark>?</mark> <mark>(compressed</mark> <mark>-</mark> **<mark>int24</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>(bitPos</mark> <mark>-</mark> <mark>BitMath.mostSignificantBit(</mark>

_<mark>�→</mark>_ <mark>masked))))</mark> <mark>*</mark> <mark>tickSpacing</mark>

100 <mark>:</mark> <mark>(compressed</mark> <mark>-</mark> **<mark>int24</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>(bitPos)))</mark> <mark>*</mark> <mark>tickSpacing;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-85** **Reported**


    - **Category** Procedural    - **Source** TickBitmap.sol


**Recommendation** Addition to “compressed” should be done in one place outside the


ternary operator.


~~<mark>�</mark>~~ <mark>�</mark>

112 <mark>?</mark> <mark>(compressed</mark> <mark>+</mark> **<mark>int24</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>(BitMath.leastSignificantBit(masked)</mark> <mark>-</mark>

_<mark>�→</mark>_ <mark>bitPos)))</mark> <mark>*</mark> <mark>tickSpacing</mark>
<mark>:</mark> <mark>(compressed</mark> <mark>+</mark> **<mark>int24</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>(type(</mark> **<mark>uint8</mark>** <mark>).max</mark> <mark>-</mark> <mark>bitPos)))</mark> <mark>*</mark>

_<mark>�→</mark>_ <mark>tickSpacing;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


45


**CVF-86** **Reported**


   - **Category** Procedural    - **Source** CustomRevert.sol


**Description** Specifying a compiler version range without upper bound is a bad practice,


as it is impossible to guarantee compatibility with future major releases.


**Recommendation** Specify as “^0.8.0”. Also relevant for: IERC6909Claims.sol,


IExtsload.sol, IExttload.sol, Extsload.sol, Exttload.sol, ERC6909Claims.sol,ERC6909.sol.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.8.4;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-87** **Reported**


   - **Category** Procedural    - **Source** CustomRevert.sol


**Description** This version requirement is inconsistent with other files in this code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.8.4;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-88** **Reported**


   - **Category** Procedural    - **Source** Position.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-89** **Reported**


   - **Category** Suboptimal    - **Source** Position.sol


**Recommendation** This error could be made more useful by adding certain parameters


into it.


~~<mark>�</mark>~~ <mark>�</mark>

16 <mark>error</mark> <mark>CannotUpdateEmptyPosition();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


46


**CVF-90** **Reported**


   - **Category** Procedural    - **Source** TickMath.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-91** **Reported**


   - **Category** Suboptimal    - **Source** TickMath.sol


**Recommendation** These errors could be made more useful by adding some parameters


into them.


~~<mark>�</mark>~~ <mark>�</mark>

9 <mark>error</mark> <mark>InvalidTick();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

11 <mark>error</mark> <mark>InvalidSqrtPrice();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-92** **Reported**


   - **Category** Suboptimal    - **Source** TickMath.sol


**Recommendation** This expression should use the “MAX_SQRT_PRICE” and


“MIN_SQRT_PRICE” constants instead of hardcoded values.


~~<mark>�</mark>~~ <mark>�</mark>

29 <mark>1461446703485210103287273052203988822378723970342</mark> <mark>-</mark> <mark>4295128739</mark> <mark>-</mark> <mark>1;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-93** **Reported**


   - **Category** Suboptimal    - **Source** TickMath.sol


**Recommendation** This could be simplified as: MAX_TICK  - MAX_TICK % tickSpacing


~~<mark>�</mark>~~ <mark>�</mark>

34 **<mark>return</mark>** <mark>(MAX_TICK</mark> <mark>/</mark> <mark>tickSpacing)</mark> <mark>*</mark> <mark>tickSpacing;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


47


**CVF-94** **Reported**


   - **Category** Suboptimal    - **Source** TickMath.sol


**Recommendation** This could be simplified as: MIN_TICK  - MIN_TICK % tickSpacing


~~<mark>�</mark>~~ <mark>�</mark>

41 **<mark>return</mark>** <mark>(MIN_TICK</mark> <mark>/</mark> <mark>tickSpacing)</mark> <mark>*</mark> <mark>tickSpacing;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-95** **Reported**


   - **Category** Procedural    - **Source** TickMath.sol


**Description** The value “shl(128, 1)” is calculated twice.


**Recommendation** Calculate once and reuse.


~~<mark>�</mark>~~ <mark>�</mark>

75 <mark>price</mark> <mark>:=</mark> <mark>xor(shl(128,</mark> <mark>1),</mark> <mark>mul(xor(shl(128,</mark> <mark>1),</mark> <mark>0</mark>

_<mark>�→</mark>_ <mark>xfffcb933bd6fad37aa2d162d1a594001),</mark> <mark>and(absTick,</mark> <mark>0x1)))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-96** **Reported**


   - **Category** Suboptimal    - **Source** TickMath.sol


**Description** The value “xor(shl(128, 1), 0xfffcb933bd6fad37aa2d162d1a594001)” is


actually a constant.


**Recommendation** Hardcode it instead of calculating.


~~<mark>�</mark>~~ <mark>�</mark>

75 <mark>price</mark> <mark>:=</mark> <mark>xor(shl(128,</mark> <mark>1),</mark> <mark>mul(xor(shl(128,</mark> <mark>1),</mark> <mark>0</mark>

_<mark>�→</mark>_ <mark>xfffcb933bd6fad37aa2d162d1a594001),</mark> <mark>and(absTick,</mark> <mark>0x1)))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


48


**CVF-97** **Reported**


    - **Category** Suboptimal    - **Source** TickMath.sol


**Description** These error bounds seem to be found analytically and could be too pessimistic.


**Recommendation** Iterate throw all valid ticks to empirically find the exact error bounds.


~~<mark>�</mark>~~ <mark>�</mark>

266 **<mark>int24</mark>** <mark>tickLow</mark> <mark>=</mark> **<mark>int24</mark>** <mark>((log_sqrt10001</mark> <mark>-</mark>

_<mark>�→</mark>_ <mark>3402992956809132418596140100660247210)</mark> <mark>>></mark> <mark>128);</mark>
**<mark>int24</mark>** <mark>tickHi</mark> <mark>=</mark> **<mark>int24</mark>** <mark>((log_sqrt10001</mark> <mark>+</mark>

_<mark>�→</mark>_ <mark>291339464771989622907027621153398088495)</mark> <mark>>></mark> <mark>128);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-98** **Reported**


    - **Category** Procedural    - **Source** UnsafeMath.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-99** **Reported**


    - **Category** Procedural    - **Source** FixedPoint96.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


49


**CVF-100** **Reported**


   - **Category** Procedural    - **Source** FixedPoint96.sol


**Description** This library consists only of constants.


**Recommendation** Move the constants to the top level and remove the library.


~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>library</mark>** <mark>FixedPoint96</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-101** **Reported**


   - **Category** Procedural    - **Source** SqrtPriceMath.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-102** **Reported**


   - **Category** Suboptimal    - **Source** SqrtPriceMath.sol


**Recommendation** These errors could be made more useful by adding certain parameters


into them.


~~<mark>�</mark>~~ <mark>�</mark>

15 <mark>error</mark> <mark>InvalidPriceOrLiquidity();</mark>
<mark>error</mark> <mark>InvalidPrice();</mark>
<mark>error</mark> <mark>NotEnoughLiquidity();</mark>
<mark>error</mark> <mark>PriceOverflow();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


50


**CVF-103** **Reported**


   - **Category** Procedural    - **Source** SqrtPriceMath.sol


**Description** This line is the same in both branches.


**Recommendation** Do this calculation in one place before the conditional statement.


~~<mark>�</mark>~~ <mark>�</mark>

42 **<mark>uint256</mark>** <mark>product</mark> <mark>=</mark> <mark>amount</mark> <mark>*</mark> <mark>sqrtPX96;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

55 **<mark>uint256</mark>** <mark>product</mark> <mark>=</mark> <mark>amount</mark> <mark>*</mark> <mark>sqrtPX96;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-104** **Reported**


   - **Category** Suboptimal    - **Source** SqrtPriceMath.sol


**Description** The “mulDiv” function is very efficient in a generic case, while for particular


cases better approaches could exist.


**Recommendation** Implement and use here a “shlDiv” function similar to “mulDiv” but


performing left shift instead of multiplication.


~~<mark>�</mark>~~ <mark>�</mark>

92 <mark>:</mark> <mark>FullMath.mulDiv(amount,</mark> <mark>FixedPoint96.Q96,</mark> <mark>liquidity)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-105** **Reported**


   - **Category** Procedural    - **Source** SwapMath.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


51


**CVF-106** **Reported**


    - **Category** Suboptimal    - **Source** SwapMath.sol


**Description** The value “MAX_FEE_PIPS   - _feePips” is calculated twice.


**Recommendation** Calculate once and reuse.


~~<mark>�</mark>~~ <mark>�</mark>

60 <mark>FullMath.mulDiv(</mark> **<mark>uint256</mark>** <mark>(-amountRemaining),</mark> <mark>MAX_FEE_PIPS</mark> <mark>-</mark>

_<mark>�→</mark>_ <mark>_feePips,</mark> <mark>MAX_FEE_PIPS);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

69 <mark>:</mark> <mark>FullMath.mulDivRoundingUp(amountIn,</mark> <mark>_feePips,</mark> <mark>MAX_FEE_PIPS</mark>

_<mark>�→</mark>_ <mark>-</mark> <mark>_feePips);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

100 <mark>feeAmount</mark> <mark>=</mark> <mark>FullMath.mulDivRoundingUp(amountIn,</mark> <mark>_feePips,</mark>

_<mark>�→</mark>_ <mark>MAX_FEE_PIPS</mark> <mark>-</mark> <mark>_feePips);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-107** **Reported**


    - **Category** Suboptimal    - **Source** SwapMath.sol


**Description** The value “-amountRemaining” is calculated twice.


**Recommendation** Calculate once and reuse.


~~<mark>�</mark>~~ <mark>�</mark>

60 <mark>FullMath.mulDiv(</mark> **<mark>uint256</mark>** <mark>(-amountRemaining),</mark> <mark>MAX_FEE_PIPS</mark> <mark>-</mark> <mark>_feePips,</mark>

_<mark>�→</mark>_ <mark>MAX_FEE_PIPS);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

78 <mark>feeAmount</mark> <mark>=</mark> **<mark>uint256</mark>** <mark>(-amountRemaining)</mark> <mark>-</mark> <mark>amountIn;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-108** **Reported**


    - **Category** Procedural    - **Source** ProtocolFeeLibrary.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


52


**CVF-109** **Reported**


   - **Category** Suboptimal    - **Source** ProtocolFeeLibrary.sol


**Description** This value looks quite arbitrary.


**Recommendation** Support full fees range up to 100%.


~~<mark>�</mark>~~ <mark>�</mark>

5 <mark>//</mark> <mark>Max</mark> <mark>protocol</mark> <mark>fee</mark> <mark>is</mark> <mark>0.1%</mark> <mark>(1000</mark> <mark>pips)</mark>
**<mark>uint16</mark>** **<mark>public</mark>** **<mark>constant</mark>** <mark>MAX_PROTOCOL_FEE</mark> <mark>=</mark> <mark>1000;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-110** **Reported**


   - **Category** Suboptimal    - **Source** ProtocolFeeLibrary.sol


**Description** These values actually depend on the value of the “MAX_PROTOCL_FEE”


constant.


**Recommendation** Derive these values from the “MAX_PROTOCL_FEE” constant.


~~<mark>�</mark>~~ <mark>�</mark>

9 **<mark>uint24</mark>** **<mark>internal</mark>** **<mark>constant</mark>** <mark>FEE_0_THRESHOLD</mark> <mark>=</mark> <mark>1001;</mark>

10 **<mark>uint24</mark>** **<mark>internal</mark>** **<mark>constant</mark>** <mark>FEE_1_THRESHOLD</mark> <mark>=</mark> <mark>1001</mark> <mark><<</mark> <mark>12;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-111** **Reported**


   - **Category** Procedural    - **Source** LPFeeLibrary.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


53


**CVF-112** **Reported**


    - **Category** Suboptimal    - **Source** LPFeeLibrary.sol


**Recommendation** This error could be made more useful by adding certain parameters


into it.


~~<mark>�</mark>~~ <mark>�</mark>

12 <mark>error</mark> <mark>FeeTooLarge();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-113** **Reported**


    - **Category** Procedural    - **Source** Pool.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-114** **Reported**


    - **Category** Suboptimal    - **Source** Pool.sol


**Description** Setting each field individually is suboptimal.


**Recommendation** Implement a function to pack all the components in a “slot0” value at


once.


~~<mark>�</mark>~~ <mark>�</mark>

108 <mark>self.slot0</mark> <mark>=</mark> <mark>Slot0.wrap(</mark> **<mark>bytes32</mark>** <mark>(0)).setSqrtPriceX96(sqrtPriceX96).</mark>

_<mark>�→</mark>_ <mark>setTick(tick).setProtocolFee(protocolFee)</mark>
<mark>.setLpFee(lpFee);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


54


**CVF-115** **Reported**


    - **Category** Unclear behavior    - **Source** Pool.sol


**Recommendation** These functions should emit some events.


~~<mark>�</mark>~~ <mark>�</mark>

112 **<mark>function</mark>** <mark>setProtocolFee(State</mark> **<mark>storage</mark>** <mark>self,</mark> **<mark>uint24</mark>** <mark>protocolFee)</mark>

_<mark>�→</mark>_ **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

118 **<mark>function</mark>** <mark>setLPFee(State</mark> **<mark>storage</mark>** <mark>self,</mark> **<mark>uint24</mark>** <mark>lpFee)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-116** **Reported**


    - **Category** Suboptimal    - **Source** Pool.sol


**Description** This check does more harm than good. It solves minor problem that apprear


rarely at cost of making the most comnon use case more expensive.


**Recommendation** Remove this check.


~~<mark>�</mark>~~ <mark>�</mark>

315 **<mark>if</mark>** <mark>(!exactInput</mark> <mark>&&</mark> <mark>(swapFee</mark> <mark>==</mark> <mark>LPFeeLibrary.MAX_LP_FEE))</mark> <mark>{</mark>

<mark>InvalidFeeForExactOut.selector.revertWith();</mark>
<mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-117** **Reported**


    - **Category** Procedural    - **Source** Pool.sol


**Recommendation** These checks should be done earlier.


~~<mark>�</mark>~~ <mark>�</mark>

325 **<mark>if</mark>** <mark>(params.sqrtPriceLimitX96</mark> <mark><=</mark> <mark>TickMath.MIN_SQRT_PRICE)</mark> <mark>{</mark>

<mark>PriceLimitOutOfBounds.selector.revertWith(params.</mark>

_<mark>�→</mark>_ <mark>sqrtPriceLimitX96);</mark>
<mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

332 **<mark>if</mark>** <mark>(params.sqrtPriceLimitX96</mark> <mark>>=</mark> <mark>TickMath.MAX_SQRT_PRICE)</mark> <mark>{</mark>

<mark>PriceLimitOutOfBounds.selector.revertWith(params.</mark>

_<mark>�→</mark>_ <mark>sqrtPriceLimitX96);</mark>
<mark>}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


55


**CVF-118** **Reported**


    - **Category** Suboptimal    - **Source** Pool.sol


**Recommendation** This condition could be simplified as: state.amountSpecifiedRemaining


!= 0 && state.sqrtPriceX96 != params.sqrtPriceLimitX96


~~<mark>�</mark>~~ <mark>�</mark>


340

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-119** **Reported**


    - **Category** Readability    - **Source** Pool.sol


**Recommendation** Removing the logical “not” from this condition and interchanging cor

responding branches would make code more readable.


~~<mark>�</mark>~~ <mark>�</mark>

366 **<mark>if</mark>** <mark>(!exactInput)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-120** **Reported**


    - **Category** Readability    - **Source** Pool.sol


**Recommendation** This line could be simplified using the “-=” operator.


~~<mark>�</mark>~~ <mark>�</mark>

370 <mark>state.amountCalculated</mark> <mark>=</mark> <mark>state.amountCalculated</mark> <mark>-</mark> <mark>(step.amountIn</mark> <mark>+</mark>

_<mark>�→</mark>_ <mark>step.feeAmount).toInt256();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-121** **Reported**


    - **Category** Readability    - **Source** Pool.sol


**Recommendation** This line could be simplified using the “+=” operator.


~~<mark>�</mark>~~ <mark>�</mark>

376 <mark>state.amountCalculated</mark> <mark>=</mark> <mark>state.amountCalculated</mark> <mark>+</mark> <mark>step.amountOut.</mark>

_<mark>�→</mark>_ <mark>toInt256();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


56


**CVF-122** **Reported**


    - **Category** Suboptimal    - **Source** Pool.sol


**Description** Setting two fields separately is suboptimal.


**Recommendation** Implement a function to set both fields at once.


~~<mark>�</mark>~~ <mark>�</mark>

431 <mark>self.slot0</mark> <mark>=</mark> <mark>slot0Start.setTick(state.tick).setSqrtPriceX96(state.</mark>

_<mark>�→</mark>_ <mark>sqrtPriceX96);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-123** **Reported**


    - **Category** Procedural    - **Source** ParseBytes.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>


2

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-124** **Reported**


    - **Category** Procedural    - **Source** Hooks.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.24;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


57


**CVF-125** **Reported**


   - **Category** Suboptimal    - **Source** Hooks.sol


**Recommendation** These errors could be made more useful by adding certain parameters


into them.


~~<mark>�</mark>~~ <mark>�</mark>

70 <mark>error</mark> <mark>InvalidHookResponse();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

73 <mark>error</mark> <mark>FailedHookCall();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

76 <mark>error</mark> <mark>HookDeltaExceedsSwapAmount();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


58


**CVF-126** **Reported**


   - **Category** Suboptimal    - **Source** Hooks.sol


**Recommendation** It would me more efficient to convert “permissions” into a bit mask and


then compare with the corresponding bits of “self” at once.


~~<mark>�</mark>~~ <mark>�</mark>

84 <mark>permissions.beforeInitialize</mark> <mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>BEFORE_INITIALIZE_FLAG)</mark>
<mark>||</mark> <mark>permissions.afterInitialize</mark> <mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>AFTER_INITIALIZE_FLAG)</mark>
<mark>||</mark> <mark>permissions.beforeAddLiquidity</mark> <mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>BEFORE_ADD_LIQUIDITY_FLAG)</mark>
<mark>||</mark> <mark>permissions.afterAddLiquidity</mark> <mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>AFTER_ADD_LIQUIDITY_FLAG)</mark>
<mark>||</mark> <mark>permissions.beforeRemoveLiquidity</mark> <mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>BEFORE_REMOVE_LIQUIDITY_FLAG)</mark>
<mark>||</mark> <mark>permissions.afterRemoveLiquidity</mark> <mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>AFTER_REMOVE_LIQUIDITY_FLAG)</mark>

90 <mark>||</mark> <mark>permissions.beforeSwap</mark> <mark>!=</mark> <mark>self.hasPermission(BEFORE_SWAP_FLAG</mark>

_<mark>�→</mark>_ <mark>)</mark>
<mark>||</mark> <mark>permissions.afterSwap</mark> <mark>!=</mark> <mark>self.hasPermission(AFTER_SWAP_FLAG)</mark>
<mark>||</mark> <mark>permissions.beforeDonate</mark> <mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>BEFORE_DONATE_FLAG)</mark>
<mark>||</mark> <mark>permissions.afterDonate</mark> <mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>AFTER_DONATE_FLAG)</mark>
<mark>||</mark> <mark>permissions.beforeSwapReturnDelta</mark> <mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>BEFORE_SWAP_RETURNS_DELTA_FLAG)</mark>
<mark>||</mark> <mark>permissions.afterSwapReturnDelta</mark> <mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>AFTER_SWAP_RETURNS_DELTA_FLAG)</mark>
<mark>||</mark> <mark>permissions.afterAddLiquidityReturnDelta</mark> <mark>!=</mark> <mark>self.</mark>

_<mark>�→</mark>_ <mark>hasPermission(AFTER_ADD_LIQUIDITY_RETURNS_DELTA_FLAG)</mark>
<mark>||</mark> <mark>permissions.afterRemoveLiquidityReturnDelta</mark>

<mark>!=</mark> <mark>self.hasPermission(</mark>

_<mark>�→</mark>_ <mark>AFTER_REMOVE_LIQUIDITY_RETURNS_DELTA_FLAG)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


59


**CVF-127** **Reported**


   - **Category** Procedural   - **Source** Lock.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-128** **Reported**


   - **Category** Procedural   - **Source** Lock.sol


**Description** This import isn’t used.


**Recommendation** Remove it.


~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>import</mark>** <mark>{IHooks}</mark> <mark>from</mark> <mark>"../interfaces/IHooks.sol";</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-129** **Reported**


   - **Category** Procedural   - **Source** NonZeroDeltaCount.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-130** **Reported**


   - **Category** Procedural   - **Source** NonZeroDeltaCount.sol


**Description** This import isn’t used.


**Recommendation** Remove it.


~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>import</mark>** <mark>{IHooks}</mark> <mark>from</mark> <mark>"../interfaces/IHooks.sol";</mark>

~~<mark>�</mark>~~ <mark>�</mark>


60


**CVF-131** **Reported**


    - **Category** Procedural    - **Source** Reserves.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-132** **Reported**


    - **Category** Procedural    - **Source** StateLibrary.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.21;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-133** **Reported**


    - **Category** Procedural    - **Source** StateLibrary.sol


**Recommendation** These bitwise “and” operations are redundant, as Solidity tolerates junk


in unused bits of narrow types.


~~<mark>�</mark>~~ <mark>�</mark>

58 <mark>sqrtPriceX96</mark> <mark>:=</mark> <mark>and(</mark> **<mark>data</mark>** <mark>,</mark> <mark>0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF</mark>

_<mark>�→</mark>_ <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

62 <mark>protocolFee</mark> <mark>:=</mark> <mark>and(shr(184,</mark> **<mark>data</mark>** <mark>),</mark> <mark>0xFFFFFF)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

64 <mark>lpFee</mark> <mark>:=</mark> <mark>and(shr(208,</mark> **<mark>data</mark>** <mark>),</mark> <mark>0xFFFFFF)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

96 <mark>liquidityGross</mark> <mark>:=</mark> <mark>and(firstWord,</mark> <mark>0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

121 <mark>liquidityGross</mark> <mark>:=</mark> <mark>and(</mark> **<mark>value</mark>** <mark>,</mark> <mark>0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


61


**CVF-134** **Reported**


   - **Category** Procedural    - **Source** StateLibrary.sol


**Recommendation** The “signextend” operation is redundant as Solidity tolerates junk in


unused bits of narrow types.


~~<mark>�</mark>~~ <mark>�</mark>

60 <mark>tick</mark> <mark>:=</mark> <mark>signextend(2,</mark> <mark>shr(160,</mark> **<mark>data</mark>** <mark>))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-135** **Reported**


   - **Category** Procedural    - **Source** TransientStateLibrary.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.21;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-136** **Reported**


   - **Category** Procedural    - **Source** TransientStateLibrary.sol


**Description** Solidity compiler is smart enough to precompute constant hash expressions.


**Recommendation** Use hash expressions instead of hardcoded hashes.


~~<mark>�</mark>~~ <mark>�</mark>

10 <mark>///</mark> <mark>bytes32(uint256(keccak256("ReservesOf"))</mark> <mark>-</mark> <mark>1)</mark>
**<mark>bytes32</mark>** **<mark>public</mark>** **<mark>constant</mark>** <mark>RESERVES_OF_SLOT</mark> <mark>=</mark>
<mark>0x1e0745a7db1623981f0b2a5d4232364c00787266eb75ad546f190e6cebe9bd95;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>//</mark> <mark>The</mark> <mark>slot</mark> <mark>holding</mark> <mark>the</mark> <mark>number</mark> <mark>of</mark> <mark>nonzero</mark> <mark>deltas.</mark> <mark>bytes32(uint256(</mark>

_<mark>�→</mark>_ <mark>keccak256("NonzeroDeltaCount"))</mark> <mark>-</mark> <mark>1)</mark>
**<mark>bytes32</mark>** **<mark>public</mark>** **<mark>constant</mark>** <mark>NONZERO_DELTA_COUNT_SLOT</mark> <mark>=</mark>
<mark>0x7d4b3164c6e45b97e7d87b7125a44c5828d005af88f9d751cfd78729c5d99a0b;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

17 <mark>//</mark> <mark>The</mark> <mark>slot</mark> <mark>holding</mark> <mark>the</mark> <mark>unlocked</mark> <mark>state,</mark> <mark>transiently.</mark> <mark>bytes32(uint256</mark>

_<mark>�→</mark>_ <mark>(keccak256("Unlocked"))</mark> <mark>-</mark> <mark>1)</mark>
**<mark>bytes32</mark>** **<mark>public</mark>** **<mark>constant</mark>** <mark>IS_UNLOCKED_SLOT</mark> <mark>=</mark>
<mark>0xc090fc4683624cfc3884e9d8de5eca132f2d0ec062aff75d43c0465d5ceeab23;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


62


**CVF-137** **Reported**


   - **Category** Procedural   - **Source** CurrencyDelta.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-138** **Reported**


   - **Category** Procedural   - **Source** LiquidityMath.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-139** **Reported**


   - **Category** Procedural   - **Source** LiquidityMath.sol


**Description** The only function implemented in this library is actually not liquidity specific.


It just adds an int128 value to a uint128 value and returns the result as uint128.


**Recommendation** Move the function into a generic utility library and remove this library.


~~<mark>�</mark>~~ <mark>�</mark>

5 **<mark>library</mark>** <mark>LiquidityMath</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


63


**CVF-140** **Reported**


   - **Category** Procedural    - **Source** LiquidityMath.sol


**Recommendation** This function could be implemented in pure Solidity like this: uint256


result = uint256(int256(uint256(x)) + int256(y)); if ((z = uint128(result)) != result) revert


SafeCastOverflow();


~~<mark>�</mark>~~ <mark>�</mark>

10 **<mark>function</mark>** <mark>addDelta(</mark> **<mark>uint128</mark>** <mark>x,</mark> **<mark>int128</mark>** <mark>y)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark>

_<mark>�→</mark>_ **<mark>uint128</mark>** <mark>z)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-141** **Reported**


   - **Category** Documentation    - **Source** IERC20Minimal.sol


**Description** Here “balance of a token” sounds ambiguous.


**Recommendation** Rephrase as “token balance of an account”.


~~<mark>�</mark>~~ <mark>�</mark>

7 <mark>///</mark> <mark>@notice</mark> <mark>Returns</mark> <mark>the</mark> <mark>balance</mark> <mark>of</mark> <mark>a</mark> <mark>token</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-142** **Reported**


   - **Category** Procedural    - **Source** IERC6909Claims.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.8.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-143** **Reported**


   - **Category** Unclear behavior    - **Source** IERC6909Claims.sol


**Recommendation** This interface misses event definitions.


~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>interface</mark>** <mark>IERC6909Claims</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


64


**CVF-144** **Reported**


   - **Category** Documentation    - **Source** IERC6909Claims.sol


**Description** The returned value is not documented.


**Recommendation** Give a descriptive name to the returned value and/or describe in the


documentation comment.


~~<mark>�</mark>~~ <mark>�</mark>

28 **<mark>function</mark>** **<mark>transfer</mark>** <mark>(</mark> **<mark>address</mark>** <mark>receiver,</mark> **<mark>uint256</mark>** <mark>id,</mark> **<mark>uint256</mark>** <mark>amount)</mark>

_<mark>�→</mark>_ **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>bool</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

35 **<mark>function</mark>** <mark>transferFrom(</mark> **<mark>address</mark>** **<mark>sender</mark>** <mark>,</mark> **<mark>address</mark>** <mark>receiver,</mark> **<mark>uint256</mark>** <mark>id,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>amount)</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>bool</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

41 **<mark>function</mark>** <mark>approve(</mark> **<mark>address</mark>** <mark>spender,</mark> **<mark>uint256</mark>** <mark>id,</mark> **<mark>uint256</mark>** <mark>amount)</mark>

_<mark>�→</mark>_ **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>bool</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

46 **<mark>function</mark>** <mark>setOperator(</mark> **<mark>address</mark>** <mark>spender,</mark> **<mark>bool</mark>** <mark>approved)</mark> **<mark>external</mark>**

_<mark>�→</mark>_ **<mark>returns</mark>** <mark>(</mark> **<mark>bool</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-145** **Reported**


   - **Category** Procedural    - **Source**


**Description** Specifying a compiler version range without upper bound is a bad practice,


as it is impossible to guarantee compatibility with future major releases.


**Recommendation** Specify as “^0.6.0 || ^0.7.0 || ^0.8.0”.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.6.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-146** **Reported**


   - **Category** Procedural    - **Source** IExtsload.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.6.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


65


**CVF-147** **Reported**


   - **Category** Documentation    - **Source** IExtsload.sol


**Recommendation** It would be more reasonable to return an array of “bytes32“ values.


~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>///</mark> <mark>@return</mark> <mark>value</mark> <mark>The</mark> <mark>value</mark> <mark>of</mark> <mark>the</mark> <mark>sload-ed</mark> <mark>slots</mark> <mark>concatenated</mark> <mark>as</mark>

_<mark>�→</mark>_ <mark>dynamic</mark> <mark>bytes</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-148** **Reported**


   - **Category** Procedural    - **Source** IExttload.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.8.24;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-149** **Reported**


   - **Category** Procedural    - **Source** IHooks.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.24;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-150** **Reported**


   - **Category** Procedural    - **Source** IProtocolFeeController.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


66


**CVF-151** **Reported**


   - **Category** Documentation    - **Source** IProtocolFeeController.sol


**Description** The number format of the returned value is unclear.


**Recommendation** Explain in the documentation comment.


~~<mark>�</mark>~~ <mark>�</mark>

10 **<mark>function</mark>** <mark>protocolFeeForPool(PoolKey</mark> **<mark>memory</mark>** <mark>poolKey)</mark> **<mark>external</mark>** **<mark>view</mark>**

_<mark>�→</mark>_ **<mark>returns</mark>** <mark>(</mark> **<mark>uint24</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-152** **Reported**


   - **Category** Procedural    - **Source** IProtocolFees.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-153** **Reported**


   - **Category** Suboptimal    - **Source** IProtocolFees.sol


**Recommendation** This error could be made more useful by adding certain parameters


into it.


~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>error</mark> <mark>InvalidProtocolFee();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-154** **Reported**


   - **Category** Procedural    - **Source** IProtocolFees.sol


**Recommendation** The argument should be indexed.


~~<mark>�</mark>~~ <mark>�</mark>

18 **<mark>event</mark>** <mark>ProtocolFeeControllerUpdated(</mark> **<mark>address</mark>** <mark>protocolFeeController);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


67


**CVF-155** **Reported**


   - **Category** Procedural    - **Source** IPoolManager.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.24;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-156** **Reported**


   - **Category** Suboptimal    - **Source** IPoolManager.sol


**Recommendation** These errors could be made more useful by adding certain parameters


into them.


~~<mark>�</mark>~~ <mark>�</mark>

18 <mark>error</mark> <mark>CurrencyNotSettled();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

21 <mark>error</mark> <mark>PoolNotInitialized();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

30 <mark>error</mark> <mark>TickSpacingTooLarge();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

33 <mark>error</mark> <mark>TickSpacingTooSmall();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

36 <mark>error</mark> <mark>CurrenciesOutOfOrderOrEqual();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-157** **Reported**


   - **Category** Procedural    - **Source** IPoolManager.sol


**Recommendation** The “id” parameter should be indexed.


~~<mark>�</mark>~~ <mark>�</mark>

56 <mark>PoolId</mark> <mark>id,</mark> <mark>Currency</mark> **<mark>indexed</mark>** <mark>currency0,</mark> <mark>Currency</mark> **<mark>indexed</mark>** <mark>currency1,</mark>

_<mark>�→</mark>_ **<mark>uint24</mark>** <mark>fee,</mark> **<mark>int24</mark>** <mark>tickSpacing,</mark> <mark>IHooks</mark> <mark>hooks</mark>

~~<mark>�</mark>~~ <mark>�</mark>


68


**CVF-158** **Reported**


    - **Category** Procedural    - **Source** IPoolManager.sol


**Recommendation** This parameter should be indexed.


~~<mark>�</mark>~~ <mark>�</mark>

80 **<mark>address</mark>** **<mark>sender</mark>** <mark>,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-159** **Reported**


    - **Category** Procedural    - **Source** IPoolManager.sol


**Recommendation** These functions should be replaced by constants.


~~<mark>�</mark>~~ <mark>�</mark>

89 <mark>///</mark> <mark>@notice</mark> <mark>Returns</mark> <mark>the</mark> <mark>constant</mark> <mark>representing</mark> <mark>the</mark> <mark>maximum</mark>

_<mark>�→</mark>_ <mark>tickSpacing</mark> <mark>for</mark> <mark>an</mark> <mark>initialized</mark> <mark>pool</mark> <mark>key</mark>

90 **<mark>function</mark>** <mark>MAX_TICK_SPACING()</mark> **<mark>external</mark>** **<mark>view</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>int24</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

92 <mark>///</mark> <mark>@notice</mark> <mark>Returns</mark> <mark>the</mark> <mark>constant</mark> <mark>representing</mark> <mark>the</mark> <mark>minimum</mark>

_<mark>�→</mark>_ <mark>tickSpacing</mark> <mark>for</mark> <mark>an</mark> <mark>initialized</mark> <mark>pool</mark> <mark>key</mark>
**<mark>function</mark>** <mark>MIN_TICK_SPACING()</mark> **<mark>external</mark>** **<mark>view</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>int24</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-160** **Reported**


    - **Category** Bad naming    - **Source** IPoolManager.sol


**Description** The semantics of the returned value is unclear.


**Recommendation** Give a descriptive name to the returned value and/or explain the se

mantics in the documentation comment.


~~<mark>�</mark>~~ <mark>�</mark>

103 **<mark>returns</mark>** <mark>(</mark> **<mark>int24</mark>** <mark>tick);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


69


**CVF-161** **Reported**


    - **Category** Documentation    - **Source** IPoolManager.sol


**Description** This phrase is confusing.


**Recommendation** Explain a typical use case for the function.


~~<mark>�</mark>~~ <mark>�</mark>

105 <mark>///</mark> <mark>@notice</mark> <mark>All</mark> <mark>operations</mark> <mark>go</mark> <mark>through</mark> <mark>this</mark> <mark>function</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-162** **Reported**


    - **Category** Documentation    - **Source** IPoolManager.sol


**Description** The returned values are actually unnamed.


**Recommendation** Give names to the returned values.


~~<mark>�</mark>~~ <mark>�</mark>

125 <mark>///</mark> <mark>@return</mark> <mark>callerDelta</mark> <mark>The</mark> <mark>balance</mark> <mark>delta</mark> <mark>of</mark> <mark>the</mark> <mark>caller</mark> <mark>of</mark>

_<mark>�→</mark>_ <mark>modifyLiquidity.</mark> <mark>This</mark> <mark>is</mark> <mark>the</mark> <mark>total</mark> <mark>of</mark> <mark>both</mark> <mark>principal</mark> <mark>and</mark> <mark>fee</mark>
_<mark>�→</mark>_ <mark>deltas.</mark>
<mark>///</mark> <mark>@return</mark> <mark>feeDelta</mark> <mark>The</mark> <mark>balance</mark> <mark>delta</mark> <mark>of</mark> <mark>the</mark> <mark>fees</mark> <mark>generated</mark> <mark>in</mark> <mark>the</mark>

_<mark>�→</mark>_ <mark>liquidity</mark> <mark>range.</mark> <mark>Returned</mark> <mark>for</mark> <mark>informational</mark> <mark>purposes.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-163** **Reported**


    - **Category** Documentation    - **Source** IPoolManager.sol


**Description** The returned value is actually unnamed.


**Recommendation** Give a name to the returned value.


~~<mark>�</mark>~~ <mark>�</mark>

141 <mark>///</mark> <mark>@return</mark> <mark>swapDelta</mark> <mark>The</mark> <mark>balance</mark> <mark>delta</mark> <mark>of</mark> <mark>the</mark> <mark>address</mark> <mark>swapping</mark>

~~<mark>�</mark>~~ <mark>�</mark>


70


**CVF-164** **Reported**


    - **Category** Bad naming    - **Source** IPoolManager.sol


**Description** The semantics of the returned value is unclear.


**Recommendation** Give a descriptive name to the returned value and/or explain in the


documentation comment.


~~<mark>�</mark>~~ <mark>�</mark>

152 **<mark>returns</mark>** <mark>(BalanceDelta);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-165** **Reported**


    - **Category** Procedural    - **Source**


**Description** Specifying a compiler version range without upper bound is a bad practice,


as it is impossible to guarantee compatibility with future major releases.


**Recommendation** Specify as “^0.6.0 || ^0.7.0 || ^0.8.0”.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.6.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-166** **Reported**


    - **Category** Procedural    - **Source** Extsload.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.6.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


71


**CVF-167** **Reported**


   - **Category** Procedural    - **Source** ERC6909.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.8.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-168** **Reported**


   - **Category** Bad naming    - **Source** ERC6909.sol


**Description** The semantics of keys and values for these mappings is unclear.


**Recommendation** Give descriptive names to the keys and values and/or explain in docu

mentation comments.


~~<mark>�</mark>~~ <mark>�</mark>

25 **<mark>mapping</mark>** <mark>(</mark> **<mark>address</mark>** <mark>=></mark> **<mark>mapping</mark>** <mark>(</mark> **<mark>address</mark>** <mark>=></mark> **<mark>bool</mark>** <mark>))</mark> **<mark>public</mark>** <mark>isOperator;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

27 **<mark>mapping</mark>** <mark>(</mark> **<mark>address</mark>** <mark>=></mark> **<mark>mapping</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>=></mark> **<mark>uint256</mark>** <mark>))</mark> **<mark>public</mark>** <mark>balanceOf;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

29 **<mark>mapping</mark>** <mark>(</mark> **<mark>address</mark>** <mark>=></mark> **<mark>mapping</mark>** <mark>(</mark> **<mark>address</mark>** <mark>=></mark> **<mark>mapping</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>=></mark> **<mark>uint256</mark>** <mark>)))</mark>

_<mark>�→</mark>_ **<mark>public</mark>** <mark>allowance;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-169** **Reported**


   - **Category** Procedural    - **Source** Exttload.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.8.24;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


72


**CVF-170** **Reported**


   - **Category** Procedural    - **Source** NoDelegateCall.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.20;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-171** **Reported**


   - **Category** Procedural    - **Source** ERC6909Claims.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.8.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-172** **Reported**


   - **Category** Procedural    - **Source** ProtocolFees.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-173** **Reported**


   - **Category** Unclear behavior    - **Source** ProtocolFees.sol


**Description** This event is emitted even if nothing actually changed.


~~<mark>�</mark>~~ <mark>�</mark>

33 **<mark>emit</mark>** <mark>ProtocolFeeControllerUpdated(</mark> **<mark>address</mark>** <mark>(controller));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


73


**CVF-174** **Reported**


   - **Category** Procedural    - **Source** ProtocolFees.sol


**Description** The “data” value is converted to “uint24” twice.


**Recommendation** Convert once and reuse.


~~<mark>�</mark>~~ <mark>�</mark>

84 <mark>(success,</mark> <mark>protocolFee)</mark> <mark>=</mark> <mark>(returnData</mark> <mark>==</mark> **<mark>uint24</mark>** <mark>(returnData))</mark> <mark>&&</mark>

_<mark>�→</mark>_ **<mark>uint24</mark>** <mark>(returnData).isValidProtocolFee()</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-175** **Reported**


   - **Category** Procedural    - **Source** PoolManager.sol


**Description** This version requirement is inconsistent with other files in this code base.


**Recommendation** Use the same compiler version requirement across the code base.


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.24;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-176** **Reported**


   - **Category** Procedural    - **Source** PoolManager.sol


**Recommendation** It is a good practice to put a comment into an empty block to explain


why the block is empty.


~~<mark>�</mark>~~ <mark>�</mark>

98 **<mark>constructor</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>controllerGasLimit)</mark> <mark>ProtocolFees(</mark>

_<mark>�→</mark>_ <mark>controllerGasLimit)</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


74


dmitry@abdkconsulting.com


<u>[twitter.com/ABDKconsulting](https://twitter.com/ABDKconsulting)</u>



<u>[abdk.consulting](https://abdk.consulting/)</u>


<u>[linkedin.com/company/abdk-consulting](https://linkedin.com/company/abdk-consulting)</u>


