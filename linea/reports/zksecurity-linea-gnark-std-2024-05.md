# Audit of Linea's gnark std

May 20th, 2024


## Introduction

On May 20th, 2024, Linea requested an audit of the gnark std library. The audit was conducted by three zkSecurity

engineers over a period of three weeks. The audit focused on the correctness and security of parts of the gnark std


library.


We found the documentation and the code to be of high quality, and the team was especially helpful in discussing the


various issues brought up during the engagement.

### **Scope**


The scope of the audit included the following components:


<u>Non-native arithmetic for feldsi</u> <u>, which is used to emulate various foreign fields, their elements and their</u>


operations in a circuit.

<u>Non-native arithmetic for curves, which is used to implement elliptic curves.</u>

<u>Multiplexers, which is used to dynamically index or range over a fixed-sized array of values in a circuit.</u>


<u>Range checks API, which is used to check if a value is within a given range in a circuit.</u>

<u>In-circuit Plonk verifier, which is used to verify a Plonk proof in a circuit.</u>

<u>In-circuit KZG verifier, which is used to batch verify KZG polynomial commitments and evaluation proofs by the in-</u>


circuit Plonk verifier.


Before we list the findings, we give a brief overview of some of the components of the gnark std library that were


audited.


## Non-native Arithmetic Implementation

Simulating operations of non-native fields in the native field (i.e. the circuit field) can be problematic as the values

might be larger than the circuit field, and the operations might also lead to wrap-arounds which would lead to an


incorrect result.


The general idea behind implementations of non-native arithmetic operations is to represent the non-native field


elements as a number of limbs in the native field. For example, an element in the base field (or scalar field) of

<u>secp256k1</u> (~256 bits) can fit into 4 limbs of 64-bit integers, which can be represented as field elements in our circuit.


Then, operations are performed on the limbs themselves, potentially overflowing them, and the result is then reduced


modulo the prime of the native field.

### **Reduction**



The idea of doing a modular reduction from a value (that might have become bigger than the non-native modulus )a f

to a value, is to prove the following:b



The idea of doing a modular reduction from a value (that might have become bigger than the non-native modulus )a f



to a value, is to prove the following:b



a = b mod f


This is essentially the same as proving that we have the values and in the integers, such that b k b, k < f :


a = b + k ⋅f


Now, if we replace the variables with their limbs (of bits) we obtain something like this:t



​ai ​ ⋅ <sup>2</sup> ti <sup>=</sup>

∑
i



​bi ​ ⋅ <sup>2</sup> ti <sup>+</sup> ( ​ki ​ ⋅

∑ ∑
i i



​bi ​ ⋅



​ki ​ ⋅ <sup>2</sup> ti <sup>) ⋅</sup> ( f ​ ⋅ ti

∑ ∑ i 2 )
i



The first idea is that the limbs bi and ​ ki are provided as a hint by the prover, are range-checked (using table lookups),​

and then the equation is checked.


But checking the equation as is is not possible as we already know that the modulus is too large for our circuit field.f


So the second idea is to represent the different values as polynomials with their limbs as coefficients. (This way we

can instead check that the left-hand side polynomial is equal to the right-hand side polynomial.) For example, for wea

have the polynomial:


a(x) = ​ai ​ ⋅ <sup>xi</sup>

∑
i


Note that this polynomial only takes the value for a x = 2 <sup>t</sup> .



So checking our previous equation, is reduced to checking that the following equation is true at the point x = 2 <sup>t</sup> :


a(x) = b(x) + k(x) ⋅f(x)


Since 2 <sup>t</sup> is a root, we know that there exist a polynomial c(x) such that:


a(x) −b(x) + k(x) ⋅f(x) = c(x) ⋅(x −2t)



So the third idea is to let the prover hint this polynomial c(x)

d + 1 points if the maximum degree of the polynomials is, or we can do that at a single randomd



So the third idea is to let the prover hint this polynomial c(x), and to let them show us that this identity exists. We can



either do that at d + 1 points if the maximum degree of the polynomials is, or we can do that at a single randomd



