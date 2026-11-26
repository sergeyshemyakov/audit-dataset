### v. 1.0 Uniswap

# UniswapX v.1.1

### 27th July 2023


**C** **o** **n** **t** **e** **n** **t** **s**


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g** **3**


**2** **I** **n** **t** **r** **o** **d** **u** **c** **t** **i** **o** **n** **4**


**3** **P** **r** **o** **j** **e** **c** **t** **s** **c** **o** **p** **e** **5**


**4** **M** **e** **t** **h** **o** **d** **o** **l** **o** **g** **y** **6**


**5** **O** **u** **r** **f** **i** **n** **d** **i** **n** **g** **s** **7**


**6** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s** **8**


C V F    - 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8


C V F    - 4 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8


C V F    - 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8


**7** **M** **o** **d** **e** **r** **a** **t** **e** **I** **s** **s** **u** **e** **s** **9**


C V F    - 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


**8** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s** **1** **0**


C V F    - 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


C V F    - 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g**


# D a t e A u t h    - r D e s c r i p t i    - n


0 . 1 2 8 . 0 7 . 2 3 A . Z v e r y a n s k a y a I n i t i a l D r a f t


0 . 2 2 8 . 0 7 . 2 3 A . Z v e r y a n s k a y a M i n    - r r e v i s i    - n


1 . 0 2 8 . 0 7 . 2 3 A . Z v e r y a n s k a y a R e l e a s e



3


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


4


**3** **P** **r** **o** **j** **e** **c** **t** **s** **c** **o** **p** **e**


W e w e r e a s k e d t - r e v i e w :


    - O r i g i n a l C     - d e


    - C     - d e w i t h F i x e s


F i l e s :


**i** **n** **t** **e** **r** **f** **a** **c** **e** **s** **/**


I R e a c t                                    - r . s                                    - l I R e a c t                                    - r C a l l b a c k . s                                    - l


**l** **e** **n** **s** **/**


O r d e r Q u             - t e r . s             - l


**l** **i** **b** **/**


C u r r e n c y L i b r a r y . s              - l E x p e c t e d B a l a n c e L i b . s              - l F i l l D a t a L i b . s              - l


**r** **e** **a** **c** **t** **o** **r** **s** **/**


B a s e R e a c t               - r . s               - l


