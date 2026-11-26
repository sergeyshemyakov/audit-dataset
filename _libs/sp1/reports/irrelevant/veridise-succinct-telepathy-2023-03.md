### **Auditing Report**

**Hardening Blockchain Security with Formal Methods**

#### **FOR**

### Succinct Labs Telepathy

#### Veridise Inc. March 11, 2023


- **Prepared For:**


Succinct Labs
```
https://succinct.xyz/

```

- **Prepared By:**


Kostas Ferles
Shankara Pailoor
Alp Bassa
Stefanos Chaliasos
Hanzhi Liu


- **Contact Us:** `contact@veridise.com`


- **Version History:**


January 19, 2023 V1
March 11, 2023 V2


**© 2022 Veridise Inc. All Rights Reserved.**


## **Contents**

**Contents** **iii**


**1** **Executive Summary** **1**


**2** **Project Dashboard** **3**


**3** **Audit Goals and Scope** **5**
3.1 Audit Goals . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
3.2 Audit Methodology & Scope . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
3.3 Classification of Vulnerabilities . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6


**4** **Vulnerability Report** **7**
4.1 Detailed Description of Bugs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8
4.1.1 V-SUC-VUL-001: ArrayXOR is under constrained . . . . . . . . . . . . . 8
4.1.2 V-SUC-VUL-002: Template CoreVerifyPubkeyG1 does not perform input
validation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9
4.1.3 V-SUC-VUL-003: Zero Padding for Sha256 in ExpandMessageXMD is
vulnerable to an overflow . . . . . . . . . . . . . . . . . . . . . . . . . . . 10
4.1.4 V-SUC-VUL-004: Sync committee can be rotated successfully with random
public keys . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12
4.1.5 V-SUC-VUL-005: Template LongToShortNoEndCarry is incomplete for
some instantiations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14
4.1.6 V-SUC-VUL-006: ModSumFour is Incorrect . . . . . . . . . . . . . . . . 16
4.1.7 V-SUC-VUL-007: Template G1AddMany assumes that no intermediate
sum is equal to the point at infinity. . . . . . . . . . . . . . . . . . . . . . 17
4.1.8 V-SUC-VUL-008: VerifySyncCommittee should make sure that not all the
aggregation bits are 0 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18
4.1.9 V-SUC-VUL-009: Templates Split and SplitThree have non-deterministic
instantiations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19
4.1.10 V-SUC-VUL-010: Implicit assumption in BigMult . . . . . . . . . . . . . 20
4.1.11 V-SUC-VUL-011: BigMod does not work for all instantiations . . . . . . . 21
4.1.12 V-SUC-VUL-012: BigMod2 does not work for all instantiations . . . . . . 22
4.1.13 V-SUC-VUL-013: BigModInv does not work for all instantiations . . . . 23
4.1.14 V-SUC-VUL-014: Implicit Assumption in BigModInv . . . . . . . . . . . 24
4.1.15 V-SUC-VUL-015: Constant 512 should be replaced with SYNC_COMMITTEE_SIZE . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25
4.1.16 V-SUC-VUL-016: Fp2Invert does not work for all valid instantiations . . 26
4.1.17 V-SUC-VUL-017: SignedFp2Divide does not work for all valid instantiations 27
4.1.18 V-SUC-VUL-018: Constant 32 should be replaced with B_IN_BYTES in
ExpandMessageXMD . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28
4.1.19 V-SUC-VUL-019: PrimeReduce does not work for all valid instantiations 29
4.1.20 V-SUC-VUL-020: SSZPhase0SyncCommittee should use template parameters . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30
4.1.21 V-SUC-VUL-021: SSZLayer assumes numBytes 64 . . . . . . . . . . . . . 32


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


4.1.22 V-SUC-VUL-022: SSZRestoreMerkelRoot signal value is unused . . . . . 33
4.1.23 V-SUC-VUL-023: EllipticCurveAddUnequal doesn’t work for all instantiations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34
4.1.24 V-SUC-VUL-024: Fp12Invert doesn’t work for all instantiations . . . . . 35
4.1.25 V-SUC-VUL-025: SignedCheckCarryModToZero doesn’t work for all
instantiations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36
4.1.26 V-SUC-VUL-026: long_add4 doesn’t work for all invocations . . . . . . . 37
4.1.27 V-SUC-VUL-027: long_add_unequal doesn’t work for all invocations . . 38
4.1.28 V-SUC-VUL-028: SignedFpCarryModP doesn’t work for all instantiations 39
4.1.29 V-SUC-VUL-029: Assumptions in long_add_unequal should be asserted
explicitly . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40
4.1.30 V-SUC-VUL-030: Intermediate Signal add.out is under constrained in
BigSubModP . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41
4.1.31 V-SUC-VUL-031: HashToField is under constrained . . . . . . . . . . . . 42
4.1.32 V-SUC-VUL-032: Make all depth constants the floorlog2 of their index
constants . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43
4.1.33 V-SUC-VUL-033: Parameter N is unused in template PoseidonG1Array . 44
4.1.34 V-SUC-VUL-034: Input signal aggregatePubkeyBigInt can be dropped
from template Rotate without comprimising security . . . . . . . . . . . 45
4.1.35 V-SUC-VUL-035: Duplicate Code Snippet . . . . . . . . . . . . . . . . . 46
4.1.36 V-SUC-VUL-036: Gratuitous constraints in SerializeLightClientStepInputs 47


# **Executive Summary 1**

