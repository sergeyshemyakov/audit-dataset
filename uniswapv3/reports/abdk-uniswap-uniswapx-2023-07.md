### v. 1.0 Uniswap

# UniswapX

### 17th July 2023


**C** **o** **n** **t** **e** **n** **t** **s**


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g** **5**


**2** **I** **n** **t** **r** **o** **d** **u** **c** **t** **i** **o** **n** **6**


**3** **P** **r** **o** **j** **e** **c** **t** **s** **c** **o** **p** **e** **7**


**4** **M** **e** **t** **h** **o** **d** **o** **l** **o** **g** **y** **9**


**5** **O** **u** **r** **f** **i** **n** **d** **i** **n** **g** **s** **1** **0**


**6** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s** **1** **1**


C V F    - 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 1


C V F    - 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 1


C V F    - 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 1


C V F    - 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 2


C V F    - 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 2


C V F    - 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 2


C V F    - 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 3


C V F    - 8 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 3


C V F    - 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 3


C V F    - 1 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 4


C V F    - 1 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 4


C V F    - 1 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 4


C V F    - 1 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 5


C V F    - 1 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 5


**7** **M** **o** **d** **e** **r** **a** **t** **e** **I** **s** **s** **u** **e** **s** **1** **6**


C V F    - 1 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 6


C V F    - 1 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 6


C V F    - 1 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 6


C V F    - 1 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 7


C V F    - 1 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 7


**8** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s** **1** **8**


C V F    - 2 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 8


C V F    - 2 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 8


C V F    - 2 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 8


C V F    - 2 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 8


C V F    - 2 4 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 9


C V F    - 2 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 9


C V F    - 2 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 9


C V F    - 2 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 9


C V F    - 2 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 0


C V F    - 2 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 0


C V F - 3 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 0


C V F - 3 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 0


C V F - 3 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 1


C V F - 3 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 1


C V F - 3 4 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 1


C V F - 3 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 1


C V F - 3 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 2


C V F - 3 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 2


C V F - 3 8 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 2


C V F - 3 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 2


C V F - 4 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 4 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 4 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 4 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 4 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 4


C V F - 4 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 4


C V F - 4 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 4


C V F - 4 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 4


C V F - 4 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 5


C V F - 4 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 5


C V F - 5 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 5


C V F - 5 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 5


C V F - 5 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 6


C V F - 5 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 6


C V F - 5 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 6


C V F - 5 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 7


C V F - 5 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 7


C V F - 5 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 7


C V F - 5 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 8


C V F - 5 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 8


C V F - 6 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 8


C V F - 6 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 9


C V F - 6 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 9


C V F - 6 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 9


C V F - 6 4 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 9


C V F - 6 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 0


C V F - 6 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 0


C V F - 6 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 0


C V F - 6 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 0


C V F - 6 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 1


C V F - 7 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 1


C V F - 7 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 1


C V F - 7 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 2


C V F - 7 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 2


C V F - 7 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 2


C V F - 7 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 3


C V F - 7 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 3


C V F - 7 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 3


C V F - 7 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 3


C V F - 7 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 4


C V F - 8 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 4


C V F - 8 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 4


C V F - 8 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 4


C V F - 8 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 5


C V F - 8 4 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 5


C V F - 8 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 5


C V F - 8 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 5


C V F - 8 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 6


C V F - 8 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 6


C V F - 8 9 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 6


C V F - 9 0 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 6


C V F - 9 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 7


C V F - 9 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 7


C V F - 9 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 7


C V F - 9 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 7


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g**


# D a t e A u t h    - r D e s c r i p t i    - n


0 . 1 1 2 . 0 7 . 2 3 A . Z v e r y a n s k a y a I n i t i a l D r a f t


0 . 2 1 7 . 0 7 . 2 3 A . Z v e r y a n s k a y a M i n    - r r e v i s i    - n


1 . 0 1 7 . 0 7 . 2 3 A . Z v e r y a n s k a y a R e l e a s e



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


    - O r i g i n a l U n i s w a p X C     - d e


