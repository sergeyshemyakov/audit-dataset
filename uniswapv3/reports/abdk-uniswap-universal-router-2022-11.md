##### v. 2.0 Uniswap

# Universal Router

##### 17th November 2022


**C** **o** **n** **t** **e** **n** **t** **s**


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g** **5**


**2** **I** **n** **t** **r** **o** **d** **u** **c** **t** **i** **o** **n** **6**


**3** **P** **r** **o** **j** **e** **c** **t** **s** **c** **o** **p** **e** **7**


**4** **M** **e** **t** **h** **o** **d** **o** **l** **o** **g** **y** **8**


**5** **O** **u** **r** **f** **i** **n** **d** **i** **n** **g** **s** **9**


**6** **C** **r** **i** **t** **i** **c** **a** **l** **I** **s** **s** **u** **e** **s** **1** **0**


C V F    - 5 4 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


C V F    - 6 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


C V F    - 8 8 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


**7** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s** **1** **1**


C V F    - 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 1


C V F    - 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 1


C V F    - 2 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 2


C V F    - 3 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 2


C V F    - 3 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 3


C V F    - 5 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 3


C V F    - 6 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 3


C V F    - 6 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 4


C V F    - 8 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 4


C V F    - 8 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 5


**8** **M** **o** **d** **e** **r** **a** **t** **e** **I** **s** **s** **u** **e** **s** **1** **6**


C V F    - 4 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 6


C V F    - 6 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 6


C V F    - 7 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 6


**9** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s** **1** **7**


C V F    - 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 7


C V F    - 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 7


C V F    - 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 7


C V F    - 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 8


C V F    - 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 8


C V F    - 8 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 8


C V F    - 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 9


C V F    - 1 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 9


C V F    - 1 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 9


C V F    - 1 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 0


C V F    - 1 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 0


C V F - 1 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 1


C V F - 1 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 1


C V F - 1 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 1


C V F - 1 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 2


C V F - 1 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 2


C V F - 1 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 2


C V F - 2 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 2 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 2 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 2 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 4


C V F - 2 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 4


C V F - 2 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 4


C V F - 2 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 5


C V F - 2 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 5


C V F - 2 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 5


C V F - 3 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 5


C V F - 3 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 6


C V F - 3 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 6


C V F - 3 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 6


C V F - 3 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 6


C V F - 3 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 7


C V F - 3 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 7


C V F - 3 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 7


C V F - 4 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 8


C V F - 4 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 8


C V F - 4 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 9


C V F - 4 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 0


C V F - 4 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 0


C V F - 4 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 0


C V F - 4 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 0


C V F - 4 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 1


C V F - 5 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 1


C V F - 5 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 1


C V F - 5 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 1


C V F - 5 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 2


C V F - 5 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 2


C V F - 5 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 2


C V F - 5 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 2


C V F - 5 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 3


C V F - 6 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 3


C V F - 6 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 3


C V F - 6 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 4


C V F - 6 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 4


C V F - 6 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 4


C V F - 6 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 5


C V F - 7 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 5


C V F - 7 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 5


C V F - 7 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 6


C V F - 7 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 6


C V F - 7 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 6


C V F - 7 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 6


C V F - 7 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 7


C V F - 7 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 7


C V F - 7 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 7


C V F - 8 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 8


C V F - 8 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 9


C V F - 8 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 0


C V F - 8 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 0


C V F - 8 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 0


C V F - 8 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 1


C V F - 8 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 1


C V F - 9 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 1


C V F - 9 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 1


C V F - 9 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 2


C V F - 9 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 2


C V F - 9 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 2


C V F - 9 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 2


C V F - 9 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 3


C V F - 9 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 3


C V F - 9 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 3


C V F - 9 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 3


C V F - 1 0 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 4


C V F - 1 0 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 4


C V F - 1 0 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 4


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g**


# D a t e A u t h    - r D e s c r i p t i    - n


0 . 1 1 6 . 1 1 . 2 2 A . Z v e r y a n s k a y a I n i t i a l D r a f t


0 . 2 1 6 . 1 1 . 2 2 A . Z v e r y a n s k a y a M i n    - r r e v i s i    - n


1 . 0 1 6 . 1 1 . 2 2 A . Z v e r y a n s k a y a R e l e a s e


C V F                                                  - 1 0, 1 2, 8 2, 8 3 m a r k e d a s

1 . 1 1 7 . 1 1 . 2 2 A . Z v e r y a n s k a y a

f i x e d


2 . 0 1 7 . 1 1 . 2 2 A . Z v e r y a n s k a y a R e l e a s e



5


**2** **I** **n** **t** **r** **o** **d** **u** **c** **t** **i** **o** **n**


**A** **l** **l** **m** **o** **d** **i** **f** **i** **c** **a** **t** **i** **o** **n** **s** **t** **o** **t** **h** **i** **s** **d** **o** **c** **u** **m** **e** **n** **t** **a** **r** **e** **p** **r** **o** **h** **i** **b** **i** **t** **e** **d** **.** **V** **i** **o** **l** **a** **t** **o** **r** **s** **w** **i** **l** **l** **b** **e** **p** **r** **o** **s** **e** **c** **u** **t** **e** **d** **t** **o** **t** **h** **e**


**f** **u** **l** **l** **e** **x** **t** **e** **n** **t** **o** **f** **t** **h** **e** **U** **.** **S** **.** **l** **a** **w** **.**


T h e f - l l - w i n g d - c u m e n t p r - v i d e s t h e r e s u l t - f t h e a u d i t p e r f - r m e d b y A B D K C - n s u l t i n g


( M i k h a i l V l a d i m i r - v a n d D m i t r y K h - v r a t - v i c h ) a t t h e c u s t - m e r r e q u e s t . T h e a u d i t g - a l i s


a g e n e r a l r e v i e w - f t h e s m a r t c - n t r a c t s s t r u c t u r e, c r i t i c a l / m a j - r b u g s d e t e c t i - n a n d


i s s u i n g t h e g e n e r a l r e c - m m e n d a t i - n s .


T h e U n i s w a p P r - t - c - l i s a n - p e n - s - u r c e p r - t - c - l f - r p r - v i d i n g l i q u i d i t y a n d t r a d i n g


E R C 2 0 t - k e n s - n E t h e r e u m . I t e l i m i n a t e s t r u s t e d i n t e r m e d i a r i e s a n d u n n e c e s s a r y f - r m s


- f r e n t e x t r a c t i - n, a l l - w i n g f - r s a f e, a c c e s s i b l e, a n d e f f i c i e n t e x c h a n g e a c t i v i t y . T h e


p r - t - c - l i s n - n - u p g r a d a b l e a n d d e s i g n e d t - b e c e n s - r s h i p r e s i s t a n t .


6


**3** **P** **r** **o** **j** **e** **c** **t** **s** **c** **o** **p** **e**


W e w e r e a s k e d t - r e v i e w :


    - O r i g i n a l R e p     - s i t     - r y


    - F i x R e p     - s i t     - r y


F i l e s :


**/**


R               - u t e r . s               - l


**b** **a** **s** **e** **/**


D i s p a t c h e r . s              - l R e w a r d s C              - l l e c t              - r . s              - l R              - u t e r C a l l b a c k s . s              - l


**i** **n** **t** **e** **r** **f** **a** **c** **e** **s** **/**


I R e w a r d s C                                    - l l e c t                                    - r . s                                    - l I R                                    - u t e r . s                                    - l


**i** **n** **t** **e** **r** **f** **a** **c** **e** **s** **/** **e** **x** **t** **e** **r** **n** **a** **l** **/**


I W E T H 9 . s                                    - l I C r y p t                                    - P u n k s M a r k e t . s                                    - l


**l** **i** **b** **r** **a** **r** **i** **e** **s** **/**


C              - m m a n d s . s              - l C              - n s t a n t s . s              - l


**m** **o** **d** **u** **l** **e** **s** **/**


P a y m e n t s . s               - l P e r m i t 2 P a y m e n t s . s               - l


**m** **o** **d** **u** **l** **e** **s** **/** **u** **n** **i** **s** **w** **a** **p** **/** **v** **2** **/**


U n i s w a p V 2 L i b r a r y . s             - l V 2 S w a p R             - u t e r . s             - l B y t e s L i b . s             - l


V 3 P a t h . s               - l V 3 S w a p R               - u t e r . s               - l U n i s w a p P               -               - l H e l p e r . s               - l



7


**4** **M** **e** **t** **h** **o** **d** **o** **l** **o** **g** **y**


T h e m e t h - d - l - g y i s n - t a s t r i c t f - r m a l p r - c e d u r e, b u t r a t h e r a s e l e c t i - n - f m e t h - d s a n d


t a c t i c s c - m b i n e d d i f f e r e n t l y a n d t u n e d f - r e a c h p a r t i c u l a r p r - j e c t, d e p e n d i n g - n t h e


p r - j e c t s t r u c t u r e a n d t e c h n - l - g i e s u s e d, a s w e l l a s - n c l i e n t e x p e c t a t i - n s f r - m t h e a u d i t .


    - **G** **e** **n** **e** **r** **a** **l** **C** **o** **d** **e** **A** **s** **s** **e** **s** **s** **m** **e** **n** **t** . T h e c     - d e i s r e v i e w e d f     - r c l a r i t y, c     - n s i s t e n c y, s t y l e,


a n d f        - r w h e t h e r i t f        - l l        - w s b e s t c        - d e p r a c t i c e s a p p l i c a b l e t        - t h e p a r t i c u l a r


p r       - g r a m m i n g l a n g u a g e u s e d . W e c h e c k i n d e n t a t i       - n, n a m i n g c       - n v e n t i       - n,


c        - m m e n t e d c        - d e b l        - c k s, c        - d e d u p l i c a t i        - n, c        - n f u s i n g n a m e s, c        - n f u s i n g, i r r e l e v a n t,


       - r m i s s i n g c       - m m e n t s e t c . A t t h i s p h a s e w e a l s       - u n d e r s t a n d       - v e r a l l c       - d e s t r u c t u r e .


    - **E** **n** **t** **i** **t** **y** **U** **s** **a** **g** **e** **A** **n** **a** **l** **y** **s** **i** **s** . U s a g e s     - f v a r i     - u s e n t i t i e s d e f i n e d i n t h e c     - d e a r e