From October 25 to December 10, Succinct Labs engaged Veridise to review the security
of the circom circuits used in the implementation of Telepathy, the first decentralized and
permissionless interoperability layer for Ethereum. The review covered all circuits implemented
[by Succinct Labs engineers as well as circuits from the circom-pairing library, which was heavily](https://github.com/yi-sun/circom-pairing)
utilized within Telepathy. Veridise conducted the assessment over 25 person-weeks, with 5
engineers reviewing code over 5 weeks on commit `f61894e` . The auditing strategy involved a
tool-assisted analysis of the source code performed by Veridise engineers as well as extensive
manual auditing.


**Code** **assessment.** Succinct Labs’ Telepathy project is a decentralized and permissionless
interoperability layer for Ethereum. Specifically, Telepathy allows one blockchain to verify the
validity of accepted blocks in another blockchain in a decentralized manner. At its current
state, Telepathy is designed for blockchains whose consesus protocol is based on Proof of
Stake (PoS). The main challenge in designing such a layer is verifying the validity of blocks
accepted in a different chain. To do that for a PoS blockchain, one would need the ability to verify
cryptographic signatures in an efficient way. To tackle this challenge, Succinct Labs has employed
Zero-Knowledge circuits, which significantly reduce the amount of computation performed
on chain. Finally, it is worth mentioning that Succinct Labs has already used Telepathy to
implement a bridge between several chains.


Succinct Labs provided the source code for the Telepathy circuits for review. Additionally, we
were also pointed to the version of the circom-pairing library used by Telepathy, since it was
also in scope of this audit. Both projects were accompanied by adequate documentation and
extensive test suites. The intended behavior for the circuits was further communicated on calls
with the client.


**Summary of issues detected.** The audit uncovered 36 issues, 4 of which are assessed to be of
critical severity by the Veridise auditors. Specifically, bug V-SUC-VUL-002 is a missing input
validation for a crucial circuit in the circom-pairing library that is used to verify signatures. This
omission would have exposed a huge attack surface that malicious actors could exploit in order
to forge signatures. Another critical bug discovered by Veridise engineers allowed attackers to
control the rotation of the sync committee, which would allow them again to forge signatures and
validate invalid blocks. The Veridise auditors also identified several moderate-severity issues,
including missing checks when calculating aggregate signatures (V-SUC-VUL-007), circuits with
invalid instantiations (V-SUC-VUL-005, V-SUC-VUL-008, V-SUC-VUL-010, V-SUC-VUL-011,
V-SUC-VUL-012), and many more (see Section 4).


**Disclaimer.** We hope that this report is informative but provide no warranty of any kind,
explicit or implied. The contents of this report should not be construed as a complete guarantee
that the system is secure in all dimensions. In no event shall Veridise or any of its employees be


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_2_ _1_ _Executive Summary_


liable for any claim, damages or other liability, whether in an action of contract, tort or otherwise,
arising from, out of or in connection with the results reported here.


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


# **Project Dashboard 2**

**Table 2.1:** Application Summary.


**<u><mark>Name</mark></u>** **<u><mark>Version</mark></u>** **<u><mark>Type</mark></u>** **<u><mark>Platform</mark></u>**
<mark>Succinct Labs Telepathy</mark> `f61894e` <mark>Circom</mark> <mark>Ethereum</mark>


**Table 2.2:** Engagement Summary.


**<u><mark>Dates</mark></u>** **<u><mark>Method</mark></u>** **<u><mark>Consultants Engaged</mark></u>** **<u><mark>Level of Efort</mark></u>** **f**
<mark>Oct. 25 - Dec. 10, 2022</mark> <mark>Manual & Tools</mark> <mark>5</mark> <mark>25 person-weeks</mark>


**Table 2.3:** Vulnerability Summary.


**<u><mark>Name</mark></u>** **<u><mark>Number</mark></u>** <u><mark>Resolved</mark></u>
<u><mark>Critical-Severity Issues</mark></u> <u><mark>4</mark></u> <u><mark>4</mark></u>
<u><mark>High-Severity Issues</mark></u> <u><mark>0</mark></u> <u><mark>0</mark></u>
<u><mark>Medium-Severity Issues</mark></u> <u><mark>4</mark></u> <u><mark>4</mark></u>
<u><mark>Low-Severity Issues</mark></u> <u><mark>21</mark></u> <u><mark>21</mark></u>
<u><mark>Warning-Severity Issues</mark></u> <u><mark>4</mark></u> <u><mark>4</mark></u>
<u><mark>Informational-Severity Issues</mark></u> <u><mark>3</mark></u> <u><mark>3</mark></u>
<mark>TOTAL</mark> <mark>36</mark> <mark>36</mark>


**Table 2.4:** Category Breakdown.


**<u><mark>Name</mark></u>** **<u><mark>Number</mark></u>**
<u><mark>Logic Error</mark></u> <u><mark>7</mark></u>
<u><mark>Maintainability</mark></u> <u><mark>19</mark></u>
<u><mark>Optimization</mark></u> <u><mark>2</mark></u>
<u><mark>Data Validation</mark></u> <u><mark>8</mark></u>


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


# **Audit Goals and Scope 3**

#### **3.1 Audit Goals**

The engagement was scoped to provide a security assessment of the circuit portion of Telepathy.
In our audit, we sought to answer the following questions:


 - Are all circuits properly constrained? In other words, are there cases where the verifier

can accept more solutions than anticipated?

 - Do all circuits always generate the expected witness?

 - Can malicious users forge signatures of the sync committee?

 - Can users tamper with Telepathy’s protocol execution?

#### **3.2 Audit Methodology & Scope**


**Audit Methodology.** To address the questions above, our audit involved a combination of
human experts and automated program analysis & testing tools. In particular, we conducted
our audit with the aid of the following techniques:


 - _Static_ _analysis._ To identify potential common vulnerabilities, we leveraged our static

analyzer Vanguard, which supports circom circuits. Currently, Vanguard is equipped
with detectors designed to find instances of common circuit vulnerabilities, such as
unconstrained input or output signals.

 - _Fuzzing._ We also leveraged fuzz testing to determine if the circom-pairing circuits may

deviate from their expected behavior. To do this, we used existing elliptic pairing libraries
as oracles and then used our custom fuzzing framework to determine if a violation of the
specification can be found. Our fuzzer automatically tested several core components of
the pairing for several days. In total, our fuzzer ran for more than 6 millions iterations
across all tested circuits.


_Scope_ . This audit reviewed the circom circuits of Telepathy, including the circuits from the
circom-pairing library. As such, Veridise auditors first inspected the provided tests to better
understand the desired behavior of the provided circuits at a more granular level. They then
began a multi-week manual audit of the code assisted by both static analyzers and automated
testing.


In terms of the audit, the key components include the following:


 - The Telepathy protocol circuits.

 - Circuits in the circom-pairing library used by Telepathy.


_Limitations_ . Due to the scope of our audit, the recommendations provided in this report are
limited to the functional specification provided by the Succinct Labs developers. The overall
security of the system can be compromised if any component outside the scope of the audit is
vulnerable. For Telepathy, such components include, but are not limited to, the following:


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_6_ _3_ _Audit Goals and Scope_


      - **Circuit deployment** : If the circuits are not deployed according to industry standards, i.e.,

[following a secure trusted setup ceremony, the whole protocol can be at risk in case the](https://zkproof.org/2021/06/30/setup-ceremonies/)
information used in the creation of the common reference string (CRS) is leaked.

      - **Smart** **Contracts** : Security can also be compromised if the smart contracts that verify

proofs contain bugs. As the smart contracts of Telepathy is outside the scope of this audit,
this report does not make any guarantees to that extend.

#### **3.3 Classification of Vulnerabilities**


When Veridise auditors discover a possible security vulnerability, they must estimate its severity

by weighing its potential impact against the likelihood that a problem will arise. Table 3.1 shows
how our auditors weigh this information to estimate the severity of a given issue.


**Table 3.1:** Severity Breakdown.


<u>Somewhat Bad</u> <u>Bad</u> <u>Very Bad</u> <u>Protocol Breaking</u>
<u>Not Likely</u> <u><mark>Info</mark></u> <u><mark>Warning</mark></u> <u><mark>Low</mark></u> <u><mark>Medium</mark></u>
<u>Likely</u> <u><mark>Warning</mark></u> <u><mark>Low</mark></u> <u><mark>Medium</mark></u> <u><mark>High</mark></u>
<u>Very Likely</u> <u><mark>Low</mark></u> <u><mark>Medium</mark></u> <u><mark>High</mark></u> <u><mark>Critical</mark></u>


In this case, we judge the likelihood of a vulnerability as follows:


<u>Not Likely</u> <u>A small set of users must make a specific mistake</u>
Requires a complex series of steps by almost any user(s)
Likely              - OR <u>Requires a small set of users to perform an action</u>
Very Likely Can be easily performed by almost anyone


In addition, we judge the impact of a vulnerability as follows:


<u>Somewhat Bad</u> <u>Inconveniences a small number of users and can be fixed by the user</u>
Affects a large number of people and can be fixed by the user
Bad             - OR <u>Afects a very small number of people and requires aid to ff</u> ix
Affects a large number of people and requires aid to fix
Very Bad            - OR Disrupts the intended behavior of the protocol for a small group of
<u>users through no fault of their own</u>
Protocol Breaking Disrupts the intended behavior of the protocol for a large group of
users through no fault of their own


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


# **Vulnerability Report 4**

In this section, we describe the vulnerabilities found during our audit. For each issue found,
we log the type of the issue, its severity, location in the code base, and its current status (i.e.,
acknowleged, fixed, etc.). Table 4.1 summarizes the issues discovered:


**Table 4.1:** Summary of Discovered Vulnerabilities.


**<u><mark>ID</mark></u>** **<u><mark>Description</mark></u>** **<u><mark>Severity</mark></u>** **<u><mark>Status</mark></u>**
<u><mark>V-SUC-VUL-001</mark></u> <u><mark>ArrayXOR is under constrained</mark></u> <u><mark>Critical</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-002</mark></u> <u><mark>No input validation in template CoreVerifyPubkeyG1</mark></u> <u><mark>Critical</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-003</mark></u> <u><mark>Zero padding vulnerable to overf</mark></u> l <u><mark>ow</mark></u> <u><mark>Critical</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-004</mark></u> <u><mark>Sync committee can be rotated with random public keys</mark></u> <u><mark>Critical</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-005</mark></u> <u><mark>LongToShortNoEndCarry has incomplete instantiations</mark></u> <u><mark>Medium</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-006</mark></u> <u><mark>ModSumFour is Incorrect</mark></u> <u><mark>Medium</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-007</mark></u> <u><mark>G1AddMany assumes no intermediate sum equal to the point</mark></u> <u><mark>Medium</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-008</mark></u> <u><mark>VerifySyncCommittee lacking 0 check on aggregation bits</mark></u> <u><mark>Medium</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-009</mark></u> <u><mark>Templates have non-deterministic instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-010</mark></u> <u><mark>Implicit assumption in BigMult</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-011</mark></u> <u><mark>BigMod does not work for all instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-012</mark></u> <u><mark>BigMod2 does not work for all instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-013</mark></u> <u><mark>BigModInv does not work for all instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-014</mark></u> <u><mark>Implicit Assumption in BigModInv</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-015</mark></u> <u><mark>Constant 512 should be SYNC-COMMITTEE-SIZE instead</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-016</mark></u> <u><mark>Fp2Invert does not work for all valid instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-017</mark></u> <u><mark>SignedFp2Divide does not work for all valid instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-018</mark></u> <u><mark>Constant 32 should be B-IN-BYTES in ExpandMessageXMD</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-019</mark></u> <u><mark>PrimeReduce does not work for all valid instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-020</mark></u> <u><mark>SSZPhase0SyncCommittee should use template parameters</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-021</mark></u> <u><mark>SSZLayer assumes numBytes Greater than Or Equal 64</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-022</mark></u> <u><mark>SSZRestoreMerkelRoot signal value is unused</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-023</mark></u> <u><mark>EllipticCurveAddUnequal doesn’t work for all instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-024</mark></u> <u><mark>Fp12Invert doesn’t work for all instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-025</mark></u> <u><mark>SignedCheckCarryModToZero doesn’t work for instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-026</mark></u> <u><mark>long-add4 doesn’t work for all invocations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-027</mark></u> <u><mark>long-add-unequal doesn’t work for all invocations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-028</mark></u> <u><mark>SignedFpCarryModP doesn’t work for all instantiations</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-029</mark></u> <u><mark>Long-add-unequal assumptions should be asserted</mark></u> <u><mark>Low</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-030</mark></u> <u><mark>Intermediate Signal add.out is under constrained</mark></u> <u><mark>Warning</mark></u> <u><mark>Won’t Fix</mark></u>
<u><mark>V-SUC-VUL-031</mark></u> <u><mark>HashToField is under constrained</mark></u> <u><mark>Warning</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-032</mark></u> <u><mark>Make all depth constants the f</mark></u> l <u><mark>oorlog2 of index constants</mark></u> <u><mark>Warning</mark></u> <u><mark>Won’t Fix</mark></u>
<u><mark>V-SUC-VUL-033</mark></u> <u><mark>Parameter N is unused in template PoseidonG1Array</mark></u> <u><mark>Warning</mark></u> <u><mark>Won’t Fix</mark></u>
<u><mark>V-SUC-VUL-034</mark></u> <u><mark>Input aggregatePubkeyBigInt can be removed</mark></u> <u><mark>Info</mark></u> <u><mark>Fixed</mark></u>
<u><mark>V-SUC-VUL-035</mark></u> <u><mark>Duplicate Code Snippet</mark></u> <u><mark>Info</mark></u> <u><mark>Won’t Fix</mark></u>
<u><mark>V-SUC-VUL-036</mark></u> <u><mark>Gratuitous constraints in SerializeLightClientStepInputs</mark></u> <u><mark>Info</mark></u> <u><mark>Won’t Fix</mark></u>


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_8_ _4_ _Vulnerability Report_

#### **4.1 Detailed Description of Bugs**


**4.1.1** **V-SUC-VUL-001: ArrayXOR is under constrained**


**<u><mark>Severity</mark></u>** <u><mark>Critical</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Logic Error</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/hash_to_f</mark></u> i <u><mark>eld.circom</mark></u>
**Functions** Template ArrayXOR


Template `ArrayXOR` is not properly constrained due to the use of operator `<--` (see attached
snippet).

```
       1 for ( var i = 0; i < n; i++) {

       2 // xors[i] = XOR();

       3 // xors[i].a <== a[i];

       4 // xors[i].b <== b[i];

       5 out[i] <-- a[i] ^ b[i];

       6 }

```

**Impact** The ArrayXOR circuit is used to hash a message to a field element. By leaving this
circuit underconstrained, an attacker can select nearly any field element as the hash of the
message, allowing them to forge the sync committee’s BLS signatures.


**Recommendation** Replace operator `<--` with equivalent operations that use operator `<==` .


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/83466cc969135443f604a009f42d966a7d555ebf)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _9_


**4.1.2** **V-SUC-VUL-002: Template CoreVerifyPubkeyG1 does not perform input**
**validation**


**<u><mark>Severity</mark></u>** <u><mark>Critical</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Logic Error</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bls_signature.circom</mark></u>
**Functions** Template CoreVerifyPubkeyG1


Template `CoreVerifyPubkeyG1` instantiates several `BigLessThan` templates whose output signal is
never used.

```
 1 component lt[10];

 2 // check all len k input arrays are correctly formatted bigints < q (BigLessThan

    calls Num2Bits)

 3 for ( var i=0; i<10; i++){

 4 lt[i] = BigLessThan(n, k);

 5 for ( var idx=0; idx<k; idx++)

 6 lt[i].b[idx] <== q[idx];

 7 }

 8 for ( var idx=0; idx<k; idx++){

 9 lt[0].a[idx] <== pubkey[0][idx];

10 lt[1].a[idx] <== pubkey[1][idx];

11 lt[2].a[idx] <== signature[0][0][idx];

12 lt[3].a[idx] <== signature[0][1][idx];

13 lt[4].a[idx] <== signature[1][0][idx];

14 lt[5].a[idx] <== signature[1][1][idx];

15 lt[6].a[idx] <== hash[0][0][idx];

16 lt[7].a[idx] <== hash[0][1][idx];

17 lt[8].a[idx] <== hash[1][0][idx];

18 lt[9].a[idx] <== hash[1][1][idx];

19 }

```

**Impact** The aim of this check is to ensure that all inputs satisfy the assumptions made by the
core circom-pairing circuits. Skipping this check increases the attack surface of the code base
significantly.


**Recommendation** Ensure that the output signal of every template in array `lt` are properly
constrained.


**Developer Response** [The developers acknowledged and fixed the issue here.](https://github.com/succinctlabs/telepathy-circuits/blob/main/circuits/pairing/bls_signature.circom#L96-L98)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_10_ _4_ _Vulnerability Report_


**4.1.3** **V-SUC-VUL-003: Zero Padding for Sha256 in ExpandMessageXMD is**
**vulnerable to an overflow**


**<u><mark>Severity</mark></u>** <u><mark>Critical</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Logic Error</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/hash_to_f</mark></u> i <u><mark>eld.circom</mark></u>
**Functions** Template ExpandMessageXMD


The template `ExpandMessageXMD` computes the Sha256 hash of the following bit string `b` <sup>`_`</sup> `0`

`=` `sha256(Z` <sup>`_`</sup> `pad` `||` `msg` `||` `l` <sup>`_`</sup> `i` <sup>`_`</sup> `b` <sup>`_`</sup> `str` `||` `i2osp(0,` `1)` `||` `DST` <sup>`_`</sup> `prime)` where `Z` <sup>`_`</sup> `pad` is the zero
padding. The zero-padding should be an array of 64 zeros but it can in fact be set to many
different values. This is because it is computed using the template I2OSP shown below:

```
       1 template I2OSP(l) {

       2 signal input in;

       3 signal output out[l];

       4

       5 var value = in;

       6 for (var i = l - 1; i >= 0; i--) {

       7 out[i] <-- value & 255;

       8 value = value \ 256;

       9 }

       10

       11 signal acc[l];

       12 for (var i = 0; i < l; i++) {

       13 if (i == 0) {

       14 acc[i] <== out[i];

       15 } else {
       16 acc[i] <== 256 * acc[i-1] + out[i];
       17 }

       18 }

       19

       20 acc[l-1] === in;

       21 }

```

This template computes the bigint representation of `in` where `l` is the maximum number of
digits and the base is 256. However, if `56l` `>` `log` <sup>`_`</sup> `2(p)` where `p` is the baby-jubjub prime, then
we can have multiple representations for a given `in` . In this case, `l` `=` `64` which is much larger
than `56log` <sup>`_`</sup> `2(p)` In particular, if `in` is 0, then `out` can be the following:

```
       1 [48, 100, 78, 114, 225, 49, 160, 41, 184, 80, 69, 182, 129, 129, 88, 93, 40, 51, 232,

          72, 121, 185, 112, 145, 67, 225, 245, 147, 240, 0, 0, 1]

```

This is the bigint representation of `p` and results in `acc[l-1]` `=` `0` .


**Impact** An attacker can fill in this zero padding array with any bigint representation of a
multiple of `p` . This allows attackers to map a given message to multiple field elements thereby
increasing the surface area for forgeries.


**Recommendation** We suggest multiple fixes. We first suggest that the zero pad registers are
explicitly set to zero rather than using `I2OSP` . This can be done as shown below:


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _11_

```
 1 component i2ospLibStr = I2OSP(2);
 2 i2ospLibStr.in <== EXPANDED _ LEN;

 3
 4 // b _ 0 = sha256(Z _ pad || msg || l _ i _ b _ str || i2osp(0, 1) || DST _ prime)
 5 var S256 _ 0 _ INPUT _ BYTE _ LEN = R _ IN _ BYTES + MSG _ LEN + 2 + 1 + DST _ LEN + 1;
 6 component sha0 = Sha256Bytes(S256 _ 0 _ INPUT _ BYTE _ LEN);
 7 for (var i = 0; i < S256 _ 0 _ INPUT _ BYTE _ LEN; i++) {
 8 if (i < R _ IN _ BYTES) {

 9 sha0.in[i] <== 0; // THE FIX
10 } else if (i < R _ IN _ BYTES + MSG _ LEN) {
11 sha0.in[i] <== msg[i - R _ IN _ BYTES];
12 } else if (i < R _ IN _ BYTES + MSG _ LEN + 2) {
13 sha0.in[i] <== i2ospLibStr.out[i - R _ IN _ BYTES - MSG _ LEN];
14 } else if (i < R _ IN _ BYTES + MSG _ LEN + 2 + 1) {

15 sha0.in[i] <== 0;

16 } else {
17 sha0.in[i] <== dstPrime[i - R _ IN _ BYTES - MSG _ LEN - 2 - 1];

18 }

19 }

```

We also suggest that an assertion be added to `I2OSP` to prevent potential overflows. One assertion

could be:

```
 1 assert(l < 31);

```

This will prevent `acc[l-1]` from overflowing as `1acc[l-1]` `<` `256^3` `<` `p.`


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/1153ddaaf36a4ee82389fdf6ba4f06ecbe1035b6)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_12_ _4_ _Vulnerability Report_


**4.1.4** **V-SUC-VUL-004: Sync committee can be rotated successfully with random**
**public keys**


**<u><mark>Severity</mark></u>** <u><mark>Critical</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Logic Error</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/rotate.circom</mark></u>
**Functions** Template Rotate


Template `Rotate` calculates the new `Poseidon` commitment based on both coordinates of the
input public keys, `pubkeysBigInt` (second part of attached snippet). However, only the first
coordinate of the public keys are used to verify the root of the next sync committee (first part of
attached snippet). Therefore, an attacker can create a valid proof for `Rotate` by selecting random
y coordinates for all public keys stored in `pubkeysBigInt` .

```
       1 /* VERIFY THE SSZ ROOT OF THE SYNC COMMITTEE */
       2 component sszSyncCommittee = SSZPhase0SyncCommittee();
       3 for ( var i = 0; i < SYNC _ COMMITTEE _ SIZE; i++) {

       4 for ( var j = 0; j < 48; j++) {

       5 sszSyncCommittee.pubkeys[i][j] <== pubkeysBytes[i][j];

       6 }

       7 }

       8 ...
       9 /* VERIFY THE POSEIDON ROOT OF THE SYNC COMMITTEE */
       10 component computePoseidonRoot = PoseidonG1Array(
       11 SYNC _ COMMITTEE _ SIZE,

       12 N,

       13 K

       14 );
       15 for ( var i = 0; i < SYNC _ COMMITTEE _ SIZE; i++) {

       16 for ( var j = 0; j < K; j++) {

       17 computePoseidonRoot.pubkeys[i][0][j] <== pubkeysBigInt[i][0][j];

       18 computePoseidonRoot.pubkeys[i][1][j] <== pubkeysBigInt[i][1][j];

       19 }

       20 }

```

**Impact** Such an attack can render the `step` function of `telepathy` unusable for a whole `period`
and lock user funds indefinitely, since the smart contract allows the commitment to be updated
only once per period. At an extreme, this attack can turn into a DoS if an attacker is able to
maliciously rotate the committee on every period.


**Recommendation** We recommend computing the `Poseidon` commitment by using only the x
coordinates of the committee’s public keys.


**Developer Response** Our teams iterated over this issue multiple times after the official end
of our audit. Our initial recommendation for committing only to the x-coordinates of each
key required an additional subgroup check for every committee member, which resulted in
a prohibitively expensive circuit. After several interactions with the Succinct Labs team, we
discovered that the most significant bits of the x-coordinate encode the sing of y-coordinate of


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _13_


every public key (recall that elliptic curves are symmetric on the x-axis). This opened the door to
the following cheaper and straightforward check: First, recover the sign from the x-coordinate
of the provided key. Then, simply check that the sign agrees with the y-coordinate of the key
and that the ( _𝑥, 𝑦_ ) lies on the BLS curve. The Succinct Labs team implemented this logic in their
final version of their code.


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_14_ _4_ _Vulnerability Report_


**4.1.5** **V-SUC-VUL-005: Template LongToShortNoEndCarry is incomplete for some**
**instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Medium</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Logic Error</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template LongToShortNoEndCarry


Template `LongToShortNoEndCarry` implementation performs a split case on one of its parameters,

`k`, in order to calculate its output signal. However, when `k` is either 1 or 2, `out[k]` is never set.

```
       1 template LongToShortNoEndCarry(n, k) {

       2 assert (n <= 126);

       3 signal input in [k];

       4 signal output out[k+1];

       5

       6 var split[k][3];

       7 for ( var i = 0; i < k; i++) {

       8 split[i] = SplitThreeFn( in [i], n, n, n);

       9 }

       10

       11 var carry[k];

       12 carry[0] = 0;

       13 out[0] <-- split[0][0];

       14 if (k > 1) {

       15 var sumAndCarry[2] = SplitFn(split[0][1] + split[1][0], n, n);

       16 out[1] <-- sumAndCarry[0];

       17 carry[1] = sumAndCarry[1];

       18 }

       19 if (k > 2) {

       20 for ( var i = 2; i < k; i++) {

       21 var sumAndCarry[2] = SplitFn(split[i][0] + split[i-1][1] + split[i-2][2]

          + carry[i-1], n, n);

       22 out[i] <-- sumAndCarry[0];

       23 carry[i] = sumAndCarry[1];

       24 }

       25 out[k] <-- split[k-1][1] + split[k-2][2] + carry[k-1];

       26 }

       27

       28 component outRangeChecks[k+1];

       29 for ( var i = 0; i < k+1; i++) {

       30 outRangeChecks[i] = Num2Bits(n);

       31 outRangeChecks[i]. in <== out[i];

       32 }

       33

       34 signal runningCarry[k];

       35 component runningCarryRangeChecks[k];

       36 runningCarry[0] <-- ( in [0] - out[0]) / (1 << n);
       37 runningCarryRangeChecks[0] = Num2Bits(n + log _ ceil(k));

       38 runningCarryRangeChecks[0]. in <== runningCarry[0];
       39 runningCarry[0] * (1 << n) === in [0] - out[0];
       40 for ( var i = 1; i < k; i++) {

```

© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _15_

```
41 runningCarry[i] <-- ( in [i] - out[i] + runningCarry[i-1]) / (1 << n);
42 runningCarryRangeChecks[i] = Num2Bits(n + log _ ceil(k));

43 runningCarryRangeChecks[i]. in <== runningCarry[i];
44 runningCarry[i] * (1 << n) === in [i] - out[i] + runningCarry[i-1];
45 }

46 runningCarry[k-1] === out[k];

47 }

```

**Impact** Instantiations of this template where `k` `=` `1` or `k` `=` `2` will lead to incorrect witnesses
that won’t be verifiable.


**Recommendation** Set `out[k]` to the expected value for the aforementioned cases.


**Developer Response** The developers partially fixed this issue by blocking invalid instantiations
[in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/5e4813a21efd039753ec874e4e4b874823061117)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_16_ _4_ _Vulnerability Report_


**4.1.6** **V-SUC-VUL-006: ModSumFour is Incorrect**


**<u><mark>Severity</mark></u>** <u><mark>Medium</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Logic Error</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template ModSumFour


`ModSumFour`, shown below, incorrectly asserts that `n` `+` `2` `<=` `253` . This allows `n` to be large enough
such that `a` `+` `b` `+` `c` `+` `d` overflows the prime. For example, `a,` `b,` `c,` `d` can be `2^252-1` and so
their sum would be `542^2` `-` `4` which is larger than the baby-jubjub prime.

```
       1 template ModSumFour(n) {

       2 assert(n + 2 <= 253);

       3 signal input a;

       4 signal input b;

       5 signal input c;

       6 signal input d;

       7 signal output sum;

       8 signal output carry;

       9

       10 component n2b = Num2Bits(n + 2);

       11 n2b.in <== a + b + c + d;
       12 carry <== n2b.out[n] + 2 * n2b.out[n + 1];
       13 sum <== a + b + c + d - carry * (1 << n);
       14 }

```

**Impact** Currently no other templates use `ModSumFour` but if it was to be used this needs to be
changed.


**Recommendation** We recommend a fix like the following:

```
       1 template ModSumFour(n) {

       2 assert(n + 3 <= 253);

       3 signal input a;

       4 signal input b;

       5 signal input c;

       6 signal input d;

       7

       8 component n2b = Num2Bits(n + 3);

       9 n2b.in <== a + b + c + d;
       10 carry <== n2b.out[n] + 2 * n2b.out[n + 1] + 4*n2b.out[n+2];
       11 sum <== a + b + c + d - carry * (1 << n);
       12 }

```

**Developer Response** [The developers removed this unused template in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/ec5fecadd7048916459c7b0ff11ca9f693a6b1aa)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _17_


**4.1.7** **V-SUC-VUL-007: Template G1AddMany assumes that no intermediate sum is**
**equal to the point at infinity.**


**<u><mark>Severity</mark></u>** <u><mark>Medium</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/bls.circom</mark></u>
**Functions** Template G1AddMany


The template `G1AddMany` adds all the public keys used to sign the block header. It aggregates the
keys using the template `G1Add` which in turn uses `EllipticCurveAddUnequal` . The latter template
assumes that the inputs are unequal and do not sum to the point at infinity, however there is no
check making sure the inputs are unequal and the sum cannot be the point at infinity.


**Impact** Since EllipticCurveAddUnequal assumes that the inputs are not points at infinity, it is
possible that a correctly signed header is rejected because at some point in the computation, the
public keys end up adding to infinity. Similarly in case both input are equal. Moreover, it is
possible that `EllipticCurveAddUnequal` can produce a point on the curve (since it is undefined if
the sum actually adds to the point at infinity) and thus allow a bogus header to get published.


**Recommendation** We recommend the template `G1Add` add a check to make sure the two points
do not sum to infinity. Such a check would make sure the x coordinates of the public keys are
not the same.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/4ab1f5c930bace77fe1bf25400546c7334dbde00)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_18_ _4_ _Vulnerability Report_


