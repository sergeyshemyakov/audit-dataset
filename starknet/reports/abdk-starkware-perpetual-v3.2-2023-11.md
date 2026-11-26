### v. 1.0 StarkWare

## Cairo code audit
# Perpetual. V 3.2

### 7th November 2023


**C** **o** **n** **t** **e** **n** **t** **s**


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g** **3**


**2** **I** **n** **t** **r** **o** **d** **u** **c** **t** **i** **o** **n** **4**


**3** **P** **r** **o** **j** **e** **c** **t** **s** **c** **o** **p** **e** **5**


**4** **M** **e** **t** **h** **o** **d** **o** **l** **o** **g** **y** **6**


**5** **O** **u** **r** **f** **i** **n** **d** **i** **n** **g** **s** **7**


**6** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s** **8**


C V F    - 2 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8


C V F    - 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8


**7** **M** **o** **d** **e** **r** **a** **t** **e** **I** **s** **s** **u** **e** **s** **9**


C V F    - 4 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


C V F    - 5 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


C V F    - 6 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


C V F    - 7 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


**8** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s** **1** **1**


C V F    - 9 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 1


C V F    - 1 0 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 1


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g**


# D a t e A u t h    - r D e s c r i p t i    - n


0 . 1 0 7 . 1 1 . 2 3 A . Z v e r y a n s k a y a I n i t i a l D r a f t


0 . 2 0 7 . 1 1 . 2 3 A . Z v e r y a n s k a y a M i n    - r r e v i s i    - n


1 . 0 0 7 . 1 1 . 2 3 A . Z v e r y a n s k a y a R e l e a s e



3


**2** **I** **n** **t** **r** **o** **d** **u** **c** **t** **i** **o** **n**


**A** **l** **l** **m** **o** **d** **i** **f** **i** **c** **a** **t** **i** **o** **n** **s** **t** **o** **t** **h** **i** **s** **d** **o** **c** **u** **m** **e** **n** **t** **a** **r** **e** **p** **r** **o** **h** **i** **b** **i** **t** **e** **d** **.** **V** **i** **o** **l** **a** **t** **o** **r** **s** **w** **i** **l** **l** **b** **e** **p** **r** **o** **s** **e** **c** **u** **t** **e** **d** **t** **o** **t** **h** **e**


**f** **u** **l** **l** **e** **x** **t** **e** **n** **t** **o** **f** **t** **h** **e** **U** **.** **S** **.** **l** **a** **w** **.**


T h e f - l l - w i n g d - c u m e n t p r - v i d e s t h e r e s u l t - f t h e a u d i t p e r f - r m e d b y A B D K C - n s u l t i n g


( M i k h a i l V l a d i m i r - v a n d D m i t r y K h - v r a t - v i c h ) a t t h e c u s t - m e r r e q u e s t . T h e a u d i t g - a l i s


a g e n e r a l r e v i e w - f t h e s m a r t c - n t r a c t s s t r u c t u r e, c r i t i c a l / m a j - r b u g s d e t e c t i - n a n d


i s s u i n g t h e g e n e r a l r e c - m m e n d a t i - n s .


S t a r k W a r e I n d u s t r i e s i s a n I s r a e l i s - f t w a r e c - m p a n y t h a t s p e c i a l i z e s i n c r y p t - g r a p h y . I t


d e v e l - p s z e r - - k n - w l e d g e p r - - f t e c h n - l - g y t h a t c - m p r e s s e s i n f - r m a t i - n t - a d d r e s s t h e


s c a l a b i l i t y p r - b l e m - f t h e b l - c k c h a i n, a n d w - r k s - n t h e E t h e r e u m p l a t f - r m .


4


**3** **P** **r** **o** **j** **e** **c** **t** **s** **c** **o** **p** **e**


W e h a v e a u d i t e d t h e v e r s i - n 3 . 1 - f P e r p e t u a l p r - j e c t, c - n c r e t e l y t h e d i f f b e t w e e n