a n a l y s e d . T h i s i n c l u d e s b        - t h : i n t e r n a l u s a g e s f r        - m        - t h e r p a r t s        - f t h e c        - d e a s w e l l


a s p        - t e n t i a l e x t e r n a l u s a g e s . W e c h e c k t h a t e n t i t i e s a r e d e f i n e d i n p r        - p e r p l a c e s


a s w e l l a s t h e i r v i s i b i l i t y s c        - p e s a n d a c c e s s l e v e l s a r e r e l e v a n t . A t t h i s p h a s e, w e


u n d e r s t a n d       - v e r a l l s y s t e m a r c h i t e c t u r e a n d h       - w d i f f e r e n t p a r t s       - f t h e c       - d e a r e


r e l a t e d t           - e a c h           - t h e r .


    - **A** **c** **c** **e** **s** **s** **C** **o** **n** **t** **r** **o** **l** **A** **n** **a** **l** **y** **s** **i** **s** . F     - r t h     - s e e n t i t i e s, t h a t c     - u l d b e a c c e s s e d e x t e r n a l l y,


a c c e s s c        - n t r        - l m e a s u r e s a r e a n a l y s e d . W e c h e c k t h a t a c c e s s c        - n t r        - l i s r e l e v a n t


a n d d        - n e p r        - p e r l y . A t t h i s p h a s e, w e u n d e r s t a n d u s e r r        - l e s a n d p e r m i s s i        - n s, a s


w e l l a s w h a t a s s e t s t h e s y s t e m     - u g h t t     - p r     - t e c t .


    - **C** **o** **d** **e** **L** **o** **g** **i** **c** **A** **n** **a** **l** **y** **s** **i** **s** . T h e c     - d e l     - g i c     - f p a r t i c u l a r f u n c t i     - n s i s a n a l y s e d f     - r


c        - r r e c t n e s s a n d e f f i c i e n c y . W e c h e c k i f c        - d e a c t u a l l y d        - e s w h a t i t i s s u p p        - s e d t        

d       -, i f t h a t a l g       - r i t h m s a r e       - p t i m a l a n d c       - r r e c t, a n d i f p r       - p e r d a t a t y p e s a r e u s e d .


W e a l s     - m a k e s u r e t h a t e x t e r n a l l i b r a r i e s u s e d i n t h e c     - d e a r e u p t     - d a t e a n d


r e l e v a n t t           - t h e t a s k s t h e y s           - l v e i n t h e c           - d e . A t t h i s p h a s e w e a l s           - u n d e r s t a n d


d a t a s t r u c t u r e s u s e d a n d t h e p u r p       - s e s t h e y a r e u s e d f       - r .


8


**5** **O** **u** **r** **f** **i** **n** **d** **i** **n** **g** **s**


W e f - u n d 3 c r i t i c a l, 1 1 m a j - r, a n d a f e w l e s s i m p - r t a n t i s s u e s . A l l i d e n t i f i e d C r i t i c a l


i s s u e s h a v e b e e n f i x e d . W e h a v e c h e c k e d t h a t t h e M a j - r i s s u e s t h a t h a v e n - t b e e n


f i x e d, d - n - t p - s e a t h r e a t ( s e e c l i e n t ’s c - m m e n t s i n e a c h c a s e ) .


#### Issues

Severi ~~t~~ y
## Cri t ical

### Major

###### Modera t e Minor


F i x e d 2 1                               - u t                               - f 1 0 2 i s s u e s



~~A~~ c ~~t~~ ive

#### **0**


Fixed


**3**


~~A~~ c ~~t~~ ive Fixed


**2** **8**


~~A~~ c ~~t~~ ive Fixed


**1** **2**


~~A~~ c ~~t~~ ive Fixed


**7** **6** **9**


9


**6** **C** **r** **i** **t** **i** **c** **a** **l** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **5** **4** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** F l a w          - **S** **o** **u** **r** **c** **e** V 3 S w a p R          - u t e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i     - n d     - e s n ’ t v e r i f y t h e c a l l e r, s     - a n y     - n e c a n c a l l i t w i t h a r b i t r a r y


p a y e r a d d r e s s a n d t a k e f u n d s a p p r      - v e d b y t h e p a y e r t      - t h e r      - u t e r .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r v e r i f y i n g t h e c a l l e r a s t h e      - r i g i n a l U n i s w a p V 3 r      - u t e r d      - e s :


h t t p s : / / g i t h u b . c      - m / U n i s w a p / v 3      - p e r i p h e r y / b l      - b / m a i n / c      - n t r a c t s / S w a p R      - u t e r . s      - l # L 6 5


~~<mark>�</mark>~~ <mark>�</mark>

4 8 **<mark>function</mark>** <mark>uniswapV3SwapCallback(</mark> **<mark>int256</mark>** <mark>amount0Delta,</mark> **<mark>int256</mark>**

_<mark>�→</mark>_ <mark>amount1Delta,</mark> **<mark>bytes</mark>** <mark>calldata</mark> **<mark>data</mark>** <mark>)</mark> **<mark>external</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **6** **0** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** F l a w          - **S** **o** **u** **r** **c** **e** V 3 S w a p R          - u t e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** H e r e, t h e “ a m     - u n t I n ” v a l u e i s t h e i n p u t a m     - u n t     - f t h e l a s t s w a p, w h i l e


“ a m         - u n t I n M a x i m u m ” i s t h e m a x i m u m i n p u t a m         - u n t f         - r t h e f i r s t s w a p, t h u s c         - m p a r i n g


t h e m d          - e s n ’ t m a k e m a k e s e n s e .


~~<mark>�</mark>~~ <mark>�</mark>

1 3 2 **<mark>if</mark>** <mark>(amountIn</mark> <mark>></mark> <mark>amountInMaximum)</mark> **<mark>revert</mark>** <mark>V3TooMuchRequested();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **8** **8** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** O v e r f l          - w / U n d e r f l          - w          - **S** **o** **u** **r** **c** **e** P e r m i t 2 P a y m e n t s . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** O v e r f l     - w i s p     - s s i b l e w h e n c     - n v e r t i n g “ a m     - u n t ” t     - “ u i n t 2 5 6 ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 9 **<mark>else</mark>** <mark>permit2TransferFrom(token,</mark> <mark>payer,</mark> <mark>recipient,</mark> **<mark>uint160</mark>** <mark>(amount));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 0


**7** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **6** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s l i n e w    - u l d t h r    - w i n c a s e “ p a t h ” h a s l e s s t h a n t w    - e l e m e n t s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r r e v e r t i n g w i t h a m e a n i n g f u l e r r     - r i n s u c h a c a s e .


~~<mark>�</mark>~~ <mark>�</mark>

2 6 <mark>UniswapV2Library.pairAndToken0For(V2_FACTORY,</mark> <mark>PAIR_INIT_CODE_HASH,</mark>

_<mark>�→</mark>_ <mark>path[0],</mark> <mark>path[1]);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **7** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** O v e r f l         - w / U n d e r f l         - w         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** U n d e r f l    - w w    - u l d b e p    - s s i b l e h e r e u n l e s s t h e p r e v i    - u s l i n e i m p l i c i t l y c h e c k e d


t h e “ p a t h ” l e n g t h . S u c h i m p l i c i t d e p e n d e n c i e s m a k e c        - d e m        - r e e r r        - r        - p r        - n e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r e x p l i c i t l y p e r f     - r m i n g a l l n e c e s s a r y c h e c k s .


~~<mark>�</mark>~~ <mark>�</mark>

2 7 **<mark>for</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>i;</mark> <mark>i</mark> <mark><</mark> <mark>path.</mark> **<mark>length</mark>** <mark>-</mark> <mark>1;</mark> <mark>i++)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 1


**C** **V** **F** **-** **2** **5** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** P a y m e n t s . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e s e f u n c t i    - n d    - n ’ t h a n d l e s p e c i a l r e c i p i e n t a d d r e s s e s s u c h a s


“ M S G _ S E N D E R ”        - r “ A D D R E S S _ T H I S ” .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r h a n d l i n g t h e m .


~~<mark>�</mark>~~ <mark>�</mark>

2 4 **<mark>function</mark>** <mark>pay(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** **<mark>value</mark>** <mark>)</mark>

_<mark>�→</mark>_ **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

3 6 **<mark>function</mark>** <mark>payPortion(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** <mark>bips)</mark>

_<mark>�→</mark>_ **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

5 0 **<mark>function</mark>** <mark>sweep(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ <mark>amountMinimum)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

6 3 **<mark>function</mark>** <mark>sweepERC721(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** <mark>id)</mark>

_<mark>�→</mark>_ **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

6 7 **<mark>function</mark>** <mark>sweepERC1155(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** <mark>id,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>amount)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

7 1 **<mark>function</mark>** <mark>wrapETH(</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** <mark>amount)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

8 3 **<mark>function</mark>** <mark>unwrapWETH9(</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** <mark>amountMinimum)</mark>

_<mark>�→</mark>_ **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **1** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** P a y m e n t s . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** U n l i k e t h e “ s w e e p ” f u n c t i    - n t h i s f u n c t i    - n t r e a t s t h e p a s s e d a m    - u n t a s a n


e x a c t a m     - u n t t     - b e t r a n s f e r r e d r a t h e r t h a n a s a m i n i m u m .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r n     - t u s e d “ s w e e p ” w     - r d h e r e t     - a v     - i d c     - n f u s i     - n .


~~<mark>�</mark>~~ <mark>�</mark>

6 7 **<mark>function</mark>** <mark>sweepERC1155(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** <mark>id,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>amount)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 2