**4.1.8** **V-SUC-VUL-008: VerifySyncCommittee should make sure that not all the**
**aggregation bits are 0**


**<u><mark>Severity</mark></u>** <u><mark>Medium</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/sync_committee.circom</mark></u>
**Functions** Template VerifySyncCommittee


If all the aggregation bits are zero, then `G1AddArray` returns the point `(0,` `0)` in the circuit

`VerifySyncCommittee` .


**Impact** Currently, this will not cause issues because `(0,` `0)` is not on the curve but if the
signature scheme changes and `(0,` `0)` is on the curve then someone can publish an unsigned
fake header by setting all aggregation bits to 0.


**Recommendation** We recommend adding the following lightweight check to `VerifySyncCommittee`

```
       .

       1 /* RANGE CHECK AGGREGATION BITS */
       2 var sum = 0;
       3 for (var i = 0; i < SYNC _ COMMITTEE _ SIZE; i++) {
       4 aggregationBits[i] * (aggregationBits[i] - 1) === 0;
       5 sum += aggregationBits[i];

       6 }

       7 component zeroCheck = IsZero();

       8 zeroCheck.in <== sum;

       9 zeroCheck.out === 0;

```

**Developer Response** [The developers acknowledged and fixed the issue at this location.](https://github.com/succinctlabs/telepathy-circuits/blob/main/circuits/sync_committee.circom#L88-L90)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _19_


**4.1.9** **V-SUC-VUL-009: Templates Split and SplitThree have non-deterministic**
**instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Templates Split and SplitThree


Templates Split and SplitThree can have non-deterministic instantiations due to missing
parameter validation. Specifically, template `Split` does not restrict parameter `m`, which is used to
instantiate a `Num2Bits` template from the circom library. If `m` is greater than 253, then the output
signals of `Split` will not be uniquely identified by input signals. Similarly template `SplitThree`
does not put any restrictions on arguments `m` and `k` .

```
 1 template Split(n, m) {

 2 assert (n <= 126);

 3 ...
 4 component n2b _ big = Num2Bits(m);

 5 ...

 6 }

 7

 8 template SplitThree(n, m, k) {

 9 assert (n <= 126);

10 ...
11 component n2b _ medium = Num2Bits(m);
12 n2b _ medium. in <== medium;
13 component n2b _ big = Num2Bits(k);

14 ...

15 }

```

**Counterexample** A counterexample has been constructed using Veridise’s tool Picus.


**Impact** Client code may wrongly instantiate these templates and also become non-deterministic.


**Recommendation** Template `Split` : consider adding assertion `n` `+` `m` `<` `254` .


Template `SplitThree` : consider adding assertion `n` `+` `m` `+` `k` `<` `254` .


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/06e72b9f02a6d3843da0ef51e709262d45ade649)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_20_ _4_ _Vulnerability Report_


