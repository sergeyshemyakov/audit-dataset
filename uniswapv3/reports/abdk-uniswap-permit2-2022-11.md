##### v. 1.0 Uniswap

# Permit 2

##### 16th November 2022


**C** **o** **n** **t** **e** **n** **t** **s**


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g** **4**


**2** **I** **n** **t** **r** **o** **d** **u** **c** **t** **i** **o** **n** **5**


**3** **P** **r** **o** **j** **e** **c** **t** **s** **c** **o** **p** **e** **6**


**4** **M** **e** **t** **h** **o** **d** **o** **l** **o** **g** **y** **7**


**5** **O** **u** **r** **f** **i** **n** **d** **i** **n** **g** **s** **8**


**6** **C** **r** **i** **t** **i** **c** **a** **l** **I** **s** **s** **u** **e** **s** **9**


C V F    - 2 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


**7** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s** **1** **0**


C V F    - 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


C V F    - 4 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


C V F    - 1 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 1


C V F    - 1 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 1


C V F    - 1 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 2


C V F    - 1 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 2


C V F    - 2 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 2


C V F    - 2 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 3


C V F    - 2 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 3


C V F    - 3 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 3


C V F    - 4 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 4


C V F    - 5 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 4


**8** **M** **o** **d** **e** **r** **a** **t** **e** **I** **s** **s** **u** **e** **s** **1** **5**


C V F    - 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 5


C V F    - 1 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 5


C V F    - 1 4 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 6


C V F    - 1 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 6


C V F    - 2 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 7


C V F    - 3 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 7


C V F    - 6 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 7


**9** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s** **1** **8**


C V F    - 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 8


C V F    - 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 8


C V F    - 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 8


C V F    - 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 9


C V F    - 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 9


C V F    - 8 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 9


C V F    - 1 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 0


C V F - 1 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 0


C V F - 1 8 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 0


C V F - 2 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 1


C V F - 2 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 1


C V F - 2 8 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 1


C V F - 2 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 2


C V F - 3 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 2


C V F - 3 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 2


C V F - 3 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 3 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 3 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 3 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 3


C V F - 3 8 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 4


C V F - 3 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 4


C V F - 4 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 4


C V F - 4 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 5


C V F - 4 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 5


C V F - 4 4 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 6


C V F - 4 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 6


C V F - 4 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 6


C V F - 4 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 7


C V F - 4 8 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 7


C V F - 4 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 7


C V F - 5 1 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 8


C V F - 5 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 8


C V F - 5 3 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 8


C V F - 5 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 9


C V F - 5 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 9


C V F - 5 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 9


C V F - 5 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 0


C V F - 5 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 0


C V F - 5 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3 1


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g**


# D a t e A u t h    - r D e s c r i p t i    - n


0 . 1 1 6 . 1 1 . 2 2 A . Z v e r y a n s k a y a I n i t i a l D r a f t


0 . 2 1 6 . 1 1 . 2 2 A . Z v e r y a n s k a y a M i n    - r r e v i s i    - n


1 . 0 1 6 . 1 1 . 2 2 A . Z v e r y a n s k a y a R e l e a s e



4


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


5


**3** **P** **r** **o** **j** **e** **c** **t** **s** **c** **o** **p** **e**


W e w e r e a s k e d t - r e v i e w :


    - O r i g i n a l R e p     - s i t     - r y


    - F i x R e p     - s i t     - r y


F i l e s :


**/**


A l l               - w a n c e T r a n s f e r . s               - l E I P 7 1 2 . s               - l P e r m i t 2 . s               - l


P e r m i t E r r               - r s . s               - l S i g n a t u r e T r a n s f e r . s               - l


**i** **n** **t** **e** **r** **f** **a** **c** **e** **s** **/**


I A l l                                    - w a n c e T r a n s f e r . s                                    - l I D A I P e r m i t . s                                    - l I E R C 1 2 7 1 . s                                    - l


I S i g n a t u r e T r a n s f e r . s                                    - l