**C** **V** **F** **-** **3** **2** **.** **I** **N** **F** **O**


          - **C** **a** **t** **e** **g** **o** **r** **y** F l a w          - **S** **o** **u** **r** **c** **e** P a y m e n t s . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e r e t u r n e d v a l u e i s i g n     - r e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r e x p l i c i t l y r e q u i r i n g t h e r e t u r n e d v a l u e t      - b e t r u e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _W_ _E_ _T_ _H_ _a_ _l_ _w_ _a_ _y_ _s_ _r_ _e_ _v_ _e_ _r_ _t_ _s_ _o_ _n_ _a_ _b_ _a_ _d_ _t_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _a_ _n_ _d_ _n_ _e_ _v_ _e_ _r_ _r_ _e_ _t_ _u_ _r_ _n_ _s_ _f_ _a_ _l_ _s_ _e_ _._


~~<mark>�</mark>~~ <mark>�</mark>

7 9 <mark>IWETH9(Constants.WETH9).</mark> **<mark>transfer</mark>** <mark>(recipient,</mark> <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **7** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** V 3 S w a p R          - u t e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s a l l     - c a t e s a n e w b y t e s a r r a y a n d c     - p i e s t h e r e m a i n i n g p a t h i n t     - i t . T h i s


i s s u b               - p t i m a l .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r m      - d i f y i n g t h e e x i s t i n g a r r a y i n p l a c e .


~~<mark>�</mark>~~ <mark>�</mark>

1 0 5 <mark>path</mark> <mark>=</mark> <mark>path.skipToken();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **6** **7** **.** **I** **N** **F** **O**


          - **C** **a** **t** **e** **g** **o** **r** **y** O v e r f l          - w / U n d e r f l          - w          - **S** **o** **u** **r** **c** **e** V 3 P a t h . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** U n d e r f l     - w i s p     - s s i b l e h e r e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r u s i n g s a f e m a t h .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _G_ _i_ _v_ _e_ _n_ _t_ _h_ _a_ _t_ _s_ _k_ _i_ _p_ _T_ _o_ _k_ _e_ _n_ _i_ _s_ _o_ _n_ _l_ _y_ _c_ _a_ _l_ _l_ _e_ _d_ _w_ _h_ _e_ _n_ _h_ _a_ _s_ _M_ _u_ _l_ _t_ _i_ _p_ _l_ _e_ _P_ _o_ _o_ _l_ _s_ _=_ _=_ _t_ _r_ _u_ _e_ _t_ _h_ _i_ _s_


_o_ _v_ _e_ _r_ _f_ _l_ _o_ _w_ _c_ _a_ _n_ _n_ _e_ _v_ _e_ _r_ _o_ _c_ _c_ _u_ _r_ _._


~~<mark>�</mark>~~ <mark>�</mark>

6 6 **<mark>return</mark>** <mark>path.slice(NEXT_OFFSET,</mark> <mark>path.</mark> **<mark>length</mark>** <mark>-</mark> <mark>NEXT_OFFSET);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 3


**C** **V** **F** **-** **6** **9** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** B y t e s L i b . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e s e c    - n d i t i    - n s m a y n e v e r b e t r u e, a s S    - l i d i t y 0 . 8 . 0 + a u t    - m a t i c a l l y p e r    

f        - r m s        - v e r f l        - w c h e c k s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r w r a p p i n g t h e s e c     - n d i t i     - n s i n t     - a n “ u n c h e c k e d ” b l     - c k .


~~<mark>�</mark>~~ <mark>�</mark>

2 0 **<mark>if</mark>** <mark>(_length</mark> <mark>+</mark> <mark>31</mark> <mark><</mark> <mark>_length)</mark> **<mark>revert</mark>** <mark>SliceOverflow();</mark>
**<mark>if</mark>** <mark>(_start</mark> <mark>+</mark> <mark>_length</mark> <mark><</mark> <mark>_start)</mark> **<mark>revert</mark>** <mark>SliceOverflow();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

7 6 **<mark>if</mark>** <mark>(_start</mark> <mark>+</mark> <mark>20</mark> <mark><</mark> <mark>_start)</mark> **<mark>revert</mark>** <mark>ToAddressOverflow();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

8 8 **<mark>if</mark>** <mark>(_start</mark> <mark>+</mark> <mark>3</mark> <mark><</mark> <mark>_start)</mark> **<mark>revert</mark>** <mark>ToUint24Overflow();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **8** **0** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** D i s p a t c h e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** A l i n e a r c h a i n    - f c    - n d i t i    - n a l s t a t e m e n t s i s i n e f f i c i e n t .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r u s i n g a t r e e     - f c     - n d i t i     - n a l s t a t e m e n t s : i f ( c     - m m e n t < . . . ) { i f


( c        - m m a n d < . . . ) { . . . } e l s e { . . . } e l s e { i f ( c        - m m a n d < . . . ) { . . . } e l s e { . . . } }


~~<mark>�</mark>~~ <mark>�</mark>

3 3 **<mark>if</mark>** <mark>(command</mark> <mark>==</mark> <mark>Commands.PERMIT2_PERMIT)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

3 8 <mark>}</mark> **<mark>else</mark>** **<mark>if</mark>** <mark>(command</mark> <mark>==</mark> <mark>Commands.PERMIT2_PERMIT_BATCH)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 3 <mark>}</mark> **<mark>else</mark>** **<mark>if</mark>** <mark>(command</mark> <mark>==</mark> <mark>Commands.PERMIT2_TRANSFER_FROM)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 6 <mark>}</mark> **<mark>else</mark>** **<mark>if</mark>** <mark>(command</mark> <mark>==</mark> <mark>Commands.PERMIT2_TRANSFER_FROM_BATCH)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 4


**C** **V** **F** **-** **8** **1** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** D i s p a t c h e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** D e c    - d i n g a s i n g l e b y t e s a r r a y f r    - m a b y t e s a r r a y l    -    - k s l i k e w a s t e    - f g a s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r u s i n g “ i n p u t s ” a s i s .


~~<mark>�</mark>~~ <mark>�</mark>

3 4 <mark>(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** **<mark>data</mark>** <mark>)</mark> <mark>=</mark> <mark>abi.decode(inputs,</mark> <mark>(</mark> **<mark>bytes</mark>** <mark>));</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

3 9 <mark>(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** **<mark>data</mark>** <mark>)</mark> <mark>=</mark> <mark>abi.decode(inputs,</mark> <mark>(</mark> **<mark>bytes</mark>** <mark>));</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 7 <mark>(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** **<mark>data</mark>** <mark>)</mark> <mark>=</mark> <mark>abi.decode(inputs,</mark> <mark>(</mark> **<mark>bytes</mark>** <mark>));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 5


**8** **M** **o** **d** **e** **r** **a** **t** **e** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **4** **8** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** F l a w         - **S** **o** **u** **r** **c** **e** R e w a r d s C         - l l e c t         - r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e r e t u r n e d v a l u e i s i g n    - r e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r e x p l i c i t l y c h e c k i n g t h a t t h e r e t u r n e d v a l u e i s t r u e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _G_ _i_ _v_ _e_ _n_ _t_ _h_ _a_ _t_ _s_ _k_ _i_ _p_ _T_ _o_ _k_ _e_ _n_ _i_ _s_ _o_ _n_ _l_ _y_ _c_ _a_ _l_ _l_ _e_ _d_ _w_ _h_ _e_ _n_ _h_ _a_ _s_ _M_ _u_ _l_ _t_ _i_ _p_ _l_ _e_ _P_ _o_ _o_ _l_ _s_ _=_ _=_ _t_ _r_ _u_ _e_ _t_ _h_ _i_ _s_


_o_ _v_ _e_ _r_ _f_ _l_ _o_ _w_ _c_ _a_ _n_ _n_ _e_ _v_ _e_ _r_ _o_ _c_ _c_ _u_ _r_ _._


~~<mark>�</mark>~~ <mark>�</mark>