**4.1.10** **V-SUC-VUL-010: Implicit assumption in BigMult**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template BigMult


Template `BigMult` implicitly assumes that `k` `<=` `2^n` . As shown in the attached code snippet,

`BigMult` is a composition of circuits `BigMultShortLong` and `LongToShortNoEndCarry` . The output of

`BigMultShortLong` consists of `2k` `-` `1` registers with each register containing integers in the range

`[0,` `2^(2n` `+` `log(k))` . This output is then passed as input to `LongToShortNoEndCarry` circuit,
which converts the output of `BigMultShortLong` to proper integer representation. Additionally,
circuit `LongToShortNoEndCarry` assumes that each register of the input fits in `3n` bits. Therefore,
from the above it follows that `2n` `+` `log(k)` `<=` `3n` . However, this is not enforced by `BigMult` .

```
       1 var LOGK = log _ ceil(k);
       2 component mult = BigMultShortLong(n, k, 2*n + LOGK);
       3 for ( var i = 0; i < k; i++) {

       4 mult.a[i] <== a[i];

       5 mult.b[i] <== b[i];

       6 }

       7

       8 // no carry is possible in the highest order register
       9 component longshort = LongToShortNoEndCarry(n, 2 * k - 1);
       10 for ( var i = 0; i < 2 * k - 1; i++) {
       11 longshort. in [i] <== mult.out[i];

       12 }

```

