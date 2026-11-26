#### v. 1.0 StarkWare

## Cairo Audit
# Perpetual

#### 28th February 2022


##### **Contents**

**1** **Changelog** **7**


**2** **Introduction** **8**


**3** **Project** **scope** **9**


**4** **Methodology** **11**


**5** **Our** **findings** **12**


**6** **Critical** **Issues** **13**


CVF-1. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-2. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


CVF-3. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


**7** **Major** **Issues** **15**


CVF-6. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15


CVF-9. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15


CVF-12. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15


**8** **Moderate** **Issues** **16**


CVF-7. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-8. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-13. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16


CVF-14. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-15. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-16. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17


CVF-17. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-18. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-19. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


CVF-20. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19


CVF-21. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19


CVF-22. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-23. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


CVF-24. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


CVF-25. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


**9** **Minor** **Issues** **22**


CVF-26. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-27. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


CVF-28. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-29. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23


CVF-30. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-31. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-32. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24


CVF-33. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-34. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25


CVF-35. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-36. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-37. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26


CVF-38. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


CVF-39. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28


CVF-40. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-41. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


CVF-42. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-43. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-44. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30


CVF-45. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-46. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31


CVF-47. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


CVF-48. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33


CVF-49. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33


CVF-50. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-51. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-52. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


CVF-53. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


CVF-54. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


CVF-55. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37


CVF-56. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37


CVF-57. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38


CVF-58. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39


CVF-59. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39


CVF-60. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40


CVF-61. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40


CVF-62. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40


CVF-63. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-64. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-65. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41


CVF-66. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42


CVF-67. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42


CVF-68. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42


CVF-69. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43


CVF-70. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43


CVF-71. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43


CVF-72. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44


CVF-73. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44


CVF-74. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44


CVF-75. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45


CVF-76. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45


CVF-77. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45


CVF-78. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46


CVF-79. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46


CVF-80. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46


CVF-81. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47


CVF-82. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47


CVF-83. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48


CVF-84. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49


CVF-85. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49


CVF-86. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49


CVF-87. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50


CVF-88. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50


CVF-89. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51


CVF-90. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51


CVF-91. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52


CVF-92. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52


CVF-93. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52


CVF-94. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53


CVF-95. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53


CVF-96. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54


CVF-97. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54


CVF-98. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55


CVF-99. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55


CVF-100. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55


CVF-101. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56


CVF-102. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56


CVF-103. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57


CVF-104. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57


CVF-105. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58


CVF-106. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58


CVF-107. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59


CVF-108. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59


CVF-109. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59


CVF-110. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60


CVF-111. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60


CVF-112. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61


CVF-113. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62


CVF-114. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62


CVF-115. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62


CVF-116. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63


CVF-117. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63


CVF-118. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63


CVF-119. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64


CVF-120. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64


CVF-121. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64


CVF-122. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65


CVF-123. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65


CVF-124. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65


CVF-125. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66


CVF-126. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66


CVF-127. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66


CVF-128. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67


CVF-129. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67


CVF-130. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67


CVF-131. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68


CVF-132. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68


CVF-133. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69


CVF-134. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69


CVF-135. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69


CVF-136. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70


CVF-137. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71


CVF-138. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72


CVF-139. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72


CVF-140. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72


CVF-141. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73


CVF-142. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73


CVF-143. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73


CVF-144. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74


CVF-145. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74


CVF-146. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74


CVF-147. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75


CVF-148. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75


CVF-149. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75


CVF-150. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76


CVF-151. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76


CVF-152. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76


CVF-153. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77


CVF-154. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77


CVF-155. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77


CVF-156. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78


CVF-157. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78


CVF-158. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78


CVF-159. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79


CVF-160. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79


CVF-161. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79


CVF-162. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80


CVF-163. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80


CVF-164. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81


CVF-165. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81


CVF-166. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82


CVF-167. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82


CVF-168. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82


CVF-169. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83


CVF-170. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83


CVF-171. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84


CVF-172. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84


CVF-173. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85


CVF-174. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85


CVF-175. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86


CVF-176. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86


CVF-177. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86


CVF-178. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87


CVF-179. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87


CVF-180. FIXED . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87


CVF-181. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88


CVF-182. INFO . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88


##### **1 Changelog**

# Date Author Description


0.1 28.02.22 A. Zveryanskaya Initial Draft


0.2 28.02.22 A. Zveryanskaya Minor revision


1.0 28.02.22 A. Zveryanskaya Release



7


##### **2 Introduction**

**All** **modifications** **to** **this** **document** **are** **prohibited.** **Violators** **will** **be** **prosecuted** **to** **the**


**full** **extent** **of** **the** **U.S.** **law.**


The following document provides the result of the audit performed by ABDK Consulting


(Mikhail Vladimirov and Dmitry Khovratovich) at the customer request. The audit goal is a


general review of the smart contracts structure, critical/major bugs detection and issuing


the general recommendations.


8


##### **3 Project scope**