3 0 <mark>looksRareToken.</mark> **<mark>transfer</mark>** <mark>(routerRewardsDistributor,</mark> **<mark>balance</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **6** **3** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** O v e r f l         - w / U n d e r f l         - w         - **S** **o** **u** **r** **c** **e** V 3 P a t h . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** U n d e r f l    - w i s p    - s s i b l e h e r e .


~~<mark>�</mark>~~ <mark>�</mark>

3 7 **<mark>return</mark>** <mark>((path.</mark> **<mark>length</mark>** <mark>-</mark> <mark>ADDR_SIZE)</mark> <mark>/</mark> <mark>NEXT_OFFSET);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **7** **5** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** R         - u t e r C a l l b a c k s . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** A c c    - r d i n g t    - t h e E I P    - 1 6 5 s t a n d a r d, t h i s f u n c t i    - n s h    - u l d r e t u r n t r u e f    - r i n t e r    

f a c e I d = 0 × 0 1 f f c 9 a 7 w h i c h i s t h e E I P        - 1 6 5 i n t e r f a c e I D .


~~<mark>�</mark>~~ <mark>�</mark>

2 4 **<mark>function</mark>** <mark>supportsInterface(</mark> **<mark>bytes4</mark>** <mark>interfaceId)</mark> **<mark>external</mark>** **<mark>pure</mark>** **<mark>returns</mark>**

_<mark>�→</mark>_ <mark>(</mark> **<mark>bool</mark>** <mark>)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 6


**9** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **1** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e    - f t h i s v a r i a b l e s h    - u l d b e “ I U n i s w a p V 2 F a c t    - r y ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _M_ _o_ _s_ _t_ _o_ _f_ _t_ _h_ _e_ _”_ _b_ _a_ _d_ _d_ _a_ _t_ _a_ _t_ _y_ _p_ _e_ _”_ _c_ _h_ _a_ _n_ _g_ _e_ _s_ _e_ _i_ _t_ _h_ _e_ _r_ _i_ _n_ _c_ _r_ _e_ _a_ _s_ _e_ _g_ _a_ _s_ _o_ _r_ _a_ _r_ _e_ _i_ _n_ _c_ _o_ _m_ _-_


_p_ _a_ _t_ _i_ _b_ _l_ _e_ _w_ _i_ _t_ _h_ _t_ _h_ _e_ _d_ _a_ _t_ _a_ _t_ _y_ _p_ _e_ _s_ _t_ _h_ _a_ _t_ _w_ _e_ _u_ _s_ _e_ _i_ _n_ _i_ _m_ _p_ _o_ _r_ _t_ _e_ _d_ _l_ _i_ _b_ _r_ _a_ _r_ _i_ _e_ _s_ _f_ _r_ _o_ _m_ _o_ _t_ _h_ _e_ _r_ _u_ _n_ _i_ _s_ _w_ _a_ _p_ _v_ _e_ _r_ _s_ _i_ _o_ _n_ _s_


_-_ _w_ _e_ _u_ _s_ _e_ _a_ _d_ _d_ _r_ _e_ _s_ _s_ _i_ _n_ _t_ _h_ _o_ _s_ _e_ _._


~~<mark>�</mark>~~ <mark>�</mark>

1 1 **<mark>address</mark>** **<mark>internal</mark>** <mark>immutable</mark> <mark>V2_FACTORY;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** R e a d a b i l i t y         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** U P P E R _ C A S E i s n    - r m a l l y u s e d f    - r c    - n s t a n t s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C    - n s i d e r u s i n g c a m e l C a s e .


~~<mark>�</mark>~~ <mark>�</mark>

1 2 **<mark>bytes32</mark>** **<mark>internal</mark>** <mark>immutable</mark> <mark>PAIR_INIT_CODE_HASH;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e e r r    - r s c    - u l d b e m a k e m    - r e u s e f u l b y a d d i n g s    - m e p a r a m e t e r s


t        - t h e m, s u c h a s t h e r e c e i v e d a n d t h e d e s i r e d a m        - u n t s .


~~<mark>�</mark>~~ <mark>�</mark>

1 4 <mark>error</mark> <mark>V2TooLittleReceived();</mark>
<mark>error</mark> <mark>V2TooMuchRequested();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 7


**C** **V** **F** **-** **4** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ v 2 F a c t     - r y ” a r g u m e n t s h     - u l d b e “ I U n i s w a p V 2 F a c t     - r y ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 7 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>v2Factory,</mark> **<mark>bytes32</mark>** <mark>pairInitCodeHash,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>permit2)</mark> <mark>Permit2Payments(permit2)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ p a t h ” a r g u m e n t s h     - u l d b e “ I E R C 2 0 [ ] ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 2 **<mark>function</mark>** <mark>_v2Swap(</mark> **<mark>address</mark>** <mark>[]</mark> **<mark>memory</mark>** <mark>path,</mark> **<mark>address</mark>** <mark>recipient)</mark> **<mark>private</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 6 **<mark>function</mark>** <mark>v2SwapExactInput(</mark> **<mark>uint256</mark>** <mark>amountOutMin,</mark> **<mark>address</mark>** <mark>[]</mark> **<mark>memory</mark>**

_<mark>�→</mark>_ <mark>path,</mark> **<mark>address</mark>** <mark>recipient)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

5 8 **<mark>address</mark>** <mark>[]</mark> **<mark>memory</mark>** <mark>path,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **8** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e e x p r e s s i    - n “ p a t h . l e n g t h    - 1 ” i s c a l c u l a t e d    - n e v e r y l    -    - p i t e r a t i    - n .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r c a l c u l a t i n g     - n c e a n d r e u s i n g .


~~<mark>�</mark>~~ <mark>�</mark>

2 7 **<mark>for</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>i;</mark> <mark>i</mark> <mark><</mark> <mark>path.</mark> **<mark>length</mark>** <mark>-</mark> <mark>1;</mark> <mark>i++)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 8


**C** **V** **F** **-** **9** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** R e a d a b i l i t y         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e “ i ” v a r i a b l e i s i m p l i c i t l y i n i t i a l i z e d w i t h z e r    - v a l u e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r i n i t i a l i z i n g e x p l i c i t l y f     - r r e a d a b i l i t y .


~~<mark>�</mark>~~ <mark>�</mark>

2 7 **<mark>for</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>i;</mark> <mark>i</mark> <mark><</mark> <mark>path.</mark> **<mark>length</mark>** <mark>-</mark> <mark>1;</mark> <mark>i++)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **0** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e e x p r e s s i    - n “ p a t h . l e n g t h    - 2 ” i s c a l c u l a t e d    - n e v e r y l    -    - p i t e r a t i    - n .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r c a l c u l a t i n g     - n c e b e f     - r e t h e l     -     - p .


~~<mark>�</mark>~~ <mark>�</mark>

3 7 <mark>(nextPair,</mark> <mark>token0)</mark> <mark>=</mark> <mark>i</mark> <mark><</mark> <mark>path.</mark> **<mark>length</mark>** <mark>-</mark> <mark>2</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **1** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e s e l i n e s w i l l t h r    - w i n c a s e “ p a t h ” i s e m p t y .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r r e v e r t i n g w i t h a m e a n i n g f u l e r r     - r i n s u c h a c a s e .


~~<mark>�</mark>~~ <mark>�</mark>

4 7 **<mark>uint256</mark>** <mark>balanceBefore</mark> <mark>=</mark> <mark>IERC20(path[path.</mark> **<mark>length</mark>** <mark>-</mark> <mark>1]).balanceOf(</mark>

_<mark>�→</mark>_ <mark>recipient);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

6 6 <mark>payOrPermit2Transfer(path[0],</mark> <mark>payer,</mark> <mark>pair,</mark> <mark>amountIn);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 9


**C** **V** **F** **-** **1** **2** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** V 2 S w a p R         - u t e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e e x p r e s s i    - n “ p a t h [ p a t h . l e n g t h    - 1 ] ” i s c a l c u l a t e d t w i c e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r c a l c u l a t i n g     - n c e a n d r e u s i n g .


~~<mark>�</mark>~~ <mark>�</mark>

4 7 **<mark>uint256</mark>** <mark>balanceBefore</mark> <mark>=</mark> <mark>IERC20(path[path.</mark> **<mark>length</mark>** <mark>-</mark> <mark>1]).balanceOf(</mark>

_<mark>�→</mark>_ <mark>recipient);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

5 1 **<mark>uint256</mark>** <mark>amountOut</mark> <mark>=</mark> <mark>IERC20(path[path.</mark> **<mark>length</mark>** <mark>-</mark> <mark>1]).balanceOf(</mark>

_<mark>�→</mark>_ <mark>recipient)</mark> <mark>-</mark> <mark>balanceBefore;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **3** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** U n i s w a p V 2 L i b r a r y . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** S p e c i f y i n g a n u n b    - u n d e d c    - m p i l e r v e r s i    - n s r a n g e i s a b a d p r a c t i c e a s    - n e


c a n n     - t g u a r a n t e e c     - m p a t i b i l i t y w i t h f u t u r e m a j     - r v e r s i     - n s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r s p e c i f y i n g a s “ ^ 0 . 8 . 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.5.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 0


**C** **V** **F** **-** **1** **4** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** U n i s w a p V 2 L i b r a r y . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ f a c t     - r y ” a r g u m e n t s h     - u l d b e “ I U n i s w a p V 2 F a c t     - r y ”,


t h e t y p e        - f t h e “ t        - k e n A ” a n d “ t        - k e n B ” a r g u m e n t s s h        - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 2 **<mark>function</mark>** <mark>pairFor(</mark> **<mark>address</mark>** <mark>factory,</mark> **<mark>bytes32</mark>** <mark>initCodeHash,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>tokenA,</mark> **<mark>address</mark>** <mark>tokenB)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

2 2 **<mark>function</mark>** <mark>pairAndToken0For(</mark> **<mark>address</mark>** <mark>factory,</mark> **<mark>bytes32</mark>** <mark>initCodeHash,</mark>

_<mark>�→</mark>_ **<mark>address</mark>** <mark>tokenA,</mark> **<mark>address</mark>** <mark>tokenB)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

3 2 **<mark>function</mark>** <mark>pairForPreSorted(</mark> **<mark>address</mark>** <mark>factory,</mark> **<mark>bytes32</mark>** <mark>initCodeHash,</mark>

_<mark>�→</mark>_ **<mark>address</mark>** <mark>token0,</mark> **<mark>address</mark>** <mark>token1)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 1 **<mark>function</mark>** <mark>pairAndReservesFor(</mark> **<mark>address</mark>** <mark>factory,</mark> **<mark>bytes32</mark>** <mark>initCodeHash,</mark>

_<mark>�→</mark>_ **<mark>address</mark>** <mark>tokenA,</mark> **<mark>address</mark>** <mark>tokenB)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **5** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** U n i s w a p V 2 L i b r a r y . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e r e t u r n t y p e s h     - u l d b e “ I U n i s w a p V 2 P a i r ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 5 **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>pair)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

3 5 **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>pair)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **6** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** U n i s w a p V 2 L i b r a r y . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e s     - f t h e r e t u r n e d v a l u e s s h     - u l d b b e “ I U n i s w a p V 2 P a i r ” a n d


“ I E R C 2 0 ” r e s p e c t i v e l y .


~~<mark>�</mark>~~ <mark>�</mark>

2 5 **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>pair,</mark> **<mark>address</mark>** <mark>token0)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 1


**C** **V** **F** **-** **1** **7** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** U n i s w a p V 2 L i b r a r y . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ p a i r ” r e t u r n e d v a l u e s h     - u l d b e “ I U n i s w a p V 2 P a i r ” .


~~<mark>�</mark>~~ <mark>�</mark>

4 4 **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>pair,</mark> **<mark>uint256</mark>** <mark>reserveA,</mark> **<mark>uint256</mark>** <mark>reserveB)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **8** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** U n i s w a p V 2 L i b r a r y . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e v a l u e s 9 9 7 a n d 1 0 0 0 s h     - u l d b e n a m e d c     - n s t a n t s .


~~<mark>�</mark>~~ <mark>�</mark>

5 9 **<mark>uint256</mark>** <mark>amountInWithFee</mark> <mark>=</mark> <mark>amountIn</mark> <mark>*</mark> <mark>997;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

6 1 **<mark>uint256</mark>** <mark>denominator</mark> <mark>=</mark> <mark>reserveIn</mark> <mark>*</mark> <mark>1000</mark> <mark>+</mark> <mark>amountInWithFee;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