**Impact** Improper instantiation of `BigMult` may lead to wrong output signals.


**Recommendation** Please consider adding an assertion in `BigMult` .


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/7cf3e1b8d1c7f9987dcfd6c1d916d769d4e47b36)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _21_


**4.1.11** **V-SUC-VUL-011: BigMod does not work for all instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template BigMod


If the template is instantiated with `k` `>=` `50`, then the following excerpt from BigMod is
incorrect:

```
1 div[k] <-- longdiv[0][k];
2 component div _ range _ checks[k + 1];

3 for (var i = 0; i <= k; i++) {
4 div _ range _ checks[i] = Num2Bits(n);
5 div _ range _ checks[i].in <== div[i];

6 }

```

This is because the second dimension of `longdiv` is of size 50 and if `k` `>` `50` this will result in an
index out of bounds during witness generation.


**Impact** No impact to the current code base but any users of the template should be careful.


**Recommendation** Add an assertion `assert(k` `<` `50)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/952a7af00742e9db4fe58b11426c1827c8788d39)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_22_ _4_ _Vulnerability Report_


**4.1.12** **V-SUC-VUL-012: BigMod2 does not work for all instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template BigMod2


If the template is instantiated with `k` `>` `50` or `m` `-` `k` `>=` `50`, then the following excerpt from
BigMod2 is incorrect:

```
       1 var longdiv[2][50] = long _ div2(n, k, m-k, a, b);

       2 for (var i = 0; i < k; i++) {

       3 mod[i] <-- longdiv[1][i];

       4 }

       5 for (var i = 0; i <= m-k; i++) {

       6 div[i] <-- longdiv[0][i];

       7 }

```

This is because the second dimension of `long` <sup>`_`</sup> `div2` is of size 50 and if any of the above conditions
hold this will result in an index out of bounds during witness generation.


**Impact** No impact to the current code base but any users of the template should be careful.


**Recommendation** Add an assertion `assert(k` `<=` `50` `&&` `m` `-` `k` `<` `50)` at the beginning of the
method.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/d2b55950b4da60b68079838bfd69fed7eabe1ba6)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _23_


**4.1.13** **V-SUC-VUL-013: BigModInv does not work for all instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template BigModInv


The template `BigModInv` does not work for all instantiations of `k` . In particular, if `k` `>` `50` then this
can cause witness generation to fail. In particular, the following excerpt from the template is
buggy:

```
1 // length k
2 var inv[50] = mod _ inv(n, k, in, p);

3 for (var i = 0; i < k; i++) {

4 out[i] <-- inv[i];

5 }

```

This is because the access `inv[i]` can be out-of-bounds when `k` `>=` `50`


**Impact** If a client instantiates this template with `k` `>=` `50` then witness generation will fail.


**Recommendation** Since `BigModInv` calls `BigMod` we believe adding the apprioriate `assert(k` `<`

`50)` to the beginning of `BigMod` should fix this issue as well.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/ae9d6bb29a539859961b518f624614f19af797c1)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_24_ _4_ _Vulnerability Report_


**4.1.14** **V-SUC-VUL-014: Implicit Assumption in BigModInv**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template BigModInv


`BigModInv` is only correct if `p` represents a prime number. This assumption is not made explicit
in the comments.


**Impact** Any clients who do not pass in a prime `p` will not get a well defined output


**Recommendation** Add a comment saying `//` `p` `represents` `a` `prime` .


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/9e5cc79660d9fbf5cb51b407eae6a384099c80e0)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _25_


**4.1.15** **V-SUC-VUL-015: Constant 512 should be replaced with**
**SYNC_COMMITTEE_SIZE**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/bls.circom</mark></u>
**Functions** Template G1AddMany


The template `G1AddMany` shown below takes the parameter `SYNC` <sup>`_`</sup> `COMMITTEE` <sup>`_`</sup> `SIZE` . The variable

`BATCH` <sup>`_`</sup> `SIZE` should use `SYNC` <sup>`_`</sup> `COMMITTEE` <sup>`_`</sup> `SIZE` instead of `512`

```
 1 template G1AddMany(SYNC _ COMMITTEE _ SIZE, LOG _ 2 _ SYNC _ COMMITTEE _ SIZE, N, K) {
 2 signal input pubkeys[SYNC _ COMMITTEE _ SIZE][2][K];
 3 signal input bits[SYNC _ COMMITTEE _ SIZE];

 4 signal output out[2][K];

 5
 6 component reducers[LOG _ 2 _ SYNC _ COMMITTEE _ SIZE];
 7 for (var i = 0; i < LOG _ 2 _ SYNC _ COMMITTEE _ SIZE; i++) {
 8 var BATCH _ SIZE = 512 \ (2 ** i);
 9 reducers[i] = G1Reduce(BATCH _ SIZE, N, K);
10 for (var j = 0; j < BATCH _ SIZE; j++) {

11 if (i == 0) {

```

**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/79427a8a11055b949a1b3041dbc38e0818f3fd30)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_26_ _4_ _Vulnerability Report_


**4.1.16** **V-SUC-VUL-016: Fp2Invert does not work for all valid instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template Fp2Invert


If the template is instantiated with `k` `>` `50`, then the following excerpt from `Fp2Invert` is
incorrect:

```
       1 var inverse[2][50] = find _ Fp2 _ inverse(n, k, in, p); // 2 x 50, only 2 x k

          relevant

       2 for ( var i = 0; i < 2; i ++) {

       3 for ( var j = 0; j < k; j ++) {

       4 out[i][j] <-- inverse[i][j];

       5 }

       6 }

```

This is because the second dimension of `pow2nk` is of size 50 and if `k` `>` `50` this will result in an
index out of bounds during witness generation.


**Impact** No impact to the current code base but any users of the template should be careful.