point using the <u>[Schwartz-Zippel lemma.](https://en.wikipedia.org/wiki/Schwartz%E2%80%93Zippel_lemma)</u>


The latter solution is what gnark does, using an externalized Fiat-Shamir protocol (which we go over in <u>Out-of-circuit</u>

<u>Fiat-Shamir with Plonk) to compute a random challenge based on all of the input to the identity check.</u>


Furthermore, since the same challenge is used for ALL field operations in a circuit, the computation of the challenge

AND the identity checks are deferred to the end of the circuit compilation, once the externalized Fiat-Shamir protocol

has amassed all of the inputs.

### **Multiplication**


Multiplication is pretty straight forward, using the previous technique we check that a ⋅b = c mod f by checking

the following identity:


a(x) ⋅b(x) = r(x) + k(x) ⋅f(x) + c(x) ⋅(x −2t)


Thus, after evaluating the different polynomials at some random point, we check thatα


a(α) ⋅b(α) = r(α) + k(α) ⋅f(α) + c(α) ⋅(α −2t)


Note that f(α) and (α −2t) only need to be computed once for all multiplication checks.

### **Subtraction bounds**


We are trying to perform a −b mod p on limbs of bits.t


To avoid underflow, we want to increase every limb ai with some padding ​ ui such that:​



(ai ​ + ui ​) − bi ​ > 0.
u = ∑i ui ​ ⋅ <sup>2ti</sup> won't matter in the equation as it'll be a multiple of the modulus: u = k ⋅p



1. they won't underflow in the integers: (ai ​ + ui ​) − bi ​ > 0.



2. the overall padding u = ∑i ui ​ ⋅ <sup>2ti</sup> won't matter in the equation as it'll be a multiple of the modulus:



, they create a value u1 ​ > p, then find its inverse of modulo by computing as p

u1 ​ > p and u2 ​ < p, we also have that u1 ​ + u2 ​ = k ⋅p for some k - 0.



u



**To satisfy 2**, they create a value u1 ​ > p, then find its inverse of modulo by computing as p .



Since we have that u1 ​ > p and u2 ​ < p, we also have that u1 ​ + u2 ​ = k ⋅p for some k - 0.



**To satisfy 1**, u1 and ​ u2 are created such that ​ ui ​ = u1 ​ + u2 ​ > bi.​



First, u1 is created by setting its limbs to an overflowed value: ​ u1,i ​ = 2 <sup>t</sup>


Second, u2 ​

into -bit limbs such that t u2,i ​ < 2 <sup>t</sup> for all .i



Second, u2 is created as its negated congruent value as explained above: ​, and decomposed



into -bit limbs such that t u2,i ​ < 2 <sup>t</sup> for all .i



1. we need to prove that ui ​ > bi ​



2. which is equivalent to proving that



3. by construction,



which is equivalent to proving that u1,i ​ + u2,i ​ > bi ​

2t - bi ​



by construction, 2 - bi ​

u1,i ​ + u2,i ​ ≥ 2 <sup>t</sup>, since u1,i ​ = 2 <sup>t</sup> and u2,i ​ < 2 <sup>t</sup>



4. u1,i ​ + u2,i ​ ≥ 2 <sup>t</sup>, since u1,i ​ = 2 <sup>t</sup> and



5. by 3 and 4, we have that u1,i ​ + u2,i ​ > bi ​



One can easily extend the proof to include b's potential overflow, so that we have o 2t+o - bi and set ​ u1,i ​ = 2 <sup>t+o</sup> .

### **Overflows**



When adding two limbs of -bit together, the maximum value obtained can be of n n + 1 bits. For the simple reason

that using the maximum values we see that:


(2n - 1) + (2n - 1) = 2n+1 - 2


When multiplying two limbs of -bit together, we potentially obtain a n 2n-bit value. We can see that by multiplying the

maximum values again:


(2n - 1) ⋅(2n - 1) = 22n - 2 ⋅2n + 1 ≈2 <sup>2n</sup>


As such, ...


Sometimes, it is easier to perform an addition or multiplication without directly reducing modulo the non-native field

modulus. Reducing would allow us to get back to a normal representation of our non-native field element (e.g. four

limbs of 64 bits).


Not reducing, means that we're operating on the limbs directly, and as we've seen above this means overflow! And

who says overflow, also says wrapping around our circuit modulus, which is a big no no.


For this reason, the code tracks the size of the limbs (including overflows that might have occurred) and ensures that

the next resulting limbs will have manageable overflow (meaning that they won't overwrap the circuit modulus).


The addition is quite simple to understand, so let's focus on the multiplication here. If we were to perform a


multiplication between two integer elements and their limbs, we would compute something like this:



​ai ​ ⋅ <sup>2</sup> ti <sup>)(</sup> ​bi ​ ⋅

∑ ∑
i i



​ai ​ ⋅ <sup>b</sup> j ​ ⋅ 2 <sup>(i+j)t</sup>

∑
i,j



a ⋅b = ( ​ai ​ ⋅

∑



​bi ​ ⋅ <sup>2</sup> ti <sup>) =</sup>

∑
i



If we want to imagine three limbs, we would get something like this:


a0 ​ + b0 ​ +
(a0 ​ ⋅ <sup>b</sup> 1 ​ + a1 ​ ⋅ <sup>b</sup> 0 ​) ⋅ 2t +

(a0 ​ ⋅ <sup>b</sup> 2 ​ + a1 ​ ⋅ <sup>b</sup> 1 ​ + a2 ​ ⋅ <sup>b</sup> 0 ​) ⋅ 22t +


(a1 ​ ⋅ <sup>b</sup> 2 ​ + a2 ​ ⋅ <sup>b</sup> 1 ​) ⋅ 23t +



(a



2 ​ ⋅ <sup>b</sup> 2 ​⋅)24t



Which gives us a result scattered across 5 limbs, with the middle limb being the largest.



1 ​ − 1 limbs, if l



0 (resp. ​ l



l0 ​ + l1 ​ − 1 limbs, if l0 (resp. ​ l1) is the number of limbs of (resp. ). With​ a b

2t + o1 ​ + o2 ​ + ⌈log2 ​(n)⌉ where is the number of terms in the largest limb (thatn



l



0 ​ + l



If we generalize that, we obtain a result of l0 ​ + l1 ​ − 1 limbs, if l0 (resp. ​ l1) is the number of limbs of (resp. ). With​ a b



the middle limb being of size 2t + o1 ​ + o2 ​ + ⌈log2 ​(n)⌉ where is the number of terms in the largest limb (thatn



middle limb).



We can see that by taking the maximum values again. We have n <sup>′</sup> pairwise multiplication of limbs where limbs havea

o1 and limbs have an overflow of ​ b o2. Thus we have:​



We can see that by taking the maximum values again. We have n <sup>′</sup> pairwise multiplication of limbs where limbs havea



an overflow of o1 and limbs have an overflow of ​ b o2. Thus we have:​



(2t+o1 ​                     - 1)(2t+o2 ​                     - 1) ⋅n
= (22t+o1 ​+o2 ​                 - 2t+o1 ​                 - 2t+o2 ​ + 1) ⋅n
< (22t+o1 ​+o2 ​ ⋅ 2 <sup>⌈log</sup> 2 ​(n)⌉


“Note: Interestingly, the overflows are tracked element-wise, and not limb-wise. Not sure why I find that


interesting, maybe it wouldn't make sense to track that at the limb level because we have to care about the largest

limb to know if we need to reduce the whole element (and its limbs) or not.”


“Note: we don't care about overflow of the total value, because we never really act on the total value. The overflow

only ever impacts the operation between two limbs and that's it!”


## Elliptic curve gadgets

Several elliptic curves and their operations (including pairings for pairing-friendly curves) are implemented on top of

different circuit fields.


When a curve's base field is the same as the circuit field, then the curve is implemented "natively", meaning that its

coordinates are represented directly as field elements in the circuit field, and operations are implemented using the


default arithmetic supported by the circuit field.


On the other hand, when a curve's base field differs from the circuit field, then the emulated field types are used (see

<u>Non-native arithmetic for feldsi</u> <u>) to emulate the coordinates of a point, increasing the number of constraints in elliptic</u>


curve operations implemented on top.


[There are three curves implemented via emulated field types BLS12-381,](https://neuromancer.sk/std/bls/BLS12-381) <u>[BN254, and](https://neuromancer.sk/std/bn/bn254)</u> <u>[BW6-761.](https://eips.ethereum.org/EIPS/eip-3026)</u>


For the native curves, <u>[BLS12-377](https://eips.ethereum.org/EIPS/eip-2539)</u> is implemented natively on top of BW6-761 and <u>[BLS24-315](https://eprint.iacr.org/2021/1359.pdf)</u> is implemented natively

[on top of BW6_633.](https://eprint.iacr.org/2021/1359.pdf)


[In addition, native twisted Edward curves are defined for every circuit field. For example, Baby Jubjub](https://eips.ethereum.org/EIPS/eip-2494) for BN254.


## Multiplexer gadgets

The multiplexer libraries implement dynamic indexing in data structures. Since we're in a circuit, dynamic indexing

means that lookup algorithms are at best linear, as they have to handle every value potentially being checked out.


This makes implementing array lookups, slicing arrays, associated arrays, quite complicated and costly in practice.

This section explains how the implementations work.

### **N-to-1 multiplexers in  and**


There are two ways that multiplexers are implemented. The first way is used when the array of value is a power of 2,


allowing the use of a binary tree:


The second way is to simply create a mask: an array of bits where a single bit is set to 1 where a value must beb

retrieved. The mask is then verified in circuit to be a well-formed hot vector, i.e. that it only has a single bit set in the



v
v



correct position and surrounded by 0s). The value is finally obtained by summing the dot products of the mask andv



the values :v


v = ​bi ​ ⋅ <sup>v</sup> i ​

∑
i


From these two ways of constructing N-to-1 multiplexers, arrays and associated arrays are implemented as simple

wrappers around these constructions.

### **N-to-n multiplexers in**


The slice implementation allows a caller to provide an interval within an array, and nullify anything not in that interval.

The implementing uses mask to nullify the right side, and then the left side, of that interval, as picture below:


The mask is used so that values are copied from the input only when the matching bit within the mask is 1, and not


copied when the matching bit within the mask is 0. In pseudo-code:

```
 def(input_, mask1, mask2):
   for i in range(0, len(out)):
      # mask1 = [1, 1, 1, 1, 0, 0, 0, 0]
      #           ^
      #           end
 out[i] = input_[i] * mask1[i]

   for i in range(0, len(out)):
      # mask 2 = [0, 0, 1, 1, 1, 1, 1, 1]
      #         ^
      #        start
 out[i] = out[i] * mask2[i]

   # at this point out only contains the [start, end] range of input:
   # out = [0, 0, _, _, 0, 0, 0, 0]
   return out

```

The mask is passed as a hint, and the following function that constrains the correctness of the mask is implemented

in the gadget:

```
 def verify_mask(out, pos, start_val, end_val):
   # pos = 0 means that everything will be end_val
   if pos != 0:
      assert out[0] == start_val

   # pos = -1 means that everything will be start_val
   if pos != len(out) - 1:
      assert out[-1] == end_val

   # ensure the following:
   #
   # [start_val, start_val, end_val, end_val, end_val]
   #            ^^^^^^^
   #             pos
   for i in range(1, len(out)):
      if i != pos:
        assert out[i] = out[i-1]

```

## Range checks implementation

Range checks are gadgets that check if a value belongs to some interval v [a, b]. The lower-level APIs that are




[0, 2n) for some . Inn
v n



exposed in gnark's std library allow developers to check specifically that a value is in the range [0, 2n) for some . Inn



other words, a range check enforces that a value is bits.v n



These range checks are implemented in two ways: either by verifiably decomposing the value into an -bit array--n

bi ​2 <sup>i</sup> = v is added as a constraint in the circuit-- or by using a table lookup.



These range checks are implemented in two ways: either by verifiably decomposing the value into an -bit array--n



∑i bi ​2 <sup>i</sup> = v



where verifiably means that ∑i bi ​2 <sup>i</sup> = v is added as a constraint in the circuit-- or by using a table lookup.



To range check values with a table lookup, the idea is pretty simple: create a table of all the values between 0 and

some power of 2 (decided dynamically at compile time based on the bit sizes requested by the circuit range checks).

Then cut a value in limbs of size that power of 2 (verifiably, as explained above), and check that each limb is in thev

table (via a table lookup argument is out of scope for this document).


As the last limb might not be a perfect power of 2, its value is shifted to the left to fit the max value of the table.


For example, if we need to check that a value is 9 bits using a table that gathers elements from to v 0 24 - 1, then we

will need three limbs of 4 bits, with the last limb being 1 bit. To check the last limb, the value is shifted by 3 bits to the


left.


## Out-of-circuit Fiat-Shamir with Plonk

The computation of expensive functions in circuits are quite challenging, or even self-defeating in some cases. For

this reason, Linea designed and implemented a scheme to delegate a specific computation: deriving randomness in a


circuit. This design was introduced in the Fiat-Shamir computation of GKR statements in <u>[Recursion over Public-Coin](https://eprint.iacr.org/2022/1072)</u>

<u>[Interactive Proof Systems; Faster Hash Verification](https://eprint.iacr.org/2022/1072)</u> (BSB22), but is used in the context of non-native arithmetic in the


code we looked at.


To understand how the scheme works, first let's take a simpler scenario and solution. Imagine that at some points in

a circuit we want to compute the hash of some values,, but that the hash function is very expensive


to compute.


One way to solve that, is to just hint the result of the computation in the circuit (as the prover),


and then expose as public inputs. (And of course, make sure that the circuit wires these new public

input values to their associated witness values in the circuit.) We illustrate this in the following diagram (where the

pink rows are the new public inputs that are exposed, and is the result of the hash function):


The verifier can then verify that the digest was computed correctly before interpolating the public input vector. (Or


better, produce themselves and insert it into the public input vector to avoid forgetting to check it. This works as

plonk checks that the following constraint checks out as part of the protocol (if you imagine that other wires and

gates are not enabled on the public input rows):


L(x) −PI(x) = 0


But at this point, the witness values that take part in the hash computation are exposed in the public input, and are


thus leaked...


Can we hide these values to the verifier? Notice that for Fiat-Shamir use cases, we do not need to compute exactly the


function, but rather we need to generate random values based on the inputs. That's right, it does not matter


how we generate these random values as long as they are based on the private inputs. As such, we can relax our

requirements and we can do something like this instead: .


As the challenge is used for Fiat-Shamir, we can leave it in the public input, but now the inputs can be kept in the

witness. Although, they are kept in rows that resemble public input rows, in that the left wire is enabled and no gate is


selected.


Then, a hiding commitment of the values is produced by the prover and sent to the verifier, as we show in this

diagram:


We are almost here, there's still one more problem: we need to prevent the prover from using this new commitment to

alter random witness values. To do this, the verifier key includes one more selector vector that dictates where this

new commitment can apply:


Which ends up producing a constraint that looks like this (if again, we ignore the gates and wires not enabled in these


rows):


L(x) −PI(x) −V (x) ⋅Qcp(x) = 0



Note that the implementation we looked at was generalized to work with Fiat-Shamir instances by having n n

[Vi ​(x)] and committed selectors n [Qcpi ​(x)], as well as reserved rows of public inputs for the n n



Note that the implementation we looked at was generalized to work with Fiat-Shamir instances by having n



commitments [Vi ​(x)] and committed selectors n [Qcpi ​(x)], as well as reserved rows of public inputs for the n


digests.



On top of that, they evaluate commitments to the selectors [Qcpi ​(x)] during the linearization phase of Plonk, so as

not to care about the randomization of the committed inputs to Fiat-Shamir, although the commitment is still

randomized by randomizing entries of the Qcp vector in rows that are not activated.


## In-Circuit KZG Verification

The in-circuit KZG implementation in closely follows the one in the gnark-crypto

library.

### **Single-Point Opening Proof Verification**


For claimed value v = f(u) of polynomial f(X) at point, KZG polynomial commitment verification is implementedu

as a pairing check:


e(v⋅G1 ​ − [f(α)]G1 ​ − u⋅[H(α)]G1 ​, G2 ​)⋅e([H(α)]G1 ​, [α]G2 ​) <sup>=</sup> ? 1


The commitment of f(X) is a G1 element ​ [f(α)]G1.​


The evaluation point is u ∈ Fr — an element of the scalar field of ​ G1.​


The opening proof is just 2 values:




[H(α)]G1 — commitment of the quotient polynomial ​ H(X),
v = f(u) ∈ Fr — claimed value of ​ f(X) at evaluation point .u



- commitment of the quotient polynomial ​ H(X),



- claimed value of ​ f(X) at evaluation point .u



The verification key consists of



G2 ​, [α]G2 ​ — generator of group G2 ​ α

generation of SRS (powers of multiplied with α G1 and ​ G



​ — generator of group G2 scaled to 1 and — toxic secret (supposed to be) destroyed after the​ α



1 and ​ G



generation of SRS (powers of multiplied with α G1 and ​ G2).​



generation of SRS (powers of multiplied with α G1 and ​ G2 ​

G1 — generator of group ​ G1.​



- generator of group ​ G1.​



The above check is equivalent to checking that


e([f(u) −f(α)]G1 ​, G2 ​) = e([(u − α)⋅H(α)]G1 ​, G2 ​)


Which it should if there exists the quotient polynomial H(X), defined as


<u>f(u) −f(X)</u>
H(X) = ​
u −X




[H(α)]G1 as part of the proof, which is highly unlikely (with probability ​ 1/∣Fr ​∣
H(X).



The prover provides [H(α)]G1 as part of the proof, which is highly unlikely (with probability ​ 1/∣Fr ​∣) if the prover



doesn't know the polynomial H(X).


### **Fold Batch Opening Proof at a Single Point**



This method is used by the in-circuit Plonk verifier to fold multiple evaluation proofs at a single point .ζ


It takes:




[fi ​(α)]G1 ​,
u



a list commitments [fi ​(α)]G1 ​,



evaluation point,u



a batch opening proof which consists of:




[H(α)]G



1,​



a single quotient polynomial commitment [H(α)]G1,​



a list of values of the committed polynomials at the evaluation point vi ​ = fi ​(u).



And produces:



folded commitment [f]G1, and​

folded opening proof ([H(α)]G1 ​, v)

and is a produced folded evaluation.v



folded commitment [f]G1, and​



folded opening proof ([H(α)]G1 ​, v) — here, the quotient commitment is simply passed through from the input,



and is a produced folded evaluation.v



A random challenge is obtained by hashing all the input data, except the quotient commitment λ [H(α)]G1 ​

it is computed by the prover at a later stage and is itself dependent on .λ



A random challenge is obtained by hashing all the input data, except the quotient commitment λ [H(α)]G1 because​



it is computed by the prover at a later stage and is itself dependent on .λ



The logic from here is straightforward. Folded commitment:




[f]G1 ​ =



n−1

​

∑
i=0



​λ ⋅[fi i ​(α)]G1 ​



⋅[fi i ​(α)]G1 ​



Folded evaluation:

### **Multi-Point Batch Verification**



n−1

​

∑
i=0



⋅fi i ​(ui



v = ​λ ⋅fi i ​(ui ​)

∑



This method is used by the in-circuit Plonk verifier instead of verification steps 11-12 in the Plonk paper.


Multi-point batch verification of KZG commitments and opening proofs takes a list of triplets (for i ∈[0, n −1]), of:



polynomial commitment



evaluation point



opening proof




[fi ​(α)]G1 ​
ui ​ ∈ Fr ​
([Hi ​(α)]G1 ​, vi ​ = fi ​(ui ​))



(G



1 ​, G2 ​, [α]G2 ​).



​, G



​, [α]G



All of them are checked against a single verification key (G1 ​, G2 ​, [α]G2 ​).



The final check boils down to a pairing check:


e(v⋅G1 ​ − [f]G1 ​ − [uH]G1 ​, G2 ​)⋅e([H]G1 ​, [α]G2 ​) <sup>=</sup> ? 1


It looks similar the one for a single KZG proof verification. We will see in a second, how its components are obtained.


A random value is produced by hashing all the input data. Then it's used to produce folded values for the finalλ

pairing check.


Folded quotients:




[H]G1 ​ =


Folded products of evaluation points and quotients:



n−1

∑
i=0



​λ ⋅[Hi i ​(α)]G1 ​




[uH]G1 ​ =



n−1

​

∑
i=0



​λ ⋅ui i ​⋅[Hi ​(α)]G1 ​



⋅ui i ​⋅[Hi ​(α)]G1 ​



Folded evaluations:


Folded commitments:



n−1

∑
i=0



i



i ​(ui



v = ​λ ⋅fi i ​(ui ​)

∑



i ​(α)]G1 ​




[f]G1 ​ =



n−1

∑
i=0



​λ ⋅[fi i ​(α)]G1 ​



i


## Findings

Below are listed the findings found during the engagement. High severity findings can be seen as so-called "priority


0" issues that need fixing (potentially urgently). Medium severity findings are most often serious findings that have


less impact (or are harder to exploit) than high-severity findings. Low severity findings are most often exploitable in


contrived scenarios, if at all, but still warrant reflection. Findings marked as informational are general comments that


did not fit any of the other criteria.


**ID** **COMPONENT** **NAME** **RISK**



00 std/multicommit/nativecommit.go



<u>MultiCommitter Scheme</u>
<u>May Converge To Using</u>
<u>Constant Challenge 1</u>
<u>After Many Calls</u>



High



<u>Partition Function Is Not</u>
01 std/math/bitslice/partition.go High
<u>Sound</u>



02 std/algebra/native



<u>GLV Decomposition In</u>
<u>Scalar Multiplication In</u>
<u>Native Field Is Not</u>
<u>Sound</u>



High



<u>Conversion Of Uint Type</u>
03 std/math/uints High
<u>Is Not Sound</u>



04 std/math/emulated


05 std/math/emulated/field_assert.go



<u>Non-Cryptographic</u>
<u>Hash Function Could</u>
<u>Lead To</u>
<u>Underconstrained</u>
<u>Foreign Elements</u>


<u>Incorrect Condition May</u>
<u>Lead To Overflow Native</u>
<u>Field In IsZero Function</u>



Medium


Medium


**ID** **COMPONENT** **NAME** **RISK**



06 std/hash/mimc


07 std/math/emulated/custommod.go


08 std/math/emulated



<u>MiMC Implementation</u>
<u>Is Vulnerable To Length-</u>
<u>Extension Attacks</u>


<u>Missing Constraints</u>
<u>May Lead To Underflow</u>
<u>In modSub Function</u>


<u>Reduce Function Is</u>
<u>Misleading And Could</u>
<u>Lead To Soundness and</u>
<u>Completeness Issues</u>



Medium


Medium


Medium



<u>Missing Constraints In</u>
09 std/math/bits/naf.go Medium
<u>ToNAF Function</u>



0a std/recursion/wrapped_hash.go



<u>wrapped_hash Is Not</u>
<u>Collision Resistant With</u>
<u>Input Of Different</u>
<u>Length</u>



Low



<u>Field API Is A Leaky</u>
0b std/math/emulated Informational
<u>Abstraction</u>


### **# 00 - MultiCommitter Scheme May Converge To Using Constant Challenge 1** **After Many Calls**

std/multicommit/nativecommit.go


High


**Description** . collects variables from multiple functions and commits them with underlying



c
c ←c <sup>2</sup> .



to get the initial commitment . Then it derives the commitment for all the functions by continuouslyc



squaring: c ←c <sup>2</sup> .


```
 func (mct *multicommitter) commitAndCall(api frontend.API) error {
   ...
 cmt, err := commiter.Commit(mct.vars...)
   ...
   for i := 1; i < len(mct.cbs); i++ {
      // cmt <-- cmt * cmt
 cmt = api.Mul(cmt, cmt)
      if err := mct.cbs[i](api, cmt); err != nil {
        return fmt.Errorf("callback %d: %w", i, err)
 }
 }
   return nil
 }

```

The way it derives the commitement is not binding. This will make the fiat-shamir transformation not sound.


One observation is that: in prime field Fp, for some the following sequence will converge to :​ c 1


c, c2, c4, c8, …, c2 <sup>i</sup>, c2 <sup>i+1</sup>, …


2 <sup>i</sup> 2 <sup>i+1</sup>

This is because if c ≡ 1 mod p then c ≡ 1 mod p.



c Fp that makes the sequence converge to, the attacker can easily find two​ 1
1



This means if there are many in c Fp that makes the sequence converge to, the attacker can easily find two​ 1



different inputs both committed to . This will make 1 lose binding.



2 4 8 2 <sup>i</sup> 2 <sup>i+1</sup>
p how many will eventually converge to in the sequence: ​ c 1 c, c, c, c, …, c, c, …



F



Now let's see in Fp how many will eventually converge to in the sequence: ​ c 1



Denote as the generator in g Fp. Then ​ gp−1 ≡ 1 mod p. Then c = g <sup>k</sup> for some . We have:k


c2 <sup>n</sup> = (gk)2 <sup>n</sup> = g <sup>k⋅2n</sup>



Suppose the sequence converge to at :1 n


c2 <sup>n</sup> ≡ gk⋅2 <sup>n</sup> ≡ 1 mod p


This means p −1 divides k ⋅2 <sup>n</sup> :


(p −1) ∣k ⋅2 <sup>n</sup>



Factorize p −1 as a ⋅2 <sup>m</sup>, with m being the largest possible value. If a ∣k, then a ⋅2m ∣ k ⋅2 <sup>n</sup> for m ≤n

k⋅2 <sup>n</sup>
(p −1) ∣k ⋅2 <sup>n</sup> and g ≡ 1 mod p. This means the sequence converges to if and only if 1 a ∣k.

Consequently, if a ∣k, the sequence converges to in at most 1 m steps.



Factorize p −1 as a ⋅2 <sup>m</sup>, with m being the largest possible value. If a ∣k, then a ⋅2m ∣ k ⋅2 <sup>n</sup> for m ≤n, implying



k⋅2 <sup>n</sup>

that (p −1) ∣k ⋅2 <sup>n</sup> and g ≡ 1 mod p. This means the sequence converges to if and only if 1 a ∣k.



Consequently, if a ∣k, the sequence converges to in at most 1 m steps.



Fp, there are approximately ​ p/a elements divisible by . If one randomly chooses an element in a Fp ​

that the element is divisible by (i.e., the sequence converges to ) is a 1 1/a.



In Fp, there are approximately ​ p/a elements divisible by . If one randomly chooses an element in a Fp, the probability​



that the element is divisible by (i.e., the sequence converges to ) is a 1 1/a.



[For some prime fields, 1/a is non-negligible. For instance, gnark supports the Stark Curve, where p = 2251](https://docs.starkware.co/starkex/crypto/stark-curve.html) + 17 ⋅

2192 + 1. Consequently, p −1 = 2192 ⋅ (259 + 17), which means a = 259 + 17 and m = 192. Suppose the circuit

makes 192 calls to the . Then, an attacker could find two different inputs, both committed to in1

the 192nd call, in O(259 + 17) attempts.



[For some prime fields, 1/a is non-negligible. For instance, gnark supports the Stark Curve, where](https://docs.starkware.co/starkex/crypto/stark-curve.html)



. Consequently, p −1 = 2192 ⋅ (259 + 17), which means a = 259 + 17 and m = 192. Suppose the circuit



makes 192 calls to the . Then, an attacker could find two different inputs, both committed to in1



the 192nd call, in O(259 + 17) attempts.



This indicates that in some prime fields, the is not binding.


**Recommendation** : Avoid using a squaring sequence. Consider using c <sup>i</sup> to derive the sequence.


**Client Response** [. https://github.com/Consensys/gnark/pull/1212](https://github.com/Consensys/gnark/pull/1212)


### **# 01 - Partition Function Is Not Sound**

std/math/bitslice/partition.go


High


**Description** . The function partitions a value into two parts (a lower part and an upper part) at a


specific bit offset. In order to be sound, the following should hold:



v = lower + 2split × upper.
lower < 2 <sup>split</sup> .



1. v = lower + 2split × upper.



2. lower < 2 <sup>split</sup> .



3. upper < 2 <sup>split′</sup>, where split′ = nbScalar −split.



Unfortunately, in the implementation the upper part is incorrectly constrained to be upper < 2 <sup>nbScalar</sup> . Then any



lower and upper pairs that satisfy the first two constraints will pass the check. Thus, the implementation is not sound.

```
 func Partition(api frontend.API, v frontend.Variable, split uint, opts ...Option) (lower, upper
 frontend.Variable) {
   ...
 upperBound := api.Compiler().FieldBitLen()
   if opt.digits > 0 {
 upperBound = opt.digits
 }
   // incorrect constraint here
 rh.Check(upper, upperBound)
 rh.Check(lower, int(split))

 m := big.NewInt(1)
 m.Lsh(m, split)
 composed := api.Add(lower, api.Mul(upper, m))
 api.AssertIsEqual(composed, v)
   return
 }

```

Besides, the function supports input to constrain the bit number of . If nbDigits is not specified

( ), there can be two ways to split the value. For example, to split, we1



), there can be two ways to split the value. For example, to split, we1

lower + 2split × upper equals to or 1 p + 1, where p is the field modulus. If nbDigits is specified and



can make lower + 2split × upper equals to or 1 p + 1, where p is the field modulus. If nbDigits is specified and



holds, there will be multiple ways to split the value.


**Recommendation** . Constrain the upper part to be of the correct size:

```
 rh.Check(upper, upperBound - int(split))

```

In addition, add an assertion in the function to ensure that


```
 nbDigits < api.Compiler().FieldBitLen()

```

**Client Response** [. https://github.com/Consensys/gnark/pull/1165](https://github.com/Consensys/gnark/pull/1165)


### **# 02 - GLV Decomposition In Scalar Multiplication In Native Field Is Not Sound**

std/algebra/native


High


**Description** . gnark uses GLV decomposition to speedup scalar multiplication in native field. To compute,


one key step is to decompose into two smaller parts and such that, where

is fixed value and is the scalar field. To do that, gnark uses a hint and obtains and, it then check if

the equation holds:

```
   // s1 + λ * s2 == s mod r
 api.AssertIsEqual(
 api.Add(s1, api.Mul(s2, cc.lambda)),
 api.Add(s, api.Mul(cc.fr, m)),
 )

```

This check is intended to ensure there exists such that . However, this check is

performed in the native field and may incur overflow. It's actually checking that there exists and such that


. As and can be arbitrary values, there can be

multiple ways to decompose . The decomposition check is not sound.


**Recommendation** . The decomposition check should be done in the scalar field instead of the base field (i.e. native


field). Consider performing the check using an emulated field types.


**Client Response** [. https://github.com/Consensys/gnark/pull/1167](https://github.com/Consensys/gnark/pull/1167)


### **# 03 - Conversion Of Uint Type Is Not Sound**

std/math/uints


High


**Description** . Gnark's standard library defines some gadgets to emulate uint32 and uint64 types.


An important aspect of these interfaces is to ensure that the conversion from native circuit field elements and the uint

types is sound. This is done through the and functions. Here is the function that is

written generically for both the uint32 and uint64 types:

```
 func (bf *BinaryField[T]) ByteValueOf(a frontend.Variable) U8 {
 bf.rchecker.Check(a, 8)
   return U8{Val: a, internal: true}
 }

 func (bf *BinaryField[T]) ValueOf(a frontend.Variable) T {
   var r T
 bts, err := bf.api.Compiler().NewHint(toBytes, len(r), len(r), a)
   if err != nil {
      panic(err)
 }
   // TODO: add constraint which ensures that map back to
   for i := range bts {
 r[i] = bf.ByteValueOf(bts[i])
 }
   return r
 }

```

The problem with this code is that the hinted bytestring is not checked to be a correct representation of the original


value. As such, it can be arbitrarily set to any value by the prover, leading to a soundness issue.


**Recommendation** . As with the function, recompose the bytestring into a value and assert that it is equal to

the original one. For example:

```
 for i := range bts {
 r[i] = bf.ByteValueOf(bts[i])
 }
 +  expectedValue := bf.ToValue(r)
 +  bf.api.AssertIsEqual(a, expectedValue)

```

In addition, document that overflows are forbidden, as the current implementation does not allow for overflows.


**Client Response** [. https://github.com/Consensys/gnark/pull/1139](https://github.com/Consensys/gnark/pull/1139)


### **# 04 - Non-Cryptographic Hash Function Could Lead To Underconstrained Foreign** **Elements**

std/math/emulated


Medium


**Description** . The is used in several places in the circuit to constrain that the limbs of


foreign field elements are correctly formed (i.e. that they are of the correct bitlength).


The function relies on a hash function to mark if a linear combination has been seen and constrained

before:

```
 func (f *Field[T]) enforceWidthConditional(a *Element[T]) (didConstrain bool) {
   // TRUNCATED...
   for i := range a.Limbs {
      // TRUNCATED...
      if vv, ok := a.Limbs[i].(interface{ HashCode() uint64 }); ok {
        // okay, this is a canonical variable and it has a hashcode. We use
        // it to see if the limb is already constrained.
 h := vv.HashCode()
        if _, ok := f.constrainedLimbs[h]; !ok {
          // we found a limb which hasn't yet been constrained. This means
          // that we should enforce width for the whole element. But we
          // still iterate over all limbs just to mark them in the table.
 didConstrain = true
 f.constrainedLimbs[h] = struct{}{}
 }
 } else {
        // we have no way of knowing if the limb has been constrained. To be
        // on the safe side constrain the whole element again.
 didConstrain = true
 }
 }
   if didConstrain {
 f.enforceWidth(a, true)
 }
   return
 }

```

This hash function is unfortunately not cryptographically secure, as the following code shows:

```
 // -- gnark/frontend/internal/expr/linear_expression.go - func (l LinearExpression) HashCode() uint64 {
 h := uint64(17)

```

```
   for _, val := range l {
 h = h*23 + val.HashCode() // TODO @gbotrel revisit
 }
   return h
 }

 // -- gnark/frontend/internal/expr/term.go - func (t Term) HashCode() uint64 {
   return t.Coeff[0]*29 + uint64(t.VID<<12)
 }

```

As such, it might be possible for a malicious circuit developer to create a circuit in which two different circuit variables

collide and produce the same digest, leading to only one of them being properly constrained.


Note that other parts of the gnark library use the function, for example, and

.


**Recommendation** . We recommend using a cryptographically secure hash function that would have both collision

resistance and pre-image resistance, in order to ensure that circuit builders cannot produce stealthily

underconstrained circuits.


**Client Response** [. https://github.com/Consensys/gnark/pull/1197](https://github.com/Consensys/gnark/pull/1197)


### **# 05 - Incorrect Condition May Lead To Overflow Native Field In IsZero Function**

std/math/emulated/field_assert.go


Medium


**Description** . returns a boolean indicating if all the limbs of the element are exactly zero. The safe (slow)


way is to check if each of the limbs is zero one-by-one. The fast way is to check if the sum of all the limbs is zero,

provided it won't cause an overflow in the native field. However, the condition of judging if it will cause overflow is

flipped.

```
 // IsZero returns a boolean indicating if the element is strictly zero.
 func (f *Field[T]) IsZero(a *Element[T]) frontend.Variable {
   ...
   // every addition adds a bit to the overflow
 totalOverflow := len(ca.Limbs) - 1
   // the condition here is incorrect.
   if totalOverflow < int(f.maxOverflow()) {
      // safe way: check if each limb is zero, one by one.
 res := f.api.IsZero(ca.Limbs[0])
      for i := 1; i < len(ca.Limbs); i++ {
 res = f.api.Mul(res, f.api.IsZero(ca.Limbs[i]))
 }
      return res
 }
   // fast way: check if the sum of all the limbs is zero.
 limbSum := ca.Limbs[0]
   for i := 1; i < len(ca.Limbs); i++ {
 limbSum = f.api.Add(limbSum, ca.Limbs[i])
 }
   return f.api.IsZero(limbSum)
 }

```

Here, if is true, it means the sum will cause an overflow and it should

use the safe way. However, The code indirectly routes it to the fast way, which may lead to overflow. A malicious


prover can prove non-zero element to be zero utilizing the overflow.


In current gnark's parameter setting, is always true. This means it will


always route to the safe way. Therefore it only leads to downgraded efficiency. However, it can be problematic for the

downstream users if they have different parameter settings.


**Recommendation** . Change it to the right condition. For example:

```
 func (f *Field[T]) IsZero(a *Element[T]) frontend.Variable {
   ...

```

```
   if totalOverflow > int(f.maxOverflow())
   ...
 }

```

**Client Response** [. https://github.com/Consensys/gnark/pull/1145](https://github.com/Consensys/gnark/pull/1145)


### **# 06 - MiMC Implementation Is Vulnerable To Length-Extension Attacks**

std/hash/mimc


Medium


**Description** [. Gnark's standard library implements the MiMC hash function](https://eprint.iacr.org/2016/492) using the <u>[Miyaguchi–Preneel](https://en.wikipedia.org/wiki/One-way_compression_function)</u> construction.


The Miyaguchi–Preneel construction is a known way to turn a block cipher into a compression function, which can

then be used to build a hash function.


Such an instantiation is well-studied and known to be secure against most attacks, except <u>[length-extension attacks.](https://en.wikipedia.org/wiki/Length_extension_attack)</u>


Length-extension attacks occur when a secret is used in the hash function to produce a keyed hash, for example, if

one produces a digest as where is a concatenation, someone else could pick


up where the hashing was left off and produce a new digest

without knowing the secret. Fundamentally, this is because the digest produced by the algorithm is the internal state

of the hash function, which can be reused without issue to continue hashing.


As such, one could imagine an innocent developer producing a circuit where and the digest are made public

(through public inputs, for example) and then used in another protocol and circuit to produce a different keyed-hash

on some related data (as explained above). For example:

```
 type Circuit1 struct {
 Key frontend.Variable `gnark:",secret"`
 Data [1]frontend.Variable `gnark:",public"`
 Expected frontend.Variable `gnark:",public"`
 }

 type Circuit2 struct {
 Key frontend.Variable `gnark:",secret"`
 Data [2]frontend.Variable `gnark:",public"`
 Expected frontend.Variable `gnark:",public"`
 }

 func (c *CircuitN) Define(api frontend.API) error {
 h, err := mimc.New(api)
   if err != nil { return err }
 h.Write(c.Key)
 h.Write(c.Data[:]...)
 res := h.Sum()
 api.AssertIsEqual(res, c.Expected)
 }

```

In addition, the <u>[MiMC website's FAQ](https://mimc.iaik.tugraz.at/pages/faq.php)</u> also states:


“In our original paper we propose to instantiate a hash function via plugging the MiMC permutation into a Sponge

construction. The reason back then was security analysis. A mode like Miyaguchi-Preneel makes it harder, and in


2016 we did not feel confident in proposing this. In the meanwhile we did more security analysis, improving our

understanding and confidence, but our recommendation remains unchanged.”


Note that we could not find usages of this API being used with secret data, but the API itself remains exposed to end

users and does not forbid the caller to use it with secret data.


**Recommendation** . Document the API to make it clear that it should not be used with secret data.


**Client Response** [. https://github.com/Consensys/gnark/pull/1198](https://github.com/Consensys/gnark/pull/1198)


### **# 07 - Missing Constraints May Lead To Underflow In modSub Function**

std/math/emulated/custommod.go


Medium


**Description** . function performs sub operation on emulated over given modulus . To calculate


, gnark uses a padding to avoid any possible underflow and overflow in the native field. Then it

calculates for all and recomposes the result.


The should satisfies:


1. correctness: .

2. avoid underflow: for all i.


3. avoid overflow for all i.


Unfortunately, is given by a hint function and misses a constraint to enforce condition 2. A malicious prover

may provide a that satisfies 1 and 3, but causes underflow when calculating . In this


way the function will return incorrect results.

```
 func (f *Field[T]) computeSubPaddingHint(overflow uint, nbLimbs uint, modulus *Element[T])
 *Element[T] {
   var fp T
 inputs := []frontend.Variable{fp.NbLimbs(), fp.BitsPerLimb(), overflow, nbLimbs}
 inputs = append(inputs, modulus.Limbs...)
 res, err := f.api.NewHint(subPaddingHint, int(nbLimbs), inputs...)
   if err != nil {
      panic(fmt.Sprintf("sub padding hint: %v", err))
 }
   for i := range res {
      // enforce condition 3
 f.checker.Check(res[i], int(fp.BitsPerLimb()+overflow+1))
 }
 padding := f.newInternalElement(res, fp.BitsPerLimb()+overflow+1)
   // enforce condition 1
 f.checkZero(padding, modulus)
   return padding
 }

```

Another issue is incorrect setting. The of should be instead of

. In the function, is calculated as


. This will be an issue if .


**Recommendation** . Add constraint to enforce for all i. Correctly enforce the overflow setting.


**Client Response** [. https://github.com/Consensys/gnark/pull/1200](https://github.com/Consensys/gnark/pull/1200)


### **# 08 - Reduce Function Is Misleading And Could Lead To Soundness and** **Completeness Issues**

std/math/emulated


Medium


**Description** . Non-native field elements are represented as variables in gnark circuits. Such variables can


be provided by the prover and are checked to have limbs of the correct bitlength (as explained in the introduction of

this report). Let's call this bitlength .n


There are two kinds of overflows that can happen with these values:



1. bit overflows: when the limbs comprising the variable now need to track larger bitstrings (e.g. n + 1-bit



limbs) because an overflow might have happened. This also means that the value being tracked might potentially


be larger than the modulus.

2. modulus overflow with no bit overflow: the value is larger than the modulus, but its limbs did not have bit

overflows. This is the kind of overflow that we are interested in.


“Note that variables that are known to have no bit overflows are marked as .”


A function is provided which only performs a modular reduction if it detects no bit overflow. This means

that it is possible that the function returns a value larger than the modulus in the case of modulus overflow with no bit

overflow. For example, it could return f + 1 with the foreign modulus.f


This behavior implies that the codebase makes the following general assumptions:


1. Either functions don't care about modulus overflow with no bit overflow, as they can deal with it. This is the case

of many of the non-native arithmetic operations like and .

2. Or functions care, and they will call the function to prevent malicious provers from using


values that are larger than the modulus.


Both of these assumptions are not necessarily true.


The first assumption doesn't hold for the and functions. For example, and

will return different bits. Looking at first, we can see that the comment below is misleading

because the function won't reduce a modulus overflow with no bit overflow (and thus won't generate a


canonical representation of Element as a bitstring).

```
 // ToBits returns the bit representation of the Element in little-endian (LSB
 // first) order. The returned bits are constrained to be 0-1. The number of
 // returned bits is nbLimbs*nbBits+overflow. To obtain the bits of the canonical
 // representation of Element, reduce Element first and take less significant

```

```
 // bits corresponding to the bitwidth of the emulated modulus.
 func (f *Field[T]) ToBits(a *Element[T]) []frontend.Variable {
 f.enforceWidthConditional(a)
   ...

```

The function uses to generate the bits and perform exponentiation by squaring. As may

generate different bits, will generate incorrect results.

```
 // Exp computes base^exp modulo the field order. The returned Element has default
 // number of limbs and zero overflow.
 func (f *Field[T]) Exp(base, exp *Element[T]) *Element[T] {
 expBts := f.ToBits(exp)
 n := len(expBts)
 res := f.Select(expBts[0], base, f.One())
 base = f.Mul(base, base)
   for i := 1; i < n-1; i++ {
 res = f.Select(expBts[i], f.Mul(base, res), res)
 base = f.Mul(base, base)
 }
 res = f.Select(expBts[n-1], f.Mul(base, res), res)
   return res
 }

```

Take the below case as an example. A malicious prover can choose to be either or .


Then further choose the result of :

```
 l := f.ModMul(b, c)
 res := f.ModExp(a, l)

```

Going back to our two cases, the second case (calling to enforce a smaller-than-modulus value)

can be seen, for example, in the start of the implementation of the function:

```
 // AssertIsInRange ensures that a is less than the emulated modulus. When we
 // call [Reduce] then we only ensure that the result is width-constrained, but
 // not actually less than the modulus. This means that the actual value may be
 // either x or x + p. For arithmetic it is sufficient, but for binary comparison
 // it is not. For binary comparison the values have both to be below the
 // modulus.
 func (f *Field[T]) AssertIsInRange(a *Element[T]) {
   // we omit conditional width assertion as is done in ToBits down the calling stack
 f.AssertIsLessOrEqual(a, f.modulusPrev())
 }

 // IsZero returns a boolean indicating if the element is strictly zero. The
 // method internally reduces the element and asserts that the value is less than
 // the modulus.
 func (f *Field[T]) IsZero(a *Element[T]) frontend.Variable {

```

```
 ca := f.Reduce(a)
 f.AssertIsInRange(ca)

```

The issue with this pattern is that it assumes that no illegitimate value (one that would be larger than the


modulus but with no bit overflow) can be produced at runtime, besides a direct hint from the prover (which in this

case would not matter, as they would be shooting themselves in the foot).


While this might be true, it is not necessarily obviously true. We can expect that all field operations will increase the

overflow of the element variable, which will in turn trigger the function and perform a modular reduction in

legitimate cases (before the call to ), but further code changes might introduce edge cases


where this is not true anymore, potentially leading to completeness issues.


**Recommendation** . Change the name of the function to avoid confusing developers making use of the


function. Keep track of variables that might not be "fully reduced", in the sense that they might be larger

than the modulus, and enforce a modular reduction if this is the case in functions like and .


Furthermore, consider taking a slightly different approach and always enforcing that values are less than


the modulus if they have no bit overflow. See <u>Field API Is A Leaky Abstraction</u> for a related issue.


**Client Response** [. https://github.com/Consensys/gnark/issues/1147](https://github.com/Consensys/gnark/issues/1147)


### **# 09 - Missing Constraints In ToNAF Function**

std/math/bits/naf.go


Medium


**Description** . returns the <u>[NAF decomposition](https://en.wikipedia.org/wiki/Non-adjacent_form)</u> of given input. The non-adjacent form (NAF) of a number is a


unique signed-digit representation, in which non-zero values cannot be adjacent.


gnark uses a hint and obtains the NAF decomposition . Then it performs checks to ensure the sum of the

equals to the input value and each of the is, or .

```
 // ToNAF returns the NAF decomposition of given input.
 // The non-adjacent form (NAF) of a number is a unique signed-digit representation,
 // in which non-zero values cannot be adjacent. For example, NAF(13) = [1, 0, -1, 0, 1].
 func ToNAF(api frontend.API, v frontend.Variable, opts ...BaseConversionOption)
 []frontend.Variable {
   ...
 c := big.NewInt(1)

 bits, err := api.Compiler().NewHint(nNaf, cfg.NbDigits, v)
   if err != nil {
      panic(err)
 }

   var Σbi frontend.Variable
 Σbi = 0
   for i := 0; i < cfg.NbDigits; i++ {
 Σbi = api.Add(Σbi, api.Mul(bits[i], c))
 c.Lsh(c, 1)
      if !cfg.UnconstrainedOutputs {
        // b * (1 - b) * (1 + b) == 0
        // TODO this adds 3 constraint, not 2. Need api.Compiler().AddConstraint(...)
 b := bits[i]
 y := api.Mul(api.Sub(1, b), api.Add(1, b))
 api.AssertIsEqual(api.Mul(b, y), 0)
 }
 }

   // record the constraint Σ (2**i * b[i]) == v
 api.AssertIsEqual(Σbi, v)

   return bits
 }

```

Unfortunately, the function doesn't enforce "non-zero values cannot be adjacent" in the circuit. Thus a malicious

prover can generate a representation with adjacent non-zero values, which may poison the subsequent computation.


**Recommendation** . Add constraints to enforce "non-zero values cannot be adjacent" in the circuit.


**Client Response** [. https://github.com/Consensys/gnark/pull/1164](https://github.com/Consensys/gnark/pull/1164)


### **# 0a - wrapped_hash Is Not Collision Resistant With Input Of Different Length**

std/recursion/wrapped_hash.go


Low


**Description** . Gnark uses wrapped_hash to wrap MiMC function for computing the challenges inside the circuit. The


inputs are bits (or native field elements) and outputs are elements in the emulated field.


wrapped_hash batches the input bits and only writes a whole batch at a time to the underlying hash function. For the

last batch, it will fill with zeros if the input bits don't fill up the batch. This means that wrapped_hash won't distinguish


whether the trailing bits are input bits or just padding. Then, it's easy to construct two preimages of different lengths

that produce the same hash:

```
 func TestCollision(t *testing.T) {
 h, err := recursion.NewShort(ecc.BLS12_377.ScalarField(), ecc.BN254.ScalarField())
   if err != nil {
      panic(err)
 }

 h.Write([]byte{0x00})
 hash := h.Sum(nil)
 fmt.Printf("%x\n", hash) // 34373b65f439c874734ff51ea349327c140cde2e47a933146e6f9f2ad8eb17
 h.Reset()

 h.Write([]byte{0x00})
 h.Write([]byte{0x00})
 fmt.Printf("%x\n", h.Sum(nil)) //
 34373b65f439c874734ff51ea349327c140cde2e47a933146e6f9f2ad8eb17
 }

```

Currently, this is not an issue because wrapped_hash is created to generate challenges that have a fixed input length.

However, it may introduce vulnerabilities when downstream users use it.


**Recommendation** . Add warnings in the doc to avoid misuse.


**Client Response** [. https://github.com/Consensys/gnark/pull/1198](https://github.com/Consensys/gnark/pull/1198)


### **# 0b - Field API Is A Leaky Abstraction**

std/math/emulated


Informational


**Description** . Foreign field elements are represented as variable types in circuits.


variables have an internal field called which is set only if created through

or through the foreign field methods defined in the package. This field indicates

that the limbs of the variable were constrained to be of the correct bitlength.


This type can be introduced through hints, or through private inputs to the circuit if included in the circuit

struct. For example:

```
 type someCircuit struct {
   SomeVariable Element[Secp256k1Fp]
 }

```

When passed as private inputs, variables do not have their limbs constrained and as such do not have their


field set to .


For this reason, it is therefore the responsibility of functions making use of it to remember to call

to make sure that the field element gets properly constrained (i.e. number of limbs is


correct and each limb is of the correct bitlength). For example, the,,,,

,,,,,, all call the

function.


“Note: it still does not mean that the value is less than the modulus, as we discuss in Reduce Function Is


<u>Misleading And Could Lead To Soundness and Completeness Issues.”</u>


This is a dangerous pattern that could lead to soundness issues if functions of the standard library, or user-written

functions to extend the standard library, forget to call on an variable.


**Recommendation** . We recommend ensuring that no variable can be created without its limb being properly


constrained. This could be done in the compiler function in the logic that walks

through the circuit's public and private inputs.


**Client Response** . Won't fix ("We have considered another approach, but the current approach allows us to decouple

non-native arithmetic from the circuit frontend design, keeping it relatively lightweight.")