7 2 **<mark>uint256</mark>** <mark>numerator</mark> <mark>=</mark> <mark>reserveIn</mark> <mark>*</mark> <mark>amountOut</mark> <mark>*</mark> <mark>1000;</mark>
**<mark>uint256</mark>** <mark>denominator</mark> <mark>=</mark> <mark>(reserveOut</mark> <mark>-</mark> <mark>amountOut)</mark> <mark>*</mark> <mark>997;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **9** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** U n i s w a p V 2 L i b r a r y . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s l i n e s e e m s t    - s i m u l a t e r    - u n d i n g u p b y j u s t i n c r e m e n t i n g t h e r e s u l t .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r d     - i n g p r     - p e r r     - u n d i n g u p .


~~<mark>�</mark>~~ <mark>�</mark>

7 4 <mark>amountIn</mark> <mark>=</mark> <mark>(numerator</mark> <mark>/</mark> <mark>denominator)</mark> <mark>+</mark> <mark>1;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 2


**C** **V** **F** **-** **2** **0** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** U n i s w a p V 2 L i b r a r y . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ f a c t     - r y ” a r g u m e n t s h     - u l d b e “ I U n i s w a p V 2 F a c t     - r y ” .


T h e t y p e     - f t h e “ p a t h ” a r g u m e n t s h     - u l d b e “ I E R C 2 0 [ ] ” .


~~<mark>�</mark>~~ <mark>�</mark>

7 8 **<mark>function</mark>** <mark>getAmountInMultihop(</mark> **<mark>address</mark>** <mark>factory,</mark> **<mark>bytes32</mark>** <mark>initCodeHash,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>amountOut,</mark> **<mark>address</mark>** <mark>[]</mark> **<mark>memory</mark>** <mark>path)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **1** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** U n i s w a p V 2 L i b r a r y . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ p a i r ” r e t u r n e d v a l u e s h     - u l d b e “ I U n i s w a p V 2 P a i r ” .


~~<mark>�</mark>~~ <mark>�</mark>

8 1 **<mark>returns</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>amount,</mark> **<mark>address</mark>** <mark>pair)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **2** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d n a m i n g         - **S** **o** **u** **r** **c** **e** U n i s w a p V 2 L i b r a r y . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e s e m a n t i c s    - f t h e r e t u r n e d v a l u e s i s u n c l e a r .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r g i v i n g t h e r e t u r n e d v a l u e s m     - r e s p e c i f i c n a m e s s u c h a s


“ a m       - u n t I n ” a n d “ f i r s t P a i r ”       - r d e s c r i b i n g t h e m i n t h e d       - c u m e n t a t i       - n c       - m m e n t .


~~<mark>�</mark>~~ <mark>�</mark>

8 1 **<mark>returns</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>amount,</mark> **<mark>address</mark>** <mark>pair)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 3


**C** **V** **F** **-** **2** **3** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** P a y m e n t s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e e r r     - r s c     - u l d b e m a d e m     - r e u s e f u l b y a d d i n g s     - m e p a r a m e     

t e r s t        - t h e m, s u c h a s t h e t        - k e n a d d r e s s, t h e d e s i r e d t        - k e n        - r e t h e r b a l a n c e,        - r t h e b i p s


p a s s e d .


~~<mark>�</mark>~~ <mark>�</mark>

1 5 <mark>error</mark> <mark>InsufficientToken();</mark>
<mark>error</mark> <mark>InsufficientETH();</mark>
<mark>error</mark> <mark>InvalidBips();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **4** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** P a y m e n t s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ t     - k e n ” a r g u m e n t s h     - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 4 **<mark>function</mark>** <mark>pay(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** **<mark>value</mark>** <mark>)</mark>

_<mark>�→</mark>_ **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

3 6 **<mark>function</mark>** <mark>payPortion(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** <mark>bips)</mark>

_<mark>�→</mark>_ **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

5 0 **<mark>function</mark>** <mark>sweep(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ <mark>amountMinimum)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **6** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** P a y m e n t s . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** R e v e r t i n g i n c a s e “ b i p s ” i s z e r    - l    -    - k s    - d d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r d     - i n g n     - t h i n g i n s u c h a c a s e .


~~<mark>�</mark>~~ <mark>�</mark>

3 7 **<mark>if</mark>** <mark>(bips</mark> <mark>==</mark> <mark>0</mark> <mark>||</mark> <mark>bips</mark> <mark>></mark> <mark>10_000)</mark> **<mark>revert</mark>** <mark>InvalidBips();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 4


**C** **V** **F** **-** **2** **7** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** P a y m e n t s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h i s c     - n s t a n t m u s t b e n a m e d .


~~<mark>�</mark>~~ <mark>�</mark>

3 7 **<mark>if</mark>** <mark>(bips</mark> <mark>==</mark> <mark>0</mark> <mark>||</mark> <mark>bips</mark> <mark>></mark> <mark>10_000)</mark> **<mark>revert</mark>** <mark>InvalidBips();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **8** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** P a y m e n t s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** B r a c k e t s a r e r e d u n d a n t .


~~<mark>�</mark>~~ <mark>�</mark>

4 0 **<mark>uint256</mark>** <mark>amount</mark> <mark>=</mark> <mark>(</mark> **<mark>balance</mark>** <mark>*</mark> <mark>bips)</mark> <mark>/</mark> <mark>FEE_BIPS_BASE;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 4 **<mark>uint256</mark>** <mark>amount</mark> <mark>=</mark> <mark>(</mark> **<mark>balance</mark>** <mark>*</mark> <mark>bips)</mark> <mark>/</mark> <mark>FEE_BIPS_BASE;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **9** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** P a y m e n t s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ t     - k e n ” a r g u m e n t s h     - u l d b e “ I E R C 7 2 1 ” .


~~<mark>�</mark>~~ <mark>�</mark>

6 3 **<mark>function</mark>** <mark>sweepERC721(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** <mark>id)</mark>

_<mark>�→</mark>_ **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **0** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** P a y m e n t s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ t     - k e n ” a r g u m e n t s h     - u l d b e “ I E R C 1 1 5 5 ” .


~~<mark>�</mark>~~ <mark>�</mark>

6 7 **<mark>function</mark>** <mark>sweepERC1155(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>** <mark>id,</mark>

_<mark>�→</mark>_ **<mark>uint256</mark>** <mark>amount)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 5


**C** **V** **F** **-** **3** **3** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s a r g u m e n t s h     - u l d b b e “ P e r m i t ”     - r a n i n t e r f a c e e x     

t r a c t e d f r        - m i t .


~~<mark>�</mark>~~ <mark>�</mark>

1 7 **<mark>address</mark>** <mark>permit2,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **4** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e s     - f t h e s e a r g u m e n t s c     - u l d b e m     - r e s p e c i f i c .


~~<mark>�</mark>~~ <mark>�</mark>

1 8 **<mark>address</mark>** <mark>routerRewardsDistributor,</mark>
**<mark>address</mark>** <mark>looksRareRewardsDistributor,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **5** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s a r g u m e n t s h     - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 0 **<mark>address</mark>** <mark>looksRareToken,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **6** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s a r g u m e n t s h     - u l d b e “ I U n i s w a p V 2 F a c t     - r y ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 1 **<mark>address</mark>** <mark>v2Factory,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 6


**C** **V** **F** **-** **3** **7** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s a r g u m e n t s h     - u l d b e “ I U n i s w a p V 3 F a c t     - r y ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 2 **<mark>address</mark>** <mark>v3Factory,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **8** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** D         - c u m e n t a t i         - n         - **S** **o** **u** **r** **c** **e** R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t i s a g     -     - d p r a c t i c e t     - p u t a c     - m m e n t i n t     - a n e m p t y b l     - c k t     - e x p l a i n


w h y t h e b l    - c k i s e m p t y .


~~<mark>�</mark>~~ <mark>�</mark>

2 8 <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

6 9 <mark>receive()</mark> **<mark>external</mark>** **<mark>payable</mark>** <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **9** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** R         - u t e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** H a v i n g a s e p a r a t e a r r a y s f    - r c    - m m a n d    - p c    - d e s a n d c    - m m a n d a r g u m e n t s i s


i n e f f i c i e n t .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r p a c k i n g i n t     - a s i n g l e b y t e s a r r a y, a n d u s e s l i c e s t     - e x t r a c t


p     - r t i     - n s     - f s a i d a r r a y w i t h     - u t c     - p y i n g .


~~<mark>�</mark>~~ <mark>�</mark>

4 0 **<mark>function</mark>** <mark>execute(</mark> **<mark>bytes</mark>** <mark>calldata</mark> <mark>commands,</mark> **<mark>bytes</mark>** <mark>[]</mark> <mark>calldata</mark> <mark>inputs)</mark>

_<mark>�→</mark>_ **<mark>public</mark>** **<mark>payable</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 7


**C** **V** **F** **-** **4** **1** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n v e r s i     - n t     - “ u i n t 2 5 6 ” i s r e d u n d a n t, a s c     - m p i l e r w     - u l d p e r f     - r m i t


a u t      - m a t i c a l l y .


~~<mark>�</mark>~~ <mark>�</mark>

4 9 **<mark>uint256</mark>** <mark>commandType</mark> <mark>=</mark> **<mark>uint256</mark>** <mark>(</mark> **<mark>uint8</mark>** <mark>(command</mark> <mark>&</mark> <mark>Commands.</mark>

_<mark>�→</mark>_ <mark>COMMAND_TYPE_MASK));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **2** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** C         - m m a n d s . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e l i s t    - f c    - m m a n d s l a c k f l    - w c    - n t r    - l f a c i l i t i e s t h a t w    - u l d s i g n i f i c a n t l y e x    

t e n d c a p a b i l i t i e s        - f t h e c        - m m a n d s l a n g u a g e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r a d d i n g c     - m m a n d s     - r f l a g s t     - e x e c u t e c     - m m a n d     - n l y i f t h e