**Recommendation** Add an assertion `assert(k` `<=` `50)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/4c60be57e021d7a183eed64a2cdf4d8dd97835c9)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _27_


**4.1.17** **V-SUC-VUL-017: SignedFp2Divide does not work for all valid instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template SignedFp2Divide


If the template is instantiated with `k` `>` `50`, then the following excerpts from `SignedFp2Divide`
are incorrect:

```
 1 var a _ mod[2][50];
 2 var b _ mod[2][50];

 3 for ( var eps=0; eps<2; eps++){
 4 // 2^{overflow} <= 2^{n*ceil(overflow/n)}
 5 var temp[2][50] = get _ signed _ Fp _ carry _ witness(n, k, ma, a[eps], p);
 6 a _ mod[eps] = temp[1];
 7 temp = get _ signed _ Fp _ carry _ witness(n, k, mb, b[eps], p);
 8 b _ mod[eps] = temp[1];

 9 }

10

11 // precompute 1/b
12 var b _ inv[2][50] = find _ Fp2 _ inverse(n, k, b _ mod, p);

13 // precompute a/b
14 var out _ var[2][50] = find _ Fp2 _ product(n, k, a _ mod, b _ inv, p);

15

16 ...

17

18 var m = max( mb + k, ma );
19 // get mult = out * b = p*X’ + Y’
20 var XY[2][2][50] = get _ signed _ Fp2 _ carry _ witness(n, k, m, mult.out, p); // total value
     is < 2^{nk} * 2^{n*k + overflowb - n + 1}
21 // get a = p*X’ + Y’
22 var XY1[2][2][50] = get _ signed _ Fp2 _ carry _ witness(n, k, m, a, p); // same as above, m

    extra registers enough

```

This is because all of these arrays have a dimension of size 50 and if `k` `>` `50` this will result in an
index out of bounds during witness generation.


**Impact** No impact to the current code base but any users of the template should be careful.


**Recommendation** Add an assertion `assert(k` `<=` `50)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/4e8858003894932631ec23be63e94fa154ebf06c)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_28_ _4_ _Vulnerability Report_


**4.1.18** **V-SUC-VUL-018: Constant 32 should be replaced with B_IN_BYTES in**
**ExpandMessageXMD**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/hash_to_f</mark></u> i <u><mark>eld.circom</mark></u>
**Functions** Template ExpandMessageXMD


In the template `ExpandMessageXMD` the constant 32 is used in many places instead of the variable

`B` <sup>`_`</sup> `IN` <sup>`_`</sup> `BYTES` . The following code snippet is one example:

```
       1 for (var i = 0; i < S256S _ 0 _ INPUT _ BYTE _ LEN; i++) {

       2 if (i < 32) {

       3 s256s[0].in[i] <== sha0.out[i];

       4 } else if (i < 32 + 1) {

       5 s256s[0].in[i] <== 1;

       6 } else {

       7 s256s[0].in[i] <== dstPrime[i - 32 - 1];

       8 }

       9 }

```

**Impact** If the value of `B` <sup>`_`</sup> `IN` <sup>`_`</sup> `BYTES` changes all these usages of 32 need to be changed as well.
Failure to change one of them will break the functional correctness of the template.


**Recommendation** We recommend replacing usages of the constant 32 with `B` <sup>`_`</sup> `IN` <sup>`_`</sup> `BYTES` .


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/6373df77fba11874610594469d0a1095e1a64ca5)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _29_


**4.1.19** **V-SUC-VUL-019: PrimeReduce does not work for all valid instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template PrimeReduce


If the template is instantiated with `k` `>` `50`, then the following excerpt from `PrimeReduce` is
incorrect:

```
1 e[0] = n;
2 var pow2n[50] = mod _ exp(n, k, two, p, e);

3 e[0] = k;

4 assert (k < (1<<n) );
5 var pow2nk[50] = mod _ exp(n, k, pow2n, p, e);

```

This is because `pow2nk` is of size 50 and if `k` `>` `50` this will result in an index out of bounds during
witness generation.


**Impact** No impact to the current code base but any users of the template should be careful.


**Recommendation** Add an assertion `assert(k` `<=` `50)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue at this location.](https://github.com/succinctlabs/telepathy-circuits/blob/main/circuits/pairing/bigint.circom#L790)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_30_ _4_ _Vulnerability Report_


**4.1.20** **V-SUC-VUL-020: SSZPhase0SyncCommittee should use template parameters**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/ssz.circom</mark></u>
**Functions** Template SSZPhase0SyncCommittee


The template `SSZPhase0SyncCommittee` hard codes the number of public keys to be 512 but it
should take a parameter `SYNC` <sup>`_`</sup> `COMMITTEE` <sup>`_`</sup> `SIZE` .


**Impact** If the `SYNC` <sup>`_`</sup> `COMMITTEE` <sup>`_`</sup> `SIZE` changes, the array `pubkeys` needs to be redeclared and the
[loop condition here has to be changed.](https://github.com/succinctlabs/telepathy/blob/audit/circuits/circuits/ssz.circom#L64)


**Recommendation** We recommend the following fix:

```
       1 template SSZPhase0SyncCommittee(SYNC _ COMMITTEE _ SIZE, LOG _ SYNC _ COMMITTEE _ SIZE) {
       2 assert(SYNC _ COMMITTEE _ SIZE > 0);
       3 assert(2**LOG _ SYNC _ COMMITTEE _ SIZE == SYNC _ COMMITTEE _ SIZE);
       4 signal input pubkeys[SYNC _ COMMITTEE _ SIZE][48];

       5 signal input aggregatePubkey[48];

       6 signal output out[32];

       7
       8 component sszPubkeys = SSZArray(SYNC _ COMMITTEE _ SIZE*64, LOG _ SYNC _ COMMITTEE _ SIZE
          +1);
       9 for (var i = 0; i < SYNC _ COMMITTEE _ SIZE; i++) {

       10 for (var j = 0; j < 64; j++) {

       11 if (j < 48) {
       12 sszPubkeys.in[i * 64 + j] <== pubkeys[i][j];
       13 } else {
       14 sszPubkeys.in[i * 64 + j] <== 0;
       15 }

       16 }

       17 }

       18

       19 component sszAggregatePubkey = SSZArray(64, 1);

       20 for (var i = 0; i < 64; i++) {

       21 if (i < 48) {

       22 sszAggregatePubkey.in[i] <== aggregatePubkey[i];

       23 } else {

       24 sszAggregatePubkey.in[i] <== 0;

       25 }

       26 }

       27

       28 component hasher = Sha256Bytes(64);

       29 for (var i = 0; i < 64; i++) {

       30 if (i < 32) {

       31 hasher.in[i] <== sszPubkeys.out[i];

       32 } else {

       33 hasher.in[i] <== sszAggregatePubkey.out[i - 32];

       34 }

```

© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _31_

```
35 }

36

37 for (var i = 0; i < 32; i++) {

38 out[i] <== hasher.out[i];

39 }

40 }

```

**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/6c0a31f33b689586ab0dd05404a3728f6a2ad5bc)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_32_ _4_ _Vulnerability Report_


**4.1.21** **V-SUC-VUL-021: SSZLayer assumes numBytes** **64**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/ssz.circom</mark></u>
**Functions** Template SSZLayer


The template `SSZLayer`, shown below, implicitly assumes parameter `numBytes` 64. However
there is no assertion enforcing this.

```
       1 template SSZLayer(numBytes) {

       2 signal input in[numBytes];

       3 signal output out[numBytes\ 2];

       4

       5 var numPairs = numBytes \ 64;

       6 component hashers[numPairs];

       7

       8 for (var i = 0; i < numPairs; i++) {

       9 hashers[i] = Sha256Bytes(64);

       10 for (var j = 0; j < 64; j++) {
       11 hashers[i].in[j] <== in[i * 64 + j];
       12 }

       13 }

       14

       15 for (var i = 0; i < numPairs; i++) {

       16 for (var j = 0; j < 32; j++) {
       17 out[i * 32 + j] <== hashers[i].out[j];
       18 }

       19 }

       20 }

```

**Impact** If `numBytes` < 64, then `numPairs` `=` `0` and both loops are skipped. Thus `out` will be
completely underconstrained.


This has no impact in the codebase currently since the calling templates force `numBytes` 64 .
However, if this template is used somewhere else and `numBytes` is < 64 then it can result in an
underconstrained bug.


**Recommendation** We recommend adding an assertion `numBytes` 64


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/9eca8a27fc0d90256d491a7c5e9a299a424ab71f)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _33_


**4.1.22** **V-SUC-VUL-022: SSZRestoreMerkelRoot signal value is unused**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/ssz.circom</mark></u>
**Functions** Template SSZRestoreMerkelRoot


The intermediate signal `value` is not used in template `SSZRestoreMerkelRoot` .


**Impact** This should not affect the rest of the circuit but affects readability.


**Recommendation** We recommend removing that signal.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/7080a61994bb40ddf223fc60d298a1c420879dec)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_34_ _4_ _Vulnerability Report_


**4.1.23** **V-SUC-VUL-023: EllipticCurveAddUnequal doesn’t work for all**
**instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/curve.circom</mark></u>
**Functions** Template EllipticCurveAddUnequal


If the template is instantiated with `k` `>=` `50`, then the following excerpt from `EllipticCurveAddUnequal`

is incorrect:

```
       1 signal output out[2][k];

       2 // Ignored multiple lines

       3 for(var i = 0; i < k; i++){

       4 out[0][i] <-- x3[i];

       5 out[1][i] <-- y3[i];

       6 }

