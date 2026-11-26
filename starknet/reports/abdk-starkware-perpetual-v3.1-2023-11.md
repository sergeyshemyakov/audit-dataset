### v. 1.0 StarkWare

## Cairo code audit
# Perpetual. V 3.1

### 7th November 2023


**C** **o** **n** **t** **e** **n** **t** **s**


**1** **C** **h** **a** **n** **g** **e** **l** **o** **g** **3**


**2** **I** **n** **t** **r** **o** **d** **u** **c** **t** **i** **o** **n** **4**


**3** **P** **r** **o** **j** **e** **c** **t** **s** **c** **o** **p** **e** **5**


**4** **M** **e** **t** **h** **o** **d** **o** **l** **o** **g** **y** **6**


**5** **O** **u** **r** **f** **i** **n** **d** **i** **n** **g** **s** **7**


**6** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s** **8**


C V F    - 1 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8


**7** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s** **9**


C V F    - 2 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


C V F    - 3 . F I X E D . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


C V F    - 4 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9


C V F    - 5 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


C V F    - 6 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


C V F    - 7 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 0


C V F    - 8 . I N F O . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1 1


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


c - m m i t [d](https://github.com/starkware-libs/stark-perpetual/commit/d1edb2203440b54e71458b10bf0bb646d8597caf) 1 e d b 2 2 a n d c - m m i t e a a 2 8 4 6 i n t h e s t a r k w a r e - l i b s / s t a r k - p e r p e t u a l r e p - s i t - r y .


T h e f i x e s w e r e p r - v i d e d v i a c - m m i t e 6 1 8 9 a .


F i l e s :


**e** **x** **c** **h** **a** **n** **g** **e** **/** **d** **e** **f** **i** **n** **i** **t** **i** **o** **n** **s** **/**


c                 - n s t a n t s . c a i r                 

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **d** **e** **f** **i** **n** **i** **t** **i** **o** **n** **s** **/**


g e n e r a l _ c                - n f i g _ h a s h . c a i r                - g e n e r a l _ c                - n f i g . c a i r                - p e r p e t u a l _ e r r                - r _ c                - d e . c a i r                

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **o** **r** **a** **c** **l** **e** **/**


                - r a c l e _ p r i c e . c a i r                

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **o** **r** **d** **e** **r** **/**


                - r d e r . c a i r                

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **o** **u** **t** **p** **u** **t** **/**


d a t a _ a v a i l a b i l i t y . c a i r                - p r                - g r a m _                - u t p u t . c a i r                

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **p** **o** **s** **i** **t** **i** **o** **n** **/**


a d d _ a s s e t . c a i r                 - u p d a t e _ p                 - s i t i                 - n . c a i r                 

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/** **t** **r** **a** **n** **s** **a** **c** **t** **i** **o** **n** **s** **/**


d e l e v e r a g e . c a i r                - f u n d i n g _ t i c k . c a i r                - l i q u i d a t e . c a i r                

w i t h d r a w a l . c a i r            

**p** **e** **r** **p** **e** **t** **u** **a** **l** **/**


m a i n . c a i r           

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


W e f - u n d 1 m a j - r, a n d a f e w l e s s i m p - r t a n t i s s u e s . A l l i d e n t i f i e d M a j - r i s s u e s h a v e b e e n


f i x e d .


**0** **1**


**6** **3**


F i x e d 4                                     - u t                                     - f 1 0 i s s u e s


7


**6** **M** **a** **j** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **1** **.** **F** **I** **X** **E** **D**


               - **C** **a** **t** **e** **g** **o** **r** **y** R e a d a b i l i t y                - **S** **o** **u** **r** **c** **e**                - r d e r . c a i r                

**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** H e r e t h e v a l u e          - f “ f u l f i l l e d _ a m          - u n t ” i s u s e d b e f          - r e b e i n g c a l c u l a t e d . T h i s


m a k e s c        - d e h a r d e r t        - r e a d .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C           - n s i d e r r e f a c t           - r i n g .


9 2 <mark>+let</mark> <mark>remaining_capacity</mark> <mark>=</mark> <mark>full_amount</mark> <mark>-</mark> <mark>fulfilled_amount;</mark>


8 3 9 4 <mark>ids.fulfilled_amount</mark> <mark>=</mark> <mark>__dict_manager.get_dict(ids.orders_dict)</mark>

_<mark>�→</mark>_ <mark>[ids.order_id]</mark>


8


**7** **M** **i** **n** **o** **r** **I** **s** **s** **u** **e** **s**


**C** **V** **F** **-** **2** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** B a d n a m i n g           - **S** **o** **u** **r** **c** **e**           - r a c l e _ p r i c e . c a i r           

**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e t e r m “ u p p e r b      - u n d ” i s a m b i g u      - u s, a s i t i s u n c l e a r, w h e t h e r t h i s b      - u n d i s


i n c l u s i v e                 - r e x c l u s i v e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r d e f i n i n g a c       - n s t a n t n a m e d “ M A X _ E X T E R N A L _ P R I C E ” i n s t e a d


f           - r i n c l u s i v e u p p e r b           - u n d . T h i s w           - u l d m a k e c           - d e s i m p l e r, e a s i e r t           - r e a d a n d w           - u l d a l l           - w


u s i n g t h e f u l l f e l t r a n g e i f n e c e s s a r y .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _U_ _p_ _p_ _e_ _r_ _b_ _o_ _u_ _n_ _d_ _i_ _s_ _a_ _l_ _w_ _a_ _y_ _s_ _e_ _x_ _c_ _l_ _u_ _s_ _i_ _v_ _e_ _._ _I_ _t_ _h_ _i_ _n_ _k_ _c_ _h_ _a_ _n_ _g_ _i_ _n_ _g_ _i_ _t_ _w_ _i_ _l_ _l_ _b_ _e_ _m_ _o_ _r_ _e_ _c_ _o_ _n_ _-_


_f_ _u_ _s_ _i_ _n_ _g_ _._


_9_ _1_ _<mark>+sig.external_price,</mark>_ _<mark>EXTERNAL_PRICE_UPPER_BOUND</mark>_ _<mark>-</mark>_ _<mark>1</mark>_


**C** **V** **F** **-** **3** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** U n c l e a r b e h a v i           - r           - **S** **o** **u** **r** **c** **e** w i t h d r a w a l . c a i r           

**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r c h e c k i n g t h e k e y e q u a l i t y e x p l i c i t l y .


5 4 <mark>+local</mark> <mark>has_address</mark> <mark>=</mark> <mark>withdrawal.owner_key</mark> <mark>-</mark> <mark>withdrawal.base.</mark>

_<mark>�→</mark>_ <mark>public_key;</mark>


5 9 <mark>+if</mark> <mark>(has_address</mark> <mark>==</mark> <mark>0)</mark> <mark>{</mark>


**C** **V** **F** **-** **4** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** P r           - c e d u r a l           - **S** **o** **u** **r** **c** **e** f u n d i n g _ t i c k . c a i r           

**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r e x t r a c t i n g t h i s r e p e a t i n g p a t t e r n a s a f u n c t i       - n .


3 3 <mark>+assert_250_bit{range_check_ptr=range_check_ptr}(</mark>

3 4 <mark>+</mark> <mark>max_funding_rate</mark> <mark>*</mark> <mark>price</mark> <mark>*</mark> <mark>timestamp_diff</mark> <mark>-</mark> <mark>funding_index_diff</mark>
_<mark>�→</mark>_ <mark>*</mark> <mark>FXP_32_ONE</mark>

3 5 <mark>+);</mark>


9


**C** **V** **F** **-** **5** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** P r           - c e d u r a l           - **S** **o** **u** **r** **c** **e** d e l e v e r a g e . c a i r           

**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r e x t r a c t i n g t h i s r e p e a t i n g p a t t e r n a s a f u n c t i       - n .


1 6 3 <mark>+assert_250_bit{range_check_ptr=range_check_ptr}(</mark>

1 6 4 <mark>+</mark> <mark>(initial_tv</mark> <mark>*</mark> <mark>updated_tr)</mark> <mark>-</mark> <mark>((updated_tv</mark> <mark>-</mark> <mark>FXP_32_ONE)</mark> <mark>*</mark>
_<mark>�→</mark>_ <mark>initial_tr</mark> <mark>+</mark> <mark>1)</mark>

1 6 5 <mark>+);</mark>


**C** **V** **F** **-** **6** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** P r           - c e d u r a l           - **S** **o** **u** **r** **c** **e** l i q u i d a t e . c a i r           

**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r e x t r a c t i n g t h i s r e p e a t i n g p a t t e r n a s a f u n c t i       - n .


9 9 <mark>+assert_250_bit{range_check_ptr=range_check_ptr}(updated_tr</mark> <mark>-</mark> <mark>(</mark>

_<mark>�→</mark>_ <mark>updated_tv</mark> <mark>*</mark> <mark>FXP_32_ONE</mark> <mark>+</mark> <mark>1));</mark>


**C** **V** **F** **-** **7** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** S u b           - p t i m a l           - **S** **o** **u** **r** **c** **e** a d d _ a s s e t . c a i r           

**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r m e r g i n g t h e s e b r a n c h e s t       - g e t h e r .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _C_ _h_ _a_ _n_ _g_ _i_ _n_ _g_ _t_ _h_ _e_ _c_ _o_ _d_ _e_ _w_ _i_ _l_ _l_ _b_ _e_ _l_ _e_ _s_ _s_ _r_ _e_ _a_ _d_ _a_ _b_ _l_ _e_ _o_ _r_ _l_ _e_ _s_ _s_ _e_ _f_ _f_ _i_ _c_ _i_ _e_ _n_ _t_ _._


_8_ _2_ _<mark>+right_start_ptr</mark>_ _<mark>=</mark>_ _<mark>left_end_ptr;</mark>_


_8_ _7_ _<mark>+</mark>_ _<mark>right_start_ptr</mark>_ _<mark>=</mark>_ _<mark>left_end_ptr;</mark>_



1 0


**C** **V** **F** **-** **8** **.** **I** **N** **F** **O**


           - **C** **a** **t** **e** **g** **o** **r** **y** S u b           - p t i m a l           - **S** **o** **u** **r** **c** **e** u p d a t e _ p           - s i t i           - n . c a i r           

**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r m e r g i n g t h e s e t w       - b r a n c h e s t       - g e t h e r .


**C** **l** **i** **e** **n** **t** **C** **o** **m** **m** **e** **n** **t** _C_ _h_ _a_ _n_ _g_ _i_ _n_ _g_ _t_ _h_ _e_ _c_ _o_ _d_ _e_ _w_ _i_ _l_ _l_ _b_ _e_ _l_ _e_ _s_ _s_ _e_ _f_ _f_ _i_ _c_ _i_ _e_ _n_ _t_ _._


_1_ _2_ _5_ _<mark>+return</mark>_ _<mark>(</mark>_

_1_ _2_ _6_ _<mark>+</mark>_ _<mark>range_check_ptr=range_check_ptr,</mark>_

_1_ _2_ _7_ _<mark>+</mark>_ _<mark>updated_position=funded_position,</mark>_

_1_ _2_ _8_ _<mark>+</mark>_ _<mark>funded_position=funded_position,</mark>_

_1_ _2_ _9_ _<mark>+</mark>_ _<mark>return_code=PerpetualErrorCode.INVALID_PUBLIC_KEY,</mark>_

_1_ _3_ _0_ _<mark>+);</mark>_


_1_ _3_ _3_ _<mark>+return</mark>_ _<mark>(</mark>_

_1_ _3_ _4_ _<mark>+</mark>_ _<mark>range_check_ptr=range_check_ptr,</mark>_

_1_ _3_ _5_ _<mark>+</mark>_ _<mark>updated_position=funded_position,</mark>_

_1_ _3_ _6_ _<mark>+</mark>_ _<mark>funded_position=funded_position,</mark>_

_1_ _3_ _7_ _<mark>+</mark>_ _<mark>return_code=PerpetualErrorCode.INVALID_PUBLIC_KEY,</mark>_

_1_ _3_ _8_ _<mark>+);</mark>_


**C** **V** **F** **-** **9** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** D           - c u m e n t a t i           - n           - **S** **o** **u** **r** **c** **e** d a t a _ a v a i l a b i l i t y . c a i r           

**D** **e** **s** **c** **r** **i** **p** **t** **i** **o** **n** T h e s e c      - n s t a n t s a r e n      - t u s e d i n t h e f i l e .


**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r d       - c u m e n t i n g .


1 2 <mark>+const</mark> <mark>VALIDIUM_MODE</mark> <mark>=</mark> <mark>0;</mark>

1 3 <mark>+const</mark> <mark>ROLLUP_MODE</mark> <mark>=</mark> <mark>1;</mark>


**C** **V** **F** **-** **1** **0** **.** **F** **I** **X** **E** **D**


           - **C** **a** **t** **e** **g** **o** **r** **y** D           - c u m e n t a t i           - n           - **S** **o** **u** **r** **c** **e** c           - n s t a n t s . c a i r           

**R** **e** **c** **o** **m** **m** **e** **n** **d** **a** **t** **i** **o** **n** C       - n s i d e r a d d i n g a c       - m m e n t e x p l a i n i n g h       - w t h i s v a l u e w a s c a l c u l a t e d .


5 <mark>+const</mark> <mark>MINT_TREE_INDEX_SALT</mark> <mark>=</mark> <mark>0x6d696e74;</mark>


1 1


d m i t r y @ a b d k c - n s u l t i n g . c - m


t w i t t e r . c - m / A B D K c - n s u l t i n g



a b d k . c - n s u l t i n g


l i n k e d i n . c - m / c - m p a n y / a b d k - c - n s u l t i n g