**s** **a** **m** **p** **l** **e** **-** **e** **x** **e** **c** **u** **t** **o** **r** **s** **/**


S w a p R               - u t e r 0 2


E x e c u t                - r . s                - l



5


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


6


**5** **O** **u** **r** **f** **i** **n** **d** **i** **n** **g** **s**


W e f - u n d 3 m a j - r, a n d a f e w l e s s i m p - r t a n t i s s u e s . A l l i d e n t i f i e d M a j - r i s s u e s h a v e b e e n


f i x e d .


## Major

#### Modera t e Minor



~~A~~ c ~~t~~ ive Fixed


**0** **3**


~~A~~ c ~~t~~ ive Fixed


**0** **1**


~~A~~ c ~~t~~ ive Fixed


**0** **2**



F i x e d 6 - u t - f 6 i s s u e s



7


**6** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **2** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i           - r           - **S** **o** **u** **r** **c** **e** B a s e R e a c t           - r . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** U s i n g “ f i l l D a t a ” t      - c      - n t r      - l w h e t h e r c a l l b a c k      - u g h t t      - b e e x e c u t e d m a k e s A P I


m e s s y a n d m     - r e e r r     - r     - p r     - n e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r u s i n g a s e p a r a t e b       -       - l e a n f l a g .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _S_ _w_ _i_ _t_ _c_ _h_ _e_ _d_ _t_ _o_ _s_ _e_ _p_ _a_ _r_ _a_ _t_ _e_ ___ _w_ _i_ _t_ _h_ _C_ _a_ _l_ _l_ _b_ _a_ _c_ _k_ ___ _e_ _n_ _t_ _r_ _y_ _p_ _o_ _i_ _n_ _t_ _s_ _._


7 3 <mark>+</mark> **<mark>if</mark>** <mark>(fillData.executeReactorCallback())</mark> <mark>{</mark>


**C** **V** **F** **-** **4** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** B a d n a m i n g           - **S** **o** **u** **r** **c** **e** F i l l D a t a L i b . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e f u n c t i      - n n a m e i s v e r y c      - n f u s i n g, a s      - n e w      - u l d t h i n g t h a t i t a c t u a l l y d      - e s


e x e c u t e a r e a c t       - r c a l l b a c k, w h i l e i t j u s t t e l l s, w h e t h e r s u c h c a l l b a c k       - u g h t t       - b e e x e c u t e d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r r e n a m i n g .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _m_ _o_ _v_ _e_ _d_ _._


1 1 <mark>+</mark> **<mark>function</mark>** <mark>executeReactorCallback(</mark> **<mark>bytes</mark>** <mark>calldata</mark> <mark>fillData)</mark> **<mark>internal</mark>**

_<mark>�→</mark>_ **<mark>pure</mark>** **<mark>returns</mark>** <mark>(</mark> **<mark>bool</mark>** <mark>)</mark> <mark>{</mark>


**C** **V** **F** **-** **5** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i           - r           - **S** **o** **u** **r** **c** **e** F i l l D a t a L i b . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s c h e c k m a k e s r e a c t      - r b e h a v i      - r q u i t e u n p r e d i c t i b l e, a s s i n g l e z e r      - b y t e


c        - u l d b e a n        - r m a l f i l l d a t a .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r u s i n g a n       - t h e r w a y t h a t w       - u l d a l l       - w a r b i t r a r y f i l l d a t a t       - b e


u s e d,       - r a t l e a s t w       - u l d u s e a n       - t s       - c       - l l i s i       - n       - p r       - n e s p e c i a l f i l l d a t a t       - m a r k s k i p p e d c a l l       

b a c k s .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _R_ _e_ _m_ _o_ _v_ _e_ _d_ _._


1 2 <mark>+</mark> **<mark>return</mark>** <mark>fillData.</mark> **<mark>length</mark>** <mark>!=</mark> <mark>1</mark> <mark>||</mark> <mark>fillData[0]</mark> <mark>!=</mark> <mark>SKIP_REACTOR_CALLBACK</mark>

_<mark>�→</mark>_ <mark>;</mark>


8


**7** **M** **o** **d** **e** **r** **a** **t** **e** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **6** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i               - r               - **S** **o** **u** **r** **c** **e** I R e a c t               - r C a l l b a c k . s               - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** W i t h         - u t t h e “ f i l l e r ” a r g u m e n t i t w         - u l d b e h a r d e r f         - r a c a l l b a c k t         - r e c         - g n i s e


m a l i c i        - u s c a l l s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C          - n s i d e r e x p l a i n i n g h          - w t          - v e r i f y c a l l s w i t h          - u t t h i s a r g u m e n t .


1 3 <mark>-</mark> **<mark>function</mark>** <mark>reactorCallback(ResolvedOrder[]</mark> **<mark>memory</mark>** <mark>resolvedOrders,</mark>

_<mark>�→</mark>_ **<mark>address</mark>** <mark>filler,</mark> **<mark>bytes</mark>** **<mark>memory</mark>** <mark>fillData)</mark> **<mark>external</mark>** <mark>;</mark>

1 2 <mark>+</mark> **<mark>function</mark>** <mark>reactorCallback(ResolvedOrder[]</mark> **<mark>memory</mark>** <mark>resolvedOrders,</mark>

_<mark>�→</mark>_ **<mark>bytes</mark>** **<mark>memory</mark>** <mark>fillData)</mark> **<mark>external</mark>** <mark>;</mark>


9


**8** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **1** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** P r           - c e d u r a l           - **S** **o** **u** **r** **c** **e** S w a p R           - u t e r 0 2 E x e c u t           - r . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e s e c h e c k s c      - u l d b e d      - n e v i a a m      - d i f i e r .


4 0 <mark>+</mark> **<mark>if</mark>** <mark>(</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>!=</mark> <mark>whitelistedCaller)</mark> <mark>{</mark>

4 1 <mark>+</mark> **<mark>revert</mark>** <mark>CallerNotWhitelisted();</mark>

4 2 <mark>+}</mark>


4 9 <mark>+</mark> **<mark>if</mark>** <mark>(</mark> **<mark>msg</mark>** <mark>.</mark> **<mark>sender</mark>** <mark>!=</mark> <mark>whitelistedCaller)</mark> <mark>{</mark>

5 0 <mark>+</mark> **<mark>revert</mark>** <mark>CallerNotWhitelisted();</mark>

5 1 <mark>+}</mark>


**C** **V** **F** **-** **3** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** D           - c u m e n t a t i           - n           - **S** **o** **u** **r** **c** **e** C u r r e n c y L i b r a r y . s           - l


**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** I t i s u n c l e a r f r      - m t h i s c      - m m e n t w h y i s t h e f i l l e r .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r c a l l i n g h i m “ c a l l e r ”       - r “ m e s s a g e s e n d e r ” .


3 1 <mark>+///</mark> <mark>@notice</mark> <mark>Transfer</mark> <mark>currency</mark> <mark>from</mark> <mark>the</mark> <mark>filler</mark> <mark>to</mark> <mark>recipient</mark>


1 0


d m i t r y @ a b d k c - n s u l t i n g . c - m


t w i t t e r . c - m / A B D K c - n s u l t i n g



a b d k . c - n s u l t i n g


l i n k e d i n . c - m / c - m p a n y / a b d k - c - n s u l t i n g