We were asked to review:


  - [Original](https://github.com/starkware-libs/stark-perpetual/commit/9327c640e59bd15764833505560478d33aa6a8b1) Code


  - Code [with](https://github.com/starkware-libs/stark-perpetual/commit/0bf87e5c34bd9171482e45ebe037b52933a21689) Fixes


Files:


**exchange/definitions/**


constants.cairo


**exchange/**


order.cairo


**exchange/**


signature_mes

sage_hashes.cairo


**perpetual/definitions/**


general_con
constants.cairo

fig_hash.cairo


perpetual_er
objects.cairo

ror_code.cairo


**perpetual/oracle/**


oracle_price.cairo


**perpetual/order/**



general_config.cairo



limit_order.cairo order.cairo validate_limit_order.cairo


**perpetual/output/**


data_availability.cairo forced.cairo program_input.cairo


program_output.cairo



9


**perpetual/position/**


add_asset.cairo



check_smaller_hold

ings.cairo



funding.cairo



hash.cairo position.cairo serialize_change.cairo


validate_state_transi
status.cairo update_position.cairo

tion.cairo


**perpetual/state/**


state.cairo


**perpetual/transactions/**


conditional_trans


batch_config.cairo



deleverage.cairo



fer.cairo


deposit.cairo execute_limit_order.cairo forced_trade.cairo


forced_withdrawal.cairo funding_tick.cairo liquidate.cairo


oracle_prices_tick.cairo trade.cairo transaction.cairo


transfer.cairo withdrawal.cairo


**perpetual/**


execute_batch_utils.cairo execute_batch.cairo main.cairo


**starkware/**


alloc.cairo cairo_builtins.cairo dict_access.cairo


dict.cairo find_element.cairo hash_chain.cairo


hash_state.cairo hash.cairo invoke.cairo


math_cmp.cairo math.cairo memcpy.cairo


merkle_multi_up
merkle_update.cairo registers.cairo

date.cairo


serialize.cairo signature.cairo small_merkle_tree.cairo


squash_dict.cairo



10


##### **4 Methodology**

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


##### **5 Our findings**

We found 3 critical, and a few less important issues. All identified Critical issues have


been fixed.

### **0**

#### **3**


**0** **3**


Fixed 6 out of 6 issues


12


##### **6 Critical Issues**

**CVF-1** **FIXED**


   - **Category** Flaw    - **Source** math.cairo


**Description** For high=low=2^128-1 we have diff=2^250-2^122+2^128-1 >2^250 .


**Client** **Comment** _This_ _is_ _fixed_ _in_ _a_ _later_ _cairo_ _version_ _(There,_ _we_ _have_ _assert_250_bit_


_instead_ _of_ _assert_le_250_bit_ _and_ _we_ _check_ _that_ _0_ _<=_ _low_ _<_ _2**122)_ _._ _For_ _now_ _this_ _is_ _not_


_a_ _problem_ _because_ _in_ _all_ _the_ _places_ _we_ _use_ _this_ _function,_ _we_ _can_ _assume_ _the_ _inputs_ _are_


_between_ _-2**224_ _and_ _2**224_


~~<mark>�</mark>~~ <mark>�</mark>

61 <mark>#</mark> <mark>Asserts</mark> <mark>that</mark> <mark>a</mark> <mark><=</mark> <mark>b.</mark> <mark>More</mark> <mark>specifically,</mark> <mark>asserts</mark> <mark>that</mark> <mark>b</mark> <mark>-</mark> <mark>a</mark> **<mark>is</mark>** **<mark>in</mark>**

_<mark>�→</mark>_ <mark>the</mark> <mark>range</mark> <mark>[0,</mark> <mark>2**250).</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

96 **<mark>assert</mark>** <mark>diff</mark> <mark>=</mark> <mark>high</mark> <mark>*</mark> <mark>HIGH_PART_SHIFT</mark> <mark>+</mark> <mark>low</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-2** **FIXED**


   - **Category** Flaw    - **Source** oracle_price.cairo


**Description** Should be ‘assert_nn_lt‘ to avoid collisions in ‘y‘.


~~<mark>�</mark>~~ <mark>�</mark>

66 <mark>assert_nn_le{range_check_ptr=range_check_ptr}(</mark> **<mark>sig</mark>** <mark>.</mark> **<mark>timestamp</mark>** <mark>,</mark>

_<mark>�→</mark>_ <mark>TIMESTAMP_BOUND)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

71 <mark>x=</mark> **<mark>sig</mark>** <mark>.signed_asset_id,</mark> <mark>y=</mark> **<mark>sig</mark>** <mark>.external_price</mark> <mark>*</mark>

_<mark>�→</mark>_ <mark>TIMESTAMP_BOUND</mark> <mark>+</mark> **<mark>sig</mark>** <mark>.</mark> **<mark>timestamp</mark>** <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


13


**CVF-3** **FIXED**


   - **Category** Flaw    - **Source** order.cairo


**Description** Since ‘assert_nn_le‘ does not upper bound the second argument, it is possible


to submit a small ‘full_amount‘ such that remaining_capacity is negative. It then possible


to submit a very large ‘update_amount‘ that far exceeds ‘full_amount ‘


~~<mark>�</mark>~~ <mark>�</mark>

95 <mark>assert_nn_le{range_check_ptr=range_check_ptr}(update_amount,</mark>

_<mark>�→</mark>_ <mark>remaining_capacity)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


14


##### **7 Major Issues**

**CVF-6** **FIXED**


   - **Category** Flaw    - **Source** math_cmp.cairo


**Description** This returns true for b<a+RANGE_CHECK_BOUND which includes many b


bigger than RANGE_CHECK_BOUND. The code should include ‘is_nn(b)‘


**Client** **Comment** _There_ _is_ _an_ _assumption_ _that_ _b_ _<_ _RANGE_CHECK_BOUND._ _Added_ _docu-_


_mentation._


~~<mark>�</mark>~~ <mark>�</mark>

48 **<mark>return</mark>** <mark>is_le(a,</mark> <mark>b)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-9** **FIXED**


   - **Category** Flaw    - **Source** general_config_hash.cairo


**Description** The common approach to hashing a multi-level structure is to hash the


metadata along with the data in order to ensure that hashes of different structures never


collide. In order to hash the metadata, one needs to design an injective encoding. One


way to do it is to define recursively, where the concatenation of structures S=S1+S2+...Sk


is encoded as Enc(S1+S2+...Sk) = hash(k || Enc(S1) || ... || Enc(Sk)) and Enc(F: felt) =


hash(1)


**Client** **Comment** _We_ _added_ _a_ _versioning_ _to_ _the_ _hash._ _This_ _way,_ _we_ _ensure_ _the_ _hash_ _won’t_


_collide_ _with_ _the_ _hash_ _of_ _a_ _future_ _version_ _that_ _has_ _a_ _different_ _structure._


~~<mark>�</mark>~~ <mark>�</mark>

46 <mark>func</mark> <mark>general_config_hash{pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(</mark>

_<mark>�→</mark>_ <mark>general_config_ptr</mark> <mark>:</mark> <mark>GeneralConfig*)</mark> <mark>-></mark> <mark>(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-12** **FIXED**


   - **Category** Unclear behavior    - **Source** order.cairo


**Description** The ”remaining_capacity” value is used before being assigned.


**Recommendation** Consider moving the error code calculation below the next statement.


~~<mark>�</mark>~~ <mark>�</mark>

85 **<mark>if</mark>** <mark>ids.update_amount</mark> <mark>></mark> <mark>ids.remaining_capacity:</mark>

~~<mark>�</mark>~~ <mark>�</mark>


15


##### **8 Moderate Issues**

**CVF-7** **INFO**


   - **Category** Suboptimal    - **Source** find_element.cairo


**Description** Binary search would be much more efficient for sorted arrays.


**Client** **Comment** _Will_ _be_ _added_ _to_ _a_ _future_ _version_ _of_ _cairo._ _We_ _will_ _then_ _update_ _the_


_perpetual_ _code_ _to_ _use_ _that_ _version._


~~<mark>�</mark>~~ <mark>�</mark>

88 <mark>func</mark> <mark>search_sorted{range_check_ptr}(array_ptr</mark> <mark>:</mark> <mark>felt*,</mark> <mark>elm_size,</mark>

_<mark>�→</mark>_ <mark>n_elms,</mark> <mark>key)</mark> <mark>-></mark> <mark>(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-8** **INFO**


   - **Category** Procedural    - **Source** position.cairo


**Description** The same error code is returned in two very different situations: when the


request public key is invalid (zero), and when the request public key doesn’t match the


position public key.


**Recommendation** Consider using different error codes for these two situations.


**Client** **Comment** _The_ _error_ _codes_ _are_ _used_ _only_ _for_ _testing_ _in_ _order_ _to_ _check_ _that_ _the_ _cairo_


_code_ _corresponds_ _with_ _our_ _BE._


~~<mark>�</mark>~~ <mark>�</mark>

64 **<mark>return</mark>** <mark>(return_code=PerpetualErrorCode.INVALID_PUBLIC_KEY)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

75 **<mark>return</mark>** <mark>(return_code=PerpetualErrorCode.INVALID_PUBLIC_KEY)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-13** **FIXED**


   - **Category** Flaw    - **Source** deposit.cairo


**Description** Should be ”AMOUNT_UPPER_BOUND   - 1” rather than just ”AMOUNT_UP

PER_BOUND”.


~~<mark>�</mark>~~ <mark>�</mark>

31 <mark>assert_nn_le{range_check_ptr=range_check_ptr}(</mark> **<mark>tx</mark>** <mark>.amount,</mark>

_<mark>�→</mark>_ <mark>AMOUNT_UPPER_BOUND)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


16


**CVF-14** **FIXED**


    - **Category** Flaw    - **Source** deleverage.cairo


**Description** Should be ”AMOUNT_UPPER_BOUND   - 1” instead of just ”AMOUNT_UP

PER_BOUND”.


~~<mark>�</mark>~~ <mark>�</mark>

34 <mark>assert_nn_le{range_check_ptr=range_check_ptr}(</mark> **<mark>tx</mark>** <mark>.amount_synthetic,</mark>

_<mark>�→</mark>_ <mark>AMOUNT_UPPER_BOUND)</mark>
<mark>assert_nn_le{range_check_ptr=range_check_ptr}(</mark> **<mark>tx</mark>** <mark>.amount_collateral,</mark>

_<mark>�→</mark>_ <mark>AMOUNT_UPPER_BOUND)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-15** **FIXED**


    - **Category** Unclear behavior    - **Source** execute_batch.cairo


**Description** The validity period together with several funding ticks for the same timestamp


value, allows reordering funding ticks with transactions, which could potentially be abused.


**Recommendation** Consider enforcing that funding and price ticks are always the first two


transactions in a batch, so all other transactions in the same batch use the same prices


and funding indexes.


**Client** **Comment** _dYdX_ _are_ _the_ _source_ _of_ _the_ _all_ _transactions._ _Even_ _if_ _we_ _add_ _such_ _a_


_limitation,_ _dYdX_ _could_ _censor_ _price_ _changes,_ _delay_ _execution_ _until_ _the_ _next_ _price_ _updates,_


_etc._


~~<mark>�</mark>~~ <mark>�</mark>

84 <mark>batch_config.general_config.timestamp_validation_config.</mark>

_<mark>�→</mark>_ <mark>funding_validity_period)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-16** **FIXED**


    - **Category** Flaw    - **Source** execute_batch_utils.cairo


**Description** Should be ”N_ASSETS_UPPER_BOUND   - 1” instead of just ”N_ASSETS_UP

PER_BOUND”.


~~<mark>�</mark>~~ <mark>�</mark>

107 <mark>assert_le{range_check_ptr=range_check_ptr}(</mark>

<mark>general_config.n_synthetic_assets_info,</mark> <mark>N_ASSETS_UPPER_BOUND)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


17


**CVF-17** **FIXED**


    - **Category** Flaw    - **Source** liquidate.cairo


**Description** Should be ”AMOUNT_UPPER_BOUND   - 1” rather than just ”AMOUNT_UP

PER_BOUND”.


~~<mark>�</mark>~~ <mark>�</mark>

48 <mark>assert_nn_le{range_check_ptr=range_check_ptr}(</mark> **<mark>tx</mark>** <mark>.actual_collateral,</mark>

_<mark>�→</mark>_ <mark>AMOUNT_UPPER_BOUND)</mark>
<mark>assert_nn_le{range_check_ptr=range_check_ptr}(</mark> **<mark>tx</mark>** <mark>.</mark>

_<mark>�→</mark>_ <mark>actual_liquidator_fee,</mark> <mark>AMOUNT_UPPER_BOUND)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-18** **FIXED**


    - **Category** Flaw    - **Source** forced_withdrawal.cairo


**Description** Should be ”AMOUNT_UPPER_BOUND   - 1” rather then just ”AMOUNT_UP

PER_BOUND”.


~~<mark>�</mark>~~ <mark>�</mark>

36 <mark>assert_nn_le{range_check_ptr=range_check_ptr}(</mark> **<mark>tx</mark>** <mark>.amount,</mark>

_<mark>�→</mark>_ <mark>AMOUNT_UPPER_BOUND)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-19** **FIXED**


    - **Category** Flaw    - **Source** forced_trade.cairo


**Description** Should be ”AMOUNT_UPPER_BOUND   - 1” rather than just ”AMOUNT_UP

PER_BOUND”.


~~<mark>�</mark>~~ <mark>�</mark>

105 <mark>assert_nn_le{range_check_ptr=range_check_ptr}(</mark> **<mark>tx</mark>** <mark>.amount_collateral,</mark>

_<mark>�→</mark>_ <mark>AMOUNT_UPPER_BOUND)</mark>
<mark>assert_nn_le{range_check_ptr=range_check_ptr}(</mark> **<mark>tx</mark>** <mark>.amount_synthetic,</mark>

_<mark>�→</mark>_ <mark>AMOUNT_UPPER_BOUND)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


18


**CVF-20** **FIXED**


    - **Category** Documentation    - **Source** funding.cairo


**Description** This statement is vague and difficult to verify.


**Recommendation** Consider giving explicit bounds for arguments in assumptions and


asserting in the code that the arithmetic operations do not yield a number beyond certain


bound.


**Client** **Comment** _There’s_ _no_ _need_ _to_ _give_ _explicit_ _bounds_ _because_ _current_collateral_fxp_ _is_


_around_ _95_ _bits_ _and_ _the_ _overflow_ _limit_ _is_ _more_ _than_ _251_ _bits._ _We_ _documented_ _this_ _better._


~~<mark>�</mark>~~ <mark>�</mark>

25 <mark>#</mark> <mark>Assumption:</mark> <mark>current_collateral_fxp</mark> <mark>does</mark> <mark>not</mark> <mark>overflow,</mark> <mark>it</mark> **<mark>is</mark>** <mark>a</mark> <mark>sum</mark>

_<mark>�→</mark>_ <mark>of</mark> <mark>95</mark> <mark>bit</mark> <mark>values.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-21** **INFO**


    - **Category** Unclear behavior    - **Source** add_asset.cairo


**Description** The public key verification is bypassed in case delta is zero.


**Client** **Comment** _This_ _verification_ _is_ _verified_ _also_ _in_ _position_add_collateral_ _and_ _both_ _po-_


_sition_add_collateral_ _and_ _position_add_asset_ _are_ _only_ _used_ _in_ _update_position._ _Therefore_


_we_ _decided_ _to_ _move_ _the_ _public_ _key_ _verification_ _to_ _update_position_ _altogether._


~~<mark>�</mark>~~ <mark>�</mark>

126 **<mark>if</mark>** <mark>delta</mark> <mark>==</mark> <mark>0:</mark>

**<mark>return</mark>** <mark>(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

137 <mark>#</mark> <mark>Verify</mark> <mark>public_key.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


19


**CVF-22** **INFO**


    - **Category** Unclear behavior    - **Source** signature.cairo


**Description** The actual signature variables are not used directly but rather elsewhere.


This is error-prone. It is also unclear if the last two parameters are asserted to be the


signature data, or it is just checked that the prover knows the signature. Note that in the


latter case it becomes difficult to verify signatures from a public input.


**Recommendation** Consider making the signature part of the builtin


**Client** **Comment** _In_ _the_ _future_ _we_ _intend_ _to_ _verify_ _it_ _as_ _well._ _Unfortunately,_ _Cairo_ _doesn’t_


_support_ _it._ _In_ _the_ _meantime,_ _we_ _keep_ _the_ _interface_ _as_ _if_ _it_ _does,_ _for_ _future_ _proofing._


~~<mark>�</mark>~~ <mark>�</mark>

7 <mark>func</mark> <mark>verify_ecdsa_signature{ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*}(</mark>

<mark>message,</mark> <mark>public_key,</mark> <mark>signature_r,</mark> <mark>signature_s):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-23** **INFO**


    - **Category** Unclear behavior    - **Source** oracle_price.cairo


**Description** No range check is done for factors.


**Recommendation** Consider adding them here or into the assumptions.


**Client** **Comment** _The_ _external_ _price_ _is_ _checked_ _at_ _the_ _start_ _of_ _the_ _function._ _the_ _resolutions_


_are_ _checked_ _in_ _validate_general_config_ _in_ _execute_batch_utils.cairo._ _FXP_32_ONE_ _and_


_EXTERNAL_PRICE_FIXED_POINT_UNIT_ _are_ _constants._


~~<mark>�</mark>~~ <mark>�</mark>

115 <mark>let</mark> <mark>numerator</mark> <mark>=</mark> **<mark>sig</mark>** <mark>.external_price</mark> <mark>*</mark> <mark>collateral_resolution</mark> <mark>*</mark>

_<mark>�→</mark>_ <mark>FXP_32_ONE</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

117 <mark>tempvar</mark> <mark>denominator</mark> <mark>=</mark> <mark>asset_info.resolution</mark> <mark>*</mark>

_<mark>�→</mark>_ <mark>EXTERNAL_PRICE_FIXED_POINT_UNIT</mark>

~~<mark>�</mark>~~ <mark>�</mark>


20


**CVF-24** **INFO**


   - **Category** Suboptimal    - **Source** hash_state.cairo


**Description** This function is very complicated and uses too much memory. It


can be efficiently computed as func hash_update_inner{hash_ptr : HashBuiltin*}(


data_ptr : felt*, data_length : felt, input_hash : felt) →(out : felt): if data_length=0


return input_hash hash_ptr.x=input_hash hash_ptr.y=[data_ptr] tempvar start_po

sition=0; hash_loop: tempvar i = [ap-1]+1; #index of data we are feeding


(hash_ptr+i*HashBuiltin.SIZE).x = (hash_ptr+(i-1)*HashBuiltin.SIZE).result #chaining


the computation (hash_ptr+i*HashBuiltin.SIZE).y = [data_ptr+i] # feeding the data jmp


hash_loop if i+1!=data_length let hash_ptr = hash_ptr+data_length*HashBuiltin.SIZE return


out=(hash_ptr-HashBuiltin.SIZE).result


**Client** **Comment** _In_ _cairo,_ _calculating_ _from_ _an_ _index_ _the_ _data_ _that_ _we_ _need_ _is_ _as_ _expensive_


_as_ _keeping_ _an_ _extra_ _field_ _for_ _the_ _data._ _This_ _is_ _because_ _only_ _the_ _amount_ _of_ _instructions_


_(cairo_ _steps)_ _is_ _the_ _thing_ _that_ _matters,_ _not_ _the_ _amount_ _of_ _memory_ _we_ _used._


~~<mark>�</mark>~~ <mark>�</mark>

27 <mark>func</mark> <mark>hash_update_inner{hash_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-25** **FIXED**


   - **Category** Flaw    - **Source** general_config_hash.cairo


**Description** Here array elements are hashed, but array lengths are not. This could lead to


hash collisions.


**Recommendation** Consider hashing the array lengths along with array elements.


~~<mark>�</mark>~~ <mark>�</mark>

25 <mark>let</mark> <mark>(hash_state_ptr)</mark> <mark>=</mark> <mark>hash_update(</mark>

<mark>hash_state_ptr,</mark>
<mark>synthetic_asset_info_ptr.oracle_price_signed_asset_ids,</mark>
<mark>synthetic_asset_info_ptr.n_oracle_price_signed_asset_ids)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

31 <mark>let</mark> <mark>(hash_state_ptr)</mark> <mark>=</mark> <mark>hash_update(</mark>

<mark>hash_state_ptr,</mark>
<mark>synthetic_asset_info_ptr.oracle_price_signers,</mark>
<mark>synthetic_asset_info_ptr.n_oracle_price_signers)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


21


##### **9 Minor Issues**

**CVF-26** **FIXED**


   - **Category** Documentation    - **Source** withdrawal.cairo


**Description** 0x6 is 3 bits rather than 10.


**Client** **Comment** _It_ _is_ _0x6_ _written_ _in_ _10_ _bits._


~~<mark>�</mark>~~ <mark>�</mark>

31 <mark>#</mark> <mark>w2=</mark> <mark>0x6</mark> <mark>(10</mark> <mark>bit)</mark> <mark>||</mark> <mark>vault_from</mark> <mark>(64</mark> <mark>bit)</mark> <mark>||</mark> <mark>nonce</mark> <mark>(64</mark> <mark>bit)</mark> <mark>||</mark>
_<mark>�→</mark>_ <mark>expiration_timestamp</mark> <mark>(32</mark> <mark>bit)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-27** **INFO**


   - **Category** Readability    - **Source** withdrawal.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

39 <mark>func</mark> <mark>withdrawal_hash(</mark>

40 <mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>withdrawal</mark> <mark>:</mark> <mark>Withdrawal*,</mark>

_<mark>�→</mark>_ <mark>asset_id_collateral)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>message):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

55 <mark>func</mark> <mark>execute_withdrawal(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
**<mark>tx</mark>** <mark>:</mark> <mark>Withdrawal*)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>

60 <mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


22


**CVF-28** **INFO**


   - **Category** Procedural    - **Source** withdrawal.cairo


**Recommendation** Consider adding an assert that the results fits into a field element


**Client** **Comment** _This_ _change_ _is_ _of_ _low_ _priority_ _and_ _will_ _reduce_ _the_ _efficiency_ _of_ _the_ _code._


_We_ _should_ _consider_ _adding_ _a_ _comment_ _if_ _it_ _isn’t_ _clear._


~~<mark>�</mark>~~ <mark>�</mark>

43 <mark>let</mark> <mark>packed_message</mark> <mark>=</mark> <mark>WITHDRAWAL</mark>
<mark>let</mark> <mark>packed_message</mark> <mark>=</mark> <mark>packed_message</mark> <mark>*</mark> <mark>POSITION_ID_UPPER_BOUND</mark> <mark>+</mark>

_<mark>�→</mark>_ <mark>withdrawal.position_id</mark>
<mark>let</mark> <mark>packed_message</mark> <mark>=</mark> <mark>packed_message</mark> <mark>*</mark> <mark>NONCE_UPPER_BOUND</mark> <mark>+</mark> <mark>withdrawal</mark>

_<mark>�→</mark>_ <mark>.base.nonce</mark>
<mark>let</mark> <mark>packed_message</mark> <mark>=</mark> <mark>packed_message</mark> <mark>*</mark> <mark>AMOUNT_UPPER_BOUND</mark> <mark>+</mark>

_<mark>�→</mark>_ <mark>withdrawal.amount</mark>
<mark>let</mark> <mark>expiration_timestamp</mark> <mark>=</mark> <mark>withdrawal.base.expiration_timestamp</mark>
<mark>let</mark> <mark>packed_message</mark> <mark>=</mark> <mark>packed_message</mark> <mark>*</mark>

_<mark>�→</mark>_ <mark>EXPIRATION_TIMESTAMP_UPPER_BOUND</mark> <mark>+</mark> <mark>expiration_timestamp</mark>
<mark>let</mark> <mark>packed_message</mark> <mark>=</mark> <mark>packed_message</mark> <mark>*</mark> <mark>%[2**49%]</mark> <mark>#</mark> <mark>Padding.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-29** **INFO**


   - **Category** Readability    - **Source** deposit.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big_ _and_ _of_ _relatively_ _low_ _priority._


~~<mark>�</mark>~~ <mark>�</mark>

21 <mark>func</mark> <mark>execute_deposit(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
**<mark>tx</mark>** <mark>:</mark> <mark>Deposit*)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


23


**CVF-30** **FIXED**


    - **Category** Documentation    - **Source** deposit.cairo


**Description** A comment is needed why we shift the amount here.


**Recommendation** A comment is needed why we shift the amount here.


~~<mark>�</mark>~~ <mark>�</mark>

58 **<mark>assert</mark>** <mark>modification.biased_delta</mark> <mark>=</mark> **<mark>tx</mark>** <mark>.amount</mark> <mark>+</mark> <mark>AMOUNT_UPPER_BOUND</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-31** **INFO**


    - **Category** Readability    - **Source** deleverage.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>func</mark> <mark>execute_deleverage(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
**<mark>tx</mark>** <mark>:</mark> <mark>Deleverage*)</mark> <mark>-></mark> <mark>(</mark>

30 <mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-32** **FIXED**


    - **Category** Documentation    - **Source** deleverage.cairo


**Description** It should be explained, where it is checked that without reducing the collateral


the transaction is valid.


~~<mark>�</mark>~~ <mark>�</mark>

117 <mark>#</mark> <mark>Validates</mark> <mark>that</mark> <mark>deleverage</mark> <mark>ratio</mark> **<mark>for</mark>** <mark>the</mark> <mark>deleverager</mark> **<mark>is</mark>** <mark>the</mark> <mark>maximal</mark>

_<mark>�→</mark>_ <mark>it</mark> <mark>can</mark> <mark>be</mark> **<mark>while</mark>** <mark>being</mark> <mark>valid</mark>
<mark>#</mark> **<mark>for</mark>** <mark>the</mark> <mark>deleveragable.</mark> **<mark>In</mark>** <mark>other</mark> <mark>words,</mark> <mark>validates</mark> <mark>that</mark> **<mark>if</mark>** <mark>we</mark> <mark>reduce</mark>

_<mark>�→</mark>_ <mark>the</mark> <mark>collateral</mark> <mark>the</mark>
<mark>#</mark> <mark>deleveragable</mark> <mark>gets</mark> <mark>from</mark> <mark>the</mark> <mark>transaction</mark> <mark>by</mark> <mark>1,</mark> <mark>the</mark> <mark>transaction</mark> **<mark>is</mark>**

_<mark>�→</mark>_ <mark>invalid.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


24


**CVF-33** **FIXED**


   - **Category** Readability    - **Source** state.cairo


**Recommendation** Consider using the ”let local” syntax to simplify the code.


~~<mark>�</mark>~~ <mark>�</mark>

57 <mark>local</mark> <mark>squashed_positions_dict_end</mark> <mark>:</mark> <mark>DictAccess*</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

59 <mark>let</mark> <mark>(squashed_positions_dict_end_)</mark> <mark>=</mark> <mark>squash_dict(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

63 <mark>squashed_positions_dict_end</mark> <mark>=</mark> <mark>squashed_positions_dict_end_</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

66 <mark>local</mark> <mark>squashed_orders_dict_end</mark> <mark>:</mark> <mark>DictAccess*</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

68 <mark>let</mark> <mark>(squashed_orders_dict_end_)</mark> <mark>=</mark> <mark>squash_dict(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

72 <mark>squashed_orders_dict_end</mark> <mark>=</mark> <mark>squashed_orders_dict_end_</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-34** **FIXED**


   - **Category** Readability    - **Source** state.cairo


**Description** This should be done via the ”alloc” function.


~~<mark>�</mark>~~ <mark>�</mark>

58 <mark>%{</mark> <mark>ids.squashed_positions_dict</mark> <mark>=</mark> <mark>segments.add()</mark> <mark>%}</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

67 <mark>%{</mark> <mark>ids.squashed_orders_dict</mark> <mark>=</mark> <mark>segments.add()</mark> <mark>%}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


25


**CVF-35** **INFO**


    - **Category** Readability    - **Source** state.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big_ _and_ _of_ _relatively_ _low_ _priority._


~~<mark>�</mark>~~ <mark>�</mark>

115 <mark>func</mark> <mark>shared_state_apply_state_updates(</mark>

<mark>hash_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>shared_state</mark> <mark>:</mark> <mark>SharedState*,</mark>
<mark>squashed_carried_state</mark> <mark>:</mark> <mark>SquashedCarriedState*,</mark>

_<mark>�→</mark>_ <mark>general_config</mark> <mark>:</mark> <mark>GeneralConfig*)</mark> <mark>-></mark> <mark>(</mark>
<mark>hash_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>shared_state</mark> <mark>:</mark> <mark>SharedState*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-36** **INFO**


    - **Category** Documentation    - **Source** state.cairo


**Description** It is unclear what is ”new_positions_root” at the right side of the assignment.


~~<mark>�</mark>~~ <mark>�</mark>

128 <mark>%{</mark> <mark>ids.new_positions_root</mark> <mark>=</mark> <mark>new_positions_root</mark> <mark>%}</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

138 <mark>%{</mark> <mark>ids.new_orders_root</mark> <mark>=</mark> <mark>new_orders_root</mark> <mark>%}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-37** **INFO**


    - **Category** Suboptimal    - **Source** state.cairo


**Description** The first two lines can be swapped so that there is no need to subtract 1 later.


**Client** **Comment** _We_ _use_ _output_start_ptr_ _in_ _serialize_word._ _Swapping_ _the_ _lines_ _would_


_force_ _us_ _to_ _substract_ _1_ _in_ _that_ _line_ _so_ _it_ _will_ _not_ _be_ _more_ _efficient._


~~<mark>�</mark>~~ <mark>�</mark>

161 <mark>local</mark> <mark>output_start_ptr</mark> <mark>:</mark> <mark>felt*</mark> <mark>=</mark> <mark>output_ptr</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

164 <mark>let</mark> <mark>output_ptr</mark> <mark>=</mark> <mark>output_ptr</mark> <mark>+</mark> <mark>1</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

177 <mark>let</mark> <mark>size</mark> <mark>=</mark> <mark>cast(output_ptr,</mark> <mark>felt)</mark> <mark>-</mark> <mark>cast(output_start_ptr,</mark> <mark>felt)</mark> <mark>-</mark> <mark>1</mark>

~~<mark>�</mark>~~ <mark>�</mark>


26


**CVF-38** **INFO**


   - **Category** Readability    - **Source** main.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>func</mark> <mark>main(</mark>

<mark>output_ptr</mark> <mark>:</mark> <mark>felt*,</mark> <mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark>

_<mark>�→</mark>_ <mark>range_check_ptr,</mark>
<mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*)</mark> <mark>-></mark> <mark>(</mark>
<mark>output_ptr</mark> <mark>:</mark> <mark>felt*,</mark> <mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark>

_<mark>�→</mark>_ <mark>range_check_ptr,</mark>

30 <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


27


**CVF-39** **INFO**


    - **Category** Readability    - **Source** execute_batch.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

33 <mark>func</mark> <mark>execute_transaction(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>

_<mark>�→</mark>_ <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>
**<mark>tx</mark>** <mark>:</mark> <mark>Transaction*)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

248 <mark>func</mark> <mark>execute_batch_transactions(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>

250 <mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>

_<mark>�→</mark>_ <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>
<mark>n_txs</mark> <mark>:</mark> <mark>felt,</mark> **<mark>tx</mark>** <mark>:</mark> <mark>Transaction*)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

284 <mark>func</mark> <mark>execute_batch(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>program_input</mark> <mark>:</mark> <mark>ProgramInput</mark>

_<mark>�→</mark>_ <mark>*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
<mark>txs</mark> <mark>:</mark> <mark>Transactions*,</mark> <mark>end_system_time)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


28


**CVF-40** **INFO**


   - **Category** Documentation    - **Source** execute_batch_utils.cairo


**Description** It is unclear what exactly this functions validates.


**Recommendation** Consider documenting.


**Client** **Comment** _This_ _function_ _is_ _a_ _helper_ _function_ _and_ _what_ _it_ _does_ _is_ _best_ _explained_ _by_


_the_ _documentation_ _of_ _the_ _external_ _function._ _Documenting_ _this_ _function_ _will_ _only_ _cause_


_confusion._


~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>func</mark> <mark>validate_funding_indices_in_general_config_inner(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-41** **INFO**


   - **Category** Readability    - **Source** execute_batch_utils.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

51 <mark>func</mark> <mark>validate_assets_config_inner(</mark>

<mark>range_check_ptr,</mark> <mark>synthetic_assets_info_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SyntheticAssetInfo*,</mark> <mark>n_synthetic_assets_info,</mark>
<mark>prev_asset_id)</mark> <mark>-></mark> <mark>(range_check_ptr):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

82 <mark>func</mark> <mark>validate_assets_config(range_check_ptr,</mark> <mark>general_config</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>GeneralConfig*)</mark> <mark>-></mark> <mark>(range_check_ptr):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

92 <mark>func</mark> <mark>validate_general_config(range_check_ptr,</mark> <mark>general_config</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>GeneralConfig*)</mark> <mark>-></mark> <mark>(range_check_ptr):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


29


**CVF-42** **INFO**


   - **Category** Procedural    - **Source** execute_batch_utils.cairo


**Description** In many other files, ”assert_le(x, y   - 1)” is used instead of ”assert_lt(x, y)”.


Consider using consistent approach across the code.


**Client** **Comment** _We_ _decided_ _to_ _keep_ _it._


~~<mark>�</mark>~~ <mark>�</mark>

55 <mark>assert_lt{range_check_ptr=range_check_ptr}(prev_asset_id,</mark>

_<mark>�→</mark>_ <mark>ASSET_ID_UPPER_BOUND)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

58 <mark>assert_lt{range_check_ptr=range_check_ptr}(prev_asset_id,</mark>

_<mark>�→</mark>_ <mark>synthetic_assets_info_ptr.asset_id)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-43** **FIXED**


   - **Category** Unclear behavior    - **Source** transfer.cairo


**Description** There is already a ”nonce” field inside ”OrderBase” struct. Why to have


another nonce outside?


~~<mark>�</mark>~~ <mark>�</mark>

23 <mark>member</mark> <mark>base</mark> <mark>:</mark> <mark>OrderBase*</mark>
<mark>member</mark> <mark>nonce</mark> <mark>:</mark> <mark>felt</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-44** **FIXED**


   - **Category** Suboptimal    - **Source** transfer.cairo


**Description** This field is not used.


**Recommendation** Consider removing it.


~~<mark>�</mark>~~ <mark>�</mark>

24 <mark>member</mark> <mark>nonce</mark> <mark>:</mark> <mark>felt</mark>

~~<mark>�</mark>~~ <mark>�</mark>


30


**CVF-45** **INFO**


   - **Category** Readability    - **Source** transfer.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

42 <mark>func</mark> <mark>transfer_hash(pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> **<mark>transfer</mark>** <mark>:</mark> **<mark>Transfer</mark>**

_<mark>�→</mark>_ <mark>*,</mark> <mark>condition</mark> <mark>:</mark> <mark>felt)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>message):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

64 <mark>func</mark> <mark>execute_transfer(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
**<mark>tx</mark>** <mark>:</mark> **<mark>Transfer</mark>** <mark>*)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-46** **INFO**


   - **Category** Readability    - **Source** transaction.cairo


**Recommendation** Consider defining all the transaction structs in this file to make the


whole picture easier to understand.


**Client** **Comment** _We_ _prefer_ _splitting_ _the_ _files_ _because_ _then_ _when_ _we_ _add_ _a_ _new_ _transaction_


_there_ _are_ _less_ _places_ _that_ _we_ _need_ _to_ _edit_ _and_ _each_ _transaction_ _is_ _self_ _contained._


~~<mark>�</mark>~~ <mark>�</mark>

17 <mark>member</mark> **<mark>tx</mark>** <mark>:</mark> <mark>felt*</mark>

~~<mark>�</mark>~~ <mark>�</mark>


31


**CVF-47** **INFO**


   - **Category** Readability    - **Source** trade.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>func</mark> <mark>execute_trade(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
**<mark>tx</mark>** <mark>:</mark> <mark>Trade*)</mark> <mark>-></mark> <mark>(</mark>

30 <mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


32


**CVF-48** **INFO**


    - **Category** Readability    - **Source** oracle_prices_tick.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>func</mark> <mark>insert_oracle_prices_until_asset_id(</mark>

<mark>range_check_ptr,</mark> <mark>oracle_price_ptr</mark> <mark>:</mark> <mark>OraclePrice*,</mark>

_<mark>�→</mark>_ <mark>n_oracle_prices,</mark> <mark>asset_id_bound,</mark>
<mark>new_oracle_price_ptr</mark> <mark>:</mark> <mark>OraclePrice*)</mark> <mark>-></mark> <mark>(range_check_ptr,</mark>

_<mark>�→</mark>_ <mark>n_new_oracle_prices):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

50 <mark>func</mark> <mark>create_new_oracle_prices_and_validate_tick(</mark>

<mark>range_check_ptr,</mark> <mark>prev_oracle_price_ptr</mark> <mark>:</mark> <mark>OraclePrice*,</mark>

_<mark>�→</mark>_ <mark>n_oracle_prices,</mark>
<mark>tick_price_ptr</mark> <mark>:</mark> <mark>OraclePrice*,</mark> <mark>n_tick_prices,</mark>

_<mark>�→</mark>_ <mark>last_tick_asset_id,</mark>
<mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark> <mark>new_oracle_price_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>OraclePrice*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>n_new_oracle_prices):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

140 <mark>func</mark> <mark>execute_oracle_prices_tick(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
**<mark>tx</mark>** <mark>:</mark> <mark>OraclePricesTick*)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-49** **FIXED**


    - **Category** Procedural    - **Source** oracle_prices_tick.cairo


**Description** In other places such checks look like: as

sert_le{range_check_ptr=range_check_ptr}(last_tick_asset_id, ASSET_ID_UPPER_BOUND


  - 1)


~~<mark>�</mark>~~ <mark>�</mark>

56 <mark>assert_le{range_check_ptr=range_check_ptr}(last_tick_asset_id</mark> <mark>+</mark> <mark>1,</mark>

_<mark>�→</mark>_ <mark>ASSET_ID_UPPER_BOUND)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


33


**CVF-50** **FIXED**


    - **Category** Documentation    - **Source** oracle_prices_tick.cairo


**Description** Should be ”not smaller” instead of ”larger”.


~~<mark>�</mark>~~ <mark>�</mark>

147 <mark>#</mark> <mark>Check</mark> <mark>that</mark> **<mark>new</mark>** **<mark>timestamp</mark>** **<mark>is</mark>** <mark>larger</mark> <mark>than</mark> <mark>previous</mark> <mark>system</mark> <mark>time.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-51** **INFO**


    - **Category** Readability    - **Source** liquidate.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

29 <mark>func</mark> <mark>execute_liquidate(</mark>

30 <mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
**<mark>tx</mark>** <mark>:</mark> <mark>Liquidate*)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-52** **FIXED**


    - **Category** Suboptimal    - **Source** liquidate.cairo


**Description** This could be simplified as: assert_nn_le{range_check_ptr=range_check_ptr}(syn

thetic_delta, -initial_liquidated_asset_balance)


~~<mark>�</mark>~~ <mark>�</mark>

95 <mark>assert_in_range{range_check_ptr=range_check_ptr}(</mark>

<mark>-synthetic_delta,</mark> <mark>initial_liquidated_asset_balance,</mark> <mark>1)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


34


**CVF-53** **INFO**


    - **Category** Unclear behavior    - **Source** liquidate.cairo


**Description** This checks that the price is fine from the liquidator’s point of view. How is it


guaranteed that the price is fair for the party being liquidated?


**Client** **Comment** _There_ _is_ _no_ _order_ _for_ _the_ _liquidated_ _party._ _This_ _is_ _because_ _the_ _liquidation_


_is_ _done_ _without_ _the_ _liquidated_ _party’s_ _agreement_ _because_ _the_ _liquidated_ _party_ _has_ _reached_


_a_ _liquidatable_ _status._ _Therefore_ _the_ _liquidation_ _doesn’t_ _need_ _to_ _be_ _fair_ _for_ _that_ _party._


~~<mark>�</mark>~~ <mark>�</mark>

130 <mark>let</mark> <mark>(pedersen_ptr,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr,</mark> <mark>carried_state)</mark> <mark>=</mark>

_<mark>�→</mark>_ <mark>execute_limit_order(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


35


**CVF-54** **INFO**


    - **Category** Readability    - **Source** funding_tick.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

23 <mark>func</mark> <mark>validate_funding_index_diff_in_range(</mark>

<mark>range_check_ptr,</mark> <mark>max_funding_rate,</mark> <mark>funding_index_diff,</mark>

_<mark>�→</mark>_ <mark>timestamp_diff,</mark> <mark>price)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

53 <mark>func</mark> <mark>validate_funding_tick_inner(</mark>

<mark>range_check_ptr,</mark> <mark>prev_funding_index_ptr</mark> <mark>:</mark> <mark>FundingIndex*,</mark>
<mark>new_funding_index_ptr</mark> <mark>:</mark> <mark>FundingIndex*,</mark> <mark>oracle_price_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>OraclePrice*,</mark>
<mark>last_new_funding_asset_id,</mark> <mark>args</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>ValidateFundingTickInnerArgs*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>prev_funding_index_ptr</mark> <mark>:</mark> <mark>FundingIndex*,</mark>
<mark>new_funding_index_ptr</mark> <mark>:</mark> <mark>FundingIndex*,</mark> <mark>oracle_price_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>OraclePrice*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

161 <mark>func</mark> <mark>validate_funding_tick(</mark>

<mark>range_check_ptr,</mark> <mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark>

_<mark>�→</mark>_ <mark>general_config</mark> <mark>:</mark> <mark>GeneralConfig*,</mark>
<mark>new_funding_indices</mark> <mark>:</mark> <mark>FundingIndicesInfo*)</mark> <mark>-></mark> <mark>(</mark>

_<mark>�→</mark>_ <mark>range_check_ptr):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

205 <mark>func</mark> <mark>execute_funding_tick(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


36


**CVF-55** **FIXED**


    - **Category** Documentation    - **Source** funding_tick.cairo


**Description** Should be ”not smaller” instead of ”larger”.


~~<mark>�</mark>~~ <mark>�</mark>

212 <mark>#</mark> <mark>Check</mark> <mark>that</mark> **<mark>new</mark>** **<mark>timestamp</mark>** **<mark>is</mark>** <mark>larger</mark> <mark>than</mark> <mark>previous</mark> <mark>system</mark> <mark>time.</mark>
<mark>#</mark> **<mark>If</mark>** <mark>signatures</mark> <mark>will</mark> <mark>be</mark> <mark>required</mark> <mark>to</mark> <mark>verify</mark> <mark>OraclePricesTick,</mark> **<mark>then</mark>**

_<mark>�→</mark>_ <mark>the</mark> <mark>timestamps</mark> **<mark>for</mark>** <mark>the</mark>
<mark>#</mark> <mark>oracle</mark> <mark>prices</mark> **<mark>in</mark>** <mark>the</mark> <mark>carried</mark> <mark>state</mark> <mark>will</mark> <mark>be</mark> <mark>verified</mark> <mark>here.</mark>
<mark>assert_le{range_check_ptr=range_check_ptr}(</mark>

<mark>carried_state.system_time,</mark> <mark>new_funding_indices.funding_timestamp</mark>

_<mark>�→</mark>_ <mark>)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-56** **INFO**


    - **Category** Readability    - **Source** forced_withdrawal.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

22 <mark>func</mark> <mark>execute_forced_withdrawal(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
**<mark>tx</mark>** <mark>:</mark> <mark>ForcedWithdrawal*)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


37


**CVF-57** **INFO**


   - **Category** Readability    - **Source** forced_trade.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions_


~~<mark>�</mark>~~ <mark>�</mark>

29 <mark>func</mark> <mark>try_to_trade(</mark>

30 <mark>range_check_ptr,</mark> <mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark>

_<mark>�→</mark>_ <mark>position_buyer</mark> <mark>:</mark> <mark>Position*,</mark>
<mark>position_seller</mark> <mark>:</mark> <mark>Position*,</mark> <mark>public_key_buyer,</mark>

_<mark>�→</mark>_ <mark>public_key_seller,</mark> <mark>synthetic_asset_id,</mark>
<mark>amount_collateral,</mark> <mark>amount_synthetic,</mark> <mark>general_config</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>GeneralConfig*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>position_buyer</mark> <mark>:</mark> <mark>Position*,</mark> <mark>position_seller</mark>

_<mark>�→</mark>_ <mark>:</mark> <mark>Position*,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

91 <mark>func</mark> <mark>execute_forced_trade(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
**<mark>tx</mark>** <mark>:</mark> <mark>ForcedTrade*)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


38


**CVF-58** **INFO**


   - **Category** Suboptimal    - **Source** forced_trade.cairo


**Description** This should be executed only in case the buyer’s position update was suc

cessful.


**Client** **Comment** _This_ _should_ _be_ _classified_ _as_ _suboptimal_ _and_ _not_ _flaw._ _Since_ _forced_ _trade_


_is_ _rare,_ _added_ _a_ _comment_ _on_ _the_ _potential_ _optimization_ _instead._


~~<mark>�</mark>~~ <mark>�</mark>

47 <mark>let</mark> <mark>(range_check_ptr,</mark> <mark>local</mark> <mark>updated_position_seller,</mark> <mark>local</mark>

_<mark>�→</mark>_ <mark>funded_position_seller,</mark>
<mark>local</mark> <mark>return_code_b)</mark> <mark>=</mark> <mark>update_position(</mark>
<mark>range_check_ptr=range_check_ptr,</mark>

50 <mark>position=position_seller,</mark>
<mark>request_public_key=public_key_seller,</mark>
<mark>collateral_delta=amount_collateral,</mark>
<mark>synthetic_asset_id=synthetic_asset_id,</mark>
<mark>synthetic_delta=-amount_synthetic,</mark>
<mark>global_funding_indices=carried_state.global_funding_indices,</mark>
<mark>oracle_prices=carried_state.oracle_prices,</mark>
<mark>general_config=general_config)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-59** **INFO**


   - **Category** Unclear behavior    - **Source** forced_trade.cairo


**Description** This potentially hides the second error.


**Client** **Comment** _This_ _is_ _not_ _an_ _issue._ _Because_ _A_ _was_ _executed_ _before_ _B,_ _It_ _makes_ _sense_


_to_ _return_ _A’s_ _error._ _We_ _could_ _add_ _a_ _comment_ _about_ _it_ _but_ _IMO_ _it’s_ _unnecessary_


~~<mark>�</mark>~~ <mark>�</mark>

71 <mark>return_code</mark> <mark>=</mark> <mark>return_code_a</mark>

~~<mark>�</mark>~~ <mark>�</mark>


39


**CVF-60** **INFO**


   - **Category** Suboptimal    - **Source** math.cairo


**Description** This function could be simplified as: [ ap ] = 1; ap++ [ ap ] = [ ap   - 1 ] / value


**Client** **Comment** _The_ _suggested_ _code_ _is_ _less_ _efficient._ _The_ _current_ _code_ _performs_ _1_ _cairo_


_step_ _in_ _the_ _succesive_ _flow_ _(the_ _negative_ _flow_ _is_ _irrelevant_ _as_ _the_ _program_ _crashes)._ _The_


_suggested_ _code_ _performs_ _2_ _cairo_ _steps_


~~<mark>�</mark>~~ <mark>�</mark>

4 <mark>func</mark> <mark>assert_not_zero(</mark> **<mark>value</mark>** <mark>):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-61** **INFO**


   - **Category** Suboptimal    - **Source** math.cairo


**Description** This function could be simplified as: let diff = b   - a [ ap ] = 1; ap++ [ ap ] = [


ap  - 1 ] / diff


**Client** **Comment** _The_ _suggested_ _code_ _is_ _less_ _efficient._ _The_ _current_ _code_ _performs_ _1_ _cairo_


_step_ _in_ _the_ _succesive_ _flow_ _(the_ _negative_ _flow_ _is_ _irrelevant_ _as_ _the_ _program_ _crashes)._ _The_


_suggested_ _code_ _performs_ _2_ _cairo_ _steps_


~~<mark>�</mark>~~ <mark>�</mark>

15 <mark>func</mark> <mark>assert_not_equal(a,</mark> <mark>b):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-62** **INFO**


   - **Category** Documentation    - **Source** math.cairo


**Description** This function covers also negative ‘a‘ which should be stated in the comment.


**Client** **Comment** _The_ _function_ _covers_ _some_ _of_ _the_ _negative_ _values._ _I_ _don’t_ _think_ _there_ _is_


_an_ _elegant_ _way_ _do_ _describe_ _it_ _besides_ _what_ _is_ _already_ _written._


~~<mark>�</mark>~~ <mark>�</mark>

33 <mark>#</mark> <mark>Verifies</mark> <mark>that</mark> <mark>a</mark> <mark><=</mark> <mark>b</mark> <mark>(or</mark> <mark>more</mark> <mark>precisely</mark> <mark>0</mark> <mark><=</mark> <mark>b</mark> <mark>-</mark> <mark>a</mark> <mark><</mark>

_<mark>�→</mark>_ <mark>RANGE_CHECK_BOUND).</mark>
<mark>func</mark> <mark>assert_le{range_check_ptr}(a,</mark> <mark>b):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

39 <mark>#</mark> <mark>Verifies</mark> <mark>that</mark> <mark>a</mark> <mark><=</mark> <mark>b</mark> <mark>-</mark> <mark>1</mark> <mark>(or</mark> <mark>more</mark> <mark>precisely</mark> <mark>0</mark> <mark><=</mark> <mark>b</mark> <mark>-</mark> <mark>1</mark> <mark>-</mark> <mark>a</mark> <mark><</mark>

_<mark>�→</mark>_ <mark>RANGE_CHECK_BOUND).</mark>

~~<mark>�</mark>~~ <mark>�</mark>


40


**CVF-63** **INFO**


   - **Category** Suboptimal    - **Source** math.cairo


**Description** It would be more efficient to use range check builtin here directly, rather than


call other functions.


**Client** **Comment** _This_ _is_ _dwarved_ _by_ _the_ _range_ _check_ _usages_ _and_ _reduces_ _readability_


~~<mark>�</mark>~~ <mark>�</mark>

35 <mark>assert_nn(b</mark> <mark>-</mark> <mark>a)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

41 <mark>assert_le(a,</mark> <mark>b</mark> <mark>-</mark> <mark>1)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-64** **FIXED**


   - **Category** Documentation    - **Source** math.cairo


**Description** For ”a” this is not an assumption but rather an enforced constraint.


~~<mark>�</mark>~~ <mark>�</mark>

47 <mark>#</mark> <mark>Prover</mark> <mark>assumption:</mark> <mark>a,</mark> <mark>b</mark> <mark><</mark> <mark>RANGE_CHECK_BOUND.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-65** **FIXED**


   - **Category** Documentation    - **Source** math.cairo


**Description** This comment is inaccurate. The actual condition being checked is more


complicated. Consider explaining the real condition being checked.


~~<mark>�</mark>~~ <mark>�</mark>

54 <mark>#</mark> <mark>Asserts</mark> <mark>that</mark> **<mark>value</mark>** **<mark>is</mark>** **<mark>in</mark>** <mark>the</mark> <mark>range</mark> <mark>[lower,</mark> <mark>upper).</mark>

~~<mark>�</mark>~~ <mark>�</mark>


41


**CVF-66** **INFO**


    - **Category** Procedural    - **Source** math.cairo


**Description** The RANGE CHECK BOUND constant should have been used here


**Client** **Comment** _This_ _function_ _doesn’t_ _exist_ _in_ _our_ _latest_ _cairo_ _version._


~~<mark>�</mark>~~ <mark>�</mark>

70 <mark>const</mark> <mark>HIGH_PART_SHIFT</mark> <mark>=</mark> <mark>%[2**250</mark> <mark>//</mark> <mark>2**128</mark> <mark>%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

76 **<mark>assert</mark>** <mark>range_check_builtin.bound</mark> <mark>==</mark> <mark>2**128</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-67** **INFO**


    - **Category** Bad datatype    - **Source** math.cairo


**Description** These constants should be named and declared in some globally imported


file


**Client** **Comment** _These_ _constants_ _can_ _have_ _different_ _values_ _depending_ _on_ _the_ _function_


_they_ _are_ _in_ _and_ _are_ _used_ _with_ _this_ _value_ _only_ _here._


~~<mark>�</mark>~~ <mark>�</mark>

106 <mark>const</mark> <mark>MAX_HIGH</mark> <mark>=</mark> <mark>%[(PRIME</mark> <mark>-</mark> <mark>1)</mark> <mark>>></mark> <mark>128%]</mark>
<mark>const</mark> <mark>MAX_LOW</mark> <mark>=</mark> <mark>%[(PRIME</mark> <mark>-</mark> <mark>1)</mark> <mark>&</mark> <mark>((1</mark> <mark><<</mark> <mark>128)</mark> <mark>-</mark> <mark>1)%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

119 **<mark>assert</mark>** **<mark>value</mark>** <mark>=</mark> <mark>high</mark> <mark>*</mark> <mark>%[2**128%]</mark> <mark>+</mark> <mark>low</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-68** **FIXED**


    - **Category** Readability    - **Source** math.cairo


**Description** Should be MAX_HIGH-1


~~<mark>�</mark>~~ <mark>�</mark>

123 <mark>assert_le(high,</mark> <mark>MAX_HIGH)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


42


**CVF-69** **INFO**


    - **Category** Suboptimal    - **Source** math.cairo


**Description** This function can be computed via ‘assert_lt_felt‘ to avoid code duplication


**Client** **Comment** _Computing_ _one_ _function_ _with_ _the_ _other_ _will_ _reduce_ _its_ _efficiency._


~~<mark>�</mark>~~ <mark>�</mark>

131 <mark>func</mark> <mark>assert_le_felt{range_check_ptr}(a,</mark> <mark>b):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-70** **INFO**


    - **Category** Suboptimal    - **Source** math.cairo


**Description** Either of these functions can be computed via the other one. Consider


dropping one of them


**Client** **Comment** _Using_ _one_ _function_ _in_ _the_ _other_ _will_ _reduce_ _the_ _efficiency_ _of_ _the_ _function._


~~<mark>�</mark>~~ <mark>�</mark>

169 <mark>func</mark> <mark>abs_value{range_check_ptr}(</mark> **<mark>value</mark>** <mark>)</mark> <mark>-></mark> <mark>(abs_value):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

190 <mark>func</mark> <mark>sign{range_check_ptr}(</mark> **<mark>value</mark>** <mark>)</mark> <mark>-></mark> <mark>(sign):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-71** **INFO**


    - **Category** Readability    - **Source** math.cairo


**Description** Using the same name for different variables is discouraged


**Client** **Comment** _See_ _CVF-153._


~~<mark>�</mark>~~ <mark>�</mark>

177 <mark>tempvar</mark> <mark>abs_value</mark> <mark>=</mark> **<mark>value</mark>** <mark>*</mark> <mark>(-1)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

180 **<mark>return</mark>** <mark>(abs_value=abs_value)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


43


**CVF-72** **INFO**


    - **Category** Documentation    - **Source** math.cairo


**Description** It is unclear what ‘assumption‘ means. Is it the set of inputs on which the


function is correct? Does it fail on other ones?


**Client** **Comment** _If_ _this_ _assumption_ _is_ _not_ _true,_ _the_ _function’s_ _result_ _is_ _undefined._


~~<mark>�</mark>~~ <mark>�</mark>

214 <mark>#</mark> <mark>Assumption:</mark> <mark>0</mark> <mark><</mark> <mark>div</mark> <mark><=</mark> <mark>PRIME</mark> <mark>/</mark> <mark>rc_bound.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-73** **INFO**


    - **Category** Documentation    - **Source** math.cairo


**Description** Should be ‘<PRIME‘


**Client** **Comment** _q_ _<_ _rc_bound,_ _but_ _q+1_ _might_ _be_ _equal_ _to_ _rc_bound,_ _and_ _div_ _<=_ _PRIME_ _/_


_rc_bound._ _Therefore_ _(q_ _+_ _1)_ _*_ _div_ _might_ _be_ _equal_ _to_ _PRIME_


~~<mark>�</mark>~~ <mark>�</mark>

218 <mark>#</mark> <mark>q</mark> <mark>*</mark> <mark>div</mark> <mark>+</mark> <mark>r</mark> <mark><</mark> <mark>(q</mark> <mark>+</mark> <mark>1)</mark> <mark>*</mark> <mark>div</mark> <mark><=</mark> <mark>rc_bound</mark> <mark>*</mark> <mark>(PRIME</mark> <mark>/</mark> <mark>rc_bound)</mark> <mark>=</mark>

_<mark>�→</mark>_ <mark>PRIME.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-74** **FIXED**


    - **Category** Documentation    - **Source** math.cairo


**Description** Should be either ”0 <= r <= div-1” or ”0 <= r < div”.


~~<mark>�</mark>~~ <mark>�</mark>

234 <mark>#</mark> **<mark>Returns</mark>** <mark>q</mark> <mark>and</mark> <mark>r</mark> <mark>such</mark> <mark>that.</mark> <mark>-bound</mark> <mark><=</mark> <mark>q</mark> <mark><</mark> <mark>bound,</mark> <mark>0</mark> <mark><=</mark> <mark>r</mark> <mark><</mark> <mark>div</mark> <mark>-1</mark>

_<mark>�→</mark>_ <mark>and</mark> **<mark>value</mark>** <mark>=</mark> <mark>q</mark> <mark>*</mark> <mark>div</mark> <mark>+</mark> <mark>r.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


44


**CVF-75** **INFO**


   - **Category** Procedural    - **Source** math_cmp.cairo


**Description** If this is a constant affecting the range check builtin, it should be in some


globally imported file


**Client** **Comment** _Currently,_ _we_ _only_ _use_ _it_ _in_ _math_cmp,_ _so_ _I_ _don’t_ _think_ _there_ _is_ _a_ _reason_


_to_ _move_ _it_ _right_ _now._


~~<mark>�</mark>~~ <mark>�</mark>

3 <mark>const</mark> <mark>RC_BOUND</mark> <mark>=</mark> <mark>%[</mark> <mark>2**128</mark> <mark>%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-76** **INFO**


   - **Category** Suboptimal    - **Source** math_cmp.cairo


**Description** This function is similar to ‘assert_nn‘.


**Recommendation** Consider deduplicating the code.


**Client** **Comment** _Both_ _of_ _them_ _are_ _important._ _you_ _can_ _not_ _use_ _assert_nn_ _in_ _is_nn,_ _and_


_assert_nn_ _is_ _simpler._


~~<mark>�</mark>~~ <mark>�</mark>

16 <mark>func</mark> <mark>is_nn{range_check_ptr}(a)</mark> <mark>-></mark> <mark>(res):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-77** **INFO**


   - **Category** Suboptimal    - **Source** math_cmp.cairo


**Description** this code part is redundant since this case can be handled by ‘need_felt_com

parison‘


**Client** **Comment** _Even_ _though_ _the_ _flow_ _where_ _you_ _don’t_ _need_ _felt_ _comparison_ _can_ _be_


_handled_ _in_ _the_ _same_ _way_ _as_ _the_ _flow_ _where_ _you_ _do_ _need_ _it_ _(need_felt_comparison),_ _we_


_handle_ _it_ _specially_ _because_ _we_ _can_ _handle_ _it_ _more_ _efficiently._


~~<mark>�</mark>~~ <mark>�</mark>

24 <mark>%{</mark> **<mark>memory</mark>** <mark>[ap]</mark> <mark>=</mark> <mark>0</mark> **<mark>if</mark>** <mark>0</mark> <mark><=</mark> <mark>((-ids.a</mark> <mark>-</mark> <mark>1)</mark> <mark>%</mark> <mark>PRIME)</mark> <mark><</mark>

_<mark>�→</mark>_ <mark>range_check_builtin.bound</mark> **<mark>else</mark>** <mark>1</mark> <mark>%}</mark>
<mark>jmp</mark> <mark>need_felt_comparison</mark> **<mark>if</mark>** <mark>[ap]</mark> <mark>!=</mark> <mark>0;</mark> <mark>ap++</mark>
**<mark>assert</mark>** <mark>[range_check_ptr]</mark> <mark>=</mark> <mark>(-a)</mark> <mark>-</mark> <mark>1</mark>
<mark>let</mark> <mark>range_check_ptr</mark> <mark>=</mark> <mark>range_check_ptr</mark> <mark>+</mark> <mark>1</mark>
**<mark>return</mark>** <mark>(res=0)</mark>


~~<mark>�</mark>~~ <mark>�</mark>


45


**CVF-78** **FIXED**


   - **Category** Documentation    - **Source** math_cmp.cairo


**Description** This comment is inaccurate, Actually, the function checks that: 0 <= a <


RANGE_CHECK_BOUND and a <= b < a + RANGE_CHECK_BOUND


~~<mark>�</mark>~~ <mark>�</mark>

41 <mark>#</mark> **<mark>Returns</mark>** <mark>1</mark> <mark>of</mark> <mark>0</mark> <mark><=</mark> <mark>a</mark> <mark><=</mark> <mark>b</mark> <mark><</mark> <mark>RANGE_CHECK_BOUND.</mark>
<mark>#</mark> **<mark>Returns</mark>** <mark>0</mark> <mark>otherwise.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-79** **INFO**


   - **Category** Suboptimal    - **Source** math_cmp.cairo


**Description** This function is similar to ‘assert_nn_le‘. Consider deduplicating the code.


**Client** **Comment** _Both_ _of_ _them_ _are_ _important._ _you_ _can_ _not_ _use_ _assert_nn_le_ _in_ _is_nn_le,_


_and_ _assert_nn_le_ _is_ _simpler._


~~<mark>�</mark>~~ <mark>�</mark>

43 <mark>func</mark> <mark>is_nn_le{range_check_ptr}(a,</mark> <mark>b)</mark> <mark>-></mark> <mark>(res):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-80** **INFO**


   - **Category** Overflow/Underflow    - **Source** execute_limit_order.cairo


**Description** Consider adding an assert that this value is positive.


**Client** **Comment** _This_ _is_ _not_ _considered_ _a_ _bug._ _If_ _the_ _user’s_ _order_ _allows_ _the_ _operator_ _to_


_take_ _more_ _fees_ _than_ _the_ _gained_ _collateral_ _it’s_ _the_ _user’s_ _problem_


~~<mark>�</mark>~~ <mark>�</mark>

95 **<mark>assert</mark>** <mark>collateral_delta</mark> <mark>=</mark> <mark>actual_collateral</mark> <mark>-</mark> <mark>actual_fee</mark>

~~<mark>�</mark>~~ <mark>�</mark>


46


**CVF-81** **FIXED**


    - **Category** Procedural    - **Source** program_output.cairo


**Description** There seems to be ‘get_label_location‘ function for the same purpose


~~<mark>�</mark>~~ <mark>�</mark>

104 <mark>callback=asset_config_hash_serialize</mark> <mark>+</mark> <mark>__pc__</mark> <mark>-</mark> <mark>ret_pc_label)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

115 <mark>callback=modification_serialize</mark> <mark>+</mark> <mark>__pc__</mark> <mark>-</mark> <mark>ret_pc_label)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

124 <mark>callback=forced_action_serialize</mark> <mark>+</mark> <mark>__pc__</mark> <mark>-</mark> <mark>ret_pc_label)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-82** **INFO**


    - **Category** Readability    - **Source** conditional_transfer.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

24 <mark>func</mark> <mark>execute_conditional_transfer(</mark>

<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>batch_config</mark> <mark>:</mark> <mark>BatchConfig*,</mark>

_<mark>�→</mark>_ <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>
**<mark>tx</mark>** <mark>:</mark> <mark>ConditionalTransfer*)</mark> <mark>-></mark> <mark>(</mark>
<mark>pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*,</mark> <mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SignatureBuiltin*,</mark>
<mark>carried_state</mark> <mark>:</mark> <mark>CarriedState*,</mark> <mark>outputs</mark> <mark>:</mark> <mark>PerpetualOutputs*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


47


**CVF-83** **INFO**


    - **Category** Readability    - **Source** update_position.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

18 <mark>func</mark> <mark>is_asset_id_tradable(</mark>

<mark>range_check_ptr,</mark> <mark>synthetic_asset_id,</mark> <mark>synthetic_delta,</mark>

20 <mark>global_funding_indices</mark> <mark>:</mark> <mark>FundingIndicesInfo*,</mark> <mark>oracle_prices</mark>

_<mark>�→</mark>_ <mark>:</mark> <mark>OraclePrices*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

56 <mark>func</mark> <mark>update_position(</mark>

<mark>range_check_ptr,</mark> <mark>position</mark> <mark>:</mark> <mark>Position*,</mark> <mark>request_public_key,</mark>

_<mark>�→</mark>_ <mark>collateral_delta,</mark>
<mark>synthetic_asset_id,</mark> <mark>synthetic_delta,</mark> <mark>global_funding_indices</mark>

_<mark>�→</mark>_ <mark>:</mark> <mark>FundingIndicesInfo*,</mark>
<mark>oracle_prices</mark> <mark>:</mark> <mark>OraclePrices*,</mark> <mark>general_config</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>GeneralConfig*)</mark> <mark>-></mark> <mark>(</mark>

60 <mark>range_check_ptr,</mark> <mark>updated_position</mark> <mark>:</mark> <mark>Position*,</mark>

_<mark>�→</mark>_ <mark>funded_position</mark> <mark>:</mark> <mark>Position*,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

150 <mark>func</mark> <mark>update_position_in_dict(</mark>

<mark>range_check_ptr,</mark> <mark>positions_dict</mark> <mark>:</mark> <mark>DictAccess*,</mark> <mark>position_id,</mark>

_<mark>�→</mark>_ <mark>request_public_key,</mark>
<mark>collateral_delta,</mark> <mark>synthetic_asset_id,</mark> <mark>synthetic_delta,</mark>
<mark>global_funding_indices</mark> <mark>:</mark> <mark>FundingIndicesInfo*,</mark> <mark>oracle_prices</mark>

_<mark>�→</mark>_ <mark>:</mark> <mark>OraclePrices*,</mark>
<mark>general_config</mark> <mark>:</mark> <mark>GeneralConfig*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>positions_dict</mark> <mark>:</mark> <mark>DictAccess*,</mark>

_<mark>�→</mark>_ <mark>funded_position</mark> <mark>:</mark> <mark>Position*,</mark>
<mark>updated_position</mark> <mark>:</mark> <mark>Position*,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


48


**CVF-84** **INFO**


    - **Category** Suboptimal    - **Source** update_position.cairo


**Description** The regular search function makes a number of range checks to find an


element. In order to check if the element is present in an N-element array, at most N


constraints is needed even for an unsorted array.


**Client** **Comment** _Will_ _be_ _added_ _to_ _a_ _future_ _version_ _of_ _cairo._ _We_ _will_ _then_ _update_ _the_


_perpetual_ _code_ _to_ _use_ _that_ _version._


~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>let</mark> <mark>(_,</mark> <mark>success)</mark> <mark>=</mark> <mark>search_sorted{range_check_ptr=range_check_ptr}(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

35 <mark>let</mark> <mark>(_,</mark> <mark>success)</mark> <mark>=</mark> <mark>search_sorted{range_check_ptr=range_check_ptr}(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-85** **FIXED**


    - **Category** Documentation    - **Source** update_position.cairo


**Description** The dict manager functionality is not documented.


~~<mark>�</mark>~~ <mark>�</mark>

160 <mark>%{</mark> <mark>ids.initial_position</mark> <mark>=</mark> <mark>__dict_manager.get_dict(ids.positions_dict</mark>

_<mark>�→</mark>_ <mark>)[ids.position_id]</mark> <mark>%}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-86** **FIXED**


    - **Category** Documentation    - **Source** find_element.cairo


**Description** It might be helpful to know which element out of many is returned in practice:


first, last, medium, etc.


~~<mark>�</mark>~~ <mark>�</mark>

23 <mark>#</mark> <mark>search</mark> **<mark>for</mark>** <mark>it.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


49


**CVF-87** **INFO**


    - **Category** Suboptimal    - **Source** position.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

90 <mark>func</mark> <mark>position_add_collateral(range_check_ptr,</mark> <mark>position</mark> <mark>:</mark> <mark>Position*,</mark>

_<mark>�→</mark>_ <mark>delta,</mark> <mark>public_key)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>position</mark> <mark>:</mark> <mark>Position*,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

114 <mark>func</mark> <mark>position_get_asset_balance(range_check_ptr,</mark> <mark>position</mark> <mark>:</mark> <mark>Position</mark>

_<mark>�→</mark>_ <mark>*,</mark> <mark>asset_id)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> **<mark>balance</mark>** <mark>):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-88** **INFO**


    - **Category** Bad naming    - **Source** hash.cairo


**Recommendation** Consider renaming ”pedersen_ptr” into ”hash_ptr” to make ”hash2”


invocations more convenient.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

17 <mark>func</mark> <mark>position_hash_assets{pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

50 <mark>func</mark> <mark>position_hash{pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(position</mark> <mark>:</mark> <mark>Position</mark>

_<mark>�→</mark>_ <mark>*)</mark> <mark>-></mark> <mark>(position_hash):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

66 <mark>func</mark> <mark>hash_position_updates_inner{pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

106 <mark>func</mark> <mark>hash_position_updates{pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(update_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>DictAccess*,</mark> <mark>n_updates)</mark> <mark>-></mark> <mark>(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


50


**CVF-89** **INFO**


    - **Category** Procedural    - **Source** hash.cairo


**Description** This function implements its own construction of a variable-input-length


hash function based on a fixed-length compression function ‘hash2‘. This is error prone


as all such constructions should be domain-separated to avoid collisions between.


**Recommendation** Consider extracting the data to be hashed to a single array and hash it


using only a predefined set of VIL hash functions from the common library.


**Client** **Comment** _We_ _can_ _not_ _make_ _this_ _change_ _because_ _it_ _will_ _change_ _the_ _hashes_ _in_ _the_


_position_ _tree._


~~<mark>�</mark>~~ <mark>�</mark>

50 <mark>func</mark> <mark>position_hash{pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(position</mark> <mark>:</mark> <mark>Position</mark>

_<mark>�→</mark>_ <mark>*)</mark> <mark>-></mark> <mark>(position_hash):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-90** **FIXED**


    - **Category** Readability    - **Source** hash.cairo


**Description** This should be replaced with and ”alloc()” call.


~~<mark>�</mark>~~ <mark>�</mark>

109 <mark>%{</mark> <mark>ids.hashed_updates_ptr</mark> <mark>=</mark> <mark>segments.add()</mark> <mark>%}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


51


**CVF-91** **INFO**


    - **Category** Readability    - **Source** funding.cairo


**Recommendation** Consider using implicit arguments to improve readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

28 <mark>func</mark> <mark>apply_funding_inner(</mark>

<mark>range_check_ptr,</mark> <mark>assets_before</mark> <mark>:</mark> <mark>PositionAsset*,</mark> <mark>n_assets,</mark>

30 <mark>global_funding_indices</mark> <mark>:</mark> <mark>FundingIndicesInfo*,</mark>

_<mark>�→</mark>_ <mark>current_collateral_fxp,</mark>
<mark>assets_after</mark> <mark>:</mark> <mark>PositionAsset*)</mark> <mark>-></mark> <mark>(range_check_ptr,</mark>

_<mark>�→</mark>_ <mark>collateral_fxp):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

76 <mark>func</mark> <mark>position_apply_funding(</mark>

<mark>range_check_ptr,</mark> <mark>position</mark> <mark>:</mark> <mark>Position*,</mark>

_<mark>�→</mark>_ <mark>global_funding_indices</mark> <mark>:</mark> <mark>FundingIndicesInfo*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>position</mark> <mark>:</mark> <mark>Position*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-92** **FIXED**


    - **Category** Readability    - **Source** funding.cairo


**Recommendation** Consider using a high-level ”if” statement to improve readability.


~~<mark>�</mark>~~ <mark>�</mark>

32 <mark>jmp</mark> <mark>body</mark> **<mark>if</mark>** <mark>n_assets</mark> <mark>!=</mark> <mark>0</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

37 <mark>body:</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-93** **INFO**


    - **Category** Unclear behavior    - **Source** funding.cairo


**Description** Current timestamp is not taken into account, is it OK?


**Client** **Comment** _Yes,_ _the_ _funding_timestamp_ _field_ _is_ _used_ _in_ _order_ _to_ _not_ _keep_ _the_ _entire_


_funding_ _indices_ _array_ _in_ _the_ _position_ _(The_ _place_ _we_ _need_ _this_ _optimization_ _is_ _where_ _we_


_serialize_ _the_ _position_ _changes)._


~~<mark>�</mark>~~ <mark>�</mark>

115 <mark>funding_timestamp=global_funding_indices.funding_timestamp)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


52


**CVF-94** **INFO**


   - **Category** Readability    - **Source**


validate_state_transition.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

19 <mark>func</mark> <mark>check_valid_transition(</mark>

20 <mark>range_check_ptr,</mark> <mark>updated_position</mark> <mark>:</mark> <mark>Position*,</mark>

_<mark>�→</mark>_ <mark>initial_position</mark> <mark>:</mark> <mark>Position*,</mark>
<mark>oracle_prices</mark> <mark>:</mark> <mark>OraclePrices*,</mark> <mark>general_config</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>GeneralConfig*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-95** **INFO**


   - **Category** Readability    - **Source** status.cairo


**Recommendation** Consider using implicit arguments for readability


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions_


~~<mark>�</mark>~~ <mark>�</mark>

16 <mark>func</mark> <mark>position_get_status_inner(</mark>

<mark>range_check_ptr,</mark> <mark>assets</mark> <mark>:</mark> <mark>PositionAsset*,</mark> <mark>n_assets,</mark>

_<mark>�→</mark>_ <mark>oracle_prices</mark> <mark>:</mark> <mark>OraclePrices*,</mark>
<mark>general_config</mark> <mark>:</mark> <mark>GeneralConfig*,</mark> <mark>total_value_rep,</mark>

_<mark>�→</mark>_ <mark>total_risk_rep)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>total_value_rep,</mark> <mark>total_risk_rep):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

80 <mark>func</mark> <mark>position_get_status(</mark>

<mark>range_check_ptr,</mark> <mark>position</mark> <mark>:</mark> <mark>Position*,</mark> <mark>oracle_prices</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>OraclePrices*,</mark>
<mark>general_config</mark> <mark>:</mark> <mark>GeneralConfig*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>total_value_rep,</mark> <mark>total_risk_rep,</mark>

_<mark>�→</mark>_ <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


53


**CVF-96** **FIXED**


    - **Category** Readability    - **Source** status.cairo


**Recommendation** Consider using a high-level ”if” statement for readability.


~~<mark>�</mark>~~ <mark>�</mark>

20 <mark>jmp</mark> <mark>body</mark> **<mark>if</mark>** <mark>n_assets</mark> <mark>!=</mark> <mark>0</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>body:</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-97** **INFO**


    - **Category** Unclear behavior    - **Source** status.cairo


**Description** What if this will happen for a position due to funding payments? Will this


position be locked?


**Client** **Comment** _Yes._ _Firstly,_ _applying_ _funding_ _to_ _a_ _position_ _doesn’t_ _change_ _it_ _in_ _any_ _way._


_We_ _should’ve_ _changed_ _every_ _position_ _during_ _the_ _funding_ _tick_ _but_ _because_ _it_ _is_ _inefficient_


_we_ _have_ _this_ _caching_ _mechanic._ _Secondly,_ _Because_ _we_ _don’t_ _expect_ _a_ _position_ _to_ _have_


_out_ _of_ _bounds_ _TV/TR,_ _we_ _give_ _ourselves_ _the_ _freedom_ _to_ _define_ _such_ _position_ _as_ _”frozen”_


_(meaning_ _that_ _it_ _can’t_ _be_ _changed_ _in_ _any_ _way)_


~~<mark>�</mark>~~ <mark>�</mark>

98 **<mark>if</mark>** <mark>res</mark> <mark>==</mark> <mark>0:</mark>

**<mark>return</mark>** <mark>(</mark>

100 <mark>range_check_ptr=range_check_ptr,</mark>
<mark>total_value_rep=0,</mark>
<mark>total_risk_rep=0,</mark>
<mark>return_code=PerpetualErrorCode.OUT_OF_RANGE_TOTAL_VALUE)</mark>
<mark>end</mark>

~~<mark>�</mark>~~ <mark>�</mark>


54


**CVF-98** **INFO**


    - **Category** Suboptimal    - **Source** status.cairo


**Description** The value ”TR_UPPER_BOUND” is 2^128, so the ”is_nn” function could be


used instead of ”is_le”.


**Client** **Comment** _While_ _I_ _agree_ _this_ _isn’t_ _optimal,_ _this_ _is_ _way_ _more_ _readable_ _and_ _maintainable_


_(for_ _the_ _day_ _we_ _change_ _TR_UPPER_BOUND)_


~~<mark>�</mark>~~ <mark>�</mark>

107 <mark>let</mark> <mark>(res)</mark> <mark>=</mark> <mark>is_le{range_check_ptr=range_check_ptr}(total_risk_rep,</mark>

_<mark>�→</mark>_ <mark>TR_UPPER_BOUND_REP</mark> <mark>-</mark> <mark>1)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-99** **INFO**


    - **Category** Unclear behavior    - **Source** serialize_change.cairo


**Recommendation** Consider checking this assumption via a static assert.


**Client** **Comment** _There’s_ _no_ _easy_ _way_ _doing_ _this_ _currently._


~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>#</mark> <mark>ASSET_ID_UPPER_BOUND</mark> <mark>*</mark> <mark>(BALANCE_UPPER_BOUND</mark> <mark>-</mark>
_<mark>�→</mark>_ <mark>BALANCE_LOWER_BOUND)</mark> <mark><</mark> <mark>PRIME.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-100** **INFO**


    - **Category** Readability    - **Source** serialize_change.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions_


~~<mark>�</mark>~~ <mark>�</mark>

31 <mark>func</mark> <mark>serialize_position_change_inner(</mark>

<mark>range_check_ptr,</mark> <mark>output_ptr</mark> <mark>:</mark> <mark>felt*,</mark> <mark>n_prev_position_assets,</mark>
<mark>prev_position_assets</mark> <mark>:</mark> <mark>PositionAsset*,</mark> <mark>n_new_position_assets</mark>

_<mark>�→</mark>_ <mark>,</mark>
<mark>new_position_assets</mark> <mark>:</mark> <mark>PositionAsset*)</mark> <mark>-></mark> <mark>(range_check_ptr,</mark>

_<mark>�→</mark>_ <mark>output_ptr</mark> <mark>:</mark> <mark>felt*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

91 <mark>func</mark> <mark>serialize_position_change(range_check_ptr,</mark> <mark>output_ptr</mark> <mark>:</mark> <mark>felt*,</mark>

_<mark>�→</mark>_ <mark>dict_access</mark> <mark>:</mark> <mark>DictAccess*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>output_ptr</mark> <mark>:</mark> <mark>felt*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


55


**CVF-101** **INFO**


   - **Category** Suboptimal    - **Source** serialize_change.cairo


**Description** These two code chunks basically do the same. Consider refactoring the code


to avoid duplication.


**Client** **Comment** _This_ _is_ _over_ _complication._ _There_ _is_ _no_ _need_ _to_ _create_ _another_ _function_


_for_ _this._


~~<mark>�</mark>~~ <mark>�</mark>

45 **<mark>with</mark>** <mark>output_ptr:</mark>

<mark>serialize_asset(asset_id=new_asset_id,</mark> **<mark>balance</mark>** <mark>=</mark>

_<mark>�→</mark>_ <mark>new_position_assets.</mark> **<mark>balance</mark>** <mark>)</mark>
<mark>end</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

77 **<mark>with</mark>** <mark>output_ptr:</mark>

<mark>serialize_asset(asset_id=new_position_assets.asset_id,</mark> **<mark>balance</mark>** <mark>=</mark>

_<mark>�→</mark>_ <mark>new_position_assets.</mark> **<mark>balance</mark>** <mark>)</mark>
<mark>end</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-102** **INFO**


   - **Category** Readability    - **Source**


check_smaller_holdings.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>func</mark> <mark>check_smaller_in_synthetic_holdings_inner(</mark>

<mark>range_check_ptr,</mark> <mark>n_updated_position_assets,</mark>

_<mark>�→</mark>_ <mark>updated_position_assets</mark> <mark>:</mark> <mark>PositionAsset*,</mark>

10 <mark>n_initial_position_assets,</mark> <mark>initial_position_assets</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>PositionAsset*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

79 <mark>func</mark> <mark>check_smaller_in_synthetic_holdings(</mark>

80 <mark>range_check_ptr,</mark> <mark>updated_position</mark> <mark>:</mark> <mark>Position*,</mark>

_<mark>�→</mark>_ <mark>initial_position</mark> <mark>:</mark> <mark>Position*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


56


**CVF-103** **FIXED**


    - **Category** Documentation    - **Source**


check_smaller_holdings.cairo


**Description** The check passes when one position is zero and the other is not. Strictly


speaking, in this case the position signs are different.


**Recommendation** Consider rephrasing like: Check that updated_balance and initial_bal

ance have the same sign or one of the balances is zero.


~~<mark>�</mark>~~ <mark>�</mark>

43 <mark>#</mark> <mark>Check</mark> <mark>that</mark> <mark>updated_balance</mark> <mark>and</mark> <mark>initial_balance</mark> <mark>have</mark> <mark>the</mark> <mark>same</mark> <mark>sign.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-104** **INFO**


    - **Category** Readability    - **Source** add_asset.cairo


**Recommendation** Consider using implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

13 <mark>func</mark> <mark>get_old_asset(</mark>

<mark>range_check_ptr,</mark> <mark>asset_ptr</mark> <mark>:</mark> <mark>PositionAsset*,</mark> <mark>asset_found,</mark>
<mark>global_funding_indices</mark> <mark>:</mark> <mark>FundingIndicesInfo*,</mark> <mark>asset_id)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> **<mark>balance</mark>** <mark>,</mark> <mark>funding_index,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

51 <mark>func</mark> <mark>add_asset_inner(</mark>

<mark>range_check_ptr,</mark> <mark>n_assets,</mark> <mark>assets_ptr</mark> <mark>:</mark> <mark>PositionAsset*,</mark>

_<mark>�→</mark>_ <mark>res_ptr</mark> <mark>:</mark> <mark>PositionAsset*,</mark>
<mark>global_funding_indices</mark> <mark>:</mark> <mark>FundingIndicesInfo*,</mark> <mark>asset_id,</mark>

_<mark>�→</mark>_ <mark>delta)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>end_ptr</mark> <mark>:</mark> <mark>PositionAsset*,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

122 <mark>func</mark> <mark>position_add_asset(</mark>

<mark>range_check_ptr,</mark> <mark>position</mark> <mark>:</mark> <mark>Position*,</mark>

_<mark>�→</mark>_ <mark>global_funding_indices</mark> <mark>:</mark> <mark>FundingIndicesInfo*,</mark>
<mark>asset_id,</mark> <mark>delta,</mark> <mark>public_key)</mark> <mark>-></mark> <mark>(range_check_ptr,</mark> <mark>position</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>Position*,</mark> <mark>return_code):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


57


**CVF-105** **FIXED**


    - **Category** Suboptimal    - **Source** add_asset.cairo


**Description** It seems that there could be at most one asset with given ”asset_id” in the


array. If so, performing the second search just to find the right_start_ptr is redundant.


Simply assign right_start_ptr = left_end_ptr + PositionAsset.SIZE in case the left_start_ptr


points to the position whose asset is ”asset_id”, and assign right_start_ptr = left_end_ptr


otherwise.


~~<mark>�</mark>~~ <mark>�</mark>

61 <mark>let</mark> <mark>(right_start_ptr</mark> <mark>:</mark> <mark>PositionAsset*)</mark> <mark>=</mark> <mark>search_sorted_lower{</mark>

_<mark>�→</mark>_ <mark>range_check_ptr=range_check_ptr}(</mark>
<mark>array_ptr=assets_ptr,</mark> <mark>elm_size=PositionAsset.SIZE,</mark> <mark>n_elms=</mark>

_<mark>�→</mark>_ <mark>n_assets,</mark> <mark>key=asset_id</mark> <mark>+</mark> <mark>1)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-106** **FIXED**


    - **Category** Unclear behavior    - **Source** add_asset.cairo


**Description** Is this equivalent to an ”alloc” call?


~~<mark>�</mark>~~ <mark>�</mark>

133 <mark>local</mark> <mark>res_assets_ptr</mark> <mark>:</mark> <mark>PositionAsset*</mark>
<mark>%{</mark> <mark>ids.res_assets_ptr</mark> <mark>=</mark> <mark>segments.add()</mark> <mark>%}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


58


**CVF-107** **INFO**


   - **Category** Readability    - **Source** data_availability.cairo


**Description** These functions should use implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

17 <mark>func</mark> <mark>output_changed_positions(</mark>

<mark>range_check_ptr,</mark> <mark>output_ptr</mark> <mark>:</mark> <mark>felt*,</mark> <mark>squashed_dict</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>DictAccess*,</mark> <mark>n_entries)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>output_ptr</mark> <mark>:</mark> <mark>felt*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

35 <mark>func</mark> <mark>output_availability_data(</mark>

<mark>range_check_ptr,</mark> <mark>output_ptr</mark> <mark>:</mark> <mark>felt*,</mark> <mark>squashed_state</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>SquashedCarriedState*,</mark>
<mark>perpetual_outputs_start</mark> <mark>:</mark> <mark>PerpetualOutputs*,</mark>

_<mark>�→</mark>_ <mark>perpetual_outputs_end</mark> <mark>:</mark> <mark>PerpetualOutputs*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>output_ptr</mark> <mark>:</mark> <mark>felt*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-108** **INFO**


   - **Category** Unclear behavior    - **Source** signature.cairo


**Description** Is it possible to derive the public key from a message and a signature? If so,


then public key could be make a result rather than an argument of this function.


**Client** **Comment** _We_ _don’t_ _have_ _a_ _usecase_ _where_ _we_ _don’t_ _have_ _the_ _public_ _key,_ _therefore_


_it_ _is_ _easier_ _to_ _do_ _it_ _this_ _way._


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>message,</mark> <mark>public_key,</mark> <mark>signature_r,</mark> <mark>signature_s):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-109** **INFO**


   - **Category** Unclear behavior    - **Source** signature.cairo


**Description** Why there is no ”v” (sign) value?


**Client** **Comment** _We_ _use_ _the_ _curve_ _point_ _as_ _a_ _public_ _key,_ _therefore_ _we_ _dont_ _need_ _a_ _sign_


_value._


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>message,</mark> <mark>public_key,</mark> <mark>signature_r,</mark> <mark>signature_s):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


59


**CVF-110** **INFO**


   - **Category** Suboptimal    - **Source** serialize.cairo


**Description** When serializing structures, this functions is often called several times.


Consider implementing efficient version of this functions that serialize several words


at once, i.e. 2, 3, 4, etc. This would make serialization more efficient.


**Client** **Comment** _We_ _prefer_ _readability_ _over_ _performance_ _in_ _this_ _case._ _Further_ _more,_ _we_


_plan_ _to_ _support_ _function_ _inlining_ _in_ _the_ _future_ _and_ _then_ _this_ _code_ _will_ _be_ _more_ _efficient_ _than_


_a_ _function_ _that_ _serializes_ _several_ _words._


~~<mark>�</mark>~~ <mark>�</mark>

2 <mark>func</mark> <mark>serialize_word{output_ptr</mark> <mark>:</mark> <mark>felt*}(word):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-111** **INFO**


   - **Category** Unclear behavior    - **Source** oracle_price.cairo


**Description** The ”%[...%]” syntax is not documented. It is unclear what does it mean.


**Client** **Comment** _This_ _syntax_ _is_ _deprecated_ _in_ _newer_ _Cairo_ _versions._ _What_ _it_ _basically_


_means_ _is_ _that_ _the_ _compiler_ _interprets_ _the_ _code_ _inside_ _the_ _%[...%]_ _as_ _a_ _python_ _command_


_that_ _is_ _expected_ _to_ _return_ _an_ _integer_ _and_ _the_ _compiler_ _changes_ _the_ _code_ _as_ _if_ _that_ _integer_


_was_ _written_ _there._


~~<mark>�</mark>~~ <mark>�</mark>

48 <mark>const</mark> <mark>TIMESTAMP_BOUND</mark> <mark>=</mark> <mark>%[2**32%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>


60


**CVF-112** **INFO**


    - **Category** Readability    - **Source** oracle_price.cairo


**Description** These functions should use implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

57 <mark>func</mark> <mark>check_price_signature(</mark>

<mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*,</mark> <mark>hash_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>HashBuiltin*,</mark>
<mark>time_bounds</mark> <mark>:</mark> <mark>TimeBounds*,</mark> <mark>asset_info</mark> <mark>:</mark> <mark>SyntheticAssetInfo*,</mark>

_<mark>�→</mark>_ <mark>median_price,</mark>

60 <mark>collateral_resolution,</mark> **<mark>sig</mark>** <mark>:</mark> <mark>SignedOraclePrice*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*,</mark> <mark>hash_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>HashBuiltin*,</mark> <mark>is_le,</mark> <mark>is_ge):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

144 <mark>func</mark> <mark>check_oracle_price_inner(</mark>

<mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*,</mark> <mark>hash_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>HashBuiltin*,</mark>
<mark>time_bounds</mark> <mark>:</mark> <mark>TimeBounds*,</mark> <mark>asset_info</mark> <mark>:</mark> <mark>SyntheticAssetInfo*,</mark>

_<mark>�→</mark>_ <mark>median_price,</mark>
<mark>collateral_resolution,</mark> **<mark>sig</mark>** <mark>:</mark> <mark>SignedOraclePrice*,</mark> <mark>n_sigs,</mark>

_<mark>�→</mark>_ <mark>last_signer,</mark> <mark>n_le,</mark> <mark>n_ge)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*,</mark> <mark>hash_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>HashBuiltin*,</mark> <mark>n_le,</mark> <mark>n_ge):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

192 <mark>func</mark> <mark>check_oracle_price(</mark>

<mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*,</mark> <mark>hash_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>HashBuiltin*,</mark>
<mark>time_bounds</mark> <mark>:</mark> <mark>TimeBounds*,</mark> <mark>asset_oracle_price</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>AssetOraclePrice*,</mark>
<mark>asset_info</mark> <mark>:</mark> <mark>SyntheticAssetInfo*,</mark> <mark>collateral_info</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>CollateralAssetInfo*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*,</mark> <mark>hash_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>HashBuiltin*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

231 <mark>func</mark> <mark>check_oracle_prices_inner(</mark>

<mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*,</mark> <mark>hash_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>HashBuiltin*,</mark> <mark>n_oracle_prices,</mark>
<mark>asset_oracle_prices</mark> <mark>:</mark> <mark>AssetOraclePrice*,</mark>

_<mark>�→</mark>_ <mark>n_synthetic_assets_info,</mark>
<mark>synthetic_assets_info</mark> <mark>:</mark> <mark>SyntheticAssetInfo*,</mark> <mark>time_bounds</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>TimeBounds*,</mark>
<mark>general_config</mark> <mark>:</mark> <mark>GeneralConfig*)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*,</mark> <mark>hash_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>HashBuiltin*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


(286)


61


**CVF-113** **FIXED**


    - **Category** Documentation    - **Source** oracle_price.cairo


**Description** This assumes that the denominator is even.


**Recommendation** Consider explaining why this is true.


~~<mark>�</mark>~~ <mark>�</mark>

118 <mark>#</mark> <mark>Add</mark> <mark>denominator/2</mark> <mark>to</mark> <mark>round.</mark>
<mark>let</mark> <mark>(internal_price,</mark> <mark>_)</mark> <mark>=</mark> <mark>unsigned_div_rem{range_check_ptr=</mark>

_<mark>�→</mark>_ <mark>range_check_ptr}(</mark>

120 <mark>numerator</mark> <mark>+</mark> <mark>denominator</mark> <mark>/</mark> <mark>2,</mark> <mark>denominator)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-114** **INFO**


    - **Category** Suboptimal    - **Source** oracle_price.cairo


**Description** One of ‘is_le‘ and ‘is_ge‘ is redundant. Just return ‘median_comparison‘


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions_


~~<mark>�</mark>~~ <mark>�</mark>

131 <mark>is_le=1,</mark>
<mark>is_ge=1)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

140 <mark>is_le=1</mark> <mark>-</mark> <mark>is_ge,</mark>
<mark>is_ge=is_ge)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-115** **FIXED**


    - **Category** Documentation    - **Source** oracle_price.cairo


**Description** It is unclear what ‘valid‘ means. The code implies that the asset ids of oracle


prices are the subset of synthetic asset ids.


~~<mark>�</mark>~~ <mark>�</mark>

284 <mark>#</mark> <mark>Checks</mark> <mark>that</mark> <mark>a</mark> <mark>list</mark> <mark>of</mark> <mark>AssetOraclePrice</mark> <mark>instances</mark> <mark>are</mark> <mark>valid</mark> **<mark>with</mark>**

_<mark>�→</mark>_ <mark>respect</mark> <mark>to</mark> <mark>a</mark> <mark>GeneralConfig</mark> <mark>and</mark> <mark>a</mark>

~~<mark>�</mark>~~ <mark>�</mark>


62


**CVF-116** **FIXED**


   - **Category** Readability    - **Source** objects.cairo


**Description** There seems to be ‘get_label_location‘ function for the same purpose


~~<mark>�</mark>~~ <mark>�</mark>

25 <mark>get_fp_and_pc()</mark>
<mark>let</mark> <mark>__pc__</mark> <mark>=</mark> <mark>[fp</mark> <mark>+</mark> <mark>1]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

28 <mark>ret_pc_label:</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

33 <mark>callback=funding_index_serialize</mark> <mark>+</mark> <mark>__pc__</mark> <mark>-</mark> <mark>ret_pc_label)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-117** **INFO**


   - **Category** Readability    - **Source** objects.cairo


**Description** This looks like a hack. Why not accessing the necessary information by ‘data‘


input?


**Client** **Comment** _This_ _trick_ _reduces_ _the_ _amount_ _of_ _steps_ _we_ _have_ _in_ _the_ _function._ _Instead_


_of_ _creating_ _a_ _new_ _OraclePrices_ _object,_ _we_ _get_ _it_ _from_ _the_ _arguments_ _of_ _the_ _function_ _as_


_explained_ _in_ _new_ _added_ _comment._


~~<mark>�</mark>~~ <mark>�</mark>

54 **<mark>return</mark>** <mark>(oracle_prices=cast(fp_val</mark> <mark>-</mark> <mark>2</mark> <mark>-</mark> <mark>OraclePrices.SIZE,</mark>

_<mark>�→</mark>_ <mark>OraclePrices*))</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-118** **INFO**


   - **Category** Documentation    - **Source** perpetual_error_code.cairo


**Description** Namespaces are not described in the documentation.


**Client** **Comment** _We_ _are_ _working_ _on_ _documenting_ _the_ _namespace_ _feature._


~~<mark>�</mark>~~ <mark>�</mark>

4 <mark>namespace</mark> <mark>PerpetualErrorCode:</mark>

~~<mark>�</mark>~~ <mark>�</mark>


63


**CVF-119** **INFO**


   - **Category** Documentation    - **Source** perpetual_error_code.cairo


**Description** This trick is not described in the documentation.


**Client** **Comment** _There’s_ _no_ _trick_ _here._ _The_ _only_ _thing_ _this_ _does_ _is_ _that_ _if_ _the_ _program_


_failed_ _the_ _error_ _code_ _that_ _made_ _it_ _fail_ _will_ _appear_ _in_ _a_ _hint_ _variable._ _This_ _is_ _for_ _internal_ _use_


_in_ _our_ _tests_ _to_ _know_ _the_ _failure_ _reason._


~~<mark>�</mark>~~ <mark>�</mark>

38 <mark>#</mark> **<mark>If</mark>** <mark>not,</mark> <mark>the</mark> **<mark>function</mark>** <mark>will</mark> <mark>put</mark> <mark>the</mark> <mark>error</mark> <mark>code</mark> **<mark>in</mark>** <mark>a</mark> <mark>hint</mark> <mark>variable</mark>

_<mark>�→</mark>_ <mark>before</mark> <mark>exiting.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-120** **INFO**


   - **Category** Bad naming    - **Source** cairo_builtins.cairo


**Description** The structure does not contain the signature itself nor the result of its verifi

cation. Perhaps it should be named differently.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>#</mark> <mark>A</mark> <mark>representation</mark> <mark>of</mark> <mark>a</mark> <mark>SignatureBuiltin</mark> **<mark>struct</mark>** <mark>,</mark> <mark>specifying</mark> <mark>the</mark>

_<mark>�→</mark>_ <mark>signature</mark> <mark>builtin</mark> **<mark>memory</mark>** <mark>structure.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-121** **INFO**


   - **Category** Documentation    - **Source** cairo_builtins.cairo


**Description** This builtin is not documented.


**Client** **Comment** _This_ _builtin_ _does_ _not_ _exist_ _in_ _the_ _current_ _version_ _of_ _Cairo._


~~<mark>�</mark>~~ <mark>�</mark>

16 **<mark>struct</mark>** <mark>CheckpointsBuiltin:</mark>

~~<mark>�</mark>~~ <mark>�</mark>


64


**CVF-122** **INFO**


   - **Category** Documentation    - **Source** cairo_builtins.cairo


**Description** It is unclear what ‘required‘ is.


**Client** **Comment** _This_ _builtin_ _does_ _not_ _exist_ _in_ _the_ _current_ _version_ _of_ _Cairo._


~~<mark>�</mark>~~ <mark>�</mark>

17 <mark>member</mark> <mark>required_pc</mark> <mark>:</mark> <mark>felt</mark>
<mark>member</mark> <mark>required_fp</mark> <mark>:</mark> <mark>felt</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-123** **FIXED**


   - **Category** Documentation    - **Source** hash_state.cairo


**Description** Semantics of the output value is unclear


~~<mark>�</mark>~~ <mark>�</mark>

16 <mark>func</mark> <mark>hash_init()</mark> <mark>-></mark> <mark>(hash_state_ptr</mark> <mark>:</mark> <mark>HashState*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

73 <mark>func</mark> <mark>hash_update{hash_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

87 <mark>func</mark> <mark>hash_update_single{hash_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(hash_state_ptr</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>HashState*,</mark> <mark>item)</mark> <mark>-></mark> <mark>(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-124** **INFO**


   - **Category** Documentation    - **Source** hash_state.cairo


**Description** There is no link for it


**Client** **Comment** _hash_update_ _is_ _in_ _the_ _same_ _file,_ _I_ _don’t_ _see_ _a_ _reason_ _to_ _include_ _a_ _link._


~~<mark>�</mark>~~ <mark>�</mark>

25 <mark>#</mark> <mark>A</mark> <mark>helper</mark> **<mark>function</mark>** **<mark>for</mark>** <mark>'hash_update',</mark> <mark>see</mark> <mark>its</mark> <mark>documentation.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


65


**CVF-125** **FIXED**


   - **Category** Documentation    - **Source** hash_state.cairo


**Description** This comment is confusing. The function actually computes H(...


H(H(hash,data[0]),data[1]),..),data[n-1])


~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>#</mark> <mark>Computes</mark> <mark>the</mark> <mark>hash</mark> <mark>of</mark> <mark>an</mark> <mark>array</mark> <mark>of</mark> <mark>items,</mark> <mark>not</mark> <mark>including</mark> <mark>its</mark> **<mark>length</mark>** <mark>.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-126** **INFO**


   - **Category** Bad naming    - **Source** hash_state.cairo


**Description** Variable names are confusing. Consider using ‘input_state‘ and ‘output_state‘


**Client** **Comment** _See_ _CVF-153._


~~<mark>�</mark>~~ <mark>�</mark>

28 <mark>data_ptr</mark> <mark>:</mark> <mark>felt*,</mark> <mark>data_length</mark> <mark>:</mark> <mark>felt,</mark> <mark>hash</mark> <mark>:</mark> <mark>felt)</mark> <mark>-></mark> <mark>(hash</mark> <mark>:</mark> <mark>felt):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-127** **INFO**


   - **Category** Readability    - **Source** hash_state.cairo


**Description** Such code practice is highly discouraged


**Recommendation** Consider using different names


**Client** **Comment** _See_ _CVF-153._


~~<mark>�</mark>~~ <mark>�</mark>

30 **<mark>return</mark>** <mark>(hash=hash)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


66


**CVF-128** **INFO**


   - **Category** Suboptimal    - **Source** hash_state.cairo


**Description** This variable is redundant as it is used only once.


**Client** **Comment** _We_ _use_ _a_ _variable_ _to_ _avoid_ _computing_ _data_last_ptr_ _in_ _each_ _iteration._


_The_ _code_ _is_ _more_ _efficient_ _that_ _way._ _Added_ _a_ _comment._


~~<mark>�</mark>~~ <mark>�</mark>

34 <mark>local</mark> <mark>data_last_ptr</mark> <mark>:</mark> <mark>felt*</mark> <mark>=</mark> <mark>data_ptr</mark> <mark>+</mark> <mark>data_length</mark> <mark>-</mark> <mark>1</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-129** **INFO**


   - **Category** Suboptimal    - **Source** hash_state.cairo


**Description** The only loop variable needed is the current data index. All other variables


could be easily derived from this value.


**Client** **Comment** _This_ _doesn’t_ _make_ _the_ _code_ _more_ _optimal,_ _see_ _CVF-119._


~~<mark>�</mark>~~ <mark>�</mark>

35 **<mark>struct</mark>** <mark>LoopLocals:</mark>

<mark>member</mark> <mark>data_ptr</mark> <mark>:</mark> <mark>felt*</mark>
<mark>member</mark> <mark>hash_ptr</mark> <mark>:</mark> <mark>HashBuiltin*</mark>
<mark>member</mark> <mark>cur_hash</mark> <mark>:</mark> <mark>felt</mark>
<mark>end</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-130** **INFO**


   - **Category** Suboptimal    - **Source** hash_state.cairo


**Description** These two assertions can be merged and thus make the variable ‘cur_hash‘


needless.


**Client** **Comment** _This_ _doesn’t_ _make_ _the_ _code_ _more_ _optimal,_ _see_ _CVF-119._


~~<mark>�</mark>~~ <mark>�</mark>

53 <mark>prev_locals.hash_ptr.x</mark> <mark>=</mark> <mark>prev_locals.cur_hash</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

60 <mark>next_locals.cur_hash</mark> <mark>=</mark> <mark>prev_locals.hash_ptr.result;</mark> <mark>ap++</mark>

~~<mark>�</mark>~~ <mark>�</mark>


67


**CVF-131** **INFO**


   - **Category** Suboptimal    - **Source** hash_chain.cairo


**Description** This structure could be simplified. Actually, the only loop variable required


is the current data index (starting from ”data_length   - 1” and decreasing till zero). All


other variables could be easily derived from this only variable: loop_data_ptr = data_ptr


+ data_index + 1 loop_hash_ptr = hash_ptr + data_index  - HashBuiltin.SIZE cur_hash =


hash_ptr + cast(data_index   - HashBuiltin.SIZE + HashBuiltin.SIZE, HashBuiltin*).result In


such approach the very first iteration should be treated differently, as it uses the last data


element instead of the previous hash result.


**Client** **Comment** _This_ _doesn’t_ _make_ _the_ _code_ _more_ _optimal,_ _see_ _CVF-119._


~~<mark>�</mark>~~ <mark>�</mark>

9 **<mark>struct</mark>** <mark>LoopLocals:</mark>

10 <mark>member</mark> <mark>data_ptr</mark> <mark>:</mark> <mark>felt*</mark>
<mark>member</mark> <mark>hash_ptr</mark> <mark>:</mark> <mark>HashBuiltin*</mark>
<mark>member</mark> <mark>cur_hash</mark> <mark>:</mark> <mark>felt</mark>
<mark>end</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-132** **FIXED**


   - **Category** Bad naming    - **Source** hash_chain.cairo


**Description** Should be ‘data_length_ptr‘


~~<mark>�</mark>~~ <mark>�</mark>

15 <mark>let</mark> <mark>data_length</mark> <mark>=</mark> <mark>ap</mark>

~~<mark>�</mark>~~ <mark>�</mark>


68


**CVF-133** **INFO**


   - **Category** Readability    - **Source** hash_chain.cairo


**Description** For readability it is better to allocate a single struct per loop that contains all


variables for given iteration, and increase ap just once by its size.


**Client** **Comment** _This_ _code_ _is_ _deprecated_ _and_ _hash_state_ _should_ _be_ _used_ _instead._ _We’ve_


_kept_ _it_ _because_ _there_ _are_ _other_ _places_ _that_ _still_ _use_ _it_ _and_ _didn’t_ _got_ _migrated_ _to_ _hash_state_


_yet_ _(This_ _should_ _be_ _a_ _task_ _for_ _Lior’s_ _team)._


~~<mark>�</mark>~~ <mark>�</mark>

30 <mark>[new_data]</mark> <mark>=</mark> <mark>[new_data_ptr];</mark> <mark>ap++</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

34 <mark>[new_data]</mark> <mark>=</mark> <mark>current_hash.x;</mark> <mark>ap++</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

39 <mark>next_frame.data_ptr</mark> <mark>=</mark> <mark>new_data_ptr;</mark> <mark>ap++</mark>

40 <mark>next_frame.hash_ptr</mark> <mark>=</mark> <mark>curr_frame.hash_ptr</mark> <mark>+</mark> <mark>HashBuiltin.SIZE;</mark> <mark>ap++</mark>
<mark>next_frame.cur_hash</mark> <mark>=</mark> <mark>current_hash.result;</mark> <mark>ap++</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-134** **FIXED**


   - **Category** Documentation    - **Source** general_config_hash.cairo


**Description** Should be ”this asset”.


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>#</mark> <mark>A</mark> <mark>synthetic</mark> <mark>asset</mark> <mark>entry</mark> <mark>contaning</mark> <mark>tis</mark> <mark>asset</mark> <mark>id</mark> <mark>and</mark> <mark>its</mark> <mark>config's</mark> <mark>`␣`</mark>

_<mark>�→</mark>_ <mark>hash.</mark>

```
  ␣␣␣␣␣␣
```

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-135** **FIXED**


   - **Category** Unclear behavior    - **Source** general_config_hash.cairo


**Description** This assert doesn’t guarantee that all the fields were hashed, because some


fields are taken from the structs referred via pointer and some fields are actually not


hashed.


**Recommendation** Consider also asserting the number of fields in the referred structs:


”CollateralAssetInfo” and ”FeePositionInfo”. Also, consider explaining in a comment, why


synthetic assets information is not hashed.


~~<mark>�</mark>~~ <mark>�</mark>

70 <mark>static_assert</mark> <mark>GeneralConfig.SIZE</mark> <mark>==</mark> <mark>8</mark>

~~<mark>�</mark>~~ <mark>�</mark>


69


**CVF-136** **FIXED**


    - **Category** Unclear behavior    - **Source** general_config_hash.cairo


**Description** This code seems to allocate a chunk of memory. Is there a more elegant way


to do this?


~~<mark>�</mark>~~ <mark>�</mark>

101 <mark>%{</mark>

<mark>ids.asset_configs</mark> <mark>=</mark> <mark>asset_configs</mark> <mark>=</mark> <mark>segments.add()</mark>
<mark>segments.finalize(</mark>

<mark>asset_configs.segment_index,</mark>
<mark>ids.general_config_ptr.n_synthetic_assets_info</mark> <mark>*</mark> <mark>ids.</mark>

_<mark>�→</mark>_ <mark>AssetConfigHashEntry.SIZE</mark>
<mark>)</mark>
<mark>%}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


70


**CVF-137** **INFO**


   - **Category** Unclear behavior    - **Source** constants.cairo


**Description** The ”%[...%]” syntax is not documented. It is unclear what does it mean.


**Client** **Comment** _This_ _syntax_ _is_ _deprecated_ _in_ _newer_ _Cairo_ _versions._ _What_ _it_ _basically_


_means_ _is_ _that_ _the_ _compiler_ _interprets_ _the_ _code_ _inside_ _the_ _%[...%]_ _as_ _a_ _python_ _command_


_that_ _is_ _expected_ _to_ _return_ _an_ _integer_ _and_ _the_ _compiler_ _changes_ _the_ _code_ _as_ _if_ _that_ _integer_


_was_ _written_ _there._


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>const</mark> <mark>ASSET_ID_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**120%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

11 <mark>const</mark> <mark>BALANCE_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**63%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

14 <mark>const</mark> <mark>TOTAL_VALUE_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**63%]</mark>
<mark>const</mark> <mark>TOTAL_VALUE_LOWER_BOUND</mark> <mark>=</mark> <mark>-%[2**63%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

17 <mark>const</mark> <mark>TOTAL_RISK_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**64%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

19 <mark>const</mark> <mark>N_ASSETS_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**16%]</mark>

20 <mark>const</mark> <mark>POSITION_MAX_SUPPORTED_N_ASSETS</mark> <mark>=</mark> <mark>%[2**6%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

23 <mark>const</mark> <mark>FXP_32_ONE</mark> <mark>=</mark> <mark>%[2**32%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>const</mark> <mark>EXTERNAL_PRICE_FIXED_POINT_UNIT</mark> <mark>=</mark> <mark>%[10**18%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

28 <mark>const</mark> <mark>ORACLE_PRICE_QUORUM_LOWER_BOUND</mark> <mark>=</mark> <mark>%[1%]</mark>
<mark>const</mark> <mark>ORACLE_PRICE_QUORUM_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**32%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

31 <mark>const</mark> <mark>POSITION_ID_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**64%]</mark>
<mark>const</mark> <mark>ORDER_ID_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**64%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

34 <mark>const</mark> <mark>FUNDING_INDEX_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**63%]</mark>
<mark>const</mark> <mark>FUNDING_INDEX_LOWER_BOUND</mark> <mark>=</mark> <mark>-%[2**63%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

38 <mark>const</mark> <mark>RISK_FACTOR_LOWER_BOUND</mark> <mark>=</mark> <mark>%[1%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

43 <mark>const</mark> <mark>PRICE_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**64%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

45 <mark>const</mark> <mark>EXTERNAL_PRICE_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**120%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>


(47, 52)


71


**CVF-138** **FIXED**


    - **Category** Unclear behavior    - **Source** merkle_multi_update.cairo


**Description** This relies on undocumented compiler behavior that is subject to change.


**Recommendation** Consider refactoring the code to make it more predictable.


~~<mark>�</mark>~~ <mark>�</mark>

145 <mark>#</mark> <mark>Locals</mark> <mark>0</mark> <mark>and</mark> <mark>1</mark> <mark>are</mark> <mark>taken</mark> <mark>by</mark> <mark>non</mark> <mark>deterministic</mark> <mark>jumps.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-139** **FIXED**


    - **Category** Suboptimal    - **Source** merkle_multi_update.cairo


**Description** These variables are used only once and can be eliminated


~~<mark>�</mark>~~ <mark>�</mark>

148 <mark>local_left_index</mark> <mark>=</mark> <mark>index</mark> <mark>*</mark> <mark>2;</mark> <mark>ap++</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

162 <mark>tempvar</mark> <mark>height_minus_1</mark> <mark>=</mark> <mark>height</mark> <mark>-</mark> <mark>1</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-140** **FIXED**


    - **Category** Readability    - **Source** merkle_multi_update.cairo


**Description** In the former case the expressions ”height   - 1” and ”index   - 2” are inlined,


while in the forder case the very same expression are precomputed and accessed by


references.


**Recommendation** Consider using consistent approach in both cases.


~~<mark>�</mark>~~ <mark>�</mark>

156 <mark>merkle_multi_update_inner(</mark>

<mark>height=height</mark> <mark>-</mark> <mark>1,</mark> <mark>prev_root=hash0.x,</mark> <mark>new_root=hash1.x,</mark> <mark>index=</mark>

_<mark>�→</mark>_ <mark>index</mark> <mark>*</mark> <mark>2)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

164 <mark>merkle_multi_update_inner(</mark>

<mark>height=height_minus_1,</mark> <mark>prev_root=hash0.y,</mark> <mark>new_root=hash1.y,</mark>

_<mark>�→</mark>_ <mark>index=local_left_index</mark> <mark>+</mark> <mark>1)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


72


**CVF-141** **INFO**


   - **Category** Procedural    - **Source** dict.cairo


**Description** We did not audit this witness generation file.


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>from</mark> <mark>starkware.cairo.common.dict</mark> **<mark>import</mark>** <mark>DictManager</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-142** **FIXED**


   - **Category** Unclear behavior    - **Source** dict.cairo


**Description** It is unclear what ”initial_dict” is.


~~<mark>�</mark>~~ <mark>�</mark>

11 **<mark>memory</mark>** <mark>[ap]</mark> <mark>=</mark> <mark>__dict_manager.new_dict(segments,</mark> <mark>initial_dict)</mark>
<mark>del</mark> <mark>initial_dict</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-143** **INFO**


   - **Category** Documentation    - **Source** dict.cairo


**Description** The semantics of the implicit argument is unclear.


**Client** **Comment** _The_ _documentation_ _about_ _implicit_ _arguent_ _(not_ _as_ _part_ _of_ _a_ _builtin)_ _will_


_be_ _added_ _to_ _a_ _future_ _version_ _of_ _cairo._


~~<mark>�</mark>~~ <mark>�</mark>

19 <mark>func</mark> <mark>dict_read{dict_ptr</mark> <mark>:</mark> <mark>DictAccess*}(key</mark> <mark>:</mark> <mark>felt)</mark> <mark>-></mark> <mark>(</mark> **<mark>value</mark>** <mark>:</mark> <mark>felt)</mark>

_<mark>�→</mark>_ <mark>:</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

35 <mark>func</mark> <mark>dict_write{dict_ptr</mark> <mark>:</mark> <mark>DictAccess*}(key</mark> <mark>:</mark> <mark>felt,</mark> <mark>new_value</mark> <mark>:</mark> <mark>felt</mark>

_<mark>�→</mark>_ <mark>):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

52 <mark>func</mark> <mark>dict_update{dict_ptr</mark> <mark>:</mark> <mark>DictAccess*}(key</mark> <mark>:</mark> <mark>felt,</mark> <mark>prev_value</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>felt,</mark> <mark>new_value</mark> <mark>:</mark> <mark>felt):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

79 <mark>func</mark> <mark>dict_squash{range_check_ptr}(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


73


**CVF-144** **FIXED**


   - **Category** Unclear behavior    - **Source** dict.cairo


**Description** Why do we have ‘assert‘ in one function and do not in the other?


**Recommendation** Consider using the same approach.


~~<mark>�</mark>~~ <mark>�</mark>

42 **<mark>assert</mark>** <mark>dict_ptr.key</mark> <mark>=</mark> <mark>key</mark>
**<mark>assert</mark>** <mark>dict_ptr.new_value</mark> <mark>=</mark> <mark>new_value</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

64 <mark>dict_ptr.key</mark> <mark>=</mark> <mark>key</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

66 <mark>dict_ptr.new_value</mark> <mark>=</mark> <mark>new_value</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-145** **INFO**


   - **Category** Procedural    - **Source** squash_dict.cairo


**Description** Passing the array length is more natural than the second pointer


**Client** **Comment** _This_ _change_ _is_ _big_ _and_ _of_ _relatively_ _low_ _priority._


~~<mark>�</mark>~~ <mark>�</mark>

25 <mark>dict_accesses</mark> <mark>:</mark> <mark>DictAccess*,</mark> <mark>dict_accesses_end</mark> <mark>:</mark> <mark>DictAccess*,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-146** **FIXED**


   - **Category** Readability    - **Source** squash_dict.cairo


**Description** Defining local variables like this is hard ot read and error-prone.


~~<mark>�</mark>~~ <mark>�</mark>

36 <mark>let</mark> <mark>first_key</mark> <mark>=</mark> <mark>[fp</mark> <mark>+</mark> <mark>1]</mark>
<mark>let</mark> <mark>big_keys</mark> <mark>=</mark> <mark>[fp</mark> <mark>+</mark> <mark>2]</mark>
<mark>ap</mark> <mark>+=</mark> <mark>2</mark>

~~<mark>�</mark>~~ <mark>�</mark>


74


**CVF-147** **INFO**


   - **Category** Bad naming    - **Source** squash_dict.cairo


**Description** Here four different variables have the same name.


**Recommendation** Consider renaming for readability.


**Client** **Comment** _See_ _CVF-153._


~~<mark>�</mark>~~ <mark>�</mark>

68 <mark>squashed_dict=squashed_dict,</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

71 **<mark>return</mark>** <mark>(squashed_dict=squashed_dict)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-148** **INFO**


   - **Category** Unclear behavior    - **Source** squash_dict.cairo


**Description** The function returns the address of the first allocated element after


‘squashed_dict‘, which is likely useless.


**Recommendation** Consider dropping this returned value.


**Client** **Comment** _It_ _is_ _in_ _use._


~~<mark>�</mark>~~ <mark>�</mark>

93 <mark>#</mark> <mark>squashed_dict</mark> <mark>-</mark> <mark>end</mark> <mark>pointer</mark> <mark>to</mark> <mark>squashed_dict.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-149** **INFO**


   - **Category** Readability    - **Source** squash_dict.cairo


**Description** Passing the total dict length instead of dict_accesses_end_minus1 would


make the code more readable


**Client** **Comment** _This_ _might_ _be_ _fixed_ _in_ _a_ _future_ _cairo_ _version._


~~<mark>�</mark>~~ <mark>�</mark>

95 <mark>range_check_ptr,</mark> <mark>dict_accesses</mark> <mark>:</mark> <mark>DictAccess*,</mark>

_<mark>�→</mark>_ <mark>dict_accesses_end_minus1</mark> <mark>:</mark> <mark>felt*,</mark> <mark>key,</mark>
<mark>remaining_accesses,</mark> <mark>squashed_dict</mark> <mark>:</mark> <mark>DictAccess*,</mark> <mark>big_keys)</mark> <mark>-></mark> <mark>(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


75


**CVF-150** **INFO**


    - **Category** Suboptimal    - **Source** squash_dict.cairo


**Description** This variable is redundant as it is always a linear function of the previous one.


**Client** **Comment** _This_ _doesn’t_ _make_ _the_ _code_ _more_ _efficient,_ _see_ _CVF-119._


~~<mark>�</mark>~~ <mark>�</mark>

106 <mark>member</mark> <mark>index_delta</mark> <mark>:</mark> <mark>felt</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-151** **FIXED**


    - **Category** Documentation    - **Source** squash_dict.cairo


**Description** It is unclear from the code what the last allocated variables are.


**Recommendation** Consider adding comments


~~<mark>�</mark>~~ <mark>�</mark>

148 <mark>let</mark> <mark>prev_loop_locals</mark> <mark>=</mark> <mark>cast(ap</mark> <mark>-</mark> <mark>LoopLocals.SIZE,</mark> <mark>LoopLocals*)</mark>
<mark>let</mark> <mark>loop_temps</mark> <mark>=</mark> <mark>cast(ap,</mark> <mark>LoopTemps*)</mark>

150 <mark>let</mark> <mark>loop_locals</mark> <mark>=</mark> <mark>cast(ap</mark> <mark>+</mark> <mark>LoopTemps.SIZE,</mark> <mark>LoopLocals*)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-152** **INFO**


    - **Category** Readability    - **Source** squash_dict.cairo


**Description** The values are allocated in the order different from their order in the struct


declaration.


**Recommendation** Consider using the right order.


**Client** **Comment** _The_ _second_ _line_ _depends_ _on_ _the_ _first_ _one,_ _switching_ _them_ _will_ _be_ _less_


_efficient._


~~<mark>�</mark>~~ <mark>�</mark>

162 <mark>loop_locals.access_ptr</mark> <mark>=</mark> <mark>prev_loop_locals.access_ptr</mark> <mark>+</mark> <mark>loop_temps.</mark>

_<mark>�→</mark>_ <mark>ptr_delta;</mark> <mark>ap++</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

167 <mark>loop_locals.</mark> **<mark>value</mark>** <mark>=</mark> <mark>access.new_value;</mark> <mark>ap++</mark>

~~<mark>�</mark>~~ <mark>�</mark>


76


**CVF-153** **INFO**


    - **Category** Readability    - **Source** squash_dict.cairo


**Description** Using the range check pointer evolution to track the number of accesses


makes code less readable.


**Client** **Comment** _We_ _do_ _that_ _for_ _optimization._ _Added_ _a_ _comment_ _._


~~<mark>�</mark>~~ <mark>�</mark>

185 <mark>tempvar</mark> <mark>n_used_accesses</mark> <mark>=</mark> <mark>last_loop_locals.range_check_ptr</mark> <mark>-</mark>

_<mark>�→</mark>_ <mark>range_check_ptr</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-154** **FIXED**


    - **Category** Documentation    - **Source** squash_dict.cairo


**Description** There should be a comment that ap points to the address of the next access


in the original list.


~~<mark>�</mark>~~ <mark>�</mark>

200 <mark>let</mark> <mark>next_key</mark> <mark>=</mark> <mark>[ap]</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-155** **INFO**


    - **Category** Readability    - **Source** squash_dict.cairo


**Description** Code of form ‘a=a‘ looks weird.


**Recommendation** Consider using distinct variable names


**Client** **Comment** _The_ _syntax_ _a=a_ _is_ _rather_ _natural_ _in_ _cairo:_ _We_ _use_ _the_ _syntax_ _a=a_ _in_ _cairo_


_for_ _reference_ _rebinding_ _because_ _the_ _memory_ _in_ _cairo_ _is_ _immutable._ _This_ _is_ _equivalent_ _to_


_variable_ _assignments_ _in_ _other_ _languages._


~~<mark>�</mark>~~ <mark>�</mark>

210 <mark>tempvar</mark> <mark>dict_accesses</mark> <mark>=</mark> <mark>dict_accesses</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

212 <mark>tempvar</mark> <mark>next_key</mark> <mark>=</mark> <mark>next_key</mark>
<mark>tempvar</mark> <mark>remaining_accesses</mark> <mark>=</mark> <mark>remaining_accesses</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

217 <mark>tempvar</mark> <mark>dict_accesses</mark> <mark>=</mark> <mark>dict_accesses</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

219 <mark>tempvar</mark> <mark>next_key</mark> <mark>=</mark> <mark>next_key</mark>

~~<mark>�</mark>~~ <mark>�</mark>


77


**CVF-156** **INFO**


   - **Category** Suboptimal    - **Source** memcpy.cairo


**Description** This function copies one word per iteration, which is suboptimal.


**Recommendation** Consider copying several words, such as 8 or 16 per iteration. In case


the length is not a factor of the number of words copied per iteration, the output could


either be padded or a separate tail loop could be used to copy the remainder.


**Client** **Comment** _Will_ _be_ _added_ _to_ _a_ _future_ _version_ _of_ _cairo._ _We_ _will_ _then_ _update_ _the_


_perpetual_ _code_ _to_ _use_ _that_ _version._


~~<mark>�</mark>~~ <mark>�</mark>

2 <mark>func</mark> <mark>memcpy(dst</mark> <mark>:</mark> <mark>felt*,</mark> <mark>src</mark> <mark>:</mark> <mark>felt*,</mark> <mark>len):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-157** **INFO**


   - **Category** Suboptimal    - **Source** memcpy.cairo


**Description** Using a struct is redundant: a mere counter suffices.


**Client** **Comment** _This_ _doesn’t_ _make_ _the_ _code_ _more_ _efficient,_ _see_ _CVF-119._


~~<mark>�</mark>~~ <mark>�</mark>

18 <mark>let</mark> <mark>frame</mark> <mark>=</mark> <mark>cast(ap</mark> <mark>-</mark> <mark>LoopFrame.SIZE,</mark> <mark>LoopFrame*)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-158** **FIXED**


   - **Category** Procedural    - **Source** program_input.cairo


**Description** CarriedState object is not used in this file


~~<mark>�</mark>~~ <mark>�</mark>

3 <mark>from</mark> <mark>services.perpetual.cairo.state.state</mark> **<mark>import</mark>** <mark>CarriedState,</mark>

_<mark>�→</mark>_ <mark>SharedState</mark>

~~<mark>�</mark>~~ <mark>�</mark>


78


**CVF-159** **INFO**


   - **Category** Procedural    - **Source** forced.cairo


**Description** There is ‘get_label_location‘ method for this


**Client** **Comment** _We’re_ _using_ _the_ _fp_ _and_ _not_ _the_ _pc_ _here._ _For_ _more_ _explanation_ _why,_ _see_


_the_ _comment_ _on_ _CVF-110._


~~<mark>�</mark>~~ <mark>�</mark>

24 <mark>func</mark> <mark>forced_withdrawal_action_new(public_key,</mark> <mark>position_id,</mark> <mark>amount)</mark>

_<mark>�→</mark>_ <mark>-></mark> <mark>(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

52 <mark>func</mark> <mark>forced_trade_action_new(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-160** **INFO**


   - **Category** Suboptimal    - **Source** forced.cairo


**Recommendation** Consider replacing the ”if” statement with an assert like this: assert


forced_type = ForcedActionType.FORCED_TRADE This would make the false ”asssert” and


”jmp” statements redundant.


**Client** **Comment** _This_ _way_ _it_ _is_ _consistant_ _with_ _other_ _parts_ _of_ _our_ _code,_ _and_ _will_ _be_ _easier_


_to_ _add_ _more_ _cases_ _that_ _way._


~~<mark>�</mark>~~ <mark>�</mark>

80 **<mark>if</mark>** <mark>forced_type</mark> <mark>==</mark> <mark>ForcedActionType.FORCED_TRADE:</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

84 **<mark>assert</mark>** <mark>1</mark> <mark>=</mark> <mark>0</mark>
<mark>jmp</mark> <mark>rel</mark> <mark>0</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-161** **INFO**


   - **Category** Suboptimal    - **Source** hash.cairo


**Description** These two operations can be merged in a more readable ‘return re

sult=(hash_ptr-HashBuiltin.SIZE).result


**Client** **Comment** _We_ _chose_ _to_ _stay_ _with_ _the_ _current_ _implementation._


~~<mark>�</mark>~~ <mark>�</mark>

15 <mark>let</mark> <mark>result</mark> <mark>=</mark> <mark>hash_ptr.result</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

17 **<mark>return</mark>** <mark>(result=result)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


79


**CVF-162** **INFO**


   - **Category** Bad naming    - **Source** order.cairo


**Description** The argument is a message encoding rather than a message hash.


**Client** **Comment** _The_ _argument_ _is_ _a_ _message_ _hash,_ _we_ _extract_ _the_ _order_id_ _from_ _the_ _first_


_64_ _bits_ _of_ _the_ _hash._


~~<mark>�</mark>~~ <mark>�</mark>

12 <mark>#</mark> <mark>Extracts</mark> <mark>the</mark> <mark>order_id</mark> <mark>from</mark> <mark>the</mark> <mark>message_hash.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-163** **INFO**


   - **Category** Suboptimal    - **Source** order.cairo


**Description** This assumption is redundant if the previous one holds


**Client** **Comment** _We_ _chose_ _to_ _keep_ _it._


~~<mark>�</mark>~~ <mark>�</mark>

17 <mark>#</mark> <mark>0</mark> <mark><=</mark> <mark>message_hash</mark> <mark><</mark> <mark>SIGNED_MESSAGE_BOUND.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


80


**CVF-164** **INFO**


    - **Category** Readability    - **Source** order.cairo


**Recommendation** Consider using an implicit argument for the range check pointer to


improve readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

18 <mark>func</mark> <mark>extract_order_id(range_check_ptr,</mark> <mark>message_hash)</mark> <mark>-></mark> <mark>(</mark>

_<mark>�→</mark>_ <mark>range_check_ptr,</mark> <mark>order_id):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

71 <mark>func</mark> <mark>update_order_fulfillment(</mark>

<mark>range_check_ptr,</mark> <mark>orders_dict</mark> <mark>:</mark> <mark>DictAccess*,</mark> <mark>message_hash,</mark>

_<mark>�→</mark>_ <mark>update_amount,</mark> <mark>full_amount)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>orders_dict</mark> <mark>:</mark> <mark>DictAccess*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

110 <mark>func</mark> <mark>validate_order_and_update_fulfillment(</mark>

<mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*,</mark> <mark>orders_dict</mark>

_<mark>�→</mark>_ <mark>:</mark> <mark>DictAccess*,</mark> <mark>message_hash,</mark>
<mark>order</mark> <mark>:</mark> <mark>OrderBase*,</mark> <mark>min_expiration_timestamp,</mark> <mark>update_amount,</mark>

_<mark>�→</mark>_ <mark>full_amount)</mark> <mark>-></mark> <mark>(</mark>
<mark>range_check_ptr,</mark> <mark>ecdsa_ptr</mark> <mark>:</mark> <mark>SignatureBuiltin*,</mark> <mark>orders_dict</mark>

_<mark>�→</mark>_ <mark>:</mark> <mark>DictAccess*):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-165** **INFO**


    - **Category** Bad naming    - **Source**


signature_message_hashes.cairo


**Description** Renaming the ”pedersen_ptr” implicit argument into ”hash_ptr” would allow


makeing the code cleaner and easier to read.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

37 <mark>func</mark> <mark>limit_order_hash{pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(limit_order</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>ExchangeLimitOrder*)</mark> <mark>-></mark> <mark>(</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

99 <mark>func</mark> <mark>transfer_hash{pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(</mark> **<mark>transfer</mark>** <mark>:</mark>

_<mark>�→</mark>_ <mark>ExchangeTransfer*,</mark> <mark>condition</mark> <mark>:</mark> <mark>felt)</mark> <mark>-></mark> <mark>(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


81


**CVF-166** **INFO**


    - **Category** Bad naming    - **Source**


signature_message_hashes.cairo


**Description** The function should be called ‘exchange_limit_order_hash‘


**Client** **Comment** _This_ _change_ _affects_ _another_ _project_ _so_ _we_ _decided_ _to_ _leave_ _it_ _like_ _that._


~~<mark>�</mark>~~ <mark>�</mark>

37 <mark>func</mark> <mark>limit_order_hash{pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(limit_order</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>ExchangeLimitOrder*)</mark> <mark>-></mark> <mark>(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-167** **FIXED**


    - **Category** Procedural    - **Source**


signature_message_hashes.cairo


**Description** Constants defined inside functions are hard to find.


**Recommendation** Consider gathering all the constants in one place.


~~<mark>�</mark>~~ <mark>�</mark>

51 <mark>const</mark> <mark>LIMIT_ORDER_WITH_FEES</mark> <mark>=</mark> <mark>3</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

102 <mark>const</mark> <mark>TRANSFER_ORDER_TYPE</mark> <mark>=</mark> <mark>4</mark>
<mark>const</mark> <mark>CONDITIONAL_TRANSFER_ORDER_TYPE</mark> <mark>=</mark> <mark>5</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-168** **FIXED**


    - **Category** Suboptimal    - **Source**


signature_message_hashes.cairo


**Description** This variable is used only once and can be eliminated


~~<mark>�</mark>~~ <mark>�</mark>

56 <mark>let</mark> <mark>expiration_timestamp</mark> <mark>=</mark> <mark>limit_order.base.expiration_timestamp</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

58 <mark>expiration_timestamp</mark>

~~<mark>�</mark>~~ <mark>�</mark>


82


**CVF-169** **INFO**


    - **Category** Unclear behavior    - **Source**


signature_message_hashes.cairo


**Description** The ”%[...%]” syntax is not documented. It is unclear what does it mean.


**Client** **Comment** _This_ _syntax_ _is_ _deprecated_ _in_ _newer_ _Cairo_ _versions._ _What_ _it_ _basically_


_means_ _is_ _that_ _the_ _compiler_ _interprets_ _the_ _code_ _inside_ _the_ _%[...%]_ _as_ _a_ _python_ _command_


_that_ _is_ _expected_ _to_ _return_ _an_ _integer_ _and_ _the_ _compiler_ _changes_ _the_ _code_ _as_ _if_ _that_ _integer_


_was_ _written_ _there._


~~<mark>�</mark>~~ <mark>�</mark>

59 <mark>let</mark> <mark>packed_message1</mark> <mark>=</mark> <mark>packed_message1</mark> <mark>*</mark> <mark>%[2**17%]</mark> <mark>#</mark> <mark>Padding.</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

132 <mark>let</mark> <mark>packed_message1</mark> <mark>=</mark> <mark>packed_message1</mark> <mark>*</mark> <mark>%[2**81%]</mark> <mark>#</mark> <mark>Padding.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-170** **INFO**


    - **Category** Bad naming    - **Source**


signature_message_hashes.cairo


**Description** These names look inconsistent with each other.


**Recommendation** Consider using names like: ”fee_vault_id”, ”fee_asset_id”, and


”fee_max_amount”.


**Client** **Comment** _This_ _change_ _affects_ _another_ _project_ _so_ _we_ _decided_ _to_ _leave_ _it_ _like_ _that._


~~<mark>�</mark>~~ <mark>�</mark>

74 <mark>member</mark> <mark>src_fee_vault_id</mark> <mark>:</mark> <mark>felt</mark>
<mark>member</mark> <mark>asset_id_fee</mark> <mark>:</mark> <mark>felt</mark>
<mark>member</mark> <mark>max_amount_fee</mark> <mark>:</mark> <mark>felt</mark>

~~<mark>�</mark>~~ <mark>�</mark>


83


**CVF-171** **FIXED**


    - **Category** Readability    - **Source**


signature_message_hashes.cairo


**Description** This two-layer hash description is confusing.


**Recommendation** Consider describing like this: The hash is defined as h(h(h(h(w1, w2),


w3), w4, w5) for a normal transfer, where h is Starkware’s Pedersen hash function and:


w1 = asset_id w2 = asset_id_fee w3 = receiver_public_key w4 = sender_vault_id (64 bit)


|| receiver_vault_id (64 bit) || src_fee_vault_id (64 bit) || nonce (32 bit) w5 = 0x4 (15 bit)


|| amount (64 bit) || max_amount_fee (64 bit) || expiration_timestamp (32 bit) || 0 (81 bit)


~~<mark>�</mark>~~ <mark>�</mark>

82 <mark>#</mark> <mark>The</mark> <mark>hash</mark> **<mark>is</mark>** <mark>defined</mark> <mark>as</mark> <mark>h(h(w1,</mark> <mark>w2),</mark> <mark>w3)</mark> **<mark>for</mark>** <mark>a</mark> <mark>normal</mark> **<mark>transfer</mark>** <mark>,</mark>

_<mark>�→</mark>_ <mark>where</mark> <mark>h</mark> **<mark>is</mark>** <mark>Starkware's</mark> <mark>`␣`</mark> <mark>Pedersen</mark>
<mark>#</mark> <mark>`␣`</mark> <mark>hash</mark> <mark>`␣`</mark> <mark>function</mark> <mark>`␣`</mark> <mark>and:</mark>
<mark>#</mark> <mark>`␣␣␣`</mark> <mark>w1</mark> <mark>`␣`</mark> <mark>=</mark> <mark>`␣`</mark> <mark>h(h(asset_id,</mark> <mark>`␣`</mark> <mark>asset_id_fee),</mark> <mark>`␣`</mark> <mark>receiver_public_key)</mark>
<mark>#</mark> <mark>`␣␣␣`</mark> <mark>w2</mark> <mark>`␣`</mark> <mark>=</mark> <mark>`␣`</mark> <mark>sender_vault_id</mark> <mark>`␣`</mark> <mark>(64</mark> <mark>`␣`</mark> <mark>bit)</mark> <mark>`␣`</mark> <mark>||</mark> <mark>`␣`</mark> <mark>receiver_vault_id</mark> <mark>`␣`</mark> <mark>(64</mark> <mark>`␣`</mark> <mark>bit)</mark>
<mark>#</mark> <mark>`␣␣␣␣␣␣␣`</mark> <mark>||</mark> <mark>`␣`</mark> <mark>src_fee_vault_id</mark> <mark>`␣`</mark> <mark>(64</mark> <mark>`␣`</mark> <mark>bit)</mark> <mark>`␣`</mark> <mark>||</mark> <mark>`␣`</mark> <mark>nonce</mark> <mark>`␣`</mark> <mark>(32</mark> <mark>`␣`</mark> <mark>bit)</mark>
<mark>#</mark> <mark>`␣␣␣`</mark> <mark>w3</mark> <mark>`␣`</mark> <mark>=</mark> <mark>`␣`</mark> <mark>0x4</mark> <mark>`␣`</mark> <mark>(15</mark> <mark>`␣`</mark> <mark>bit)</mark> <mark>`␣`</mark> <mark>||</mark> <mark>`␣`</mark> <mark>amount</mark> <mark>`␣`</mark> <mark>(64</mark> <mark>`␣`</mark> <mark>bit)</mark> <mark>`␣`</mark> <mark>||</mark> <mark>`␣`</mark> <mark>max_amount_fee</mark> <mark>`␣`</mark> <mark>(64</mark> <mark>`␣`</mark> <mark>bit)</mark> <mark>`␣`</mark>

_<mark>�→</mark>_ <mark>||</mark> <mark>`␣`</mark> <mark>expiration_timestamp</mark> <mark>`␣`</mark> <mark>(32</mark> <mark>`␣`</mark> <mark>bit)</mark>
<mark>#</mark> <mark>`␣␣␣␣␣␣␣`</mark> <mark>||</mark> <mark>`␣`</mark> <mark>0</mark> <mark>`␣`</mark> <mark>(81</mark> <mark>`␣`</mark> <mark>bit)</mark>
```
   ␣␣␣␣␣␣
```

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-172** **INFO**


    - **Category** Suboptimal    - **Source**


signature_message_hashes.cairo


**Description** The brackets are redundant here.


**Client** **Comment** _The_ _brackets_ _allow_ _us_ _to_ _split_ _the_ _line_ _into_ _two_ _line_ _and_ _avoiding_ _a_ _very_


_long_ _line._


~~<mark>�</mark>~~ <mark>�</mark>

130 <mark>let</mark> <mark>packed_message1</mark> <mark>=</mark> <mark>(</mark>

<mark>packed_message1</mark> <mark>*</mark> <mark>EXPIRATION_TIMESTAMP_UPPER_BOUND</mark> <mark>+</mark> **<mark>transfer</mark>** <mark>.</mark>

_<mark>�→</mark>_ <mark>base.expiration_timestamp)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


84


**CVF-173** **INFO**


   - **Category** Readability    - **Source** validate_limit_order.cairo


**Description** This function should use implicit arguments for readability.


**Client** **Comment** _This_ _change_ _is_ _big,_ _we_ _will_ _consider_ _to_ _apply_ _in_ _future_ _versions._


~~<mark>�</mark>~~ <mark>�</mark>

26 <mark>func</mark> <mark>validate_limit_order_fairness(</mark>

<mark>range_check_ptr,</mark> <mark>limit_order</mark> <mark>:</mark> <mark>LimitOrder*,</mark>

_<mark>�→</mark>_ <mark>actual_collateral,</mark> <mark>actual_synthetic,</mark>
<mark>actual_fee)</mark> <mark>-></mark> <mark>(range_check_ptr):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-174** **FIXED**


   - **Category** Documentation    - **Source** limit_order.cairo


**Description** All this logic is implemented elsewhere, so this comment is irrelevant to the


actual code below.


~~<mark>�</mark>~~ <mark>�</mark>

22 <mark>#</mark> <mark>limit_order_hash:</mark>
<mark>#</mark> <mark>Computes</mark> <mark>the</mark> <mark>hash</mark> <mark>of</mark> <mark>a</mark> <mark>limit</mark> <mark>order.</mark>
<mark>#</mark>
<mark>#</mark> <mark>The</mark> <mark>hash</mark> **<mark>is</mark>** <mark>defined</mark> <mark>as</mark> <mark>h(h(h(h(w1,</mark> <mark>w2),</mark> <mark>w3),</mark> <mark>w4),</mark> <mark>w5)</mark> <mark>where</mark> <mark>h</mark> **<mark>is</mark>**

_<mark>�→</mark>_ <mark>the</mark>
<mark>#</mark> <mark>starkware</mark> <mark>pedersen</mark> **<mark>function</mark>** <mark>and</mark> <mark>w1,...w5</mark> <mark>are</mark> <mark>as</mark> <mark>follows:</mark>
<mark>#</mark> <mark>w1=</mark> <mark>token_sell</mark>
<mark>#</mark> <mark>w2=</mark> <mark>token_buy</mark>
<mark>#</mark> <mark>w3=</mark> <mark>token_fee</mark>

30 <mark>#</mark> <mark>w4=</mark> <mark>amount_sell</mark> <mark>(64</mark> <mark>bit)</mark> <mark>||</mark> <mark>amount_buy</mark> <mark>(64</mark> <mark>bit)</mark> <mark>||</mark> <mark>amount_fee</mark> <mark>(64</mark>

_<mark>�→</mark>_ <mark>bit)</mark> <mark>||</mark> <mark>nonce</mark> <mark>(32</mark> <mark>bit)</mark>
<mark>#</mark> <mark>w5=</mark> <mark>0x3</mark> <mark>(10</mark> <mark>bit)</mark> <mark>||</mark> <mark>vault_fee_src</mark> <mark>(64</mark> <mark>bit)</mark> <mark>||</mark> <mark>vault_sell</mark> <mark>(64</mark> <mark>bit)</mark>

_<mark>�→</mark>_ <mark>||</mark> <mark>vault_buy</mark> <mark>(64</mark> <mark>bit)</mark>
<mark>#</mark> <mark>||</mark> <mark>expiration_timestamp</mark> <mark>(32</mark> <mark>bit)</mark> <mark>||</mark> <mark>0</mark> <mark>(17</mark> <mark>bit)</mark>
<mark>#</mark>
<mark>#</mark> <mark>Assumptions</mark> <mark>(bounds</mark> <mark>defined</mark> **<mark>in</mark>** <mark>services.perpetual.cairo.</mark>

_<mark>�→</mark>_ <mark>definitions.constants):</mark>
<mark>#</mark> <mark>amount_sell</mark> <mark><</mark> <mark>AMOUNT_UPPER_BOUND</mark>
<mark>#</mark> <mark>amount_buy</mark> <mark><</mark> <mark>AMOUNT_UPPER_BOUND</mark>
<mark>#</mark> <mark>amount_fee</mark> <mark><</mark> <mark>AMOUNT_UPPER_BOUND</mark>
<mark>#</mark> <mark>nonce</mark> <mark><</mark> <mark>NONCE_UPPER_BOUND</mark>
<mark>#</mark> <mark>position_id</mark> <mark><</mark> <mark>POSITION_ID_UPPER_BOUND</mark>

40 <mark>#</mark> <mark>expiration_timestamp</mark> <mark><</mark> <mark>EXPIRATION_TIMESTAMP_UPPER_BOUND.</mark>

~~<mark>�</mark>~~ <mark>�</mark>


85


**CVF-175** **INFO**


   - **Category** Bad naming    - **Source** limit_order.cairo


**Description** The name ”hash_ptr” would be move conventional and would allow using


functions from the standard library in a more convenient way.


**Client** **Comment** _The_ _name_ _”hash_ptr”_ _is_ _used_ _only_ _when_ _we_ _want_ _to_ _emphasize_ _that_


_another_ _hash_ _builtin_ _can_ _be_ _used_ _(for_ _example,_ _in_ _hash2)._ _In_ _order_ _to_ _keep_ _the_ _code_


_consistent,_ _we’ve_ _changed_ _all_ _occurences_ _of_ _hash_ptr_ _into_ _pedersen_ptr_ _in_ _the_ _perpetual_


_code_ _as_ _that_ _application_ _only_ _uses_ _pedersen_ _._


~~<mark>�</mark>~~ <mark>�</mark>

41 <mark>func</mark> <mark>limit_order_hash{pedersen_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(limit_order</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>LimitOrder*)</mark> <mark>-></mark> <mark>(limit_order_hash):</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-176** **INFO**


   - **Category** Bad naming    - **Source** order.cairo


**Description** A better name would be ”Signature” as this structure doesn’t have any fields


related to an exchange order.


**Client** **Comment** _Aside_ _from_ _the_ _signature,_ _the_ _struct_ _contains_ _nonce,_ _public_key_ _and_


_expiration_timestamp._


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>struct</mark>** <mark>OrderBase:</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-177** **INFO**


   - **Category** Unclear behavior    - **Source** constants.cairo


**Description** The ”%[...%]” syntax is not documented. It is unclear, what does it mean.


**Client** **Comment** _This_ _syntax_ _is_ _deprecated_ _in_ _newer_ _Cairo_ _versions._ _What_ _it_ _basically_


_means_ _is_ _that_ _the_ _compiler_ _interprets_ _the_ _code_ _inside_ _the_ _%[...%]_ _as_ _a_ _python_ _command_


_that_ _is_ _expected_ _to_ _return_ _an_ _integer_ _and_ _the_ _compiler_ _changes_ _the_ _code_ _as_ _if_ _that_ _integer_


_was_ _written_ _there._


~~<mark>�</mark>~~ <mark>�</mark>

1 <mark>const</mark> <mark>AMOUNT_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**64%]</mark>
<mark>const</mark> <mark>EXPIRATION_TIMESTAMP_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**32%]</mark>
<mark>const</mark> <mark>NONCE_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**32%]</mark>
<mark>const</mark> <mark>VAULT_ID_UPPER_BOUND</mark> <mark>=</mark> <mark>%[2**64%]</mark>

~~<mark>�</mark>~~ <mark>�</mark>


86


**CVF-178** **INFO**


   - **Category** Bad naming    - **Source** small_merkle_tree.cairo


**Description** The function rather updates the tree than just creates it.


**Recommendation** Consider renaming.


**Client** **Comment** _We_ _don’t_ _use_ _this_ _function_ _but_ _we_ _fix_ _internally._


~~<mark>�</mark>~~ <mark>�</mark>

49 <mark>func</mark> <mark>small_merkle_tree{hash_ptr</mark> <mark>:</mark> <mark>HashBuiltin*}(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-179** **INFO**


   - **Category** Unclear behavior    - **Source** small_merkle_tree.cairo


**Description** We didn’t review this function that seems to do most of the work.


**Client** **Comment** _There_ _is_ _no_ _need_ _to_ _review_ _this_ _function._


~~<mark>�</mark>~~ <mark>�</mark>

85 <mark>ids.new_root,</mark> <mark>ids.prev_root,</mark> <mark>preimage</mark> <mark>=</mark> <mark>get_preimage_dictionary(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-180** **FIXED**


   - **Category** Documentation    - **Source** merkle_update.cairo


**Recommendation** Consider adding comments why the division never overflows for height


<log p.


~~<mark>�</mark>~~ <mark>�</mark>

49 <mark>index=index</mark> <mark>/</mark> <mark>2)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

70 <mark>index=(index</mark> <mark>-</mark> <mark>1)</mark> <mark>/</mark> <mark>2)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


87


**CVF-181** **INFO**


   - **Category** Unclear behavior   - **Source** dict_access.cairo


**Description** The semantics of the struct fields is unclear


**Client** **Comment** _Added_ _documentation._


~~<mark>�</mark>~~ <mark>�</mark>

1 **<mark>struct</mark>** <mark>DictAccess:</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**CVF-182** **INFO**


   - **Category** Unclear behavior   - **Source** alloc.cairo


**Description** This Python API is not documented.


**Client** **Comment** _We_ _expect_ _users_ _to_ _call_ _alloc()_ _and_ _not_ _use_ _this_ _API._


~~<mark>�</mark>~~ <mark>�</mark>

3 <mark>%{</mark> **<mark>memory</mark>** <mark>[ap]</mark> <mark>=</mark> <mark>segments.add()</mark> <mark>%}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


88


dmitry@abdkconsulting.com


<u>[twitter.com/ABDKconsulting](https://twitter.com/ABDKconsulting)</u>



<u>[abdk.consulting](https://abdk.consulting/)</u>


<u>[linkedin.com/company/abdk-consulting](https://linkedin.com/company/abdk-consulting)</u>