p r e v i     - u s c     - m m a n d w a s s u c c e s s f u l / u n s u c c e s s f u l, c     - m m a n d s t     - j u m p t     - j u m p t     - a n     - t h e r


p     - s i t i     - n i n t h e p r     - g r a m . C     - m m a n d t     - s u c c e e d     - n l y w h e n t h e c u r r e n t b a l a n c e i n a c e r t a i n


t        - k e n i s i n c e r t a i n r a n g e e t c .


~~<mark>�</mark>~~ <mark>�</mark>

6 **<mark>library</mark>** <mark>Commands</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 8


**C** **V** **F** **-** **4** **3** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** C         - m m a n d s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h i s l i s t     - f c     - m m a n d s c     - u l d b e r e p l a c e d b y a e n u m f     - r a u t     - m a t i c n u m     

b e r i n g .


~~<mark>�</mark>~~ <mark>�</mark>

1 1 **<mark>uint256</mark>** **<mark>constant</mark>** <mark>PERMIT2_PERMIT</mark> <mark>=</mark> <mark>0x00;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** **<mark>TRANSFER</mark>** <mark>=</mark> <mark>0x01;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>V3_SWAP_EXACT_IN</mark> <mark>=</mark> <mark>0x02;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>V3_SWAP_EXACT_OUT</mark> <mark>=</mark> <mark>0x03;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>V2_SWAP_EXACT_IN</mark> <mark>=</mark> <mark>0x04;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>V2_SWAP_EXACT_OUT</mark> <mark>=</mark> <mark>0x05;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>SEAPORT</mark> <mark>=</mark> <mark>0x06;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>WRAP_ETH</mark> <mark>=</mark> <mark>0x07;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>UNWRAP_WETH</mark> <mark>=</mark> <mark>0x08;</mark>

2 0 **<mark>uint256</mark>** **<mark>constant</mark>** <mark>SWEEP</mark> <mark>=</mark> <mark>0x09;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>NFTX</mark> <mark>=</mark> <mark>0x0a;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>LOOKS_RARE_721</mark> <mark>=</mark> <mark>0x0b;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>X2Y2_721</mark> <mark>=</mark> <mark>0x0c;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>LOOKS_RARE_1155</mark> <mark>=</mark> <mark>0x0d;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>X2Y2_1155</mark> <mark>=</mark> <mark>0x0e;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>FOUNDATION</mark> <mark>=</mark> <mark>0x0f;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>PAY_PORTION</mark> <mark>=</mark> <mark>0x10;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>SWEEP_ERC721</mark> <mark>=</mark> <mark>0x11;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>SUDOSWAP</mark> <mark>=</mark> <mark>0x12;</mark>

3 0 **<mark>uint256</mark>** **<mark>constant</mark>** <mark>NFT20</mark> <mark>=</mark> <mark>0x13;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>OWNERSHIP_CHECK_721</mark> <mark>=</mark> <mark>0x14;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>OWNERSHIP_CHECK_1155</mark> <mark>=</mark> <mark>0x15;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>CRYPTOPUNKS</mark> <mark>=</mark> <mark>0x16;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>PERMIT2_TRANSFER_FROM</mark> <mark>=</mark> <mark>0x17;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>PERMIT2_TRANSFER_FROM_BATCH</mark> <mark>=</mark> <mark>0x18;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>PERMIT2_PERMIT_BATCH</mark> <mark>=</mark> <mark>0x19;</mark>
**<mark>uint256</mark>** **<mark>constant</mark>** <mark>SWEEP_ERC1155</mark> <mark>=</mark> <mark>0x1a;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 9


**C** **V** **F** **-** **4** **4** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** R e w a r d s C         - l l e c t         - r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e c    - m p i l e r c v e r s i    - n r e q u i r e m e n t s p e c i f i e d h e r e i s i n c    - n s i s t e n t w i t h r e    

q u i r e m e n t s i n     - t h e r f i l e s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C    - n s i d e r c h a n g i n g t    - “ ^ 0 . 8 . 0 ”    - r t    - “ ^ 0 . 8 . 1 7 ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.15;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **5** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** R e w a r d s C         - l l e c t         - r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e    - f t h e s e v a r i a b l e s c    - u l d b e m    - r e s p e c i f i c .


~~<mark>�</mark>~~ <mark>�</mark>

1 5 **<mark>address</mark>** **<mark>public</mark>** <mark>immutable</mark> <mark>routerRewardsDistributor;</mark>
**<mark>address</mark>** **<mark>public</mark>** <mark>immutable</mark> <mark>looksRareRewardsDistributor;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **6** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** R e w a r d s C         - l l e c t         - r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e    - f t h i s v a r i a b l e s h    - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 7 <mark>ERC20</mark> **<mark>public</mark>** <mark>immutable</mark> <mark>looksRareToken;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **7** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** R e w a r d s C         - l l e c t         - r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e a r g u m e n t t y p e s c    - u l d b e m    - r e s p e c i f i c, i n p a r t i c u l a r, t h e t y p e    - f


t h e “ _ l       -       - k s R a r e T       - k e n ” s h       - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 9 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_routerRewardsDistributor,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>_looksRareRewardsDistributor,</mark> **<mark>address</mark>** <mark>_looksRareToken)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 0


**C** **V** **F** **-** **4** **9** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** V 3 S w a p R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e e r r     - r s c     - u l d b e m a d e m     - r e u s e f u l b y a d d i n g s     - m e p a r a m e t e r s


t        - t h e m .


~~<mark>�</mark>~~ <mark>�</mark>

1 6 <mark>error</mark> <mark>InvalidSwap();</mark>
<mark>error</mark> <mark>V3TooLittleReceived();</mark>
<mark>error</mark> <mark>V3TooMuchRequested();</mark>
<mark>error</mark> <mark>V3InvalidAmountOut();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **0** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** V 3 S w a p R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e s e f i e l d s s h     - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 3 **<mark>address</mark>** <mark>token0;</mark>
**<mark>address</mark>** <mark>token1;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **1** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** V 3 S w a p R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s v a r i a b l e s h     - u l d b e “ I U n i s w a p V 3 F a c t     - r y ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 8 **<mark>address</mark>** **<mark>internal</mark>** <mark>immutable</mark> <mark>V3_FACTORY;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **2** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** V 3 S w a p R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** U P P E R _ C A S E i s n     - r m a l l y u s e d f     - r c     - n s t a n t s, c     - n s i d e r u s i n g c a m e l     

C a s e i n s t e a d .


~~<mark>�</mark>~~ <mark>�</mark>

2 8 **<mark>address</mark>** **<mark>internal</mark>** <mark>immutable</mark> <mark>V3_FACTORY;</mark>
**<mark>bytes32</mark>** **<mark>internal</mark>** <mark>immutable</mark> <mark>POOL_INIT_CODE_HASH_V3;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 1


**C** **V** **F** **-** **5** **3** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e          - **S** **o** **u** **r** **c** **e** V 3 S w a p R          - u t e r . s          - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ v 3 F a c t     - r y ” a r g u m e n t s h     - u l d b e “ I U n i s w a p V 3 F a c t     - r y ” .


~~<mark>�</mark>~~ <mark>�</mark>

4 3 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>v3Factory,</mark> **<mark>bytes32</mark>** <mark>poolInitCodeHash)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **5** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** D          - c u m e n t a t i          - n          - **S** **o** **u** **r** **c** **e** V 3 S w a p R          - u t e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s c     - m m e n t s     - u n d s c     - n f u s i n g a n d d     - e s n ’ t e x p l a i n a n y t h i n g .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r e l a b     - r a t i n g m     - r e .


~~<mark>�</mark>~~ <mark>�</mark>

5 2 <mark>//</mark> <mark>because</mark> <mark>exact</mark> <mark>output</mark> <mark>swaps</mark> <mark>are</mark> <mark>executed</mark> <mark>in</mark> <mark>reverse</mark> <mark>order,</mark> <mark>in</mark> <mark>this</mark>

_<mark>�→</mark>_ <mark>case</mark> <mark>tokenOut</mark> <mark>is</mark> <mark>actually</mark> <mark>tokenIn</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **6** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i          - r          - **S** **o** **u** **r** **c** **e** V 3 S w a p R          - u t e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i     - n s h     - u l d r e t u r n t h e a c t u a l     - u t p u t a m     - u n t .


~~<mark>�</mark>~~ <mark>�</mark>

7 4 **<mark>function</mark>** <mark>v3SwapExactInput(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **8** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i          - r          - **S** **o** **u** **r** **c** **e** V 3 S w a p R          - u t e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i     - n s h     - u l d r e t u r n t h e a c t u a l i n p u t a m     - u n t c     - n s u m e d .


~~<mark>�</mark>~~ <mark>�</mark>

1 1 5 **<mark>function</mark>** <mark>v3SwapExactOutput(</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 2


**C** **V** **F** **-** **5** **9** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** O v e r f l          - w / U n d e r f l          - w          - **S** **o** **u** **r** **c** **e** V 3 S w a p R          - u t e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** U n d e r f l     - w i s p     - s s i b l e h e r e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r u s i n g s a f e c      - n v e r s i      - n .


~~<mark>�</mark>~~ <mark>�</mark>

1 2 7 <mark>?</mark> <mark>(</mark> **<mark>uint256</mark>** <mark>(amount0Delta),</mark> **<mark>uint256</mark>** <mark>(-amount1Delta))</mark>
<mark>:</mark> <mark>(</mark> **<mark>uint256</mark>** <mark>(amount1Delta),</mark> **<mark>uint256</mark>** <mark>(-amount0Delta));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **6** **1** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** P r          - c e d u r a l          - **S** **o** **u** **r** **c** **e** V 3 P a t h . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** S p e c i f y i n g a n u n b     - u d e d r a n g e     - f c     - m p i l e r v e r s i     - n s i s a b a d p r a c t i c e a n d


      - n e c a n n      - t g u a r a n t e e c      - m p a t i b i l i t y w i t h f u t u r e m a j      - r v e r s i      - n s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r s p e c i f y i n g a s “ ^ 0 . 6 . 0 | | ^ 0 . 7 . 0 | | ^ 0 . 8 . 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>>=0.6.0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **6** **2** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** V 3 P a t h . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i     - n d     - e s n ’ t c h e c k t h a t “ p a t h . l e n g t h ” i s v a l i d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r a d d i n g a p p r      - p r i a t e c h e c k s .


~~<mark>�</mark>~~ <mark>�</mark>

3 5 **<mark>function</mark>** <mark>numPools(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>path)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>)</mark>

_<mark>�→</mark>_ <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 3


**C** **V** **F** **-** **6** **4** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** V 3 P a t h . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e t     - k e n r e t u r n e d v a l u e s s h     - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

4 5 **<mark>function</mark>** <mark>decodeFirstPool(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>path)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark>

_<mark>�→</mark>_ **<mark>address</mark>** <mark>tokenA,</mark> **<mark>address</mark>** <mark>tokenB,</mark> **<mark>uint24</mark>** <mark>fee)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