```

This is because the second dimension of `out` is of size 50 and if `k` `>` `50` this will result in an index
out of bounds during witness generation.


**Impact** No impact on the current code base but any users of the template should be careful.


**Recommendation** Add an assertion `assert(k` `<` `50)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/645fe96c69a4c82e303a6fd7f6ee12b74ebede06)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _35_


**4.1.24** **V-SUC-VUL-024: Fp12Invert doesn’t work for all instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/fp12.circom</mark></u>
**Functions** Template Fp12Invert


If the template is instantiated with `k` `>=` `50`, then the following excerpt from `Fp12Invert` is
incorrect:

```
1 var inverse[6][2][50] = find _ Fp12 _ inverse(n, k, p, in); // 6 x 2 x 50, only 6 x 2

    x k relevant

2 for (var i = 0; i < 6; i ++) {

3 for (var j = 0; j < 2; j ++) {

4 for (var m = 0; m < k; m ++) {

5 out[i][j][m] <-- inverse[i][j][m];

6 }

7 }

8 }

```

This is because the third dimension of `inverse` is of size 50 and if `k` `>` `50` this will result in an
index out of bounds during witness generation.


**Impact** No impact on the current code base but any users of the template should be careful.


**Recommendation** Add an assertion `assert(k` `<` `50)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/414d6581adafbd0331d01b9478f8994b83190f8f)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_36_ _4_ _Vulnerability Report_


**4.1.25** **V-SUC-VUL-025: SignedCheckCarryModToZero doesn’t work for all**
**instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/fp.circom</mark></u>
**Functions** Template SignedCheckCarryModToZero


If the template is instantiated with `k` `>=` `50`, then the following excerpt from `SignedCheckCarryModToZero`

is incorrect:

```
       1 var Xvar[2][50] = get _ signed _ Fp _ carry _ witness(n, k, m, in, p);
       2 component X _ range _ checks[m];

       3

       4 for(var i=0; i<m; i++){

       5 X[i] <-- Xvar[0][i];
       6 X _ range _ checks[i] = Num2Bits(n+1);
       7 X _ range _ checks[i].in <== X[i] + (1<<n); // X[i] should be between [-2^n, 2^n)

       8 }

```

This is because the second dimension of `Xvar` is of size 50 and if `m` `>` `50` this will result in an
index out of bounds during witness generation.


**Impact** No impact on the current code base but any users of the template should be careful.


**Recommendation** Add an assertion `assert(m` `<` `50)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue at this location.](https://github.com/succinctlabs/telepathy-circuits/blob/main/circuits/pairing/fp.circom#L200)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _37_


**4.1.26** **V-SUC-VUL-026: long_add4 doesn’t work for all invocations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint</mark></u> _<u>𝑓</u>_ _<u><mark>𝑢𝑛𝑐.𝑐𝑖𝑟𝑐𝑜𝑚</mark></u>_
**Functions** Function long _𝑎_ _𝑑𝑑_ 4


If the function is called with `k` `>=` `50`, then the following excerpt from `long` <sup>`_`</sup> `add4` is incorrect:

```
 1 function long _ add4(n, k, a, b, c, d){

 2 var carry = 0;

 3 var sum[50];

 4 for(var i=0; i < k; i++){

 5 var sumAndCarry[2] = SplitFn(a[i] + b[i] + c[i] + d[i] + carry, n, n);

 6 sum[i] = sumAndCarry[0];

 7 carry = sumAndCarry[1];

 8 }

 9 sum[k] = carry;

10 return sum;

11 }

```

This is because the first dimension of `sum` is of size 50 and if `k` `>` `50` this will result in an index
out of bounds during execution.


**Impact** No impact on the current code base but any users of the function should be careful.


**Recommendation** Add an assertion `assert(k` `<` `50)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/7266d6479e2c59d7d22b978e7c929d69c29094e8)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_38_ _4_ _Vulnerability Report_


**4.1.27** **V-SUC-VUL-027: long_add_unequal doesn’t work for all invocations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint_func.circom</mark></u>
**Functions** Function long_add_unequal


If the function is called with `k1` `>=` `50`, then the following excerpt from `long` <sup>`_`</sup> `add` <sup>`_`</sup> `unequal` is
incorrect:

```
       1 function long _ add _ unequal(n, k1, k2, a, b){

       2 var carry = 0;

       3 var sum[50];

       4 for(var i=0; i<k1; i++){

       5 if (i < k2) {

       6 var sumAndCarry[2] = SplitFn(a[i] + b[i] + carry, n, n);

       7 sum[i] = sumAndCarry[0];

       8 carry = sumAndCarry[1];

       9 } else {

       10 var sumAndCarry[2] = SplitFn(a[i] + carry, n, n);

       11 sum[i] = sumAndCarry[0];

       12 carry = sumAndCarry[1];

       13 }

       14 }

       15 sum[k1] = carry;

       16 return sum;

       17 }

```

This is because the first dimension of `sum` is of size 50 and if `k1` `>=` `50` this will result in an index
out of bounds during execution.


**Impact** No impact on the current code base but any users of the function should be careful.


**Recommendation** Add an assertion `assert(k1` `<` `50)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/dd13777dc09d754e16f3ad058df4b2f848f3789c)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _39_


**4.1.28** **V-SUC-VUL-028: SignedFpCarryModP doesn’t work for all instantiations**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/fp.circom</mark></u>
**Functions** Template SignedFpCarryModP


If the template is instantiated with `k` `>=` `50`, then the following excerpt from `SignedFpCarryModP`
is incorrect:

```
 1 var Xvar[2][50] = get _ signed _ Fp _ carry _ witness(n, k, m, in, p);
 2 component X _ range _ checks[m];
 3 component range _ checks[k];

 4 //component lt = BigLessThan(n, k);

 5

 6 for(var i=0; i<k; i++){

 7 out[i] <-- Xvar[1][i];
 8 range _ checks[i] = Num2Bits(n);
 9 range _ checks[i].in <== out[i];

10 //lt.a[i] <== out[i];

11 //lt.b[i] <== p[i];

12 }

```

This is because the second dimension of `Xvar` is of size 50 and if `k` `>=` `50` this will result in an
index out of bounds during witness generation.


**Impact** No impact on the current code base but any users of the template should be careful.


**Recommendation** Add an assertion `assert(k` `<` `50)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/29395b5dfe1376c8ea6abef9fa7e02584fe2b522)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_40_ _4_ _Vulnerability Report_


**4.1.29** **V-SUC-VUL-029: Assumptions in long_add_unequal should be asserted**
**explicitly**


**<u><mark>Severity</mark></u>** <u><mark>Low</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Data Validation</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint_func.circom</mark></u>
**Functions** Function long_add_unequal


`k1` `>` `k2` should assert explicitly according to the comment here.

```
       1 // n bits per register

       2 // a has k1 registers

       3 // b has k2 registers

       4 // assume k1 > k2

       5 // output has k1+1 registers
       6 function long _ add _ unequal(n, k1, k2, a, b){

       7 var carry = 0;

       8 var sum[50];

       9 for(var i=0; i<k1; i++){

       10 if (i < k2) {

       11 var sumAndCarry[2] = SplitFn(a[i] + b[i] + carry, n, n);

       12 sum[i] = sumAndCarry[0];

       13 carry = sumAndCarry[1];

       14 } else {

       15 var sumAndCarry[2] = SplitFn(a[i] + carry, n, n);

       16 sum[i] = sumAndCarry[0];

       17 carry = sumAndCarry[1];

       18 }

       19 }

       20 sum[k1] = carry;

       21 return sum;

       22 }

```

**Impact** No impact on the current code base but any users of the function should be careful.


**Recommendation** Add an assertion `assert(k1` `>` `k2)` at the beginning of the method.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/1fe80d3b8f2ace6deeec90e96bfcbb62db0a4f8a)


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _41_


**4.1.30** **V-SUC-VUL-030: Intermediate Signal add.out is under constrained in**
**BigSubModP**


**<u><mark>Severity</mark></u>** <u><mark>Warning</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Won’t Fix</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/pairing/bigint.circom</mark></u>
**Functions** Template BigSubModP


In the circuit `BigSubModP`, shown below, the intermediate signals `add.out` are underconstrained.

```
 1 // calculates (a - b) % p, where a, b < p

 2 // note: does not assume a >= b

 3 template BigSubModP(n, k){

 4 assert(n <= 252);

 5 signal input a[k];

 6 signal input b[k];

 7 signal input p[k];

 8 signal output out[k];

 9 component sub = BigSub(n, k);

10 for (var i = 0; i < k; i++){

11 sub.a[i] <== a[i];

12 sub.b[i] <== b[i];

13 }

14 signal flag;

15 flag <== sub.underflow;

16 component add = BigAdd(n, k);

17 for (var i = 0; i < k; i++){

18 add.a[i] <== sub.out[i];

19 add.b[i] <== p[i];

20 }

21 signal tmp[k];

22 for (var i = 0; i < k; i++){
23 tmp[i] <== (1 - flag) * sub.out[i];
24 out[i] <== tmp[i] + flag * add.out[i];
25 }

26 }