**l** **i** **b** **r** **a** **r** **i** **e** **s** **/**


A l l               - w a n c e . s               - l P e r m i t 2 L i b . s               - l P e r m i t H a s h . s               - l


S i g n a t u r e V e r i f i c a t i               - n . s               - l



6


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


7


**5** **O** **u** **r** **f** **i** **n** **d** **i** **n** **g** **s**


W e f - u n d 1 c r i t i c a l, 1 2 m a j - r, a n d a f e w l e s s i m p - r t a n t i s s u e s . A l l i d e n t i f i e d C r i t i c a l


i s s u e s h a v e b e e n f i x e d . W e h a v e c h e c k e d t h a t t h e M a j - r i s s u e s t h a t h a v e n - t b e e n


f i x e d, d - n - t p - s e a t h r e a t ( s e e c l i e n t ’s c - m m e n t s i n e a c h c a s e )


#### Issues

Severi ~~t~~ y
## Cri t ical

### Major

###### Modera t e Minor


F i x e d 4 8                                - u t                                - f 5 9 i s s u e s



~~A~~ c ~~t~~ ive

#### **0**


Fixed


**1**


~~A~~ c ~~t~~ ive Fixed


**2** **1** **0**


~~A~~ c ~~t~~ ive Fixed


**0** **7**


~~A~~ c ~~t~~ ive Fixed


**9** **3** **0**


8


**6** **C** **r** **i** **t** **i** **c** **a** **l** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **2** **6** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** O v e r f l          - w / U n d e r f l          - w          - **S** **o** **u** **r** **c** **e** P e r m i t 2 L i b . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** U n c h e c k e d     - v e r f l     - w i s p     - s s i b l e w h e n c     - n v e r t i n g “ a m     - u n t ” t     - “ u i n t 1 6 0 ” .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r u s i n g a c h e c k e d c     - n v e r s i     - n .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _i_ _s_ _p_ _a_ _t_ _c_ _h_ _e_ _d_ _._ _W_ _e_ _n_ _o_ _w_ _s_ _a_ _f_ _e_ _c_ _a_ _s_ _t_ _i_ _n_ _t_ _h_ _e_ _P_ _e_ _r_ _m_ _i_ _t_ _2_ _L_ _i_ _b_ _._


~~<mark>�</mark>~~ <mark>�</mark>

4 8 **<mark>if</mark>** <mark>(!success)</mark> <mark>PERMIT2.transferFrom(</mark> **<mark>address</mark>** <mark>(token),</mark> <mark>from,</mark> <mark>to,</mark> **<mark>uint160</mark>**

_<mark>�→</mark>_ <mark>(amount));</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 8 <mark>amount:</mark> **<mark>uint160</mark>** <mark>(amount),</mark>

~~<mark>�</mark>~~ <mark>�</mark>


9


**7** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **3** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** D          - c u m e n t a t i          - n          - **S** **o** **u** **r** **c** **e** S i g n a t u r e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e l     - g i c, t h a t s e n d s f u n d s t     - t h e s p e n d e r i n c a s e t h e d e s t i n a t i     - n a d d r e s s


i s z e r               -, i s n               - t d               - c u m e n t e d . T h i s l               - g i c l               -               - k s l i k e a n u n n e c e s s a r y               - v e r c               - m p l i c a t i               - n .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r e i t h e r d      - c u m e n t i n g t h i s l      - g i c c l e a r l y      - r r e m      - v i n g i t .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _l_ _o_ _g_ _i_ _c_ _h_ _a_ _s_ _b_ _e_ _e_ _n_ _r_ _e_ _m_ _o_ _v_ _e_ _d_ _._


~~<mark>�</mark>~~ <mark>�</mark>

7 1 **<mark>address</mark>** <mark>recipient</mark> <mark>=</mark> <mark>to</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0)</mark> <mark>?</mark> <mark>permit.spender</mark> <mark>:</mark> <mark>to;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i          - r          - **S** **o** **u** **r** **c** **e** S i g n a t u r e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e l     - g i c     - f h a n d l i n g z e r     - d e s t i n a t i     - n a d d r e s s i s d i f f e r e n t f     - r s i n g l e a n d


b a t c h t r a n s f e r s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r a p p l y i n g t h e s a m e l      - g i c f      - r a l l t r a n s f e r s .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _l_ _o_ _g_ _i_ _c_ _h_ _a_ _s_ _b_ _e_ _e_ _n_ _r_ _e_ _m_ _o_ _v_ _e_ _d_ _._


~~<mark>�</mark>~~ <mark>�</mark>

7 1 **<mark>address</mark>** <mark>recipient</mark> <mark>=</mark> <mark>to</mark> <mark>==</mark> **<mark>address</mark>** <mark>(0)</mark> <mark>?</mark> <mark>permit.spender</mark> <mark>:</mark> <mark>to;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 2 5 <mark>ERC20(permit.tokens[i]).safeTransferFrom(owner,</mark>

_<mark>�→</mark>_ <mark>toAmountPairs[i].to,</mark> <mark>requestedAmount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 0


**C** **V** **F** **-** **1** **0** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** F l a w          - **S** **o** **u** **r** **c** **e** P e r m i t H a s h . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** A s e p a r a t     - r s t r i n g b e t w e e n t h e w i t m e s s t y p e n a m e a n d t h e w i t n e s s t y p e


d      - e s n ’ t g u a r a n t e e u n a m b i g u i t y, a s a w i t n e s s t y p e n a m e m a y c      - n t a i n “ w i t n e s s ) “ a s a


s u b s t r i n g .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r e n s u r i n g t h a t “ w i t n e s T y p e N a m e ” c     - n t a i n s     - n l y a l p h a n u m e r i c


c h a r a c t e r s .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _i_ _s_ _n_ _o_ _w_ _o_ _n_ _e_ _p_ _a_ _r_ _a_ _m_ _e_ _t_ _e_ _r_ _._


~~<mark>�</mark>~~ <mark>�</mark>

9 2 <mark>abi.encodePacked(_PERMIT_TRANSFER_FROM_WITNESS_TYPEHASH_STUB,</mark>

_<mark>�→</mark>_ <mark>witnessTypeName,</mark> <mark>" witness)",</mark> <mark>witnessType)</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 0 <mark>_PERMIT_BATCH_WITNESS_TRANSFER_FROM_TYPEHASH_STUB,</mark>

_<mark>�→</mark>_ <mark>witnessTypeName,</mark> <mark>" witness)",</mark> <mark>witnessType</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **3** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i          - r          - **S** **o** **u** **r** **c** **e** A l l          - w a n c e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s w i l l t h r     - w i n c a s e t h e b a t c h i s e m p t y .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r d     - i n g n     - t h i n g     - r r e v e r t i n g w i t h a m e a n i n g f u l e r r     - r i n s u c h a


c a s e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _m_ _o_ _v_ _e_ _d_ _t_ _h_ _e_ _l_ _o_ _g_ _i_ _c_ _w_ _h_ _e_ _r_ _e_ _w_ _e_ _o_ _n_ _l_ _y_ _c_ _h_ _e_ _c_ _k_ _o_ _n_ _e_ _n_ _o_ _n_ _c_ _e_ _i_ _n_ _t_ _h_ _e_ _b_ _a_ _t_ _c_ _h_ _e_ _d_ _c_ _a_ _s_ _e_


_s_ _o_ _t_ _h_ _i_ _s_ _s_ _h_ _o_ _u_ _l_ _d_ _b_ _e_ _r_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _._


~~<mark>�</mark>~~ <mark>�</mark>

4 8 <mark>PackedAllowance</mark> **<mark>storage</mark>** <mark>allowed</mark> <mark>=</mark> <mark>allowance[owner][permitData.tokens</mark>

_<mark>�→</mark>_ <mark>[0]][permitData.spender];</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 1


**C** **V** **F** **-** **1** **7** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** D          - c u m e n t a t i          - n          - **S** **o** **u** **r** **c** **e** A l l          - w a n c e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e l     - g i c t h a t t r e a t s t y p e ( u i n t 1 6 0 ) . m a x a l l     - w a n c e a n d u n l i m i t e d i s n     - t d     - c     

u m e n t e d a n d l      -      - k s l i k e a n u n n e c e s s a r y      - v e r c      - m p l i c a t i      - n .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r e i t h e r c l e a r l y d     - c u m e n t i n g t h i s l     - g i c     - r r e m     - v i n g i t .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _._


~~<mark>�</mark>~~ <mark>�</mark>

9 5 **<mark>if</mark>** <mark>(maxAmount</mark> <mark>!=</mark> <mark>type(</mark> **<mark>uint160</mark>** <mark>).max)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **9** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** A l l          - w a n c e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e e x p r e s s i     - n “ a l l     - w a n c e s [ m s g . s e n d e r ] ” i s c a l c u l a t e d     - n e v e r y l     -     - p i t e r a     

t i         - n .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r c a l c u l a t i n g     - n c e b e f     - r e t h e l     -     - p .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _b_ _y_ _s_ _a_ _v_ _i_ _n_ _g_ _t_ _h_ _e_ _m_ _s_ _g_ _._ _s_ _e_ _n_ _d_ _e_ _r_ _v_ _a_ _l_ _u_ _e_ _o_ _u_ _t_ _s_ _i_ _d_ _e_ _o_ _f_ _t_ _h_ _e_ _l_ _o_ _o_ _p_ _._


~~<mark>�</mark>~~ <mark>�</mark>

1 1 4 <mark>allowance[</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>][approvals[i].token][approvals[i].spender].</mark>

_<mark>�→</mark>_ <mark>amount</mark> <mark>=</mark> <mark>0;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **1** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** E I P 7 1 2 . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e c     - n t r a c t i s n a m e d “ E I P 7 1 2 ” w h i l e t h e h a s h i s c a l c u l a t e d f r     - m t h e n a m e


“ P e r m i t 2 ”, w h i c h m a k e t h e i m p l e m e n t a t i         - n n         - n f l e x i b l e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r p a s s i n g t h e r e a l c     - n t r a c t ’s n a m e a s a c     - n s t r u c t     - r a r g u m e n t,


h a s h i n g i t i n t h e c      - n s t r u c t      - r a n d s t      - r i n g i n a n i m m u t a b l e v a r i a b l e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _O_ _p_ _t_ _e_ _d_ _t_ _o_ _n_ _o_ _t_ _m_ _a_ _k_ _e_ _t_ _h_ _i_ _s_ _c_ _h_ _a_ _n_ _g_ _e_ _a_ _s_ _i_ _t_ _i_ _s_ _l_ _e_ _s_ _s_ _r_ _e_ _a_ _d_ _a_ _b_ _l_ _e_ _._ _T_ _h_ _i_ _s_ _c_ _h_ _a_ _n_ _g_ _e_ _w_ _o_ _u_ _l_ _d_


_r_ _e_ _q_ _u_ _i_ _r_ _e_ _h_ _a_ _v_ _i_ _n_ _g_ _a_ _b_ _s_ _t_ _r_ _a_ _c_ _t_ _f_ _u_ _n_ _c_ _t_ _i_ _o_ _n_ _s_ _i_ _n_ _b_ _o_ _t_ _h_ _a_ _l_ _l_ _o_ _w_ _a_ _n_ _c_ _e_ _a_ _n_ _d_ _s_ _i_ _g_ _n_ _a_ _t_ _u_ _r_ _e_ _t_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _._


~~<mark>�</mark>~~ <mark>�</mark>

1 3 **<mark>bytes32</mark>** **<mark>private</mark>** **<mark>constant</mark>** <mark>_HASHED_NAME</mark> <mark>=</mark> **<mark>keccak256</mark>** <mark>("Permit2");</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 2


**C** **V** **F** **-** **2** **4** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** P e r m i t 2 L i b . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** H a r d c    - d i n g m a i n n e t a d d r e s s e s i s a b a d p r a c t i c e, a s i t m a k e s i t h a r d e r t    - t e s t


t h e c        - d e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r p a s s i n g t h e P e r m i t 2 a d d r e s s a s a n a r g u m e n t t     - e a c h f u n c t i     - n


t h a t n e e d s i t . A l t e r n a t i v e l y, t u r n t h i s l i b r a r y i n t        - a n e x t r a c t c        - n t r a c t, a c c e p t t h e P e r m i t 2


a d d r e s s a s a c     - n s t r u c t     - r a r g u m e n t a n d s t     - r e i t i n a n i n t e r n a l v a r i a b l e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _O_ _p_ _t_ _e_ _d_ _t_ _o_ _n_ _o_ _t_ _m_ _a_ _k_ _e_ _t_ _h_ _i_ _s_ _c_ _h_ _a_ _n_ _g_ _e_ _a_ _s_ _i_ _t_ _w_ _o_ _u_ _l_ _d_ _e_ _i_ _t_ _h_ _e_ _r_ _b_ _e_ _m_ _o_ _r_ _e_ _d_ _i_ _f_ _f_ _i_ _c_ _u_ _l_ _t_ _f_ _r_ _o_ _m_


_a_ _n_ _i_ _n_ _t_ _e_ _g_ _r_ _a_ _t_ _o_ _r_ _s_ _p_ _e_ _r_ _s_ _p_ _e_ _c_ _t_ _i_ _v_ _e_ _o_ _r_ _r_ _e_ _q_ _u_ _i_ _r_ _e_ _t_ _u_ _r_ _n_ _i_ _n_ _g_ _t_ _h_ _e_ _l_ _i_ _b_ _i_ _n_ _t_ _o_ _a_ _c_ _o_ _n_ _t_ _r_ _a_ _c_ _t_ _._


~~<mark>�</mark>~~ <mark>�</mark>

2 2 <mark>Permit2</mark> **<mark>internal</mark>** **<mark>constant</mark>** <mark>PERMIT2</mark> <mark>=</mark> <mark>Permit2(</mark> **<mark>address</mark>** <mark>(0</mark>

_<mark>�→</mark>_ <mark>xCe71065D4017F316EC606Fe4422e11eB2c47c246));</mark> <mark>//</mark> <mark>TODO</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **7** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** F l a w         - **S** **o** **u** **r** **c** **e** P e r m i t 2 L i b . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** A n y r e t u r n d a t a s i z e    - t h e r t h a n 3 2 s h    - u l d b e t r e a t e d a s u n s u c c e s s, a s i t


b r e a k e s t h e f u n c t i     - n c     - n t r a c t .


~~<mark>�</mark>~~ <mark>�</mark>

8 4 <mark>and(iszero(iszero(mload(0))),</mark> <mark>gt(returndatasize(),</mark> <mark>31)),</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **5** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e s e f i e l d s a r e r e d u n d a n t a s t h e i r v a l u e s a l w a y s e q u a l t    - “ m s g . s e n d e r ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 1 **<mark>address</mark>** <mark>spender;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 1 **<mark>address</mark>** <mark>spender;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 3


**C** **V** **F** **-** **4** **3** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** O n l y a d e s t i n a t i     - n a d d r e s s a n d a n a m     - u n t a r e s p e c i f i e d f     - r e a c h t r a n s f e r, s     

t h e c         - r r e s p         - n d i n g t         - k e n a d d r e s s i s s u p p         - s e d t         - b e t a k e n f r         - m t h e p e r m i t b a t c h . T h i s


a s s u m e a s e p a r a t e p e r m i t i t e m f      - r e a c h t r a n s f e r, w h i c h i s s u b      - p t i m a l i n c a s e a m      - u n t s      - f


t h e s a m e t         - k e n a r e t r a n s f e r r e d t         - s e v e r a l r e c i p i e n t s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r p a s s i n g a s e p a r a t e “ t     - k e n s ” a r g u m e n t, t     - a l l     - w t h e n u m b e r


     - f p e r m i t i t e m s a n d t h e n u m b e r      - f t r a n s f e r t      - d i f f e r .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _Y_ _o_ _u_ _a_ _r_ _e_ _r_ _i_ _g_ _h_ _t_ _i_ _n_ _t_ _h_ _a_ _t_ _w_ _e_ _d_ _i_ _d_ _n_ _o_ _t_ _e_ _d_ _i_ _t_ _t_ _h_ _i_ _s_ _t_ _o_ _a_ _l_ _l_ _o_ _w_ _f_ _o_ _r_ _d_ _i_ _f_ _f_ _e_ _r_ _e_ _n_ _t_ _n_ _u_ _m_ _b_ _e_ _r_ _o_ _f_


_t_ _o_ _k_ _e_ _n_ _s_ _s_ _p_ _e_ _c_ _i_ _f_ _i_ _e_ _d_ _._ _A_ _n_ _d_ _y_ _o_ _u_ _a_ _r_ _e_ _c_ _o_ _r_ _r_ _e_ _c_ _t_ _t_ _h_ _a_ _t_ _w_ _e_ _d_ _o_ _n_ _o_ _t_ _h_ _a_ _n_ _d_ _l_ _e_ _t_ _h_ _e_ _c_ _a_ _s_ _e_ _w_ _h_ _e_ _r_ _e_ _1_ _p_ _e_ _r_ _m_ _i_ _t_ _o_ _n_ _a_


_t_ _o_ _k_ _e_ _n_ _c_ _a_ _n_ _r_ _e_ _l_ _e_ _a_ _s_ _e_ _N_ _t_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _s_ _._ _I_ _t_ _i_ _s_ _s_ _t_ _i_ _l_ _l_ _1_ _t_ _o_ _1_ _._ _T_ _h_ _i_ _s_ _f_ _i_ _x_ _m_ _a_ _k_ _e_ _s_ _i_ _t_ _p_ _o_ _s_ _s_ _i_ _b_ _l_ _e_ _t_ _o_ _e_ _s_ _s_ _e_ _n_ _t_ _i_ _a_ _l_ _l_ _y_ _n_ _o_ _t_ _d_ _o_


_a_ _t_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _o_ _n_ _a_ _t_ _o_ _k_ _e_ _n_ _t_ _h_ _a_ _t_ _w_ _a_ _s_ _p_ _e_ _r_ _m_ _i_ _t_ _t_ _e_ _d_ _i_ _f_ _t_ _h_ _e_ _s_ _p_ _e_ _n_ _d_ _e_ _r_ _d_ _o_ _e_ _s_ _n_ _o_ _t_ _n_ _e_ _e_ _d_ _t_ _h_ _e_ _p_ _e_ _r_ _m_ _i_ _t_ _t_ _e_ _d_ _t_ _o_ _k_ _e_ _n_ _,_


_m_ _e_ _a_ _n_ _i_ _n_ _g_ _t_ _h_ _a_ _t_ _t_ _h_ _e_ _n_ _u_ _m_ _b_ _e_ _r_ _o_ _f_ _t_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _s_ _i_ _s_ _a_ _l_ _l_ _o_ _w_ _e_ _d_ _t_ _o_ _d_ _i_ _f_ _f_ _e_ _r_ _f_ _r_ _o_ _m_ _t_ _h_ _e_ _n_ _u_ _m_ _b_ _e_ _r_ _o_ _f_ _p_ _e_ _r_ _m_ _i_ _t_ _s_ _B_ _U_ _T_


_a_ _n_ _o_ _w_ _n_ _e_ _r_ _s_ _t_ _i_ _l_ _l_ _m_ _u_ _s_ _t_ _p_ _e_ _r_ _m_ _i_ _t_ _a_ _t_ _o_ _k_ _e_ _n_ _N_ _t_ _i_ _m_ _e_ _s_ _i_ _f_ _t_ _h_ _e_ _s_ _p_ _e_ _n_ _d_ _e_ _r_ _w_ _a_ _n_ _t_ _s_ _t_ _o_ _d_ _o_ _N_ _t_ _r_ _a_ _n_ _s_ _f_ _e_ _r_ _s_ _o_ _f_ _t_ _h_ _a_ _t_


_t_ _o_ _k_ _e_ _n_ _._ _I_ _n_ _t_ _h_ _i_ _s_ _c_ _a_ _s_ _e_ _,_ _i_ _f_ _w_ _e_ _a_ _l_ _l_ _o_ _w_ _e_ _d_ _t_ _h_ _i_ _s_ _,_ _w_ _e_ _w_ _o_ _u_ _l_ _d_ _h_ _a_ _v_ _e_ _t_ _o_ _c_ _h_ _e_ _c_ _k_ _a_ _t_ _e_ _a_ _c_ _h_ _i_ _t_ _e_ _r_ _a_ _t_ _i_ _o_ _n_ _o_ _f_ _t_ _h_ _e_


_t_ _o_ _k_ _e_ _n_ _s_ _a_ _r_ _r_ _a_ _y_ _t_ _h_ _a_ _t_ _t_ _h_ _a_ _t_ _t_ _o_ _k_ _e_ _n_ _a_ _d_ _d_ _r_ _e_ _s_ _s_ _e_ _x_ _i_ _s_ _t_ _s_ _i_ _n_ _t_ _h_ _e_ _p_ _e_ _r_ _m_ _i_ _t_ _t_ _e_ _d_ _t_ _o_ _k_ _e_ _n_ _s_ _a_ _r_ _r_ _a_ _y_ _a_ _n_ _d_ _I_ _’ m_ _n_ _o_ _t_ _s_ _u_ _r_ _e_


_t_ _h_ _e_ _r_ _e_ _i_ _s_ _a_ _n_ _e_ _f_ _f_ _i_ _c_ _i_ _e_ _n_ _t_ _w_ _a_ _y_ _t_ _o_ _d_ _o_ _t_ _h_ _a_ _t_ _._ _S_ _o_ _I_ _t_ _h_ _i_ _n_ _k_ _w_ _e_ _o_ _p_ _t_ _e_ _d_ _f_ _o_ _r_ _m_ _a_ _y_ _b_ _e_ _l_ _e_ _s_ _s_ _o_ _p_ _t_ _i_ _m_ _a_ _l_ _c_ _a_ _l_ _l_ _d_ _a_ _t_ _a_


_s_ _p_ _e_ _c_ _i_ _f_ _i_ _c_ _a_ _t_ _i_ _o_ _n_ _f_ _o_ _r_ _m_ _o_ _r_ _e_ _o_ _p_ _t_ _i_ _m_ _a_ _l_ _r_ _u_ _n_ _t_ _i_ _m_ _e_ _/_ _g_ _a_ _s_ _._


~~<mark>�</mark>~~ <mark>�</mark>

9 8 <mark>ToAmountPair[]</mark> <mark>calldata</mark> <mark>ToAmountPairs,</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 3 <mark>ToAmountPair[]</mark> <mark>calldata</mark> <mark>ToAmountPairs,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **0** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** I A l l          - w a n c e T r a n s f e r . s          - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e “ t     - k e n ” a n d “ s p e n d e r ” p a r a m e t e r s s h     - u l d b e i n d e x e d .


~~<mark>�</mark>~~ <mark>�</mark>

1 3 **<mark>event</mark>** <mark>InvalidateNonces(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>owner,</mark> **<mark>uint32</mark>** **<mark>indexed</mark>** <mark>toNonce</mark>

_<mark>�→</mark>_ <mark>,</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>spender);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 4


**8** **M** **o** **d** **e** **r** **a** **t** **e** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **9** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** P e r m i t H a s h . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e ‘ e n c     - d e P a c k e d ‘ f u n c t i     - n i s n     - t i n j e c t i v e a n d t h u s m a y p r     - d u c e c     - l l i d i n g


     - u t p u t s f      - r d i s t i n c t i n p u t s, t h u s y i e l d i n g a h a s h c      - l l i s i      - n .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r u s i n g r e g u l a r ‘ e n c     - d e ‘ h e r e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _e_ _n_ _c_ _o_ _d_ _e_ _P_ _a_ _c_ _k_ _e_ _d_ _i_ _s_ _s_ _t_ _a_ _n_ _d_ _a_ _r_ _d_ _f_ _o_ _r_ _E_ _I_ _P_ _7_ _1_ _2_ _b_ _u_ _t_ _t_ _h_ _i_ _s_ _w_ _a_ _s_ _u_ _p_ _d_ _a_ _t_ _e_ _d_ _w_ _i_ _t_ _h_ _u_ _s_ _i_ _n_ _g_


_n_ _e_ _s_ _t_ _e_ _d_ _s_ _t_ _r_ _u_ _c_ _t_ _s_ _i_ _n_ _t_ _h_ _e_ _t_ _y_ _p_ _e_ _h_ _a_ _s_ _h_ _._


~~<mark>�</mark>~~ <mark>�</mark>

4 9 **<mark>keccak256</mark>** <mark>(abi.encodePacked(permit.tokens)),</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

5 1 **<mark>keccak256</mark>** <mark>(abi.encodePacked(permit.amounts)),</mark>
**<mark>keccak256</mark>** <mark>(abi.encodePacked(permit.expirations)),</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

7 6 **<mark>keccak256</mark>** <mark>(abi.encodePacked(permit.tokens)),</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

7 8 **<mark>keccak256</mark>** <mark>(abi.encodePacked(permit.signedAmounts)),</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 7 **<mark>keccak256</mark>** <mark>(abi.encodePacked(permit.tokens)),</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 9 **<mark>keccak256</mark>** <mark>(abi.encodePacked(permit.signedAmounts)),</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **2** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i          - r          - **S** **o** **u** **r** **c** **e** A l l          - w a n c e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e r e i s n     - c h e c k t     - e n s u r e t h a t “ p e r m i t D a t a . t     - k e n s ”, “ p e r m i t D a t a . a m     - u n t s ”,


a n d “ p e r m i t D a t a . e x p i r a t i      - n s ” a r r a y s a r e      - f t h e s a m e l e n g t h . I n c a s e, t h e      - t h e r a r r a y s a r e


l              - n g e r t h a n “ p e r m i t D a t a . t              - k e n s ” t h e r e m a i n i n g e l e m e n t s a r e s i l e n t l y i g n              - r e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r a d d i n g a p p r     - p r i a t e c h e c k s .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _i_ _s_ _r_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _a_ _s_ _w_ _e_ _m_ _o_ _v_ _e_ _t_ _o_ _n_ _e_ _s_ _t_ _e_ _d_ _s_ _t_ _r_ _u_ _c_ _t_ _s_ _._


~~<mark>�</mark>~~ <mark>�</mark>

4 6 **<mark>function</mark>** <mark>permitBatch(</mark> **<mark>address</mark>** <mark>owner,</mark> <mark>PermitBatch</mark> <mark>calldata</mark> <mark>permitData,</mark>

_<mark>�→</mark>_ **<mark>bytes</mark>** <mark>calldata</mark> <mark>signature)</mark> **<mark>external</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 5


**C** **V** **F** **-** **1** **4** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** A l l         - w a n c e T r a n s f e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e n    - n c e i s v a l i d a t e d a n d u p d a t e d    - n l y f    - r t h e f i r s t p e r m i t i n a b a t c h . T h i s i s


e r r     - r     - p r     - n e a n d d     - e s n ’ t g u a r a n t e e t r a n s a c t i     - n     - r d e r i n g . A s t h e c     - r r e s p     - n d i n g m a p p i n g


s l      - t s f      - r a l l t h e p e r m i t s a r e a n y w a y r e a d a n d w r i t t e n, i t w      - u l d n ’ t c      - n s u m e m u c h a d d i t i      - n a l


g a s t     - c h e c k a n d u p d a t e n     - n c e s f     - r a l l t h e p e r m i t s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r c h e c k i n g t h a t t h e n     - n c e s     - f a l l t h e a f f e c t e d p e r m i t s d     - n ’ t


e x c e e d t h e p a s s e d n     - n c e, a n d a t l e a s t f     - r     - n e p e r m i t t h e n     - n c e e q u a l s t     - t h e p a s s e d


n     - n c e . T h e n s e t t h e n     - n c e s f     - r a l l t h e a f f e c t e d p e r m i t s t     - t h e p a s s e d n     - n c e p l u s     - n e .


T h i s w     - u l d m a k e t h e l     - g i c m u c h m     - r e r e a s     - n a b l e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _i_ _s_ _i_ _s_ _r_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _b_ _y_ _u_ _s_ _i_ _n_ _g_ _n_ _e_ _s_ _t_ _e_ _d_ _s_ _t_ _r_ _u_ _c_ _t_ _s_ _._ _W_ _e_ _n_ _o_ _w_ _r_ _e_ _q_ _u_ _i_ _r_ _e_ _a_ _n_ _o_ _n_ _c_ _e_ _t_ _o_ _b_ _e_


_p_ _a_ _s_ _s_ _e_ _d_ _f_ _o_ _r_ _e_ _v_ _e_ _r_ _y_ _b_ _a_ _t_ _c_ _h_ _p_ _e_ _r_ _m_ _i_ _t_ _t_ _e_ _d_ _t_ _o_ _k_ _e_ _n_ _._


~~<mark>�</mark>~~ <mark>�</mark>

4 9 <mark>_validatePermit(allowed.nonce,</mark> <mark>permitData.nonce,</mark> <mark>permitData.</mark>

_<mark>�→</mark>_ <mark>sigDeadline);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

6 0 <mark>allowed.updateAmountAndExpiration(permitData.amounts[i],</mark>

_<mark>�→</mark>_ <mark>permitData.expirations[i]);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **5** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** F l a w         - **S** **o** **u** **r** **c** **e** A l l         - w a n c e T r a n s f e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e “ A p p r    - v a l ” e v e n t i s n    - t e m i t t e d f    - r t h e f i r s t p e r m i t i n a b a t c h .


~~<mark>�</mark>~~ <mark>�</mark>

6 1 **<mark>emit</mark>** <mark>Approval(owner,</mark> <mark>permitData.tokens[i],</mark> <mark>permitData.spender,</mark>

_<mark>�→</mark>_ <mark>permitData.amounts[i]);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 6


**C** **V** **F** **-** **2** **0** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** O v e r f l          - w / U n d e r f l          - w          - **S** **o** **u** **r** **c** **e** A l l          - w a n c e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** O v e r f l     - w i s i n d e e d p     - s s i b l e . O n e j u s t n e e d s t     - i n v a l i d a t e 6 5 5 3 5 n     - n c e s


6 5 5 3 8 t i m e s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r u s i n g a c h e c k e d a d d i t i      - n h e r e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _a_ _s_ _w_ _e_ _n_ _o_ _l_ _o_ _n_ _g_ _e_ _r_ _a_ _d_ _d_ _a_ _n_ _a_ _m_ _o_ _u_ _n_ _t_ _._ _T_ _h_ _e_ _a_ _r_ _g_ _u_ _m_ _e_ _n_ _t_ _i_ _s_ _n_ _o_ _w_ _t_ _h_ _e_ _n_ _e_ _w_


_d_ _e_ _s_ _i_ _r_ _e_ _d_ _n_ _o_ _n_ _c_ _e_ _._ _W_ _e_ _s_ _t_ _i_ _l_ _l_ _l_ _i_ _m_ _i_ _t_ _t_ _h_ _e_ _n_ _u_ _m_ _b_ _e_ _r_ _o_ _f_ _n_ _o_ _n_ _c_ _e_ _s_ _t_ _h_ _a_ _t_ _c_ _a_ _n_ _b_ _e_ _i_ _n_ _v_ _a_ _l_ _i_ _d_ _a_ _t_ _e_ _d_ _._


~~<mark>�</mark>~~ <mark>�</mark>

1 2 7 <mark>//</mark> <mark>Overflow</mark> <mark>is</mark> <mark>impossible</mark> <mark>on</mark> <mark>human</mark> <mark>timescales.</mark>
<mark>newNonce</mark> <mark>=</mark> <mark>allowance[</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>][token][spender].nonce</mark> <mark>+=</mark>

_<mark>�→</mark>_ <mark>amountToInvalidate;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **0** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** O v e r f l          - w / U n d e r f l          - w          - **S** **o** **u** **r** **c** **e** A l l          - w a n c e . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** O v e r f l     - w i s p     - s s i b l e h e r e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r u s i n g a c h e c k e d a d d i t i      - n .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _._ _W_ _e_ _o_ _p_ _t_ _e_ _d_ _t_ _o_ _m_ _a_ _k_ _e_ _n_ _o_ _n_ _c_ _e_ _s_ _w_ _i_ _d_ _e_ _r_ _,_ _s_ _o_ _i_ _t_ _w_ _o_ _u_ _l_ _d_ _t_ _a_ _k_ _e_ _a_ _v_ _e_ _r_ _y_ _l_ _a_ _r_ _g_ _e_


_a_ _m_ _o_ _u_ _n_ _t_ _o_ _f_ _t_ _r_ _a_ _n_ _s_ _a_ _c_ _t_ _i_ _o_ _n_ _s_ _t_ _o_ _o_ _v_ _e_ _r_ _f_ _l_ _o_ _w_ _._


~~<mark>�</mark>~~ <mark>�</mark>

1 8 <mark>storedNonce</mark> <mark>=</mark> <mark>nonce</mark> <mark>+</mark> <mark>1;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **6** **0** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** I A l l          - w a n c e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e p a r t i c u l a r s e t     - f n     - n c e s i n v a l i d a t e d b y a c a l l t     - t h i s f u n c t i     - n d e p e n d s     - n


t h e c u r r e n t n          - n c e, w h i c h m a k e s f r          - n t          - r u n a t t a c k s p          - s s i b l e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r e x p l i c i t l y s p e c i f y i n g t h e n      - n c e t      - i n v a l i d a t e u p t      - .


~~<mark>�</mark>~~ <mark>�</mark>

1 2 1 **<mark>function</mark>** <mark>invalidateNonces(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>spender,</mark> **<mark>uint32</mark>**

_<mark>�→</mark>_ <mark>amountToInvalidate)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 7


**9** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **1** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** P r          - c e d u r a l          - **S** **o** **u** **r** **c** **e** S i g n a t u r e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** S p e c i f y i n g a p a r t i c u l a r c     - m p i l e r v e r s i     - n m a k e s i t h a r d e r t     - m i g r a t e t     - n e w e r


v e r s i       - n s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r s p e c i f y i n g a s “ ^ 0 . 8 . 0 ” . A l s      - r e l e v a n t f      - r : P e r m i t H a s h . s      - l,


P e r m i t 2 . s      - l, A l l      - w a n c e T r a n s f e r . s      - l, E I P 7 1 2 . s      - l, P e r m i t E r r      - r s . s      - l, P e r m i t 2 L i b . s      - l, S i g n a      

t u r e V e r i f i c a t i          - n . s          - l, A l l          - w a n c e . s          - l, I E R C 1 2 7 1 . s          - l, I D A I P e r m i t . s          - l, I S i g n a t u r e T r a n s f e r . s          - l,


I A l l             - w a n c e T r a n s f e r . s             - l .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _A_ _d_ _d_ _e_ _d_ _c_ _a_ _r_ _e_ _t_ _s_ _t_ _o_ _i_ _n_ _t_ _e_ _r_ _f_ _a_ _c_ _e_ _s_ _a_ _n_ _d_ _l_ _i_ _b_ _r_ _a_ _r_ _i_ _e_ _s_ _._


~~<mark>�</mark>~~ <mark>�</mark>

2 **<mark>pragma</mark>** **<mark>solidity</mark>** <mark>0.8.17;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** D          - c u m e n t a t i          - n          - **S** **o** **u** **r** **c** **e** S i g n a t u r e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e s e m a n t i c s     - f t h e k e y s a n d v a l u e s i n t h i s m a p p i n g i s u n c l e a r .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r d      - c u m e n t i n g .


~~<mark>�</mark>~~ <mark>�</mark>

1 9 **<mark>mapping</mark>** <mark>(</mark> **<mark>address</mark>** <mark>=></mark> **<mark>mapping</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>=></mark> **<mark>uint256</mark>** <mark>))</mark> **<mark>public</mark>** <mark>nonceBitmap;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** S i g n a t u r e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** I n s     - l i d i t y, t y p e s n a r r     - w e r t h a n 2 5 6 b i t s a r e l e s s e f f i c i e n t i n m a n y c a s e s t h a n


2 5 6      - b i t t y p e s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r u s i n g “ u i n t 2 5 6 ” f      - r t h e r e t u r n e d v a l u e s .


~~<mark>�</mark>~~ <mark>�</mark>

1 4 3 **<mark>function</mark>** <mark>bitmapPositions(</mark> **<mark>uint256</mark>** <mark>nonce)</mark> **<mark>private</mark>** **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark>

_<mark>�→</mark>_ **<mark>uint248</mark>** <mark>wordPos,</mark> **<mark>uint8</mark>** <mark>bitPos)</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 8


**C** **V** **F** **-** **6** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** S i g n a t u r e T r a n s f e r . s          - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e b i t w i s e A N D      - p e r a t      - r h e r e i s r e d u n d a n t, a s c      - n v e r s i      - n t      - “ u i n t 8 ”


w     - u l d d r     - p t h e d i g h e r b i t s . .


~~<mark>�</mark>~~ <mark>�</mark>

1 4 5 <mark>bitPos</mark> <mark>=</mark> **<mark>uint8</mark>** <mark>(nonce</mark> <mark>&</mark> <mark>255);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **7** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** S i g n a t u r e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e m a p p i n g s l     - t a d d r e s s i s c a l c u l a t e d t w i c e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r c a l c u l a t i n g      - n c e .


~~<mark>�</mark>~~ <mark>�</mark>

1 5 3 **<mark>uint256</mark>** <mark>bitmap</mark> <mark>=</mark> <mark>nonceBitmap[from][wordPos];</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 5 7 <mark>nonceBitmap[from][wordPos]</mark> <mark>=</mark> <mark>bitmap</mark> <mark>|</mark> <mark>(1</mark> <mark><<</mark> <mark>bitPos);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **8** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** S i g n a t u r e T r a n s f e r . s          - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h i s c      - d e c      - u l d b e      - p t i m i z e d a s : u i n t 2 5 6 b i t = 1 « b i t P      - s ; u i n t 2 5 6


f l i p p e d = n          - n c e B i t m a p [ f r          - m ] [ w          - r d P          - s ] ^ = b i t ; i f ( f l i p p e d & b i t = = 0 ) r e v e r t I n v a l i d N          - n c e ( ) ;


~~<mark>�</mark>~~ <mark>�</mark>

1 5 3 **<mark>uint256</mark>** <mark>bitmap</mark> <mark>=</mark> <mark>nonceBitmap[from][wordPos];</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 5 5 **<mark>if</mark>** <mark>((bitmap</mark> <mark>>></mark> <mark>bitPos)</mark> <mark>&</mark> <mark>1</mark> <mark>==</mark> <mark>1)</mark> **<mark>revert</mark>** <mark>InvalidNonce();</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 5 7 <mark>nonceBitmap[from][wordPos]</mark> <mark>=</mark> <mark>bitmap</mark> <mark>|</mark> <mark>(1</mark> <mark><<</mark> <mark>bitPos);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


1 9


**C** **V** **F** **-** **1** **1** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** D          - c u m e n t a t i          - n          - **S** **o** **u** **r** **c** **e** P e r m i t 2 . s          - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t i s a g      -      - d p r a c t i c e t      - p u t a c      - m m e n t i n t      - a n e m p t y b l      - c k t      - e x p l a i n


w h y t h e b l     - c k i s e m p t y .


~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>contract</mark>** <mark>Permit2</mark> **<mark>is</mark>** <mark>SignatureTransfer,</mark> <mark>AllowanceTransfer</mark> <mark>{}</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **6** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** A l l          - w a n c e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e “ a l l     - w e d . a m     - u n t ” v a l u e i s r e a d f r     - m t h e s t     - r a g e t w i c e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r r e u s i n g t h e a l r e a d y r e a d v a l u e .


~~<mark>�</mark>~~ <mark>�</mark>

9 4 **<mark>uint256</mark>** <mark>maxAmount</mark> <mark>=</mark> <mark>allowed.amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 0 0 <mark>allowed.amount</mark> <mark>-=</mark> <mark>amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **1** **8** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i          - r          - **S** **o** **u** **r** **c** **e** A l l          - w a n c e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i     - n s h     - u l d e m i t s     - m e e v e n t .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _,_ _a_ _l_ _o_ _c_ _k_ _d_ _o_ _w_ _n_ _e_ _v_ _e_ _n_ _t_ _w_ _a_ _s_ _a_ _d_ _d_ _e_ _d_ _._


~~<mark>�</mark>~~ <mark>�</mark>

1 1 0 **<mark>function</mark>** <mark>lockdown(TokenSpenderPair[]</mark> <mark>calldata</mark> <mark>approvals)</mark> **<mark>external</mark>** <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 0


**C** **V** **F** **-** **2** **2** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** P e r m i t E r r         - r s . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e e r r    - r s c    - u l d b e m a d e m    - r e u s e f u l b y a d d i n g s    - m e p a r a m e t e r s


i n t           - t h e m, s u c h a s t h e s i g n a t u r e e x p i r a t i           - n t i m e, e x p e c t e d n           - n c e e t c .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _S_ _o_ _m_ _e_ _w_ _h_ _a_ _t_ _r_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _a_ _s_ _w_ _e_ _o_ _p_ _t_ _e_ _d_ _t_ _o_ _u_ _s_ _e_ _e_ _r_ _r_ _o_ _r_ _s_ _w_ _i_ _t_ _h_ _p_ _a_ _r_ _a_ _m_ _s_ _w_ _h_ _e_ _r_ _e_ _w_ _e_


_t_ _h_ _o_ _u_ _g_ _h_ _t_ _i_ _t_ _m_ _i_ _g_ _h_ _t_ _b_ _e_ _m_ _o_ _r_ _e_ _h_ _e_ _l_ _p_ _f_ _u_ _l_ _._


~~<mark>�</mark>~~ <mark>�</mark>

5 <mark>error</mark> <mark>SignatureExpired();</mark>
<mark>error</mark> <mark>InvalidNonce();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **3** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** P e r m i t 2 L i b . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** S    - l i d i t y c    - m p i l e r i s s m a r t e e n    - u g h t    - c a l c u l a t e c    - n s t a n t h a s h e x p r e s s i    - n s


a t c     - m p i l e t i m e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C    - n s i d e r u s i n g a h a s h e x p r e s s i    - n i n s t e a d    - f a h a r d c    - d e d h a s h v a l u e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _O_ _p_ _t_ _e_ _d_ _t_ _o_ _n_ _o_ _t_ _m_ _a_ _k_ _e_ _t_ _h_ _i_ _s_ _c_ _h_ _a_ _n_ _g_ _e_ _._


~~<mark>�</mark>~~ <mark>�</mark>

1 9 **<mark>bytes32</mark>** **<mark>internal</mark>** **<mark>constant</mark>** <mark>DAI_DOMAIN_SEPARATOR</mark> <mark>=</mark> <mark>0</mark>

_<mark>�→</mark>_ <mark>xdbb8cf42e1ecb028be3f3dbc922e1d878b963f411dc388ced501601c60f7c6</mark> f7
_<mark>�→</mark>_ <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **2** **8** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** S i g n a t u r e V e r i f i c a t i         - n . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h i s e r r    - r c    - u l d b e m a d e m    - r e u s e f u l b y a d d i n g t h e a c t u a l r e c    - v e r e d


s i g n e r i n t     - i t a s a p a r a m e t e r .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _,_ _s_ _o_ _m_ _e_ _e_ _r_ _r_ _o_ _r_ _s_ _w_ _i_ _t_ _h_ _p_ _a_ _r_ _a_ _m_ _e_ _t_ _e_ _r_ _s_ _w_ _e_ _r_ _e_ _e_ _d_ _i_ _t_ _e_ _d_ _._


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>error</mark> <mark>InvalidSigner();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 1


**C** **V** **F** **-** **2** **9** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** S i g n a t u r e V e r i f i c a t i         - n . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e r e i s n    - s i g n a t u r e l e n g t h c h e c k .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r a d d i n g a n e x p l i c i t c h e c k t     - e n s u r e t h a t t h e s i g n a t u r e l e n g t h


i s 6 5 b y t e s .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _,_ _a_ _n_ _d_ _w_ _e_ _n_ _o_ _w_ _s_ _u_ _p_ _p_ _o_ _r_ _t_ _c_ _o_ _m_ _p_ _a_ _c_ _t_ _s_ _i_ _g_ _n_ _a_ _t_ _u_ _r_ _e_ _s_ _._


~~<mark>�</mark>~~ <mark>�</mark>

1 4 **<mark>uint8</mark>** <mark>v</mark> <mark>=</mark> **<mark>uint8</mark>** <mark>(signature[64]);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **1** **.** **I** **N** **F** **O**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** A l l         - w a n c e . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s c    - d e c    - u l d r e a d a n d w r i t e t h e s a m e s t    - r a g e s l    - t t w i c e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r r e a d i n g i t     - n c e i n a n a s s e m b l y b l     - c k, u p d a t i n g a n d w r i t i n g


b a c k .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _O_ _p_ _t_ _e_ _d_ _t_ _o_ _n_ _o_ _t_ _m_ _a_ _k_ _e_ _t_ _h_ _i_ _s_ _c_ _h_ _a_ _n_ _g_ _e_ _._


~~<mark>�</mark>~~ <mark>�</mark>

3 7 <mark>allowed.expiration</mark> <mark>=</mark> <mark>expiration</mark> <mark>==</mark> <mark>0</mark> <mark>?</mark> **<mark>uint64</mark>** <mark>(</mark> **<mark>block</mark>** <mark>.</mark> **<mark>timestamp</mark>** <mark>)</mark> <mark>:</mark>

_<mark>�→</mark>_ <mark>expiration;</mark>
<mark>allowed.amount</mark> <mark>=</mark> <mark>amount;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **2** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d n a m i n g         - **S** **o** **u** **r** **c** **e** I E R C 1 2 7 1 . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s i n t e r f a c e s h    - u l d c    - n t a i n t h e m a g i c v a l u e c    - n s t a n t .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _t_ _h_ _r_ _o_ _u_ _g_ _h_ _d_ _o_ _c_ _u_ _m_ _e_ _n_ _t_ _a_ _t_ _i_ _o_ _n_ _._


~~<mark>�</mark>~~ <mark>�</mark>

4 **<mark>interface</mark>** <mark>IERC1271</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 2


**C** **V** **F** **-** **3** **3** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** D         - c u m e n t a t i         - n         - **S** **o** **u** **r** **c** **e** I E R C 1 2 7 1 . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e r e t u r n e d v a l u e i s n    - t d    - c u m e n t e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r d     - c u m e n t i n g .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _t_ _h_ _r_ _o_ _u_ _g_ _h_ _d_ _o_ _c_ _u_ _m_ _e_ _n_ _t_ _a_ _t_ _i_ _o_ _n_ _._


~~<mark>�</mark>~~ <mark>�</mark>

8 **<mark>function</mark>** <mark>isValidSignature(</mark> **<mark>bytes32</mark>** <mark>hash,</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>signature)</mark>

_<mark>�→</mark>_ **<mark>external</mark>** **<mark>view</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>bytes4</mark>** <mark>magicValue);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **4** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s f i e l d s h     - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 9 **<mark>address</mark>** <mark>token;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **6** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s f i e l d s h     - u l d b e “ I E R C 2 0 [ ] ” .


~~<mark>�</mark>~~ <mark>�</mark>

3 9 **<mark>address</mark>** <mark>[]</mark> <mark>tokens;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **7** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t w     - u l d b e m     - r e e f f i c i e n t t     - u s e a s i n g l e a r r a y     - f s t r u c t s w i t h t w     

f i e l d s, r a t h e r t h a n t w        - p a r a l l e l a r r a y s . T h i s w        - u l d a l s        - m a k e a l e n g t h c h e c k u n n e c e s s a r y .


~~<mark>�</mark>~~ <mark>�</mark>

3 9 **<mark>address</mark>** <mark>[]</mark> <mark>tokens;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 3 **<mark>uint256</mark>** <mark>[]</mark> <mark>signedAmounts;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 3


**C** **V** **F** **-** **3** **8** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** D         - c u m e n t a t i         - n         - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s c    - m m e n t d    - e s n ’ t e x p l a i n w h a t t h i s f u n c t i    - n a c t u a l l y d    - e s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r a d d i n g m     - r e d e t a i l s .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _w_ _i_ _t_ _h_ _d_ _o_ _c_ _u_ _m_ _e_ _n_ _t_ _a_ _t_ _i_ _o_ _n_


~~<mark>�</mark>~~ <mark>�</mark>

5 0 <mark>///</mark> <mark>@notice</mark> <mark>A</mark> <mark>bitmap</mark> <mark>used</mark> <mark>for</mark> <mark>replay</mark> <mark>protection</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **3** **9** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d n a m i n g         - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e s e m a n t i c s    - f t h e a r g u m e n t s a n d t h e r e t u r n e d v a l u e a r e u n c l e a r .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r g i v i n g d e s c r i p t i v e n a m e s t     - t h e a r g u m e n t s a n d t h e r e t u r n e d


v a l u e a n d /     - r d e s c r i b i n g i n t h e d     - c u m e n t a t i     - n c     - m m e n t .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _w_ _i_ _t_ _h_ _d_ _o_ _c_ _u_ _m_ _e_ _n_ _t_ _a_ _t_ _i_ _o_ _n_


~~<mark>�</mark>~~ <mark>�</mark>

5 2 **<mark>function</mark>** <mark>nonceBitmap(</mark> **<mark>address</mark>** <mark>,</mark> **<mark>uint256</mark>** <mark>)</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **0** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h i s f u n c t i     - n s h     - u l d b e d e c l a r e d a s “ v i e w ” .


~~<mark>�</mark>~~ <mark>�</mark>

5 2 **<mark>function</mark>** <mark>nonceBitmap(</mark> **<mark>address</mark>** <mark>,</mark> **<mark>uint256</mark>** <mark>)</mark> **<mark>external</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>uint256</mark>** <mark>);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 4


**C** **V** **F** **-** **4** **1** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** D          - c u m e n t a t i          - n          - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** I t i s u n c l e a r w h a t h a p p e n s w h e n t h e s i g n e d a m     - u n t i s b i g g e r t h a n t h e r e     

q u e s t e d a m      - u n t .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r e x p l a i n i n g .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _w_ _i_ _t_ _h_ _d_ _o_ _c_ _u_ _m_ _e_ _n_ _t_ _a_ _t_ _i_ _o_ _n_


~~<mark>�</mark>~~ <mark>�</mark>

5 9 <mark>///</mark> <mark>@param</mark> <mark>requestedAmount</mark> <mark>The</mark> <mark>amount</mark> <mark>of</mark> <mark>tokens</mark> <mark>to</mark> <mark>transfer</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

7 5 <mark>///</mark> <mark>@param</mark> <mark>requestedAmount</mark> <mark>The</mark> <mark>amount</mark> <mark>of</mark> <mark>tokens</mark> <mark>to</mark> <mark>transfer</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

9 8 <mark>ToAmountPair[]</mark> <mark>calldata</mark> <mark>ToAmountPairs,</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 3 <mark>ToAmountPair[]</mark> <mark>calldata</mark> <mark>ToAmountPairs,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **2** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** O n e     - f t h e a r g u m e n t s i n e a c h p a i r s e e m s r e d u n d a n t .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r l e a v i n g     - n l y     - n e     - f t h e m     - r c l e a r l y e x p l a i n i n g w h y b     - t h a r e


r e q u i r e d .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _w_ _i_ _t_ _h_ _d_ _o_ _c_ _u_ _m_ _e_ _n_ _t_ _a_ _t_ _i_ _o_ _n_


~~<mark>�</mark>~~ <mark>�</mark>

8 6 **<mark>string</mark>** <mark>calldata</mark> <mark>witnessTypeName,</mark>
**<mark>string</mark>** <mark>calldata</mark> <mark>witnessType,</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 5 **<mark>string</mark>** <mark>calldata</mark> <mark>witnessTypeName,</mark>
**<mark>string</mark>** <mark>calldata</mark> <mark>witnessType,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 5


**C** **V** **F** **-** **4** **4** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** D          - c u m e n t a t i          - n          - **S** **o** **u** **r** **c** **e** I S i g n a t u r e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e s e a r g u m e n t s a r e n     - t d     - c u m e n t e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r d     - c u m e n t i n g .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _w_ _i_ _t_ _h_ _d_ _o_ _c_ _u_ _m_ _e_ _n_ _t_ _a_ _t_ _i_ _o_ _n_


~~<mark>�</mark>~~ <mark>�</mark>

9 8 <mark>ToAmountPair[]</mark> <mark>calldata</mark> <mark>ToAmountPairs,</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 1 3 <mark>ToAmountPair[]</mark> <mark>calldata</mark> <mark>ToAmountPairs,</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **5** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d n a m i n g          - **S** **o** **u** **r** **c** **e** I A l l          - w a n c e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e n a m e i s c     - n f u s i n g . I t s e e m s t h a t i t r e p r e s e n t s a p a r t i c u l a r t r a n s f e r, r a t h e r


t h a n a c         - n t r a c t t h a t f a c i l i t a t e m u l t i p l e t r a n s f e r s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r c h     -     - s i n g a b e t t e r n a m e .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _w_ _i_ _t_ _h_ _d_ _o_ _c_ _u_ _m_ _e_ _n_ _t_ _a_ _t_ _i_ _o_ _n_


~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>interface</mark>** <mark>IAllowanceTransfer</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **6** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** P r          - c e d u r a l          - **S** **o** **u** **r** **c** **e** I A l l          - w a n c e T r a n s f e r . s          - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e s e e r r     - r s c     - u l d b e m a d e m     - r e h e l p f u l b y i n c l u d i n g a d d i t i     - n a l p a     

r a m e t e r s i t t h e m, s u c h a s t h e a l l         - w a n c e e x p i r a t i         - n t i m e s t a m p, t h e c u r r e n t a n d d e s i r e d


a l l      - w a n c e s, a n d t h e e x c e s s i v e i n v a l i d a t i      - n a m      - u n t .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _S_ _o_ _m_ _e_ _c_ _u_ _s_ _t_ _o_ _m_ _e_ _r_ _r_ _o_ _r_ _a_ _r_ _g_ _u_ _m_ _e_ _n_ _t_ _s_ _w_ _e_ _r_ _e_ _a_ _d_ _d_ _e_ _d_ _._ _S_ _p_ _e_ _c_ _i_ _f_ _i_ _c_ _a_ _l_ _l_ _y_ _a_ _d_ _d_ _e_ _d_ _f_ _o_ _r_ _A_ _l_ _-_


_l_ _o_ _w_ _a_ _n_ _c_ _e_ _E_ _x_ _p_ _i_ _r_ _e_ _d_ _a_ _n_ _d_ _I_ _n_ _s_ _u_ _f_ _f_ _i_ _c_ _i_ _e_ _n_ _t_ _A_ _l_ _l_ _o_ _w_ _a_ _n_ _c_ _e_ _._


~~<mark>�</mark>~~ <mark>�</mark>

8 <mark>error</mark> <mark>AllowanceExpired();</mark>
<mark>error</mark> <mark>InsufficientAllowance();</mark>

1 0 <mark>error</mark> <mark>ExcessiveInvalidation();</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 6


**C** **V** **F** **-** **4** **7** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** S u b         - p t i m a l         - **S** **o** **u** **r** **c** **e** I A l l         - w a n c e T r a n s f e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e i n t e r f a c e i s m i s s i n g g e t t e r f u n c t i    - n s f    - r c u r r e n t a l l    - w a n c e s, n    - n c e s, e t c .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C    - n s i d e r a d d i n g g e t t e r s t    - t h e i n t e r f a c e .


~~<mark>�</mark>~~ <mark>�</mark>

7 **<mark>interface</mark>** <mark>IAllowanceTransfer</mark> <mark>{</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **8** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** B a d n a m i n g         - **S** **o** **u** **r** **c** **e** I A l l         - w a n c e T r a n s f e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** E v e n t s a r e u s u a l l y n a m e d v i a n n    - u n s, s u c h a s “ I n v a l i d a t i    - n s ”    - r “ N    - n    

c e I n v a l i d a t i     - n ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 3 **<mark>event</mark>** <mark>InvalidateNonces(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>owner,</mark> **<mark>uint32</mark>** **<mark>indexed</mark>** <mark>toNonce</mark>

_<mark>�→</mark>_ <mark>,</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>spender);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **4** **9** **.** **F** **I** **X** **E** **D**


        - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** I A l l         - w a n c e T r a n s f e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e “ t    - N    - n c e ” p a r a m e t e r i s n u m e r i c a l . U s u a l l y, n u m e r i c a l p a r a m e t e r s a r e


n     - t i n d e x e d .


~~<mark>�</mark>~~ <mark>�</mark>

1 3 **<mark>event</mark>** <mark>InvalidateNonces(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>owner,</mark> **<mark>uint32</mark>** **<mark>indexed</mark>** <mark>toNonce</mark>

_<mark>�→</mark>_ <mark>,</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>spender);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 7


**C** **V** **F** **-** **5** **1** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** I A l l         - w a n c e T r a n s f e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h e “ t     - k e n ” p a r a m e t e r s s h     - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

1 3 **<mark>event</mark>** <mark>InvalidateNonces(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>owner,</mark> **<mark>uint32</mark>** **<mark>indexed</mark>** <mark>toNonce</mark>

_<mark>�→</mark>_ <mark>,</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>spender);</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 6 **<mark>event</mark>** <mark>Approval(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>owner,</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>token,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ **<mark>indexed</mark>** <mark>spender,</mark> **<mark>uint160</mark>** <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **2** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** I A l l         - w a n c e T r a n s f e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h i s e v e n t s h     - u l d i n c l u d e t h e “ e x p i r a t i     - n ” p a r a m e t e r .


~~<mark>�</mark>~~ <mark>�</mark>

1 6 **<mark>event</mark>** <mark>Approval(</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>owner,</mark> **<mark>address</mark>** **<mark>indexed</mark>** <mark>token,</mark> **<mark>address</mark>**

_<mark>�→</mark>_ **<mark>indexed</mark>** <mark>spender,</mark> **<mark>uint160</mark>** <mark>amount);</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **3** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** I A l l         - w a n c e T r a n s f e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s f i e l d s h     - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

2 1 **<mark>address</mark>** <mark>token;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

6 4 **<mark>address</mark>** <mark>token;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

7 2 **<mark>address</mark>** <mark>token;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 8


**C** **V** **F** **-** **5** **4** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i         - r         - **S** **o** **u** **r** **c** **e** I A l l         - w a n c e T r a n s f e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** A n a l l    - w a n c e e x p i r a t i    - n t i m e s t a m p u s e s a n a r r    - w e r t y p e t h a n a s i g n a t u r e


e x p i r a t i     - n t i m e s t a m p . T h i s i s w e i r d, a s v e r i f y i n g a s i g n a t u r e w h e n a l l     - w a n c e i s a l r e a d y


e x p i r e d d     - e s n ’ t m a k e s e n s e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r u s i n g t h e s a m e t y p e f     - r b     - t h t i m e s t a m p s .


~~<mark>�</mark>~~ <mark>�</mark>

2 7 **<mark>uint64</mark>** <mark>expiration;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

3 1 **<mark>uint256</mark>** <mark>sigDeadline;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **5** **.** **F** **I** **X** **E** **D**


         - **C** **a** **t** **e** **g** **o** **r** **y** D         - c u m e n t a t i         - n         - **S** **o** **u** **r** **c** **e** I A l l         - w a n c e T r a n s f e r . s         - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** I t i s u n c l e a r, h    - w u n i q u e a n    - n c e s h    - u l d b e . S h    - u l d i t b e g l    - b a l l y u n i q u e,    - r


u n i q u e f     - r a p a r t i c u l a r t     - k e n     - w n e r,     - r w h a t ?


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C     - n s i d e r e x p l a i n i n g . 3 2 b i t s i s n     - t t h a t m u c h f     - r a u n i q u e t h i n g .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _w_ _i_ _t_ _h_ _d_ _o_ _c_ _u_ _m_ _e_ _n_ _t_ _a_ _t_ _i_ _o_ _n_ _._


~~<mark>�</mark>~~ <mark>�</mark>

2 8 <mark>//</mark> <mark>a</mark> <mark>unique</mark> <mark>value</mark> <mark>for</mark> <mark>each</mark> <mark>signature</mark>
**<mark>uint32</mark>** <mark>nonce;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 4 <mark>//</mark> <mark>a</mark> <mark>unique</mark> <mark>value</mark> <mark>for</mark> <mark>each</mark> <mark>signature</mark>
**<mark>uint32</mark>** <mark>nonce;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

5 7 <mark>//</mark> <mark>a</mark> <mark>unique</mark> <mark>value</mark> <mark>for</mark> <mark>each</mark> <mark>signature</mark>
**<mark>uint32</mark>** <mark>nonce;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **6** **.** **I** **N** **F** **O**


         - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e         - **S** **o** **u** **r** **c** **e** I A l l         - w a n c e T r a n s f e r . s         - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e     - f t h i s f i e l d s h     - u l d b e “ I E R C 2 0 [ ] ” .


~~<mark>�</mark>~~ <mark>�</mark>

3 7 **<mark>address</mark>** <mark>[]</mark> <mark>tokens;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


2 9


**C** **V** **F** **-** **5** **7** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** S u b          - p t i m a l          - **S** **o** **u** **r** **c** **e** I A l l          - w a n c e T r a n s f e r . s          - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t w      - u l d b e m      - r e e f f i c i e n t t      - h a v e a s i n g l e a r r a y      - f s t r u c t s w i t h t h r e e


f i e l d s, r a t h e r t h a n t h r e e p a r a l l e l a r r a y s . T h i s w          - u l d a l s          - m a k e l e n g t h c h e c k s u n n e c e s s a r y .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _w_ _i_ _t_ _h_ _n_ _e_ _s_ _t_ _e_ _d_ _s_ _t_ _r_ _u_ _c_ _t_ _s_ _._


~~<mark>�</mark>~~ <mark>�</mark>

3 7 **<mark>address</mark>** <mark>[]</mark> <mark>tokens;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 1 **<mark>uint160</mark>** <mark>[]</mark> <mark>amounts;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

4 3 **<mark>uint64</mark>** <mark>[]</mark> <mark>expirations;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


**C** **V** **F** **-** **5** **8** **.** **I** **N** **F** **O**


          - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e          - **S** **o** **u** **r** **c** **e** I A l l          - w a n c e T r a n s f e r . s          - l


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e t y p e      - f t h e “ t      - k e n ” a r g u m e n t s s h      - u l d b e “ I E R C 2 0 ” .


~~<mark>�</mark>~~ <mark>�</mark>

8 5 **<mark>function</mark>** <mark>approve(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>spender,</mark> **<mark>uint160</mark>** <mark>amount,</mark>

_<mark>�→</mark>_ **<mark>uint64</mark>** <mark>expiration)</mark> **<mark>external</mark>** <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 0 5 **<mark>function</mark>** <mark>transferFrom(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>from,</mark> **<mark>address</mark>** <mark>to,</mark>

_<mark>�→</mark>_ **<mark>uint160</mark>** <mark>amount)</mark> **<mark>external</mark>** <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>

~~<mark>�</mark>~~ <mark>�</mark>

1 2 1 **<mark>function</mark>** <mark>invalidateNonces(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>spender,</mark> **<mark>uint32</mark>**

_<mark>�→</mark>_ <mark>amountToInvalidate)</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 0


**C** **V** **F** **-** **5** **9** **.** **F** **I** **X** **E** **D**


          - **C** **a** **t** **e** **g** **o** **r** **y** D          - c u m e n t a t i          - n          - **S** **o** **u** **r** **c** **e** I A l l          - w a n c e T r a n s f e r . s          - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** S     - m e a r g u m e n t s a r e n     - t d     - c u m e n t e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C      - n s i d e r d      - c u m e n t i n g a l l t h e a r g u m e n t s .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _s_ _o_ _l_ _v_ _e_ _d_ _w_ _i_ _t_ _h_ _d_ _o_ _c_ _u_ _m_ _e_ _n_ _t_ _a_ _t_ _i_ _o_ _n_ _._


~~<mark>�</mark>~~ <mark>�</mark>

1 0 5 **<mark>function</mark>** <mark>transferFrom(</mark> **<mark>address</mark>** <mark>token,</mark> **<mark>address</mark>** <mark>from,</mark> **<mark>address</mark>** <mark>to,</mark>

_<mark>�→</mark>_ **<mark>uint160</mark>** <mark>amount)</mark> **<mark>external</mark>** <mark>;</mark>

~~<mark>�</mark>~~ <mark>�</mark>


3 1


d m i t r y @ a b d k c - n s u l t i n g . c - m


t w i t t e r . c - m / A B D K c - n s u l t i n g



a b d k . c - n s u l t i n g


l i n k e d i n . c - m / c - m p a n y / a b d k - c - n s u l t i n g