5 8 **<mark>function</mark>** <mark>decodeFirstToken(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>path)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark>

_<mark>�→</mark>_ **<mark>address</mark>** <mark>tokenA)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **6** **5** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** V 3 P a t h . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** E a c h    - f t h e s e c a l l s p e r f    - r m a s e p a r a t e l e n g t h c h e c k i n s i d e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r r e f a c t     - r i n g t     - p e r f     - r m     - n l y a s i n g l e c h e c k b e f     - r e t h e c a l l s .


~~<mark>�</mark>~~ <mark>�</mark>

4 6 <mark>tokenA</mark> <mark>=</mark> <mark>path.toAddress(0);</mark>
<mark>fee</mark> <mark>=</mark> <mark>path.toUint24(ADDR_SIZE);</mark>
<mark>tokenB</mark> <mark>=</mark> <mark>path.toAddress(NEXT_OFFSET);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **6** **6** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** V 3 P a t h . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i    - n a l l    - c a t e s a n e w a r r a y a n d c    - p i e s d a t a i n t    - i t . U s i n g t h i s f u n c t i    - n


t        - i t e r a t e t h r        - u g h a p a t h i s i n e f f i c i e n t .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r i t e r a t i n g i n p l a c e .


~~<mark>�</mark>~~ <mark>�</mark>

6 5 **<mark>function</mark>** <mark>skipToken(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>path)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>bytes</mark>**

_<mark>�→</mark>_ **<mark>memory</mark>** <mark>)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 4


**C** **V** **F** **-** **6** **8** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** B y t e s L i b . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e e r r     - r c     - u l d b e m a k e m     - r e u s e f u l b y a d d i n g s     - m e p a r a m e t e r s t     

t h e m .


~~<mark>�</mark>~~ <mark>�</mark>

1 2 <mark>error</mark> <mark>SliceOverflow();</mark>
<mark>error</mark> <mark>SliceOutOfBounds();</mark>
<mark>error</mark> <mark>ToAddressOverflow();</mark>
<mark>error</mark> <mark>ToAddressOutOfBounds();</mark>
<mark>error</mark> <mark>ToUint24Overflow();</mark>
<mark>error</mark> <mark>ToUint24OutOfBounds();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **7** **0** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** B y t e s L i b . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e e x p r e s s i    - n “ _ s t a r t + _ l e n g t h ” i s c a l c u l a t e d t w i c e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r c a l c u l a t i n g     - n c e a n d r e u s i n g .


~~<mark>�</mark>~~ <mark>�</mark>

2 1 **<mark>if</mark>** <mark>(_start</mark> <mark>+</mark> <mark>_length</mark> <mark><</mark> <mark>_start)</mark> **<mark>revert</mark>** <mark>SliceOverflow();</mark>
**<mark>if</mark>** <mark>(_bytes.</mark> **<mark>length</mark>** <mark><</mark> <mark>_start</mark> <mark>+</mark> <mark>_length)</mark> **<mark>revert</mark>** <mark>SliceOutOfBounds();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **7** **1** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** B y t e s L i b . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e e x p r e s s i    - n “ l e n g t h m    - d + 0 × 2 0    - i s z e r    - ( l e m g t h m    - d ) ” i s c a l c u l a t e d t w i c e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r c a l c u l a t i n g     - n c e a n d r e u s i n g .


~~<mark>�</mark>~~ <mark>�</mark>

4 7 <mark>let</mark> <mark>mc</mark> <mark>:=</mark> <mark>add(add(tempBytes,</mark> <mark>lengthmod),</mark> <mark>mul(0x20,</mark> <mark>iszero(lengthmod)</mark>

_<mark>�→</mark>_ <mark>))</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

5 0 **<mark>for</mark>** <mark>{</mark> <mark>let</mark> <mark>cc</mark> <mark>:=</mark> <mark>add(add(add(_bytes,</mark> <mark>lengthmod),</mark> <mark>mul(0x20,</mark> <mark>iszero(</mark>

_<mark>�→</mark>_ <mark>lengthmod))),</mark> <mark>_start)</mark> <mark>}</mark> <mark>lt(mc,</mark> <mark>end)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 5


**C** **V** **F** **-** **7** **2** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** B y t e s L i b . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** U s i n g t h e i d e n t i t y p r e c     - m p i l e t     - c     - p y a m e m     - r y r a n g e w     - u l d b e


c h e a p e r t h a n c     - p y i n g w     - r d b y w     - r d . S e t h e f     - l l     - w i n g a n s w e r f     - r c     - d e e x a m p l e :


h t t p s : / / e t h e r e u m . s t a c k e x c h a n g e . c     - m / a / 7 6 7 6 6


~~<mark>�</mark>~~ <mark>�</mark>

5 0 **<mark>for</mark>** <mark>{</mark> <mark>let</mark> <mark>cc</mark> <mark>:=</mark> <mark>add(add(add(_bytes,</mark> <mark>lengthmod),</mark> <mark>mul(0x20,</mark> <mark>iszero(</mark>

_<mark>�→</mark>_ <mark>lengthmod))),</mark> <mark>_start)</mark> <mark>}</mark> <mark>lt(mc,</mark> <mark>end)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **7** **3** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** B y t e s L i b . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** R i g h t s h i f t w     - u l d b e m     - r e e f f i c i e n t t h a n d i v i s i     - n .


~~<mark>�</mark>~~ <mark>�</mark>

8 1 <mark>tempAddress</mark> <mark>:=</mark> <mark>div(mload(add(add(_bytes,</mark> <mark>0x20),</mark> <mark>_start)),</mark> <mark>0</mark>

_<mark>�→</mark>_ <mark>x1000000000000000000000000)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **7** **4** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** B y t e s L i b . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h i s c     - u l d b e s i m p l i f i e d a s : t e m p \ A d d r e s s : = m l     - a d ( a d d ( a d d ( _ b y t e s,


0 × 1 4 ), _ s t a r t )


~~<mark>�</mark>~~ <mark>�</mark>

8 1 <mark>tempAddress</mark> <mark>:=</mark> <mark>div(mload(add(add(_bytes,</mark> <mark>0x20),</mark> <mark>_start)),</mark> <mark>0</mark>

_<mark>�→</mark>_ <mark>x1000000000000000000000000)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **7** **6** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** D i s p a t c h e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s a r g u m e n t s h     - u l d b e “ P e r m i t 2 ”     - r a n i n t e r f a c e d e r i v e d


f r        - m i t .


~~<mark>�</mark>~~ <mark>�</mark>

1 9 **<mark>address</mark>** <mark>permit2,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 6


**C** **V** **F** **-** **7** **7** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** D i s p a t c h e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s a r g u m e n t s h     - u l d b e “ I U n i s w a p V 2 F a c t     - r y ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 0 **<mark>address</mark>** <mark>v2Factory,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **7** **8** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** D i s p a t c h e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s a r g u m e n t s h     - u l d b e “ I U n i s w a p V 3 F a c t     - r y ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 1 **<mark>address</mark>** <mark>v3Factory,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **7** **9** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** D i s p a t c h e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t i s a g     -     - d p r a c t i c e t     - p u t a c     - m m e n t i n t     - a n e m p t y b l     - c k t     - e x p l a i n


w h y t h e b l    - c k i s e m p t y .


~~<mark>�</mark>~~ <mark>�</mark>

2 4 <mark>)</mark> <mark>V2SwapRouter(v2Factory,</mark> <mark>pairInitCodeHash,</mark> <mark>permit2)</mark> <mark>V3SwapRouter(</mark>

_<mark>�→</mark>_ <mark>v3Factory,</mark> <mark>poolInitCodeHash)</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 7


**C** **V** **F** **-** **8** **2** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** D i s p a t c h e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** S p e c i a l a m     - u n t v a l u e “ C O N T R A C T _ B A L A N C E ” i s n     - t h a n d l e d f     - r d e c     - d e d


a m      - u n t s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r h a n d l i n g i t f     - r a l l a m     - u n t s .


~~<mark>�</mark>~~ <mark>�</mark>