c - m m i t e a a 2 8 4 6 a n d c - m m i t [e](https://github.com/starkware-libs/stark-perpetual/commit/e6189aa6aad3e9d9a2f3b61474e7e284e73153f5) 6 1 8 9 a a i n t h e s t a r k w a r e - l i b s / s t a r k - p e r p e t u a l r e p - s i t - r y .


T h e f i x e s w e r e p r - v i d e d v i a c - m m i t 3 e b 3 a 2 6 .


F i l e s :


**e** **x** **c** **h** **a** **n** **g** **e** **/** **d** **e** **f** **i** **n** **i** **t** **i** **o** **n** **s** **/**


s i g n a t u r e _

c                 - n s t a n t s . c a i r                 
m e s s a g e _ h a s h e s . c a i r                                      

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **d** **e** **f** **i** **n** **i** **t** **i** **o** **n** **s** **/**


c                 - n s t a n t s . c a i r                 - g e n e r a l _ c                 - n f i g _ h a s h . c a i r                 - g e n e r a l _ c                 - n f i g . c a i r                 

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **o** **r** **d** **e** **r** **/**


                - r d e r . c a i r                

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **o** **u** **t** **p** **u** **t** **/**


d a t a _ a v a i l a b i l i t y . c a i r                - f                - r c e d . c a i r                

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **p** **o** **s** **i** **t** **i** **o** **n** **/**


s t a t u s . c a i r                   

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **t** **r** **a** **n** **s** **a** **c** **t** **i** **o** **n** **s** **/**


w i t h d r a w a l . c a i r            

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **e**


x e c u t e _ b a t c h _ u t i l s . c a i r                  - e x e c u t e _ b a t c h . c a i r                  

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


W e f - u n d 2 m a j - r, a n d a f e w l e s s i m p - r t a n t i s s u e s . A l l i d e n t i f i e d i s s u e s h a v e b e e n f i x e d .


**0** **2**


**0** **4**


**0** **2**


F i x e d 8                                      - u t                                      - f 8 i s s u e s


7


**6** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **2** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i           - r           - **S** **o** **u** **r** **c** **e** e x e c u t e _ b a t c h _ u t i l s . c a i r           

**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h i s f u n c t i      - n c a n n      - t h a n d l e t h e c a s e w h e n n _ r i s k _ f a c t      - r _ s e g m e n t s i s z e r      - .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r e x p l i c i t l y f       - r b i d d i n g s u c h a c a s e v i a a n a s s e r t .


7 8 <mark>+func</mark> <mark>validate_risk_factor_function{range_check_ptr}(</mark>

7 9 <mark>+</mark> <mark>risk_factor_segments:</mark> <mark>RiskFactorSegment*,</mark>
_<mark>�→</mark>_ <mark>n_risk_factor_segments</mark>


**C** **V** **F** **-** **3** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i           - r           - **S** **o** **u** **r** **c** **e**


s i g n a t u r e _ m e s s a g e _ h a s h e s . c a i r                                                                    

**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** I t i s n      - t c l e a r h      - w t h e l e n g t h s      - f a r r a y s t      - b e h a s h e d a r e r e l a t e d t      - t h e m e t a      

d a t a f i e l d s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r w r i t i n g t h i s e x p l i c i t l y s       - t h a t i t b e c       - m e s c l e a r w h y c       - l l i s i       - n s


a r e n        - t p        - s s i b l e .


3 3 0 <mark>+</mark> _<mark>//</mark>_ _<mark>packed_metadata</mark>_ _<mark>=</mark>_ _<mark>order_type</mark>_ _<mark>0x6</mark>_ _<mark>(10b)</mark>_ _<mark>||</mark>_ _<mark>nonce</mark>_ _<mark>(32b)</mark>_ _<mark>||</mark>_

_<mark>�→</mark>_ _<mark>expiration_timestamp</mark>_ _<mark>(32b)</mark>_

3 3 1 <mark>+</mark> _<mark>//</mark>_ _<mark>||</mark>_ _<mark>n_give</mark>_ _<mark>(12b)</mark>_ _<mark>||</mark>_ _<mark>n_receive</mark>_ _<mark>(12b)</mark>_ _<mark>||</mark>_ _<mark>n_third_party_receive</mark>_
_<mark>�→</mark>_ _<mark>(12b)</mark>_ _<mark>||</mark>_ _<mark>n_conditions</mark>_ _<mark>(12b)</mark>_

3 3 2 <mark>+</mark> _<mark>//</mark>_ _<mark>||</mark>_ _<mark>system_id</mark>_ _<mark>(126b)</mark>_ _<mark>||</mark>_ _<mark>padding</mark>_ _<mark>(3)</mark>_


3 6 0 <mark>+</mark> _<mark>//</mark>_ _<mark>w1</mark>_ _<mark>=</mark>_ _<mark>h(h(h(condition[0],</mark>_ _<mark>condition[1]),</mark>_ _<mark>...),</mark>_ _<mark>condition[N])</mark>_

3 6 1 <mark>+</mark> _<mark>//</mark>_ _<mark>w2</mark>_ _<mark>=</mark>_ _<mark>h(h(h(w1,</mark>_ _<mark>assets[0]),</mark>_ _<mark>...),</mark>_ _<mark>assets[N])</mark>_

3 6 2 <mark>+</mark> _<mark>//</mark>_ _<mark>w3</mark>_ _<mark>=</mark>_ _<mark>h(h(h(w2,</mark>_ _<mark>third_party_keys[0]),</mark>_ _<mark>...),</mark>_ _<mark>third_party_keys[N])</mark>_

3 6 3 <mark>+</mark> _<mark>//</mark>_ _<mark>w4</mark>_ _<mark>=</mark>_ _<mark>h(h(h(w3,</mark>_ _<mark>packed_vaults_and_amounts[0]),</mark>_ _<mark>...),</mark>_

_<mark>�→</mark>_ _<mark>packed_vaults_and_amounts[N])</mark>_

3 6 4 <mark>+</mark> _<mark>//</mark>_ _<mark>w5</mark>_ _<mark>=</mark>_ _<mark>h(h(h(w4,</mark>_ _<mark>packed_third_party_indices[0]),</mark>_ _<mark>...),</mark>_

_<mark>�→</mark>_ _<mark>packed_third_party_indices[N])</mark>_

3 6 5 <mark>+</mark> _<mark>//</mark>_ _<mark>w6</mark>_ _<mark>=</mark>_ _<mark>h(w5,</mark>_ _<mark>packed_metadata)</mark>_


8


**7** **M** **o** **d** **e** **r** **a** **t** **e** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **4** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** O v e r f l           - w / U n d e r f l           - w           - **S** **o** **u** **r** **c** **e** g e n e r a l _ c           - n f i g . c a i r           

**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** O v e r f l      - w i s p      - s s i b l e h e r e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r e i t h e r i m p l e m e n t i n g s       - m e s       - r t       - f       - v e r f l       - w p r       - t e c t i       - n       - r


c l e a r l y e x p l a i n i n g w h y        - v e r f l        - w w        - n ’ t h a p p e n h e r e .


6 0 <mark>+amount</mark> <mark>=</mark> <mark>abs_balance</mark> <mark>*</mark> <mark>price;</mark>


**C** **V** **F** **-** **5** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** F l a w           - **S** **o** **u** **r** **c** **e**


s i g n a t u r e _ m e s s a g e _ h a s h e s . c a i r                                                                    

**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e r e i s n      - r a n g e c h e c k t      - t h e “ i n p u t ” a r g u m e n t .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r a d d i n g s u c h a c h e c k       - r e x p l a i n i n g w h y a n “ i n p u t ” m a y n e v e r


e x c e e d 1 2 b i t s .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _T_ _h_ _e_ _u_ _p_ _d_ _a_ _t_ _e_ _f_ _o_ _r_ _C_ _V_ _F_ _3_ _a_ _d_ _d_ _s_ _t_ _h_ _e_ _r_ _e_ _l_ _e_ _v_ _a_ _n_ _t_ _a_ _s_ _s_ _u_ _m_ _p_ _t_ _i_ _o_ _n_ _t_ _o_ _‘_ _m_ _u_ _l_ _t_ _i_ ___ _a_ _s_ _s_ _e_ _t_ ___ _o_ _r_ _-_


_d_ _e_ _r_ ___ _h_ _a_ _s_ _h_ _‘._


_2_ _0_ _5_ _<mark>+func</mark>_ _<mark>pack_third_party_indices_inner(src:</mark>_ _<mark>felt*,</mark>_ _<mark>len,</mark>_ _<mark>input)</mark>_ _<mark>-></mark>_ _<mark>(</mark>_

_<mark>�→</mark>_ _<mark>packed_message:</mark>_ _<mark>felt)</mark>_ _<mark>{</mark>_


**C** **V** **F** **-** **6** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** O v e r f l           - w / U n d e r f l           - w           - **S** **o** **u** **r** **c** **e**


s i g n a t u r e _ m e s s a g e _ h a s h e s . c a i r                                                                    

**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** O v e r f l      - w i s p      - s s i b l e h e r e .


2 1 0 <mark>+let</mark> <mark>msg</mark> <mark>=</mark> <mark>input</mark> <mark>*</mark> <mark>MULTI_ASSET_ORDER_LIST_FIELD_SIZE_UPPER_BOUND</mark> <mark>+</mark>

_<mark>�→</mark>_ <mark>src[0];</mark>


9


**C** **V** **F** **-** **7** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i           - r           - **S** **o** **u** **r** **c** **e**


s i g n a t u r e _ m e s s a g e _ h a s h e s . c a i r                                                                    

**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e r e i s n      - c h e c k f      - r t h e a c t u a l n u m b e r      - f i n d i c e s .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r a d d i n g s u c h a c h e c k .


2 1 5 <mark>+</mark> _<mark>//</mark>_ _<mark>Used</mark>_ _<mark>to</mark>_ _<mark>pack</mark>_ _<mark>a</mark>_ _<mark>single</mark>_ _<mark>felt</mark>_ _<mark>with</mark>_ _<mark>up</mark>_ _<mark>to</mark>_ _<mark>20</mark>_ _<mark>indices.</mark>_



1 0


**8** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **9** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** S u b           - p t i m a l           - **S** **o** **u** **r** **c** **e** g e n e r a l _ c           - n f i g . c a i r           

**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** I t w       - u l d b e e a s i e r t       - c a l c u l a t e t h i s a s : s e g m e n t       - R i s k F a c t       - r S e g       

m e n t . S I Z E


7 4 <mark>+let</mark> <mark>previous_segment</mark> <mark>=</mark> <mark>risk_factor_segments</mark> <mark>+</mark> <mark>(segment_idx</mark> <mark>-</mark> <mark>1)</mark> <mark>*</mark>

_<mark>�→</mark>_ <mark>RiskFactorSegment.SIZE;</mark>


**C** **V** **F** **-** **1** **0** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** B a d d a t a t y p e           - **S** **o** **u** **r** **c** **e**


s i g n a t u r e _ m e s s a g e _ h a s h e s . c a i r                                                                    

**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** T h e v a l u e “ 2       -       - 2 5 1 ” s h       - u l d b e a n a m e d c       - n s t a n t .


7 7 <mark>+const</mark> <mark>PADDING</mark> <mark>=</mark> <mark>2</mark> <mark>**</mark> <mark>251</mark> <mark>/</mark> <mark>(</mark>


1 5 8 <mark>+const</mark> <mark>PADDING</mark> <mark>=</mark> <mark>2</mark> <mark>**</mark> <mark>251</mark> <mark>/</mark> <mark>(</mark>


4 3 2 <mark>+const</mark> <mark>PADDING</mark> <mark>=</mark> <mark>2</mark> <mark>**</mark> <mark>251</mark> <mark>/</mark> <mark>(</mark>


1 1


d m i t r y @ a b d k c - n s u l t i n g . c - m


t w i t t e r . c - m / A B D K c - n s u l t i n g



a b d k . c - n s u l t i n g


l i n k e d i n . c - m / c - m p a n y / a b d k - c - n s u l t i n g