T h e n w e r e a s k e d t - r e v i e w s - m e a d d i t i - n a l c - d e :


    - U n i s w a p [X](https://github.com/Uniswap/UniswapX/compare/83e47f7..87a6547) u p d a t e


A n d :


    - C     - d e w i t h F i x e s


U n i s w a p X f i l e s :


**b** **a** **s** **e** **/**


I P S F e e s . s                                    - l R e a c t                                    - r E v e n t s . s                                    - l R e a c t                                    - r S t r u c t s . s                                    - l


**e** **x** **t** **e** **r** **n** **a** **l** **/**


I S w a p R                                    - u t e r 0 2 . s                                    - l I U n i V 3 S w a p R                                    - u t e r . s                                    - l


**i** **n** **t** **e** **r** **f** **a** **c** **e** **s** **/**


I R e a c t                                    - r . s                                    - l I R e a c t                                    - r C a l l b a c k . s                                    - l I V a l i d a t i                                    - n C a l l b a c k . s                                    - l


**l** **e** **n** **s** **/**


O r d e r Q u             - t e r . s             - l


**l** **i** **b** **/**


C u r r e n c y L i b r a r y . s              - l D u t c h D e c a y L i b . s              - l D u t c h L i m i t O r d e r L i b . s              - l



E x c l u s i v e D u t c h L i m i t


O r d e r L i b . s - l



E x c l u s i v i t y


O v e r r i d e L i b . s - l



E x p e c t e d B a l a n c e L i b . s - l



L i m i t O r d e r L i b . s - P e r m i t 2 L i b . s - l R e s - l v e d O r d e r L i b . s - l



**r** **e** **a** **c** **t** **o** **r** **s** **/**


B a s e R e a c t           - r . s           - l


L i m i t O r d e r R e a c t             - r . s             - l


**s** **a** **m** **p** **l** **e** **-** **e** **x** **e** **c** **u** **t** **o** **r** **s** **/**


S w a p R            - u t e r 0 2


E x e c u t            - r . s            - l


**s** **a** **m** **p** **l** **e** **-** **v** **a** **l** **i** **d** **a** **t** **i** **o** **n** **-** **c** **o** **n** **t** **r** **a** **c** **t** **s** **/**


E x c l u s i v e F i l l e r


V a l i d a t i           - n . s           - l



D u t c h L i m i t O r d e r


R e a c t - r . s - l


U n i s w a p V 3 E x e c u t - r . s - l



E x c l u s i v e D u t c h


L i m i t O r d e r R e a c t - r . s - l



7


U n i s w a p X u p d a t e :


**b** **a** **s** **e** **/**


P r               - t               - c               - l F e e s . s               - l R e a c t               - r E v e n t s . s               - l R e a c t               - r S t r u c t s . s               - l


**e** **x** **t** **e** **r** **n** **a** **l** **/**


I S w a p R                                    - u t e r 0 2 . s                                    - l I U n i V 3 S w a p R                                    - u t e r . s                                    - l


**i** **n** **t** **e** **r** **f** **a** **c** **e** **s** **/**


I P r                                    - t                                    - c                                    - l F e e

I R e a c t                                                                                                                 - r . s                                                                                                                 - l I R e a c t                                                                                                                 - r C a l l b a c k . s                                                                                                                 - l

C              - n t r              - l l e r . s              - l


I V a l i d a t i                                    - n C a l l b a c k . s                                    - l


**l** **e** **n** **s** **/**


O r d e r Q u             - t e r . s             - l


**l** **i** **b** **/**


C u r r e n c y L i b r a r y . s              - l D u t c h D e c a y L i b . s              - l D u t c h L i m i t O r d e r L i b . s              - l



E x c l u s i v e D u t c h


L i m i t O r d e r L i b . s - l



E x c l u s i v i t y


O v e r r i d e L i b . s - l



E x p e c t e d B a l a n c e L i b . s - l



L i m i t O r d e r L i b . s - l O r d e r I n f - L i b . s - l P e r m i t 2 L i b . s - l


R e s - l v e d O r d e r L i b . s - l



**r** **e** **a** **c** **t** **o** **r** **s** **/**


B a s e R e a c t           - r . s           - l


L i m i t O r d e r R e a c t             - r . s             - l


**s** **a** **m** **p** **l** **e** **-** **e** **x** **e** **c** **u** **t** **o** **r** **s** **/**


S w a p R            - u t e r 0 2


E x e c u t            - r . s            - l


**s** **a** **m** **p** **l** **e** **-** **v** **a** **l** **i** **d** **a** **t** **i** **o** **n** **-** **c** **o** **n** **t** **r** **a** **c** **t** **s** **/**


E x c l u s i v e F i l l e r


V a l i d a t i           - n . s           - l



D u t c h L i m i t O r d e r


R e a c t - r . s - l



E x c l u s i v e D u t c h L i m i t


O r d e r R e a c t - r . s - l



8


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


W e c l a s s i f y i s s u e s b y t h e f - l l - w i n g s e v e r i t y l e v e l s :


    - **C** **r** **i** **t** **i** **c** **a** **l** **i** **s** **s** **u** **e** d i r e c t l y a f f e c t s t h e s m a r t c     - n t r a c t f u n c t i     - n a l i t y a n d m a y c a u s e a


s i g n i f i c a n t l        - s s .


    - **M** **a** **j** **o** **r** **i** **s** **s** **u** **e** i s e i t h e r a s     - l i d p e r f     - r m a n c e p r     - b l e m     - r a s i g n     - f m i s u s e : a s l i g h t


c        - d e m        - d i f i c a t i        - n        - r e n v i r        - n m e n t c h a n g e m a y l e a d t        - l        - s s        - f f u n d s        - r d a t a .


S       - m e t i m e s i t i s a n a b u s e       - f u n c l e a r c       - d e b e h a v i       - u r w h i c h s h       - u l d b e d       - u b l e


c h e c k e d .


    - **M** **o** **d** **e** **r** **a** **t** **e** **i** **s** **s** **u** **e** i s n     - t a n i m m e d i a t e p r     - b l e m, b u t r a t h e r s u b     - p t i m a l p e r f     - r m a n c e


i n e d g e c a s e s, a n                 - b v i                 - u s l y b a d c                 - d e p r a c t i c e,                 - r a s i t u a t i                 - n w h e r e t h e c                 - d e i s


c        - r r e c t        - n l y i n c e r t a i n b u s i n e s s f l        - w s .


    - **M** **i** **n** **o** **r** **i** **s** **s** **u** **e** **s** c     - n t a i n c     - d e s t y l e, b e s t p r a c t i c e s a n d     - t h e r r e c     - m m e n d a t i     - n s .


9


**5** **O** **u** **r** **f** **i** **n** **d** **i** **n** **g** **s**


W e f - u n d 1 4 m a j - r, a n d a f e w l e s s i m p - r t a n t i s s u e s .

## Major

#### Modera t e Minor


F i x e d 4 0                                    - u t                                    - f 9 4 i s s u e s



~~A~~ c ~~t~~ ive Fixed


**7** **7**


~~A~~ c ~~t~~ ive Fixed


**3** **2**


~~A~~ c ~~t~~ ive Fixed


**4** **4** **3** **1**



1 0


**6** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **1** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i           - r           - **S** **o** **u** **r** **c** **e** S w a p R           - u t e r 0 2 E x e c u t           - r . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e r e t u r n e d v a l u e i s i g n      - r e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r u s i n g t h e “ s a f e A p p r       - v e ” f u n c t i       - n       - r c h e c k i n g t h e r e t u r n e d


v a l u e .


7 4 <mark>+tokensToApprove[i].approve(</mark> **<mark>address</mark>** <mark>(swapRouter02),</mark> <mark>type(</mark> **<mark>uint256</mark>** <mark>).max</mark>

_<mark>�→</mark>_ <mark>);</mark>


**C** **V** **F** **-** **2** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i           - r           - **S** **o** **u** **r** **c** **e** B a s e R e a c t           - r . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e c      - m m e n t i s a c t u a l l y i n a c c u r a t e, a s t h e f i l l e r m a y u s e n      - t      - n l y t h e e t h e r


s e n t a l        - n g w i t h t h e c a l l, b u t a l s        - e t h e r t h a t w a s a t t h e c        - n t r a c t ’s b a l a n c e b e f        - r e t h e c a l l .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r e i t h e r f       - r b i d d i n g t       - u s e e t h e r f r       - m t h e c       - n t r a c t ’s b a l a n c e,       - r


m a k i n g t h i s c     - m m e n t m     - r e a c c u r a t e .


1 0 5 <mark>+//</mark> <mark>refund</mark> <mark>any</mark> <mark>remaining</mark> <mark>ETH</mark> <mark>to</mark> <mark>the</mark> <mark>filler.</mark> <mark>Only</mark> <mark>occurs</mark> <mark>when</mark> <mark>filler</mark>

_<mark>�→</mark>_ <mark>sends</mark> <mark>more</mark> <mark>ETH</mark> <mark>than</mark> <mark>required</mark> <mark>to</mark>

1 0 6 <mark>+//</mark> <mark>`execute()`</mark> <mark>or</mark> <mark>`executeBatch()`</mark>


**C** **V** **F** **-** **3** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** S u b           - p t i m a l           - **S** **o** **u** **r** **c** **e** D u t c h L i m i t O r d e r L i b . s           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e m e m       - r y a d d r e s s c       - u l d b e c a l c u l a t e d i n c r e m e n t a l l y, b u t a d d i n g


0 × 2 0 t       - t h e p r e v i       - u s a d d r e s s . N       - n e e d t       - d       - a l l t h e s e c a l c u l a t i       - n s       - n e v e r y i t e r a t i       - n .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _G_ _a_ _s_ _w_ _a_ _s_ _w_ _o_ _r_ _s_ _e_ _w_ _h_ _e_ _n_ _d_ _o_ _i_ _n_ _g_ _t_ _h_ _i_ _s_ _,_ _l_ _i_ _k_ _e_ _l_ _y_ _d_ _u_ _e_ _t_ _o_ _n_ _e_ _w_ _l_ _y_ _r_ _e_ _q_ _u_ _i_ _r_ _e_ _d_ _d_ _u_ _p_ _/_ _s_ _w_ _a_ _p_ _s_ _._


8 4 <mark>+mstore(add(add(packedHashes,</mark> <mark>0x20),</mark> <mark>mul(i,</mark> <mark>0x20)),</mark> <mark>outputHash)</mark>


1 1


**C** **V** **F** **-** **4** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** S u b           - p t i m a l           - **S** **o** **u** **r** **c** **e** L i m i t O r d e r L i b . s           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e m e m       - r y a d d r e s s c       - u l d b e c a l c u l a t e d i n c r e m e n t a l l y b y a d d i n g


0 × 2 0 t       - t h e p r e v i       - u s a d d r e s s . N       - n e e d t       - d       - a l l t h e s e c a l c u l a t i       - n s       - n e v e r y i t e r a t i       - n .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _G_ _a_ _s_ _w_ _a_ _s_ _w_ _o_ _r_ _s_ _e_ _w_ _h_ _e_ _n_ _d_ _o_ _i_ _n_ _g_ _t_ _h_ _i_ _s_ _,_ _l_ _i_ _k_ _e_ _l_ _y_ _d_ _u_ _e_ _t_ _o_ _n_ _e_ _w_ _l_ _y_ _r_ _e_ _q_ _u_ _i_ _r_ _e_ _d_ _d_ _u_ _p_ _/_ _s_ _w_ _a_ _p_ _s_ _._


5 3 <mark>+mstore(add(add(packedHashes,</mark> <mark>0x20),</mark> <mark>mul(i,</mark> <mark>0x20)),</mark> <mark>outputHash)</mark>


**C** **V** **F** **-** **5** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i           - r           - **S** **o** **u** **r** **c** **e** I P r           - t           - c           - l F e e C           - n t r           - l l e r . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e f u n c t i      - n a c t u a l l y      - p e r a t e s w i t h a s i n g l e      - r d e r ( t h a t c      - u l d h a v e m u l t i p l e


       - u t p u t s ), s       - p l u r a l “       - r d e r s ” s       - u n d s       - d d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r e i t h e r c h a n g i n g t       - “       - r d e r ”       - r c h a n g i n g t h e a r g u m e n t t y p e t       

“ R e s           - l v e O r d e r [ ] ” .


8 <mark>+///</mark> <mark>@notice</mark> <mark>Get</mark> <mark>fee</mark> <mark>outputs</mark> <mark>for</mark> <mark>the</mark> <mark>given</mark> <mark>orders</mark>

9 <mark>+///</mark> <mark>@param</mark> <mark>orders</mark> <mark>The</mark> <mark>orders</mark> <mark>to</mark> <mark>get</mark> <mark>fee</mark> <mark>outputs</mark> <mark>for</mark>

1 0 <mark>+///</mark> <mark>@return</mark> <mark>List</mark> <mark>of</mark> <mark>list</mark> <mark>of</mark> <mark>fee</mark> <mark>outputs</mark> <mark>to</mark> <mark>append</mark> <mark>for</mark> <mark>each</mark> <mark>provided</mark>

_<mark>�→</mark>_ <mark>order</mark>

1 1 <mark>+</mark> **<mark>function</mark>** <mark>getFeeOutputs(ResolvedOrder</mark> **<mark>memory</mark>** <mark>orders)</mark> **<mark>external</mark>** **<mark>view</mark>**

_<mark>�→</mark>_ **<mark>returns</mark>** <mark>(OutputToken[]</mark> **<mark>memory</mark>** <mark>);</mark>


**C** **V** **F** **-** **6** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** S u b           - p t i m a l           - **S** **o** **u** **r** **c** **e** P r           - t           - c           - l F e e s . s           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** A s e a c h       - u t p u t a m       - u n t c       - u l d b e u s e d       - n l y       - n c e, t h e f       - l l       - w i n g       - p t i       

m i z a t i     - n i s p     - s s i b l e :     - n c e a n a m     - u n t i s u s e d, r e p l a c e t h e u s e d e l e m e n t     - f “     - r d e r .     - u t p u t s ”


w i t h “     - r d e r .     - u t p u t s [     - u t p u t s L e n g t h     - 1 ] ” a n d r e d u c e “     - u t p u t L e n g t h ” b y     - n e, t h e n p r     - c e e d


t           - t h e n e x t i t e r a t i           - n w i t h           - u t i n c r e m e n t i n g “ j ” . T h e w           - u l d a l l           - w n           - t i t e r a t i n g t h r           - u g h a l           

r e a d y u s e d           - u t p u t s .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _o_ _u_ _t_ _p_ _u_ _t_ _s_ _L_ _e_ _n_ _g_ _t_ _h_ _i_ _s_ _u_ _s_ _e_ _d_ _l_ _a_ _t_ _e_ _r_ _o_ _n_ _,_ _s_ _o_ _w_ _e_ _a_ _l_ _s_ _o_ _n_ _e_ _e_ _d_ _t_ _o_ _s_ _t_ _o_ _r_ _e_ _a_ _n_ _e_ _w_ _s_ _t_ _a_ _c_ _k_


_v_ _a_ _r_ _i_ _a_ _b_ _l_ _e_ _p_ _l_ _a_ _c_ _e_ _h_ _o_ _l_ _d_ _e_ _r_ _._ _T_ _h_ _i_ _s_ _,_ _p_ _l_ _u_ _s_ _t_ _h_ _e_ _e_ _x_ _t_ _r_ _a_ _m_ _e_ _m_ _o_ _r_ _y_ _m_ _a_ _n_ _i_ _p_ _u_ _l_ _a_ _t_ _i_ _o_ _n_ _m_ _e_ _a_ _n_ _s_ _t_ _h_ _e_ _g_ _a_ _s_ _b_ _e_ _n_ _e_ _f_ _i_ _t_ _s_


_i_ _s_ _a_ _c_ _t_ _u_ _a_ _l_ _l_ _y_ _e_ _v_ _e_ _n_ _w_ _o_ _r_ _s_ _e_ _f_ _o_ _r_ _s_ _m_ _a_ _l_ _l_ _o_ _u_ _t_ _p_ _u_ _t_ _l_ _e_ _n_ _g_ _t_ _h_ _s_ _w_ _h_ _i_ _c_ _h_ _w_ _e_ _e_ _x_ _p_ _e_ _c_ _t_ _t_ _o_ _b_ _e_ _t_ _h_ _e_ _g_ _e_ _n_ _e_ _r_ _a_ _l_ _c_ _a_ _s_ _e_ _._


7 0 <mark>+tokenValue</mark> <mark>+=</mark> <mark>output.amount;</mark>


1 2


**C** **V** **F** **-** **7** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i                - r                - **S** **o** **u** **r** **c** **e** U n i s w a p V 3 E x e c u t                - r . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i          - n d          - e s n ’ t a l l          - w s p e c i f y i n g t h e a m          - u n t t          - b e c l a i m e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C           - n s i d e r a d d i n g s u c h a b i l i t y, a s t h e r e c           - u l d b e t           - k e n s w i t h t r a n s f e r


l i m i t s                            - r t r a n s f e r f e e s .


6 3 6 3 **<mark>function</mark>** <mark>claimTokens(ERC20</mark> <mark>token)</mark> **<mark>external</mark>** <mark>onlyOwner</mark> <mark>{</mark>


**C** **V** **F** **-** **8** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i                - r                - **S** **o** **u** **r** **c** **e** R e s                - l v e d O r d e r L i b . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C           - n s i d e r t h r           - w i n g a n e r r           - r f r           - m t h e ” v a l i d a t e ” f u n c t i           - n w h e n v a l i d a t i           - n


f a i l e d . T h i s w                  - u l d m a k e r e t u r n i n g a v a l u e f r                  - m t h e ” v a l i d a t e ” f u n c t i                  - n r e d u n d a n t .


2 3 2 3 **<mark>if</mark>** <mark>(</mark>

2 4 2 4 <mark>resolvedOrder.info.validationContract</mark> <mark>!=</mark> **<mark>address</mark>** <mark>(0)</mark>

2 5 2 5 <mark>&&</mark> <mark>!IValidationCallback(resolvedOrder.info.</mark>

_<mark>�→</mark>_ <mark>validationContract).validate(filler,</mark> <mark>resolvedOrder)</mark>

2 6 2 6 <mark>)</mark> <mark>{</mark>

2 7 2 7 **<mark>revert</mark>** <mark>ValidationFailed();</mark>

2 8 2 8 <mark>}</mark>


**C** **V** **F** **-** **9** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** D u t c h D e c a y L i b . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** I t s e e m s t h a t f          - r a l l t h e u s a g e s, i t i s k n          - w n a c          - m p i l e t i m e, w h e t h e r d e c a y


i s p                            - s i t i v e                            - r n e g a t i n g, s                            - h a n d i n g t h e d i f f e r e n t b e t w e e n t h e s e t w                            - c a s e s a t r u n t i m e i s


s u b             - p t i m a l .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C           - n s i d e r i m p l e m e n t i n g s e p a r a t e f u n c t i           - n s f           - r p           - s i t i v e a n d n e g a t i v e


d e c a y .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _a_ _l_ _k_ _e_ _d_ _w_ _i_ _t_ _h_ _A_ _l_ _i_ _c_ _e_ _a_ _n_ _d_ _w_ _e_ _d_ _e_ _t_ _e_ _r_ _m_ _i_ _n_ _e_ _d_ _i_ _t_ _i_ _s_ _n_ _o_ _t_ _w_ _o_ _r_ _t_ _h_ _t_ _o_ _i_ _m_ _p_ _l_ _e_ _m_ _e_ _n_ _t_ _t_ _h_ _i_ _s_


_b_ _e_ _c_ _a_ _u_ _s_ _e_ _t_ _h_ _e_ _g_ _a_ _s_ _s_ _a_ _v_ _i_ _n_ _g_ _s_ _a_ _r_ _e_ _m_ _i_ _n_ _i_ _m_ _a_ _l_ _a_ _n_ _d_ _i_ _t_ _m_ _a_ _k_ _e_ _s_ _t_ _h_ _e_ _c_ _o_ _d_ _e_ _l_ _e_ _s_ _s_ _r_ _e_ _a_ _d_ _a_ _b_ _l_ _e_ _._


1 6 1 6 <mark>///</mark> <mark>@dev</mark> <mark>handles</mark> <mark>both</mark> <mark>positive</mark> <mark>and</mark> <mark>negative</mark> <mark>decay</mark> <mark>depending</mark> <mark>on</mark>

_<mark>�→</mark>_ <mark>startAmount</mark> <mark>and</mark> <mark>endAmount</mark>


1 3


**C** **V** **F** **-** **1** **0** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** D u t c h D e c a y L i b . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e e q u a l i t y c h e c k s f          - r a m          - u n t s a n d t i m e s          - p t i m i z e r a r e c a s e a t t h e c          - s t          - f


m a k i n g t h e m        - s t c        - m m        - n c a s e m        - r e e x p e n s i v e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r r e m          - v i n g t h e s e          - p t i m i z a t i          - n s .


2 8 2 8 <mark>}</mark> **<mark>else</mark>** **<mark>if</mark>** <mark>(endTime</mark> <mark><</mark> **<mark>block</mark>** <mark>.</mark> **<mark>timestamp</mark>** <mark>||</mark> <mark>startAmount</mark> <mark>==</mark> <mark>endAmount</mark> <mark>||</mark>

_<mark>�→</mark>_ <mark>startTime</mark> <mark>==</mark> <mark>endTime)</mark> <mark>{</mark>


**C** **V** **F** **-** **1** **1** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** D                - c u m e n t a t i                - n                - **S** **o** **u** **r** **c** **e** E x c l u s i v i t y O v e r r i d e L i b . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T e c h n i c a l l y, s c a l i n g u p b y m          - r e t h a n 1 0 0 % i s p          - s s i b l e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r e x p l a i n i n g w h y i t i s n          - t a l l          - w e d h e r e .


4 1 4 1 <mark>//</mark> <mark>if</mark> <mark>override</mark> <mark>is</mark> <mark>greater</mark> <mark>than</mark> <mark>100%</mark> <mark>we</mark> <mark>cannot</mark> <mark>scale</mark> <mark>outputs</mark>


**C** **V** **F** **-** **1** **2** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** D u t c h L i m i t O r d e r L i b . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** F i l l i n g a n a d d r e s s a r r a y a n d t h e n r e p a c k i n g i t t i g h t l y i s s u b          - p t i m a l .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r f i l l i n g a t i g h t l y p a c k e d a r r a y u s i n g a s s e m b l y t          - a v          - i d r e p a c k          

i n g .


8 7 8 7 **<mark>for</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>i</mark> <mark>=</mark> <mark>0;</mark> <mark>i</mark> <mark><</mark> <mark>outputs.</mark> **<mark>length</mark>** <mark>;</mark> <mark>i++)</mark> <mark>{</mark>

8 8 8 8 <mark>outputHashes[i]</mark> <mark>=</mark> <mark>hash(outputs[i]);</mark>

8 9 8 9 <mark>}</mark>


9 1 9 1 **<mark>return</mark>** **<mark>keccak256</mark>** <mark>(abi.encodePacked(outputHashes));</mark>


1 4


**C** **V** **F** **-** **1** **3** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** I P S F e e s . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W h i l e t h e m u l D i v D          - w n f u n c t i          - n i s v e r y e f f i c i e n t i n g e n e r a l c a s e, f          - r s p e c i f i c


c a s e s m            - r e e f f i c i e n t a p p r            - a c h e s d            - e x i s t . F            - r e x a m p l e, w h e n t h e d e n            - m i n a t            - r i s k n            - w n


a t t h e c            - m p i l e t i m e, i t s m            - d u l a r m u l t i p l i c a t i v e i n v e r s e c            - u l d b e p r e c            - m p u t e d .


6 0 6 0 **<mark>uint256</mark>** <mark>protocolFeeAmount</mark> <mark>=</mark> <mark>output.amount.mulDivDown(</mark>

_<mark>�→</mark>_ <mark>PROTOCOL_FEE_BPS,</mark> <mark>BPS);</mark>


**C** **V** **F** **-** **1** **4** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** I P S F e e s . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** A s ” P R O T O C O L _ F E E _ B P S ” i s a c          - n s t a n t, t h e r e i s n          - n e e d t          - s p l i t f e e s b e          

t w e e n t h e p r                  - t                  - c                  - l a n d t h e i n t e r f a c e                  - n e v e r y                  - r d e r .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r a c c u m u l a t i n g r a w ( u n s p l i t ) f e e s a n d s p l i t t i n g          - n l y w h e n f e e s


a r e c l a i m e d b y e i t h e r t h e p r            - t            - c            - l            - f t h e i n t e r f a c e .


6 0 6 0 **<mark>uint256</mark>** <mark>protocolFeeAmount</mark> <mark>=</mark> <mark>output.amount.mulDivDown(</mark>

_<mark>�→</mark>_ <mark>PROTOCOL_FEE_BPS,</mark> <mark>BPS);</mark>


1 5


**7** **M** **o** **d** **e** **r** **a** **t** **e** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **1** **5** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** P r                - t                - c                - l F e e s . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e c          - m p l e x i t y          - f t h i s f u n c t i          - n i s O ( n ^ 2 ) . I t c          - u l d b e r e d u c e d t          - O ( n


l n n ) b y d e m a n d i n g b                            - t h,                            - r d e r                            - u t p u t s a n d f e e                            - u t p u t s t                            - b e s                            - r t e d b y t                            - k e n .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _#_ _f_ _e_ _e_ _s_ _a_ _n_ _d_ _o_ _u_ _t_ _p_ _u_ _t_ _s_ _a_ _r_ _e_ _e_ _x_ _p_ _e_ _c_ _t_ _e_ _d_ _t_ _o_ _a_ _l_ _w_ _a_ _y_ _s_ _b_ _e_ _s_ _m_ _a_ _l_ _l_ _,_ _s_ _o_ _t_ _h_ _e_ _e_ _x_ _t_ _r_ _a_ _i_ _n_ _t_ _e_ _-_


_g_ _r_ _a_ _t_ _i_ _o_ _n_ _c_ _o_ _m_ _p_ _l_ _e_ _x_ _i_ _t_ _y_ _o_ _f_ _r_ _e_ _q_ _u_ _i_ _r_ _i_ _n_ _g_ _s_ _o_ _r_ _t_ _e_ _d_ _n_ _o_ _t_ _w_ _o_ _r_ _t_ _h_ _t_ _h_ _e_ _s_ _m_ _a_ _l_ _l_ _g_ _a_ _i_ _n_ _._


3 3 <mark>+</mark> **<mark>function</mark>** <mark>_injectFees(ResolvedOrder</mark> **<mark>memory</mark>** <mark>order)</mark> **<mark>internal</mark>** **<mark>view</mark>** <mark>{</mark>


**C** **V** **F** **-** **1** **6** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** F l a w                - **S** **o** **u** **r** **c** **e** C u r r e n c y L i b r a r y . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e r e i s n          - c h e c k t          - e n s u r e t h a t v a l u e w a s a c t u a l l y s e n t a l          - n g w i t h t h e c u r          

r e n t c a l l .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r a d d i n g s u c h a c h e c k .


4 5 4 5 <mark>///</mark> <mark>@dev</mark> <mark>if</mark> <mark>curency</mark> <mark>is</mark> <mark>ETH,</mark> <mark>the</mark> <mark>value</mark> <mark>must</mark> <mark>have</mark> <mark>been</mark> <mark>sent</mark> <mark>in</mark> <mark>the</mark>

_<mark>�→</mark>_ <mark>execute</mark> <mark>call</mark> <mark>and</mark> <mark>is</mark> <mark>transferred</mark> <mark>directly</mark>


**C** **V** **F** **-** **1** **7** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** E x p e c t e d B a l a n c e L i b . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i          - n h a s O ( n ^ 2 ) c          - m p l e x i t y .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r          - p t i m i z i n g i t . O n e w a y t          - d          - t h i s w          - u l d b e t          - c          - l l e c t a l l t h e


           - u t p u t s           - f a l l           - r d e r s w i t h           - u t d e d u p l i c a t i           - n, t h e n s           - r t t h e r e s u l t i n g a r r a y, a n d t h e n d e d u           

p l i c a t e . T h i s s h           - u l d r e d u c e t h e c           - m p l e x i t y t           - a b           - u t O ( n l n n ) .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _W_ _e_ _h_ _a_ _v_ _e_ _d_ _e_ _c_ _i_ _d_ _e_ _d_ _n_ _o_ _t_ _t_ _o_ _i_ _m_ _p_ _l_ _e_ _m_ _e_ _n_ _t_ _a_ _n_ _y_ _o_ _p_ _t_ _i_ _m_ _i_ _z_ _a_ _t_ _i_ _o_ _n_ _s_ _a_ _s_ _w_ _e_ _h_ _a_ _v_ _e_


_d_ _e_ _e_ _m_ _e_ _d_ _t_ _h_ _e_ _m_ _i_ _m_ _p_ _r_ _a_ _c_ _t_ _i_ _c_ _a_ _l_ _._


1 9 1 9 **<mark>function</mark>** <mark>getExpectedBalances(ResolvedOrder[]</mark> **<mark>memory</mark>** <mark>orders)</mark>


1 6


**C** **V** **F** **-** **1** **8** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** P e r m i t 2 L i b . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** U s i n g t h e s a m e n          - n c e f          - r a n          - r d e r a n d f          - r a P e r m i t 2 t r a n s f e r c          - u l d b e l i m          

i t i n g, a s t h e t                            - k e n                            - w n e r m a y w a n t t                            - a l s                            - s i g n P e r m i t 2 t r a n s a c t i                            - n n                            - t r e l a t e d t                            - a n y


           - r d e r s, a n d t h e i r n           - n c e s c           - u l d c           - n f l i c t w i t h t h e n           - n c e s           - f f u t u r e           - r d e r s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C           - n s i d e r u s i n g s e p a r a t e n           - n c e s w i t h P e r m i t 2 .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _I_ _t_ _i_ _s_ _k_ _n_ _o_ _w_ _n_ _t_ _h_ _a_ _t_ _n_ _o_ _n_ _c_ _e_ _o_ _v_ _e_ _r_ _l_ _a_ _p_ _m_ _a_ _y_ _o_ _c_ _c_ _u_ _r_ _i_ _f_ _o_ _t_ _h_ _e_ _r_ _a_ _p_ _p_ _s_ _u_ _s_ _e_ _P_ _e_ _r_ _m_ _i_ _t_ _2_


_s_ _i_ _g_ _n_ _a_ _t_ _u_ _r_ _e_ _t_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _s_ _._ _A_ _c_ _c_ _e_ _p_ _t_ _a_ _b_ _l_ _e_ _r_ _i_ _s_ _k_ _._


1 8 1 8 <mark>nonce:</mark> <mark>order.info.nonce,</mark>


**C** **V** **F** **-** **1** **9** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** O r d e r Q u                - t e r . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** A l l t h e e l e m e n t s          - f ” r e s          - l v e d O r d e r s ” a r r a y e x c e p t f          - r t h e f i r s t          - n e a r e s i l e n t l y


i g n                            - r e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C           - n s i d e r e x p l i c i t l y a s s e r t i n g t h a t ” r e s           - l v e r O r d e r s . l e n g t h ” i s           - n e .


4 8 4 8 **<mark>bytes</mark>** **<mark>memory</mark>** <mark>order</mark> <mark>=</mark> <mark>abi.encode(resolvedOrders[0]);</mark>


1 7


**8** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **2** **0** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** S u b           - p t i m a l           - **S** **o** **u** **r** **c** **e** E x c l u s i v e F i l l e r V a l i d a t i           - n . s           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h i s e r r       - r c       - u l d b e m a d e m       - r e u s e f u l b y a d d i n g a “ f i l l e r ” p a r a m e t e r t       

i t .


8 <mark>+error</mark> <mark>NotExclusiveFiller();</mark>


**C** **V** **F** **-** **2** **1** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e           - **S** **o** **u** **r** **c** **e** S w a p R           - u t e r 0 2 E x e c u t           - r . s           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e       - f t h e “ _ r e a c t       - r ” a r g u m e n t s h       - u l d b e “ I R e a c t       - r ” .


2 6 <mark>+</mark> **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_whitelistedCaller,</mark> **<mark>address</mark>** <mark>_reactor,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>_owner,</mark> <mark>ISwapRouter02</mark> <mark>_swapRouter02)</mark>


**C** **V** **F** **-** **2** **2** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e           - **S** **o** **u** **r** **c** **e** B a s e R e a c t           - r . s           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e       - f t h i s c       - n s t a n t s h       - u l d b e “ I R e a c t       - r C a l l b a c k ” .


3 2 <mark>+</mark> **<mark>address</mark>** **<mark>public</mark>** **<mark>constant</mark>** <mark>DIRECT_FILL</mark> <mark>=</mark> **<mark>address</mark>** <mark>(1);</mark>


**C** **V** **F** **-** **2** **3** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e           - **S** **o** **u** **r** **c** **e** B a s e R e a c t           - r . s           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e       - f t h e “ _ p e r m i t 2 ” a r g u m e n t s h       - u l d b e “ P e r m i t 2 ” .


3 4 <mark>+</mark> **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_permit2,</mark> **<mark>address</mark>** <mark>_protocolFeeOwner)</mark>