4 5 <mark>permit2TransferFrom(token,</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>,</mark> <mark>recipient,</mark> <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

6 7 <mark>v3SwapExactInput(recipient,</mark> <mark>amountIn,</mark> <mark>amountOutMin,</mark> <mark>path,</mark> <mark>payer);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 1 <mark>Payments.sweepERC1155(token,</mark> <mark>recipient,</mark> <mark>id,</mark> <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 8


**C** **V** **F** **-** **8** **3** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i          - r          - **S** **o** **u** **r** **c** **e** D i s p a t c h e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** S p e c i a l r e c i p i e n t s “ M S G _ S E N D E R ” a n d “ A D D R E S S _ T H I S ” a r e n     - t h a n d l e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r h a n d l i n g t h e m i n a l l c a s e s .


~~<mark>�</mark>~~ <mark>�</mark>

4 5 <mark>permit2TransferFrom(token,</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>,</mark> <mark>recipient,</mark> <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

5 3 <mark>Payments.pay(token,</mark> <mark>recipient,</mark> **<mark>value</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

5 7 <mark>v2SwapExactInput(amountOutMin,</mark> <mark>path,</mark> <mark>recipient);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

6 2 <mark>v2SwapExactOutput(amountOut,</mark> <mark>amountInMax,</mark> <mark>path,</mark> <mark>recipient,</mark> <mark>payer);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

6 7 <mark>v3SwapExactInput(recipient,</mark> <mark>amountIn,</mark> <mark>amountOutMin,</mark> <mark>path,</mark> <mark>payer);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

7 2 <mark>v3SwapExactOutput(recipient,</mark> <mark>amountOut,</mark> <mark>amountInMax,</mark> <mark>path,</mark> <mark>payer);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

9 8 <mark>ICryptoPunksMarket(Constants.CRYPTOPUNKS).transferPunk(recipient</mark>

_<mark>�→</mark>_ <mark>,</mark> <mark>punkId);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 0 4 <mark>Payments.sweep(token,</mark> <mark>recipient,</mark> <mark>amountMin);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 0 7 <mark>Payments.sweepERC721(token,</mark> <mark>recipient,</mark> <mark>id);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 1 <mark>Payments.sweepERC1155(token,</mark> <mark>recipient,</mark> <mark>id,</mark> <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 4 <mark>Payments.wrapETH(recipient,</mark> <mark>amountMin);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 7 <mark>Payments.unwrapWETH9(recipient,</mark> <mark>amountMin);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 2 0 <mark>Payments.payPortion(token,</mark> <mark>recipient,</mark> <mark>bips);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 9


**C** **V** **F** **-** **8** **4** **.** **I** **N** **F** **O**


          - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** D i s p a t c h e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s s h     - u l d b e p e r f     - r m e d     - n l y w h e n r e c i p i e n t ! = t h i s .


~~<mark>�</mark>~~ <mark>�</mark>

1 4 2 **<mark>if</mark>** <mark>(success)</mark> <mark>ERC721(token).safeTransferFrom(</mark> **<mark>address</mark>** <mark>(</mark> **<mark>this</mark>** <mark>),</mark> <mark>recipient</mark>

_<mark>�→</mark>_ <mark>,</mark> <mark>id);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 5 2 **<mark>if</mark>** <mark>(success)</mark> <mark>ERC1155(token).safeTransferFrom(</mark> **<mark>address</mark>** <mark>(</mark> **<mark>this</mark>** <mark>),</mark>

_<mark>�→</mark>_ <mark>recipient,</mark> <mark>id,</mark> <mark>amount,</mark> **<mark>new</mark>** **<mark>bytes</mark>** <mark>(0));</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **8** **5** **.** **I** **N** **F** **O**


          - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e          - **S** **o** **u** **r** **c** **e** P e r m i t 2 P a y m e n t s . s          - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e      - f t h i s v a r i a b l e s h      - u l d b e “ P e r m i t 2 ”      - r a n i n t e r f a c e d e r i v e d


f r          - m i t .


~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>address</mark>** <mark>immutable</mark> <mark>PERMIT2;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **8** **6** **.** **I** **N** **F** **O**


          - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e          - **S** **o** **u** **r** **c** **e** P e r m i t 2 P a y m e n t s . s          - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e a r g u m e n t t y p e s h      - u l d b e “ P e r m i t 2 ”      - r a n i n t e r f a c e d e r i v e d f r      - m


i t .


~~<mark>�</mark>~~ <mark>�</mark>

9 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>permit2)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


4 0


**C** **V** **F** **-** **8** **7** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** P e r m i t 2 P a y m e n t s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e    - f t h e “ t    - k e n ” a r g u m e n t s s h    - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 3 **<mark>function</mark>** <mark>permit2TransferFrom(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>from,</mark> **<mark>address</mark>** <mark>to</mark>

_<mark>�→</mark>_ <mark>,</mark> **<mark>uint160</mark>** <mark>amount)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 7 **<mark>function</mark>** <mark>payOrPermit2Transfer(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>payer,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>recipient,</mark> **<mark>uint256</mark>** <mark>amount)</mark> **<mark>internal</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **8** **9** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** U n i s w a p P         -         - l H e l p e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s i m p    - r t i s n    - t u s e d .


~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>import</mark>** <mark>'@uniswap/v2-core/contracts/interfaces/IUniswapV2Pair.sol';</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **9** **0** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** U n i s w a p P         -         - l H e l p e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e    - f t h e “ f a c t    - r y ” a r g u m e n t s h    - u l d b e “ I U n i s w a p V 2 F a c t    - r y ” .


~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>function</mark>** <mark>computePoolAddress(</mark> **<mark>address</mark>** <mark>factory,</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>identifier</mark>

_<mark>�→</mark>_ <mark>,</mark> **<mark>bytes32</mark>** <mark>initCodeHash)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **9** **1** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** U n i s w a p P         -         - l H e l p e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e “ i d e n t i f i e r ” a r g u m e n t s h    - u l d b e r e p l a c e d w i t h a p a i r    - f t    - k e n a r    

g u m e n t s .


~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>function</mark>** <mark>computePoolAddress(</mark> **<mark>address</mark>** <mark>factory,</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>identifier</mark>

_<mark>�→</mark>_ <mark>,</mark> **<mark>bytes32</mark>** <mark>initCodeHash)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


4 1


**C** **V** **F** **-** **9** **2** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** U n i s w a p P         -         - l H e l p e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e r e t u r n t y p e s h    - u l d b e “ I U n i s w a p V 2 P a i r ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 1 **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>pool)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **9** **3** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** U n i s w a p P         -         - l H e l p e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e    - f a r g u m e n t s a n d r e t u r n e d v a l u e s s h    - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 8 **<mark>function</mark>** <mark>sortTokens(</mark> **<mark>address</mark>** <mark>tokenA,</mark> **<mark>address</mark>** <mark>tokenB)</mark> **<mark>internal</mark>** **<mark>pure</mark>**

_<mark>�→</mark>_ **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>token0,</mark> **<mark>address</mark>** <mark>token1)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **9** **4** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** C         - n s t a n t s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e    - f t h i s c    - n s t a n t s h    - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 1 **<mark>address</mark>** **<mark>internal</mark>** **<mark>constant</mark>** <mark>ETH</mark> <mark>=</mark> **<mark>address</mark>** <mark>(0);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **9** **5** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** C         - n s t a n t s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e c    - n s t a n t s c    - u l d b e t u r n e d i n t    - i m m u t a b l e v a r i a b l e s b y t u r n i n g


t h i s l i b r a r y i n t       - a n a b s t r a c t c       - n t r a c t .


~~<mark>�</mark>~~ <mark>�</mark>

1 9 <mark>///</mark> <mark>@dev</mark> <mark>The</mark> <mark>constants</mark> <mark>below</mark> <mark>here</mark> <mark>might</mark> <mark>vary</mark> <mark>between</mark> <mark>chains.</mark> <mark>They</mark>

_<mark>�→</mark>_ <mark>cannot</mark> <mark>be</mark> <mark>immutables</mark> <mark>as</mark> <mark>this</mark> <mark>is</mark> <mark>a</mark> <mark>library</mark>

~~<mark>�</mark>~~ <mark>�</mark>


4 2


**C** **V** **F** **-** **9** **6** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** C         - n s t a n t s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s c     - n s t a n t s h     - u l d b e “ I W E T H 9 ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 3 **<mark>address</mark>** **<mark>internal</mark>** **<mark>constant</mark>** <mark>WETH9</mark> <mark>=</mark> <mark>0</mark>

_<mark>�→</mark>_ <mark>xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **9** **7** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** I R         - u t e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e e r r     - r s c     - u l d b e m a k e m     - r e u s e f u l e b y a d d i n g s     - m e p a r a m e t e r s


t        - t h e m .


~~<mark>�</mark>~~ <mark>�</mark>

1 6 <mark>error</mark> <mark>TransactionDeadlinePassed();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 9 <mark>error</mark> <mark>LengthMismatch();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **9** **8** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** I R e w a r d s C         - l l e c t         - r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e r e t u r n t y p e s c     - u y l d b e m     - r e s p e c i f i c .


~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>function</mark>** <mark>routerRewardsDistributor()</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>);</mark>
**<mark>function</mark>** <mark>looksRareRewardsDistributor()</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **9** **9** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** I R e w a r d s C         - l l e c t         - r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e r e t u r n t y p e s h     - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

9 **<mark>function</mark>** <mark>looksRareToken()</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(ERC20);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


4 3


**C** **V** **F** **-** **1** **0** **0** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** I R e w a r d s C         - l l e c t         - r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i    - n s h    - u l d r e t u r n t h e r e w a r d s a m    - u n t c l a i m e d .


~~<mark>�</mark>~~ <mark>�</mark>

1 0 **<mark>function</mark>** <mark>collectRewards(</mark> **<mark>bytes</mark>** <mark>calldata)</mark> **<mark>external</mark>** <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **0** **1** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** P r         - c e d u r a l         - **S** **o** **u** **r** **c** **e** I C r y p t         - P u n k s M a r k e t . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s v e r s i    - n r e q u i r e m e n t i s i n c    - n s i s t e n t w i t h v e r s i    - n r e q u i r e m e n t s i n    - t h e r


f i l e s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C    - n s i d e r c h a n g i n g t    - “ ^ 0 . 8 . 0 ”    - r t    - “ ^ 0 . 8 . 1 7 ” f    - r c    - n s i s t e n c y .


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.4;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **0** **2** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** D         - c u m e n t a t i         - n         - **S** **o** **u** **r** **c** **e** I W E T H 9 . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e a r g u m e n t i s n    - t d    - c u m e n t e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C    - n s i d e r d    - c u m e n t i n g .


~~<mark>�</mark>~~ <mark>�</mark>

1 2 **<mark>function</mark>** <mark>withdraw(</mark> **<mark>uint256</mark>** <mark>)</mark> **<mark>external</mark>** <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


4 4


d m i t r y @ a b d k c - n s u l t i n g . c - m


t w i t t e r . c - m / A B D K c - n s u l t i n g



a b d k . c - n s u l t i n g


l i n k e d i n . c - m / c - m p a n y / a b d k - c - n s u l t i n g