```

If `flag` `=` `0` note that `add.out` is not included in any assertion. Similarly, if `flag` `=` `1` then

`add.out[k]` is not included in any constrained.


**Impact** We think that there is no apparent vulnerability due to this, however we think it is
worth mentioning as a warning since we can’t prove that it is not possible to exploit.


**Recommendation** Add a comment noting that `add[k]` is unrestricted in the implementation.


**Developer Response** This mainly affects the circom-pairing library maintainability. Thus, it is
not crucial for fixing it in the context of this project.


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_42_ _4_ _Vulnerability Report_


**4.1.31** **V-SUC-VUL-031: HashToField is under constrained**


**<u><mark>Severity</mark></u>** <u><mark>Warning</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Logic Error</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/hash_to_f</mark></u> i <u><mark>eld.circom</mark></u>
**Functions** Template HashToField


The template `HashToField` is underconstrained as the function `SignedFpCarryModP` is underconstrained. This would normally be okay since `CoreVerifyPublicKeyG1` checks that the field
element is less than the prime; however, that check is incorrect.


**Developer Response** This is implicitly fixed by the fix of the `CoreVerifyPubkeyG1` data validation issue.


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _43_


**4.1.32** **V-SUC-VUL-032: Make all depth constants the floorlog2 of their index**
**constants**


**<u><mark>Severity</mark></u>** <u><mark>Warning</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Won’t Fix</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/constants.circom</mark></u>
**Functions** Functions that return depth of an index.


There are at least three index constants which have corresponding depth constants: `FinalizedHeaderIndex`

, `ExecutionStateRootIndex`, and `SyncCommitteeIndex` . Since the depth constants should always
be the floor of the `log` <sup>`_`</sup> `2` of the index constants, we recommend changing the functions which
get the depth constants to compute the `floorlog2` of the corresponding index constant rather
than returning a hardcoded constant. This way if one of the index constants is changed, the
depth constant should not need to be updated .


**Impact** If the index constant is changed but depth constant isn’t then the implementation will
not be correct.


**Recommendation** We recommend writing a function that computes `floorlog2` and making
the functions which get the depth constants use it on their corresponding index functions. For
example, we recommend changing `getFinalizedHeaderDepth` to:

```
1 function getFinalizedHeaderDepth() {
2 return log2 _ floor(getFinalizedHeaderIndex());

3 }

```

**Developer Response** The developers acknowledged this issue but chose not to implement
our recommendation at this point.


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_44_ _4_ _Vulnerability Report_


**4.1.33** **V-SUC-VUL-033: Parameter N is unused in template PoseidonG1Array**


**<u><mark>Severity</mark></u>** <u><mark>Warning</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Won’t Fix</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/poseidon.cirocm</mark></u>
**Functions** Template PoseidonG1Array


The template PoseidonG1Array shown below takes a parameter `N` which is not used.

```
       1 template PoseidonG1Array(LENGTH, N, K) {

       2 signal input pubkeys[LENGTH][2][K];

       3 signal output out;

       4
       5 component hasher = PoseidonFieldArray(LENGTH * 2 * K);
       6 for (var i = 0; i < LENGTH; i++) {

       7 for (var j = 0; j < K; j++) {

       8 for (var l = 0; l < 2; l++) {
       9 hasher.in[(i * K * 2) + (j * 2) + l] <== pubkeys[i][l][j];
       10 }

       11 }

       12 }

       13 out <== hasher.out;

       14 }

```

**Impact** The main impact is readability. It would be good to have some documentation for why

`N` is taken as a parameter even though it is unused


**Recommendation** We recommend that `N` is removed or a comment is added indicating the
parameter is unused and why it is important.


**Developer Response** This is a minor issue that does not affect the overall application.


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _45_


**4.1.34** **V-SUC-VUL-034: Input signal aggregatePubkeyBigInt can be dropped from**
**template Rotate without comprimising security**


**<u><mark>Severity</mark></u>** <u><mark>Info</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Optimization</mark></u> **<u><mark>Status</mark></u>** <u><mark>Fixed</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/rotate.circom</mark></u>
**Functions** Template Rotate


The template `Rotate` takes a private input signal `aggregatePubkeyBigInt` which is only used to
validate that the conversion of `aggregatePubkey` bytes to bigints is done correctly. However, this
check is not necessary since a malicious attacker can always compute `G1BytesToBigInt` locally
for a given `aggregatePubkey` and use the corresponding output when generating the proof.


**Impact** The input and code which uses it makes the implementation unnecessarily complex.


**Recommendation** We recommend removing this input along with all code using it as this
would reduce the number of constraints and simplify the implementation as a whole.


**Developer Response** [The developers acknowledged and fixed the issue in this commit.](https://github.com/succinctlabs/telepathy/pull/55/commits/b57dcb6e96f95f3a866c68d17f79cfb871ff6cd6)


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


_46_ _4_ _Vulnerability Report_


**4.1.35** **V-SUC-VUL-035: Duplicate Code Snippet**


**<u><mark>Severity</mark></u>** <u><mark>Info</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Maintainability</mark></u> **<u><mark>Status</mark></u>** <u><mark>Won’t Fix</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/inputs.circom</mark></u>
**Functions** Template SerializeLightClientStepInputs


The code that converts signals to little endian format has been duplicated inside `SerializeLightClientStepInputs`
.

```
       1 /* participationLE = toLittleEndian(participation) */
       2 component bitify0 = Num2Bits _ strict();

       3 bitify0. in <== participation;

       4 component byteify0[32];

       5 for ( var i = 0; i < 32; i++) {

       6 byteify0[i] = Bits2Num(8);

       7 for ( var j = 0; j < 8; j++) {
       8 if (i*8+j < TRUNCATED _ SHA256 _ SIZE) {
       9 byteify0[i]. in [j] <== bitify0.out[i*8+j];
       10 } else {

       11 byteify0[i]. in [j] <== 0;

       12 }

       13 }

       14 }

       15

       16 ...

       17
       18 /* syncCommitteePoseidonLE = toLittleEndian(syncCommitteePoseidon) */
       19 component bitify1 = Num2Bits _ strict();

       20 bitify1. in <== syncCommitteePoseidon;

       21 component byteify1[32];

       22 for ( var i = 0; i < 32; i++) {

       23 byteify1[i] = Bits2Num(8);

       24 for ( var j = 0; j < 8; j++) {
       25 if (i*8+j < 254) {
       26 byteify1[i]. in [j] <== bitify1.out[i*8+j];
       27 } else {

       28 byteify1[i]. in [j] <== 0;

       29 }

       30 }

       31 }

```

**Impact** This can create maintainability issues in the future.


**Recommendation** We recommend creating a new template for little endian conversion and
use it in the above locations.


**Developer Response** The developers acknowledged this issue but chose not to implement
our recommendation at this point.


© 2022 Veridise Inc. Veridise Audit Report: Succinct Labs


_4.1_ _Detailed Description of Bugs_ _47_


**4.1.36** **V-SUC-VUL-036: Gratuitous constraints in SerializeLightClientStepInputs**


**<u><mark>Severity</mark></u>** <u><mark>Info</mark></u> **<u><mark>Commit</mark></u>** <u><mark>f61894ea121d9b1b885</mark></u>
**<u><mark>Type</mark></u>** <u><mark>Optimization</mark></u> **<u><mark>Status</mark></u>** <u><mark>Won’t Fix</mark></u>
**<u><mark>Files</mark></u>** <u><mark>circuits/circuits/input.circom</mark></u>
**Functions** Template SerializeLightClientStepInputs


Template `SerializeLightClientStepInputs` converts the result of `sha3` into bits unnecessarily.
Template `Sha256`, which is used internally in `Sha256Bytes`, returns the hash in bit format. That
means the result of `Sha256` is first converted to bytes and then back to bits again.

```
 1 /* h = sha256(h, syncCommitteePoseidonLE) */
 2 component sha3 = Sha256Bytes(64);

 3 for ( var i = 0; i < 32; i++) {

 4 sha3 . in [i] <== sha2.out[i];

 5 sha3 . in [32+i] <== byteify1[i].out;

 6 }

 7

 8 component bitifiers[32];

 9 for ( var i = 0; i < 32; i++) {

10 bitifiers[i] = Num2Bits(8);

11 bitifiers[i]. in <== sha3 .out[i];

12 }

```

**Impact** This adds unnecessary constraints in a system with millions of constraints.


**Recommendation** We recommend replacing `Sha256Bytes` with two separate templates in

`circuits/circuits/sha256.circom` : 1. `Sha256BytesToBytes`, which will be equivalent to the current `Sha256Bytes` template and 2. `Sha256BytesToBits`, which will omit the conversion of `Sha256` ’s
result to bytes.


**Developer Response** The developers acknowledged this issue but chose not to implement
our recommendation at this point.


Veridise Audit Report: Succinct Labs © 2022 Veridise Inc.