_<mark>�→</mark>_ <mark>ProtocolFees(_protocolFeeOwner)</mark> <mark>{</mark>


1 8


**C** **V** **F** **-** **2** **4** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e           - **S** **o** **u** **r** **c** **e** D u t c h L i m i t O r d e r R e a c t           - r . s           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e       - f t h e “ _ p e r m i t 2 ” a r g u m e n t s h       - u l d b e “ P e r m i t 2 ” .


2 1 <mark>+</mark> **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_permit2,</mark> **<mark>address</mark>** <mark>_protocolFeeOwner)</mark>

_<mark>�→</mark>_ <mark>BaseReactor(_permit2,</mark> <mark>_protocolFeeOwner)</mark> <mark>{}</mark>


**C** **V** **F** **-** **2** **5** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e           - **S** **o** **u** **r** **c** **e**


E x c l u s i v e D u t c h L i m i t O r d e r R e a c t                                                           - r . s                                                           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e       - f t h e “ _ p e r m i t 2 ” a r g u m e n t s h       - u l d b e “ P e r m i t 2 ” .


2 9 <mark>+</mark> **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_permit2,</mark> **<mark>address</mark>** <mark>_protocolFeeOwner)</mark>

_<mark>�→</mark>_ <mark>BaseReactor(_permit2,</mark> <mark>_protocolFeeOwner)</mark> <mark>{}</mark>


**C** **V** **F** **-** **2** **6** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e           - **S** **o** **u** **r** **c** **e** L i m i t O r d e r R e a c t           - r . s           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e       - f t h e “ _ p e r m i t 2 ” a r g u m e n t s h       - u l d b e “ P e r m i t 2 ” .


1 5 <mark>+</mark> **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_permit2,</mark> **<mark>address</mark>** <mark>_protocolFeeOwner)</mark>

_<mark>�→</mark>_ <mark>BaseReactor(_permit2,</mark> <mark>_protocolFeeOwner)</mark> <mark>{}</mark>


**C** **V** **F** **-** **2** **7** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e           - **S** **o** **u** **r** **c** **e** C u r r e n c y L i b r a r y . s           - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e       - f t h e “ c u r r e n c y ” a r g u m e n t s h       - u l d b e “ E R C 2 0 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _‘_ _c_ _u_ _r_ _r_ _e_ _n_ _c_ _y_ _‘_ _c_ _a_ _n_ _b_ _e_ _E_ _T_ _H_ _a_ _s_ _w_ _e_ _l_ _l_ _,_ _s_ _o_ _t_ _h_ _i_ _s_ _d_ _o_ _e_ _s_ _n_ _o_ _t_ _h_ _o_ _l_ _d_ _t_ _r_ _u_ _e_


5 1 <mark>+</mark> **<mark>function</mark>** <mark>transferFromDirectFiller(</mark> **<mark>address</mark>** <mark>currency,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>recipient,</mark> **<mark>uint256</mark>** <mark>amount,</mark> <mark>IAllowanceTransfer</mark> <mark>permit2)</mark>


1 9


**C** **V** **F** **-** **2** **8** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** P r           - c e d u r a l           - **S** **o** **u** **r** **c** **e** D u t c h L i m i t O r d e r L i b . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h i s f i l e .


6 <mark>+</mark> **<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC20.sol";</mark>


**C** **V** **F** **-** **2** **9** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i           - r           - **S** **o** **u** **r** **c** **e** I P r           - t           - c           - l F e e C           - n t r           - l l e r . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e f u n c t i      - n a c t u a l l y r e t u r n e s j u s t a l i s t      - f      - u t p u t s, n      - t a l i s t      - f l i s t s .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _._


1 0 <mark>+///</mark> <mark>@return</mark> <mark>List</mark> <mark>of</mark> <mark>list</mark> <mark>of</mark> <mark>fee</mark> <mark>outputs</mark> <mark>to</mark> <mark>append</mark> <mark>for</mark> <mark>each</mark> <mark>provided</mark>

_<mark>�→</mark>_ <mark>order</mark>


**C** **V** **F** **-** **3** **0** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** P r           - c e d u r a l           - **S** **o** **u** **r** **c** **e** R e a c t           - r S t r u c t s . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h i s f i l e .


6 <mark>+</mark> **<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC20.sol";</mark>


**C** **V** **F** **-** **3** **1** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** P r           - c e d u r a l           - **S** **o** **u** **r** **c** **e** P r           - t           - c           - l F e e s . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h e s e f i l e s .


4 <mark>+</mark> **<mark>import</mark>** <mark>{Owned}</mark> <mark>from</mark> <mark>"solmate/src/auth/Owned.sol";</mark>

5 <mark>+</mark> **<mark>import</mark>** <mark>{SafeTransferLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/SafeTransferLib.</mark>

_<mark>�→</mark>_ <mark>sol";</mark>

6 <mark>+</mark> **<mark>import</mark>** <mark>{FixedPointMathLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/</mark>

_<mark>�→</mark>_ <mark>FixedPointMathLib.sol";</mark>

7 <mark>+</mark> **<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC20.sol";</mark>


2 0


**C** **V** **F** **-** **3** **2** **.** **F** **I** **X** **E** **D**


              - **C** **a** **t** **e** **g** **o** **r** **y** S u b              - p t i m a l              - **S** **o** **u** **r** **c** **e** P r              - t              - c              - l F e e s . s              - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e e r r         - r s c         - u l d b e m a d e m         - r e u s e f u l b y a d d i n g s         - m e p a r a m e t e r s


t                - t h e m .


1 8 <mark>+error</mark> <mark>DuplicateFeeOutput();</mark>

1 9 <mark>+error</mark> <mark>FeeTooLarge();</mark>

2 0 <mark>+error</mark> <mark>InvalidFeeToken();</mark>


**C** **V** **F** **-** **3** **3** **.** **F** **I** **X** **E** **D**


              - **C** **a** **t** **e** **g** **o** **r** **y** P r              - c e d u r a l              - **S** **o** **u** **r** **c** **e** P r              - t              - c              - l F e e s . s              - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t i s a g         -         - d p r a c t i c e t         - p u t a c         - m m e n t i n t         - a n e m p t y b l         - c k t         - e x p l a i n


w h y t h e b l        - c k i s e m p t y .


2 8 <mark>+</mark> **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_owner)</mark> <mark>Owned(_owner)</mark> <mark>{}</mark>


**C** **V** **F** **-** **3** **4** **.** **F** **I** **X** **E** **D**


              - **C** **a** **t** **e** **g** **o** **r** **y** S u b              - p t i m a l              - **S** **o** **u** **r** **c** **e** P r              - t              - c              - l F e e s . s              - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i         - n s h         - u l d e m i t s         - m e e v e n t .


9 8 <mark>+</mark> **<mark>function</mark>** <mark>setProtocolFeeController(</mark> **<mark>address</mark>** <mark>_feeController)</mark> **<mark>external</mark>**

_<mark>�→</mark>_ <mark>onlyOwner</mark> <mark>{</mark>


**C** **V** **F** **-** **3** **5** **.** **F** **I** **X** **E** **D**


              - **C** **a** **t** **e** **g** **o** **r** **y** P r              - c e d u r a l              - **S** **o** **u** **r** **c** **e** E x c l u s i v e F i l l e r V a l i d a t i              - n . s              - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C         - n s i d e r s p e c i f y i n g a s ” ^ 0 . 8 . 0 ” u n l e s s t h e r e i s s         - m e t h i n g s p e c i a l a b         - u t


t h i s p a r t i c u l a r v e r s i                - n . A l s                - r e l e v a n t f                - r : S w a p R                - u t e r 0 2 E x e c u t                - r . s                - l, U n i s w a p V 3 E x                

e c u t           - r . s           - l, B a s e R e a c t           - r . s           - l, D u t c h L i m i t O r d e r R e a c t           - r . s           - l, E x c l u s i v e D u t c h L i m i t O r d e r R e a c           

t                - r . s                - l, L i m i t O r d e r R e a c t                - r . s                - l, C u r r e n c y L i b r a r y . s                - l, R e s                - l v e d O r d e r L i b . s                - l, E x p e c t e d B a l                

a n c e L i b . s           - l, D u t c h D e c a y L i b . s           - l, E x c l u s i v i t y O v e r r i d e L i b . s           - l, L i m i t O r d e r L i b . s           - l, E x c l u s i v e           

D u t c h L i m i t O r d e r L i b . s         - l, D u t c h L i m i t O r d e r L i b . s         - l, O r d e r Q u         - t e r . s         - l, I R e a c t         - r . s         - l, I R e a c t         - r         

C a l l b a c k . s         - l, I V a l i d a t i         - n C a l l b a c k . s         - l, I S w a p R         - u t e r 0 2 . s         - l, I U n i V 3 S w a p R         - u t e r . s         - l, R e a c         

t                - r S t r u c t s . s                - l, I P S F e e s . s                - l, R e a c t                - r E v e n t s . s                - l .


2 2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>^0.8.19;</mark>


2 1


**C** **V** **F** **-** **3** **6** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** E x c l u s i v e F i l l e r V a l i d a t i                - n . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t i s a g          -          - d p r a c t i c e t          - p u t a c          - m m e n t i n t          - a n e m p t y b l          - c k t          - e x p l a i n


w h y t h e b l         - c k i s e m p t y .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _J_ _u_ _s_ _t_ _d_ _e_ _l_ _e_ _t_ _e_ _d_ _t_ _h_ _e_ _c_ _o_ _n_ _s_ _t_ _r_ _u_ _c_ _t_ _o_ _r_ _i_ _n_ _s_ _t_ _e_ _a_ _d_ _._


8 8 **<mark>constructor</mark>** <mark>()</mark> <mark>{}</mark>


**C** **V** **F** **-** **3** **7** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** S w a p R                - u t e r 0 2 E x e c u t                - r . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h e s e f i l e s .


4 4 **<mark>import</mark>** <mark>{Owned}</mark> <mark>from</mark> <mark>"solmate/src/auth/Owned.sol";</mark>

5 5 **<mark>import</mark>** <mark>{SafeTransferLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/SafeTransferLib.sol</mark>

_<mark>�→</mark>_ <mark>";</mark>

6 6 **<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC20.sol";</mark>

7 7 **<mark>import</mark>** <mark>{WETH}</mark> <mark>from</mark> <mark>"solmate/src/tokens/WETH.sol";</mark>


**C** **V** **F** **-** **3** **8** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** S w a p R                - u t e r 0 2 E x e c u t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e e r r          - r s c          - u l d b e m a d e m          - r e u s e f u l b y a d d i n g c e r t a i n p a r a m e t e r s


t                  - t h e m .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _D_ _e_ _l_ _e_ _t_ _e_ _d_ _”_ _E_ _t_ _h_ _e_ _r_ _S_ _e_ _n_ _d_ _F_ _a_ _i_ _l_ _”_ _e_ _r_ _r_ _o_ _r_ _a_ _s_ _i_ _t_ _w_ _a_ _s_ _u_ _n_ _u_ _s_ _e_ _d_ _._ _N_ _o_ _n_ _e_ _e_ _d_ _t_ _o_ _a_ _d_ _d_ _p_ _a_ _r_ _a_ _m_


_t_ _o_ _”_ _C_ _a_ _l_ _l_ _e_ _r_ _N_ _o_ _t_ _W_ _h_ _i_ _t_ _e_ _l_ _i_ _s_ _t_ _e_ _d_ _”_ _._


1 8 1 8 <mark>error</mark> <mark>CallerNotWhitelisted();</mark>


2 0 2 0 <mark>error</mark> <mark>EtherSendFail();</mark>


**C** **V** **F** **-** **3** **9** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** S w a p R                - u t e r 0 2 E x e c u t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h i s v a r i a b l e s h          - u l d b e ” I S w a p R          - u t e r 0 2 ” .


2 3 2 3 **<mark>address</mark>** **<mark>private</mark>** <mark>immutable</mark> <mark>swapRouter02;</mark>


2 2


**C** **V** **F** **-** **4** **0** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** S w a p R                - u t e r 0 2 E x e c u t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e           - f t h e ” _ s w a p R           - u t e r 0 2 ” s h           - u l d b e ” I S w a p R           - u t e r 0 2 ” .


2 8 2 8 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_whitelistedCaller,</mark> **<mark>address</mark>** <mark>_reactor,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>_owner,</mark> **<mark>address</mark>** <mark>_swapRouter02)</mark> <mark>Owned(_owner)</mark> <mark>{</mark>


**C** **V** **F** **-** **4** **1** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** S w a p R                - u t e r 0 2 E x e c u t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e           - f t h e ” t           - k e n s T           - A p p r           - v e ” a r g u m e n t s h           - u l d b e ” I E R C 2 0 ” .


7 2 7 2 **<mark>function</mark>** <mark>multicall(</mark> **<mark>address</mark>** <mark>[]</mark> <mark>calldata</mark> <mark>tokensToApprove,</mark> **<mark>bytes</mark>** <mark>[]</mark>

_<mark>�→</mark>_ <mark>calldata</mark> <mark>multicallData)</mark> **<mark>external</mark>** <mark>onlyOwner</mark> <mark>{</mark>


**C** **V** **F** **-** **4** **2** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** S w a p R                - u t e r 0 2 E x e c u t                - r . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s c h e c k l          -          - k s          - d d, a s e v e n          - f t h e b a l a n c e i s n          - t z e r          -, i t d          - e s n ’ t m e a n t h a t


t h e b a l a n c e i s s u f f i c i e n t .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C           - n s i d e r r e m           - v i n g t h i s c h e c k .


8 4 8 4 **<mark>if</mark>** <mark>(balanceWETH</mark> <mark>==</mark> <mark>0)</mark> **<mark>revert</mark>** <mark>InsufficientWETHBalance();</mark>


**C** **V** **F** **-** **4** **3** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** S w a p R                - u t e r 0 2 E x e c u t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t i s a g           -           - d p r a c t i c e t           - p u t a c           - m m e n t i n t           - a n e m p t y b l           - c k t           - e x p l a i n


w h y t h e b l         - c k i s e m p t y .


9 6 9 6 <mark>receive()</mark> **<mark>external</mark>** **<mark>payable</mark>** <mark>{}</mark>


2 3


**C** **V** **F** **-** **4** **4** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** U n i s w a p V 3 E x e c u t                - r . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h e s e f i l e s .


4 4 **<mark>import</mark>** <mark>{Owned}</mark> <mark>from</mark> <mark>"solmate/src/auth/Owned.sol";</mark>

5 5 **<mark>import</mark>** <mark>{SafeTransferLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/SafeTransferLib.sol</mark>

_<mark>�→</mark>_ <mark>";</mark>

6 6 **<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC20.sol";</mark>


**C** **V** **F** **-** **4** **5** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** U n i s w a p V 3 E x e c u t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h i s v a r i a b l e s h          - u l d b e ” I U n i V 3 S w a p R          - u t e r ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _U_ _n_ _i_ _s_ _w_ _a_ _p_ _V_ _3_ _E_ _x_ _e_ _c_ _u_ _t_ _o_ _r_ _h_ _a_ _s_ _b_ _e_ _e_ _n_ _d_ _e_ _l_ _e_ _t_ _e_ _d_ _._


1 9 1 9 **<mark>address</mark>** **<mark>public</mark>** <mark>immutable</mark> <mark>swapRouter;</mark>


**C** **V** **F** **-** **4** **6** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** U n i s w a p V 3 E x e c u t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h e ” _ s w a p R          - u t e r ” a r g u m e n t s h          - u l d b e ” I U          

n i V 3 S w a p R            - u t e r ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _U_ _n_ _i_ _s_ _w_ _a_ _p_ _V_ _3_ _E_ _x_ _e_ _c_ _u_ _t_ _o_ _r_ _h_ _a_ _s_ _b_ _e_ _e_ _n_ _d_ _e_ _l_ _e_ _t_ _e_ _d_ _._


2 2 2 2 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_reactor,</mark> **<mark>address</mark>** <mark>_swapRouter,</mark> **<mark>address</mark>** <mark>_owner)</mark>

_<mark>�→</mark>_ <mark>Owned(_owner)</mark> <mark>{</mark>


**C** **V** **F** **-** **4** **7** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** B a s e R e a c t                - r . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h e s e f i l e s .


4 4 **<mark>import</mark>** <mark>{SafeTransferLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/SafeTransferLib.sol</mark>

_<mark>�→</mark>_ <mark>";</mark>


8 8 **<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC20.sol";</mark>


2 4


**C** **V** **F** **-** **4** **8** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** B a s e R e a c t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e           - f t h i s v a r i a b l e s h           - u l d b e ” P e r m i t 2 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _e_ _r_ _e_ _i_ _s_ _n_ _o_ _I_ _P_ _e_ _r_ _m_ _i_ _t_ _2_ _i_ _n_ _t_ _e_ _r_ _f_ _a_ _c_ _e_ _b_ _e_ _c_ _a_ _u_ _s_ _e_ _p_ _e_ _r_ _m_ _i_ _t_ _2_ _c_ _a_ _n_ _b_ _e_ _e_ _i_ _t_ _h_ _e_ _r_ _I_ _S_ _i_ _g_ _n_ _a_ _-_


_t_ _u_ _r_ _e_ _T_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _o_ _r_ _I_ _A_ _l_ _l_ _o_ _w_ _a_ _n_ _c_ _e_ _T_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _._ _N_ _o_ _a_ _c_ _t_ _i_ _o_ _n_ _t_ _a_ _k_ _e_ _n_ _._


3 1 3 1 **<mark>address</mark>** **<mark>public</mark>** <mark>immutable</mark> <mark>permit2;</mark>


**C** **V** **F** **-** **4** **9** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** B a s e R e a c t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e           - f t h e ” _ p e r m i t 2 ” a r g u m e n t s h           - u l d b e ” P e r m i t 2 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _e_ _r_ _e_ _i_ _s_ _n_ _o_ _I_ _P_ _e_ _r_ _m_ _i_ _t_ _2_ _i_ _n_ _t_ _e_ _r_ _f_ _a_ _c_ _e_ _b_ _e_ _c_ _a_ _u_ _s_ _e_ _p_ _e_ _r_ _m_ _i_ _t_ _2_ _c_ _a_ _n_ _b_ _e_ _e_ _i_ _t_ _h_ _e_ _r_ _I_ _S_ _i_ _g_ _n_ _a_ _-_


_t_ _u_ _r_ _e_ _T_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _o_ _r_ _I_ _A_ _l_ _l_ _o_ _w_ _a_ _n_ _c_ _e_ _T_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _._ _N_ _o_ _a_ _c_ _t_ _i_ _o_ _n_ _t_ _a_ _k_ _e_ _n_ _._


3 4 3 4 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_permit2,</mark> **<mark>uint256</mark>** <mark>_protocolFeeBps,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>_protocolFeeRecipient)</mark>


**C** **V** **F** **-** **5** **0** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** B a s e R e a c t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t i s a g           -           - d p r a c t i c e t           - p u t a c           - m m e n t i n t           - a n e m p t y b l           - c k t           - e x p l a i n


w h y t h e b l         - c k i s e m p t y .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _N_ _o_ _t_ _e_ _t_ _h_ _a_ _t_ _t_ _h_ _i_ _s_ _r_ _e_ _c_ _e_ _i_ _v_ _e_ _f_ _u_ _n_ _c_ _t_ _i_ _o_ _n_ _w_ _i_ _l_ _l_ _b_ _e_ _r_ _e_ _m_ _o_ _v_ _e_ _d_ _a_ _f_ _t_ _e_ _r_ _M_ _a_ _r_ _k_ _’s_ _u_ _p_ _d_ _a_ _t_ _e_ _d_ _-_


_r_ _o_ _t_ _o_ _c_ _o_ _l_ _-_ _f_ _e_ _e_ _s_ _b_ _r_ _a_ _n_ _c_ _h_


4 0 4 0 <mark>receive()</mark> **<mark>external</mark>** **<mark>payable</mark>** <mark>{}</mark>


**C** **V** **F** **-** **5** **1** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** B a s e R e a c t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e           - f t h e ” f i l l C           - n t r a c t ” a r g u m e n t s h           - u l d b e ” I R e a c t           - r C a l l b a c k ” .


7 3 7 3 **<mark>function</mark>** <mark>_fill(ResolvedOrder[]</mark> **<mark>memory</mark>** <mark>orders,</mark> **<mark>address</mark>** <mark>fillContract,</mark>

_<mark>�→</mark>_ **<mark>bytes</mark>** <mark>calldata</mark> <mark>fillData)</mark> **<mark>internal</mark>** <mark>{</mark>


2 5


**C** **V** **F** **-** **5** **2** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** D u t c h L i m i t O r d e r R e a c t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h e ” _ p e r m i t 2 ” a r g u m e n t s h          - u l d b e ” P e r m i t 2 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _e_ _r_ _e_ _i_ _s_ _n_ _o_ _I_ _P_ _e_ _r_ _m_ _i_ _t_ _2_ _i_ _n_ _t_ _e_ _r_ _f_ _a_ _c_ _e_ _b_ _e_ _c_ _a_ _u_ _s_ _e_ _p_ _e_ _r_ _m_ _i_ _t_ _2_ _c_ _a_ _n_ _b_ _e_ _e_ _i_ _t_ _h_ _e_ _r_ _I_ _S_ _i_ _g_ _n_ _a_ _-_


_t_ _u_ _r_ _e_ _T_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _o_ _r_ _I_ _A_ _l_ _l_ _o_ _w_ _a_ _n_ _c_ _e_ _T_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _._ _N_ _o_ _a_ _c_ _t_ _i_ _o_ _n_ _t_ _a_ _k_ _e_ _n_ _._


2 1 2 1 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_permit2,</mark> **<mark>uint256</mark>** <mark>_protocolFeeBps,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>_protocolFeeRecipient)</mark>


**C** **V** **F** **-** **5** **3** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** D u t c h L i m i t O r d e r R e a c t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t i s a g          -          - d p r a c t i c e t          - p u t a c          - m m e n t i n t          - a n e m p t y b l          - c k t          - e x p l a i n


w h y t h e b l         - c k i s e m p t y .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _i_ _s_ _s_ _i_ _m_ _p_ _l_ _y_ _r_ _e_ _q_ _u_ _i_ _r_ _e_ _d_ _t_ _o_ _p_ _a_ _s_ _s_ _p_ _a_ _r_ _a_ _m_ _e_ _t_ _e_ _r_ _s_ _t_ _o_ _p_ _a_ _r_ _e_ _n_ _t_ _c_ _o_ _n_ _s_ _t_ _r_ _u_ _c_ _t_ _o_ _r_ _._ _A_


_c_ _o_ _m_ _m_ _e_ _n_ _t_ _i_ _s_ _u_ _n_ _n_ _e_ _c_ _e_ _s_ _s_ _a_ _r_ _y_ _I_ _M_ _O_ _._


2 3 2 3 <mark>{}</mark>


**C** **V** **F** **-** **5** **4** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e**


E x c l u s i v e D u t c h L i m i t O r d e r R e a c t                                                                - r . s                                                                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h e ” _ p e r m i t 2 ” a r g u m e n t s h          - u l d b e ” P e r m i t 2 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _e_ _r_ _e_ _i_ _s_ _n_ _o_ _I_ _P_ _e_ _r_ _m_ _i_ _t_ _2_ _i_ _n_ _t_ _e_ _r_ _f_ _a_ _c_ _e_ _b_ _e_ _c_ _a_ _u_ _s_ _e_ _p_ _e_ _r_ _m_ _i_ _t_ _2_ _c_ _a_ _n_ _b_ _e_ _e_ _i_ _t_ _h_ _e_ _r_ _I_ _S_ _i_ _g_ _n_ _a_ _-_


_t_ _u_ _r_ _e_ _T_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _o_ _r_ _I_ _A_ _l_ _l_ _o_ _w_ _a_ _n_ _c_ _e_ _T_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _._ _N_ _o_ _a_ _c_ _t_ _i_ _o_ _n_ _t_ _a_ _k_ _e_ _n_ _._


2 9 2 9 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_permit2,</mark> **<mark>uint256</mark>** <mark>_protocolFeeBps,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>_protocolFeeRecipient)</mark>


2 6


**C** **V** **F** **-** **5** **5** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r               - c e d u r a l               - **S** **o** **u** **r** **c** **e**


E x c l u s i v e D u t c h L i m i t O r d e r R e a c t                                                               - r . s                                                               - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t i s a g          -          - d p r a c t i c e t          - p u t a c          - m m e n t i n t          - a n e m p t y b l          - c k t          - e x p l a i n


w h y t h e b l        - c k i s e m p t y .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _i_ _s_ _s_ _i_ _m_ _p_ _l_ _y_ _r_ _e_ _q_ _u_ _i_ _r_ _e_ _d_ _t_ _o_ _p_ _a_ _s_ _s_ _p_ _a_ _r_ _a_ _m_ _e_ _t_ _e_ _r_ _s_ _t_ _o_ _p_ _a_ _r_ _e_ _n_ _t_ _c_ _o_ _n_ _s_ _t_ _r_ _u_ _c_ _t_ _o_ _r_ _._ _A_


_c_ _o_ _m_ _m_ _e_ _n_ _t_ _i_ _s_ _u_ _n_ _n_ _e_ _c_ _e_ _s_ _s_ _a_ _r_ _y_ _I_ _M_ _O_ _._


3 1 3 1 <mark>{}</mark>


**C** **V** **F** **-** **5** **6** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e               - **S** **o** **u** **r** **c** **e** L i m i t O r d e r R e a c t               - r . s               - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h e ” _ p e r m i t 2 ” a r g u m e n t s h          - u l d b e ” P e r m i t 2 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _e_ _r_ _e_ _i_ _s_ _n_ _o_ _I_ _P_ _e_ _r_ _m_ _i_ _t_ _2_ _i_ _n_ _t_ _e_ _r_ _f_ _a_ _c_ _e_ _b_ _e_ _c_ _a_ _u_ _s_ _e_ _p_ _e_ _r_ _m_ _i_ _t_ _2_ _c_ _a_ _n_ _b_ _e_ _e_ _i_ _t_ _h_ _e_ _r_ _I_ _S_ _i_ _g_ _n_ _a_ _-_


_t_ _u_ _r_ _e_ _T_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _o_ _r_ _I_ _A_ _l_ _l_ _o_ _w_ _a_ _n_ _c_ _e_ _T_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _._ _N_ _o_ _a_ _c_ _t_ _i_ _o_ _n_ _t_ _a_ _k_ _e_ _n_ _._


1 5 1 5 **<mark>constructor</mark>** <mark>(</mark> **<mark>address</mark>** <mark>_permit2,</mark> **<mark>uint256</mark>** <mark>_protocolFeeBps,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>_protocolFeeRecipient)</mark>


**C** **V** **F** **-** **5** **7** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r               - c e d u r a l               - **S** **o** **u** **r** **c** **e** L i m i t O r d e r R e a c t               - r . s               - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t i s a g          -          - d p r a c t i c e t          - p u t a c          - m m e n t i n t          - a n e m p t y b l          - c k t          - e x p l a i n


w h y t h e b l        - c k i s e m p t y .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _i_ _s_ _s_ _i_ _m_ _p_ _l_ _y_ _r_ _e_ _q_ _u_ _i_ _r_ _e_ _d_ _t_ _o_ _p_ _a_ _s_ _s_ _p_ _a_ _r_ _a_ _m_ _e_ _t_ _e_ _r_ _s_ _t_ _o_ _p_ _a_ _r_ _e_ _n_ _t_ _c_ _o_ _n_ _s_ _t_ _r_ _u_ _c_ _t_ _o_ _r_ _._ _A_


_c_ _o_ _m_ _m_ _e_ _n_ _t_ _i_ _s_ _u_ _n_ _n_ _e_ _c_ _e_ _s_ _s_ _a_ _r_ _y_ _I_ _M_ _O_ _._


1 7 1 7 <mark>{}</mark>


2 7


**C** **V** **F** **-** **5** **8** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** C u r r e n c y L i b r a r y . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h e s e f i l e s .


4 4 **<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC20.sol";</mark>


7 7 **<mark>import</mark>** <mark>{SafeTransferLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/SafeTransferLib.sol</mark>

_<mark>�→</mark>_ <mark>";</mark>


**C** **V** **F** **-** **5** **9** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** C u r r e n c y L i b r a r y . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** D e f i n i n g a t          - p          - l e v e l c          - n s t a n t i n a f i l e n a m e d a f t e r a l i b r a r y m a k e s i t h a r d e r


t                  - n a v i g a t e t h r                  - u g h c                  - d e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r e i t h e r m          - v i n g t h e c          - n s t a n t d e c l a r a t i          - n i n t          - t h e l i b r a r y          - r


m        - v i n g i t i n t        - a s e p a r a t e f i l e n a m e d ” c        - n s t a n t s . s        - l ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _K_ _e_ _e_ _p_ _i_ _n_ _g_ _t_ _o_ _p_ _l_ _e_ _v_ _e_ _l_ _t_ _o_ _a_ _v_ _o_ _i_ _d_ _h_ _a_ _v_ _i_ _n_ _g_ _t_ _o_ _u_ _s_ _e_ _l_ _o_ _n_ _g_ _e_ _r_ _v_ _a_ _r_ _i_ _a_ _b_ _l_ _e_ _r_ _e_ _f_ _e_ _r_ _e_ _n_ _c_ _e_ _s_


9 9 **<mark>address</mark>** **<mark>constant</mark>** <mark>NATIVE</mark> <mark>=</mark> <mark>0x0000000000000000000000000000000000000000</mark>

_<mark>�→</mark>_ <mark>;</mark>


**C** **V** **F** **-** **6** **0** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** C u r r e n c y L i b r a r y . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h e ” c u r r e n c y ” a r g u m e n t s h          - u l d b e ’ I E R C 2 0 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _‘_ _c_ _u_ _r_ _r_ _e_ _n_ _c_ _y_ _‘_ _i_ _s_ _n_ _o_ _t_ _I_ _E_ _R_ _C_ _2_ _0_ _b_ _e_ _c_ _a_ _u_ _s_ _e_ _i_ _t_ _c_ _a_ _n_ _b_ _e_ _n_ _a_ _t_ _i_ _v_ _e_ _E_ _T_ _H_ _a_ _s_ _w_ _e_ _l_ _l_ _l_


2 3 2 3 **<mark>function</mark>** <mark>balanceOf(</mark> **<mark>address</mark>** <mark>currency,</mark> **<mark>address</mark>** <mark>addr)</mark> **<mark>internal</mark>** **<mark>view</mark>**

_<mark>�→</mark>_ **<mark>returns</mark>** <mark>(</mark> **<mark>uint256</mark>** **<mark>balance</mark>** <mark>)</mark> <mark>{</mark>


3 5 3 5 **<mark>function</mark>** **<mark>transfer</mark>** <mark>(</mark> **<mark>address</mark>** <mark>currency,</mark> **<mark>address</mark>** <mark>recipient,</mark> **<mark>uint256</mark>**

_<mark>�→</mark>_ <mark>amount)</mark> **<mark>internal</mark>** <mark>{</mark>


5 0 5 0 **<mark>function</mark>** <mark>transferFromDirectTaker(</mark> **<mark>address</mark>** <mark>currency,</mark> **<mark>address</mark>** <mark>recipient</mark>

_<mark>�→</mark>_ <mark>,</mark> **<mark>uint256</mark>** <mark>amount,</mark> **<mark>address</mark>** <mark>permit2)</mark> **<mark>internal</mark>** <mark>{</mark>


6 2 6 2 **<mark>function</mark>** <mark>isNative(</mark> **<mark>address</mark>** <mark>currency)</mark> **<mark>internal</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>bool</mark>** <mark>)</mark> <mark>{</mark>


2 8


**C** **V** **F** **-** **6** **1** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r               - c e d u r a l               - **S** **o** **u** **r** **c** **e** R e s               - l v e d O r d e r L i b . s               - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t e r m ” f i l l e r ” i s n          - t c          - n v e n t i          - n a l . T h e c          - n v e n t i          - n a l t e r m i s ” t a k e r ” .


1 3 1 3 <mark>///</mark> <mark>@param</mark> <mark>filler</mark> <mark>The</mark> <mark>filler</mark> <mark>of</mark> <mark>the</mark> <mark>order</mark>


**C** **V** **F** **-** **6** **2** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r               - c e d u r a l               - **S** **o** **u** **r** **c** **e** E x p e c t e d B a l a n c e L i b . s               - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** D e c l a r i n g a t         - p         - l e v e l s t r u c t u r e i n a f i l e n a m e d a f t e r a l i b r a r y m a k e s i t h a r d e r


t                  - n a v i g a t e t h r                  - u g h c                  - d e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r e i t h e r m          - v i n g t h e s t r u c t u r e d e c l a r a t i          - n i n t          - t h e l i b r a r y,          - r


m        - v i n g i t i n t        - a s e p a r a t e f i l e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _K_ _e_ _e_ _p_ _i_ _n_ _g_ _t_ _o_ _p_ _l_ _e_ _v_ _e_ _l_ _t_ _o_ _a_ _v_ _o_ _i_ _d_ _h_ _a_ _v_ _i_ _n_ _g_ _t_ _o_ _u_ _s_ _e_ _l_ _o_ _n_ _g_ _e_ _r_ _v_ _a_ _r_ _i_ _a_ _b_ _l_ _e_ _r_ _e_ _f_ _e_ _r_ _e_ _n_ _c_ _e_ _s_


7 7 **<mark>struct</mark>** <mark>ExpectedBalance</mark> <mark>{</mark>


**C** **V** **F** **-** **6** **3** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e               - **S** **o** **u** **r** **c** **e** E x p e c t e d B a l a n c e L i b . s               - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h i s f i e l d s h          - u l d b e ” I E R C 2 0 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _‘_ _t_ _o_ _k_ _e_ _n_ _‘_ _c_ _a_ _n_ _b_ _e_ _n_ _a_ _t_ _i_ _v_ _e_ _E_ _T_ _H_ _a_ _s_ _w_ _e_ _l_ _l_ _,_ _s_ _o_ _t_ _h_ _i_ _s_ _i_ _s_ _u_ _n_ _t_ _r_ _u_ _e_ _._


9 9 **<mark>address</mark>** <mark>token;</mark>


**C** **V** **F** **-** **6** **4** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b               - p t i m a l               - **S** **o** **u** **r** **c** **e** E x p e c t e d B a l a n c e L i b . s               - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h i s e r r          - r c          - u l d b e m a d e m          - r e u s e f u l b y a d d i n g c e r t a i n p a r a m e t e r s


i n t                           - i t .


1 6 1 6 <mark>error</mark> <mark>InsufficientOutput();</mark>


2 9


**C** **V** **F** **-** **6** **5** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** D u t c h D e c a y L i b . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h i s f i l e .


6 6 **<mark>import</mark>** <mark>{FixedPointMathLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/FixedPointMathLib</mark>

_<mark>�→</mark>_ <mark>.sol";</mark>


**C** **V** **F** **-** **6** **6** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** D u t c h D e c a y L i b . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** S h           - u l d b e ” < = ” i n s t e a d           - f ” < ” .


2 8 2 8 <mark>}</mark> **<mark>else</mark>** **<mark>if</mark>** <mark>(endTime</mark> <mark><</mark> **<mark>block</mark>** <mark>.</mark> **<mark>timestamp</mark>** <mark>||</mark> <mark>startAmount</mark> <mark>==</mark> <mark>endAmount</mark> <mark>||</mark>

_<mark>�→</mark>_ <mark>startTime</mark> <mark>==</mark> <mark>endTime)</mark> <mark>{</mark>


**C** **V** **F** **-** **6** **7** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** D u t c h D e c a y L i b . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** S h           - u l d b e ”           - = ” i n s t e a d           - f ”           - ” .


3 0 3 0 <mark>}</mark> **<mark>else</mark>** **<mark>if</mark>** <mark>(startTime</mark> <mark>></mark> **<mark>block</mark>** <mark>.</mark> **<mark>timestamp</mark>** <mark>)</mark> <mark>{</mark>


**C** **V** **F** **-** **6** **8** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** E x c l u s i v i t y O v e r r i d e L i b . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h i s f i l e .


4 4 **<mark>import</mark>** <mark>{FixedPointMathLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/FixedPointMathLib</mark>

_<mark>�→</mark>_ <mark>.sol";</mark>


3 0


**C** **V** **F** **-** **6** **9** **.** **I** **N** **F** **O**


              - **C** **a** **t** **e** **g** **o** **r** **y** P r               - c e d u r a l               - **S** **o** **u** **r** **c** **e** L i m i t O r d e r L i b . s               - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** D e c l a r i n g a t         - p         - l e v e l s t r u c t u r e i n a f i l e n a m e d a f t e r a l i b r a r y m a k e s i t h a r d e r


t                 - n a v i g a t e t h r                 - u g h c                 - d e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r e i t h e r m          - v i n g t h e s t r u c t u r e d e c l a r a t i          - n i n t          - t h e l i b r a r y          - r


m       - v i n g i n t       - a s e p a r a t e f i l e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _K_ _e_ _e_ _p_ _i_ _n_ _g_ _t_ _o_ _p_ _l_ _e_ _v_ _e_ _l_ _t_ _o_ _a_ _v_ _o_ _i_ _d_ _h_ _a_ _v_ _i_ _n_ _g_ _t_ _o_ _u_ _s_ _e_ _l_ _o_ _n_ _g_ _e_ _r_ _v_ _a_ _r_ _i_ _a_ _b_ _l_ _e_ _r_ _e_ _f_ _e_ _r_ _e_ _n_ _c_ _e_ _s_


7 7 **<mark>struct</mark>** <mark>LimitOrder</mark> <mark>{</mark>


**C** **V** **F** **-** **7** **0** **.** **I** **N** **F** **O**


              - **C** **a** **t** **e** **g** **o** **r** **y** P r               - c e d u r a l               - **S** **o** **u** **r** **c** **e** P e r m i t 2 L i b . s               - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h i s f i l e .


4 4 **<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC20.sol";</mark>


**C** **V** **F** **-** **7** **1** **.** **I** **N** **F** **O**


              - **C** **a** **t** **e** **g** **o** **r** **y** P r               - c e d u r a l               - **S** **o** **u** **r** **c** **e**


E x c l u s i v e D u t c h L i m i t O r d e r L i b . s                                                               - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** D e c l a r i n g a t         - p         - l e v e l s t r u c t u r e i n a f i l e n a m e d a f t e r a l i b r a r y m a k e s i t h a r d e r


t                 - n a v i g a t e t h r                 - u g h c                 - d e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r e i t h e r m          - v i n g t h e s t r u c t u r e d e c l a r a t i          - n i n t          - t h e l i b r a r y          - r


m       - v i n g i t i n t       - a s e p a r a t e f i l e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _K_ _e_ _e_ _p_ _i_ _n_ _g_ _t_ _o_ _p_ _l_ _e_ _v_ _e_ _l_ _t_ _o_ _a_ _v_ _o_ _i_ _d_ _h_ _a_ _v_ _i_ _n_ _g_ _t_ _o_ _u_ _s_ _e_ _l_ _o_ _n_ _g_ _e_ _r_ _v_ _a_ _r_ _i_ _a_ _b_ _l_ _e_ _r_ _e_ _f_ _e_ _r_ _e_ _n_ _c_ _e_ _s_ _._


7 7 **<mark>struct</mark>** <mark>ExclusiveDutchLimitOrder</mark> <mark>{</mark>


3 1


**C** **V** **F** **-** **7** **2** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e**


E x c l u s i v e D u t c h L i m i t O r d e r L i b . s                                                                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s a p p r          - a c h i s e r r          - r p r          - n e a s i t i s e a s y t          - f          - r g e t t          - u p d a t e t h e h a s h c          - d e


w h e n c h a n g i n g t h e         - r d e r f i e l d s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C           - n s i d e r d           - i n g s           - m e s a f e t y c h e c k h e r e .


5 7 5 7 **<mark>bytes</mark>** <mark>.concat(</mark>


**C** **V** **F** **-** **7** **3** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** D u t c h L i m i t O r d e r L i b . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** D e c l a r i n g t          - p          - l e v e l s t r u c t u r e s i n a f i l e n a m e d a f t e r a l i b r a r y m a k e s i t h a r d e r


t                  - n a v i g a t e t h r                  - u g h c                  - d e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C           - n s i d e r e i t h e r m           - v i n g t h e s t r u c t u r e d e f i n i t i           - n s i n t           - t h e l i b r a r y           - r m           - v           

i n g t h e m i n t                            - a s e p a r a t e f i l e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _K_ _e_ _e_ _p_ _i_ _n_ _g_ _t_ _o_ _p_ _l_ _e_ _v_ _e_ _l_ _t_ _o_ _a_ _v_ _o_ _i_ _d_ _h_ _a_ _v_ _i_ _n_ _g_ _t_ _o_ _u_ _s_ _e_ _l_ _o_ _n_ _g_ _e_ _r_ _v_ _a_ _r_ _i_ _a_ _b_ _l_ _e_ _r_ _e_ _f_ _e_ _r_ _e_ _n_ _c_ _e_ _s_ _._


7 7 **<mark>struct</mark>** <mark>DutchOutput</mark> <mark>{</mark>


2 1 2 1 **<mark>struct</mark>** <mark>DutchInput</mark> <mark>{</mark>


3 0 3 0 **<mark>struct</mark>** <mark>DutchLimitOrder</mark> <mark>{</mark>


**C** **V** **F** **-** **7** **4** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** D u t c h L i m i t O r d e r L i b . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e           - f t h e s e f i e l d s s h           - u l d b e ” I E R C 2 0 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _y_ _p_ _e_ _m_ _u_ _s_ _t_ _r_ _e_ _m_ _a_ _i_ _n_ _”_ _a_ _d_ _d_ _r_ _e_ _s_ _s_ _”_ _a_ _s_ _t_ _o_ _k_ _e_ _n_ _c_ _a_ _n_ _b_ _e_ _n_ _a_ _t_ _i_ _v_ _e_ _E_ _T_ _H_ _a_ _s_ _w_ _e_ _l_ _l_ _._


9 9 **<mark>address</mark>** <mark>token;</mark>


2 3 2 3 **<mark>address</mark>** <mark>token;</mark>


3 2


**C** **V** **F** **-** **7** **5** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** D u t c h L i m i t O r d e r L i b . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s a p p r          - a c h i s e r r          - r p r          - n e a s i t i s e a s y t          - f          - r g e t t          - u p d a t e t h e h a s h c          - d e


w h e n c h a n g i n g t h e         - r d e r f i e l d s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r d          - i n g s          - m e s a f e t y c h e c k h e r e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _i_ _s_ _a_ _l_ _i_ _m_ _i_ _t_ _a_ _t_ _i_ _o_ _n_ _o_ _f_ _f_ _o_ _r_ _g_ _e_ _._ _W_ _e_ _h_ _a_ _v_ _e_ _t_ _e_ _s_ _t_ _s_ _i_ _n_ _o_ _u_ _r_ _S_ _D_ _K_ _t_ _o_ _s_ _a_ _f_ _e_ _t_ _y_ _t_ _e_ _s_ _t_ _t_ _h_ _i_ _s_ _._


9 9 9 9 <mark>abi.encode(</mark>


**C** **V** **F** **-** **7** **6** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** O r d e r Q u                - t e r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e r e t u r n t y p e s h          - u l d b e ” I R e a c t          - r ” .


2 9 2 9 **<mark>function</mark>** <mark>getReactor(</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>order)</mark> **<mark>public</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>**

_<mark>�→</mark>_ **<mark>payable</mark>** <mark>reactor)</mark> <mark>{</mark>


**C** **V** **F** **-** **7** **7** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** I R e a c t                - r . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h e ” f i l l C          - n t r a c t ” a r g u m e n t s s h          - u l d b e ” I R e a c t          - r C a l l b a c k ” .


1 2 1 2 **<mark>function</mark>** <mark>execute(SignedOrder</mark> <mark>calldata</mark> <mark>order,</mark> **<mark>address</mark>** <mark>fillContract,</mark>

_<mark>�→</mark>_ **<mark>bytes</mark>** <mark>calldata</mark> <mark>fillData)</mark> **<mark>external</mark>** **<mark>payable</mark>** <mark>;</mark>


1 8 1 8 **<mark>function</mark>** <mark>executeBatch(SignedOrder[]</mark> <mark>calldata</mark> <mark>orders,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ <mark>fillContract,</mark> **<mark>bytes</mark>** <mark>calldata</mark> <mark>fillData)</mark>


**C** **V** **F** **-** **7** **8** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** I R e a c t                - r C a l l b a c k . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t e r m ” f i l l e r ” i s n          - t c          - n v e n t i          - n a l . T h e c          - n v e n t i          - n a l t e r m i s ” t a k e r ” .


1 0 1 0 <mark>///</mark> <mark>@param</mark> <mark>filler</mark> <mark>The</mark> <mark>address</mark> <mark>who</mark> <mark>called</mark> <mark>execute</mark> <mark>on</mark> <mark>the</mark> <mark>reactor</mark>


3 3


**C** **V** **F** **-** **7** **9** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** I V a l i d a t i                - n C a l l b a c k . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t e r m ” f i l l e r ” i s n          - t c          - n v e n t i          - n a l . T h e c          - n v e n t i          - n a l t e r m i s ” t a k e r ” .


9 9 <mark>///</mark> <mark>@param</mark> <mark>filler</mark> <mark>The</mark> <mark>filler</mark> <mark>of</mark> <mark>the</mark> <mark>order</mark>


**C** **V** **F** **-** **8** **0** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** I S w a p R                - u t e r 0 2 . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** D e c l a r i n g a t         - p         - l e v e l s t r u c t i n a f i l e n a m e d a f t e r a n i n t e r f a c e m a k e s i t h a r d e r


t                  - n a v i g a t e t h r                  - u g h c                  - d e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r e i t h e r m          - v i n g t h e s t r u c t d e f i n i t i          - n i n t          - t h e i n t e r f a c e          - r m          - v          

i n g i t i n t                            - a s e p a r a t e f i l e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _K_ _e_ _e_ _p_ _i_ _n_ _g_ _t_ _o_ _p_ _l_ _e_ _v_ _e_ _l_ _t_ _o_ _a_ _v_ _o_ _i_ _d_ _h_ _a_ _v_ _i_ _n_ _g_ _t_ _o_ _u_ _s_ _e_ _l_ _o_ _n_ _g_ _e_ _r_ _v_ _a_ _r_ _i_ _a_ _b_ _l_ _e_ _r_ _e_ _f_ _e_ _r_ _e_ _n_ _c_ _e_ _s_ _._


4 4 **<mark>struct</mark>** <mark>ExactInputSingleParams</mark> <mark>{</mark>


**C** **V** **F** **-** **8** **1** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** I S w a p R                - u t e r 0 2 . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h e s e f i e l d s s h          - u l d b e ” I E R C 2 0 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _s_ _t_ _r_ _u_ _c_ _t_ _i_ _s_ _t_ _a_ _k_ _e_ _n_ _f_ _r_ _o_ _m_ _U_ _n_ _i_ _s_ _w_ _a_ _p_ _’s_ _I_ _S_ _w_ _a_ _p_ _R_ _o_ _u_ _t_ _e_ _r_ _i_ _n_ _t_ _e_ _r_ _f_ _a_ _c_ _e_ _a_ _n_ _d_ _s_ _h_ _o_ _u_ _l_ _d_


_n_ _o_ _t_ _b_ _e_ _c_ _h_ _a_ _n_ _g_ _e_ _d_ _._


5 5 **<mark>address</mark>** <mark>tokenIn;</mark>

6 6 **<mark>address</mark>** <mark>tokenOut;</mark>


**C** **V** **F** **-** **8** **2** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** I S w a p R                - u t e r 0 2 . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e r e t u r n t y p e s h          - u l d b e ” I W E T H 9 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _s_ _t_ _r_ _u_ _c_ _t_ _i_ _s_ _t_ _a_ _k_ _e_ _n_ _f_ _r_ _o_ _m_ _U_ _n_ _i_ _s_ _w_ _a_ _p_ _’s_ _I_ _S_ _w_ _a_ _p_ _R_ _o_ _u_ _t_ _e_ _r_ _i_ _n_ _t_ _e_ _r_ _f_ _a_ _c_ _e_ _a_ _n_ _d_ _s_ _h_ _o_ _u_ _l_ _d_


_n_ _o_ _t_ _b_ _e_ _c_ _h_ _a_ _n_ _g_ _e_ _d_ _._


2 2 2 2 **<mark>function</mark>** <mark>WETH9()</mark> **<mark>external</mark>** **<mark>view</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>address</mark>** <mark>);</mark>


3 4


**C** **V** **F** **-** **8** **3** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d n a m i n g                - **S** **o** **u** **r** **c** **e** R e a c t                - r S t r u c t s . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e f i l e n a m e ” R e a c t          - r S t r u c t s . s          - l ” i s c          - n f u s i n g, a s          - n e c          - u l d t h i n k t h a t a


c            - n t r a c t            - r i n t e r f a c e            - r l i b r a r y n a m e d ” R e a c t            - r S t r u c t s ” i s d e f i n e d i n t h i s f i l e, w h i l e t h i s i s


n            - t t h e c a s e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r r e n a m i n g t          - ” r e a c t          - r _ s t r u c t s . s          - l ”          - r j u s t ” t y p e s . s          - l ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _K_ _e_ _e_ _p_ _i_ _n_ _g_ _a_ _s_ _i_ _s_ _b_ _e_ _c_ _a_ _u_ _s_ _e_ _o_ _t_ _h_ _e_ _r_ _p_ _r_ _o_ _j_ _e_ _c_ _t_ _s_ _h_ _a_ _v_ _e_ _u_ _s_ _e_ _d_ _s_ _i_ _m_ _i_ _l_ _a_ _r_ _c_ _o_ _n_ _v_ _e_ _n_ _t_ _i_ _o_ _n_ _._


1 1 <mark>//</mark> <mark>SPDX-License-Identifier:</mark> <mark>GPL-2.0-or-later</mark>


**C** **V** **F** **-** **8** **4** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** R e a c t                - r S t r u c t s . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h i s f i e l d s h          - u l d b e ” I R e a c t          - r ” .


1 0 1 0 **<mark>address</mark>** <mark>reactor;</mark>


**C** **V** **F** **-** **8** **5** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** R e a c t                - r S t r u c t s . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h i s f i e l d s h          - u l d b e ” I V a l i d a t i          - n C a l l b a c k ” .


1 9 1 9 **<mark>address</mark>** <mark>validationContract;</mark>


**C** **V** **F** **-** **8** **6** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** R e a c t                - r S t r u c t s . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e          - f t h i s f i e l d s h          - u l d b e ” I E R C 2 0 ” .


2 6 2 6 **<mark>address</mark>** <mark>token;</mark>


3 5


**C** **V** **F** **-** **8** **7** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** R e a c t                - r S t r u c t s . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e           - f t h i s f i e l d s h           - u l d b e ” I E R C 2 0 ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _S_ _h_ _o_ _u_ _l_ _d_ _n_ _o_ _t_ _b_ _e_ _c_ _h_ _a_ _n_ _g_ _e_ _d_ _a_ _s_ _o_ _u_ _t_ _p_ _u_ _t_ _t_ _o_ _k_ _e_ _n_ _c_ _a_ _n_ _b_ _e_ _n_ _a_ _t_ _i_ _v_ _e_ _E_ _T_ _H_ _a_ _s_ _w_ _e_ _l_ _l_ _._


3 4 3 4 **<mark>address</mark>** <mark>token;</mark>


**C** **V** **F** **-** **8** **8** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** I P S F e e s . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W e d i d n ’ t r e v i e w t h e s e f i l e s .


4 4 **<mark>import</mark>** <mark>{SafeTransferLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/SafeTransferLib.sol</mark>

_<mark>�→</mark>_ <mark>";</mark>

5 5 **<mark>import</mark>** <mark>{FixedPointMathLib}</mark> <mark>from</mark> <mark>"solmate/src/utils/FixedPointMathLib</mark>

_<mark>�→</mark>_ <mark>.sol";</mark>

6 6 **<mark>import</mark>** <mark>{ERC20}</mark> <mark>from</mark> <mark>"solmate/src/tokens/ERC20.sol";</mark>


**C** **V** **F** **-** **8** **9** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** I P S F e e s . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e e r r           - r s c           - u l d b e m a d e m           - r e u s e f u l b y a d d i n g s           - m e p a r a m e t e r s


i n t                            - t h e m .


1 6 1 6 <mark>error</mark> <mark>InvalidFee();</mark>


1 8 1 8 <mark>error</mark> <mark>UnauthorizedFeeRecipient();</mark>

1 9 1 9 <mark>error</mark> <mark>FailedToSendEther();</mark>


**C** **V** **F** **-** **9** **0** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e                - **S** **o** **u** **r** **c** **e** I P S F e e s . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e           - f t h e f i r s t k e y s h           - u l d b e ” I E R C 2 0 ” .


3 2 3 2 **<mark>mapping</mark>** <mark>(</mark> **<mark>address</mark>** <mark>=></mark> **<mark>mapping</mark>** <mark>(</mark> **<mark>address</mark>** <mark>=></mark> **<mark>uint256</mark>** <mark>))</mark> **<mark>public</mark>** <mark>feesOwed;</mark>


3 6


**C** **V** **F** **-** **9** **1** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** S u b                - p t i m a l                - **S** **o** **u** **r** **c** **e** I P S F e e s . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e e x p r e s s i          - n ” f e e s O w e d [          - u t p u t . t          - k e n ] ” i s c a l c u l a t e d t w i c e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r c a l c u l a t i n g          - n c e a n d r e u s i n g .


6 8 6 8 <mark>feesOwed[output.token][PROTOCOL_FEE_RECIPIENT_STORED]</mark> <mark>+=</mark>

_<mark>�→</mark>_ <mark>protocolFeeAmount;</mark>


7 0 7 0 <mark>feesOwed[output.token][output.recipient]</mark> <mark>+=</mark> <mark>interfaceFeeAmount;</mark>


**C** **V** **F** **-** **9** **2** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i                - r                - **S** **o** **u** **r** **c** **e** I P S F e e s . s                - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i          - n s h          - u l d e m i t s          - m e e v e n t .


9 9 9 9 **<mark>function</mark>** <mark>setProtocolFeeRecipient(</mark> **<mark>address</mark>** <mark>_protocolFeeRecipient)</mark>

_<mark>�→</mark>_ **<mark>external</mark>** <mark>onlyProtocolFeeRecipient</mark> <mark>{</mark>


**C** **V** **F** **-** **9** **3** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** R e a c t                - r E v e n t s . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h i s c          - n t r a c t c          - u l d b e t u r n e d i n t          - a n i n t e r f a c e .


7 7 **<mark>contract</mark>** <mark>ReactorEvents</mark> <mark>{</mark>


**C** **V** **F** **-** **9** **4** **.** **I** **N** **F** **O**


               - **C** **a** **t** **e** **g** **o** **r** **y** P r                - c e d u r a l                - **S** **o** **u** **r** **c** **e** R e a c t                - r E v e n t s . s                - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t e r m s ” f i l l e r ” a n d ”          - f f e r e r ” a r e n          - t c          - n v e n t i          - n a l . T h e c          - n v e n t i          - n a l


t e r m s a r e ” t a k e r ” a n d ” m a k e r ” .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _W_ _i_ _l_ _l_ _f_ _i_ _x_ _i_ _n_ _a_ _n_ _o_ _t_ _h_ _e_ _r_ _P_ _R_ _._


1 0 1 0 <mark>///</mark> <mark>@param</mark> <mark>filler</mark> <mark>The</mark> <mark>address</mark> <mark>which</mark> <mark>executed</mark> <mark>the</mark> <mark>fill</mark>


1 2 1 2 <mark>///</mark> <mark>@param</mark> <mark>offerer</mark> <mark>The</mark> <mark>offerer</mark> <mark>of</mark> <mark>the</mark> <mark>filled</mark> <mark>order</mark>


3 7


d m i t r y @ a b d k c - n s u l t i n g . c - m


t w i t t e r . c - m / A B D K c - n s u l t i n g



a b d k . c - n s u l t i n g


l i n k e d i n . c - m / c - m p a n y / a b d k - c - n s u l t i n g


